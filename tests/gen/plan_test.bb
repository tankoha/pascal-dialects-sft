;; Tests of `plan-more` with chosen features and topics (stage 0,
;; 2026-12-15). Cases: tests/gen/cases/plan.cases.md (GEN-PLAN-NNN). Run:
;; bash tests/gen/run.sh. No network call.
(require '[clojure.test :refer [deftest is testing run-tests]]
         '[clojure.string :as str] '[clojure.edn :as edn] '[babashka.fs :as fs]
         '[babashka.process :as p] '[cheshire.core :as json] '[org.httpkit.server :as hk])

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
                   {"GEN_FAMILY" "mistral" "OLLAMA_URL" "http://127.0.0.1:9"}
                   (:env opts))]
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

;; ---- GEN_PLAN_FIRST (stage 2, 2026-12-16) ----

(deftest GEN-PLAN-006
  (let [a (out-dir "p6a") b (out-dir "p6b")
        ra (gen {:env {"GEN_PLAN_FIRST" "1"}} "plan-more" "unleashed=4" a "7" "-" "-" "text-report,records")
        rb (gen {} "plan-more" "unleashed=4" b "7" "-" "-" "text-report,records")
        ja (jobs a) jb (jobs b)]
    (is (= 0 (:exit ra)) (:err ra))
    (is (= 0 (:exit rb)) (:err rb))
    (is (= ["unleashed-00003" "unleashed-00004" "unleashed-00005" "unleashed-00006" "unleashed-00001" "unleashed-00002"]
           (map :id ja)))
    (is (= (take 4 ja) (drop 2 jb)))
    (is (= jobs0 (drop 4 ja)))))

(deftest GEN-PLAN-007
  (let [os (for [[n v] [["p7a" nil] ["p7b" ""] ["p7c" "0"]]]
             (let [o (out-dir n)
                   r (gen {:env (when v {"GEN_PLAN_FIRST" v})} "plan-more" "unleashed=2" o "7")]
               (is (= 0 (:exit r)) (str n (:err r)))
               (slurp (str o "/jobs.edn"))))]
    (is (apply = os))
    (is (= jobs0 (take 2 (edn/read-string (first os)))))))

(deftest GEN-PLAN-008
  (let [o (out-dir "p8") before (slurp (str o "/jobs.edn"))]
    (doseq [v ["yes" "true" "2"]]
      (let [r (gen {:env {"GEN_PLAN_FIRST" v}} "plan-more" "unleashed=2" o "7")]
        (is (= 2 (:exit r)) v)
        (is (str/includes? (:err r) "GEN_PLAN_FIRST") (str v (:err r)))
        (is (= before (slurp (str o "/jobs.edn"))) v)))))

(def DV "devstral-small-2-64k:latest")

(def good-reply
  (str "### prompt\nWrite it.\n### answer\nThe program:\n\n```pascal\n{$mode unleashed}\nprogram P;\nbegin\n  WriteLn(3)\nend.\n```\n"
       "### expected_stdout\n```text\n3\n```\n### features\nunleashed.generic\n"))

(deftest GEN-PLAN-009
  (let [o (out-dir "p9")
        v (str (fs/path R "verify"))
        h (fn [req]
            (case (:uri req)
              "/api/tags" {:status 200 :body (json/generate-string {:models [{:name DV :digest "fake"}]})}
              "/api/chat" (do (slurp (:body req))
                              {:status 200 :body (json/generate-string {:message {:content good-reply}
                                                                         :prompt_eval_count 1 :eval_count 1
                                                                         :total_duration 1000000})})
              {:status 404}))
        s (hk/run-server h {:port 0 :legacy-return-value? false})]
    (spit v "#!/bin/bash\nprintf 'main.pas\\tunleashed\\t0\\taccepted\\t\\n'\n")
    (fs/set-posix-file-permissions v "rwxr-xr-x")
    (spit (str o "/raw.jsonl") (str (json/generate-string {:id "unleashed-00001" :verify "compile-error" :job (first jobs0)}) "\n"))
    (try
      (let [p (gen {:env {"GEN_PLAN_FIRST" "1"}} "plan-more" "unleashed=1" o "7")
            r (gen {:env {"OLLAMA_URL" (str "http://127.0.0.1:" (hk/server-port s)) "GEN_COPY_CHECK" "0"}}
                   "run" o v "1")
            ids (for [l (str/split-lines (slurp (str o "/raw.jsonl"))) :when (not (str/blank? l))]
                  (get-in (json/parse-string l true) [:job :id]))]
        (is (= 0 (:exit p)) (:err p))
        (is (= 0 (:exit r)) (:err r))
        (is (= ["unleashed-00001" "unleashed-00003"] ids)))
      (finally (hk/server-stop! s)))))

(let [{:keys [fail error]} (try (run-tests) (finally (fs/delete-tree R)))]
  (System/exit (if (zero? (+ fail error)) 0 1)))
