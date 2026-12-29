# T31 System Flow: Programs That Read Standard Input

```
gen/gen.bb  job (topic input) ── job line + way to read ──► generator
   reply: prompt, answer, stdin, expected_stdout, features
   │  no stdin / too long / program does not read → no-input → repair
   ▼
work directory: main.pas, units, main.expected, main.stdin
   ▼
qlora_verify main.pas
   ├─ build                                   (no input for the compiler)
   ├─ run: main.stdin → standard input → end; output, exit code
   ├─ --repeat: every run gets main.stdin from its start
   └─ result line                             (unchanged)
   ▼
raw.jsonl: record with "stdin"
   ▼
qlora_dataset: ParseRecord (stdin: a string when present) → main.stdin →
   VerifyFile → train.jsonl / valid.jsonl with "stdin"
```

Without `main.stdin` (every other topic, all earlier data) nothing changes.
