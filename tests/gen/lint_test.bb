;; Tests of rawpaco in the driver (T27): gen/lint.bb and the CLI of
;; gen/gen.bb. Cases: tests/gen/cases/lint.cases.md (GEN-LINT-NNN). Run:
;; bash tests/gen/run.sh. No network: fake Ollama, fake verifier, fake
;; rawpaco; GEN-LINT-013 runs the real rawpaco only with GEN_TEST_RAWPACO.
(require '[clojure.test :refer [deftest is testing run-tests]]
         '[clojure.string :as str] '[babashka.fs :as fs] '[babashka.process :as p]
         '[cheshire.core :as json] '[org.httpkit.server :as hk])

(def repo (str (fs/parent (fs/parent (fs/parent (fs/absolutize *file*))))))
(load-file (str repo "/gen/family.bb"))
(load-file (str repo "/gen/lint.bb"))

(def scratch (str (fs/create-dirs (fs/path repo "work"))))
(def R (str (fs/create-temp-dir {:dir scratch :prefix "tmp.gen-lint."})))

(defn put [rel s] (let [f (fs/path R rel)] (fs/create-dirs (fs/parent f)) (spit (str f) s) (str f)))
(defn thrown-msg [f] (try (f) nil (catch clojure.lang.ExceptionInfo e (ex-message e))))
(defn exe [rel s] (let [f (put rel s)] (fs/set-posix-file-permissions f "rwxr-xr-x") f))

(def DV "devstral-small-2-64k:latest")
(def nine ["RAWPACO-MEM-001" "RAWPACO-MEM-002" "RAWPACO-MEM-003" "RAWPACO-MEM-004" "RAWPACO-MEM-005"
           "RAWPACO-DEFENSE-001" "RAWPACO-SEC-001" "RAWPACO-SEC-002" "RAWPACO-HALLUC-001"])
(def five ["RAWPACO-MEM-001" "RAWPACO-MEM-003" "RAWPACO-MEM-004" "RAWPACO-MEM-005" "RAWPACO-DEFENSE-001"])
(def banner "rawpaco 0.0.1-dev - FPC/Lazarus Pascal lint tool (tree-sitter-pascal based)\n")

(defn hit-json [rule file line msg sev]
  {:ruleId rule :file file :line line :column 3 :severity sev :message msg})

