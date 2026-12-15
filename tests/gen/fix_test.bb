;; Tests of the fix record check (before stage 2, 2026-12-16): gen/copy.bb
;; and its use in gen/gen.bb. Cases: tests/gen/cases/fix.cases.md
;; (GEN-FIX-NNN). Run: bash tests/gen/run.sh. No network: a fake Ollama on
;; 127.0.0.1 and a fake verifier that rejects a program with a marker.
(require '[clojure.test :refer [deftest is run-tests]]
         '[clojure.string :as str] '[babashka.fs :as fs] '[babashka.process :as p]
         '[cheshire.core :as json] '[org.httpkit.server :as hk])

(def repo (str (fs/parent (fs/parent (fs/parent (fs/absolutize *file*))))))
(load-file (str repo "/gen/copy.bb"))

(def scratch (str (fs/create-dirs (fs/path repo "work"))))
(def R (str (fs/create-temp-dir {:dir scratch :prefix "tmp.gen-fix."})))
;; a pool must lie under data/mistral/ (git-ignored runs/)
(def M (str (fs/create-dirs (fs/path repo "data/mistral/runs" (str "fix-test-" (System/nanoTime))))))

(defn fx [n] (slurp (str repo "/tests/gen/fixtures/copy/" n ".md")))
(defn put [dir rel s] (let [f (fs/path dir rel)] (fs/create-dirs (fs/parent f)) (spit (str f) s) (str f)))
(defn j6 [x] (format "%.6f" (double x)))
(defn block [s] (second (re-find #"(?s)```pascal\n(.*?)```" s)))

(def ML "mistral.mistral-large-3-675b-instruct")
(def DV "devstral-small-2-64k:latest")

(defn reply [answer]
  (str "### prompt\nWrite it.\n### answer\nThe program:\n\n" answer
       "### expected_stdout\n```text\n3\n2\n1\n```\n### features\nunleashed.generic\n"))

;; fixture a with a comment the fake verifier rejects (comments do not count
;; in the measure)
(def broken (str/replace (fx "a") "program Stack;" "program Stack; // BROKEN"))

(def J {:id "unleashed-00007" :dialect "unleashed" :task_type "write" :topic "games"
        :features ["unleashed.generic"] :language "en"})

(def entry {:source "data/mistral/runs/s0:unleashed-00070" :generator {:model ML}
            :job (assoc J :id "example-001") :origin_job (assoc J :id "unleashed-00070")
            :features ["unleashed.generic"]
            :reply (reply (fx "b"))})

(def pool-file (put M "pool.jsonl" (str (json/generate-string entry) "\n")))

(defn with-fake-ollama [replies f]
  (let [n (atom 0)
        h (fn [req]
            (case (:uri req)
              "/api/tags" {:status 200 :body (json/generate-string {:models [{:name DV :digest "fake"}]})}
              "/api/chat" (let [i (swap! n inc)]
                            (slurp (:body req))
                            {:status 200 :body (json/generate-string {:message {:content (nth replies (min (dec i) (dec (count replies))))}
                                                                     :prompt_eval_count 1 :eval_count 1
                                                                     :total_duration 1000000})})
              {:status 404}))
        s (hk/run-server h {:port 0 :legacy-return-value? false})]
    (try (f (str "http://127.0.0.1:" (hk/server-port s)))
         (finally (hk/server-stop! s)))))

(def fake-verify
  (let [f (put R "bin/verify" (str "#!/bin/bash\n"
                                   "if grep -q BROKEN main.pas; then\n"
                                   "  printf 'main.pas\\tunleashed\\t0\\tcompile-error\\tmain.pas(2,1) Error: broken\\n'\n"
                                   "else\n"
                                   "  printf 'main.pas\\tunleashed\\t0\\taccepted\\t\\n'\n"
                                   "fi\n"))]
    (fs/set-posix-file-permissions f "rwxr-xr-x")
    f))

(defn gen [env & args]
  (let [env (merge (into {} (remove (fn [[k _]] (str/starts-with? k "GEN_")) (System/getenv))) env)]
    (apply p/sh {:dir repo :env env :continue true} "bb" (str repo "/gen/gen.bb") args)))

(defn lines [f] (mapv #(json/parse-string % true) (str/split-lines (slurp f))))

(defn run-raw [n replies]
  (with-fake-ollama replies
    (fn [url]
      (let [o (str R "/" n)]
        (put o "jobs.edn" (pr-str [J]))
        (let [r (gen {"GEN_FAMILY" "mistral" "OLLAMA_URL" url "GEN_FEWSHOT_POOL" pool-file "GEN_COPY_CHECK" "0"}
                     "run" o fake-verify)]
          (is (= 0 (:exit r)) (:err r))
          (lines (str o "/raw.jsonl")))))))

(deftest GEN-FIX-001
  (let [b (block (fx "a"))]
    (is (= "0.790123" (j6 (fix-similarity b (fx "a-extended")))))
    (is (= "0.008850" (j6 (fix-similarity b (fx "unit")))))
    (is (= "1.000000" (j6 (fix-similarity b (fx "a")))))))

(deftest GEN-FIX-002
  (is (true? (fix-related? 0.1 (fix-min nil))))
  (is (false? (fix-related? 0.099999 (fix-min nil))))
  (is (true? (fix-related? 0.05 0.05)))
  (is (false? (fix-related? 0.3 0.5))))

(deftest GEN-FIX-003
  (is (= 0.1 (fix-min nil)))
  (is (= 0.1 (fix-min "")))
  (is (= 0.25 (fix-min "0.25")))
  (doseq [s ["abc" "2"]]
    (is (str/includes? (try (fix-min s) "" (catch Exception e (ex-message e))) "GEN_FIX_MIN") s)))

(deftest GEN-FIX-004
  (let [raw (run-raw "f4" [(reply broken) (reply (fx "a-extended"))])
        [a f] raw]
    (is (= 2 (count raw)))
    (is (= ["accepted" "accepted"] (mapv :verify raw)))
    (is (true? (get-in a [:generator :fix_written])))
    (is (= 0.79 (get-in a [:generator :fix_similarity])))
    (is (= "unleashed-00007-fix" (:id f)))
    (is (= "fix" (:task_type f)))
    (is (str/includes? (:broken_source f) "BROKEN"))))

(deftest GEN-FIX-005
  (let [raw (run-raw "f5" [(reply broken) (reply (fx "unit"))])
        a (first raw)]
    (is (= 1 (count raw)))
    (is (= "accepted" (:verify a)))
    (is (false? (get-in a [:generator :fix_written])))
    (is (< (get-in a [:generator :fix_similarity]) 0.1))
    (is (not-any? #(= "fix" (:task_type %)) raw))))

(deftest GEN-FIX-006
  (let [raw (run-raw "f6" [(reply (fx "a"))])
        g (:generator (first raw))]
    (is (= 1 (count raw)))
    (is (not (contains? g :fix_similarity)))
    (is (not (contains? g :fix_written)))))

(deftest GEN-FIX-007
  (let [d (gen {"GEN_FAMILY" "mistral"} "family")
        s (gen {"GEN_FAMILY" "mistral" "GEN_FIX_MIN" "0.25"} "family")]
    (is (= 0 (:exit d)) (:err d))
    (is (str/includes? (:out d) "fix check: Jaccard >= 0.1"))
    (is (str/includes? (:out s) "fix check: Jaccard >= 0.25"))))

(let [{:keys [fail error]} (try (run-tests) (finally (fs/delete-tree R) (fs/delete-tree M)))]
  (System/exit (if (zero? (+ fail error)) 0 1)))
