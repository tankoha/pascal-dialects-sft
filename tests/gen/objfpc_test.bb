;; Tests of the objfpc repair hints of data/mistral/family.edn. Cases:
;; tests/gen/cases/objfpc.cases.md (GEN-OBJ-NNN). Run: bash tests/gen/run.sh.
(require '[clojure.test :refer [deftest is run-tests]]
         '[clojure.string :as str] '[babashka.fs :as fs])

(def repo (str (fs/parent (fs/parent (fs/parent (fs/absolutize *file*))))))
(load-file (str repo "/gen/family.bb"))

(def merged (hints repo (read-family repo "mistral")))
(defn pick [dialect msg] (some (fn [[re h]] (when (re-find re msg) h)) (get merged dialect)))

(deftest GEN-OBJ-001
  (doseq [[msg part]
          [["main.pas(3,10) Fatal: Syntax error, \"=\" expected but \"<\" found" "`generic TBox<T> = class"]
           ["main.pas(3,15) Fatal: Syntax error, \":\" expected but \"<\" found" "`generic function MaxOf<T>"]
           ["main.pas(3,48) Error: Generics without specialization cannot be used as a type for a variable" "`type TIntBox = specialize"]
           ["main.pas(3,34) Error: Type identifier expected" "`type TIntArray = array of Integer;`"]
           ["main.pas(4,44) Error: Procedure directive \"OVERRIDE\" not allowed in implementation section" "only in the class declaration"]
           ["main.pas(3,30) Fatal: Syntax error, \"END\" expected but \"FUNCTION\" found" "advancedrecords"]
           ["main.pas(3,29) Fatal: Syntax error, \"identifier\" expected but \"FUNCTION\" found" "advancedrecords"]
           ["main.pas(3,30) Fatal: Syntax error, \"END\" expected but \"CONSTRUCTOR\" found" "`procedure Init(...)`"]
           ["main.pas(3,26) Fatal: Syntax error, \":\" expected but \"identifier FX\" found" "advancedrecords"]
           ["main.pas(3,47) Error: method identifier expected" "`TName.Method`"]
           ["U.pas(6,1) Fatal: Syntax error, \"IMPLEMENTATION\" expected but \"END\" found" "already a complete class"]
           ["U.pas(6,1) Fatal: Syntax error, \"IMPLEMENTATION\" expected but \"CONSTRUCTOR\" found" "already a complete class"]
           ["U.pas(7,1) Fatal: Syntax error, \"=\" expected but \"CONSTRUCTOR\" found" "already a complete class"]
           ["U.pas(6,1) Fatal: Syntax error, \"IMPLEMENTATION\" expected but \"BEGIN\" found" "A unit has this layout"]
           ["U.pas(3,5) Fatal: Syntax error, \"INTERFACE\" expected but \"USES\" found" "A unit has this layout"]
           ["main.pas(3,35) Fatal: Syntax error, \"THEN\" expected but \"not\" found" "`not (X in S)`"]
           ["main.pas(40,66) Error: Identifier not found \"GetEnumName\"" "`TypInfo`"]
           ["main.pas(19,50) Error: Identifier not found \"TFPGList\"" "`fgl`"]
           ["fgl.pp(988,50) Error: Operator is not overloaded: \"TT\" = \"TT\"" "`Generics.Collections`"]
           ["main.pas(3,47) Error: Duplicate identifier \"Name\"" "prefix parameters with `A`"]
           ["main.pas(3,7) Error: Illegal expression" "before `begin`"]]]
    (is (str/includes? (str (pick "objfpc" msg)) part) msg)))

(deftest GEN-OBJ-002
  (doseq [msg ["main.pas(9,9) Error: Duplicate identifier \"TList$1$crc31B95292\""
               "main.pas(9,9) Error: Identifier not found \"TRandom\""]]
    (is (nil? (pick "objfpc" msg)) msg)))

(deftest GEN-OBJ-003
  (is (nil? (pick "unleashed" "main.pas(3,10) Fatal: Syntax error, \"=\" expected but \"<\" found"))))

(let [{:keys [fail error]} (run-tests)]
  (System/exit (if (zero? (+ fail error)) 0 1)))
