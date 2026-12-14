;; rawpaco as a second check after the verifier (tch-fpc docs/DESIGN.md
;; 8.20; T27, written by the harness owner). Loaded by gen/gen.bb and by
;; tests/gen/lint_test.bb.
;;
;; rawpaco runs on the sources of an accepted record with
;; --format=json --fail-on=warning --only=<lint-rules>. A hit of a gate
;; rule (user, 2026-12-13) rejects the record when the driver's gate is on;
;; the other rules are report-only. A clean run never makes a record pass:
;; the verifier is the judge.
(require '[clojure.string :as str] '[babashka.fs :as fs] '[babashka.process :as p]
         '[cheshire.core :as json])

(def lint-rules ["RAWPACO-MEM-001" "RAWPACO-MEM-002" "RAWPACO-MEM-003" "RAWPACO-MEM-004" "RAWPACO-MEM-005"
                 "RAWPACO-DEFENSE-001" "RAWPACO-SEC-001" "RAWPACO-SEC-002" "RAWPACO-HALLUC-001"])
(def gate-rules ["RAWPACO-MEM-001" "RAWPACO-MEM-003" "RAWPACO-MEM-004" "RAWPACO-MEM-005" "RAWPACO-DEFENSE-001"])

(defn parse-output [out]
  ;; the hits of rawpaco's JSON output (after its banner line), each
  ;; {:rule :file (name only) :line :column :severity :message}; throws when
  ;; there is no JSON array
  (let [ls (str/split-lines (str out))
        js (drop-while #(not (str/starts-with? (str/triml %) "[")) ls)
        hs (when (seq js)
             (try (json/parse-string (str/join "\n" js) true)
                  (catch Exception _ nil)))]
    (when-not (sequential? hs)
      (throw (ex-info (str "rawpaco printed no JSON array: " (subs (str out) 0 (min 300 (count (str out))))) {})))
    (vec (for [h hs]
           {:rule (:ruleId h) :file (str (fs/file-name (str (:file h)))) :line (:line h)
            :column (:column h) :severity (:severity h) :message (:message h)}))))

(defn gate-hits [hits]
  (let [g (set gate-rules)] (filterv #(g (:rule %)) hits)))

(defn lint-detail [hits]
  ;; the detail of a `lint` outcome: rule id, file:line and rawpaco's message
  (str/join "; " (for [h hits] (str (:rule h) " " (:file h) ":" (:line h) " " (:message h)))))

(defn rawpaco-args [files]
  (concat ["--format=json" "--fail-on=warning" (str "--only=" (str/join "," lint-rules))] files))

(defn lint-files [bin dir files]
  ;; the hits of rawpaco on FILES (names in DIR); exit 0 or 1 is a result,
  ;; anything else (2: bad arguments) or output without JSON throws
  (let [r (apply p/sh {:dir (str dir) :continue true} (str bin) (rawpaco-args files))]
    (when-not (#{0 1} (:exit r))
      (throw (ex-info (str "rawpaco failed: exit " (:exit r) ": " (str/trim (str (:out r) " " (:err r)))) {})))
    (try (parse-output (:out r))
         (catch clojure.lang.ExceptionInfo e (throw (ex-info (str "rawpaco failed: " (ex-message e)) {}))))))

(defn probe [bin]
  ;; nil when BIN runs with the driver's arguments on a trivial program,
  ;; else its message (e.g. an older rawpaco without a rule)
  (let [d (fs/create-temp-dir {:prefix "gen-rawpaco-probe."})]
    (try
      (spit (str (fs/path d "probe.pas")) "{$mode objfpc}{$H+}\nprogram Probe;\nbegin\nend.\n")
      (let [r (apply p/sh {:dir (str d) :continue true} (str bin) (rawpaco-args ["probe.pas"]))]
        (when-not (#{0 1} (:exit r))
          (str "exit " (:exit r) ": " (str/trim (str (:out r) " " (:err r))))))
      (catch Exception e (ex-message e))
      (finally (fs/delete-tree d)))))

(defn rawpaco-commit [bin]
  ;; the commit of the git work tree holding BIN (7 hex digits, -dirty when
  ;; the tree has changes), else "unknown"
  (let [d (str (fs/parent (fs/canonicalize bin)))
        h (p/sh {:continue true} "git" "-C" d "rev-parse" "--short=7" "HEAD")]
    (if (zero? (:exit h))
      (str (str/trim (:out h))
           (when (seq (str/trim (:out (p/sh {:continue true} "git" "-C" d "status" "--porcelain")))) "-dirty"))
      "unknown")))

(defn sha256-file [f]
  (let [md (java.security.MessageDigest/getInstance "SHA-256")]
    (apply str (map #(format "%02x" %) (.digest md (fs/read-all-bytes f))))))

(defn resolve-bin [v]
  ;; GEN_RAWPACO as a path (absolute, or relative to the working directory)
  ;; or a bare name on PATH; the absolute path, or nil
  (cond (fs/exists? v) (str (fs/canonicalize v))
        (not (str/includes? v "/")) (some-> (fs/which v) fs/canonicalize str)
        :else nil))
