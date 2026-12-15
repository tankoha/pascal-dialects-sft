# Cases — which answer block is a unit (`gen/gen.bb`, `verify`)

Added 2026-12-16 after stage 1 (tch-fpc DESIGN 8.20): the unit job
`unleashed-00020` failed on all 9 attempts of three runs with `Illegal unit
name: TrafficLightUnit (expecting PROGRAM)`. devstral writes
`{$mode unleashed}` above `unit TrafficLightUnit;`, and `verify` took a block
for a unit only when `unit <Name>;` was its very first text, so it saved the
unit as `main.pas`. FPC compiles a unit with comments or directives above the
header, and `qlora_dataset` (`DatasetCli`, after `NormalizeSource`, which
drops comments and directives) already finds such a unit. The user chose to
fix it ("直す"). Written before the code. Run: `bash tests/gen/run.sh`
(Babashka, `clojure.test`, no network: a fake Ollama on 127.0.0.1 and a fake
verifier that copies the files it gets).

Rule: a block is a unit when, after white space and comments (`{...}`, which
includes directives such as `{$mode unleashed}`, `(*...*)`, `//` to the end of
the line), it starts with `unit <Name>;` (keyword in any case). The unit is
saved as `<Name>.pas` (the name as written), the first other block as
`main.pas`.

| Case ID | Title | Target | Input (short) | Expected result | Notes |
|---|---|---|---|---|---|
| GEN-BLK-001 | Directive above the unit header | gen.bb run | answer: block 1 `{$mode unleashed}` newline `unit TrafficLightUnit;` ...; block 2 `{$mode unleashed}` newline `program TrafficLightTest;` ... | the verifier gets `TrafficLightUnit.pas` (block 1) and `main.pas` (block 2); outcome `accepted` | the stage 1 case |
| GEN-BLK-002 | Comments above the unit header | gen.bb run | block 1 starts with an empty line, `// shapes`, `(* area *)`, `{ note }`, then `unit Shapes;`; block 2 `program P;` | `Shapes.pas` (block 1), `main.pas` (block 2) | |
| GEN-BLK-003 | Header first, as before | gen.bb run | block 1 `unit Shapes;` then `{$mode unleashed}` (the spec's order); block 2 `program P;` | `Shapes.pas`, `main.pas` | unchanged behaviour |
| GEN-BLK-004 | Keyword case | gen.bb run | block 1 `{$MODE UNLEASHED}` newline `UNIT MixedName;`; block 2 `program P;` | `MixedName.pas` (the name as written), `main.pas` | |
| GEN-BLK-005 | A program with a directive stays the program | gen.bb run | one block `{$mode unleashed}` newline `program P;` with the comment `// uses unit Foo;` in its body | only `main.pas` (the block); no other `.pas` | `unit` after code is not a header |
| GEN-BLK-006 | Only units | gen.bb run | one block `{$mode unleashed}` newline `unit Shapes;` | no `main.pas`: outcome `no-program`, the verifier not run | as before for a unit without program |
