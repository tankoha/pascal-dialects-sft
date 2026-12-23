# Data set card

Mistral data set v1, config `oxygene`: RemObjects Oxygene records from `data/mistral/runs/oxy-stage2` (HANDOFF Next 8), 2026-12-20 to 2026-12-23. Written by devstral-small-2 (`devstral-small-2-64k:latest`, Mistral AI, Apache-2.0) on the local Ollama (ollama 245b4a8f3fa4789a806a9b56b15e367a7a12dda30811dcd5b6c82e5341452b44): 1,060 records; and, for the topic matrices only, by Mistral Large 3 (`mistral.mistral-large-3-675b-instruct` on Amazon Bedrock, Apache-2.0): 49 records (38 non-fix, 11 fix; matrices has 50 non-fix records, 12 by devstral). No record, prompt or few-shot example was written by a Qwen model or by Claude.

- Few-shot: the same 2 examples before every job (`work/gen/pilot3:oxygene-00004`, `work/gen/pilot3:oxygene-00006`), from `data/mistral/pools/fewshot-spec-v4.jsonl`, all written by Mistral Large 3.
- Repair hints: the seven shared Oxygene hints of `data-spec/repair-hints.edn` and three more in `data/mistral/family.edn`, written by the harness owner (Claude) as specification, like `data-spec/` itself.
- Checks during generation: `qlora_verify` (built with Elements for .NET Core, run, output compared), the copy check against the few-shot examples (no repair), the fix record check (Jaccard >= 0.1 to its broken source). The heap leak check and rawpaco do not apply to Oxygene.
- Quotas: 900 accepted non-fix records split 532/158/105/105 over write, extend, convert and unit, at most 60 per topic; then the topics below 50 filled up to 50 (matrices by Mistral Large 3). Fix records cut to 15 % (the first by MD5("v1fix:"id)).
- Left out before the build: 6 records whose output changes from run to run or with the date, with their fix records (`exclude-flaky.tsv`).
- The builder below: the near-duplicate checks against the evaluation tasks (the 200 Pascal tasks of `eval/tasks.jsonl`) and the skills' examples; no check against the Qwen data sets or the Unleashed config.
- Non-fix records per topic: strings 58, floating 57, errors 56, generics 56, functional 55, records 55, numbers 54, state 54, objects 53, containers 50, geometry 50, matrices 50, text-report 50, parsing 49, simulation 49, dates 47, algorithms 46, games 46.
- Non-fix records per feature, as the model claims them (ids not in `data-spec/dialects.md` kept): oxygene.class 795, oxygene.collections 520, oxygene.interpolation 383, oxygene.record 265, oxygene.exception 213, oxygene.generic 190, oxygene.lambda 182, oxygene.inheritance 172, oxygene.interface 168, oxygene.linq 163, oxygene.loop 161, oxygene.event 62, oxygene.string-helper 28, oxygene.floating 3, oxygene.abstract 2, oxygene.io 2, oxygene.math 2, oxygene.property 2, oxygene.anonymous 1, oxygene.cast 1, oxygene.constructor 1, oxygene.enum 1, oxygene.file-io 1, oxygene.if-expr 1, oxygene.inline-var 1, oxygene.list 1, oxygene.method-pointer 1, oxygene.override 1, oxygene.random 1, oxygene.virtual 1.
- Prompt language: English 985, Japanese 124.

Raw records: 1165. Accepted: 1109 (train 1053, valid 56). Rejected: 56. Yield: 95.2 %.
Specification: spec-v5. Seed: 1. Valid: 5 % per dialect × task type. Tokenizer check: by the training side.

| Dialect | Task type | Class | Train | Valid |
|---|---|---|---|---|
| oxygene | convert | compiled-run | 105 | 6 |
| oxygene | extend | compiled-run | 153 | 8 |
| oxygene | fix | compiled-run | 165 | 9 |
| oxygene | unit | compiled-run | 100 | 5 |
| oxygene | write | compiled-run | 530 | 28 |

| Reject reason | Count |
|---|---|
| near-duplicate | 56 |
