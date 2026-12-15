;; Tests of the copy gate (stage 1 follow-up, 2026-12-15): gen/copy.bb and
;; its use in gen/gen.bb. Cases: tests/gen/cases/copy.cases.md
;; (GEN-COPY-NNN). Run: bash tests/gen/run.sh. No network: the CLI cases use
;; a fake Ollama on 127.0.0.1 and a fake verifier script.
(require '[clojure.test :refer [deftest is testing run-tests]]
         '[clojure.string :as str] '[babashka.fs :as fs] '[babashka.process :as p]
         '[cheshire.core :as json] '[org.httpkit.server :as hk])

(def repo (str (fs/parent (fs/parent (fs/parent (fs/absolutize *file*))))))
(load-file (str repo "/gen/copy.bb"))

(def scratch (str (fs/create-dirs (fs/path repo "work"))))
(def R (str (fs/create-temp-dir {:dir scratch :prefix "tmp.gen-copy."})))
;; a pool must lie under data/mistral/ (git-ignored runs/)
(def M (str (fs/create-dirs (fs/path repo "data/mistral/runs" (str "copy-test-" (System/nanoTime))))))

(defn fx [n] (slurp (str repo "/tests/gen/fixtures/copy/" n ".md")))
(defn put [dir rel s] (let [f (fs/path dir rel)] (fs/create-dirs (fs/parent f)) (spit (str f) s) (str f)))
(defn j6 [x] (format "%.6f" (double x)))

(def ML "mistral.mistral-large-3-675b-instruct")
(def DV "devstral-small-2-64k:latest")

(deftest GEN-COPY-001
  (doseq [[a b want] [["a" "a" "1.000000"] ["a" "a-renamed" "1.000000"] ["a" "b" "0.118644"]
                      ["b" "a" "0.118644"] ["a" "c" "0.000000"] ["c" "c-crlf" "1.000000"]
                      ["unit" "unit" "1.000000"] ["unit" "a" "0.008850"] ["short" "short" "0.000000"]
                      ["none" "none" "0.000000"] ["a" "none" "0.000000"] ["a" "a-extended" "0.790123"]
                      ["a" "a-rewritten" "0.280000"] ["c" "c-upper" "1.000000"]]]
    (is (= want (j6 (similarity (fx a) (fx b)))) (str a "/" b))))

(defn reply [answer]
  (str "### prompt\nWrite it.\n### answer\nThe program:\n\n" answer
       "### expected_stdout\n```text\n3\n2\n1\n```\n### features\nunleashed.generic\n"))

(deftest GEN-COPY-002
  (is (= (str "The program:\n\n" (fx "a")) (reply-answer (reply (fx "a")))))
  (is (not (str/includes? (reply-answer (reply (fx "a"))) "```text")))
  (is (= "" (reply-answer "### prompt\nx\n### features\ny\n"))))

(defn ex [n fixture] {:source (str "data/m/runs/s0:unleashed-0000" n) :reply (reply (fx fixture))})

(deftest GEN-COPY-003
  (let [h (copy-hit (fx "a") [(ex 1 "a-rewritten") (ex 2 "a-extended") (ex 3 "a")])]
    (is (= 3 (:n h)))
    (is (= "data/m/runs/s0:unleashed-00003" (:source h)))
    (is (= "1.000000" (j6 (:j h)))))
  (is (nil? (copy-hit (fx "a") [(ex 1 "a-rewritten")])))
  (is (nil? (copy-hit (fx "a") [])))
  (is (= 1 (:n (copy-hit* [[{:source "s1"} 0.5] [{:source "s2"} 0.5]]))))
  (is (nil? (copy-hit* [[{:source "s1"} 0.499999]]))))

(deftest GEN-COPY-004
  (is (= "answer is 0.988 similar to example 2 (data/mistral/runs/stage0:unleashed-00070)"
         (copy-detail {:n 2 :source "data/mistral/runs/stage0:unleashed-00070" :j 0.98765}))))

