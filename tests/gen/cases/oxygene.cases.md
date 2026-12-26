# Cases — Oxygene in `gen/gen.bb`: the actual output and devstral's repair hints

Written before the code (2026-12-20), after the Oxygene pilot
`data/mistral/runs/oxy-pilot` (devstral, 20 jobs, 6 accepted; user: "両方して再試行").
Run: `bash tests/gen/run.sh` (Babashka, `clojure.test`).

**The actual output.** For a `wrong-output` reply gen.bb rebuilds the
program to show the model what it printed (`actual-output`). For Oxygene the
build's `Bin/Ex.runtimeconfig.json` names the host's .NET patch level
(`10.0.16`), the flatpak's dotnet has `10.0.15`, and the run ends with exit
150: all 6 wrong-output jobs of the pilot got no actual output (BUG-012's
cause; `qlora_verify` pins the version since T25, `PinRuntimeConfig`). gen.bb
now does the same before the run: every framework `"version": "A.B.C"`
becomes `"A.B.0"`, so the runtime rolls forward to the patch level it has.

**Hints.** Three compile errors devstral repeated in the pilot, each checked
against the Oxygene compiler (Elements 14, `work/tmp.oxyprobe.*`: the wrong
form gives the message, the hinted form compiles and prints as expected).
They go into `data/mistral/family.edn` `:hints` (written by the harness
owner, as the `match` hint of stage 0).

| Case ID | Title | Target | Input (short) | Expected result | Notes |
|---|---|---|---|---|---|
| GEN-OXY-001 | Pin the patch level | pin-runtime-config | the pilot's runtimeconfig (`"version": "10.0.16"`) | the same text with `"version": "10.0.0"`, nothing else changed | |
| GEN-OXY-002 | Pin: other forms | pin-runtime-config | `"version":"10.0.16"` (no space); two frameworks `8.0.3` and `10.0.16`; already `10.0.0`; no `version` key; `""` | `"version":"10.0.0"`; `8.0.0` and `10.0.0`; unchanged; unchanged; `""` | as `PinRuntimeConfig` (T25 2.2) |
| GEN-OXY-003 | The actual output of an Oxygene wrong-output | gen.bb run (fake Ollama, the real `work/bin/qlora_verify` and flatpak) | one Oxygene job; the reply's program prints `0` and expects `1` | the log line of attempt 0: outcome `wrong-output`, `actual` = `"0\n"`; the repair request sent for attempt 1 contains `0` as the actual output | skipped (counted as passed with a note) when `work/bin/qlora_verify` or `flatpak` is missing; about 1 min |
| GEN-OXY-004 | The new hints are chosen | hints, repair-hint rule (first match) | the mistral family's merged hints; the pilot's messages `E: "then" expected, got binary integer number [Program.pas (23)]`, `E: -> expected but => found [Program.pas (24)]`, `E: Unknown identifier "Sqrt" [Program.pas (17)]`, `E: Unknown identifier "Truncate" [Program.pas (17)]` | the `mod` hint; the `->` hint; the `Math.` hint (twice) | |
| GEN-OXY-005 | The old hints still win for their messages | hints | GEN-FAM-009's seven Oxygene sample messages, the mistral family | each gets the same hint as with the shared file alone; `Unknown identifier "base"` still the `inherited` hint, not the `Math.` one | the `Math.` pattern lists only math function names |
| GEN-OXY-006 | CLI `family` counts the hints | gen.bb family | `GEN_FAMILY=mistral` | `repair hints fpc-delphi 50, objfpc 15, oxygene 10, unleashed 5` | was `oxygene 7`; `objfpc 15` since 2026-12-24; `fpc-delphi 25`, then 50, since 2026-12-27 |
