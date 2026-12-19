# Data set card

Mistral data set v1, config `unleashed` (2026-12-20): Unleashed Pascal records written by devstral-small-2 (`devstral-small-2-64k:latest`, Mistral AI, Apache-2.0) on the local Ollama (ollama 245b4a8f3fa4789a806a9b56b15e367a7a12dda30811dcd5b6c82e5341452b44), 2026-12-16 to 2026-12-19, in stage 2 of `data/mistral/runs/stage2` (HANDOFF Next 6). No record, prompt or few-shot example was written by a Qwen model or by Claude.

- Few-shot: the same three examples before every job (`work/gen/pilot3:unleashed-00008`, `work/gen/pilot2:unleashed-00013`, `work/gen/pilot3:unleashed-00019`), from `data/mistral/pools/fewshot-spec-v4.jsonl`, all written by Mistral Large 3 (`mistral.mistral-large-3-675b-instruct` on Amazon Bedrock, Apache-2.0).
- Repair hints: the four Unleashed hints of `data-spec/repair-hints.edn` and one on `match` (`data/mistral/family.edn`), written by the harness owner (Claude) as specification, like `data-spec/` itself.
- Checks during generation: `qlora_verify` (compile, run, compare the output), the leak check (`heaptrc`), rawpaco 7524a15 as a rejection gate, the copy check against the few-shot examples (no repair), the fix record check (Jaccard >= 0.1 to its broken source).
- Quotas: 900 accepted non-fix records split 532/158/105/105 over write, extend, convert and unit, at most 60 per topic; then the topics below 50 filled up to 50 (TARGET 1000, `GEN_TOPIC_SLACK` 0.899). Fix records cut to 15 % (the first by MD5("v1fix:"id)).
- Left out before the build: 7 records whose output changes from run to run, with their fix records (`exclude-flaky.tsv`). `features` cleaned in 51 records with `gen.bb clean-features` (a code fence or a `### lint` block after the ids; GEN-FS-023 to 026).
- The builder below: the near-duplicate checks against the evaluation tasks (the 200 Pascal tasks of `eval/tasks.jsonl`) and the skills' examples; no check against the Qwen data sets.
- Non-fix records per topic: errors 60, floating 60, numbers 60, records 60, containers 59, strings 59, geometry 54, state 50, text-report 50, dates 49, matrices 49, parsing 49, simulation 49, generics 48, objects 48, functional 47, algorithms 46, games 44.
- Non-fix records per feature: unleashed.interpolation 233, unleashed.exception 219, unleashed.inline-var 209, unleashed.if-expr 183, unleashed.class 142, unleashed.async 137, unleashed.collections 126, unleashed.method-pointer 122, unleashed.generic 119, unleashed.autofree 117, unleashed.parallel 104, unleashed.match 86, unleashed.dynarray 1, unleashed.record 1.
- Prompt language: English 978, Japanese 133.

Raw records: 1132. Accepted: 1111 (train 1055, valid 56). Rejected: 21. Yield: 98.1 %.
Specification: spec-v5. Seed: 1. Valid: 5 % per dialect × task type. Tokenizer check: by the training side.

| Dialect | Task type | Class | Train | Valid |
|---|---|---|---|---|
| unleashed | convert | compiled-run | 98 | 5 |
| unleashed | extend | compiled-run | 149 | 8 |
| unleashed | fix | compiled-run | 161 | 9 |
| unleashed | unit | compiled-run | 98 | 5 |
| unleashed | write | compiled-run | 549 | 29 |

| Reject reason | Count |
|---|---|
| dialect | 2 |
| duplicate | 1 |
| leak-eval | 1 |
| near-duplicate | 14 |
| verify | 3 |