;; ---- CLI ----

(def J {:id "unleashed-00007" :dialect "unleashed" :task_type "write" :topic "games"
        :features ["unleashed.generic" "unleashed.class"] :language "en"})

(def entry {:source "data/mistral/runs/s0:unleashed-00070" :generator {:model ML}
            :job (assoc J :id "example-001" :topic "containers")
            :origin_job (assoc J :id "unleashed-00070" :topic "containers")
            :features ["unleashed.generic" "unleashed.class"]
            :reply (reply (fx "a"))})

(def pool-file (put M "pool.jsonl" (str (json/generate-string entry) "\n")))

(defn with-fake-ollama [replies f]
  ;; the n-th chat call gets the n-th reply (the last one repeats)
  (let [bodies (atom [])
        h (fn [req]
            (case (:uri req)
              "/api/tags" {:status 200 :body (json/generate-string {:models [{:name DV :digest "fake"}]})}
              "/api/chat" (let [b (json/parse-string (slurp (:body req)) true)
                                n (count (swap! bodies conj b))]
                            {:status 200 :body (json/generate-string {:message {:content (nth replies (min (dec n) (dec (count replies))))}
                                                                     :prompt_eval_count 1 :eval_count 1
                                                                     :total_duration 1000000})})
              {:status 404}))
        s (hk/run-server h {:port 0 :legacy-return-value? false})]
    (try (f (str "http://127.0.0.1:" (hk/server-port s)) bodies)
         (finally (hk/server-stop! s)))))

(def fake-verify
  (let [f (put R "bin/verify" "#!/bin/bash\nprintf 'main.pas\\tunleashed\\t0\\taccepted\\t\\n'\n")]
    (fs/set-posix-file-permissions f "rwxr-xr-x")
    f))

(defn gen [env & args]
  (let [env (merge (into {} (remove (fn [[k _]] (str/starts-with? k "GEN_")) (System/getenv))) env)]
    (apply p/sh {:dir repo :env env :continue true} "bb" (str repo "/gen/gen.bb") args)))

