;; Standard input (T31, docs/external-design/T31-external.md): the topic
;; `input` is the only one whose programs read standard input. Its replies
;; have a fifth section, ### stdin; the record field `stdin` is the text the
;; verifier feeds to the program (main.stdin). Cases:
;; tests/gen/cases/input.cases.md. Loaded by gen.bb.
(require '[clojure.string :as str])

(def input-topic "input")
(def stdin-max-lines 20)
(def stdin-max-chars 4096)

(defn fenced [section]
  ;; the text of the section's first fence, "" or lines each ended by \n;
  ;; nil without a fence
  (when-let [t (some->> section (re-find #"(?s)```[a-z]*\n(.*?)\n?```") second)]
    (if (= t "") "" (str t "\n"))))

(defn bare [block]
  ;; without comments and strings
  (str/replace block #"(?s)'[^'\n]*'|\"[^\"\n]*\"|\{.*?\}|\(\*.*?\*\)|//[^\n]*" " "))

(defn reads-input? [blocks]
  ;; a block calls ReadLn or Read(...): outside comments and strings, case
  ;; ignored; `read` as a property's specifier, methods named Read and calls
  ;; on other objects do not count
  (boolean
   (some (fn [b]
           (let [s (str/replace (bare b) #"(?i)\b(?:system|console)\s*\.\s*(?=read)" " ")]
             (re-find #"(?i)(?<![\w.&])(?<!\b(?:function|procedure|method)\s{1,9})(?:read(?:ln|line)\b|read\s*\()" s)))
         blocks)))

(defn eof-with-read? [blocks]
  ;; numbers read by `while not Eof do Read(N)`: the last line break is still
  ;; there after the last number, so the loop reads an extra 0 (pilot 1,
  ;; fpcdelphi-10006). Characters and loops with Eoln are fine
  (boolean
   (some (fn [b]
           (let [s (bare b)]
             (and (re-find #"(?i)\bnot\s*\(?\s*eof\b" s) (re-find #"(?i)(?<![\w.&])read\s*\(" s)
                  (not (re-find #"(?i):\s*(?:ansi)?char\b|eoln\b" s)))))
         blocks)))

(declare input-kind)

(defn stdin-problem [{:keys [id topic dialect]} stdin blocks]
  ;; why a reply of the topic input cannot be used, nil when it can (or for
  ;; another topic): the detail of the outcome no-input
  (when (= input-topic topic)
    (let [kind (input-kind id)]
      (cond (str/blank? stdin) "no stdin section"
            (or (> (count (str/split-lines stdin)) stdin-max-lines) (> (count stdin) stdin-max-chars)) "stdin too long"
            (not (reads-input? blocks)) "the program does not read"
            (and (not= "oxygene" dialect) (eof-with-read? blocks)) "Eof with Read"
            (and (#{:ioresult :trystr} kind)
                 (every? #(re-matches #"(?:\s*[-+]?\d+(?:\.\d+)?(?=\s|$))*\s*" %) (str/split-lines stdin))) "no wrong value"
            (and (= :ioresult kind) (not= "oxygene" dialect)
                 (not-any? #(re-find #"(?i)\bioresult\b" (bare %)) blocks)) "no IOResult"))))

;; The ways to read, spread over the jobs of the topic in the shares the
;; user approved: plain 4, count 2, end of numbers 1, end of lines 1,
;; checked 2 of 10 (since pilot 1 one with IOResult, one with TryStrToInt)
(def input-kinds [:plain :count :plain :ioresult :seekeof :plain :count :lines :plain :trystr])

;; The themes (after pilot 1, where 12 of 20 programs counted even numbers
;; or summed squares). 21 for numbers: no common factor with the 20 of the
;; task types; the text themes go to the kind :lines
(def number-themes
  ["temperatures of some days" "stock changes of a warehouse item" "points on a grid and distances between them"
   "exam marks and grades" "money amounts in cents and change" "years and leap years" "times in minutes, printed as hours and minutes"
   "sizes of rectangles or boxes" "greatest common divisor and least common multiple" "conversion to another number base"
   "moves of a small game and its score" "digits of a number" "the longest rising run in a sequence" "a bank account with deposits and withdrawals"
   "minimum, maximum and their positions" "votes for numbered candidates" "unit conversion with fixed decimals"
   "steps of a robot on a line or grid" "a small table with row and column totals" "differences between neighbouring values"
   "prices with a discount"])
(def text-themes
  ["counting words and letters" "key=value settings" "comma-separated records" "commands for a small stack or queue"
   "reversing or re-ordering lines" "palindromes" "a simple text cipher" "names padded into columns" "a list without its repeated lines"])

(def kind-texts
  {:plain ["Read single values with ReadLn(N), or several of one line with ReadLn(A, B); ReadLn(N) drops the rest of its line. The input holds valid values only."
           "Read one value per line with readLn() and Int32.Parse. The input holds valid values only."]
   :count ["The first line of the input is a count; read it with ReadLn, then that many values with Read(X) or ReadLn(X) in a loop. The input holds valid values only."
           "The first line of the input is a count; read it with readLn() and Int32.Parse, then that many lines in a loop. The input holds valid values only."]
   :seekeof ["The number of values is not given: read numbers until the input ends with `while not SeekEof do Read(N)`, which also reads several numbers on one line. The input holds valid values only."
             "The number of values is not given: read lines until readLn() returns nil (`while assigned(line)`) and convert each with Int32.Parse. The input holds valid values only."]
   :lines ["Read lines of text into a string until the input ends with `while not Eof do ReadLn(S)`."
           "Read lines of text until readLn() returns nil (`while assigned(line)`)."]
   :ioresult ["The program checks its input with `{$I-} ReadLn(N); {$I+}` and then `Code := IOResult;`, called once, because a second call gives 0 (not TryStrToInt, and no ReadLn(S) before it; N is numeric). The input must hold at least one wrong value, a word such as `abc`; the program prints a message for it and goes on or ends normally."
              "The program checks its input: readLn() and Int32.TryParse(line, out v). The input must hold at least one wrong value, a word such as `abc`; the program prints a message for it and goes on or ends normally."]
   :trystr ["The program checks its input: ReadLn(S) and TryStrToInt(S, N). The input must hold at least one wrong value, a word such as `abc`; the program prints a message for it and goes on or ends normally."
            "The program checks its input: readLn() and Int32.TryParse(line, out v). The input must hold at least one wrong value, a word such as `abc`; the program prints a message for it and goes on or ends normally."]})

(defn- job-index [id]
  ;; the job's number from 0, nil for an example's id
  (when-let [n (and (not (str/starts-with? (str id) "example")) (re-find #"\d+$" (str id)))]
    (dec (parse-long n))))

(defn input-kind [id]
  ;; by the job's number; the shift per 20 jobs keeps the kinds apart from
  ;; the task types, which repeat every 20
  (when-let [k (job-index id)]
    (nth input-kinds (mod (+ k (* 3 (quot k 20))) 10))))

(defn input-theme [id]
  (when-let [k (job-index id)]
    (if (= :lines (input-kind id))
      (nth text-themes (mod (quot k 10) (count text-themes)))
      (nth number-themes (mod k (count number-themes))))))

(defn input-job-text [job]
  ;; added to the job line of the topic input, nil for the others
  (when (= input-topic (:topic job))
    (str "\n\nThe program of this job reads standard input, and the reply has five sections: ### stdin comes after"
         " ### answer and before ### expected_stdout (specification, section 2)."
         (when-let [k (input-kind (:id job))]
           (str " " (nth (kind-texts k) (if (= "oxygene" (:dialect job)) 1 0))
                "\nTheme: " (input-theme (:id job)) ". Choose a concrete task of this theme; do not count even numbers"
                " and do not add up squares.")))))

(defn input-shown [stdin]
  ;; for a repair request: what the program was given
  (when stdin
    (str " It was given exactly this standard input (" (count (str/split-lines stdin)) " lines):\n\n```text\n" stdin "```\n\n")))

(defn no-input-text [detail]
  (str (case detail
         "no stdin section" (str "The program of this job reads standard input, but the reply has no text for it. Add the section ### stdin"
                                 " after ### answer, with the input inside a ```text fence, and make ### expected_stdout the output for exactly that input.")
         "stdin too long" (str "The ### stdin section is too long: at most " stdin-max-lines " lines and " stdin-max-chars
                               " characters. Use less input and correct ### expected_stdout.")
         "Eof with Read" (str "The program reads numbers with Read in a loop `while not Eof`. After the last number the line break is still"
                              " there, so the loop runs once more and reads a 0 that is not in the input. Use `while not SeekEof do Read(N)`.")
         "no wrong value" (str "The program of this job must check its input, but every value in ### stdin is a valid number. Put at least one"
                               " wrong value into ### stdin, a word such as abc, let the program print a message for it, and correct ### expected_stdout.")
         "no IOResult" (str "The program of this job must check its input with {$I-} ReadLn(N); {$I+} and then IOResult, where N is a numeric"
                            " variable: IOResult is 0 when the value was read, otherwise the text was no number."
                            " Call it once and keep the value (Code := IOResult), and do not read the line into a string first.")
         (str "The program of this job must read its data from standard input with ReadLn or Read, but it never does."
              " Read the values of ### stdin instead of writing them in the source."))
       " Return the whole corrected reply with its five sections."))
