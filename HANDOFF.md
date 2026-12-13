# Handoff: pascal-dialects-sft-mistral

Japanese version: [HANDOFF_jp.md](HANDOFF_jp.md)

Read this first when resuming. Status at a glance: [progress.md](progress.md).

## What this is

`pascal-dialects-sft-mistral-v1`: the Pascal dialects SFT data set of tch-fpc's
`samples/qwen-lora`, made again so that **no record, prompt or example is
written by Qwen** (some people cannot use Qwen-derived material for security
reasons). Records by the local **devstral-small-2**, supported by **Mistral
Large 3** (a seed pool for retrieval few-shot). One dialect at a time,
**Unleashed Pascal first**. Checked with tch-fpc's verifier (compile, run,
exact output, heaptrc) and with **rawpaco** as a second, static check.

Published name (later): `datasets/Tankoha/pascal-dialects-sft-mistral-v1` on
Hugging Face. The Qwen data sets v1–v1.2 stay as they are.

## Where things are

| What | Where |
|---|---|
| Design and rationale | tch-fpc `docs/DESIGN.md` section **8.20** (Japanese: `DESIGN_jp.md`) |
| Generator driver | tch-fpc `samples/qwen-lora/gen/gen.bb` |
| Data specification | tch-fpc `samples/qwen-lora/data-spec/` (becomes spec-v5) |
| Verifier | tch-fpc `samples/qwen-lora/work/bin/T25-eval/qlora_verify` (`--leak-check`) |
| Static checker | rawpaco, built from `7524a15` or later |
| Generated runs | tch-fpc `samples/qwen-lora/work/gen/` (not in git) |
| Built data set | tch-fpc `samples/qwen-lora/data/dataset-mistral-v1/` |
| This directory | handoff and progress of this work only |

## Rules (from tch-fpc DESIGN 8.7 and 8.20)

- Claude writes the specification, code, error statistics and repair hints
  as prose. Claude never writes or edits a record, a prompt, a few-shot
  example or a pool entry.
- Every record goes through `gen/gen.bb`, so it carries `generator.*`, the
  few-shot ids and the verifier's outcome. A sub-agent may run the driver; it
  does not touch the records.
- The compiler is the judge. A clean rawpaco run never makes a record pass.
- User's house rules: Ollama service control and sudo are the user's; no
  Python or Node on the host; stop processes by PID; push only when asked.

## Decisions

- 2026-12-13: Unleashed first (user).
- 2026-12-13: **the four Unleashed repair hints in `gen/gen.bb` are kept as
  they are** (user). They are specification by the 8.7 rule; the card says
  the harness owner wrote them.
- 2026-12-13: **budget for stage 0 approved** (Mistral Large 3 seed pool,
  about $5–9) (user).
- 2026-12-13: this work's handoff and progress live in this directory,
  separate from tch-fpc's `docs/HANDOFF.md` (user).
- 2026-12-13: **devstral-small-2 is Apache-2.0** (checked by the user); the card
  says so next to Mistral Large 3.
- 2026-12-13: **rawpaco is a rejection gate** (user), from stage 0 on
  (`GEN_RAWPACO_REJECT=1`): a hit of MEM-001/003/004/005 or DEFENSE-001 on an
  accepted record gives the outcome `lint` and a repair request; MEM-002,
  SEC-001/002 and HALLUC-001 are report-only. Every hit in the pilot is still
  read; a false hit is reported to the user, who decides whether that rule
  leaves the gate.
- 2026-12-13: **split into `pascal-dialects-sft`, tch-fpc DESIGN 8.21** (user):
  the repository is `tankoha/pascal-dialects-sft`, public, created by the user
  (S1 starts from an empty repository). Questions 2–4 as proposed: this
  directory becomes the new repository's root `HANDOFF.md`/`progress.md`
  (with `_jp`) and the old directory is deleted; `eval/` moves too; the
  tokenizer check moves to tch-fpc's training side (T28). Recorded in tch-fpc
  commit `9486080` (#4).

## Open questions for the user

1. Later, not needed for Unleashed: the order of the other dialects
   (proposed: Oxygene, fpc-delphi, Delphi, objfpc), and whether a
   Mistral-family model is to be trained on the set (tch-fpc's training
   sample is `qwen35`-only).

## Next (local)

0. **Before T26: the split, tch-fpc DESIGN 8.21 (all decided).** The
   data work moves to its own repository `pascal-dialects-sft` (shared
   `gen/`, `data-spec/`, `verify/`, `dataset/`, `eval/`; `data/qwen/`,
   `data/mistral/`, one directory per generator family; `gen.bb` refuses
   anything outside the family). Steps S1–S5 (copy and build, same UT and
   ITa results, move the data, the family layer T29, tch-fpc cleanup with
   the tokenizer check T28), then T26 and T27 in the new repository. This
   directory is then folded into it (decided, question 2 of 8.21).
   Decided: the repository is `tankoha/pascal-dialects-sft`, public; the user
   creates it on GitHub. Questions 2–4 of 8.21 were answered as proposed (see
   Decisions); 8.21 is fully decided.
1. **T26** in `gen/gen.bb`: retrieval few-shot (`GEN_FEWSHOT_POOL`,
   `GEN_FEWSHOT_K` default 2, selection by `features` Jaccard, then topic,
   ties by MD5(job id ‖ record id), never the same job; `generator.fewshot`)
   and a `pool` command that writes the pool file from an accepted run.
2. **T27** in `gen/gen.bb`: rawpaco after acceptance
   (`GEN_RAWPACO=<binary>`, `GEN_RAWPACO_REJECT=0/1`, record field `lint`
   with commit, rules and hits; outcome `lint` when rejecting).
3. data-spec → spec-v5 (README, spec.md section 8).
4. **Stage 0**: plan Unleashed jobs for Mistral Large 3 that cover the pool
   target (each of the 8 Unleashed features in ≥ 5 records, each topic ≥ 2,
   write/extend/convert/unit present; about 60–80 records), leak check on;
   run; `pool` → pool file. Only records with no rawpaco hit enter the pool.
5. **Stage 1**: the 20 jobs of `work/gen/pilot-devstral-hint` with the pool
   (k = 2). Compare with that run's 9/20. Measure accepted, calls per
   accepted record, near-duplicates of the examples, rawpaco hits (read
   every one). A false rawpaco hit goes to the user (see Decisions).
6. **Stage 2**: full Unleashed run, the v1 quota (900 non-fix, 8.16's type
   and topic quotas, fix cut to 15 %). Estimate about 60–70 h; the user stops
   `qwen-pascal-lora.service` first.
7. `qlora_dataset` into `data/dataset-mistral-v1/`, card, Hugging Face config
   `unleashed` (the user pushes).

## Session log

### Cloud design session (2026-12-13)

Design written as tch-fpc DESIGN 8.20 (commit `3ac28a9` on branch
`claude/modest-rubin-d5h0jz`). The user answered: hints kept, stage-0
budget approved, and asked for this separate directory. Later the same day:
devstral-small-2 licence confirmed (Apache-2.0), rawpaco made a rejection gate. Nothing
implemented, nothing generated. Then the user proposed
splitting the data work into its own repository; the plan is DESIGN 8.21,
all of whose questions the user answered as proposed.
