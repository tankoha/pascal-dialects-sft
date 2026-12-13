;; Tests of the generator families (T29): gen/family.bb and the guard of
;; gen/gen.bb. Cases: tests/gen/cases/family.cases.md (GEN-FAM-NNN). Run:
;; bash tests/gen/run.sh. No network call, no verifier.
(require '[clojure.test :refer [deftest is testing run-tests]]
         '[clojure.string :as str] '[babashka.fs :as fs] '[babashka.process :as p]
         '[cheshire.core :as json])

(def repo (str (fs/parent (fs/parent (fs/parent (fs/absolutize *file*))))))
(load-file (str repo "/gen/family.bb"))

(def scratch (str (fs/create-dirs (fs/path repo "work"))))
(def R (str (fs/create-temp-dir {:dir scratch :prefix "tmp.gen-family."})))

(defn put [rel s] (let [f (fs/path R rel)] (fs/create-dirs (fs/parent f)) (spit (str f) s) (str f)))
(defn jl [& os] (str/join (map #(str (json/generate-string %) "\n") os)))

(def ML "mistral.mistral-large-3-675b-instruct")
(def DV "devstral-small-2-64k:latest")
(def QW "qwen3.8-27b-128k:latest")

(put "data/m/family.edn"
     (pr-str {:family "m" :historical false :allow ["^mistral\\." "^devstral"]
              :gen-model "ollama:devstral-small-2-64k:latest" :pool "data/m/pools/p.jsonl" :hints {}}))
(put "data/q/family.edn"
     (pr-str {:family "q" :historical true :allow ["^qwen" "^mistral\\."] :gen-model nil :pool nil :hints {}}))
(fs/create-dirs (fs/path R "data/mx/runs/r1"))   ; a directory without family.edn
(put "data/m/pools/p.jsonl" (jl {:source "data/m/runs/r9:unleashed-00001" :generator {:model ML} :job {:id "example-01"}}))

;; relative paths are relative to the process's working directory, the
;; repository (run.sh): RR is R relative to it
(def RR (str (fs/relativize repo R)))

(defn thrown-msg [f] (try (f) nil (catch clojure.lang.ExceptionInfo e (ex-message e))))

(deftest GEN-FAM-001
  (let [f (read-family R "m")]
    (is (= "m" (:family f)))
    (is (= ["^mistral\\." "^devstral"] (mapv str (:allow-re f))))
    (is (= "data/m/pools/p.jsonl" (:pool f)))
    (is (= "ollama:devstral-small-2-64k:latest" (:gen-model f)))))

(deftest GEN-FAM-002
  (doseq [n ["M" "MISTRAL" "m " "../m" "x" "mx" nil]]
    (let [m (thrown-msg #(read-family R n))]
      (is (some? m) (pr-str n))
      (is (str/includes? (str m) "(known: m, q)") (pr-str n)))))

(deftest GEN-FAM-003
  (do
    (is (= "m" (family-of-path R (str RR "/data/m/runs/r1"))))
    (is (= "m" (family-of-path R (str R "/data/m/runs/r1"))))
    (is (= "m" (family-of-path R (str R "/data/m/runs/../runs/r1"))))
    (is (nil? (family-of-path R (str R "/data/m/runs"))))
    (is (nil? (family-of-path R (str R "/data/mx/runs/r1"))))
    (is (nil? (family-of-path R (str R "/data/m/pools/x"))))
    (is (nil? (family-of-path R "/tmp/x")))
    (is (nil? (family-of-path R "r1")))))

(deftest GEN-FAM-004
  (do
    (let [um (str RR "/data/m/runs/r1") uq (str RR "/data/q/runs/r1") outside "/tmp/x"
          need "needs GEN_FAMILY=<family> or an OUT under data/<family>/runs/"]
      (is (= "m" (resolve-family R nil um)))
      (is (= "m" (resolve-family R "m" outside)))
      (is (= "m" (resolve-family R "m" nil)))
      (is (= "GEN_FAMILY=m but OUT is in family q" (thrown-msg #(resolve-family R "m" uq))))
      (is (str/includes? (str (thrown-msg #(resolve-family R nil outside))) need))
      (is (str/includes? (str (thrown-msg #(resolve-family R nil nil))) need))
      (is (str/starts-with? (str (thrown-msg #(resolve-family R "M" um))) "unknown family \"M\"")))))

(deftest GEN-FAM-005
  (let [f (read-family R "m")]
    (is (= [true true false false false false false false false]
           (mapv #(model-allowed? f %)
                 [ML DV QW "Mistral.x" "MISTRAL.X" "xmistral.y" "ollama:devstral-small-2-64k:latest" nil ""])))))

(deftest GEN-FAM-006
  (do
    (let [f (read-family R "m")]
      (is (= [true true false false false false]
             (mapv #(under-family? f %)
                   [(str RR "/data/m/pools/p.jsonl") (str R "/data/m/pools/p.jsonl") (str RR "/data/m/../q/x.jsonl")
                    (str RR "/data/mx/p.jsonl") "data-spec/repair-hints.edn" "p.jsonl"]))))))

(deftest GEN-FAM-007
  (let [f (read-family R "m")
        p (put "ex/e.jsonl" (str (json/generate-string {:source "s1" :generator {:model ML}}) "\n\n"
                                 (jl {:source "s3" :generator {:model QW}} {:source "s4"})))]
    (is (= [{:file p :line 3 :id "s3" :hit (str "model " QW)}
            {:file p :line 4 :id "s4" :hit "no generator.model"}]
           (check-examples f p)))))

(deftest GEN-FAM-008
  (let [shared {"oxygene" [["a" "A"] ["b" "B"]] "unleashed" [["c" "C"]]}
        own {"oxygene" [["b" "B2"] ["d" "D"]] "delphi" [["e" "E"]]}
        m (merge-hints shared own)]
    (is (= [["b" "B2"] ["d" "D"] ["a" "A"]] (m "oxygene")))
    (is (= [["c" "C"]] (m "unleashed")))
    (is (= [["e" "E"]] (m "delphi")))
    (is (= shared (merge-hints shared {})))
    (is (instance? java.util.regex.Pattern (ffirst ((compile-hints m) "oxygene"))))))

(def samples
  {"oxygene" ["(E62) Semicolon (;) expected, got \"implementation\""
              "(E1) \"implementation\" or interface section members expected"
              "(E1) identifier expected, got \"result\""
              "(E111) cannot find operator to evaluate \"T\" + \"T\""
              "cannot find operator to evaluate \"Integer\" +="
              "(E28) Unknown identifier \"base\""
              "(E1) identifier expected, got \"set\""]
   "unleashed" ["main.pas(3,5) Error: Identifier not found \"specialize\""
                "main.pas(9,12) Error: Identifier not found \"Exception\""
                "main.pas(4,20) Error: Type identifier expected"
                "main.pas(5,30) Error: Syntax error, \"identifier\" expected but \"END\" found"]})

(deftest GEN-FAM-009
  (let [hs (hints repo {:hints {}})
        plain (into (sorted-map) (for [[d v] hs] [d (mapv (fn [[re t]] [(.pattern re) t]) v)]))
        canon (str/join "\n" (for [[d v] plain [pt t] v] (str d "\t" pt "\t" t)))
        sha (let [md (java.security.MessageDigest/getInstance "SHA-256")]
              (apply str (map #(format "%02x" %) (.digest md (.getBytes canon "UTF-8")))))]
    (is (= {"oxygene" 7 "unleashed" 4} (update-vals hs count)))
    ;; SHA-256 of the hints of gen.bb before T29 (f7ea01d), same canonical form
    (is (= "19dbddd0f3592c6de1208ee256bce74aaf803cedec625b28515ac65d248db9f3" sha))
    (doseq [[d msgs] samples [i msg] (map-indexed vector msgs)]
      (is (= (second (nth (hs d) i)) (some (fn [[re t]] (when (re-find re msg) t)) (hs d)))
          (str d " " msg)))))

;; check-family fixtures: dir d with raw.jsonl (and other.jsonl), run r0 by Qwen
(put "data/m/runs/r0/raw.jsonl" (jl {:id "objfpc-00001" :generator {:model QW}}))
(def clean-raw (jl {:id "unleashed-00002" :generator {:model ML :fewshot []}}
                   {:id "unleashed-00003" :generator {:model DV :fewshot ["data/m/runs/r9:unleashed-00001"]}}
                   {:id "unleashed-00004" :raw "no sections" :verify "no-sections"}))

(deftest GEN-FAM-010
  (put "c10/raw.jsonl" clean-raw)
  (is (= [] (check-family R (read-family R "m") (str R "/c10")))))

(deftest GEN-FAM-011
  (put "c11/raw.jsonl" clean-raw)
  (put "c11/other.jsonl" (jl {:id "x-1" :generator {:model QW}}))
  (is (= [{:file (str R "/c11/other.jsonl") :line 1 :id "x-1" :hit (str "model " QW)}]
         (check-family R (read-family R "m") (str R "/c11")))))

(deftest GEN-FAM-012
  (put "c12/raw.jsonl" (jl {:id "u-5" :generator {:model DV :fewshot ["data/m/runs/r0:objfpc-00001" "nowhere:x-1"
                                                                      "data/m/runs/r9:unleashed-00001"]}}))
  (is (= [{:file (str R "/c12/raw.jsonl") :line 1 :id "u-5" :hit (str "few-shot data/m/runs/r0:objfpc-00001 by " QW)}
          {:file (str R "/c12/raw.jsonl") :line 1 :id "u-5" :hit "few-shot nowhere:x-1 unresolved"}]
         (check-family R (read-family R "m") (str R "/c12")))))

(deftest GEN-FAM-013
  (put "p13/data/m/family.edn" (slurp (str R "/data/m/family.edn")))
  (put "p13/data/m/pools/p.jsonl" (jl {:source "s" :generator {:model QW}}))
  (put "p13/data-spec/repair-hints.edn" "{}")
  (put "p13/c/raw.jsonl" (jl {:id "a" :generator {:model ML}}))
  (let [r2 (str R "/p13")]
    (is (= [{:file (str r2 "/data/m/pools/p.jsonl") :line 1 :id "s" :hit (str "model " QW)}]
           (check-family r2 (read-family r2 "m") (str r2 "/c"))))))

;; CLI against the repository's own data/ (families qwen and mistral)
(defn gen [opts & args]
  (let [env (merge (into {} (remove (fn [[k _]] (str/starts-with? k "GEN_")) (System/getenv)))
                   {"OLLAMA_URL" "http://127.0.0.1:9"} (:env opts))]
    (apply p/sh {:dir (or (:dir opts) repo) :env env :continue true}
           "bb" (str repo "/gen/gen.bb") args)))

(def job1 (pr-str [{:id "unleashed-00001" :dialect "unleashed" :task_type "write" :topic "strings"
                    :features ["unleashed.class"] :language "en"}]))

(deftest GEN-FAM-014
  (let [r (gen {} "stats" "/tmp/x")]
    (is (= 2 (:exit r)))
    (is (str/includes? (:err r) "GEN_FAMILY"))))

(deftest GEN-FAM-015
  (let [o (str R "/o15") r (gen {:env {"GEN_FAMILY" "qwen"}} "plan" "1" o)]
    (is (= 2 (:exit r)))
    (is (str/includes? (:err r) "historical"))
    (is (not (fs/exists? (str o "/jobs.edn"))))))

(defn run-dir [n] (let [o (str R "/" n)] (put (str n "/jobs.edn") job1) o))

(deftest GEN-FAM-016
  (let [o (run-dir "o16")
        r (gen {:env {"GEN_FAMILY" "mistral" "GEN_MODEL" (str "ollama:" QW)}} "run" o "/nonexistent/verify")]
    (is (= 2 (:exit r)))
    (is (str/includes? (:err r) "not allowed"))
    (is (not (fs/exists? (str o "/raw.jsonl"))))
    (is (not (fs/exists? (str o "/log.jsonl"))))))

(deftest GEN-FAM-017
  (let [r (gen {:env {"GEN_FAMILY" "mistral" "GEN_FEWSHOT_FILE" "data-spec/repair-hints.edn"}}
               "run" (run-dir "o17") "/nonexistent/verify")]
    (is (= 2 (:exit r)))
    (is (str/includes? (:err r) "not under data/mistral/"))))

(deftest GEN-FAM-018
  (let [r (gen {:env {"GEN_FAMILY" "mistral" "GEN_FEWSHOT_FILE" "data/mistral/pools/none.jsonl"}}
               "run" (run-dir "o18") "/nonexistent/verify")]
    (is (= 2 (:exit r)))
    (is (str/includes? (:err r) "no few-shot file")))
  (let [r (gen {:env {"GEN_FAMILY" "mistral" "GEN_FEWSHOT_FILE" "data/mistral/pools/none.jsonl" "GEN_FEWSHOT" "0"}}
               "run" (run-dir "o18b") "/nonexistent/verify")]
    (is (= 4 (:exit r)))
    (is (str/includes? (:err r) "ollama failed"))))

(deftest GEN-FAM-019
  (let [r (gen {:env {"GEN_FAMILY" "mistral"}} "family")]
    (is (= 0 (:exit r)))
    (is (str/includes? (:out r) (str "model " DV " (Ollama)")))
    (is (str/includes? (:out r) (str "few-shot file " repo "/data/mistral/pools/fewshot-spec-v4.jsonl 11 examples")))))

(deftest GEN-FAM-020
  (let [r (gen {:dir "/tmp" :env {"GEN_FAMILY" "mistral"}} "family")]
    (is (= 0 (:exit r)))
    (is (str/starts-with? (:out r) "family mistral")))
  (let [o (str repo "/data/mistral/runs/t29-test-" (System/nanoTime))]
    (try
      (let [r (gen {:dir "/tmp"} "plan" "1" o)]
        (is (= 0 (:exit r)) (:err r))
        (is (= 5 (count (read-string (slurp (str o "/jobs.edn")))))))
      (finally (fs/delete-tree o)))))

(deftest GEN-FAM-021
  (let [r (gen {:env {"GEN_FAMILY" "mistral"}} "check-family" "data/mistral/pools")]
    (is (= 0 (:exit r)))
    (is (str/includes? (:out r) "0 hits, family mistral")))
  (put "c21/raw.jsonl" (jl {:id "q-1" :generator {:model QW}}))
  (let [r (gen {:env {"GEN_FAMILY" "mistral"}} "check-family" (str R "/c21"))]
    (is (= 1 (:exit r)))
    (is (str/includes? (:out r) (str "q-1 model " QW))))
  (let [r (gen {:env {"GEN_FAMILY" "qwen"}} "check-family" (str R "/c21"))]
    (is (= 0 (:exit r)))
    (is (str/includes? (:out r) "historical: report only"))))

(let [{:keys [fail error]} (try (run-tests) (finally (fs/delete-tree R)))]
  (System/exit (if (zero? (+ fail error)) 0 1)))
