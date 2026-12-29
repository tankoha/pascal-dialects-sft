;; The generator driver of M3 (DESIGN 8.16; written by the harness owner).
;; Sends the family's generator (below) one job at a time with data-spec/
;; as the system text, checks the returned record with
;; qlora_verify, and returns the verifier's message for at most three
;; repairs. A record that compiled only after a repair also gives a `fix`
;; record (the broken source, the verifier's message, the repaired source)
;; when the two are related: 5-gram Jaccard >= GEN_FIX_MIN (default 0.1,
;; 2026-12-16); the accepted record says generator.fix_similarity and
;; generator.fix_written.
;; For wrong-output the repair message carries the program's actual output,
;; or says that only blanks differ, and where (blanks-text).
;; Writes, under OUT (data/<family>/runs/<name>, not in git, or elsewhere
;; outside the repository with GEN_FAMILY):
;;   raw.jsonl   every final record, accepted or not, as the generator wrote
;;               it plus "verify" (the verifier's outcome) and the fix records
;;   log.jsonl   one line per request: job, attempt, tokens, latency, outcome,
;;               the verifier's detail and the actual output (wrong-output)
;;   jobs.edn    the job list (made once; a rerun skips finished jobs)
;; Generator families (tch-fpc DESIGN 8.21, T29; gen/family.bb): every
;; command needs one, GEN_FAMILY=<family> or an OUT under
;; data/<family>/runs/ (both: they must agree). data/<family>/family.edn
;; gives the models allowed (:allow, on generator.model), the default
;; GEN_MODEL (:gen-model), the few-shot file (:pool) and extra repair hints
;; (:hints). Before the first call `run` refuses a model the family does
;; not allow, a few-shot file outside data/<family>/ or missing, and an
;; example by a model not allowed; plan, plan-more, run and fewshot refuse
;; a historical family (data/qwen). Exit 2 on a refusal.
;; Usage (from anywhere; data-spec/ is read from the repository):
;;   bb gen/gen.bb plan COUNTS OUT [SEED]
;;                                     write OUT/jobs.edn: COUNTS is N (jobs
;;                                     per dialect) or objfpc=N,oxygene=M,...
;;   bb gen/gen.bb plan-more COUNTS OUT SEED [TYPES [FEATURES [TOPICS]]]
;;                                     append jobs to OUT/jobs.edn (TYPES:
;;                                     e.g. unit,convert; default the mix;
;;                                     FEATURES: ids, the first feature of
;;                                     each new job in turn; TOPICS: the
;;                                     topics in turn; - = the default;
;;                                     GEN_PLAN_FIRST=1: the new jobs
;;                                     before the old ones, so a run
;;                                     started next hands them out first)
;;   bb gen/gen.bb run OUT VERIFY [MAX [WORKERS [TARGET]]]
;;                                     run the jobs not yet in raw.jsonl (at
;;                                     most MAX of them, WORKERS at a time;
;;                                     with TARGET only jobs whose task-type
;;                                     quota and topic cap are open, so each
;;                                     dialect ends at TARGET accepted
;;                                     non-fix records in spec 3's mix)
;;   bb gen/gen.bb quota OUT TARGET     quotas, yields, expected shortfalls
;;   bb gen/gen.bb reverify OUT VERIFY verify the rejected records again
;;                                     (no Bedrock): errors, actual output
;;   bb gen/gen.bb redo-blanks OUT NEW  a new run directory NEW with the jobs
;;                                     of OUT whose output was wrong only in
;;                                     blanks at line ends or final line
;;                                     breaks; `run NEW ...` goes on from
;;                                     their last replies
;;   bb gen/gen.bb stats OUT            counts, yield, tokens
;;   bb gen/gen.bb clean-features IN OUT
;;                                     copy the JSONL records of IN to OUT
;;                                     with cut-features (gen/fewshot.bb)
;;                                     applied to each top-level features
;;                                     list; an unchanged record is copied
;;                                     byte for byte, a changed one differs
;;                                     only in that list (records made
;;                                     before the fix, user 2026-12-20)
;;   bb gen/gen.bb fewshot OUT:ID...    write the few-shot file from accepted
;;                                     records of earlier runs
;;   bb gen/gen.bb check-family DIR     records in DIR/*.jsonl, their
;;                                     generator.fewshot sources and the pool
;;                                     by a model the family does not allow
;;                                     or of unknown origin: exit 1 on a hit
;;                                     (historical family: report only)
;;   bb gen/gen.bb family               the family, model, few-shot file, hints
;;   bb gen/gen.bb pool OUT FILE        write the retrieval pool FILE (new,
;;                                     under data/<family>/) from the accepted
;;                                     records of OUT (T26): not fix records,
;;                                     leak check on, no rawpaco hit, every
;;                                     feature an id (else "bad features");
;;                                     exit 1
;;                                     and nothing written when none is left
;;   bb gen/gen.bb pick OUT             with GEN_FEWSHOT_POOL: the examples
;;                                     each job of OUT/jobs.edn would get
;;                                     (no call)
;; Retrieval few-shot (T26, tch-fpc DESIGN 8.20): with GEN_FEWSHOT_POOL=F
;; (a pool written by `pool`, under data/<family>/) each job gets the k
;; entries of its dialect (GEN_FEWSHOT_K, default 2) chosen by gen/fewshot.bb:
;; features Jaccard, then the job's topic, ties by MD5 of job id and source;
;; never an entry made by the same job. Without GEN_FEWSHOT_POOL the static
;; few-shot file below is used, as before.
;; Few-shot: before each job the driver puts the example exchanges of the
;; job's dialect from the few-shot file (a job line and the accepted
;; reply), all of them generator output, never Claude's (GEN_FEWSHOT=0: none;
;; GEN_FEWSHOT_FILE=F: F instead of the family's :pool, also for the
;; fewshot command, e.g. for a pilot with other examples; F must be under
;; data/<family>/).
;; Examples with "topics" (fewshot OUT:ID@T1+T2) are shown, with
;; GEN_TOPIC_FEWSHOT=1 only, before the jobs of those topics (none in the
;; committed file; tested and not used in run 1, DESIGN 8.16).
;; Repair hints: for compile errors the generator repeated
;; (data-spec/repair-hints.edn, Oxygene and Unleashed, plus the family's
;; :hints) the repair request adds one explaining sentence; the log
;; marks such repairs "hint", the record counts them in
;; generator.repair_hints (GEN_HINTS=0: none).
;; Leak check (T24, 2026-12-10): the verifier runs with --leak-check, so a
;; program that leaves heap blocks unfreed is rejected as `leak` and gets
;; a repair request; needs a qlora_verify built with T24 or later
;; (GEN_LEAK_CHECK=0: off, for an older verifier). The record says
;; generator.leak_check.
;; Copy gate (2026-12-15, after stage 1; gen/copy.bb): an accepted answer
;; whose 5-gram Jaccard with the answer of an example shown for the job is
;; 0.5 or more (qlora_dataset's near-duplicate measure) gives the outcome
;; `copy` (detail: the similarity, which example). A copy is final: no
;; repair (2026-12-16; in three stage 1 runs no repair turned a copy into a
;; record); with GEN_COPY_REPAIR=1 it gets its own repair request
;; (copy-repair-text: which example, the similarity, write a new program).
;; GEN_COPY_CHECK=0: off. The record says generator.copy_check and
;; generator.copy_repair.
;; Repeated runs (T30, 2026-12-15): qlora_verify runs a concurrent program
;; (for parallel, async, await, lock(, TThread, BeginThread) up to 100
;; times (its default; gen.bb passes no --repeat); a differing run is
;; `flaky-output` with detail k/N and gets its own repair request.
;; rawpaco (T27, tch-fpc DESIGN 8.20, gen/lint.bb): with GEN_RAWPACO=<binary>
;; (a path, or a bare name on PATH) an accepted record's sources (main.pas
;; and its units; not Oxygene) are linted with the rules of lint-rules. With
;; GEN_RAWPACO_REJECT=1 (the default) a hit of a gate rule (MEM-001/003/004/
;; 005, DEFENSE-001) gives the outcome `lint` (detail: rule, file:line,
;; rawpaco's message) and the general repair request; 0: report only. The
;; record says `lint`: rawpaco's commit and SHA-256, rules, gate, reject,
;; hits. The binary is probed before the first call.
;; Model abort (stage 2, 2026-12-16): Ollama's HTTP 500 "token repeat limit
;; reached" (devstral repeating itself) is the job's outcome `model-abort`
;; (detail: the body): no repair, the run goes on. Every other Ollama
;; failure still stops the run (exit 4).
;; GEN_ABORT_MAX (default 5; 0: no limit) jobs in a row ending model-abort
;; mean a broken Ollama (2026-12-22: 762 jobs used up): the run stops with
;; exit 4, and those jobs are not in raw.jsonl, so a rerun does them again.
;; Standard input (T31, gen/input.bb): only the topic `input` reads it. Its
;; job line says which way to read (input-kinds) and asks for a section
;; ### stdin; the record gets the field stdin, the verifier feeds it to the
;; program. Outcome `no-input` (own repair request): no such section, more
;; than 20 lines or 4096 characters, a program that does not read, reads
;; numbers with Eof and Read, or does not check wrong input as the job asks.
;; The generator: GEN_MODEL, else the family's :gen-model; a Bedrock model
;; id (Converse through the AWS CLI), or with
;; GEN_MODEL=ollama:<name> a local Ollama model (http://127.0.0.1:11434,
;; the model's own renderer), thinking off unless GEN_THINK=1 (the
;; thinking text is not kept; the record has the answer only).
(require '[clojure.string :as str] '[cheshire.core :as json] '[babashka.process :as p]
         '[clojure.java.io :as io] '[clojure.edn :as edn] '[babashka.http-client :as http]
         '[babashka.fs :as fs])

(load-file (str (fs/path (fs/parent (fs/absolutize *file*)) "family.bb")))
(load-file (str (fs/path (fs/parent (fs/absolutize *file*)) "fewshot.bb")))
(load-file (str (fs/path (fs/parent (fs/absolutize *file*)) "lint.bb")))
(load-file (str (fs/path (fs/parent (fs/absolutize *file*)) "copy.bb")))
(load-file (str (fs/path (fs/parent (fs/absolutize *file*)) "oxygene.bb")))
(load-file (str (fs/path (fs/parent (fs/absolutize *file*)) "input.bb")))

(def root (str (fs/parent (fs/parent (fs/absolutize *file*)))))
(def cli *command-line-args*)
(def cmd (first cli))

(defn die [msg]
  (binding [*out* *err*] (println msg))
  (System/exit 2))

(def usage
  (str "usage: bb gen/gen.bb plan|plan-more|run|quota|redo-blanks|reverify|stats|fewshot|check-family|family|pool|pick|clean-features ...\n"
       "(the comment at the head of gen/gen.bb explains each; every command needs a family:\n"
       " GEN_FAMILY=<family> or an OUT under data/<family>/runs/)"))

(def commands #{"plan" "plan-more" "run" "quota" "redo-blanks" "reverify" "stats" "fewshot" "check-family" "family" "pool" "pick" "clean-features"})
(when-not (commands cmd) (die usage))

(def out-arg
  ;; the OUT argument that may name the family
  (case cmd
    ("plan" "plan-more") (nth cli 2 nil)
    ("run" "quota" "redo-blanks" "reverify" "stats" "check-family" "pool" "pick") (nth cli 1 nil)
    "fewshot" (some-> (second cli) (str/split #"@") first (str/split #":" 2) first)
    nil))

(def fam (try (read-family root (resolve-family root (System/getenv "GEN_FAMILY") out-arg))
              (catch clojure.lang.ExceptionInfo e (die (ex-message e)))))

(def gen-model (or (System/getenv "GEN_MODEL") (:gen-model fam)))
(def ollama-model (when (and gen-model (str/starts-with? gen-model "ollama:")) (subs gen-model 7)))
(def think (= "1" (System/getenv "GEN_THINK")))
(def model (or ollama-model gen-model))
(def ollama-url (or (System/getenv "OLLAMA_URL") "http://127.0.0.1:11434"))
(def model-version
  ;; Bedrock: "bedrock"; Ollama: the model's digest
  (delay (if ollama-model
           (let [ms (-> (http/get (str ollama-url "/api/tags")) :body (json/parse-string true) :models)
                 m (first (filter #(= ollama-model (:name %)) ms))]
             (when-not m (throw (ex-info (str "ollama has no model " ollama-model) {})))
             (str "ollama " (:digest m) (when think " think")))
           "bedrock")))
(def temperature 0.7)
(def max-repairs 3)
(def leak-check-on (not= "0" (System/getenv "GEN_LEAK_CHECK")))
;; the copy gate (gen/copy.bb): GEN_COPY_CHECK=0 turns it off
(def copy-check-on (not= "0" (System/getenv "GEN_COPY_CHECK")))
;; a copy is final unless GEN_COPY_REPAIR=1 (2026-12-16: no repair turned a
;; copy into a record in three stage 1 runs)
(def copy-repair-on (= "1" (System/getenv "GEN_COPY_REPAIR")))
;; fix records: written only when the broken source and the accepted answer
;; are related, Jaccard >= GEN_FIX_MIN (default 0.1; 2026-12-16, GEN-FIX)
(def fix-min-val (fix-min (System/getenv "GEN_FIX_MIN")))
;; so many jobs in a row ending model-abort stop the run (2026-12-24,
;; GEN-ABORT-004..012); 0: never; nil: not a whole number (guard-abort)
(def abort-max-env (System/getenv "GEN_ABORT_MAX"))
(def abort-max (if (seq abort-max-env)
                 (when (re-matches #"\d{1,9}" abort-max-env) (parse-long abort-max-env))
                 5))
;; rawpaco (T27): GEN_RAWPACO (empty = unset), GEN_RAWPACO_REJECT 1 (default) or 0
(def rawpaco-env (let [v (System/getenv "GEN_RAWPACO")] (when (seq v) v)))
(def rawpaco-bin (when rawpaco-env (resolve-bin rawpaco-env)))
(def lint-reject-env (System/getenv "GEN_RAWPACO_REJECT"))
(def lint-reject (case (not-empty lint-reject-env) (nil "1") true "0" false nil))
(def rawpaco-info (delay {:rawpaco (rawpaco-commit rawpaco-bin) :rawpaco_sha256 (sha256-file rawpaco-bin)}))
(def lint-on? #(and rawpaco-env (not= "oxygene" %)))
(declare fewshots fewshot-entries)
(def dialects ["objfpc" "fpc-delphi" "unleashed" "delphi" "oxygene"])
(def feature-prefix {"objfpc" "objfpc." "fpc-delphi" "fpcdelphi." "unleashed" "unleashed."
                     "delphi" "delphi." "oxygene" "oxygene."})

(defn spec-text []
  (str/join "\n\n" (map #(slurp (str root "/data-spec/" %)) ["spec.md" "dialects.md" "topics.md"])))

(defn features-of [dialect]
  (vec (distinct (re-seq (re-pattern (str "`(" (str/replace (feature-prefix dialect) "." "\\.") "[a-z0-9-]+)`"))
                         (slurp (str root "/data-spec/dialects.md"))))))

(defn topics []
  (vec (map second (re-seq #"(?m)^\| `([a-z-]+)` \|" (slurp (str root "/data-spec/topics.md"))))))

;; task types in proportion 50/15/15/10/10; fix jobs are write jobs whose
;; first answer failed (spec 8), so the plan asks for write instead of fix
(defn task-type [k]
  (let [m (mod k 20)]
    (cond (< m 13) "write" (< m 16) "extend" (< m 18) "convert" :else "unit")))

(defn counts [spec]
  ;; "N" (N jobs for every dialect) or "objfpc=N,unleashed=M,..." (dialects
  ;; not named get none)
  (if (re-matches #"\d+" spec)
    (zipmap dialects (repeat (parse-long spec)))
    (into {} (for [kv (str/split spec #",") :let [[d n] (str/split kv #"=")]]
               (do (when-not (some #{d} dialects) (throw (ex-info (str "unknown dialect " d) {})))
                   [d (parse-long n)])))))

(defn plan [spec out seed]
  ;; the jobs are drawn dialect by dialect (the pilots' jobs stay as they
  ;; were) and written round-robin over the dialects, so a partial run
  ;; (MAX) advances all dialects together
  (let [ts (topics)
        r (java.util.Random. seed)
        cs (counts spec)
        jobs (vec (for [d dialects
                        :let [fs (mapv second (features-of d))]
                        k (range (get cs d 0))]
                    {:id (format "%s-%05d" (str/replace d "-" "") (inc k))
                     :dialect d :task_type (task-type k)
                     :topic (ts (mod (+ k (.nextInt r (count ts))) (count ts)))
                     :features (vec (distinct [(fs (mod k (count fs))) (fs (mod (+ k 5) (count fs)))]))
                     :language (if (< (.nextDouble r) 0.1) "ja" "en")}))
        jobs (vec (sort-by (juxt #(parse-long (re-find #"\d+$" (:id %)))
                                 #(.indexOf dialects (:dialect %)))
                           jobs))]
    (when (.exists (io/file out "jobs.edn"))
      (throw (ex-info (str out "/jobs.edn exists; a new plan needs a new OUT") {})))
    (.mkdirs (io/file out))
    (spit (str out "/jobs.edn") (pr-str jobs))
    (println (count jobs) "jobs in" (str out "/jobs.edn"))))

(defn chat-ollama [system messages]
  ;; one /api/chat call with the Converse-shaped MESSAGES; returns
  ;; {:text :usage :latency} like the Bedrock call
  (let [body {:model ollama-model :stream false :think think
              :messages (into [{:role "system" :content system}]
                              (for [m messages] {:role (:role m) :content (str/join (map :text (:content m)))}))
              :options {:temperature temperature :num_predict (if think 16000 6000)}}
        r (try (http/post (str ollama-url "/api/chat")
                          {:headers {"Content-Type" "application/json"}
                           :body (json/generate-string body) :timeout 3600000 :throw false})
               (catch Exception e (throw (ex-info (str "ollama failed: " (.getName (class e)) " " (ex-message e)) {}))))]
    (when-not (= 200 (:status r))
      ;; Ollama cut a repeating reply off (stage 2, 2026-12-16): the
      ;; job's outcome model-abort, not a failure of the run
      (throw (ex-info (str "ollama failed: HTTP " (:status r) " " (:body r))
                      {:model-abort (and (= 500 (:status r))
                                         (str/includes? (str (:body r)) "token repeat limit reached"))
                       :body (:body r)})))
    (let [o (json/parse-string (:body r) true)]
      {:text (str (get-in o [:message :content]))
       :usage {:inputTokens (:prompt_eval_count o 0) :outputTokens (:eval_count o 0)
               :totalTokens (+ (:prompt_eval_count o 0) (:eval_count o 0))}
       :latency (quot (:total_duration o 0) 1000000)})))

(declare converse-bedrock)

(defn converse [tmp system messages]
  (if ollama-model
    (chat-ollama system messages)
    (converse-bedrock tmp system messages)))

(defn converse-bedrock [tmp system messages]
  ;; one Converse call (request files in the worker's TMP); returns
  ;; {:text :usage :latency}
  (let [_ (.mkdirs (io/file tmp))
        sf (str tmp "/system.json") mf (str tmp "/messages.json")]
    (spit sf (json/generate-string [{:text system}]))
    (spit mf (json/generate-string messages))
    (let [call #(p/sh "aws" "bedrock-runtime" "converse" "--model-id" model
                      "--system" (str "file://" sf) "--messages" (str "file://" mf)
                      "--inference-config" (json/generate-string {:temperature temperature :maxTokens 6000})
                      "--output" "json")
          ;; throttling (also of the login token with several workers) is
          ;; retried with a growing pause; any other failure stops the run
          r (loop [k 0]
              (let [r (call)]
                (if (and (not (zero? (:exit r))) (< k 6)
                         (re-find #"Rate exceeded|\(429\)|Throttling|TooManyRequests" (:err r)))
                  (do (Thread/sleep (* 1000 (+ (bit-shift-left 2 k) (rand-int 3))))
                      (recur (inc k)))
                  r)))]
      (when-not (zero? (:exit r))
        (throw (ex-info (str "converse failed: " (str/trim (:err r))) {:exit (:exit r)})))
      (let [o (json/parse-string (:out r) true)]
        {:text (str/join (map :text (get-in o [:output :message :content])))
         :usage (:usage o) :latency (get-in o [:metrics :latencyMs])}))))

(defn sections [text]
  ;; the "### name" sections of a reply (spec.md 2), name -> text: four, with
  ;; stdin five (topic input)
  (loop [ls (str/split-lines text) cur nil acc {}]
    (if (empty? ls)
      (into {} (for [[k v] acc] [k (str/join "\n" v)]))
      (let [l (first ls)]
        (if-let [[_ k] (re-find #"^### (prompt|answer|stdin|expected_stdout|features)\s*$" l)]
          (recur (rest ls) (keyword k) (assoc acc (keyword k) []))
          (recur (rest ls) cur (if cur (update acc cur conj l) acc)))))))

(defn parse-record [text job attempt]
  ;; the record of DESIGN 8.16 / spec.md 2 from the reply and the job; nil
  ;; when a section is missing or expected_stdout has no ```text fence
  (let [s (sections text)
        exp (fenced (:expected_stdout s))
        in (when (= input-topic (:topic job)) (fenced (:stdin s)))]
    (when (and (:prompt s) (:answer s) exp)
      (cond-> {:id (:id job) :dialect (:dialect job) :task_type (:task_type job) :topic (:topic job)
       :features (parse-features (:features s))
       :language (:language job) :prompt (str/trim (:prompt s)) :answer (str (str/trim (:answer s)) "\n")
       :expected_stdout exp
       :generator {:model model :version @model-version :date (str (java.time.LocalDate/now))
                   :prompt_id (:id job) :temperature temperature :repair_attempts attempt
                   :fewshot (mapv :source (fewshot-entries job)) :leak_check leak-check-on
                   :copy_check copy-check-on :copy_repair copy-repair-on}}
        in (assoc :stdin in)))))

(defn blocks [answer]
  (vec (map second (re-seq #"(?s)```[a-zA-Z]*\n(.*?)```" (or answer "")))))

;; the Oxygene project file of the verifier (K_OXY_PROJECT in
;; src/DialectVerify.pas), used to rebuild a program whose output was wrong
(def oxy-project
  (str/join "\n"
            ["<Project DefaultTargets=\"Build\" xmlns=\"http://schemas.microsoft.com/developer/msbuild/2003\" ToolsVersion=\"4.0\">"
             "  <PropertyGroup>" "    <RootNamespace>Ex</RootNamespace>"
             "    <ProjectGuid>{6b1f1c3e-1d2a-4c55-9a7e-0c1f2e3d4a01}</ProjectGuid>"
             "    <OutputType>Exe</OutputType>" "    <AssemblyName>Ex</AssemblyName>"
             "    <Configuration Condition=\"'$(Configuration)' == ''\">Release</Configuration>"
             "    <TargetFramework>.NETCore</TargetFramework>" "    <Mode>Echoes</Mode>"
             "    <OutputPath>.\\Bin</OutputPath>" "  </PropertyGroup>"
             "  <ItemGroup>" "    <Compile Include=\"Program.pas\" />" "  </ItemGroup>"
             "  <Import Project=\"$(MSBuildExtensionsPath)\\RemObjects Software\\Elements\\RemObjects.Elements.Echoes.targets\" />"
             "</Project>" ""]))

(def actual-max 3000)

(defn actual-output [w dialect prog stdin]
  ;; the stdout of a program the verifier judged wrong-output: the FPC build
  ;; stays in w/work/verify/<n>/main; Oxygene's is deleted, so rebuild it,
  ;; with the runtime version pinned as the verifier does (GEN-OXY-003);
  ;; STDIN (or nil) is its input
  (let [run (fn [dir secs args]
              (let [r (apply p/sh (cond-> {:dir dir :continue true} stdin (assoc :in stdin)) "timeout" (str secs) args)]
                (when (zero? (:exit r)) (:out r))))
        out (if (= dialect "oxygene")
              (let [d (str w "/oxy")]
                (.mkdirs (io/file d))
                (spit (str d "/Program.pas") prog)
                (spit (str d "/Ex.elements") oxy-project)
                (when (run d 300 ["flatpak" "run" "--command=/app/dotnet/dotnet" "com.remobjects.earth"
                                  "/app/earth/EBuild.dll" "Ex.elements"])
                  (let [rc (io/file d "Bin/Ex.runtimeconfig.json")]
                    (when (.exists rc) (spit rc (pin-runtime-config (slurp rc)))))
                  (run d 20 ["flatpak" "run" "--command=/app/dotnet/dotnet" "com.remobjects.earth" "Bin/Ex.dll"])))
              (when-let [exe (first (filter #(and (= "main" (.getName %)) (.canExecute %))
                                            (file-seq (io/file w "work/verify"))))]
                (run (.getParent exe) 20 [(.getPath exe)])))]
    (when out
      (if (> (count out) actual-max) (str (subs out 0 actual-max) "\n[... cut]\n") out))))

(def oxy-lock (Object.))

(defn error-context [detail bs prog]
  ;; the lines around the compiler's first error, numbered, the error line
  ;; marked and (FPC) a caret under the column; nil when the place is unknown
  (let [[_ f ln col] (or (re-find #"^([A-Za-z0-9_.]+)\((\d+),(\d+)\)" detail)
                         (re-find #"\[(Program\.pas) \((\d+)\)\]" detail))
        src (cond (nil? f) nil
                  (#{"main.pas" "Program.pas"} f) prog
                  :else (first (filter #(re-find (re-pattern (str "(?i)^\\s*unit\\s+"
                                                                   (java.util.regex.Pattern/quote (str/replace f #"\.pas$" ""))
                                                                   "\\s*;")) %) bs)))]
    (when src
      (let [ls (str/split-lines src) n (parse-long ln)]
        (when (<= 1 n (count ls))
          (str/join "\n"
                    (for [i (range (max 1 (- n 3)) (inc (min (count ls) (+ n 2))))
                          s (cons (format "%4d%s %s" i (if (= i n) " >>" "   ") (nth ls (dec i)))
                                  (when (and col (= i n))
                                    [(str (apply str (repeat (+ 8 (dec (parse-long col))) " ")) "^")]))]
                      s)))))))

;; the name of a unit block: after white space and comments ({...}, which
;; includes directives such as {$mode unleashed}, (*...*), //) the block
;; starts with `unit <Name>;`; nil for any other block. devstral writes the
;; directive above the header, which FPC compiles (2026-12-16, GEN-BLK)
(defn unit-name [block]
  (second (re-find #"(?is)^(?:\s|\{[^}]*\}|\(\*.*?\*\)|//[^\n]*)*unit\s+([A-Za-z_][A-Za-z0-9_.]*)\s*;" block)))

(defn verify [verify-bin dialect rec]
  ;; writes the record's blocks (units named after themselves) into a fresh
  ;; directory under the home directory and runs qlora_verify on the program;
  ;; for wrong-output also returns the program's actual output. Oxygene runs
  ;; one at a time (the verifier's build directory is named after the clock)
  (let [w (str (System/getProperty "user.home") "/.cache/qlora-gen/" (System/nanoTime)
               "-" (.getId (Thread/currentThread)))
        bs (blocks (:answer rec))
        unit? unit-name
        prog (first (remove unit? bs))]
    (.mkdirs (io/file w))
    (try
      (if-let [bad (if (nil? prog)
                     {:outcome "no-program" :detail ""}
                     (when-let [d (stdin-problem rec (:stdin rec) bs)]
                       {:outcome "no-input" :detail d}))]
        bad
        (do (doseq [u (filter unit? bs)]
              (spit (str w "/" (unit-name u) ".pas") u))
            (spit (str w "/main.pas") prog)
            (spit (str w "/main.expected") (or (:expected_stdout rec) ""))
            (when (:stdin rec) (spit (str w "/main.stdin") (:stdin rec)))
            (let [go (fn []
                       (let [line (str/trim (:out (apply p/sh {:dir w} verify-bin "--dialect" dialect
                                                  (concat (when leak-check-on ["--leak-check"]) ["main.pas"]))))
                             _ (when (str/starts-with? line "usage:")
                                 (throw (ex-info (str "the verifier refused the arguments (an older qlora_verify without --leak-check? "
                                                     "build T24 or set GEN_LEAK_CHECK=0): " line) {})))
                             c (str/split line #"\t" -1)
                             v {:outcome (nth c 3 "") :detail (nth c 4 "") :program prog
                                :stdin (:stdin rec) :reads (reads-input? bs)}]
                         (case (:outcome v)
                           "wrong-output" (assoc v :actual (actual-output w dialect prog (:stdin rec))
                                                 :expected (:expected_stdout rec))
                           "compile-error" (assoc v :context (error-context (:detail v) bs prog))
                           v)))
                  v (if (= dialect "oxygene") (locking oxy-lock (go)) (go))]
              (if (and (= "accepted" (:outcome v)) (lint-on? dialect))
                ;; T27: rawpaco on the sources the verifier accepted
                (let [files (concat (sort (for [f (fs/list-dir w) :let [n (str (fs/file-name f))]
                                               :when (and (str/ends-with? n ".pas") (not= n "main.pas"))] n))
                                    ["main.pas"])
                      hits (lint-files rawpaco-bin w files)
                      lint (merge @rawpaco-info {:rules lint-rules :gate gate-rules :reject lint-reject :hits hits})
                      gs (gate-hits hits)]
                  (if (and lint-reject (seq gs))
                    {:outcome "lint" :detail (lint-detail gs) :program prog :lint lint}
                    (assoc v :lint lint)))
                v))))
      (finally (p/sh "rm" "-rf" w)))))

(defn job-text [job]
  (str "Job: " (json/generate-string (select-keys job [:id :dialect :task_type :topic :features :language]))
       (input-job-text job)))

(defn error-key [detail]
  ;; the compiler message without file and position, to see a repeated error
  (-> (str detail) (str/replace #"^[A-Za-z0-9_.]+\(\d+,\d+\)\s*" "")
      (str/replace #"\s*\[Program\.pas \(\d+\)\]$" "")))

;; Repair hints (DESIGN 8.16, 2026-11-27): a sentence added to the repair
;; request when the compiler's first error matches, for mistakes the
;; generator repeated and did not fix from the message alone. Prose with
;; single constructs, as in dialects.md's "Common mistakes"; checked against
;; the compiler. Kept in data-spec/repair-hints.edn (T29), with the family's
;; :hints first (family.bb).
(def repair-hints (hints root fam))

(def hints-on (not= "0" (System/getenv "GEN_HINTS")))

(defn repair-hint [dialect v]
  (when (and hints-on (= "compile-error" (:outcome v)))
    (some (fn [[re h]] (when (re-find re (str (:detail v))) h)) (get repair-hints dialect))))

(defn trim-blanks [s]
  ;; without blanks at line ends and empty lines at the end
  (str/replace (str/replace (str s) #"[ \t\r]+(?=\n|\z)" "") #"\n+\z" ""))

(defn blank-only? [actual expected]
  ;; output and expected_stdout differ, but only in blanks at line ends or in
  ;; the final line breaks (tests/gen/cases/blanks.cases.md, 2026-12-29)
  (and (not (str/blank? actual)) (some? expected) (not= actual expected)
       (= (trim-blanks actual) (trim-blanks expected))))

(defn blanks-text [actual expected]
  (let [as (str/split actual #"\n") es (str/split expected #"\n") ; not split-lines: keeps a \r
        i (first (keep-indexed (fn [i [a e]] (when (not= a e) i)) (map vector as es)))]
    (str "The program ran, and its output differs from expected_stdout only in blanks at the ends of lines"
         " or in the final line breaks. "
         (if i
           (let [a (nth as i) e (nth es i)]
             (str "Line " (inc i) " of the output is " (pr-str a) ", in expected_stdout it is " (pr-str e) ". "
                  (cond
                    (str/ends-with? a "\r")
                    (str "Change the program: that line ends with a carriage return (\\r, #13). End lines with WriteLn or "
                         "LineEnding, never with #13#10, and print no blank before the line break.")
                    (> (count a) (count e))
                    (str "Change the program so that no line it prints ends with a blank: write the separator before "
                         "every item except the first, not after each item. Keep expected_stdout without blanks at line ends.")
                    :else "Correct expected_stdout: its lines must not end with blanks the program does not print.")))
           (str "Change the program so that its last output ends with exactly one final line break (WriteLn), "
                "with no empty lines after it that expected_stdout does not show."))
         " Change nothing else. Return the whole corrected reply.")))

(defn repair-text [dialect v prev]
  (case (:outcome v)
    "compile-error" (str "The verifier could not compile the program. First error: " (:detail v)
                         (when (:context v)
                           (str "\n\nThe source around it (>> marks the line):\n\n```\n" (:context v) "\n```"))
                         (when-let [h (repair-hint dialect v)] (str "\n\nHint: " h))
                         (when (and (= "compile-error" (:outcome prev))
                                    (= (error-key (:detail v)) (error-key (:detail prev))))
                           (str "\n\nThis is the same error as in your previous reply: that change did not fix it."
                                " Do not repeat it. Check the construct against the dialect's section and its"
                                " \"Common mistakes\" in the specification, and rewrite that part another way,"
                                " with simpler constructs if needed."))
                         "\nReturn the whole corrected reply.")
    "wrong-output" (if (blank-only? (:actual v) (:expected v))
                     (blanks-text (:actual v) (:expected v))
                     (str "The program ran, but its output differs from expected_stdout."
                        (input-shown (:stdin v))
                        (if (:actual v)
                          (str " The program printed exactly this:\n\n```text\n" (:actual v)
                               (when-not (str/ends-with? (:actual v) "\n") "\n[no final line break]\n")
                               "```\n\nDecide which is wrong, the program or expected_stdout, and fix it.")
                          "")
                        " Make the program and expected_stdout agree exactly (every line break included). Return the whole corrected reply."))
    "run-error" (str "The program stopped with exit code " (:detail v) "." (input-shown (:stdin v))
                     " It must end normally with code 0."
                     (when (:stdin v) " Read exactly what the input holds; a value that may be wrong must be checked before it is used.")
                     " Return the whole corrected reply.")
    "timeout" (str "The program did not finish within the time limit."
                   (cond (:stdin v) (str (input-shown (:stdin v)) " After the last line the input ends: does a loop wait for a value that never comes?")
                         (:reads v) (str " It reads standard input, which is not available for this topic: put the data into the source"
                                         " and do not call ReadLn or Read."))
                   " Return the whole corrected reply.")
    "no-input" (no-input-text (:detail v))
    "leak" (str "The program printed the expected output, but it does not free all the memory it allocates: "
                (if (re-matches #"\d+" (str (:detail v)))
                  (str (:detail v) " heap blocks are still allocated when it ends.")
                  "the heap check found no report.")
                " Free every object you create (Free in a try..finally block, or an owner that frees it), "
                "and keep the output unchanged. Return the whole corrected reply.")
    ;; T30 (2026-12-15): detail "k/N", run k of up to N differed; wording
    ;; drafted by Devstral (devstral-small-2-64k), the numbers corrected
    "flaky-output" (str "The program printed the expected output on its first run, but "
                        (if-let [[_ k n] (re-matches #"(\d+)/(\d+)" (str (:detail v)))]
                          (str "when it was run again (up to " n " runs), run " k)
                          "a later run")
                        " produced different output, exited with a non-zero code, or timed out. "
                        "This suggests a race condition due to concurrent execution. Ensure all shared state is protected "
                        "by locks, and that results are printed in a deterministic order. Return the whole corrected reply.")
    "copy" (copy-repair-text (:hit v) (when (= "copy" (:outcome prev)) (:hit prev)))
    "no-sections" (if (:input v)
                    "The reply must have exactly the five sections ### prompt, ### answer, ### stdin and ### expected_stdout (each with its text inside a ```text fence) and ### features. Return the whole reply again in that format."
                    "The reply must have exactly the four sections ### prompt, ### answer, ### expected_stdout (with the output inside a ```text fence) and ### features. Return the whole reply again in that format.")
    (str "The reply was not accepted (" (:outcome v) " " (:detail v) "). Follow the specification exactly and return the whole corrected reply.")))

(def write-lock (Object.))

(defn write-line [w o]
  ;; one JSON line; several workers share the writers
  (locking write-lock
    (.write w (str (json/generate-string o) "\n"))
    (.flush w)))

;; the few-shot file: GEN_FEWSHOT_FILE, else the family's pool (family.edn)
(def fewshot-file (or (System/getenv "GEN_FEWSHOT_FILE") (pool-path root fam)))

;; the retrieval pool (T26): GEN_FEWSHOT_POOL (empty = unset) takes the
;; place of the few-shot file; GEN_FEWSHOT_K examples per job, default 2
;; (nil when the value is not a positive whole number: refused by guard-pool)
(def pool-file (let [v (System/getenv "GEN_FEWSHOT_POOL")] (when (seq v) v)))
(def fewshot-k-env (let [v (System/getenv "GEN_FEWSHOT_K")] (when (seq v) v)))
(def fewshot-k (if fewshot-k-env
                 (when (re-matches #"[1-9][0-9]{0,5}" fewshot-k-env) (parse-long fewshot-k-env))
                 2))
;; the file the run takes its examples from
(def shown-file (or pool-file fewshot-file))
(def fewshot-on (and shown-file (not= "0" (System/getenv "GEN_FEWSHOT"))))
;; reply-text is in gen/fewshot.bb

(defn fewshot [srcs]
  ;; writes the few-shot file (the family's pool) from accepted generator
  ;; records, each SRC as OUT:ID (e.g. data/mistral/runs/pilot:unleashed-00012);
  ;; the example's job line asks only for the job's features the record
  ;; really lists, and its id is example-N (not a real job's id).
  ;; OUT:ID@T1+T2 makes a topic example: shown only for jobs of those topics
  ;; (fewshot-entries). A record by a model the family does not allow stops
  ;; it before anything is written
  (let [es (vec (for [[i src0] (map-indexed vector srcs)]
                  (let [[src tps] (str/split src0 #"@")
                        [out id] (str/split src #":")
                        rec (first (for [l (str/split-lines (slurp (str out "/raw.jsonl")))
                                         :when (not (str/blank? l))
                                         :let [r (json/parse-string l true)] :when (= id (:id r))] r))
                        _ (when-not (= "accepted" (:verify rec)) (throw (ex-info (str src ": not an accepted record") {})))
                        _ (when-not (model-allowed? fam (get-in rec [:generator :model]))
                            (throw (ex-info (str src ": generator.model " (get-in rec [:generator :model])
                                                 " is not allowed in family " (:family fam)) {})))
                        fs (filter (set (:features rec)) (get-in rec [:job :features]))
                        job (assoc (:job rec) :id (format "example-%02d" (inc i))
                                   :features (vec (if (seq fs) fs (take 3 (:features rec)))))]
                    (cond-> {:source src :generator (:generator rec) :job job :reply (reply-text rec)}
                      tps (assoc :topics (str/split tps #"\+"))))))]
    (io/make-parents fewshot-file)
    (with-open [w (io/writer fewshot-file)]
      (doseq [e es] (.write w (str (json/generate-string e) "\n"))))
    (println (count es) "examples in" fewshot-file)))

(def fewshots
  ;; dialect -> the example exchanges of the few-shot file or the retrieval
  ;; pool (empty with GEN_FEWSHOT=0 or a family without a pool; a missing
  ;; file is refused by guard-generate)
  (delay (if-not fewshot-on
           {}
           (group-by #(get-in % [:job :dialect])
                     (for [l (str/split-lines (slurp shown-file)) :when (not (str/blank? l))]
                       (json/parse-string l true))))))

(def topic-fewshot (= "1" (System/getenv "GEN_TOPIC_FEWSHOT")))

(defn fewshot-entries [job]
  ;; the dialect's examples without :topics; with GEN_TOPIC_FEWSHOT=1 a job
  ;; whose topic has topic examples gets those first, filled up to three
  ;; with the dialect's examples (DESIGN 8.16). With a retrieval pool: the
  ;; k entries select-examples picks (T26, gen/fewshot.bb)
  (let [es (get @fewshots (:dialect job))
        general (vec (remove :topics es))
        scoped (when topic-fewshot (filter #(some #{(:topic job)} (:topics %)) es))]
    (cond pool-file (select-examples es job fewshot-k)
          (seq scoped) (vec (concat scoped (take (max 0 (- 3 (count scoped))) general)))
          :else general)))

(defn fewshot-messages [job]
  (vec (mapcat (fn [e] [{:role "user" :content [{:text (job-text (:job e))}]}
                        {:role "assistant" :content [{:text (:reply e)}]}])
               (fewshot-entries job))))

(declare quotas wanted? tt-share accepted-cells)

(defn plan-more [spec out seed types feats tops]
  ;; append jobs to an existing OUT/jobs.edn (a running `run` does not see
  ;; them until it is started again): COUNTS as in plan, numbered on from
  ;; the dialect's last job; TYPES (e.g. "unit,convert") makes them only of
  ;; those task types, in turn; FEATURES (ids of the dialect) gives each new
  ;; job its first feature, in turn, the second as in plan; TOPICS the
  ;; topics, in turn; otherwise topics, features and language as in plan.
  ;; "-" or nil: the default (stage 0, 2026-12-15: the pool lacked match)
  (let [arg (fn [s] (when (and s (not= "-" s)) (str/split s #",")))
        first? (let [v (System/getenv "GEN_PLAN_FIRST")]
                 (cond (contains? #{nil "" "0"} v) false
                       (= "1" v) true
                       :else (die (str "GEN_PLAN_FIRST must be 1, 0 or empty, not " v))))
        ts (topics)
        r (java.util.Random. seed)
        old (edn/read-string (slurp (str out "/jobs.edn")))
        last-n (fn [d] (reduce max 0 (for [j old :when (= d (:dialect j))] (parse-long (re-find #"\d+$" (:id j))))))
        tys (arg types)
        _ (doseq [t tys] (when-not (tt-share t) (throw (ex-info (str "unknown task type " t) {}))))
        fts (arg feats)
        tps (arg tops)
        _ (doseq [t tps] (when-not (some #{t} ts) (throw (ex-info (str "unknown topic " t) {}))))
        cs (counts spec)
        _ (doseq [d dialects :when (pos? (get cs d 0)) f fts]
            (when-not (some #{f} (map second (features-of d)))
              (throw (ex-info (str "unknown feature " f " of " d) {}))))
        new (vec (for [d dialects
                       :let [fs (mapv second (features-of d)) n0 (last-n d)]
                       i (range (get cs d 0))
                       :let [k (+ n0 i)
                             ;; the random draws as in plan, also when TOPICS is given
                             topic (ts (mod (+ k (.nextInt r (count ts))) (count ts)))
                             lang (if (< (.nextDouble r) 0.1) "ja" "en")]]
                   {:id (format "%s-%05d" (str/replace d "-" "") (inc k))
                    :dialect d :task_type (if tys (tys (mod i (count tys))) (task-type k))
                    :topic (if tps (tps (mod i (count tps))) topic)
                    :features (vec (distinct [(if fts (fts (mod i (count fts))) (fs (mod k (count fs))))
                                              (fs (mod (+ k 5) (count fs)))]))
                    :language lang}))
        new (sort-by (juxt #(parse-long (re-find #"\d+$" (:id %))) #(.indexOf dialects (:dialect %))) new)]
    (spit (str out "/jobs.edn") (pr-str (if first? (into (vec new) old) (into (vec old) new))))
    (println (count new) (if first? "jobs put first," "jobs appended,") (+ (count old) (count new)) "in" (str out "/jobs.edn"))))


(defn quota-report [out target]
  ;; per dialect and task type: accepted / quota, the yield so far, the
  ;; queued jobs that may still run, and the expected end (have + queued x
  ;; yield; topic caps not counted, so it is an upper estimate); per dialect
  ;; the topics, fewest and most accepted
  (let [q (quotas target)
        ls (for [l (str/split-lines (slurp (str out "/raw.jsonl"))) :when (not (str/blank? l))] (json/parse-string l true))
        main (remove #(str/ends-with? (str (:id %)) "-fix") ls)
        done (set (map #(get-in % [:job :id]) ls))
        cells (accepted-cells out)
        queue (remove #(done (:id %)) (edn/read-string (slurp (str out "/jobs.edn"))))]
    (println "quotas" (:tt q) "topic cap" (:topic q))
    (doseq [d dialects]
      (println d)
      (doseq [[t n] (sort (:tt q))
              :let [rs (filter #(and (= d (get-in % [:job :dialect])) (= t (get-in % [:job :task_type]))) main)
                    have (get cells [:tt d t] 0)
                    y (if (seq rs) (/ (double (count (filter #(= "accepted" (:verify %)) rs))) (count rs)) 0.5)
                    qd (count (filter #(and (= d (:dialect %)) (= t (:task_type %)) (wanted? q cells %)) queue))
                    exp (+ have (* qd y))]]
        (println (format "  %-8s %4d/%-4d yield %3.0f %%  queued %4d  expected %5.0f%s" t have n (* 100 y) qd exp
                         (if (< exp n) (format "  SHORT ~%d jobs" (long (Math/ceil (/ (- n exp) (max y 0.05))))) ""))))
      (let [tc (sort-by second (for [t (topics)] [t (get cells [:topic d t] 0)]))]
        (println "  topics" (str/join ", " (map (fn [[t c]] (str t " " c)) (take 3 tc))) "..."
                 (str/join ", " (map (fn [[t c]] (str t " " c)) (take-last 2 tc))))))))

(defn run-job [tmp verify-bin system job logw emit redo]
  ;; one job with its repairs; EMIT takes each line for raw.jsonl; returns
  ;; the outcome. REDO (redo-blanks; else nil) is the job's last reply and
  ;; verdict in an earlier run: the job goes on from there
  (loop [messages (cond-> (conj (fewshot-messages job) {:role "user" :content [{:text (job-text job)}]})
                    redo (conj {:role "assistant" :content [{:text (:reply redo)}]}
                               {:role "user" :content [{:text (repair-text (:dialect job) (:v redo) nil)}]}))
         attempt 0 first-fail nil prev (:v redo) hints 0]
    (let [r (try (converse tmp system messages)
                 (catch clojure.lang.ExceptionInfo e
                   (if (:model-abort (ex-data e))
                     {:abort (str (:body (ex-data e)))}
                     (throw e))))
          rec (when-not (:abort r) (parse-record (:text r) job (+ attempt (:attempts redo 0))))
          rec (when rec (assoc-in rec [:generator :repair_hints] hints))
          v (cond (:abort r) {:outcome "model-abort" :detail (:abort r)}
                  rec (verify verify-bin (:dialect job) rec)
                  :else {:outcome "no-sections" :detail "" :input (= input-topic (:topic job))})
          ;; the copy gate: an accepted answer that is a near copy of an
          ;; example shown for this job (gen/copy.bb)
          v (if-let [h (and copy-check-on (= "accepted" (:outcome v))
                            (copy-hit (:answer rec) (fewshot-entries job)))]
              (cond-> {:outcome "copy" :detail (copy-detail h) :hit h :program (:program v)}
                (:lint v) (assoc :lint (:lint v)))
              v)
          ok (= "accepted" (:outcome v))
          hint? (and (not ok) (< attempt max-repairs) (some? (repair-hint (:dialect job) v)))]
      (write-line logw {:job (:id job) :attempt attempt :usage (:usage r)
                        :latency (:latency r) :outcome (:outcome v) :detail (:detail v)
                        :actual (:actual v) :hint hint?})
      (let [first-fail (or first-fail (when (= "compile-error" (:outcome v)) {:v v :rec rec}))]
        (if (or ok (>= attempt max-repairs) (and (= "copy" (:outcome v)) (not copy-repair-on))
                (= "model-abort" (:outcome v)))
          (let [broken (get-in first-fail [:v :program])
                msg (get-in first-fail [:v :detail])
                ;; the fix record check (GEN-FIX): only a related repair
                fj (when (and ok first-fail (contains? #{"write" "extend"} (:task_type job)))
                     (fix-similarity broken (:answer rec)))
                fw (and fj (fix-related? fj fix-min-val))
                rec (cond-> rec
                      fj (update :generator assoc
                                 :fix_similarity (/ (Math/round (* 1000.0 fj)) 1000.0)
                                 :fix_written fw))]
            (emit (cond-> (assoc (or rec {:id (:id job) :raw (:text r)})
                                 :verify (:outcome v) :job job)
                    (:lint v) (assoc :lint (:lint v))))
            (when fw
              (emit (cond-> (assoc rec :id (str (:id job) "-fix") :task_type "fix"
                             :prompt (str "This program does not compile:\n\n```pascal\n" broken "```\n\n"
                                          "The compiler says: " msg "\nFix it.")
                             :broken_source broken :compiler_message msg
                             :verify "accepted" :job job)
                      (:lint v) (assoc :lint (:lint v)))))
            (:outcome v))
          (recur (conj messages {:role "assistant" :content [{:text (:text r)}]}
                       {:role "user" :content [{:text (repair-text (:dialect job) v prev)}]})
                 (inc attempt) first-fail v (if hint? (inc hints) hints)))))))

(defn done-jobs [out]
  (let [f (io/file (str out "/raw.jsonl"))]
    (if (.exists f)
      (set (for [l (str/split-lines (slurp f)) :when (not (str/blank? l))
                 :let [o (json/parse-string l true)]]
             (get-in o [:job :id])))
      #{})))

;; Quotas under TARGET (spec 3): the accepted non-fix records of a dialect
;; are split over the task types in proportion 50/15/10/10 (fix records
;; come on top and are cut to their share when the data set is built), and
;; no topic gets more than GEN_TOPIC_SLACK (default 1.2) times an even share,
;; so the strong topics leave room for the weak ones; the slack lets a topic
;; the generator rarely gets right fall short without blocking the dialect.
(def tt-share {"write" 50 "extend" 15 "convert" 10 "unit" 10})
(def topic-slack (parse-double (or (System/getenv "GEN_TOPIC_SLACK") "1.2")))

(defn quotas [target]
  (let [tot (reduce + (vals tt-share))
        base (into {} (for [[t s] tt-share] [t (long (Math/floor (/ (* target s) tot)))]))]
    {:tt (update base "write" + (- target (reduce + (vals base))))
     :topic (long (Math/ceil (* topic-slack (/ target (count (topics))))))}))

(defn accepted-cells [out]
  ;; accepted non-fix records counted per [:tt dialect task_type] and
  ;; [:topic dialect topic]
  (let [f (io/file out "raw.jsonl")]
    (if (.exists f)
      (frequencies (for [l (str/split-lines (slurp f)) :when (not (str/blank? l))
                         :let [o (json/parse-string l true) j (:job o)]
                         :when (and (= "accepted" (:verify o)) (not (str/ends-with? (str (:id o)) "-fix")))
                         k [[:tt (:dialect j) (:task_type j)] [:topic (:dialect j) (:topic j)]]]
                     k))
      {})))

(defn wanted? [q cells j]
  ;; nil quotas (no TARGET): every job
  (or (nil? q)
      (and (< (get cells [:tt (:dialect j) (:task_type j)] 0) (get-in q [:tt (:task_type j)] 0))
           (< (get cells [:topic (:dialect j) (:topic j)] 0) (:topic q)))))

(defn shortfall [q cells queue]
  ;; the task-type quotas still open, per dialect, with the queued jobs that
  ;; could fill them
  (for [d dialects [t n] (sort (:tt q))
        :let [have (get cells [:tt d t] 0)]
        :when (< have n)]
    {:dialect d :task_type t :have have :quota n
     :queued (count (filter #(and (= d (:dialect %)) (= t (:task_type %)) (wanted? q cells %)) queue))}))

(defn abort-gate [write stop!]
  ;; {:emit :flush} between run-job and raw.jsonl: model-abort lines are held
  ;; back until a job ends otherwise or the run ends (flush); abort-max of
  ;; them in a row are dropped and STOP! is called with the reason, and so is
  ;; every later one (jobs in progress when the run stops)
  (let [held (atom []) broken (atom false)
        flush #(locking held (run! write @held) (reset! held []))]
    {:flush flush
     :emit (fn [line]
             (locking held
               (cond (not= "model-abort" (:verify line)) (do (flush) (write line))
                     @broken nil
                     :else (when (= abort-max (count (swap! held conj line)))
                             (reset! held [])
                             (reset! broken true)
                             (stop! (str abort-max " jobs in a row ended model-abort (GEN_ABORT_MAX); the model seems "
                                         "broken: unload it or restart Ollama, then run again (these jobs are not in "
                                         "raw.jsonl and are done again)"))))))}))

(defn run [out verify-bin mx workers target]
  ;; WORKERS jobs at a time, each worker with its own tmp directory; at most
  ;; MAX jobs in this call; with TARGET a job is handed out only while its
  ;; dialect's task-type quota and topic cap (above) are open, counted over
  ;; all calls (jobs in progress may add up to WORKERS more); jobs passed
  ;; over stay unrun. At the end the quotas still open are printed (more
  ;; jobs: plan-more). The first failure (Converse: expired session) stops
  ;; the hand-out of new jobs, the jobs in progress finish, then exit 4; so
  ;; do GEN_ABORT_MAX model aborts in a row (abort-gate).
  ;; Order of jobs in the files may differ from jobs.edn
  (let [jobs (edn/read-string (slurp (str out "/jobs.edn")))
        redo (let [f (io/file out "redo.edn")] (when (.exists f) (edn/read-string (slurp f))))
        done (done-jobs out)
        queue (atom (vec (remove #(done (:id %)) jobs)))
        q (when target (quotas target))
        acc (atom (accepted-cells out))
        issued (atom 0)
        stop (atom nil)
        take-job #(locking queue
                    (when (< @issued (or mx Long/MAX_VALUE))
                      (let [qu @queue
                            i (first (keep-indexed (fn [i j] (when (wanted? q @acc j) i)) qu))]
                        (when i
                          (reset! queue (into (subvec qu 0 i) (subvec qu (inc i))))
                          (swap! issued inc)
                          (qu i)))))
        system (spec-text)]
    (with-open [logw (io/writer (str out "/log.jsonl") :append true)
                raww (io/writer (str out "/raw.jsonl") :append true)]
      (let [{:keys [emit flush]} (abort-gate #(write-line raww %) (fn [m] (swap! stop #(or % m))))
            fs (doall
                (for [k (range workers)]
                  (future
                    (let [tmp (str out "/tmp/w" k)]
                      (loop []
                        (when-let [job (and (nil? @stop) (take-job))]
                          (try (let [o (run-job tmp verify-bin system job logw emit (get redo (:id job)))]
                                 (when (= "accepted" o)
                                   (swap! acc #(-> % (update [:tt (:dialect job) (:task_type job)] (fnil inc 0))
                                                   (update [:topic (:dialect job) (:topic job)] (fnil inc 0)))))
                                 (locking write-lock (println (:id job) o)))
                               (catch Exception e
                                 (swap! stop #(or % (str (:id job) ": " (ex-message e))))))
                          (recur)))))))]
        (run! deref fs)
        (flush)))
    (when (and q (nil? @stop) (< @issued (or mx Long/MAX_VALUE)))
      (doseq [s (shortfall q @acc @queue)]
        (println (format "open: %s %s %d/%d (no job left that could fill it)" (:dialect s) (:task_type s) (:have s) (:quota s)))))
    (when @stop
      (binding [*out* *err*] (println "stopped:" @stop))
      (System/exit 4))))

(defn redo-blanks [out new]
  ;; the jobs of OUT whose last program was wrong only in blanks
  ;; (blank-only?), as a new run directory NEW for `run`: jobs.edn and
  ;; redo.edn (job id -> last reply, verdict, requests so far). OUT is only read
  (when-not (and out new) (die "usage: bb gen/gen.bb redo-blanks OUT NEW"))
  (when (fs/exists? new) (die (str new " exists; a redo needs a new directory")))
  (let [ls #(map second (read-lines (str out "/" %)))
        lst (into {} (map (juxt :job :actual)) (ls "log.jsonl")) ; the last line of a job wins
        rs (vec (for [r (ls "raw.jsonl")
                      :let [a (get lst (get-in r [:job :id]))]
                      :when (and (= "wrong-output" (:verify r)) (blank-only? a (:expected_stdout r)))]
                  [(:job r) {:reply (reply-text r) :attempts (inc (get-in r [:generator :repair_attempts]))
                             :v {:outcome "wrong-output" :actual a :expected (:expected_stdout r) :stdin (:stdin r)}}]))]
    (when (empty? rs) (die (str "no job of " out " differs only in blanks; nothing written")))
    (fs/create-dirs new)
    (spit (str new "/redo.edn") (pr-str (into {} (map (fn [[j x]] [(:id j) x])) rs)))
    (spit (str new "/jobs.edn") (pr-str (mapv first rs)))
    (println (count rs) "jobs in" (str new "/jobs.edn"))))

(defn reverify [out verify-bin]
  ;; verifies the final records that were not accepted again (no Bedrock):
  ;; dialect, outcome, first compiler error or the actual output
  (doseq [l (str/split-lines (slurp (str out "/raw.jsonl")))
          :when (not (str/blank? l))
          :let [o (json/parse-string l true)]
          :when (and (:answer o) (not= "accepted" (:verify o)))]
    (let [v (verify verify-bin (:dialect o) o)]
      (println (json/generate-string {:id (:id o) :dialect (:dialect o) :outcome (:outcome v)
                                      :detail (:detail v) :actual (:actual v) :context (:context v)
                                      :expected (when (:actual v) (:expected_stdout o))})))))

(defn stats [out]
  (let [ls #(for [l (str/split-lines (slurp (str out "/" %))) :when (not (str/blank? l))] (json/parse-string l true))
        log (ls "log.jsonl") raw (ls "raw.jsonl")
        main (remove #(str/ends-with? (str (:id %)) "-fix") raw)
        by (group-by #(get-in % [:job :dialect]) main)]
    (doseq [[d rs] (sort by)]
      (println (format "%-10s jobs %3d accepted %3d (%.0f %%) fix records %d" d (count rs)
                       (count (filter #(= "accepted" (:verify %)) rs))
                       (* 100.0 (/ (count (filter #(= "accepted" (:verify %)) rs)) (max 1 (count rs))))
                       (count (filter #(and (= d (get-in % [:job :dialect])) (str/ends-with? (str (:id %)) "-fix")) raw)))))
    (println "outcomes" (frequencies (map :verify main)))
    (println "requests" (count log) "input tokens" (reduce + (map #(get-in % [:usage :inputTokens] 0) log))
             "output tokens" (reduce + (map #(get-in % [:usage :outputTokens] 0) log)))
    (println "repairs per job" (frequencies (vals (frequencies (map :job log)))))))

;; The family guard (tch-fpc DESIGN 8.21, T29): nothing is generated into a
;; historical family, and before the first call the generator model and
;; every few-shot example must be of a model the family allows, the
;; few-shot file under data/<family>/.
(defn guard-make []
  (when (:historical fam)
    (die (str "family " (:family fam) " is historical: nothing new is made in it"))))

(defn guard-examples []
  ;; the file the examples come from (the retrieval pool or the few-shot
  ;; file) exists, lies under data/<family>/ and holds only examples by
  ;; models the family allows; with a pool, GEN_FEWSHOT_K is valid
  (let [what (if pool-file "few-shot pool" "few-shot file")]
    (when (and pool-file (nil? fewshot-k))
      (die (str "GEN_FEWSHOT_K must be a positive whole number, got " (pr-str fewshot-k-env))))
    (when-not (fs/exists? shown-file)
      (die (str "no " what " " shown-file (if pool-file " (GEN_FEWSHOT_POOL)" " (GEN_FEWSHOT=0 for none)"))))
    (when-not (under-family? fam shown-file)
      (die (str what " " shown-file " is not under data/" (:family fam) "/")))
    (when-let [hs (seq (check-examples fam shown-file))]
      (die (str/join "\n" (cons (str "few-shot examples outside family " (:family fam) ":")
                                (for [h hs] (str "  " (:file h) ":" (:line h) " " (:id h) " " (:hit h)))))))))

(defn guard-lint []
  ;; T27: GEN_RAWPACO names an executable that takes the driver's arguments
  ;; (probe), GEN_RAWPACO_REJECT is 0 or 1
  (when (nil? lint-reject)
    (die (str "GEN_RAWPACO_REJECT must be 0 or 1, got " (pr-str lint-reject-env))))
  (when rawpaco-env
    (when-not rawpaco-bin
      (die (str "GEN_RAWPACO=" rawpaco-env ": no such file (a bare name is looked up on PATH)")))
    (when-not (fs/executable? rawpaco-bin)
      (die (str "GEN_RAWPACO=" rawpaco-env ": not executable")))
    (when-let [m (probe rawpaco-bin)]
      (die (str "rawpaco " rawpaco-bin " refused the driver's arguments (an older rawpaco?): " m)))))

(defn guard-abort []
  (when (nil? abort-max)
    (die (str "GEN_ABORT_MAX must be a whole number (0: no limit), got " (pr-str abort-max-env)))))

(defn guard-generate []
  (guard-make)
  (when-not model
    (die (str "no generator model: set GEN_MODEL or :gen-model in data/" (:family fam) "/family.edn")))
  (when-not (model-allowed? fam model)
    (die (str "generator model " model " is not allowed in family " (:family fam)
              " (allow: " (str/join ", " (:allow fam)) ")")))
  (when fewshot-on (guard-examples))
  (guard-abort)
  (guard-lint))

(defn pool-cmd [out file]
  ;; T26: the retrieval pool FILE (a new file under data/<family>/) from the
  ;; accepted records of the run OUT (gen/fewshot.bb pool-entries); a record
  ;; by a model the family does not allow stops it before anything is written
  (guard-make)
  (when-not (and out file) (die "usage: bb gen/gen.bb pool OUT FILE"))
  (when (fs/exists? file) (die (str file " exists; a new pool needs a new file")))
  (when-not (under-family? fam file)
    (die (str "pool " file " is not under data/" (:family fam) "/")))
  (let [recs (map second (read-lines (str out "/raw.jsonl")))
        {:keys [entries skipped]} (pool-entries fam root out recs)]
    (when (empty? entries)
      ;; an empty pool would run every job without examples
      (doseq [l (pool-report entries skipped)] (println l))
      (binding [*out* *err*] (println (str "no entries for a pool in " out "; nothing written")))
      (System/exit 1))
    (io/make-parents file)
    (with-open [w (io/writer file)]
      (doseq [e entries] (.write w (str (json/generate-string e) "\n"))))
    (println (count entries) "entries in" file)
    (doseq [l (pool-report entries skipped)] (println l))))

(defn pick-cmd [out]
  ;; T26: per job of OUT/jobs.edn the pool entries it would be shown, one
  ;; line each: job id, source, Jaccard, same-topic/other-topic; "-" for none
  (when-not pool-file (die "pick needs GEN_FEWSHOT_POOL=<pool file>"))
  (when-not out (die "usage: bb gen/gen.bb pick OUT"))
  (guard-examples)
  (let [pool (for [l (str/split-lines (slurp pool-file)) :when (not (str/blank? l))] (json/parse-string l true))]
    (doseq [job (edn/read-string (slurp (str out "/jobs.edn")))
            :let [rs (take fewshot-k (ranked pool job))]]
      (if (seq rs)
        (doseq [[e j t] rs]
          (println (str (:id job) "\t" (:source e) "\t" (format "%.3f" (double j)) "\t" (if t "same-topic" "other-topic"))))
        (println (str (:id job) "\t-"))))))

(defn check-family-cmd [dir]
  (let [hs (check-family root fam dir)]
    (doseq [h hs] (println (str (:file h) ":" (:line h) " " (:id h) " " (:hit h))))
    (println (count hs) "hits, family" (:family fam) (if (:historical fam) "(historical: report only)" ""))
    (when (and (seq hs) (not (:historical fam))) (System/exit 1))))

(defn family-cmd []
  (println "family" (:family fam) (if (:historical fam) "(historical)" ""))
  (println "allow" (str/join ", " (:allow fam)))
  (println "model" (or model "-") (if ollama-model "(Ollama)" ""))
  (let [n (fn [f] (count (remove str/blank? (str/split-lines (slurp f)))))]
    (if pool-file
      (println "few-shot file - (GEN_FEWSHOT_POOL is used)")
      (println "few-shot file" (if fewshot-on fewshot-file "-")
               (if (and fewshot-on (fs/exists? fewshot-file)) (str (n fewshot-file) " examples") "")))
    (if (and pool-file fewshot-on)
      (println (str "few-shot pool " pool-file " "
                    (if (fs/exists? pool-file) (str (n pool-file) " entries") "missing")
                    ", k " (or fewshot-k (pr-str fewshot-k-env))))
      (println "few-shot pool -")))
  (println (if rawpaco-bin
             (str "rawpaco " rawpaco-bin " " (:rawpaco @rawpaco-info) " reject " (case lint-reject true 1 false 0 (pr-str lint-reject-env)))
             (str "rawpaco " (if rawpaco-env (str rawpaco-env " (not found)") "-"))))
  (println "repair hints" (str/join ", " (for [[d v] (sort repair-hints)] (str d " " (count v)))))
  (println (if copy-check-on (str "copy check on (Jaccard >= " copy-near "), " (if copy-repair-on "repaired" "no repair")) "copy check off"))
  (println (str "fix check: Jaccard >= " fix-min-val)))

(defn clean-features-cmd [in out]
  ;; the top-level "features":[...] of a line is the first one: gen.bb
  ;; writes it before job; the result is checked by parsing it again
  (when-not (fs/exists? in)
    (binding [*out* *err*] (println "no such file:" in))
    (System/exit 1))
  (let [ls (remove str/blank? (str/split-lines (slurp in)))
        res (for [l ls]
              (let [m (json/parse-string l true)
                    fs0 (:features m)
                    fs1 (cut-features (vec fs0))]
                (if (= fs0 fs1)
                  [l false]
                  (let [old (str "\"features\":" (json/generate-string fs0))
                        i (str/index-of l old)
                        _ (when-not i (throw (ex-info (str (:id m) ": features not found as written") {})))
                        l2 (str (subs l 0 i) "\"features\":" (json/generate-string fs1) (subs l (+ i (count old))))
                        m2 (json/parse-string l2 true)]
                    (when-not (and (= fs1 (:features m2)) (= (dissoc m :features) (dissoc m2 :features)))
                      (throw (ex-info (str (:id m) ": the cleaned line differs elsewhere") {})))
                    [l2 true]))))
        res (doall res)]
    (spit out (str/join (map #(str (first %) "\n") res)))
    (println (count (filter second res)) "of" (count res) "records cleaned into" out)))

(let [[_ a b c d e f] cli]
  (try
    (case cmd
      "plan" (do (guard-make) (plan a b (parse-long (or c "1"))))
      "plan-more" (do (guard-make) (plan-more a b (parse-long (or c "1")) d e f))
      "quota" (quota-report a (parse-long b))
      "run" (do (guard-generate) (run a b (some-> c parse-long) (parse-long (or d "1")) (some-> e parse-long)))
      "redo-blanks" (do (guard-make) (redo-blanks a b))
      "reverify" (reverify a b)
      "stats" (stats a)
      "fewshot" (do (guard-make) (when-not fewshot-file (die (str "family " (:family fam) " has no :pool; set GEN_FEWSHOT_FILE")))
                    (when-not (under-family? fam fewshot-file)
                      (die (str "few-shot file " fewshot-file " is not under data/" (:family fam) "/")))
                    (fewshot (rest cli)))
      "check-family" (if a (check-family-cmd a) (die "usage: bb gen/gen.bb check-family DIR"))
      "family" (family-cmd)
      "pool" (pool-cmd a b)
      "pick" (pick-cmd a)
      "clean-features" (if (and a b) (clean-features-cmd a b) (die "usage: bb gen/gen.bb clean-features IN OUT")))
    (catch clojure.lang.ExceptionInfo e (die (ex-message e)))))
