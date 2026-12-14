# T30 ITa Test Cases

| Case ID | Title | Expected (short) |
|---------|-------|------------------|
| ITa-T30-001 | `flaky-objfpc.pas` (marker in a comment, a counter file, another line on its second run), default repeat | `flaky-output` `2/100` |
| ITa-T30-002 | the same with `--repeat 5` | `flaky-output` `2/5` |
| ITa-T30-003 | `stable-objfpc.pas` (two `TThread` workers, joined before the output) with the default, `--repeat 5` and `--repeat 1` | `accepted` each (0 faults) |
| ITa-T30-004 | `seq-objfpc.pas` (the flaky program without a marker) with the same three | `accepted` each: it runs once (0 faults) |
| ITa-T30-005 | `--repeat 1` on the T30 and T24 ITa files: result lines against the filter before T30 (commit `d32c24f`) | 0 differing lines |
| ITa-T30-006 | the default on the T24 ITa files against the filter before T30 | 0 differing lines |
| ITa-T30-007 | `--help` shows `[--repeat N]`, exit 0; `--repeat 0`, `1001`, `x` print the usage line, exit 2 | 0 faults |
| ITa-T30-008 | `qlora_dataset` on the three planted records, default | one reject: `t30-flaky`, `verify: flaky-output`, `2/100` |
| ITa-T30-009 | `qlora_dataset --repeat 1` on the same | no `verify:` reject (`t30-seq` is then a near-duplicate of the accepted `t30-flaky`: the same program without the marker; expected) |
| ITa-T30-010 | `qlora_dataset` on the 12 v1.2 records (11 in train, `unleashed-01203-fix` in valid) whose output varied (tch-fpc DESIGN 8.21), default | count of `verify: flaky-output` reported; not an oracle (always OK) |
| ITa-T30-011 | the T19 ITa with this `src/` | 0 NG (6 OK expected) |
| ITa-T30-012 | the T20 ITa with this `src/` | 0 NG (5 OK expected) |

## Command

```sh
<project root>/tests/ita/T30-run.sh
```

Runs every program from a fresh directory outside the project with
`QLORA_*` unset (the Unleashed compiler at its default
`$HOME/unleashed/fpc/bin/fpc`, needed for case 010 and the T24 files).

## Result File

`<project root>/work/ita/T30/summary.tsv`

The summary contains: case, OK/NG, value, limit, note; followed by the exit
codes. OK when value ≤ limit. `qlora_verify` exits 1 on the T30 and T24
directories (planted faults); that is expected.
