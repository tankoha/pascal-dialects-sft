;; The copy gate (2026-12-15, after stage 1 of tch-fpc DESIGN 8.20; written
;; by the harness owner). Loaded by gen/gen.bb and by tests/gen/copy_test.bb.
;;
;; Measure: the near-duplicate check of qlora_dataset, so that a record the
;; gate passes is not dropped later as a copy of an example. The fenced
;; blocks of an answer (DatasetFilter.ExtractBlocks) joined, NormalizeSource,
;; LexTokens, FNV-1a 64 of every 5-gram joined by spaces, Jaccard of the sets;
;; 0.5 or more (K_NEAR) is a near duplicate. Texts are taken as UTF-8 bytes,
;; one char per byte, as the Pascal code reads them.
;;
;; Gate: an accepted answer against the answer of each example shown for its
;; job; the highest Jaccard at the threshold or above is a hit.
(require '[clojure.string :as str])

(def copy-ngram 5)
(def copy-near 0.5)

(defn- bytes-str [s]
  ;; one char per UTF-8 byte (ISO-8859-1 maps bytes 0..255 to chars 0..255)
  (String. (.getBytes (str s) "UTF-8") "ISO-8859-1"))

(defn- ascii-lower [c] (if (<= (int \A) (int c) (int \Z)) (char (+ (int c) 32)) c))

(defn extract-blocks [text]
  ;; DatasetFilter.ExtractBlocks: lines (CR, LF or CRLF end a line); a line
  ;; starting with ``` opens a block, a line equal to ``` after trimming
  ;; trailing characters <= space closes it; each inner line ends with LF.
  ;; An unclosed block is dropped
  (let [ls (str/split (str text) #"\r\n|\n|\r")]
    (loop [ls ls inside false cur [] acc []]
      (if (empty? ls)
        acc
        (let [l (first ls)]
          (cond (not inside) (recur (rest ls) (str/starts-with? l "```") [] acc)
                (= "```" (str/replace l #"[\x00-\x20]+$" "")) (recur (rest ls) false [] (conj acc (apply str cur)))
                :else (recur (rest ls) true (conj cur l "\n") acc)))))))

(defn normalize-source [src]
  ;; DatasetFilter.NormalizeSource: comments out ({...}, (*...*), // to the
  ;; line end; not inside '...'), lower case outside strings, every run of
  ;; white space one space, trimmed
  (let [s (str src) n (count s) sb (StringBuilder.)
        at #(.charAt s (dec %))]               ; 1-based, as the Pascal code
    (loop [i 1 space false]
      (if (> i n)
        (str sb)
        (let [c (at i)
              put (fn [ch] (when (and space (pos? (.length sb))) (.append sb \space)) (.append sb ch))]
          (cond
            (= c \') (do (put c)
                         (let [j (loop [j (inc i)]
                                   (if (and (<= j n) (not= (at j) \')) (do (.append sb (at j)) (recur (inc j))) j))]
                           (when (<= j n) (.append sb \'))
                           (recur (inc j) false)))
            (= c \{) (recur (inc (loop [j i] (if (and (<= j n) (not= (at j) \})) (recur (inc j)) j))) true)
            (and (= c \() (< i n) (= (at (inc i)) \*))
            (recur (+ 2 (loop [j (+ i 2)] (if (and (< j n) (not (and (= (at j) \*) (= (at (inc j)) \))))) (recur (inc j)) j))) true)
            (and (= c \/) (< i n) (= (at (inc i)) \/))
            (recur (loop [j i] (if (and (<= j n) (not= (at j) \newline)) (recur (inc j)) j)) true)
            (#{\tab \newline \return \space} c) (recur (inc i) true)
            :else (do (put (ascii-lower c)) (recur (inc i) false))))))))

(defn lex-tokens [text]
  ;; DatasetFilter.LexTokens on the ASCII lower case text: words
  ;; [a-z_][a-z0-9_]*, numbers [0-9]+, white space skipped, any other char alone
  (re-seq #"[a-z_][a-z0-9_]*|[0-9]+|[^\t\n\r ]" (apply str (map ascii-lower (str text)))))

(defn- fnv1a [s]
  (reduce (fn [h c] (unchecked-multiply (bit-xor h (long (int c))) 0x100000001B3))
          (unchecked-long -3750763034362895579)   ; $CBF29CE484222325
          s))

(defn shingles [tokens]
  (let [v (vec tokens)]
    (set (for [i (range 0 (inc (- (count v) copy-ngram)))]
           (fnv1a (str/join " " (subvec v i (+ i copy-ngram))))))))

(defn- answer-shingles [answer]
  (shingles (lex-tokens (normalize-source (apply str (extract-blocks (bytes-str answer)))))))

(defn similarity [a b]
  ;; Jaccard of the answers' shingle sets; 0 when both are empty
  (let [x (answer-shingles a) y (answer-shingles b)
        both (count (filter y x)) u (- (+ (count x) (count y)) both)]
    (if (zero? u) 0.0 (/ (double both) u))))

(defn reply-answer [reply]
  ;; the ### answer section of a reply (spec.md 2), "" when there is none
  (or (second (re-find #"(?s)(?:^|\n)### answer[ \t]*\n(.*?)(?=(?<=\n)### (?:prompt|stdin|expected_stdout|features)[ \t]*(?:\n|\z)|\z)"
                       (str reply)))
      ""))

(defn copy-hit* [pairs]
  ;; PAIRS: [example jaccard] in the order shown; the highest at the
  ;; threshold or above (the first shown on a tie) as {:n :example :source :j}
  ;; (:example: the id of the job line shown with it)
  (let [hs (keep-indexed (fn [i [e j]] (when (>= j copy-near) {:n (inc i) :example (get-in e [:job :id]) :source (:source e) :j j})) pairs)]
    (when (seq hs)
      (reduce (fn [a b] (if (> (:j b) (:j a)) b a)) hs))))

(defn copy-hit [answer examples]
  (copy-hit* (for [e examples] [e (similarity answer (reply-answer (:reply e)))])))

(defn copy-detail [{:keys [n source j]}]
  (format "answer is %.3f similar to example %d (%s)" (double j) n source))

(defn copy-repair-text [hit prev-hit]
  ;; the repair request for a copy (2026-12-15, GEN-COPY-008): the general
  ;; request repaired none of 7 copies in the stage 1 rerun. HIT and the
  ;; previous attempt's hit (nil when it was no copy): {:n :example :j}
  (str "Your program is a copy of the answer of example " (:n hit)
       " shown before this job (its job line has id \"" (:example hit) "\"): their 5-gram similarity is "
       (format "%.3f" (double (:j hit))) ", and " copy-near " or more counts as a copy."
       " The examples only show the reply format and the dialect; the data set needs a new program for every job."
       (when (and prev-hit (= (:example prev-hit) (:example hit)))
         " Your previous reply was a copy too: do not return the same program again.")
       " Write a different program for this job's own task, topic and features: its own idea, its own structure,"
       " its own type and routine names and its own output, not the example's program with names changed."
       " If the job asks you to extend or convert a program, start from a program of your own, not from the example's."
       " Then give the expected_stdout of the new program. Return the whole reply."))

;; The fix record check (2026-12-16, GEN-FIX): a fix record pairs the first
;; broken source with the accepted answer; it is written only when the two
;; are related, by the same measure (2 of 18 stage 1 fix records paired
;; unrelated programs: 0.023 and 0.005; related ones 0.314 and up)
(def fix-min-default 0.1)

(defn fix-min [s]
  ;; GEN_FIX_MIN: nil or "" gives the default; else a number from 0 to 1
  (if (str/blank? s)
    fix-min-default
    (let [x (try (Double/parseDouble (str/trim s)) (catch Exception _ nil))]
      (if (and x (<= 0.0 x 1.0))
        x
        (throw (ex-info (str "GEN_FIX_MIN must be a number from 0 to 1, not " (pr-str s)) {}))))))

(defn fix-similarity [broken answer]
  ;; the broken source (a bare program) as one pascal block against the answer
  (similarity (str "```pascal\n" broken (when-not (str/ends-with? (str broken) "\n") "\n") "```\n") answer))

(defn fix-related? [j m]
  (>= j m))
