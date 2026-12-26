;; Tests of Oxygene in gen/gen.bb (2026-12-20): the actual output of a
;; wrong-output reply (the runtime pin) and devstral's repair hints. Cases:
;; tests/gen/cases/oxygene.cases.md (GEN-OXY-NNN). Run: bash tests/gen/run.sh.
;; GEN-OXY-003 uses a fake Ollama on 127.0.0.1 and the real verifier and
;; flatpak; it is skipped when they are missing.
(require '[clojure.test :refer [deftest is run-tests]]
         '[clojure.string :as str] '[babashka.fs :as fs] '[babashka.process :as p]
         '[cheshire.core :as json] '[org.httpkit.server :as hk])

(def repo (str (fs/parent (fs/parent (fs/parent (fs/absolutize *file*))))))
(load-file (str repo "/gen/family.bb"))
(load-file (str repo "/gen/oxygene.bb"))

(def scratch (str (fs/create-dirs (fs/path repo "work"))))
(def R (str (fs/create-temp-dir {:dir scratch :prefix "tmp.gen-oxygene."})))
(defn put [dir rel s] (let [f (fs/path dir rel)] (fs/create-dirs (fs/parent f)) (spit (str f) s) (str f)))

(def pilot-config
  "{\n  \"runtimeOptions\": {\n    \"tfm\": \".NETCoreApp,Version=v10.0\",\n    \"framework\": {\n      \"name\": \"Microsoft.NETCore.App\",\n      \"version\": \"10.0.16\"\n    }\n  }\n}")

(deftest GEN-OXY-001
  (is (= (str/replace pilot-config "10.0.16" "10.0.0") (pin-runtime-config pilot-config))))

(deftest GEN-OXY-002
  (is (= "{\"version\":\"10.0.0\"}" (pin-runtime-config "{\"version\":\"10.0.16\"}")))
  (is (= "[{\"version\": \"8.0.0\"}, {\"version\": \"10.0.0\"}]"
         (pin-runtime-config "[{\"version\": \"8.0.3\"}, {\"version\": \"10.0.16\"}]")))
  (is (= "{\"version\": \"10.0.0\"}" (pin-runtime-config "{\"version\": \"10.0.0\"}")))
  (is (= "{\"tfm\": \".NETCoreApp,Version=v10.0\"}" (pin-runtime-config "{\"tfm\": \".NETCoreApp,Version=v10.0\"}")))
  (is (= "" (pin-runtime-config ""))))

;; GEN-OXY-003: one Oxygene job against the real verifier
(def verify-bin (str repo "/work/bin/qlora_verify"))
(def have-oxygene? (and (fs/executable? verify-bin) (fs/which "flatpak")))

(def oxy-program
  (str "```pascal\nnamespace T;\n\ninterface\n\nuses\n  System;\n\ntype\n  Program = public class\n  public\n"
       "    class method Main(args: array of String): Int32;\n  end;\n\nimplementation\n\n"
       "class method Program.Main(args: array of String): Int32;\nbegin\n  writeLn(0);\n  exit 0;\nend;\n\nend.\n```\n"))

(def oxy-reply
  (str "### prompt\nPrint one.\n### answer\nThe program:\n\n" oxy-program
       "### expected_stdout\n```text\n1\n```\n### features\noxygene.class\n"))

(defn with-fake-ollama [reply f]
  (let [bodies (atom [])
        h (fn [req]
            (case (:uri req)
              "/api/tags" {:status 200 :body (json/generate-string {:models [{:name "devstral-small-2-64k:latest" :digest "fake"}]})}
              "/api/chat" (do (swap! bodies conj (json/parse-string (slurp (:body req)) true))
                              {:status 200 :body (json/generate-string {:message {:content reply}
                                                                       :prompt_eval_count 1 :eval_count 1
                                                                       :total_duration 1000000})})
              {:status 404}))
        s (hk/run-server h {:port 0 :legacy-return-value? false})]
    (try (f (str "http://127.0.0.1:" (hk/server-port s)) bodies)
         (finally (hk/server-stop! s)))))

