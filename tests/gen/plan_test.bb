;; Tests of `plan-more` with chosen features and topics (stage 0,
;; 2026-12-15). Cases: tests/gen/cases/plan.cases.md (GEN-PLAN-NNN). Run:
;; bash tests/gen/run.sh. No network call.
(require '[clojure.test :refer [deftest is testing run-tests]]
         '[clojure.string :as str] '[clojure.edn :as edn] '[babashka.fs :as fs]
         '[babashka.process :as p])

(def repo (str (fs/parent (fs/parent (fs/parent (fs/absolutize *file*))))))
(def scratch (str (fs/create-dirs (fs/path repo "work"))))
(def R (str (fs/create-temp-dir {:dir scratch :prefix "tmp.gen-plan."})))

(def jobs0
  [{:id "unleashed-00001" :dialect "unleashed" :task_type "write" :topic "strings"
    :features ["unleashed.inline-var" "unleashed.interpolation"] :language "en"}
   {:id "unleashed-00002" :dialect "unleashed" :task_type "write" :topic "games"
    :features ["unleashed.generic" "unleashed.autofree"] :language "en"}])

(defn out-dir [n]
  (let [o (str (fs/create-dirs (fs/path R n)))]
    (spit (str o "/jobs.edn") (pr-str jobs0))
    o))

(defn gen [opts & args]
  (let [env (merge (into {} (remove (fn [[k _]] (str/starts-with? k "GEN_")) (System/getenv)))
                   {"GEN_FAMILY" "mistral" "OLLAMA_URL" "http://127.0.0.1:9"})]
    (apply p/sh {:dir (or (:dir opts) repo) :env env :continue true}
           "bb" (str repo "/gen/gen.bb") args)))

(defn jobs [o] (edn/read-string (slurp (str o "/jobs.edn"))))
(defn new-jobs [o] (drop 2 (jobs o)))

(deftest GEN-PLAN-001
  (let [a (out-dir "p1a") b (out-dir "p1b")
        ra (gen {} "plan-more" "unleashed=6" a "7")
        rb (gen {} "plan-more" "unleashed=6" b "7" "-" "-" "-")]
    (is (= 0 (:exit ra)) (:err ra))
    (is (= 0 (:exit rb)) (:err rb))
    (is (= (slurp (str a "/jobs.edn")) (slurp (str b "/jobs.edn"))))
    (is (= (map #(format "unleashed-%05d" %) (range 3 9)) (map :id (new-jobs a))))))

(deftest GEN-PLAN-002
  (let [o (out-dir "p2") r (gen {} "plan-more" "unleashed=4" o "7" "-" "unleashed.match")
        js (new-jobs o)]
    (is (= 0 (:exit r)) (:err r))
    (is (= 4 (count js)))
    (doseq [j js]
      (is (= "unleashed.match" (first (:features j))) (pr-str j))
      (is (<= 1 (count (:features j)) 2))
      (is (= (distinct (:features j)) (:features j))))
    (is (= "write" (:task_type (first js))))))

(deftest GEN-PLAN-003
  (let [o (out-dir "p3")
        r (gen {} "plan-more" "unleashed=4" o "7" "write" "unleashed.match,unleashed.generic" "games,text-report")
        js (new-jobs o)]
    (is (= 0 (:exit r)) (:err r))
    (is (= ["unleashed.match" "unleashed.generic" "unleashed.match" "unleashed.generic"] (map (comp first :features) js)))
    (is (= ["games" "text-report" "games" "text-report"] (map :topic js)))
    (is (every? #(= "write" (:task_type %)) js))))

(deftest GEN-PLAN-004
  (let [o (out-dir "p4") before (slurp (str o "/jobs.edn"))]
    (doseq [[fs* ts msg] [["unleashed.Match" "-" "unknown feature"]
                          ["objfpc.class" "-" "unknown feature"]
                          ["match" "-" "unknown feature"]
                          ["-" "Games" "unknown topic"]
                          ["-" "cooking" "unknown topic"]]]
      (let [r (gen {} "plan-more" "unleashed=2" o "7" "-" fs* ts)]
        (is (not= 0 (:exit r)) (pr-str fs* ts))
        (is (str/includes? (:err r) msg) (pr-str fs* ts (:err r)))
        (is (= before (slurp (str o "/jobs.edn"))))))))

(deftest GEN-PLAN-005
  (let [o (out-dir "p5")]
    (testing "relative OUT"
      (let [r (gen {:dir R} "plan-more" "unleashed=2" "p5" "7" "-" "unleashed.match")]
        (is (= 0 (:exit r)) (:err r))
        (is (= 4 (count (jobs o))))))
    (testing "absolute OUT"
      (let [r (gen {:dir "/tmp"} "plan-more" "unleashed=2" o "7" "-" "unleashed.match")]
        (is (= 0 (:exit r)) (:err r))
        (is (= 6 (count (jobs o))))))))

(let [{:keys [fail error]} (try (run-tests) (finally (fs/delete-tree R)))]
  (System/exit (if (zero? (+ fail error)) 0 1)))
