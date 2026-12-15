;; Tests of which answer block is a unit in gen/gen.bb's verify (stage 1
;; follow-up, 2026-12-16). Cases: tests/gen/cases/blocks.cases.md
;; (GEN-BLK-NNN). Run: bash tests/gen/run.sh. No network: a fake Ollama on
;; 127.0.0.1 and a fake verifier that copies the files it gets.
(require '[clojure.test :refer [deftest is run-tests]]
         '[clojure.string :as str] '[babashka.fs :as fs] '[babashka.process :as p]
         '[cheshire.core :as json] '[org.httpkit.server :as hk])

(def repo (str (fs/parent (fs/parent (fs/parent (fs/absolutize *file*))))))
(def scratch (str (fs/create-dirs (fs/path repo "work"))))
(def R (str (fs/create-temp-dir {:dir scratch :prefix "tmp.gen-blocks."})))
;; a pool must lie under data/mistral/ (git-ignored runs/)
(def M (str (fs/create-dirs (fs/path repo "data/mistral/runs" (str "blocks-test-" (System/nanoTime))))))

(defn put [dir rel s] (let [f (fs/path dir rel)] (fs/create-dirs (fs/parent f)) (spit (str f) s) (str f)))

(def ML "mistral.mistral-large-3-675b-instruct")
(def DV "devstral-small-2-64k:latest")

(defn reply [& blocks]
  (str "### prompt\nWrite it.\n### answer\nThe program:\n\n"
       (str/join "\n" (map #(str "```pascal\n" % "```\n") blocks))
       "### expected_stdout\n```text\n1\n```\n### features\nunleashed.class\n"))

(def J {:id "unleashed-00020" :dialect "unleashed" :task_type "unit" :topic "simulation"
        :features ["unleashed.class"] :language "en"})

(def entry {:source "data/mistral/runs/s0:unleashed-00070" :generator {:model ML}
            :job (assoc J :id "example-001") :origin_job (assoc J :id "unleashed-00070")
            :features ["unleashed.class"]
            :reply (reply "program Ex;\nbegin\n  WriteLn(1);\nend.\n")})

(def pool-file (put M "pool.jsonl" (str (json/generate-string entry) "\n")))

(defn with-fake-ollama [content f]
  (let [h (fn [req]
            (case (:uri req)
              "/api/tags" {:status 200 :body (json/generate-string {:models [{:name DV :digest "fake"}]})}
              "/api/chat" (do (slurp (:body req))
                              {:status 200 :body (json/generate-string {:message {:content content}
                                                                       :prompt_eval_count 1 :eval_count 1
                                                                       :total_duration 1000000})})
              {:status 404}))
        s (hk/run-server h {:port 0 :legacy-return-value? false})]
    (try (f (str "http://127.0.0.1:" (hk/server-port s)))
         (finally (hk/server-stop! s)))))

;; copies the .pas files of its directory to $FAKE_VERIFY_COPY, then accepts
(def fake-verify
  (let [f (put R "bin/verify" (str "#!/bin/bash\ncp ./*.pas \"$FAKE_VERIFY_COPY/\"\n"
                                   "printf 'main.pas\\tunleashed\\t0\\taccepted\\t\\n'\n"))]
    (fs/set-posix-file-permissions f "rwxr-xr-x")
    f))

(defn lines [f] (mapv #(json/parse-string % true) (str/split-lines (slurp f))))

(defn run-blocks
  ;; one job answered with BLOCKS; {:files {name content} :outcome first-outcome}
  [n & blocks]
  (with-fake-ollama (apply reply blocks)
    (fn [url]
      (let [o (str R "/" n) c (str (fs/create-dirs (fs/path R (str n "-copy"))))]
        (put o "jobs.edn" (pr-str [J]))
        (let [env (merge (into {} (remove (fn [[k _]] (str/starts-with? k "GEN_")) (System/getenv)))
                         {"GEN_FAMILY" "mistral" "OLLAMA_URL" url "GEN_FEWSHOT_POOL" pool-file
                          "GEN_COPY_CHECK" "0" "FAKE_VERIFY_COPY" c})
              r (p/sh {:dir repo :env env :continue true} "bb" (str repo "/gen/gen.bb") "run" o fake-verify)]
          (is (= 0 (:exit r)) (:err r))
          {:files (into {} (for [f (fs/list-dir c)] [(str (fs/file-name f)) (slurp (str f))]))
           :outcome (:outcome (first (lines (str o "/log.jsonl"))))})))))

(def prog "{$mode unleashed}\nprogram TrafficLightTest;\nuses TrafficLightUnit;\nbegin\n  WriteLn(1);\nend.\n")

(deftest GEN-BLK-001
  (let [u "{$mode unleashed}\nunit TrafficLightUnit;\ninterface\nimplementation\nend.\n"
        {:keys [files outcome]} (run-blocks "b1" u prog)]
    (is (= #{"TrafficLightUnit.pas" "main.pas"} (set (keys files))))
    (is (= u (files "TrafficLightUnit.pas")))
    (is (= prog (files "main.pas")))
    (is (= "accepted" outcome))))

(deftest GEN-BLK-002
  (let [u "\n// shapes\n(* area *)\n{ note }\nunit Shapes;\ninterface\nimplementation\nend.\n"
        p "program P;\nbegin\nend.\n"
        {:keys [files]} (run-blocks "b2" u p)]
    (is (= #{"Shapes.pas" "main.pas"} (set (keys files))))
    (is (= u (files "Shapes.pas")))
    (is (= p (files "main.pas")))))

(deftest GEN-BLK-003
  (let [u "unit Shapes;\n{$mode unleashed}\ninterface\nimplementation\nend.\n"
        p "program P;\nbegin\nend.\n"
        {:keys [files]} (run-blocks "b3" u p)]
    (is (= #{"Shapes.pas" "main.pas"} (set (keys files))))
    (is (= u (files "Shapes.pas")))))

(deftest GEN-BLK-004
  (let [u "{$MODE UNLEASHED}\nUNIT MixedName;\ninterface\nimplementation\nend.\n"
        {:keys [files]} (run-blocks "b4" u "program P;\nbegin\nend.\n")]
    (is (= #{"MixedName.pas" "main.pas"} (set (keys files))))
    (is (= u (files "MixedName.pas")))))

(deftest GEN-BLK-005
  (let [p "{$mode unleashed}\nprogram P;\nbegin\n  // uses unit Foo;\nend.\n"
        {:keys [files]} (run-blocks "b5" p)]
    (is (= #{"main.pas"} (set (keys files))))
    (is (= p (files "main.pas")))))

(deftest GEN-BLK-006
  (let [{:keys [files outcome]} (run-blocks "b6" "{$mode unleashed}\nunit Shapes;\ninterface\nimplementation\nend.\n")]
    (is (= {} files))
    (is (= "no-program" outcome))))

(let [{:keys [fail error]} (try (run-tests) (finally (fs/delete-tree R) (fs/delete-tree M)))]
  (System/exit (if (zero? (+ fail error)) 0 1)))
