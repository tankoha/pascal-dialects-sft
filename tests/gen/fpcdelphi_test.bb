;; Tests of the fpc-delphi repair hints of data/mistral/family.edn. Cases:
;; tests/gen/cases/fpcdelphi.cases.md (GEN-FPD-NNN). Run: bash tests/gen/run.sh.
(require '[clojure.test :refer [deftest is run-tests]]
         '[clojure.string :as str] '[babashka.fs :as fs])

(def repo (str (fs/parent (fs/parent (fs/parent (fs/absolutize *file*))))))
(load-file (str repo "/gen/family.bb"))

(def merged (hints repo (read-family repo "mistral")))
(defn pick [dialect msg] (some (fn [[re h]] (when (re-find re msg) h)) (get merged dialect)))

(def cases
  [["main.pas(11,22) Error: Identifier not found \"TList$1\"" "`Generics.Collections`: add it"]
   ["main.pas(2,23) Error: Identifier not found \"TList\"" "`Generics.Collections`: add it"]
   ["main.pas(2,36) Error: Identifier not found \"specialize\"" "`TBox<Integer>` to use"]
   ["main.pas(2,14) Fatal: Syntax error, \"=\" expected but \"identifier TB\" found" "without the `generic` keyword"]
   ["main.pas(2,63) Error: Generics without specialization cannot be used as a type for a variable" "`MaxOf<Integer>(1, 2)`"]
   ["main.pas(2,11) Error: Identifier not found \"reference\"" "no `reference to`"]
   ["main.pas(2,6) Fatal: Can't find unit System.SysUtils used by sysunit" "no `System.` prefix"]
   ["main.pas(14,22) Error: Identifier not found \"TNotifyEvent\"" "`Classes` (TStringList, TNotifyEvent)"]
   ["main.pas(24,17) Error: Identifier not found \"X\"" "only for typed constants"]
   ["main.pas(27,17) Fatal: Syntax error, \")\" expected but \":\" found" "only for typed constants"]
   ["main.pas(33,23) Error: identifier idents no member \"Create\"" "A record has no `Create`"]
   ["main.pas(42,11) Fatal: Syntax error, \"ON\" expected but \"identifier WRITELN\" found" "stands one statement"]
   ["main.pas(35,31) Error: Operator is not overloaded: \"TGameEngine.TBeats\" and \"TChoice\"" "each comparison in parentheses"]
   ["main.pas(34,46) Error: Incompatible types: got \"Boolean\" expected \"Int64\"" "each comparison in parentheses"]
   ["main.pas(4,95) Error: Incompatible type for arg no. 1: Got \"C(const LongInt;const LongInt):LongInt;\", expected \"<procedure variable type of function(constref LongInt;constref LongInt):LongInt;Register>\"" "`constref`"]
   ["main.pas(81,36) Error: Incompatible type for arg no. 1: Got \"untyped\", expected \"<procedure variable type of procedure(TObject) of object;Register>\"" "assigned without `@`"]
   ["main.pas(81,24) Error: Variable identifier expected" "assigned without `@`"]
   ["main.pas(31,15) Error: There is no method in an ancestor class to be overridden: \"NextState;\"" "add `virtual;` there"]
   ["U.pas(41,9) Error: Illegal assignment to for-loop variable \"I\"" "use `while"]
   ["main.pas(25,61) Error: Call by var for arg no. 4 has to match exactly: Got \"LongInt\" expected \"Word\"" "`var Y, M, D: Word;`"]
   ["U.pas(21,9) Error: Duplicate identifier \"RESULT\"" "do not declare it"]
   ["main.pas(2,32) Error: Class methods must be static in records" "static;`"]
   ["main.pas(2,13) Error: Type identifier expected" "`type TIntArray = array of Integer;`"]
   ["main.pas(2,60) Error: Procedure directive \"VIRTUAL\" not allowed in implementation section" "only in the class declaration"]
   ["U.pas(2,5) Fatal: Syntax error, \"INTERFACE\" expected but \"USES\" found" "A unit has this layout"]
   ["main.pas(2,36) Fatal: Syntax error, \"THEN\" expected but \"not\" found" "`not (X in S)`"]
   ["main.pas(2,44) Error: Illegal qualifier" "need `SysUtils`"]
   ["main.pas(87,11) Error: Illegal expression" "before `begin`"]
   ;; draft 2 (pilot 3)
   ["main.pas(3,8) Fatal: Syntax error, \"BEGIN\" expected but \"identifier GENERIC\" found" "`Twice<Integer>(3)` to call"]
   ["main.pas(4,20) Error: identifier idents no member \"Free\"" "a record is not freed"]
   ["main.pas(5,19) Error: identifier idents no member \"ToString\"" "GetEnumName"]
   ["main.pas(5,32) Error: Operator is not overloaded: \"TR\" = \"TR\"" "compare their fields"]
   ["main.pas(4,19) Error: Operator is not overloaded: \"Char\" + \"ShortInt\"" "IntToStr"]
   ["main.pas(5,20) Error: Operator is not overloaded: \"Single\" or \"Single\"" "each comparison in parentheses"]
   ["main.pas(4,37) Error: Illegal qualifier" "A set has no index"]
   ["main.pas(4,43) Fatal: Syntax error, \";\" expected but \"ELSE\" found" "No semicolon stands before `else`"]
   ["main.pas(3,25) Error: illegal type declaration of set elements" "`set of Byte`"]
   ["main.pas(8,93) Error: Incompatible type for arg no. 2: Got \"TDateTime\", expected \"TDate\"" "rename your type"]
   ["main.pas(6,38) Error: Wrong number of parameters specified for call to \"DaysBetween\"" "`DaysInAMonth(Y, M)`"]
   ["main.pas(4,14) Error: Abstract methods shouldn't have any definition (with function body)" "has no body"]
   ["main.pas(4,7) Error: No matching implementation for interface method \"QueryInterface(constref TGuid;out <Formal type>):LongInt; CDecl;\" found" "`TInterfacedObject`"]
   ["main.pas(3,46) Fatal: Syntax error, \"identifier\" expected but \"(\" found" "A record cannot inherit"]
   ["main.pas(3,6) Fatal: Can't find unit Random used by p" "need no unit"]
   ["main.pas(3,30) Error: Fields cannot appear after a method or property definition, start a new visibility section first" "move the field up"]
   ["main.pas(3,42) Error: Parameterless constructors are not allowed in records or record/type helpers" "static class function"]
   ["main.pas(3,38) Error: Can't assign values to const variable" "copy it to a local variable"]
   ["main.pas(4,12) Error: Forward declaration not solved \"Q;\"" "needs a body"]
   ["main.pas(6,13) Error: method identifier expected" "not declared in the class"]
   ["main.pas(4,10) Fatal: Syntax error, \"=\" expected but \"+\" found" "declared by name inside the record"]
   ["main.pas(5,16) Error: Can't read or write variables of this type" "one by one"]
   ["main.pas(5,15) Fatal: Syntax error, \")\" expected but \",\" found" "`M[0, 1] := 2;`"]
   ["main.pas(3,70) Error: Unknown class field or method identifier \"GetI\"" "before the property"]
   ["main.pas(5,47) Error: Incompatible types: got \"TA.Go(LongInt);\" expected \"<procedure variable type of procedure(LongInt);Register>\"" "`F := Obj.Go;`"]
   ["main.pas(5,52) Error: Argument cannot be assigned to" "store it back"]
   ["main.pas(4,94) Error: Can't take the address of constant expressions" "`D[Key] := D[Key] + 1;`"]])

(deftest GEN-FPD-001
  (doseq [[msg part] cases]
    (is (str/includes? (str (pick "fpc-delphi" msg)) part) msg)))

(deftest GEN-FPD-002
  ;; every pattern is reached by a case
  (is (= (set (map second (get merged "fpc-delphi")))
         (set (map #(pick "fpc-delphi" (first %)) cases)))))

(deftest GEN-FPD-003
  (doseq [msg ["main.pas(28,5) Fatal: Syntax error, \";\" expected but \"(\" found"
               "main.pas(9,9) Error: Duplicate identifier \"Name\""]]
    (is (nil? (pick "fpc-delphi" msg)) msg)))

(deftest GEN-FPD-004
  (is (nil? (pick "delphi" "main.pas(87,11) Error: Illegal expression")))
  (is (str/includes? (pick "objfpc" "main.pas(3,48) Error: Generics without specialization cannot be used") "specialize")))

(let [{:keys [fail error]} (run-tests)]
  (System/exit (if (zero? (+ fail error)) 0 1)))
