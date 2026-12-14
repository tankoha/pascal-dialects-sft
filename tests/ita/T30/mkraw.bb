;; T30 ITa: a raw JSONL for qlora_dataset from the planted files.
;; Usage: bb mkraw.bb FILESDIR > raw.jsonl
;; One record per program (flaky, stable, seq), dialect objfpc, task type
;; write; the answer is the program in a ```pascal fence; expected_stdout the
;; .expected file.
(require '[cheshire.core :as j] '[clojure.string :as str])
(def d (first *command-line-args*))
(doseq [n ["flaky" "stable" "seq"]]
  (println (j/generate-string
            {:id (str "t30-" n) :dialect "objfpc" :task_type "write" :topic "concurrency"
             :language "en" :features [] :prompt (str "T30 planted program " n)
             :answer (str "Code:\n```pascal\n" (slurp (str d "/" n "-objfpc.pas")) "```\n")
             :expected_stdout (slurp (str d "/" n "-objfpc.expected"))
             :generator {:model "planted"}})))