(defn run-out [n] (let [o (str R "/" n)] (put o "jobs.edn" (pr-str [J])) o))
(defn lines [f] (mapv #(json/parse-string % true) (str/split-lines (slurp f))))

(deftest GEN-COPY-005
  (with-fake-ollama [(reply (fx "a-renamed")) (reply (fx "b"))]
    (fn [url bodies]
      (let [o (run-out "o5")
            r (gen {"GEN_FAMILY" "mistral" "OLLAMA_URL" url "GEN_FEWSHOT_POOL" pool-file "GEN_COPY_REPAIR" "1"} "run" o fake-verify)
            log (lines (str o "/log.jsonl"))
            raw (first (lines (str o "/raw.jsonl")))
            last-user (:content (last (:messages (second @bodies))))]
        (is (= 0 (:exit r)) (:err r))
        (is (= ["copy" "accepted"] (mapv :outcome log)))
        (is (= "answer is 1.000 similar to example 1 (data/mistral/runs/s0:unleashed-00070)" (:detail (first log))))
        (is (= 2 (count @bodies)))
        (is (str/includes? last-user "copy"))
        (is (str/includes? last-user "example 1"))
        (is (= "accepted" (:verify raw)))
        (is (true? (get-in raw [:generator :copy_check])))))))

(deftest GEN-COPY-006
  (with-fake-ollama [(reply (fx "a-renamed"))]
    (fn [url bodies]
      (let [o (run-out "o6")
            r (gen {"GEN_FAMILY" "mistral" "OLLAMA_URL" url "GEN_FEWSHOT_POOL" pool-file "GEN_COPY_CHECK" "0"}
                   "run" o fake-verify)
            raw (first (lines (str o "/raw.jsonl")))]
        (is (= 0 (:exit r)) (:err r))
        (is (= 1 (count @bodies)))
        (is (= "accepted" (:verify raw)))
        (is (false? (get-in raw [:generator :copy_check])))))))

(deftest GEN-COPY-007
  (let [on (gen {"GEN_FAMILY" "mistral"} "family")
        off (gen {"GEN_FAMILY" "mistral" "GEN_COPY_CHECK" "0"} "family")]
    (is (= 0 (:exit on)) (:err on))
    (is (str/includes? (:out on) "copy check on (Jaccard >= 0.5)"))
    (is (str/includes? (:out off) "copy check off"))))

(deftest GEN-COPY-008
  (let [h {:n 1 :example "example-001" :source "s" :j 0.598}
        t (copy-repair-text h nil)
        t2 (copy-repair-text h h)
        t3 (copy-repair-text {:n 2 :example "example-014" :source "s" :j 1.0} h)]
    (doseq [s ["example 1" "example-001" "0.598" "0.5" "copy" "extend or convert" "Return the whole reply"]]
      (is (str/includes? t s) s))
    (is (not (str/includes? t "previous reply")))
    (is (str/includes? t2 "Your previous reply was a copy too"))
    (doseq [s ["example 2" "example-014" "1.000"]]
      (is (str/includes? t3 s) s))
    (is (not (str/includes? t3 "previous reply")))))

(deftest GEN-COPY-009
  (with-fake-ollama [(reply (fx "a-renamed")) (reply (fx "b"))]
    (fn [url bodies]
      (let [o (run-out "o9")
            r (gen {"GEN_FAMILY" "mistral" "OLLAMA_URL" url "GEN_FEWSHOT_POOL" pool-file "GEN_COPY_REPAIR" "1"} "run" o fake-verify)
            last-user (get-in (last (:messages (second @bodies))) [:content])]
        (is (= 0 (:exit r)) (:err r))
        (is (= (copy-repair-text {:n 1 :example "example-001" :j 1.0} nil) last-user))
        (is (str/includes? last-user "example-001"))
        (is (str/includes? last-user "1.000"))
        (is (not (str/includes? last-user "was not accepted")))))))

(deftest GEN-COPY-010
  (with-fake-ollama [(reply (fx "a-renamed")) (reply (fx "b"))]
    (fn [url bodies]
      (let [o (run-out "o10")
            r (gen {"GEN_FAMILY" "mistral" "OLLAMA_URL" url "GEN_FEWSHOT_POOL" pool-file} "run" o fake-verify)
            log (lines (str o "/log.jsonl"))
            raw (lines (str o "/raw.jsonl"))]
        (is (= 0 (:exit r)) (:err r))
        (is (= 1 (count @bodies)))
        (is (= [["copy" 0]] (mapv (juxt :outcome :attempt) log)))
        (is (= ["copy"] (mapv :verify raw)))
        (is (false? (get-in (first raw) [:generator :copy_repair]))))))
  (with-fake-ollama [(reply (fx "a-renamed")) (reply (fx "b"))]
    (fn [url _]
      (let [o (run-out "o10r")
            r (gen {"GEN_FAMILY" "mistral" "OLLAMA_URL" url "GEN_FEWSHOT_POOL" pool-file "GEN_COPY_REPAIR" "1"} "run" o fake-verify)]
        (is (= 0 (:exit r)) (:err r))
        (is (true? (get-in (first (lines (str o "/raw.jsonl"))) [:generator :copy_repair])))))))

(deftest GEN-COPY-011
  (let [off (gen {"GEN_FAMILY" "mistral"} "family")
        on (gen {"GEN_FAMILY" "mistral" "GEN_COPY_REPAIR" "1"} "family")]
    (is (= 0 (:exit off)) (:err off))
    (is (str/includes? (:out off) "copy check on (Jaccard >= 0.5), no repair"))
    (is (str/includes? (:out on) "copy check on (Jaccard >= 0.5), repaired"))))

(let [{:keys [fail error]} (try (run-tests) (finally (fs/delete-tree R) (fs/delete-tree M)))]
  (System/exit (if (zero? (+ fail error)) 0 1)))
