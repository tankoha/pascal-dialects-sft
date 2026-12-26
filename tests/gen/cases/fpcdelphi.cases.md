# Cases — devstral's repair hints for fpc-delphi (`data/mistral/family.edn`)

2026-12-27, with 25 hints (user: "入れて試行 2"), widened to 50 after pilot 2
(user: "入れて試行 3"); the first 25 came after the pilot
`data/mistral/runs/fpcdelphi-pilot` (10/20). The first matching pattern wins,
so the cases fix which hint a message gets. The messages are those FPC 3.2.2
gave for the wrong forms. Run: `bash tests/gen/run.sh`.

| Case ID | Title | Target | Input (short) | Expected result | Notes |
|---|---|---|---|---|---|
| GEN-FPD-001 | Each message gets its hint | hints (family.bb) | one or more compiler messages for each of the 50 patterns | the hint chosen contains the text of the case | also `Identifier not found "TList$1"` (unit missing) against `... "X"` (record written as `(X: 1)`) |
| GEN-FPD-002 | No hint is unreachable | hints (family.bb) | the messages of GEN-FPD-001 | together they choose every fpc-delphi hint | an earlier, wider pattern would hide a later one |
| GEN-FPD-003 | No hint where none fits | hints (family.bb) | `";" expected but "(" found`, `Duplicate identifier "Name"` | no hint | a parameter may have a property's name in this mode |
| GEN-FPD-004 | Other dialects unchanged | hints (family.bb) | `Illegal expression` for `delphi`; `Generics without specialization` for `objfpc` | no hint; the objfpc hint with `specialize` | `specialize` would be wrong in fpc-delphi |
