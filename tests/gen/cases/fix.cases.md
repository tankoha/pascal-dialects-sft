# Cases — the fix record check of `gen/gen.bb` (`gen/copy.bb`)

Added 2026-12-16 before stage 2 (tch-fpc DESIGN 8.20). When a `write` or
`extend` job is accepted after a compile error, gen.bb writes a `fix` record:
the first broken source, the compiler's message, and the accepted answer as
the repair. In stage 1, 2 of 18 fix records paired a broken program with an
unrelated one: `stage1` `unleashed-00010-fix` (a CSV parser and a generic
stack) and `stage1-copy` `unleashed-00013-fix` (a rectangle overlap program
and a GCD program). The user chose to add a check ("検査を足す"). Written
before the code. Run: `bash tests/gen/run.sh` (Babashka, `clojure.test`,
no network: a fake Ollama on 127.0.0.1 and a fake verifier).

The measure is the copy gate's (`similarity`, qlora_dataset's 5-gram
Jaccard): the broken source (as one `pascal` block) against the accepted
answer. On the 18 fix records of the five stage 1 runs the two unrelated
pairs gave 0.023 and 0.005, the 16 related ones 0.314 to 0.973 (0.314:
`stage1-copy2` `unleashed-00011-fix`, the same library program with an
array in place of `TList`). Threshold: 0.1 (`GEN_FIX_MIN`, a number from 0
to 1; default 0.1).

Rule: a fix record is written only when the similarity is at the threshold
or above. The accepted record always says `generator.fix_similarity` (the
value, 3 decimals) when a fix record was considered, and
`generator.fix_written` (true or false). A fix record that is not written
does not change the accepted record or its outcome.

| Case ID | Title | Target | Input (short) | Expected result | Notes |
|---|---|---|---|---|---|
| GEN-FIX-001 | The measure | fix-similarity | broken source = the program of fixture `a`; answers: fixture `a-extended`, fixture `unit`, fixture `a` | 0.790123; 0.008850; 1.000000 (the copy gate's oracle values) | the broken source is wrapped as one `pascal` block |
| GEN-FIX-002 | Threshold | fix-related? | similarity 0.1 and 0.099999 with the default; 0.05 with min 0.05; 0.3 with min 0.5 | true; false; true; false | at the threshold counts as related |
| GEN-FIX-003 | The threshold setting | fix-min | `GEN_FIX_MIN` unset; `0.25`; `abc`; `2` | 0.1; 0.25; error naming `GEN_FIX_MIN`; error naming `GEN_FIX_MIN` | checked at start of `run` |
| GEN-FIX-004 | CLI `run`: a related repair gives a fix record | gen.bb run | `write` job; fake Ollama: reply 1 the program of fixture `a` with a marker the fake verifier rejects as `compile-error`, reply 2 fixture `a-extended`; `GEN_FIX_MIN` unset | raw: the accepted record with `generator.fix_similarity` (> 0.1) and `generator.fix_written` true, then the `-fix` record | as before |
| GEN-FIX-005 | CLI `run`: an unrelated repair gives none | gen.bb run | as 004, reply 2 fixture `unit`'s answer with a program (unrelated) | raw: the accepted record only, `generator.fix_written` false and `generator.fix_similarity` below 0.1; no `-fix` record; the job's outcome stays `accepted` | the stage 1 defect |
| GEN-FIX-006 | CLI `run`: no compile error, no fix fields | gen.bb run | `write` job, reply 1 accepted | the accepted record has neither `generator.fix_similarity` nor `generator.fix_written` | |
| GEN-FIX-007 | CLI `family` shows the check | gen.bb family | `GEN_FIX_MIN` unset; `0.25` | a line `fix check: Jaccard >= 0.1`; `fix check: Jaccard >= 0.25` | |
