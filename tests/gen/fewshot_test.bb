;; Tests of the retrieval few-shot and the pool command (T26): gen/fewshot.bb
;; and the CLI of gen/gen.bb. Cases: tests/gen/cases/fewshot.cases.md
;; (GEN-FS-NNN). Run: bash tests/gen/run.sh. No network: the CLI cases use a
;; fake Ollama on 127.0.0.1 and a fake verifier script.
(require '[clojure.test :refer [deftest is testing run-tests]]
         '[clojure.string :as str] '[babashka.fs :as fs] '[babashka.process :as p]
         '[cheshire.core :as json] '[org.httpkit.server :as hk])

(def repo (str (fs/parent (fs/parent (fs/parent (fs/absolutize *file*))))))
(load-file (str repo "/gen/family.bb"))
(load-file (str repo "/gen/fewshot.bb"))

(def scratch (str (fs/create-dirs (fs/path repo "work"))))
(def R (str (fs/create-temp-dir {:dir scratch :prefix "tmp.gen-fewshot."})))
;; files that must lie under the repository's data/mistral/ (git-ignored runs/)
(def M (str (fs/create-dirs (fs/path repo "data/mistral/runs" (str "t26-test-" (System/nanoTime))))))
(def MR (str (fs/relativize repo M)))

(defn put [root rel s] (let [f (fs/path root rel)] (fs/create-dirs (fs/parent f)) (spit (str f) s) (str f)))
(defn jl [& os] (str/join (map #(str (json/generate-string %) "\n") os)))
(defn thrown-msg [f] (try (f) nil (catch clojure.lang.ExceptionInfo e (ex-message e))))

(def ML "mistral.mistral-large-3-675b-instruct")
(def DV "devstral-small-2-64k:latest")
(def QW "qwen3.8-27b-128k:latest")

(put R "data/m/family.edn"
     (pr-str {:family "m" :historical false :allow ["^mistral\\." "^devstral"]
              :gen-model "ollama:devstral-small-2-64k:latest" :pool "data/m/pools/p.jsonl" :hints {}}))
(put R "data/m/pools/p.jsonl" (jl {:source "data/m/runs/r9:unleashed-00001" :generator {:model ML} :job {:id "example-01"}}))

(def A "unleashed.async") (def C "unleashed.class") (def MT "unleashed.match")
(def J {:id "unleashed-00007" :dialect "unleashed" :task_type "write" :topic "games"
        :features [A C] :language "en"})

(defn pe
  ;; a pool entry named by its number; opts :dialect, :origin, :no-features
  [n feats topic & {:keys [dialect origin no-features]}]
  (let [d (or dialect "unleashed")
        job {:id (format "example-%03d" n) :dialect d :task_type "write" :topic topic :features feats :language "en"}]
    (cond-> {:source (format "data/m/runs/s0:unleashed-%05d" n) :generator {:model ML}
             :job job :origin_job (or origin (assoc job :id (format "unleashed-%05d" n)))
             :reply (str "reply " n)}
      (not no-features) (assoc :features feats))))

(def pA (pe 1 [A C] "parsing")) (def pB (pe 2 [A] "games"))
(def pC (pe 3 [A] "parsing")) (def pD (pe 4 [C MT] "games"))
(def srcs #(mapv :source %))

(deftest GEN-FS-001
  (is (= [1/3 1 0 0 1/2 0]
         [(jaccard ["a" "b"] ["b" "c"]) (jaccard ["a" "b"] ["b" "a"]) (jaccard ["a"] ["c"])
          (jaccard [] []) (jaccard ["a" "a" "b"] ["b"]) (jaccard ["Unleashed.class"] ["unleashed.class"])])))

(deftest GEN-FS-002
  (is (= "29f64c563c96fab37f399cb80d9b908c" (tie-key "unleashed-00001" "data/m/runs/r:unleashed-00002"))))

(deftest GEN-FS-003
  (is (= (srcs [pA pB pC pD]) (srcs (select-examples [pD pC pB pA] J 5)))))

(def ties [(pe 31 [A C] "games") (pe 32 [A C] "games") (pe 33 [A C] "games")])

(deftest GEN-FS-004
  ;; md5sum: unleashed-00007\t…31 c4e1…, …32 349f…, …33 fbd8…;
  ;;         unleashed-00008\t…31 fe69…, …32 d350…, …33 df96…
  (is (= ["data/m/runs/s0:unleashed-00032" "data/m/runs/s0:unleashed-00031" "data/m/runs/s0:unleashed-00033"]
         (srcs (select-examples ties J 3))))
  (is (= ["data/m/runs/s0:unleashed-00032" "data/m/runs/s0:unleashed-00033" "data/m/runs/s0:unleashed-00031"]
         (srcs (select-examples ties (assoc J :id "unleashed-00008") 3)))))

(deftest GEN-FS-005
  (let [pE (pe 5 [A C] "games" :dialect "objfpc")]
    (is (= (srcs [pB]) (srcs (select-examples [pE pB] J 2))))))

(deftest GEN-FS-006
  (let [pF (pe 6 [A C] "games" :origin J)
        pG (pe 7 [A C] "games" :origin (assoc J :task_type "extend"))]
    (is (= (srcs [pG pA]) (srcs (select-examples [pF pA pG] J 2))))))

(deftest GEN-FS-007
  (let [pool [pD pC pB pA]]
    (is (= (srcs [pA]) (srcs (select-examples pool J 1))))
    (is (= (srcs [pA pB]) (srcs (select-examples pool J 2))))
    (is (= (srcs [pA pB pC pD]) (srcs (select-examples pool J 9))))
    (is (= [] (select-examples [] J 2)))))

(deftest GEN-FS-008
  (let [pool (into [pA pB pC pD] ties)
        want (srcs (select-examples pool J 4))
        shuffled (let [l (java.util.ArrayList. pool)] (java.util.Collections/shuffle l (java.util.Random. 1)) (vec l))]
    (doseq [p [pool (vec (reverse pool)) shuffled] _ (range 2)]
      (is (= want (srcs (select-examples p J 4)))))))

(deftest GEN-FS-009
  (let [s1 (pe 8 [A C] "parsing" :no-features true) s2 (pe 9 [A] "parsing")]
    (is (not (contains? s1 :features)))
    (is (= (srcs [s1 s2]) (srcs (select-examples [s2 s1] J 2))))))

;; raw lines of a run: (raw-lines model) as the driver writes them
(defn rec [id & {:keys [verify leak lint model task feats topic] :or {verify "accepted" leak true task "write"}}]
  (let [job {:id (str/replace id #"-fix$" "") :dialect "unleashed" :task_type "write" :topic (or topic "games")
             :features [A C] :language "en"}]
    (cond-> {:id id :dialect "unleashed" :task_type task :topic (:topic job) :features (or feats [A])
             :language "en" :prompt (str "prompt " id) :answer (str "answer " id "\n")
             :expected_stdout "out\n" :verify verify :job job
             :generator (cond-> {:model (or model ML) :fewshot []} (some? leak) (assoc :leak_check leak))}
      lint (assoc :lint {:commit "x" :rules [] :hits lint}))))

(defn raw-lines [model]
  [(rec "unleashed-00001" :model model)
   (rec "unleashed-00001-fix" :task "fix")
   (rec "unleashed-00002" :leak false)
   (rec "unleashed-00003" :leak nil)
   (rec "unleashed-00004" :lint [{:rule "MEM-001" :line 3}])
   (rec "unleashed-00005" :lint [] :topic "parsing" :feats [C MT])
   (rec "unleashed-00006" :verify "wrong-output")
   {:id "unleashed-00008" :raw "no sections" :verify "no-sections" :job (assoc J :id "unleashed-00008")}])

(deftest GEN-FS-010
  (let [fam (read-family R "m")
        out (str R "/data/m/runs/s1")
        {:keys [entries skipped]} (pool-entries fam R out (raw-lines ML))
        [e1 e2] entries]
    (is (= 2 (count entries)))
    (is (= {:not-accepted 2 :fix 1 :no-leak-check 2 :lint 1 :bad-features 0} skipped))
    (is (= ["data/m/runs/s1:unleashed-00001" "data/m/runs/s1:unleashed-00005"] (srcs entries)))
    (is (= ML (get-in e1 [:generator :model])))
    (is (= [A] (:features e1)))
    (is (= (:job (first (raw-lines ML))) (:origin_job e1)))
    (is (= {:id "example-001" :dialect "unleashed" :task_type "write" :topic "games" :features [A] :language "en"}
           (:job e1)))
    (is (= "example-002" (get-in e2 [:job :id])))
    ;; e2's record lists C and MT; its job asked for A and C: the job line keeps C
    (is (= [C] (get-in e2 [:job :features])))
    (is (= (str "### prompt\nprompt unleashed-00001\n### answer\nanswer unleashed-00001\n"
                "\n### expected_stdout\n```text\nout\n```\n### features\n" A "\n")
           (:reply e1))))
  (testing "OUT outside the repository root: absolute source"
    (let [{:keys [entries]} (pool-entries (read-family R "m") R "/tmp/x-run" (raw-lines ML))]
      (is (= "/tmp/x-run:unleashed-00001" (:source (first entries)))))))

(deftest GEN-FS-011
  (let [m (thrown-msg #(pool-entries (read-family R "m") R (str R "/data/m/runs/s1") (raw-lines QW)))]
    (is (some? m))
    (is (str/includes? (str m) "unleashed-00001"))
    (is (str/includes? (str m) QW))))

(deftest GEN-FS-017
  (put R "data/m/pools/q.jsonl" (jl {:source "data/m/runs/s7:unleashed-00002" :generator {:model ML}}))
  (put R "c17/raw.jsonl" (jl {:id "u-1" :generator {:model DV :fewshot ["data/m/runs/s7:unleashed-00002"]}}))
  (put R "c17b/raw.jsonl" (jl {:id "u-2" :generator {:model DV :fewshot ["data/m/runs/s8:unleashed-00002"]}}))
  (is (= [] (check-family R (read-family R "m") (str R "/c17"))))
  (is (= [{:file (str R "/c17b/raw.jsonl") :line 1 :id "u-2" :hit "few-shot data/m/runs/s8:unleashed-00002 unresolved"}]
         (check-family R (read-family R "m") (str R "/c17b")))))

;; CLI
(defn gen [opts & args]
  (let [env (merge (into {} (remove (fn [[k _]] (str/starts-with? k "GEN_")) (System/getenv)))
                   {"OLLAMA_URL" "http://127.0.0.1:9"} (:env opts))]
    (apply p/sh {:dir (or (:dir opts) repo) :env env :continue true}
           "bb" (str repo "/gen/gen.bb") args)))

(deftest GEN-FS-012
  (let [out (str M "/run12") _ (put out "raw.jsonl" (apply jl (raw-lines ML)))
        rel (str MR "/pool12.jsonl") abs (str M "/pool12b.jsonl")]
    (testing "relative FILE, cwd the repository"
      (let [r (gen {} "pool" out rel)]
        (is (= 0 (:exit r)) (:err r))
        (is (str/includes? (:out r) (str "2 entries in " rel)))
        (is (str/includes? (:out r) "skipped: not accepted 2, fix 1, no leak check 2, lint 1"))
        (is (str/includes? (:out r) "unleashed 2 entries"))
        (is (str/includes? (:out r) (str "features " A " 1, " C " 1, " MT " 1")))
        (is (str/includes? (:out r) "topics games 1, parsing 1"))
        (is (str/includes? (:out r) "task types write 2"))
        (is (= 2 (count (str/split-lines (slurp (str repo "/" rel))))))))
    (testing "absolute FILE, cwd /tmp"
      (let [r (gen {:dir "/tmp"} "pool" out abs)]
        (is (= 0 (:exit r)) (:err r))
        (is (= (slurp (str repo "/" rel)) (slurp abs)))))
    (testing "existing FILE refused, unchanged"
      (let [before (slurp abs) r (gen {} "pool" out abs)]
        (is (= 2 (:exit r)))
        (is (str/includes? (:err r) "exists"))
        (is (= before (slurp abs)))))
    (testing "FILE outside the family"
      (let [r (gen {} "pool" out (str R "/pool12.jsonl"))]
        (is (= 2 (:exit r)))
        (is (str/includes? (:err r) "not under data/mistral/"))
        (is (not (fs/exists? (str R "/pool12.jsonl")))))))
  (let [o (str R "/run12q")]
    (put o "raw.jsonl" (apply jl (raw-lines ML)))
    (testing "historical family"
      (let [r (gen {:env {"GEN_FAMILY" "qwen"}} "pool" o (str M "/pool12q.jsonl"))]
        (is (= 2 (:exit r)))
        (is (str/includes? (:err r) "historical"))))
    (put o "raw.jsonl" (apply jl (raw-lines QW)))
    (testing "a Qwen record"
      (let [r (gen {:env {"GEN_FAMILY" "mistral"}} "pool" o (str M "/pool12q.jsonl"))]
        (is (= 2 (:exit r)))
        (is (str/includes? (:err r) QW))
        (is (not (fs/exists? (str M "/pool12q.jsonl"))))))))

(deftest GEN-FS-019
  (let [o (str R "/run19") f (str M "/pool19.jsonl")
        _ (put o "raw.jsonl" (apply jl (raw-lines ML)))
        r (gen {:env {"GEN_FAMILY" "mistral"}} "pool" o f)]
    (is (= 0 (:exit r)) (:err r))
    (is (str/includes? (:out r) "without lint (rawpaco not run): 1"))))

(deftest GEN-FS-018
  (let [o (str R "/run18") f (str M "/pool18.jsonl")
        ;; 010's lines without the two that make entries
        _ (put o "raw.jsonl" (apply jl (remove #(#{"unleashed-00001" "unleashed-00005"} (:id %)) (raw-lines ML))))
        r (gen {:env {"GEN_FAMILY" "mistral"}} "pool" o f)]
    (is (= 1 (:exit r)))
    (is (str/includes? (:err r) "no entries"))
    (is (str/includes? (:out r) "skipped: not accepted 2, fix 1, no leak check 2, lint 1"))
    (is (not (fs/exists? f)))))

;; the pool of GEN-FS-003 under data/mistral/runs/ for the CLI cases
(def pool-file (put M "pool.jsonl" (apply jl [pD pC pB pA])))

(def dummy-reply
  (str "### prompt\nDummy.\n### answer\n```pascal\nprogram P;\nbegin\nend.\n```\n"
       "### expected_stdout\n```text\n```\n### features\n" A "\n"))

(defn with-fake-ollama
  ;; f gets the URL and an atom of the chat request bodies; REPLY: the
  ;; generator's reply (default dummy-reply)
  ([f] (with-fake-ollama dummy-reply f))
  ([reply f]
  (let [bodies (atom [])
        h (fn [req]
            (case (:uri req)
              "/api/tags" {:status 200 :body (json/generate-string {:models [{:name DV :digest "fake"}]})}
              "/api/chat" (do (swap! bodies conj (json/parse-string (slurp (:body req)) true))
                              {:status 200 :body (json/generate-string {:message {:content reply}
                                                                       :prompt_eval_count 1 :eval_count 1
                                                                       :total_duration 1000000})})
              {:status 404}))
        s (hk/run-server h {:port 0 :legacy-return-value? false})]
    (try (f (str "http://127.0.0.1:" (hk/server-port s)) bodies)
         (finally (hk/server-stop! s))))))

(def fake-verify
  (let [f (put R "bin/verify" "#!/bin/bash\nprintf 'main.pas\\tunleashed\\t0\\taccepted\\t\\n'\n")]
    (fs/set-posix-file-permissions f "rwxr-xr-x")
    f))

(defn run-out [n] (let [o (str R "/" n)] (put o "jobs.edn" (pr-str [J])) o))

(deftest GEN-FS-013
  (doseq [[k want] [[nil (srcs [pA pB])] ["1" (srcs [pA])]]]
    (with-fake-ollama
      (fn [url bodies]
        (let [o (run-out (str "o13-" (or k "default")))
              r (gen {:env (cond-> {"GEN_FAMILY" "mistral" "OLLAMA_URL" url "GEN_FEWSHOT_POOL" pool-file}
                             k (assoc "GEN_FEWSHOT_K" k))}
                     "run" o fake-verify)
              raw (mapv #(json/parse-string % true) (str/split-lines (slurp (str o "/raw.jsonl"))))
              msgs (:messages (first @bodies))
              byid (into {} (map (juxt :source identity) [pA pB pC pD]))]
          (is (= 0 (:exit r)) (:err r))
          (is (= "accepted" (:verify (first raw))))
          (is (= want (get-in (first raw) [:generator :fewshot])) (str "k " k))
          (is (= 1 (count @bodies)))
          (is (= (concat ["system"] (mapcat (constantly ["user" "assistant"]) want) ["user"]) (map :role msgs)))
          (doseq [[i s] (map-indexed vector want)]
            (is (= (str "Job: " (json/generate-string (:job (byid s)))) (:content (nth msgs (+ 1 (* 2 i))))))
            (is (= (:reply (byid s)) (:content (nth msgs (+ 2 (* 2 i)))))))
          (is (str/includes? (:content (last msgs)) "unleashed-00007")))))))

(deftest GEN-FS-014
  (let [qpool (put M "qpool.jsonl" (jl pA (assoc-in pB [:generator :model] QW)))
        cases [[{"GEN_FEWSHOT_POOL" (str M "/none.jsonl")} "no few-shot pool"]
               [{"GEN_FEWSHOT_POOL" "data-spec/repair-hints.edn"} "not under data/mistral/"]
               [{"GEN_FEWSHOT_POOL" qpool} "outside family"]
               [{"GEN_FEWSHOT_POOL" pool-file "GEN_FEWSHOT_K" "0"} "GEN_FEWSHOT_K"]
               [{"GEN_FEWSHOT_POOL" pool-file "GEN_FEWSHOT_K" "-1"} "GEN_FEWSHOT_K"]
               [{"GEN_FEWSHOT_POOL" pool-file "GEN_FEWSHOT_K" "two"} "GEN_FEWSHOT_K"]
               [{"GEN_FEWSHOT_POOL" pool-file "GEN_FEWSHOT_K" "2 "} "GEN_FEWSHOT_K"]]]
    (doseq [[i [env msg]] (map-indexed vector cases)]
      (let [o (run-out (str "o14-" i))
            r (gen {:env (assoc env "GEN_FAMILY" "mistral")} "run" o fake-verify)]
        (is (= 2 (:exit r)) (pr-str env))
        (is (str/includes? (:err r) msg) (pr-str env (:err r)))
        (is (not (fs/exists? (str o "/raw.jsonl"))))))))

(deftest GEN-FS-015
  (doseq [env [{} {"GEN_FEWSHOT_POOL" ""}]]
    (let [r (gen {:env (assoc env "GEN_FAMILY" "mistral")} "family")]
      (is (= 0 (:exit r)))
      (is (str/includes? (:out r) (str "few-shot file " repo "/data/mistral/pools/fewshot-spec-v4.jsonl 11 examples")))
      (is (str/includes? (:out r) "few-shot pool -"))))
  (let [r (gen {:env {"GEN_FAMILY" "mistral" "GEN_FEWSHOT_POOL" pool-file}} "family")]
    (is (= 0 (:exit r)))
    (is (str/includes? (:out r) (str "few-shot pool " pool-file " 4 entries, k 2")))))

(deftest GEN-FS-016
  (let [o (str R "/o16")
        other {:id "objfpc-00001" :dialect "objfpc" :task_type "write" :topic "games" :features ["objfpc.class"] :language "en"}
        _ (put o "jobs.edn" (pr-str [J other]))
        r (gen {:dir M :env {"GEN_FAMILY" "mistral" "GEN_FEWSHOT_POOL" "pool.jsonl"}} "pick" o)]
    (is (= 0 (:exit r)) (:err r))
    (is (= [(str "unleashed-00007\t" (:source pA) "\t1.000\tother-topic")
            (str "unleashed-00007\t" (:source pB) "\t0.500\tsame-topic")
            "objfpc-00001\t-"]
           (str/split-lines (:out r))))))

(deftest GEN-FS-020
  (doseq [[in want] [["a, b" ["a" "b"]]
                     ["a,b\n" ["a" "b"]]
                     ["a\nb" ["a" "b"]]
                     ["\n\na, b\n\nKey improvements:\n1. x, y" ["a" "b"]]
                     ["a\n\n---\n**Correction**: c, d" ["a"]]
                     ["" []]
                     ["Unleashed.Class, a" ["Unleashed.Class" "a"]]]]
    (is (= want (parse-features in)) (pr-str in))))

(def bad-feature-lines
  [(rec "unleashed-00011" :feats [A (str "unleashed.if-expr\n\nKey improvements: " "1. x")])
   (rec "unleashed-00012" :feats ["Unleashed.Class"])
   (rec "unleashed-00013" :feats [C "eliminating any real need"])])

(deftest GEN-FS-021
  (let [{:keys [entries skipped]} (pool-entries (read-family R "m") R (str R "/data/m/runs/s21")
                                                (concat (raw-lines ML) bad-feature-lines))]
    (is (= ["data/m/runs/s21:unleashed-00001" "data/m/runs/s21:unleashed-00005"] (srcs entries)))
    (is (= {:not-accepted 2 :fix 1 :no-leak-check 2 :lint 1 :bad-features 3} skipped)))
  (let [o (str R "/run21") f (str M "/pool21.jsonl")
        _ (put o "raw.jsonl" (apply jl (concat (raw-lines ML) bad-feature-lines)))
        r (gen {:env {"GEN_FAMILY" "mistral"}} "pool" o f)]
    (is (= 0 (:exit r)) (:err r))
    (is (str/includes? (:out r) "skipped: not accepted 2, fix 1, no leak check 2, lint 1, bad features 3"))
    (is (= 2 (count (str/split-lines (slurp f)))))))

(deftest GEN-FS-022
  (let [reply (str "### prompt\nDummy.\n### answer\n```pascal\nprogram P;\nbegin\nend.\n```\n"
                   "### expected_stdout\n```text\n```\n### features\n" A ", " C
                   "\n\nKey improvements:\n1. Added cthreads, lock\n")]
    (with-fake-ollama reply
      (fn [url _]
        (let [o (run-out "o22")
              r (gen {:env {"GEN_FAMILY" "mistral" "OLLAMA_URL" url "GEN_FEWSHOT" "0"}} "run" o fake-verify)
              raw (json/parse-string (first (str/split-lines (slurp (str o "/raw.jsonl")))) true)]
          (is (= 0 (:exit r)) (:err r))
          (is (= [A C] (:features raw))))))))

(deftest GEN-FS-023
  (doseq [[in want] [["```\na, b\n```" ["a" "b"]]
                     ["a, b\n```text\nunleashed-03206: accepted\n```" ["a" "b"]]
                     ["a, b\n### lint\nrawpaco commit 982e7197" ["a" "b"]]
                     ["```" []]
                     ["a\n# note" ["a"]]]]
    (is (= want (parse-features in)) (pr-str in))))

(deftest GEN-FS-024
  (doseq [[in want] [[["a" "b" "```"] ["a" "b"]]
                     [["```" "a" "b" "```"] ["a" "b"]]
                     [["a" "b" "```text" "unleashed-03206: accepted" "```"] ["a" "b"]]
                     [["a" "b" "### lint" "rawpaco commit 982e7197" "hits []"] ["a" "b"]]
                     [["a" "b"] ["a" "b"]]
                     [[] []]]]
    (is (= want (cut-features in)) (pr-str in))))

(defn cf-rec [id feats]
  {:features feats :task_type "write" :id id :answer "x\n" :job {:id id :features [A C]} :verify "accepted"})

(deftest GEN-FS-025
  (let [in-lines (str/split-lines (jl (cf-rec "unleashed-00001" [A C "```"])
                                      (cf-rec "unleashed-00002" [A C])
                                      (cf-rec "unleashed-00003" [A "### lint" "hits []"])))
        in (put R "cf25/in.jsonl" (str (str/join "\n" in-lines) "\n"))
        out (str R "/cf25/out.jsonl")
        r (gen {:env {"GEN_FAMILY" "mistral"}} "clean-features" in out)
        outs (str/split-lines (slurp out))
        p #(json/parse-string % true)]
    (is (= 0 (:exit r)) (:err r))
    (is (str/includes? (:out r) "2 of 3 records cleaned"))
    (is (= 3 (count outs)))
    (is (= (nth in-lines 1) (nth outs 1)))
    (is (= [A C] (:features (p (nth outs 0)))))
    (is (= [A] (:features (p (nth outs 2)))))
    (doseq [i [0 2]]
      (is (= (dissoc (p (nth in-lines i)) :features) (dissoc (p (nth outs i)) :features)))
      (is (= [A C] (get-in (p (nth outs i)) [:job :features]))))))

(deftest GEN-FS-026
  (let [r (gen {:env {"GEN_FAMILY" "mistral"}} "clean-features" (str R "/x.jsonl"))]
    (is (= 2 (:exit r)))
    (is (str/starts-with? (:err r) "usage:")))
  (let [out (str R "/cf26/out.jsonl")
        r (gen {:env {"GEN_FAMILY" "mistral"}} "clean-features" (str R "/missing.jsonl") out)]
    (is (= 1 (:exit r)))
    (is (not (fs/exists? out)))))

(let [{:keys [fail error]} (try (run-tests) (finally (fs/delete-tree R) (fs/delete-tree M)))]
  (System/exit (if (zero? (+ fail error)) 0 1)))
