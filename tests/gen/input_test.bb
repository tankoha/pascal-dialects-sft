;; Tests of the topic input (T31): gen/input.bb and its use in gen/gen.bb.
;; Cases: tests/gen/cases/input.cases.md. Run: bash tests/gen/run.sh. No
;; network: a fake Ollama on 127.0.0.1 and a fake verifier that runs the
;; shell text of the line `// SH <text>` with main.stdin as its input.
(require '[clojure.test :refer [deftest is run-tests]]
         '[clojure.string :as str] '[babashka.fs :as fs] '[babashka.process :as p]
         '[cheshire.core :as json] '[org.httpkit.server :as hk])

(def repo (str (fs/parent (fs/parent (fs/parent (fs/absolutize *file*))))))
(doseq [f ["family.bb" "fewshot.bb" "copy.bb" "input.bb"]] (load-file (str repo "/gen/" f)))
(def R (str (fs/create-temp-dir {:dir (str (fs/create-dirs (fs/path repo "work"))) :prefix "tmp.gen-input."})))
(defn put [dir rel s] (let [f (fs/path dir rel)] (fs/create-dirs (fs/parent f)) (spit (str f) s) (str f)))

(def DV "devstral-small-2-64k:latest")
(def J {:id "fpcdelphi-00001" :dialect "fpc-delphi" :task_type "write" :topic "input"
        :features ["fpcdelphi.class"] :language "en"})

(defn answer [sh & [src]] (str "```pascal\nprogram P;\n// SH " sh "\nbegin\n  " (or src "ReadLn(N);") "\nend.\n```\n"))
(defn reply [ans stdin expected]
  (str "### prompt\nRead it.\n### answer\n" ans
       (when stdin (str "### stdin\n```text\n" stdin "\n```\n"))
       "### expected_stdout\n```text\n" expected "\n```\n### features\nfpcdelphi.class\n"))
(def good (reply (answer "read a; echo $((a*2))") "21" "42"))

(def fake-verify
  (let [f (put R "bin/verify"
               (str "#!/bin/bash\nmkdir -p work/verify/1\n"
                    "o=$(sed -n 's/^\\/\\/ SH //p' main.pas)\n"
                    "if [ -e main.stdin ]; then echo \"in $(base64 -w0 main.stdin)\"; else echo none; fi >> " R "/seen\n"
                    "[ -e main.stdin ] && i=main.stdin || i=/dev/null\n"
                    "out() { printf 'main.pas\\tfpc-delphi\\t0\\t%s\\t%s\\n' \"$1\" \"$2\"; exit; }\n"
                    "case $o in BROKEN) out compile-error 'main.pas(2,1) Error: broken';; SLOW) out timeout 10;; esac\n"
                    "printf '#!/bin/bash\\n%s\\n' \"$o\" > work/verify/1/main; chmod +x work/verify/1/main\n"
                    "if work/verify/1/main < $i | cmp -s - main.expected; then out accepted; else out wrong-output; fi\n"))]
    (fs/set-posix-file-permissions f "rwxr-xr-x") f))

