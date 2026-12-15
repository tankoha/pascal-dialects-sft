# Cases — the copy gate of `gen/gen.bb` (`gen/copy.bb`)

Added 2026-12-15 after stage 1 (tch-fpc DESIGN 8.20): with the retrieval
pool, 3 of devstral's 12 accepted records were near copies of an example
shown to them (5-gram Jaccard 1.000, 0.988, 0.543), which `qlora_dataset`
would drop later as near duplicates. The user chose a gate in the driver
("A: 写しの門"). Written before the code. Run: `bash tests/gen/run.sh`
(Babashka, `clojure.test`, no network).

The measure is `qlora_dataset`'s (`src/DatasetFilter.pas`, `DatasetCli`):
the fenced blocks of the answer (`ExtractBlocks`) joined, `NormalizeSource`
(comments out, lower case outside strings, white space runs one space),
`LexTokens` (lower case: words, numbers, every other byte alone), FNV-1a 64
of each 5-gram joined by spaces, Jaccard of the sets; a pair at
`K_NEAR` = 0.5 or more is a near duplicate. Texts are compared as UTF-8
bytes, as the Pascal code does. An example's answer is its reply's
`### answer` section.

The oracle is `work/copy-oracle/oracle` (not in git): a program that calls
`DatasetFilter` (`ExtractBlocks`, `NormalizeSource`, `LexTokens`,
`Shingles`, `Jaccard`) on two files and prints the Jaccard with 6 decimals.
The fixtures are `tests/gen/fixtures/copy/*.md`; the values below were
printed by the oracle on 2026-12-15, the test compares with 6 decimals.

Gate: after the verifier (and rawpaco, when on) accepts a reply, its answer
is compared with the answer of every example shown for the job, in the
order shown. The highest Jaccard at 0.5 or more gives the outcome `copy`,
detail `answer is <J> similar to example <n> (<source>)` (J with 3
decimals, n counted from 1). Since 2026-12-16 a copy is final: no repair request
(the user: "写しは修復せず落とす"; in three stage 1 runs with the gate no repair turned a copy
into a record). With `GEN_COPY_REPAIR=1` it gets its own repair request
(`copy-repair-text`, GEN-COPY-008) instead. The gate is on by
default; `GEN_COPY_CHECK=0` turns it off. The record says
`generator.copy_check` (true or false) and `generator.copy_repair`.

| Case ID | Title | Target | Input (short) | Expected result | Notes |
|---|---|---|---|---|---|
| GEN-COPY-001 | Same measure as qlora_dataset | similarity | fixture pairs: a/a; a/a-renamed; a/b; b/a; a/c; c/c-crlf; unit/unit; unit/a; short/short; none/none; a/none; a/a-extended; a/a-rewritten; c/c-upper | 1.000000; 1.000000; 0.118644; 0.118644; 0.000000; 1.000000; 1.000000; 0.008850; 0.000000; 0.000000; 0.000000; 0.790123; 0.280000; 1.000000 | oracle values; comments, case outside strings, white space and CRLF do not count; strings are compared in lower case too (`LexTokens`); UTF-8 bytes; fewer than 5 tokens or no block: 0 |
| GEN-COPY-002 | The answer of an example | reply-answer | a reply in the spec format (`### prompt`, `### answer` with a pascal block, `### expected_stdout` with a `text` block, `### features`); a reply without `### answer` | the answer section only (its block; the `text` block of expected_stdout not in it); "" | |
| GEN-COPY-003 | Hits and threshold | copy-hit | answer A against examples [e1 (a-rewritten), e2 (a-extended), e3 (a)]; the same against [e1]; against []; a threshold check with Jaccard 0.5 exactly and 0.499999 (`copy-hit*` on given values) | e3 with 1.000 (the highest, n = 3); nil; nil; 0.5 is a hit, 0.499999 is not | ties: the first shown |
| GEN-COPY-004 | The detail | copy-detail | hit {n 2, source `data/mistral/runs/stage0:unleashed-00070`, j 0.98765} | `answer is 0.988 similar to example 2 (data/mistral/runs/stage0:unleashed-00070)` | |
| GEN-COPY-005 | CLI `run`: a copy is rejected and repaired | gen.bb run | fake Ollama: the first reply's answer equals the shown example's answer, the second reply a different program; fake verifier always `accepted`; a pool of one entry under `data/mistral/runs/`; `GEN_COPY_CHECK` unset; `GEN_COPY_REPAIR=1` (since 2026-12-16, when the default became no repair) | log: attempt 0 outcome `copy` with the detail of 004's form (1.000, example 1), attempt 1 `accepted`; the second request ends with a user message containing `copy` and `example 1`; the record is accepted with `generator.copy_check` true | default when unset |
| GEN-COPY-006 | CLI `run` with the gate off | gen.bb run | as 005, `GEN_COPY_CHECK=0` | one request; the copy accepted; `generator.copy_check` false | |
| GEN-COPY-007 | CLI `family` shows the gate | gen.bb family | `GEN_COPY_CHECK` unset; `0` | a line `copy check on (Jaccard >= 0.5)`; `copy check off` | |
| GEN-COPY-008 | The copy repair request | copy-repair-text | hit {n 1, example `example-001`, j 0.598}, no earlier copy; the same with an earlier hit of the same example; hit {n 2, example `example-014`, j 1.0} after an earlier hit of example 1 | text naming `example 1` and `example-001`, the similarity `0.598`, the threshold 0.5, the words `copy`, `extend or convert` (start from a program of its own) and `Return the whole reply`; without `previous reply`; the second adds `Your previous reply was a copy too`; the third names `example 2`, `example-014`, `1.000` and has no `previous reply` | added 2026-12-15 after the stage 1 rerun: the general repair request repaired 0 of 7 copies (devstral returned the same program, 0.582 and 0.598 every time); the user chose a dedicated wording ("専用の文面を作る") |
| GEN-COPY-009 | CLI `run`: the copy repair request is sent | gen.bb run | as 005 (`GEN_COPY_REPAIR=1`) | the second request's last user message is `copy-repair-text` of the hit (contains `example-001` and `1.000`), not the general request (`was not accepted` absent) | |
| GEN-COPY-010 | CLI `run`: a copy is final by default | gen.bb run | as 005 with `GEN_COPY_REPAIR` unset (the fake Ollama would answer a non-copy second) | one request; log: one line, attempt 0 outcome `copy`; raw: the record with `verify` `copy` and `generator.copy_repair` false; with `GEN_COPY_REPAIR=1` (005) `generator.copy_repair` true | added 2026-12-16 ("写しは修復せず落とす"): 00018 of `stage1-unit` returned the same copy (1.000) on all 4 attempts |
| GEN-COPY-011 | CLI `family` shows the repair setting | gen.bb family | `GEN_COPY_REPAIR` unset; `1` | the copy line ends `, no repair`; `, repaired` | |
