# T31 ITa Test Cases

Files: `tests/ita/T31/files`, real compilers.

| Case ID | Title | Expected (short) |
|---------|-------|------------------|
| ITa-T31-001 | the four programs with a `.stdin` file (objfpc a count and `Read`, fpc-delphi `{$I-}` and `IOResult`, Unleashed with a prompt, Oxygene lines to `nil`), with `--leak-check` | `accepted` each (count of others 0) |
| ITa-T31-002 | the Unleashed program without its `.stdin` file, limit 3 s | `timeout` |
| ITa-T31-003 | the files of T24 and T30 (no `.stdin`) with this filter and the one before T31 (commit `d0a9309`) | 0 differing lines |
| ITa-T31-004 | `qlora_dataset` on two records with the field `stdin`, one of them with other input than its output belongs to | one accepted with `stdin` in its line, one `verify: wrong-output` |
| ITa-T31-005 | the T19 ITa with this `src/` | 0 NG |
| ITa-T31-006 | the T20 ITa with this `src/` | 0 NG |

## Command

```sh
bash tests/ita/T31-run.sh        # results in work/ita/T31, summary.tsv
```
