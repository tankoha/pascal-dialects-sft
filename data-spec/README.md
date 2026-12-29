# Data specification (pascal-dialects-sft)

Version: **spec-v6** (2026-12-29). Written by Claude (Opus) for the
harness; read by the generator (tch-fpc DESIGN 8.16, 8.20).

| Version | Change |
|---|---|
| spec-v1 | first version; 100-job pilot: 43 % accepted |
| spec-v2 | after the first pilot: "common mistakes" per dialect in dialects.md (each checked with the dialect's compiler), rules for `expected_stdout` and the repair with the actual output in spec.md; second pilot: 44 % |
| spec-v3 | after the second pilot (44 %): `override` in Delphi records added to the common mistakes; the driver now shows the source lines around a compile error and says when an error repeats; third pilot: 62 % (Mistral), 42 % (local Qwen3.8 27B, same jobs) |
| spec-v4 | after the Qwen pilot: few-shot examples per dialect (`fewshot.jsonl`, accepted replies of the generator from pilots 2 and 3), put before each job as earlier exchanges |
| spec-v5 | for the `mistral` family (tch-fpc DESIGN 8.20, 8.21): few-shot by retrieval from a pool (T26: `GEN_FEWSHOT_POOL`, k examples per job chosen by features, the `pool` command); rawpaco after the verifier, outcome `lint` and record field `lint` (T27); concurrent programs run up to 100 times, outcome `flaky-output` (T30). spec.md: section 8 and the `lint` field of section 2; the generator's instructions (sections 1–7, dialects.md, topics.md) are unchanged |
| spec-v6 | topic `input` (T31, docs/external-design/T31-external.md): programs that read standard input, reply section and record field `stdin`, outcome `no-input`; the other topics as in spec-v5 |

The specification is instructions and lists. It contains **no example
programs written by Claude**: nothing in the `pascal-dialects` or
`tch-fpc` skills is handed to the generator. The only examples are
replies that a generator of the family wrote itself and that the
verifier accepted, not edited: the few-shot file or the retrieval pool
(below; DESIGN 8.16, 8.20).

| File | Content |
|---|---|
| [spec.md](spec.md) | what a sample is, the record format, task types and quotas, prompt language, prohibitions, the generation protocol |
| [dialects.md](dialects.md) | per dialect: how a source declares it, the allowed libraries, the feature list with minimum counts |
| [topics.md](topics.md) | topics and the length distribution |
| [repair-hints.edn](repair-hints.edn) | repair hints: a sentence added to a repair request when the compiler's first error matches a pattern (Oxygene, Unleashed); moved out of `gen.bb`'s code in T29, unchanged |

The examples are not in this directory: since T29 (tch-fpc DESIGN 8.21)
each generator family keeps its own under `data/<family>/pools/`.

- **Few-shot file** (static, the default): the family's `:pool` in
  `data/<family>/family.edn`, or `GEN_FEWSHOT_FILE`. For `mistral` it is
  [`data/mistral/pools/fewshot-spec-v4.jsonl`](../data/mistral/pools/fewshot-spec-v4.jsonl):
  spec-v4's `fewshot.jsonl`, moved unchanged (per dialect two or three
  exchanges, job line and accepted reply, all by Mistral Large 3, each with
  its source run and record; made by `gen.bb fewshot`). Every job of a
  dialect gets all of that dialect's examples.
- **Retrieval pool** (T26, with `GEN_FEWSHOT_POOL=<file>`, a file under
  `data/<family>/`): written by `gen.bb pool OUT FILE` from the accepted
  records of a run, leaving out fix records, records made without the leak
  check and records with a rawpaco hit. Each job gets the k entries of its
  dialect (`GEN_FEWSHOT_K`, default 2) chosen as in spec.md section 8; `gen.bb
  pick OUT` lists the choice without a call. The stage-0 pool for
  Unleashed (Mistral Large 3, DESIGN 8.20) is not made yet.

How it is used:
1. The driver `gen.bb` (harness owner) sends the generator one job
   at a time: the three Markdown files above as the system
   text, the example exchanges of the job's dialect (from the few-shot
   file, or the k chosen from the pool), and a job line (dialect, task
   type, topic, features to use, prompt language, job id).
2. The generator answers with one record (spec.md, "Record").
3. The driver compiles and runs the record with `qlora_verify` (T06,
   T22, T24 leak check, T30 repeated runs) and, with `GEN_RAWPACO`, lints an
   accepted record with rawpaco (T27); it returns the message for at most
   three repairs (spec.md, "Protocol").
4. `qlora_dataset` (T19) decides independently what is accepted: the
   generator's own claim that a sample compiles is never trusted. It runs
   the verifier again (`verify: flaky-output` among its reasons); it does
   not run rawpaco.

What changes the version: any edit of these files. The manifest records
the version given to `qlora_dataset` (`--spec-version`): `spec-v4` for data
sets v1–v1.2 of the `qwen` family (the pilots of spec-v1 to spec-v3 are not
part of a data set; the jobs of the few-shot examples' source records are
left out of the pilot comparisons), `spec-v5` for the first
data sets of the `mistral` family (their records were made without the topic
`input`).
