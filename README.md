# pascal-dialects-sft

Japanese version: [README_jp.md](README_jp.md). English is canonical.

Tools and data for the Pascal dialect SFT data sets (Unleashed Pascal,
FPC objfpc and delphi modes, Delphi, Oxygene). Split from tch-fpc's
`samples/qwen-lora` (tch-fpc `docs/DESIGN.md` 8.21); the history of the
moved files stays in tch-fpc. Training stays in tch-fpc.

**Generator families.** A data set under `data/<family>/` is made only of
the output of models its `family.edn` allows. The name stands for a family,
not one model. `data/qwen/` (v1, v1.1, v1.2 as published) is historical and
mixed: Qwen and Mistral Large 3; `data/mistral/` is the new family.
`gen/gen.bb` enforces it: every command needs `GEN_FAMILY=<family>` or an
OUT under `data/<family>/runs/`, and `check-family DIR` lists any record or
few-shot example by a model the family does not allow (tests:
`bash tests/gen/run.sh`).

| Path | What |
|---|---|
| `gen/gen.bb` | generation driver (Babashka) |
| `data-spec/` | the data specification handed to the generator |
| `src/` | verifier (`DialectVerify`, `qlora_verify`), data set build (`DatasetFilter`, `DatasetCli`, `qlora_dataset`), evaluation (`EvalCli`, `EvalReport`, `qlora_eval`) |
| `eval/` | held-out evaluation tasks; never training data |
| `tests/` | UT (`tests/ut`) and ITa (`tests/ita`) |
| `docs/` | external and detailed design, flows |
| `HANDOFF.md`, `progress.md` | where the work stands |

Build: `./build.sh` (Free Pascal 3.2.2 only) puts the programs into
`work/bin/`. UT with coverage: `bash .sdlc/ut-coverage.sh` (needs kcov and
Babashka).

Licence: MIT OR Apache-2.0 (`LICENSE-MIT`, `LICENSE-APACHE`).
