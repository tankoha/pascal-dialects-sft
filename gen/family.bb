;; Generator families (tch-fpc docs/DESIGN.md 8.21; T29, written by the
;; harness owner). The data set in data/<family>/ is made only of output of
;; the models its family.edn allows; this file holds the pure part of that
;; guard, loaded by gen/gen.bb and by tests/gen/family_test.bb (and
;; tests/gen/fewshot_test.bb, T26).
;; family.edn: :family, :historical, :allow (regular expressions on
;; generator.model, as strings: EDN has no regex literal), :gen-model (the
;; default GEN_MODEL), :pool (the few-shot file, a path from the repository
;; root), :hints (repair hints added to data-spec/repair-hints.edn),
;; :card-notes, :data-sets. Paths are compared after normalisation
;; (absolute, `..` and symbolic links resolved), names literally.
(require '[clojure.string :as str] '[clojure.edn :as edn] '[clojure.java.io :as io]
         '[cheshire.core :as json] '[babashka.fs :as fs])

(defn- canon [p]
  ;; absolute and normalised; symbolic links resolved where the path exists
  ;; (an OUT that is not made yet is normalised only)
  (let [a (.normalize (.toAbsolutePath (fs/path (str p))))]
    (loop [q a tail []]
      (cond (nil? q) a
            (fs/exists? q) (reduce #(.resolve %1 (str %2)) (.toRealPath q (make-array java.nio.file.LinkOption 0)) tail)
            :else (recur (.getParent q) (into [(.getFileName q)] tail))))))

(defn families [root]
  (vec (sort (for [d (fs/list-dir (fs/path root "data"))
                   :when (fs/exists? (fs/path d "family.edn"))]
               (str (fs/file-name d))))))

(defn read-family [root name]
  (let [known (families root)]
    (when-not (and (string? name) (re-matches #"[a-z0-9-]+" name) (some #{name} known))
      (throw (ex-info (str "unknown family " (pr-str name) " (known: " (str/join ", " known) ")") {})))
    (let [f (edn/read-string (slurp (str (fs/path root "data" name "family.edn"))))]
      (when-not (= name (:family f))
        (throw (ex-info (str "data/" name "/family.edn says :family " (pr-str (:family f))) {})))
      (assoc f :allow-re (mapv re-pattern (:allow f)) :dir (canon (fs/path root "data" name))))))

(defn family-of-path [root p]
  ;; the family whose runs/ directory holds P (not runs/ itself), else nil
  (let [d (canon (fs/path root "data")) c (canon p)]
    (when (and (.startsWith c d) (>= (- (.getNameCount c) (.getNameCount d)) 3)
               (= "runs" (str (.getName c (+ 1 (.getNameCount d))))))
      (let [f (str (.getName c (.getNameCount d)))]
        (when (some #{f} (families root)) f)))))

(defn resolve-family [root gen-family out]
  ;; the family's name from GEN_FAMILY and/or the OUT path; throws when there
  ;; is none or they disagree
  (let [from-out (when out (family-of-path root out))
        need "needs GEN_FAMILY=<family> or an OUT under data/<family>/runs/"]
    (when gen-family (read-family root gen-family))
    (cond (and gen-family from-out (not= gen-family from-out))
          (throw (ex-info (str "GEN_FAMILY=" gen-family " but OUT is in family " from-out) {}))
          gen-family gen-family
          from-out from-out
          :else (throw (ex-info (str "no generator family: " need " (known: "
                                     (str/join ", " (families root)) ")") {})))))

(defn model-allowed? [fam model]
  (boolean (and (string? model) (seq model) (some #(re-find % model) (:allow-re fam)))))

(defn under-family? [fam path]
  (.startsWith (canon path) (:dir fam)))

(defn read-lines [path]
  ;; [line-number parsed-object] of the non-blank lines
  (vec (for [[i l] (map-indexed vector (str/split-lines (slurp (str path))))
             :when (not (str/blank? l))]
         [(inc i) (json/parse-string l true)])))

(defn check-examples [fam path]
  ;; the lines of a few-shot or pool file whose generator.model the family
  ;; does not allow (a line without one is a hit too)
  (vec (for [[n o] (read-lines path)
             :let [m (get-in o [:generator :model])]
             :when (not (model-allowed? fam m))]
         {:file (str path) :line n :id (or (:source o) (:id o))
          :hit (if m (str "model " m) "no generator.model")})))

(defn compile-hints [hs]
  (into {} (for [[d v] hs] [d (mapv (fn [[p t]] [(re-pattern p) t]) v)])))

(defn merge-hints [shared own]
  ;; per dialect: the family's entries first, then the shared ones whose
  ;; pattern the family did not give
  (into {} (for [d (distinct (concat (keys shared) (keys own)))
                 :let [o (get own d []) ps (set (map first o))]]
             [d (vec (concat o (remove #(ps (first %)) (get shared d []))))])))

(defn hints [root fam]
  (compile-hints (merge-hints (edn/read-string (slurp (str (fs/path root "data-spec" "repair-hints.edn"))))
                              (or (:hints fam) {}))))

(defn pool-path [root fam]
  (when (:pool fam) (str (fs/path root (:pool fam)))))

(defn check-family [root fam dir]
  ;; hits in every *.jsonl of DIR and in the family's pool: a record or
  ;; example by a model the family does not allow, and a generator.fewshot
  ;; source by such a model or of unknown origin. A source OUT:ID is looked
  ;; up in the :source of the family's pool and of every
  ;; data/<family>/pools/*.jsonl (retrieval pools, T26), then in
  ;; OUT/raw.jsonl (OUT from the repository root or absolute)
  (let [pool (pool-path root fam)
        pool-lines (when (and pool (fs/exists? pool)) (read-lines pool))
        pool-dir (fs/path (:dir fam) "pools")
        other-pools (when (fs/exists? pool-dir) (sort (map str (fs/glob pool-dir "*.jsonl"))))
        by-source (into {} (for [[_ o] (concat (mapcat read-lines other-pools) pool-lines) :when (:source o)]
                             [(:source o) (get-in o [:generator :model])]))
        raw-cache (atom {})
        raw-model (fn [src]
                    (let [[out id] (str/split src #":" 2)
                          f (fs/path root out "raw.jsonl")
                          f (if (fs/absolute? (fs/path out)) (fs/path out "raw.jsonl") f)]
                      (when (and id (fs/exists? f))
                        (let [m (or (@raw-cache f)
                                    ((swap! raw-cache assoc f
                                            (into {} (for [[_ o] (read-lines f)] [(:id o) (get-in o [:generator :model])])))
                                     f))]
                          (if (contains? m id) {:model (m id)} nil)))))
        pool-c (when pool-lines (canon pool))
        files (cons nil (remove #(= pool-c (canon %)) (sort (map str (fs/glob dir "*.jsonl")))))
        rec-hits (for [f files
                       [n o] (if f (read-lines f) pool-lines)
                       ;; a raw line without a record (no sections) is no data;
                       ;; a pool line must say its model
                       :when (or (nil? f) (:generator o))
                       :let [m (get-in o [:generator :model])]
                       hit (concat
                            (when-not (model-allowed? fam m) [(if m (str "model " m) "no generator.model")])
                            (for [src (get-in o [:generator :fewshot])
                                  :let [m2 (if (contains? by-source src) {:model (by-source src)} (raw-model src))]
                                  :when (not (and m2 (model-allowed? fam (:model m2))))]
                              (if m2 (str "few-shot " src " by " (:model m2)) (str "few-shot " src " unresolved"))))]
                   {:file (or f pool) :line n :id (or (:id o) (:source o)) :hit hit})]
    (vec rec-hits)))