(deftest GEN-OXY-003
  (if-not have-oxygene?
    (do (println "GEN-OXY-003 skipped: no work/bin/qlora_verify or flatpak") (is true))
    (with-fake-ollama oxy-reply
      (fn [url bodies]
        (let [o (str (fs/create-dirs (fs/path repo "data/mistral/runs" (str "oxygene-test-" (System/nanoTime)))))
              _ (spit (str o "/jobs.edn")
                      (pr-str [{:id "oxygene-00001" :dialect "oxygene" :task_type "write" :topic "numbers"
                                :features ["oxygene.class"] :language "en"}]))
              env (merge (into {} (remove (fn [[k _]] (str/starts-with? k "GEN_")) (System/getenv)))
                         {"GEN_FAMILY" "mistral" "OLLAMA_URL" url "GEN_FEWSHOT" "0"})
              r (p/sh {:dir repo :env env :continue true} "bb" (str repo "/gen/gen.bb") "run" o verify-bin "1" "1")
              log (mapv #(json/parse-string % true) (str/split-lines (slurp (str o "/log.jsonl"))))
              a0 (first (filter #(= 0 (:attempt %)) log))
              second-req (str (:content (last (:messages (second @bodies)))))]
          (is (= 0 (:exit r)) (:err r))
          (is (= "wrong-output" (:outcome a0)))
          (is (= "0\n" (:actual a0)))
          (is (str/includes? second-req "The program printed exactly this:\n\n```text\n0\n```") second-req)
          (fs/delete-tree o))))))

;; GEN-OXY-004 to -006: the hints
(def fam (read-family repo "mistral"))
(def merged (get (hints repo fam) "oxygene"))
(def shared-only (get (hints repo (assoc fam :hints {})) "oxygene"))
(defn pick [hs msg] (some (fn [[re h]] (when (re-find re msg) h)) hs))

(deftest GEN-OXY-004
  (is (str/includes? (str (pick merged "E: \"then\" expected, got binary integer number [Program.pas (23)]")) "`mod`"))
  (is (str/includes? (str (pick merged "E: -> expected but => found [Program.pas (24)]")) "`x -> x * 2`"))
  (doseq [m ["E: Unknown identifier \"Sqrt\" [Program.pas (17)]" "E: Unknown identifier \"Truncate\" [Program.pas (17)]"]]
    (is (str/includes? (str (pick merged m)) "`Math.Sqrt(x)`") m)))

(deftest GEN-OXY-005
  (doseq [m ["(E62) Semicolon (;) expected, got \"implementation\""
             "(E1) \"implementation\" or interface section members expected"
             "(E1) identifier expected, got \"result\""
             "(E111) cannot find operator to evaluate \"T\" + \"T\""
             "cannot find operator to evaluate \"Integer\" +="
             "(E28) Unknown identifier \"base\""
             "(E1) identifier expected, got \"set\""]]
    (is (some? (pick shared-only m)) m)
    (is (= (pick shared-only m) (pick merged m)) m))
  (is (str/includes? (pick merged "(E28) Unknown identifier \"base\"") "`inherited`")))

(deftest GEN-OXY-006
  (let [r (p/sh {:dir repo :env (assoc (into {} (System/getenv)) "GEN_FAMILY" "mistral") :continue true}
                "bb" (str repo "/gen/gen.bb") "family")]
    (is (= 0 (:exit r)) (:err r))
    (is (str/includes? (:out r) "repair hints fpc-delphi 50, objfpc 15, oxygene 10, unleashed 5") (:out r))))

(let [{:keys [fail error]} (try (run-tests) (finally (fs/delete-tree R)))]
  (System/exit (if (zero? (+ fail error)) 0 1)))
