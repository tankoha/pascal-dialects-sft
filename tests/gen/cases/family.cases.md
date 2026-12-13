# Cases — `gen/family.bb` and the family guard of `gen/gen.bb` (T29, split step S4)

Design: tch-fpc `docs/DESIGN.md` 8.21. Run: `bash tests/gen/run.sh`
(Babashka, `clojure.test`; no network, no verifier). `<R>` is a temporary
repository root under `work/` with `data/<f>/family.edn` fixtures:
`m` (allows `^mistral\.`, `^devstral`; pool `data/m/pools/p.jsonl`), `q`
(historical, allows `^qwen`, `^mistral\.`; no pool).

| Case ID | Title | Target | Input (short) | Expected result | Notes |
|---|---|---|---|---|---|
| GEN-FAM-001 | Read a family | read-family | `<R>`, `m` | `:family "m"`, `:allow` compiled patterns `^mistral\.`, `^devstral`, `:pool`, `:gen-model` as written | |
| GEN-FAM-002 | Family name compared literally | read-family | `M`, `MISTRAL`, `m ` (space), `../m`, `x` (no directory) | each throws; the message names the known families (`m, q`) | upper case, path in name |
| GEN-FAM-003 | Family of an OUT path | family-of-path | `data/m/runs/r1` (relative, cwd `<R>`), `<R>/data/m/runs/r1` (absolute), `<R>/data/m/runs/../runs/r1`, `<R>/data/m/runs`, `<R>/data/mx/runs/r1`, `<R>/data/m/pools/x`, `/tmp/x`, `r1` (bare name) | `m`, `m`, `m`, nil, nil, nil, nil, nil | relative, absolute, `..`, prefix trap, bare name |
| GEN-FAM-004 | Resolve the family | resolve-family | env `GEN_FAMILY` unset / `m` / `M`; OUT under `data/m/runs/`, under `data/q/runs/`, outside, none | unset + under m → `m`; `m` + outside → `m`; `m` + none → `m`; `m` + under q → throws "GEN_FAMILY=m but OUT is in family q"; unset + outside → throws "needs GEN_FAMILY=<family> or an OUT under data/<family>/runs/"; unset + none → same; `M` → throws (unknown family) | default when the variable is unset |
| GEN-FAM-005 | Model allowed | model-allowed? | family m: `mistral.mistral-large-3-675b-instruct`, `devstral-small-2-64k:latest`, `qwen3.8-27b-128k:latest`, `Mistral.x`, `MISTRAL.X`, `xmistral.y`, `ollama:devstral-small-2-64k:latest`, nil, `` | true, true, false, false, false, false, false, false, false | case; the `ollama:` prefix is not part of `generator.model` |
| GEN-FAM-006 | Path under the family | under-family? | family m: `data/m/pools/p.jsonl` (relative to cwd `<R>`), absolute, `data/m/../q/x.jsonl`, `data/mx/p.jsonl`, `data-spec/fewshot.jsonl`, `p.jsonl` | true, true, false, false, false, false | |
| GEN-FAM-007 | Examples checked by model | check-examples | file: line 1 Mistral Large 3, empty line, line 3 `qwen3.8-27b-128k:latest`, line 4 no `generator` | two hits: line 3 `qwen3.8-27b-128k:latest`, line 4 `no generator.model` | fail closed |
| GEN-FAM-008 | Repair hints merged | hints | shared `{"oxygene" [[a A] [b B]], "unleashed" [[c C]]}`; family `{"oxygene" [[b B2] [d D]], "delphi" [[e E]]}`; family `{}` | oxygene: `[b B2] [d D] [a A]` (family first, `b` replaced), unleashed `[c C]`, delphi `[e E]`; with `{}`: the shared lists; patterns compiled | |
| GEN-FAM-009 | Shared hints equal the old code's | hints | `data-spec/repair-hints.edn` of the repository | oxygene 7, unleashed 4 hints; texts equal those of gen.bb before T29 (in the test); each pattern finds its sample message (below) and no other hint of the dialect comes first | regression of the move |
| GEN-FAM-010 | check-family: clean | check-family | dir with `raw.jsonl`: two records Mistral Large 3 / devstral, `generator.fewshot` = a pool `:source`; pool with that source (Mistral Large 3) | no hits | |
| GEN-FAM-011 | check-family: model hit | check-family | as 010 plus a record of `qwen3.8-27b-128k:latest` in `other.jsonl` | one hit: file `other.jsonl`, line, id, `model qwen3.8-27b-128k:latest` | every `*.jsonl` of the dir |
| GEN-FAM-012 | check-family: few-shot hits | check-family | a devstral record whose `generator.fewshot` is (1) a source in `<R>/data/m/runs/r0/raw.jsonl` made by Qwen, (2) `nowhere:x-1`, (3) a pool source | hits: (1) `few-shot <src> by qwen...`, (2) `few-shot nowhere:x-1 unresolved`; none for (3) | resolution by pool, then OUT/raw.jsonl |
| GEN-FAM-013 | check-family: the pool itself | check-family | pool with one line by `qwen3.8-27b-128k:latest`; dir clean | one hit naming the pool file | |
| GEN-FAM-014 | CLI: no family | gen.bb | `bb gen/gen.bb stats /tmp/x` with `GEN_FAMILY` unset, cwd the repository | exit 2, stderr names `GEN_FAMILY` | |
| GEN-FAM-015 | CLI: historical family makes nothing | gen.bb | `GEN_FAMILY=qwen bb gen/gen.bb plan 1 <tmp>/o` | exit 2, stderr `historical`; `<tmp>/o/jobs.edn` not written | |
| GEN-FAM-016 | CLI: model outside the family, before any call | gen.bb | `GEN_FAMILY=mistral GEN_MODEL=ollama:qwen3.8-27b-128k:latest bb gen/gen.bb run <tmp>/o /nonexistent/verify` (jobs.edn of one job, `OLLAMA_URL=http://127.0.0.1:9`) | exit 2, stderr `not allowed`; no `raw.jsonl`, no `log.jsonl` | no network |
| GEN-FAM-017 | CLI: few-shot file outside the family | gen.bb | `GEN_FAMILY=mistral GEN_FEWSHOT_FILE=data-spec/repair-hints.edn ... run` (a file that exists) (as 016, model devstral) | exit 2, stderr `not under data/mistral/` | |
| GEN-FAM-018 | CLI: missing few-shot file | gen.bb | `GEN_FAMILY=mistral GEN_FEWSHOT_FILE=data/mistral/pools/none.jsonl ... run` | exit 2, stderr `no few-shot file`; with `GEN_FEWSHOT=0` instead the guard passes (the run then stops at the unreachable Ollama: exit 4, `ollama failed`) | |
| GEN-FAM-019 | CLI: defaults from family.edn | gen.bb | `GEN_FAMILY=mistral`, `GEN_MODEL` and `GEN_FEWSHOT_FILE` unset: `bb gen/gen.bb family` | prints model `devstral-small-2-64k:latest` (Ollama) and few-shot file `data/mistral/pools/fewshot-spec-v4.jsonl`, 11 examples | default when unset |
| GEN-FAM-020 | CLI: run from outside the repository | gen.bb | cwd `/tmp`, `GEN_FAMILY=mistral bb <abs>/gen/gen.bb family`; `bb <abs>/gen/gen.bb plan 1 <abs R>/data/mistral/runs/t` with OUT absolute and no GEN_FAMILY | family read; plan writes 5 jobs (the family taken from OUT) | absolute path, cwd outside |
| GEN-FAM-021 | CLI: check-family exit codes | gen.bb | `GEN_FAMILY=mistral check-family data/mistral/pools`; a dir with a Qwen record under family mistral; `GEN_FAMILY=qwen check-family` of the same dir | 0, `0 hits`; 1 and the hit; 0 and `historical: report only` | |

Sample messages for GEN-FAM-009 (compiler messages as the hints' patterns
describe them):

| Dialect | Message |
|---|---|
| oxygene | `(E62) Semicolon (;) expected, got "implementation"` |
| oxygene | `(E1) "implementation" or interface section members expected` |
| oxygene | `(E1) identifier expected, got "result"` |
| oxygene | `(E111) cannot find operator to evaluate "T" + "T"` |
| oxygene | `cannot find operator to evaluate "Integer" +=` |
| oxygene | `(E28) Unknown identifier "base"` |
| oxygene | `(E1) identifier expected, got "set"` |
| unleashed | `main.pas(3,5) Error: Identifier not found "specialize"` |
| unleashed | `main.pas(9,12) Error: Identifier not found "Exception"` |
| unleashed | `main.pas(4,20) Error: Type identifier expected` |
| unleashed | `main.pas(5,30) Error: Syntax error, "identifier" expected but "END" found` |
