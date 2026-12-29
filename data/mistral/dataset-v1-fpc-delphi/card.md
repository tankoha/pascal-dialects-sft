# Data set card

Mistral data set v1, config `fpc-delphi`: Free Pascal 3.2.2 records in `{$mode delphi}` from `data/mistral/runs/fpcdelphi-stage2` and `fpcdelphi-blanks` (HANDOFF Next 8), 2026-12-27 to 2026-12-29. Written by devstral-small-2 (`devstral-small-2-64k:latest`, Mistral AI, Apache-2.0) on the local Ollama (ollama 245b4a8f3fa4789a806a9b56b15e367a7a12dda30811dcd5b6c82e5341452b44). No record, prompt or few-shot example was written by a Qwen model or by Claude.

- Few-shot: the same 2 examples before every job (`work/gen/pilot3:fpcdelphi-00007`, `work/gen/pilot3:fpcdelphi-00008`), from `data/mistral/pools/fewshot-spec-v4.jsonl`, all written by Mistral Large 3 (`mistral.mistral-large-3-675b-instruct` on Amazon Bedrock, Apache-2.0).
- Repair hints: the 50 fpc-delphi hints of `data/mistral/family.edn`, written by the harness owner (Claude) as specification, like `data-spec/` itself.
- Checks during generation: `qlora_verify` (compile with FPC 3.2.2, run, compare the output), the leak check (`heaptrc`), rawpaco 7524a15 as a rejection gate, the copy check against the few-shot examples (no repair), the fix record check (Jaccard >= 0.1 to its broken source).
- 51 jobs of the main run whose answers differed from the expected output only in blanks or line ends were gone on with (`gen.bb redo-blanks`, 2026-12-29): the model was told the difference; 38 accepted.
- Quotas: 900 accepted non-fix records split 532/158/105/105 over write, extend, convert and unit, at most 60 per topic; then the topics below 50 filled up to 50 (TARGET 1100, `GEN_TOPIC_SLACK` 0.818). Fix records cut to 15 % (the first by MD5("v1fix:"id)).
- Left out before the build: 2 records whose output changes from run to run, with their fix records (`exclude-flaky.tsv`). `features` cleaned in 0 records with `gen.bb clean-features`.
- The builder below: the near-duplicate checks against the evaluation tasks (the 200 Pascal tasks of `eval/tasks.jsonl`) and the skills' examples; no check against the Qwen data sets. Against the other configs, same measure (5-gram Jaccard, limit 0.5; `work/cross-dup`), answers only, no prompt pair: `oxygene` no pair; `unleashed` 7 (highest fpcdelphi-01069/unleashed-00257, 0.680), all in the train splits; `objfpc` 15 (highest fpcdelphi-01597/objfpc-01206, 0.620). They are kept. Three cross a validation split: objfpc-01467-fix (validation) with fpcdelphi-00603 and fpcdelphi-00603-fix (0.585), and fpcdelphi-01597 (validation) with objfpc-01206; so leave fpcdelphi-00603, fpcdelphi-00603-fix and objfpc-01206 out of train when both configs are mixed.
- Non-fix records per topic: errors 63, strings 60, containers 59, numbers 59, objects 59, simulation 59, floating 58, records 57, geometry 54, functional 53, generics 53, matrices 53, parsing 52, state 52, algorithms 51, dates 51, text-report 51, games 50.
- Non-fix records per feature, as the model claims them: fpcdelphi.class 185, fpcdelphi.record 179, fpcdelphi.dynarray 177, fpcdelphi.generic 176, fpcdelphi.exception 175, fpcdelphi.method-pointer 159, fpcdelphi.interface 158, fpcdelphi.collections 153, fpcdelphi.generic-routine 149, fpcdelphi.string 147, fpcdelphi.inheritance 141, fpcdelphi.set-enum 134.
- Prompt language: English 1021, Japanese 150.

Raw records: 1198. Accepted: 1171 (train 1114, valid 57). Rejected: 27. Yield: 97.7 %.
Specification: spec-v5. Seed: 1. Valid: 5 % per dialect × task type. Tokenizer check: by the training side.
A fix record goes with its base record.

| Dialect | Task type | Class | Train | Valid |
|---|---|---|---|---|
| fpc-delphi | convert | compiled-run | 110 | 6 |
| fpc-delphi | extend | compiled-run | 167 | 9 |
| fpc-delphi | fix | compiled-run | 170 | 7 |
| fpc-delphi | unit | compiled-run | 99 | 5 |
| fpc-delphi | write | compiled-run | 568 | 30 |

| Reject reason | Count |
|---|---|
| dialect | 2 |
| near-duplicate | 23 |
| verify | 2 |
