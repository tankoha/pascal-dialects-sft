;; Tests of the model abort (stage 2, 2026-12-16): gen/gen.bb. Cases:
;; tests/gen/cases/abort.cases.md (GEN-ABORT-NNN). Run: bash tests/gen/run.sh.
;; No network: a fake Ollama on 127.0.0.1 and a fake verifier that rejects a
;; program with a marker.
(require '[clojure.test :refer [deftest is run-tests]]
         '[clojure.string :as str] '[babashka.fs :as fs] '[babashka.process :as p]
         '[cheshire.core :as json] '[org.httpkit.server :as hk])

(def repo (str (fs/parent (fs/parent (fs/parent (fs/absolutize *file*))))))

(def scratch (str (fs/create-dirs (fs/path repo "work"))))
(def R (str (fs/create-temp-dir {:dir scratch :prefix "tmp.gen-abort."})))
;; a pool must lie under data/mistral/ (git-ignored runs/)
(def M (str (fs/create-dirs (fs/path repo "data/mistral/runs" (str "abort-test-" (System/nanoTime))))))

(defn fx [n] (slurp (str repo "/tests/gen/fixtures/copy/" n ".md")))
(defn put [dir rel s] (let [f (fs/path dir rel)] (fs/create-dirs (fs/parent f)) (spit (str f) s) (str f)))

(def ML "mistral.mistral-large-3-675b-instruct")
(def DV "devstral-small-2-64k:latest")

(defn reply [answer]
  (str "### prompt\nWrite it.\n### answer\nThe program:\n\n" answer
       "### expected_stdout\n```text\n3\n2\n1\n```\n### features\nunleashed.generic\n"))

(def broken (str/replace (fx "a") "program Stack;" "program Stack; // BROKEN"))

(def J {:id "unleashed-00007" :dialect "unleashed" :task_type "write" :topic "games"
        :features ["unleashed.generic"] :language "en"})
(def J2 (assoc J :id "unleashed-00008"))

(def entry {:source "data/mistral/runs/s0:unleashed-00070" :generator {:model ML}
            :job (assoc J :id "example-001") :origin_job (assoc J :id "unleashed-00070")
            :features ["unleashed.generic"]
            :reply (reply (fx "b"))})

(def pool-file (put M "pool.jsonl" (str (json/generate-string entry) "\n")))

(def abort-body "{\"error\":\"prediction aborted, token repeat limit reached\"}")
(def other-body "{\"error\":\"model runner has unexpectedly stopped\"}")

(def calls (atom 0)) ; the /api/chat calls of the last run