(deftest GEN-LINT-001
  (is (= [{:rule "RAWPACO-DEFENSE-001" :file "main.pas" :line 9 :column 3 :severity "error" :message "m"}]
         (parse-output (str banner (json/generate-string [(hit-json "RAWPACO-DEFENSE-001" "/x/y/main.pas" 9 "m" "error")]) "\n"))))
  (is (= [] (parse-output (str banner "[]\n"))))
  (is (= [] (parse-output "[]")))
  (is (some? (thrown-msg #(parse-output "garbage"))))
  (is (some? (thrown-msg #(parse-output banner)))))

(deftest GEN-LINT-002
  (let [hs (mapv (fn [r] {:rule r :file "main.pas" :line 1}) (conj nine "rawpaco-mem-001"))]
    (is (= five (mapv :rule (gate-hits hs))))))

(deftest GEN-LINT-003
  (is (= (str "RAWPACO-MEM-003 main.pas:6 \"L\" (TStringList) is never freed; "
              "RAWPACO-DEFENSE-001 Shapes.pas:9 except block is empty")
         (lint-detail [{:rule "RAWPACO-MEM-003" :file "main.pas" :line 6 :message "\"L\" (TStringList) is never freed"}
                       {:rule "RAWPACO-DEFENSE-001" :file "Shapes.pas" :line 9 :message "except block is empty"}]))))

;; fakes
(def fake-verify (exe "bin/verify" "#!/bin/bash\nprintf 'main.pas\\tx\\t0\\taccepted\\t\\n'\n"))

(def fake-rawpaco
  ;; the probe (no main.pas argument) prints [] or, with FAKE_RAWPACO_PROBE_EXIT,
  ;; refuses a rule; a lint call is logged and counted; it prints
  ;; FAKE_RAWPACO_OUT while the count is at most FAKE_RAWPACO_HITS_UNTIL
  (exe "bin/rawpaco"
       (str "#!/bin/bash\n"
            "printf '%s' '" banner "'\n"
            "case \" $* \" in *\" main.pas \"*) ;; *)\n"
            "  if [ \"${FAKE_RAWPACO_PROBE_EXIT:-0}\" != 0 ]; then echo 'error: unknown rule id in --only: RAWPACO-MEM-005'; exit 2; fi\n"
            "  echo '[]'; exit 0;; esac\n"
            "[ -n \"${FAKE_RAWPACO_LOG:-}\" ] && echo \"$*\" >> \"$FAKE_RAWPACO_LOG\"\n"
            "if [ -n \"${FAKE_RAWPACO_FAIL:-}\" ]; then echo \"$FAKE_RAWPACO_FAIL\"; exit \"${FAKE_RAWPACO_FAIL_EXIT:-2}\"; fi\n"
            "n=$(( $(cat \"$FAKE_RAWPACO_COUNT\" 2>/dev/null || echo 0) + 1 )); echo $n > \"$FAKE_RAWPACO_COUNT\"\n"
            "if [ -n \"${FAKE_RAWPACO_OUT:-}\" ] && [ \"$n\" -le \"${FAKE_RAWPACO_HITS_UNTIL:-999}\" ]; then cat \"$FAKE_RAWPACO_OUT\"; echo; exit 1; fi\n"
            "echo '[]'\n")))

(defn reply [with-unit?]
  (str "### prompt\nDummy.\n### answer\n"
       (when with-unit? "```pascal\nunit Shapes;\ninterface\nimplementation\nend.\n```\n")
       "```pascal\nprogram P;\nbegin\nend.\n```\n"
       "### expected_stdout\n```text\n```\n### features\nunleashed.class\n"))

(defn with-fake-ollama [text f]
  (let [bodies (atom [])
        h (fn [req]
            (case (:uri req)
              "/api/tags" {:status 200 :body (json/generate-string {:models [{:name DV :digest "fake"}]})}
              "/api/chat" (do (swap! bodies conj (json/parse-string (slurp (:body req)) true))
                              {:status 200 :body (json/generate-string {:message {:content text} :prompt_eval_count 1
                                                                       :eval_count 1 :total_duration 1000000})})
              {:status 404}))
        s (hk/run-server h {:port 0 :legacy-return-value? false})]
    (try (f (str "http://127.0.0.1:" (hk/server-port s)) bodies)
         (finally (hk/server-stop! s)))))

(defn gen [opts & args]
  (let [env (merge (into {} (remove (fn [[k _]] (or (str/starts-with? k "GEN_") (str/starts-with? k "FAKE_")))
                                    (System/getenv)))
                   {"OLLAMA_URL" "http://127.0.0.1:9" "GEN_FAMILY" "mistral" "GEN_FEWSHOT" "0"} (:env opts))]
    (apply p/sh {:dir (or (:dir opts) repo) :env env :continue true} "bb" (str repo "/gen/gen.bb") args)))

(def J {:id "unleashed-00001" :dialect "unleashed" :task_type "write" :topic "games"
        :features ["unleashed.class"] :language "en"})

(defn lines [f] (if (fs/exists? f) (mapv #(json/parse-string % true) (remove str/blank? (str/split-lines (slurp f)))) []))

(defn run-case
  ;; one run of job (default J) in a fresh OUT; returns the run's facts
  [n env & {:keys [job unit? dir]}]
  (let [o (str R "/" n) cnt (str o ".count") log (str o ".rawpaco")]
    (put (str n "/jobs.edn") (pr-str [(or job J)]))
    (with-fake-ollama (reply unit?)
      (fn [url bodies]
        (let [r (gen {:dir dir :env (merge {"OLLAMA_URL" url "FAKE_RAWPACO_COUNT" cnt "FAKE_RAWPACO_LOG" log} env)}
                     "run" o fake-verify)]
          {:r r :raw (lines (str o "/raw.jsonl")) :log (lines (str o "/log.jsonl")) :bodies @bodies
           :calls (if (fs/exists? log) (str/split-lines (slurp log)) [])})))))

(def defense-out (put "out/defense.json" (json/generate-string [(hit-json "RAWPACO-DEFENSE-001" "/w/main.pas" 9 "except block is empty" "error")])))
(def mem3-out (put "out/mem3.json" (json/generate-string [(hit-json "RAWPACO-MEM-003" "/w/main.pas" 6 "\"L\" is never freed" "warning")])))
(def report-out (put "out/report.json" (json/generate-string [(hit-json "RAWPACO-MEM-002" "/w/main.pas" 7 "free outside finally" "warning")
                                                              (hit-json "RAWPACO-HALLUC-001" "/w/main.pas" 8 "no such API" "error")])))
(def sha (str/trim (first (str/split (:out (p/sh "sha256sum" fake-rawpaco)) #" "))))

(deftest GEN-LINT-004
  (doseq [env [{} {"GEN_RAWPACO" ""}]]
    (let [{:keys [r raw calls]} (run-case (str "c4-" (count env)) env)]
      (is (= 0 (:exit r)) (:err r))
      (is (= "accepted" (:verify (first raw))))
      (is (not (contains? (first raw) :lint)))
      (is (= [] calls)))))

(deftest GEN-LINT-005
  (let [{:keys [r raw calls]} (run-case "c5" {"GEN_RAWPACO" fake-rawpaco} :unit? true)
        l (:lint (first raw))]
    (is (= 0 (:exit r)) (:err r))
    (is (= "accepted" (:verify (first raw))))
    (is (re-matches #"[0-9a-f]{7}(-dirty)?|unknown" (str (:rawpaco l))))
    (is (= sha (:rawpaco_sha256 l)))
    (is (= nine (:rules l)))
    (is (= five (:gate l)))
    (is (true? (:reject l)))
    (is (= [] (:hits l)))
    (is (= [(str "--format=json --fail-on=warning --only=" (str/join "," nine) " Shapes.pas main.pas")] calls))))

(deftest GEN-LINT-006
  (let [{:keys [r raw log bodies]} (run-case "c6" {"GEN_RAWPACO" fake-rawpaco "FAKE_RAWPACO_OUT" defense-out
                                                   "FAKE_RAWPACO_HITS_UNTIL" "1"})
        d "RAWPACO-DEFENSE-001 main.pas:9 except block is empty"]
    (is (= 0 (:exit r)) (:err r))
    (is (= [["lint" d] ["accepted" ""]] (mapv (juxt :outcome :detail) log)))
    (is (= 2 (count bodies)))
    (is (str/includes? (:content (last (:messages (second bodies)))) d))
    (is (= "accepted" (:verify (first raw))))
    (is (= 1 (get-in (first raw) [:generator :repair_attempts])))
    (is (= [] (get-in (first raw) [:lint :hits])))))

(deftest GEN-LINT-007
  (let [{:keys [r raw log]} (run-case "c7" {"GEN_RAWPACO" fake-rawpaco "FAKE_RAWPACO_OUT" mem3-out "GEN_RAWPACO_REJECT" "1"})]
    (is (= 0 (:exit r)) (:err r))
    (is (= ["lint" "lint" "lint" "lint"] (mapv :outcome log)))
    (is (= "lint" (:verify (first raw))))
    (is (= ["RAWPACO-MEM-003"] (mapv :rule (get-in (first raw) [:lint :hits]))))))

(deftest GEN-LINT-008
  (let [{:keys [r raw log]} (run-case "c8" {"GEN_RAWPACO" fake-rawpaco "FAKE_RAWPACO_OUT" mem3-out "GEN_RAWPACO_REJECT" "0"})]
    (is (= 0 (:exit r)) (:err r))
    (is (= ["accepted"] (mapv :outcome log)))
    (is (= "accepted" (:verify (first raw))))
    (is (false? (get-in (first raw) [:lint :reject])))
    (is (= [{:rule "RAWPACO-MEM-003" :file "main.pas" :line 6 :column 3 :severity "warning" :message "\"L\" is never freed"}]
           (get-in (first raw) [:lint :hits])))))

(deftest GEN-LINT-009
  (let [{:keys [r raw log]} (run-case "c9" {"GEN_RAWPACO" fake-rawpaco "FAKE_RAWPACO_OUT" report-out})]
    (is (= 0 (:exit r)) (:err r))
    (is (= ["accepted"] (mapv :outcome log)))
    (is (= ["RAWPACO-MEM-002" "RAWPACO-HALLUC-001"] (mapv :rule (get-in (first raw) [:lint :hits]))))))

(deftest GEN-LINT-010
  (let [plain (put "bin/plain" "#!/bin/bash\necho\n")
        cases [[{"GEN_RAWPACO" (str R "/bin/none")} "GEN_RAWPACO"]
               [{"GEN_RAWPACO" plain} "GEN_RAWPACO"]
               [{"GEN_RAWPACO" "rawpaco-not-on-path-t27"} "GEN_RAWPACO"]
               [{"GEN_RAWPACO" fake-rawpaco "GEN_RAWPACO_REJECT" "2"} "GEN_RAWPACO_REJECT"]
               [{"GEN_RAWPACO" fake-rawpaco "GEN_RAWPACO_REJECT" "yes"} "GEN_RAWPACO_REJECT"]
               [{"GEN_RAWPACO" fake-rawpaco "GEN_RAWPACO_REJECT" "1 "} "GEN_RAWPACO_REJECT"]
               [{"GEN_RAWPACO" fake-rawpaco "FAKE_RAWPACO_PROBE_EXIT" "2"} "unknown rule id in --only"]]]
    (doseq [[i [env msg]] (map-indexed vector cases)]
      (let [{:keys [r raw bodies]} (run-case (str "c10-" i) env)]
        (is (= 2 (:exit r)) (pr-str env))
        (is (str/includes? (:err r) msg) (pr-str env (:err r)))
        (is (= [] raw))
        (is (= [] bodies))))))

(deftest GEN-LINT-011
  (let [rel (str (fs/relativize repo fake-rawpaco))
        path (str (fs/parent fake-rawpaco) ":" (System/getenv "PATH"))]
    (doseq [[n env] [["abs" {"GEN_RAWPACO" fake-rawpaco}]
                     ["rel" {"GEN_RAWPACO" rel}]
                     ["bare" {"GEN_RAWPACO" "rawpaco" "PATH" path}]]]
      (let [{:keys [r raw]} (run-case (str "c11-" n) env)]
        (is (= 0 (:exit r)) (str n " " (:err r)))
        (is (= sha (get-in (first raw) [:lint :rawpaco_sha256])) n)))))

(deftest GEN-LINT-012
  (doseq [[n env] [["exit2" {"FAKE_RAWPACO_FAIL" "error: something" "FAKE_RAWPACO_FAIL_EXIT" "2"}]
                   ["nojson" {"FAKE_RAWPACO_FAIL" "no json here" "FAKE_RAWPACO_FAIL_EXIT" "0"}]]]
    (let [{:keys [r raw]} (run-case (str "c12-" n) (assoc env "GEN_RAWPACO" fake-rawpaco))]
      (is (= 4 (:exit r)) n)
      (is (str/includes? (:err r) "rawpaco failed") (str n " " (:err r)))
      (is (= [] raw) n))))

(def leaky
  (str "{$mode objfpc}{$H+}\nprogram T;\nuses Classes, SysUtils;\nvar L: TStringList;\nbegin\n"
       "  L := TStringList.Create;\n  try\n    L.Add('x');\n  except\n  end;\n  WriteLn(L.Count);\nend.\n"))
(def clean
  (str "{$mode objfpc}{$H+}\nprogram T;\nuses Classes, SysUtils;\nvar L: TStringList;\nbegin\n"
       "  L := TStringList.Create;\n  try\n    L.Add('x');\n    WriteLn(L.Count);\n  finally\n    L.Free;\n  end;\nend.\n"))

(deftest GEN-LINT-013
  (if-let [bin (System/getenv "GEN_TEST_RAWPACO")]
    (let [d1 (str (fs/create-dirs (fs/path R "r13a"))) d2 (str (fs/create-dirs (fs/path R "r13b")))]
      (spit (str d1 "/main.pas") leaky)
      (spit (str d2 "/main.pas") clean)
      (let [hs (lint-files bin d1 ["main.pas"])]
        (is (= #{["RAWPACO-DEFENSE-001" 9] ["RAWPACO-MEM-003" 6]} (set (map (juxt :rule :line) hs))))
        (is (= 2 (count (gate-hits hs)))))
      (is (= [] (lint-files bin d2 ["main.pas"])))
      (is (re-matches #"[0-9a-f]{7}(-dirty)?" (rawpaco-commit bin))))
    (println "GEN-LINT-013 skipped (GEN_TEST_RAWPACO not set)")))

(deftest GEN-LINT-014
  (let [oxy (assoc J :id "oxygene-00001" :dialect "oxygene" :features ["oxygene.class"])
        {:keys [r raw calls]} (run-case "c14" {"GEN_RAWPACO" fake-rawpaco} :job oxy)]
    (is (= 0 (:exit r)) (:err r))
    (is (= "accepted" (:verify (first raw))))
    (is (not (contains? (first raw) :lint)))
    (is (= [] calls))))

(deftest GEN-LINT-015
  (let [r (gen {:env {"GEN_RAWPACO" fake-rawpaco}} "family")]
    (is (= 0 (:exit r)) (:err r))
    (is (re-find (re-pattern (str "(?m)^rawpaco " (java.util.regex.Pattern/quote fake-rawpaco)
                                  " ([0-9a-f]{7}(-dirty)?|unknown) reject 1$"))
                 (:out r))))
  (let [r (gen {} "family")]
    (is (str/includes? (:out r) "\nrawpaco -\n"))))

(let [{:keys [fail error]} (try (run-tests) (finally (fs/delete-tree R)))]
  (System/exit (if (zero? (+ fail error)) 0 1)))
