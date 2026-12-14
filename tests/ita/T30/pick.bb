;; T30 ITa: the lines of the given JSONL files whose top-level "id" is one of
;; IDS (comma-separated), in the order of IDS. Nested objects have their own
;; "id" keys, so a text search is not enough. The key `class`, which
;; qlora_dataset writes into its output records, is dropped, so the
;; lines are raw records again (qlora_dataset refuses a duplicate key).
;; Usage: bb pick.bb IDS FILE...
(require '[cheshire.core :as j] '[clojure.string :as str])
(let [[ids & files] *command-line-args*
      want (str/split ids #",")
      by-id (into {} (for [f files, l (str/split-lines (slurp f)) :when (not (str/blank? l))]
                       (let [o (j/parse-string l)] [(get o "id") (j/generate-string (dissoc o "class"))])))]
  (doseq [i want]
    (if-let [l (by-id i)]
      (println l)
      (binding [*out* *err*] (println "no record" i) (System/exit 1)))))
