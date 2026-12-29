;; Tests of the blank-only wrong output (2026-12-29): gen/gen.bb. Cases:
;; tests/gen/cases/blanks.cases.md (GEN-BLANK-NNN). Run: bash tests/gen/run.sh.
;; No network: a fake Ollama on 127.0.0.1 and a fake verifier that "runs" a
;; program by printing the text of its line `// OUT <printf format>`.
(require '[clojure.test :refer [deftest is run-tests]] '[clojure.edn :as edn]
         '[clojure.string :as str] '[babashka.fs :as fs] '[babashka.process :as p]
         '[cheshire.core :as json] '[org.httpkit.server :as hk])

(def repo (str (fs/parent (fs/parent (fs/parent (fs/absolutize *file*))))))
(def R (str (fs/create-temp-dir {:dir (str (fs/create-dirs (fs/path repo "work"))) :prefix "tmp.gen-blanks."})))
(defn put [dir rel s] (let [f (fs/path dir rel)] (fs/create-dirs (fs/parent f)) (spit (str f) s) (str f)))

(def DV "devstral-small-2-64k:latest")
(def J {:id "fpcdelphi-00007" :dialect "fpc-delphi" :task_type "write" :topic "games"
        :features ["fpcdelphi.class"] :language "en"})

(defn answer [out] (str "```pascal\nprogram P;\n// OUT " out "\nbegin\nend.\n```\n"))
(defn reply [out expected]
  (str "### prompt\nWrite it.\n### answer\n" (answer out)
       "### expected_stdout\n```text\n" expected "\n```\n### features\nfpcdelphi.class\n"))
(def good (reply "3\\n2\\n1\\n" "3\n2\n1"))

;; as the real one leaves it: work/verify/<n>/main is the built program
(def fake-verify
  (let [f (put R "bin/verify"
               (str "#!/bin/bash\nmkdir -p work/verify/1\n"
                    "o=$(sed -n 's/^\\/\\/ OUT //p' main.pas)\n"
                    "if [ \"$o\" = BROKEN ]; then printf 'main.pas\\tfpc-delphi\\t0\\tcompile-error\\tmain.pas(2,1) Error: broken\\n'; exit; fi\n"
                    "printf '#!/bin/bash\\nprintf %q\\n' \"$o\" > work/verify/1/main; chmod +x work/verify/1/main\n"
                    "if work/verify/1/main | cmp -s - main.expected; then r=accepted; else r=wrong-output; fi\n"
                    "printf 'main.pas\\tfpc-delphi\\t0\\t%s\\t\\n' $r\n"))]
    (fs/set-posix-file-permissions f "rwxr-xr-x")
    f))

(def reqs (atom [])) ; the messages of each /api/chat call

(defn gen [env & args]
  (let [env (merge (into {} (remove (fn [[k _]] (str/starts-with? k "GEN_")) (System/getenv)))
                   {"GEN_FAMILY" "mistral" "GEN_FEWSHOT" "0"} env)]
    (apply p/sh {:dir repo :env env :continue true} "bb" (str repo "/gen/gen.bb") args)))

