;; Retrieval few-shot and the pool (tch-fpc docs/DESIGN.md 8.20; T26, written
;; by the harness owner). The pure part, loaded by gen/gen.bb and by
;; tests/gen/fewshot_test.bb after gen/family.bb.
;;
;; Selection per job: the pool entries of the job's dialect that are not
;; from the same job, by Jaccard of the features sets (highest first), then
;; the job's topic first, then MD5 of "<job id>\t<source>" ascending; the
;; first k are shown. The source (OUT:ID) stands for the record id of the
;; design, because record ids repeat across runs.
;;
;; A pool entry (one JSON line) is a few-shot example with two more keys:
;; source, generator, job (the example's job line), reply, plus features
;; (the record's own list) and origin_job (the job that made the record), and
;; lint when the record has one (T27).
;; A line of a static few-shot file has neither; its job.features stand in.
(require '[clojure.string :as str] '[babashka.fs :as fs])

(defn jaccard [a b]
  ;; |A ∩ B| / |A ∪ B| as a ratio; 0 for two empty sets
  (let [a (set a) b (set b) u (count (into a b))]
    (if (zero? u) 0 (/ (count (filter b a)) u))))

(defn md5-hex [s]
  (let [md (java.security.MessageDigest/getInstance "MD5")]
    (apply str (map #(format "%02x" %) (.digest md (.getBytes (str s) "UTF-8"))))))

(defn tie-key [job-id source] (md5-hex (str job-id "\t" source)))

(defn cut-features [items]
  ;; a features list without what is not ids: a code fence before the first
  ;; id is skipped, the first fence or heading (`#`) after an id ends it.
  ;; devstral fenced the ids or went on with a fenced line or a `### lint`
  ;; block (stage 2, 2026-12-20: 51 of 1 113 records)
  (let [mark? #(or (str/starts-with? % "```") (str/starts-with? % "#"))]
    (vec (take-while (complement mark?) (drop-while #(str/starts-with? % "```") items)))))

(defn parse-features [section]
  ;; the ### features section of a reply (spec.md 2): the ids up to its
  ;; first blank line, split at commas and line ends, trimmed, literally,
  ;; then cut-features. Generators sometimes add notes after a blank line
  ;; (stage 0, 2026-12-15)
  (let [ls (drop-while str/blank? (str/split-lines (str section)))
        para (take-while (complement str/blank?) ls)]
    (cut-features (vec (remove str/blank? (map str/trim (str/split (str/join "\n" para) #"[,\n]")))))))

(defn feature-id? [s]
  ;; a feature id as dialects.md writes them: <dialect>.<name>, lower case
  (boolean (re-matches #"[a-z][a-z0-9-]*\.[a-z0-9-]+" (str s))))

(def job-keys [:id :dialect :task_type :topic :features :language])

(defn same-job? [e job]
  (= (select-keys (:origin_job e) job-keys) (select-keys job job-keys)))

(defn entry-features [e] (or (:features e) (get-in e [:job :features])))

(defn ranked [pool job]
  ;; [entry jaccard same-topic?] of the candidates, best first
  (->> pool
       (filter #(= (:dialect job) (get-in % [:job :dialect])))
       (remove #(and (:origin_job %) (same-job? % job)))
       (map (fn [e] [e (jaccard (:features job) (entry-features e)) (= (:topic job) (get-in e [:job :topic]))]))
       (sort-by (fn [[e j t]] [(- j) (if t 0 1) (tie-key (:id job) (:source e)) (str (:source e))]))
       vec))

(defn select-examples [pool job k]
  (mapv first (take k (ranked pool job))))

(defn reply-text [rec]
  ;; a record back in the reply format of spec.md section 2 (stdin: T31)
  (str "### prompt\n" (:prompt rec) "\n### answer\n" (:answer rec)
       (when-let [i (:stdin rec)] (str "\n### stdin\n```text\n" i "```"))
       "\n### expected_stdout\n```text\n" (:expected_stdout rec) "```\n### features\n"
       (str/join ", " (:features rec)) "\n"))

(defn example-job [rec n]
  ;; the job line shown with an example: id example-NNN, and only the job's
  ;; features the record really lists (else its first three)
  (let [fs (filter (set (:features rec)) (get-in rec [:job :features]))]
    (assoc (:job rec) :id (format "example-%03d" n)
           :features (vec (if (seq fs) fs (take 3 (:features rec)))))))

(defn source-out [root out]
  ;; OUT relative to the repository root when under it, else absolute
  (let [r (canon root) o (canon out)]
    (str (if (.startsWith o r) (.relativize r o) o))))

(defn pool-entries [fam root out recs]
  ;; the pool entries from the raw lines RECS of the run OUT: accepted, not
  ;; a fix record, made with the leak check on, no rawpaco hit (lint.hits
  ;; empty or no lint yet), every feature an id (feature-id?; records made
  ;; before parse-features may hold notes); a record by a model the family
  ;; does not allow
  ;; throws. Returns {:entries [...] :skipped {reason count}}
  (let [so (source-out root out)
        sorted (for [r recs]
                 (cond (not= "accepted" (:verify r)) [:not-accepted r]
                       (or (= "fix" (:task_type r)) (str/ends-with? (str (:id r)) "-fix")) [:fix r]
                       (not (model-allowed? fam (get-in r [:generator :model])))
                       (throw (ex-info (str so ":" (:id r) ": generator.model " (get-in r [:generator :model])
                                            " is not allowed in family " (:family fam)) {}))
                       (not (true? (get-in r [:generator :leak_check]))) [:no-leak-check r]
                       (seq (get-in r [:lint :hits])) [:lint r]
                       (not-every? feature-id? (:features r)) [:bad-features r]
                       :else [:ok r]))
        sorted (doall sorted)
        oks (map second (filter #(= :ok (first %)) sorted))]
    {:entries (vec (for [[i r] (map-indexed vector oks)]
                     (cond-> {:source (str so ":" (:id r)) :generator (:generator r)
                              :job (example-job r (inc i)) :features (:features r)
                              :origin_job (:job r) :reply (reply-text r)}
                       (:lint r) (assoc :lint (:lint r)))))
     :skipped (into {:not-accepted 0 :fix 0 :no-leak-check 0 :lint 0 :bad-features 0}
                    (frequencies (remove #{:ok} (map first sorted))))}))

(defn pool-report [entries skipped]
  ;; lines: skipped counts, the entries rawpaco never saw (a run without
  ;; GEN_RAWPACO, T27), then per dialect the entries, feature, topic and
  ;; task-type counts (the coverage target of 8.20)
  (let [cnt (fn [xs] (str/join ", " (for [[k n] (sort (frequencies xs))] (str k " " n))))]
    (concat
     [(str "skipped: not accepted " (:not-accepted skipped) ", fix " (:fix skipped)
           ", no leak check " (:no-leak-check skipped) ", lint " (:lint skipped)
           ", bad features " (:bad-features skipped))
      (str "without lint (rawpaco not run): " (count (remove :lint entries)))]
     (for [[d es] (sort-by key (group-by #(get-in % [:job :dialect]) entries))]
       (str d " " (count es) " entries; features " (cnt (mapcat :features es))
            "; topics " (cnt (map #(get-in % [:job :topic]) es))
            "; task types " (cnt (map #(get-in % [:job :task_type]) es)))))))