(def reqs (atom []))
(defn lines [f] (if (fs/exists? f) (mapv #(json/parse-string % true) (remove str/blank? (str/split-lines (slurp f)))) []))

(defn run-out [n jobs replies]
  (reset! reqs [])
  (spit (str R "/seen") "")
  (let [o (str R "/" n)
        _ (put o "jobs.edn" (pr-str jobs))
        h (fn [req]
            (case (:uri req)
              "/api/tags" {:status 200 :body (json/generate-string {:models [{:name DV :digest "fake"}]})}
              "/api/chat" (let [b (json/parse-string (slurp (:body req)) true)
                                n (count (swap! reqs conj (:messages b)))]
                            {:status 200 :body (json/generate-string
                                                {:message {:content (nth replies (min (dec n) (dec (count replies))))}
                                                 :prompt_eval_count 1 :eval_count 1 :total_duration 1000000})})
              {:status 404}))
        s (hk/run-server h {:port 0 :legacy-return-value? false})
        env (merge (into {} (remove (fn [[k _]] (str/starts-with? k "GEN_")) (System/getenv)))
                   {"GEN_FAMILY" "mistral" "GEN_FEWSHOT" "0" "OLLAMA_URL" (str "http://127.0.0.1:" (hk/server-port s))})]
    (try (let [r (p/sh {:dir repo :env env :continue true} "bb" (str repo "/gen/gen.bb") "run" o fake-verify "1000" "1")]
           (is (= 0 (:exit r)) (:err r))
           {:raw (lines (str o "/raw.jsonl")) :log (lines (str o "/log.jsonl"))
            :seen (vec (remove str/blank? (str/split-lines (slurp (str R "/seen")))))})
         (finally (hk/server-stop! s)))))
(defn asked [i] (:content (last (nth @reqs i))))
(defn has [i & ss] (doseq [s ss] (is (str/includes? (asked i) s) s)))
(defn b64 [s] (.encodeToString (java.util.Base64/getEncoder) (.getBytes s)))

(deftest GEN-INPUT-001
  (let [{:keys [raw seen]} (run-out "i1" [J] [good])]
    (is (= [["accepted" "21\n"]] (mapv (juxt :verify :stdin) raw)))
    (is (= [(str "in " (b64 "21\n"))] seen))
    (has 0 "five sections" "### stdin" "ReadLn(N)")))

(deftest GEN-INPUT-002
  (let [{:keys [raw log seen]} (run-out "i2" [J] [(reply (answer "echo 42") nil "42") (reply (answer "echo 42") "" "42") good])]
    (is (= [["no-input" "no stdin section"] ["no-input" "no stdin section"] ["accepted" ""]] (mapv (juxt :outcome :detail) log)))
    (is (= 1 (count seen)))
    (has 1 "### stdin" "after ### answer")
    (is (= ["accepted"] (mapv :verify raw)))))

(deftest GEN-INPUT-003
  (let [{:keys [log]} (run-out "i3" [J] [(reply (answer "echo 42" "WriteLn(42);") "21" "42") good])]
    (is (= ["no-input" "the program does not read"] ((juxt :outcome :detail) (first log))))
    (has 1 "never does" "ReadLn")))

(deftest GEN-INPUT-004
  (doseq [s ["ReadLn(N);" "readln;" "x; READ (X)" "System.ReadLn(S)" "var s := readLn();" "Console.ReadLine()" "while not SeekEof do Read(A, B);"]]
    (is (reads-input? [s]) s)
    (is (reads-input? ["unit U; end." s]) s))
  (doseq [s ["WriteLn('ReadLn(N)');" "{ ReadLn(N) }" "(* ReadLn(N) *)" "// ReadLn(N)" "property A: Integer read FA write FA;"
             "function Read(X: Integer): Integer;" "procedure  ReadLn;" "S := Reader.ReadLine;" "MyReadLn(1);" "F.Read(B, 1);" "WriteLn(1);" ""]]
    (is (not (reads-input? [s])) s)))

(deftest GEN-INPUT-005
  (run-out "i5" [J] [(reply (answer "read a; echo $((a*3))") "21" "42") good])
  (has 1 "standard input (1 lines)" "```text\n21\n```" "printed exactly this" "63"))

(deftest GEN-INPUT-006
  (run-out "i6a" [J] [(reply (answer "SLOW") "21" "42") good])
  (has 1 "```text\n21\n```" "the input ends")
  (run-out "i6b" [(assoc J :topic "games")] [(reply (answer "SLOW") nil "42") (reply (answer "echo 42" "X;") nil "42")])
  (has 1 "not available for this topic")
  (run-out "i6c" [(assoc J :topic "games")] [(reply (answer "SLOW" "X;") nil "42") (reply (answer "echo 42" "X;") nil "42")])
  (is (= "The program did not finish within the time limit. Return the whole corrected reply." (asked 1))))

(deftest GEN-INPUT-007
  (let [j (assoc J :topic "games")
        {:keys [raw seen]} (run-out "i7" [j] [(reply (answer "echo 42" "X;") "21" "42")])]
    (is (= ["accepted"] (mapv :verify raw)))
    (is (not (contains? (first raw) :stdin)))
    (is (= ["none"] seen))
    (is (= (str "Job: " (json/generate-string j)) (asked 0)))))

(deftest GEN-INPUT-008
  (let [b ["ReadLn(N);"] ls #(str/join (repeat % "1\n"))]
    (is (nil? (stdin-problem J (ls 20) b)))
    (is (= "stdin too long" (stdin-problem J (ls 21) b)))
    (is (nil? (stdin-problem J (str (str/join (repeat 4095 "x")) "\n") b)))
    (is (= "stdin too long" (stdin-problem J (str (str/join (repeat 4096 "x")) "\n") b)))
    (is (nil? (stdin-problem (assoc J :topic "games") nil ["X"]))))
  (let [{:keys [log]} (run-out "i8" [J] [(reply (answer "read a") (str/join "\n" (repeat 21 "1")) "42") good])]
    (is (= "stdin too long" (:detail (first log))))
    (has 1 "20 lines")))

(deftest GEN-INPUT-009
  (let [{:keys [raw]} (run-out "i9" [J] [(reply (answer "BROKEN" "ReadLn(N); WriteLn(N * 2 + 0);") "21" "42")
                                         (reply (answer "read a; echo $((a*2))" "ReadLn(N); WriteLn(N * 2);") "21" "42")])]
    (is (= [["fpcdelphi-00001" "21\n"] ["fpcdelphi-00001-fix" "21\n"]] (mapv (juxt :id :stdin) raw)))))

(deftest GEN-INPUT-010
  (let [r {:prompt "P" :answer "A\n" :expected_stdout "42\n" :features ["f"]}]
    (is (= "### prompt\nP\n### answer\nA\n\n### expected_stdout\n```text\n42\n```\n### features\nf\n" (reply-text r)))
    (is (= "### prompt\nP\n### answer\nA\n\n### stdin\n```text\n21\n```\n### expected_stdout\n```text\n42\n```\n### features\nf\n"
           (reply-text (assoc r :stdin "21\n"))))
    (is (= "A" (str/trim (reply-answer (reply-text (assoc r :stdin "21\n"))))))))

(deftest GEN-INPUT-011
  (let [k #(input-kind (format "oxygene-%05d" %))]
    (is (= {:plain 80 :count 40 :seekeof 20 :lines 20 :ioresult 20 :trystr 20} (frequencies (map k (range 1 201)))))
    (doseq [t [#(< % 13) #(<= 13 % 15) #(<= 16 % 17) #(>= % 18)]]
      (is (<= 4 (count (set (for [n (range 1 201) :when (t (mod (dec n) 20))] (k n)))))))
    (is (nil? (input-kind "example-01")))
    (is (not (str/includes? (input-job-text {:topic "input" :id "oxygene-00001" :dialect "oxygene"}) "ReadLn(N)")))))

(deftest GEN-INPUT-012
  (run-out "i12" [J] ["nothing" good])
  (has 1 "five sections"))

(defn job [n & [d]] (assoc J :id (format "%s-%05d" (or d "fpcdelphi") n) :dialect (or d "fpc-delphi")))
(defn of-kind [k] (first (filter #(= k (input-kind (format "x-%05d" %))) (range 1 100))))

(deftest GEN-INPUT-013
  (let [ts (map #(input-theme (:id (job %))) (range 1 61))]
    (is (every? string? ts))
    (is (>= 4 (apply max (vals (frequencies ts)))))
    (doseq [n (range 1 61) :let [j (job n)]]
      (is (str/includes? (input-job-text j) (str "Theme: " (input-theme (:id j)))))
      (is (= (= :lines (input-kind (:id j))) (boolean (some #{(input-theme (:id j))} text-themes)))))
    (is (nil? (input-theme "example-01")))
    (is (not (str/includes? (input-job-text (assoc J :id "example-01")) "Theme")))))

(deftest GEN-INPUT-014
  (let [f #(stdin-problem (job 1) "1 2\n" [%])]
    (doseq [s ["while not Eof do Read(N);" "while not eof(input) do begin Read(Temp); L.Add(Temp); end;" "while not (Eof) do read (N);"]]
      (is (= "Eof with Read" (f s)) s))
    (doseq [s ["while not SeekEof do Read(N);" "while not Eof do ReadLn(N);" "var C: Char; begin while not Eof do Read(C);"
               "while not Eof do begin while not Eoln do Read(N); ReadLn; end;" "{ while not Eof } Read(N);"]]
      (is (nil? (f s)) s))))

(deftest GEN-INPUT-015
  (let [io (job (of-kind :ioresult)) tr (job (of-kind :trystr))
        a ["{$I-} ReadLn(N); {$I+} if IOResult <> 0 then"] b ["ReadLn(S); if TryStrToInt(S, N) then"]]
    (doseq [[j p] [[io a] [tr b]]]
      (is (= "no wrong value" (stdin-problem j "1\n-2 3.5\n" p)))
      (is (nil? (stdin-problem j "1\nabc\n" p))))
    (is (= "no IOResult" (stdin-problem io "1\nabc\n" b)))
    (is (= "no IOResult" (stdin-problem io "1\nabc\n" ["ReadLn(S); // IOResult"])))
    (is (nil? (stdin-problem (job (of-kind :ioresult) "oxygene") "1\nabc\n" ["readLn();"])))
    (run-out "i15" [io] [good good good good])
    (has 1 "wrong value" "abc")))

(deftest GEN-INPUT-016
  (doseq [[d s] {"Eof with Read" "SeekEof" "no wrong value" "abc" "no IOResult" "{$I-}"}]
    (is (str/includes? (no-input-text d) s) d)))

(deftest GEN-INPUT-017
  (let [t (fn [k & [d]] (input-job-text (job (of-kind k) d))) spec (slurp "data-spec/spec.md")]
    (is (str/includes? (t :plain) "drops the rest of its line"))
    (is (str/includes? (t :seekeof) "while not SeekEof do Read(N)"))
    (is (str/includes? (t :ioresult) "Code := IOResult"))
    (is (str/includes? (no-input-text "no IOResult") "Code := IOResult"))
    (doseq [k [:plain :seekeof :ioresult]] (is (not (re-find #"IOResult|SeekEof|drops the rest" (t k "oxygene")))))
    (is (str/includes? spec "drops the rest of its line"))
    (is (str/includes? spec "Code := IOResult"))))

(let [{:keys [fail error]} (try (run-tests) (finally (fs/delete-tree R)))]
  (System/exit (if (zero? (+ fail error)) 0 1)))