(defn lines [f]
  (if (fs/exists? f) (mapv #(json/parse-string % true) (remove str/blank? (str/split-lines (slurp f)))) []))

(defn run-in [o replies]
  (reset! reqs [])
  (let [h (fn [req]
            (case (:uri req)
              "/api/tags" {:status 200 :body (json/generate-string {:models [{:name DV :digest "fake"}]})}
              "/api/chat" (let [b (json/parse-string (slurp (:body req)) true)
                                n (count (swap! reqs conj (:messages b)))]
                            {:status 200 :body (json/generate-string
                                                {:message {:content (nth replies (min (dec n) (dec (count replies))))}
                                                 :prompt_eval_count 1 :eval_count 1 :total_duration 1000000})})
              {:status 404}))
        s (hk/run-server h {:port 0 :legacy-return-value? false})]
    (try (let [r (gen {"OLLAMA_URL" (str "http://127.0.0.1:" (hk/server-port s))} "run" o fake-verify "1000" "1")]
           {:r r :raw (lines (str o "/raw.jsonl")) :log (lines (str o "/log.jsonl"))})
         (finally (hk/server-stop! s)))))

(defn run-out [n jobs replies]
  (let [o (str R "/" n)] (put o "jobs.edn" (pr-str jobs)) (run-in o replies)))
(defn asked [i] (:content (last (nth @reqs i))))

(deftest GEN-BLANK-001
  (let [{:keys [r raw]} (run-out "b1" [J] [(reply "3 \\n2\\n1\\n" "3\n2\n1") good])]
    (is (= 0 (:exit r)) (:err r))
    (doseq [s ["only in blanks" "\"3 \"" "\"3\"" "Change the program"]] (is (str/includes? (asked 1) s) s))
    (is (= ["accepted"] (mapv :verify raw)))))

(deftest GEN-BLANK-002
  (run-out "b2" [J] [(reply "3\\n2\\n1\\n" "3 \n2\n1") good])
  (is (str/includes? (asked 1) "only in blanks"))
  (is (str/includes? (asked 1) "Correct expected_stdout"))
  (is (not (str/includes? (asked 1) "Change the program"))))

(deftest GEN-BLANK-003
  (run-out "b3" [J] [(reply "3\\n2\\n1" "3\n2\n1") good])
  (doseq [s ["final line break" "Change the program"]] (is (str/includes? (asked 1) s) s)))

(deftest GEN-BLANK-004
  (doseq [[n out] [["b4a" "4\\n2\\n1\\n"] ["b4b" "3 \\n5\\n1\\n"]]]
    (run-out n [J] [(reply out "3\n2\n1") good])
    (is (str/includes? (asked 1) "Decide which is wrong") n)
    (is (not (str/includes? (asked 1) "only in blanks")) n)))

(deftest GEN-BLANK-009
  (run-out "b9" [J] [(reply "3\\r\\n2\\r\\n1\\r\\n" "3\n2\n1") good])
  (doseq [s ["only in blanks" "carriage return" "Change the program"]] (is (str/includes? (asked 1) s) s)))

(def bad (reply "3 \\n2\\n1\\n" "3\n2\n1"))
(def jobs (mapv #(assoc J :id (format "fpcdelphi-%05d" %)) [1 2 3 4]))

(deftest GEN-BLANK-005-006-007-008
  (let [o (str R "/b5") new (str R "/b5-redo")
        {:keys [r]} (run-out "b5" jobs (concat [good] (repeat 4 bad) (repeat 4 (reply "4\\n2\\n1\\n" "3\n2\n1"))
                                               (repeat 4 (reply "BROKEN" "3\n2\n1"))))
        _ (is (= 0 (:exit r)) (:err r))
        _ (is (= ["accepted" "wrong-output" "wrong-output" "compile-error"] (mapv :verify (lines (str o "/raw.jsonl")))))
        files #(mapv (fn [f] (slurp (str o "/" f))) ["jobs.edn" "raw.jsonl" "log.jsonl"])
        before (files)
        r1 (gen {} "redo-blanks" o new)]
    ;; 005
    (is (= 0 (:exit r1)) (:err r1))
    (is (str/includes? (:out r1) "1 "))
    (is (= [(jobs 1)] (when (fs/exists? (str new "/jobs.edn")) (edn/read-string (slurp (str new "/jobs.edn"))))))
    (is (= before (files)))
    ;; 006
    (let [{:keys [r raw]} (run-in new [good]) ms (first @reqs)]
      (is (= 0 (:exit r)) (:err r))
      (is (= 1 (count @reqs)))
      (is (= ["assistant" "user"] (mapv :role (take-last 2 ms))))
      (is (str/includes? (str (:content (last (butlast ms)))) (str/trim (answer "3 \\n2\\n1\\n"))))
      (is (str/includes? (str (:content (last ms))) "only in blanks"))
      (is (= [["accepted" 4 (jobs 1)]] (mapv (juxt :verify #(get-in % [:generator :repair_attempts]) :job) raw)))
      ;; 008
      (let [r2 (run-in new [good])]
        (is (= 0 (count @reqs)))
        (is (= raw (:raw r2)))))
    ;; 007
    (let [keep (slurp (str new "/jobs.edn"))]
      (is (= 2 (:exit (gen {} "redo-blanks" o new))))
      (is (= keep (slurp (str new "/jobs.edn")))))
    (is (= 2 (:exit (gen {} "redo-blanks" o))))
    (run-out "b7" [J] [good])
    (is (= 2 (:exit (gen {} "redo-blanks" (str R "/b7") (str R "/b7-redo")))))
    (is (not (fs/exists? (str R "/b7-redo"))))))

(let [{:keys [fail error]} (try (run-tests) (finally (fs/delete-tree R)))]
  (System/exit (if (zero? (+ fail error)) 0 1)))