(defn with-fake-ollama
  ;; REPLIES: a string is a good reply (HTTP 200), a map {:status :body} is
  ;; sent as it is; the last one repeats
  [replies f]
  (let [n calls
        _ (reset! n 0)
        h (fn [req]
            (case (:uri req)
              "/api/tags" {:status 200 :body (json/generate-string {:models [{:name DV :digest "fake"}]})}
              "/api/chat" (let [i (swap! n inc)
                                r (nth replies (min (dec i) (dec (count replies))))]
                            (slurp (:body req))
                            (if (map? r)
                              r
                              {:status 200 :body (json/generate-string {:message {:content r}
                                                                         :prompt_eval_count 1 :eval_count 1
                                                                         :total_duration 1000000})}))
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

(defn lines [f]
  (if (fs/exists? f)
    (mapv #(json/parse-string % true) (remove str/blank? (str/split-lines (slurp f))))
    []))

(defn run-out [n jobs replies & {:keys [env workers]}]
  ;; one worker unless WORKERS; returns {:r the process result :raw :log}
  (with-fake-ollama replies
    (fn [url]
      (let [o (str R "/" n)]
        (put o "jobs.edn" (pr-str jobs))
        (let [r (gen (merge {"GEN_FAMILY" "mistral" "OLLAMA_URL" url "GEN_FEWSHOT_POOL" pool-file "GEN_COPY_CHECK" "0"} env)
                     "run" o fake-verify "1000" (str (or workers 1)))]
          {:r r :raw (lines (str o "/raw.jsonl")) :log (lines (str o "/log.jsonl"))})))))

(deftest GEN-ABORT-001
  (let [{:keys [r raw log]} (run-out "a1" [J J2] [{:status 500 :body abort-body} (reply (fx "a"))])]
    (is (= 0 (:exit r)) (:err r))
    (is (= [["unleashed-00007" "model-abort"] ["unleashed-00008" "accepted"]]
           (mapv (juxt #(get-in % [:job :id]) :verify) raw)))
    (let [l1 (filterv #(= "unleashed-00007" (:job %)) log)]
      (is (= ["model-abort"] (mapv :outcome l1)))
      (is (str/includes? (str (:detail (first l1))) "token repeat limit")))))

(deftest GEN-ABORT-002
  (let [{:keys [r raw log]} (run-out "a2" [J] [(reply broken) {:status 500 :body abort-body}])]
    (is (= 0 (:exit r)) (:err r))
    (is (= ["model-abort"] (mapv :verify raw)))
    (is (= ["compile-error" "model-abort"] (mapv :outcome log)))
    (is (not-any? #(str/ends-with? (str (:id %)) "-fix") raw))))

(deftest GEN-ABORT-003
  (let [{:keys [r raw]} (run-out "a3" [J] [{:status 500 :body other-body}])]
    (is (= 4 (:exit r)))
    (is (str/includes? (:err r) "stopped:"))
    (is (str/includes? (:err r) "ollama failed: HTTP 500"))
    (is (= [] raw))))

(defn jobs-n [n] (mapv #(assoc J :id (format "unleashed-%05d" (inc %))) (range n)))
(def ab {:status 500 :body abort-body})

(deftest GEN-ABORT-004-005
  (let [{:keys [r raw log]} (run-out "a4" (jobs-n 8) [ab])]
    (is (= 4 (:exit r)) (:err r))
    (doseq [s ["stopped:" "5 jobs in a row" "model-abort"]] (is (str/includes? (:err r) s)))
    (is (= [] raw))
    (is (= 5 (count log) @calls)))
  (let [{:keys [r raw]} (run-out "a4" (jobs-n 8) [(reply (fx "a"))])]
    (is (= 0 (:exit r)) (:err r))
    (is (= (for [j (jobs-n 8)] [(:id j) "accepted"])
           (mapv (juxt #(get-in % [:job :id]) :verify) raw)))))

(deftest GEN-ABORT-006
  (let [{:keys [r raw]} (run-out "a6" (jobs-n 9) [ab ab ab ab (reply (fx "a")) ab])]
    (is (= 0 (:exit r)) (:err r))
    (is (= (map :id (jobs-n 9)) (map #(get-in % [:job :id]) raw)))
    (is (= (concat (repeat 4 "model-abort") ["accepted"] (repeat 4 "model-abort")) (map :verify raw)))))

(deftest GEN-ABORT-007
  (let [{:keys [r raw]} (run-out "a7" (jobs-n 4) [ab] :env {"GEN_ABORT_MAX" "2"})]
    (is (= 4 (:exit r)))
    (is (str/includes? (:err r) "2 jobs in a row"))
    (is (= [] raw))
    (is (= 2 @calls))))

(deftest GEN-ABORT-008
  (let [{:keys [r raw]} (run-out "a8" (jobs-n 7) [ab] :env {"GEN_ABORT_MAX" "0"})]
    (is (= 0 (:exit r)) (:err r))
    (is (= (repeat 7 "model-abort") (map :verify raw)))))

(deftest GEN-ABORT-009
  (doseq [v ["x" "-1" "1.5"]]
    (let [{:keys [r raw]} (run-out (str "a9" v) (jobs-n 1) [ab] :env {"GEN_ABORT_MAX" v})]
      (is (= 2 (:exit r)) v)
      (is (str/includes? (:err r) "GEN_ABORT_MAX") v)
      (is (= [] raw))
      (is (= 0 @calls)))))

(deftest GEN-ABORT-010
  (let [{:keys [r raw]} (run-out "a10" (jobs-n 4) [ab ab {:status 500 :body other-body}])]
    (is (= 4 (:exit r)))
    (is (str/includes? (:err r) "ollama failed: HTTP 500"))
    (is (= [["unleashed-00001" "model-abort"] ["unleashed-00002" "model-abort"]]
           (mapv (juxt #(get-in % [:job :id]) :verify) raw)))))

(deftest GEN-ABORT-011
  (let [{:keys [r raw]} (run-out "a11" (jobs-n 12) [ab] :workers 3)]
    (is (= 4 (:exit r)))
    (is (str/includes? (:err r) "5 jobs in a row"))
    (is (= [] raw))
    (is (<= 5 @calls 7) (str @calls))))

(deftest GEN-ABORT-012
  (let [{:keys [r]} (run-out "a12" (jobs-n 8) [ab] :env {"GEN_ABORT_MAX" ""})]
    (is (= 4 (:exit r)))
    (is (= 5 @calls))))

(let [{:keys [fail error]} (try (run-tests) (finally (fs/delete-tree R) (fs/delete-tree M)))]
  (System/exit (if (zero? (+ fail error)) 0 1)))
