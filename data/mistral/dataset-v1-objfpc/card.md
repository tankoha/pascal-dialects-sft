# Data set card

Mistral data set v1, config `objfpc`: Free Pascal 3.2.2 records in `{$mode objfpc}` from `data/mistral/runs/obj-stage2` (HANDOFF Next 8), 2026-12-24 to 2026-12-26. Written by devstral-small-2 (`devstral-small-2-64k:latest`, Mistral AI, Apache-2.0) on the local Ollama (ollama 245b4a8f3fa4789a806a9b56b15e367a7a12dda30811dcd5b6c82e5341452b44). No record, prompt or few-shot example was written by a Qwen model or by Claude.

- Few-shot: the same 2 examples before every job (`work/gen/pilot3:objfpc-00012`, `work/gen/pilot3:objfpc-00014`), from `data/mistral/pools/fewshot-spec-v4.jsonl`, all written by Mistral Large 3 (`mistral.mistral-large-3-675b-instruct` on Amazon Bedrock, Apache-2.0).
- Repair hints: the 15 objfpc hints of `data/mistral/family.edn`, written by the harness owner (Claude) as specification, like `data-spec/` itself.
- Checks during generation: `qlora_verify` (compile with FPC 3.2.2, run, compare the output), the leak check (`heaptrc`), rawpaco 7524a15 as a rejection gate, the copy check against the few-shot examples (no repair), the fix record check (Jaccard >= 0.1 to its broken source).
- Quotas: 900 accepted non-fix records split 532/158/105/105 over write, extend, convert and unit, at most 60 per topic; then the topics below 50 filled up to 50 (TARGET 1100, `GEN_TOPIC_SLACK` 0.818). Fix records cut to 15 % (the first by MD5("v1fix:"id)).
- Left out before the build: 3 records whose output changes from run to run, with their fix records (`exclude-flaky.tsv`). `features` cleaned in 0 records with `gen.bb clean-features`.
- The builder below: the near-duplicate checks against the evaluation tasks (the 200 Pascal tasks of `eval/tasks.jsonl`) and the skills' examples; no check against the Qwen data sets. Against the other configs, same measure (5-gram Jaccard, limit 0.5; `work/cross-dup`): `oxygene` no pair; `unleashed` 4 answer pairs, objfpc-00777/unleashed-01858 (0.640), objfpc-01717/unleashed-00598 (0.563), objfpc-01460/unleashed-00839 (0.554), objfpc-02240/unleashed-00839 (0.503). They are kept; unleashed-00839 is in the validation split of `unleashed`, so leave objfpc-01460 and objfpc-02240 out of train when both configs are mixed.
- Non-fix records per topic: errors 61, geometry 59, strings 59, numbers 58, records 58, floating 56, simulation 56, state 52, objects 51, parsing 50, text-report 50, dates 49, games 48, matrices 48, algorithms 47, functional 47, containers 46, generics 45.
- Non-fix records per feature, as the model claims them: objfpc.inheritance 201, objfpc.interface 197, objfpc.exception 189, objfpc.class 186, objfpc.method-pointer 164, objfpc.fgl 155, objfpc.set-enum 146, objfpc.string 138, objfpc.dynarray 136, objfpc.record 133, objfpc.generic-routine 108, objfpc.generic 82.
- Prompt language: English 983, Japanese 127.

Raw records: 1149. Accepted: 1110 (train 1054, valid 56). Rejected: 39. Yield: 96.6 %.
Specification: spec-v5. Seed: 1. Valid: 5 % per dialect × task type. Tokenizer check: by the training side.

| Dialect | Task type | Class | Train | Valid |
|---|---|---|---|---|
| objfpc | convert | compiled-run | 114 | 6 |
| objfpc | extend | compiled-run | 151 | 8 |
| objfpc | fix | compiled-run | 161 | 9 |
| objfpc | unit | compiled-run | 94 | 5 |
| objfpc | write | compiled-run | 534 | 28 |

| Reject reason | Count |
|---|---|
| near-duplicate | 39 |
