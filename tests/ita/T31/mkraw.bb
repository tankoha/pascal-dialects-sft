;; bb mkraw.bb FILES -- two raw records with the field stdin (T31 ITa)
(require '[cheshire.core :as json])
(let [d (first *command-line-args*) rd #(slurp (str d "/" %))
      rec (fn [id prompt f in] {:id id :dialect "objfpc" :task_type "write" :topic "input" :features [] :language "en" :prompt prompt
                                :answer (str "Reads.\n```pascal\n" (rd (str f ".pas")) "```\n") :expected_stdout (rd (str f ".expected"))
                                :stdin in :generator {:model "none"}})]
  (println (json/generate-string (rec "t31-good" "Add up the numbers after the count." "count-objfpc" (rd "count-objfpc.stdin"))))
  (println (json/generate-string (assoc (rec "t31-bad" "Double each value and name wrong ones." "checked-fpcdelphi" "1\n") :dialect "fpc-delphi"))))
