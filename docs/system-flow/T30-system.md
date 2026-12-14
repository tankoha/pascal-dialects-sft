# T30 System Flow: Repeated Runs of Concurrent Programs

## Flow

```
qlora_verify [--repeat N] PATH...            qlora_dataset [--repeat N] RAW OUTDIR
   │  per file: concurrent? (markers           │  per record: concurrent? (markers in
   │  in the file's text)                      │  any block) → N, else 1
   │  yes → N, no → 1                          │
   └──────────────┬────────────────────────────┘
                  ▼
        VerifyFile(..., ARepeat)
          ├─ build in <out>                                      (unchanged)
          ├─ run 1 in <out>, compare with the expected file      (unchanged)
          │    with --leak-check: leak verdict                   (unchanged)
          ├─ NEW (T30), only when run 1 is accepted:
          │    runs 2..ARepeat in the same <out>, same environment
          │    first run with exit ≠ 0, timeout or other output
          │      → flaky-output, detail k/ARepeat; stop
          └─ (Oxygene) RemoveTree(<out>)                         (unchanged)
   <── result line: path TAB dialect TAB class TAB outcome TAB detail

qlora_dataset: outcome ≠ accepted → reject "verify: <outcome>", detail
(flaky-output: "verify: flaky-output", "k/N"); card row `verify`.

qlora_eval: VerifyFile without ARepeat → one run (unchanged).
gen/gen.bb: calls qlora_verify without --repeat → default 100.
```

## Defaults

| Program | `--repeat` default | Range |
|---|---|---|
| `qlora_verify` | 100 | 1..1000 |
| `qlora_dataset` | 100 | 1..1000 |
| `qlora_eval` | (no option) one run | — |

## Data

- `rejects.jsonl` of `qlora_dataset`: `{"line":L,"id":…,"reason":"verify:
  flaky-output","detail":"k/N"}`.
- No new files; the work directories are removed as before (T19/T20
  clean-up, 2026-12-14).

## Time

About 7 ms a run through a pipe; 383 concurrent records × 99 more runs ≈
4.5 minutes for a v1.2-sized build. Time limit per run unchanged
(`--timeout`, default 10 s).
