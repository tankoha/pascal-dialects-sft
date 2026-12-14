# Detailed design — repeated runs of concurrent programs (T30)

Based on `docs/external-design/T30-external.md` and `docs/system-flow/T30-system.md`. The
units are `DialectVerify` (T06, T22, T24, T25) and `DatasetCli` (T19). The program flow is
`docs/program-flow/T30-repeat-flow.md`.

A program whose source has a marker of concurrency and whose first run is accepted runs
again up to N − 1 times; the first differing run gives `flaky-output` with detail `k/N`.
The callers decide whether a program is concurrent; `VerifyFile` repeats what it is told.

## 1. Module structure

| Source file | T30 change |
|---|---|
| `src/DialectVerify.pas` | constants `OUT_FLAKY`, `K_DEFAULT_REPEAT`, `K_REPEAT_MAX`; `K_USAGE` gains `[--repeat N]`; new exported `IsConcurrentSource`; new eight-argument `VerifyFile` (the body of the former seven-argument form, with the run moved into the local function `RunOnce` and the repeat loop); the seven-argument form calls it with `ARepeat` 1; `VerifyMain` parses `--repeat` |
| `src/DatasetCli.pas` | `TDatasetConfig.Repeats`; `--repeat` in `ParseDatasetArgs`; new `VerifyRecord` overload with `ARepeat`; `RunDatasetCLI` passes `C.Repeats` |
| `src/qlora_verify.pas` | the command line in the header comment |
| all other `src/` files | unchanged (`EvalCli` keeps the six-argument `VerifyFile`: one run) |

## 2. `DialectVerify`

### 2.1 Constants

```pascal
OUT_FLAKY = 'flaky-output';
K_DEFAULT_REPEAT = 100;
K_REPEAT_MAX = 1000;
K_USAGE = 'usage: qlora_verify [--dialect D] [--timeout SECONDS] [--leak-check] [--repeat N] PATH...';
```

`IsGoodOutcome` is unchanged: `flaky-output` is not good.

### 2.2 `function IsConcurrentSource(const AText: string): Boolean`

1. `T := LowerCase(AText)`; every tab, LF and CR in `T` becomes a blank; runs of blanks
   become one blank.
2. True when `T` contains `for parallel`, `async`, `await`, `lock(`, `lock (`, `tthread` or
   `beginthread`.

No parsing: comments and strings count. Over-matching (`unlock(`, `asynchronous`) only costs
runs. `UT-DialectVerify-441`.

### 2.3 `VerifyFile(..., ALeakCheck: Boolean; ARepeat: Integer; out AOK: Boolean): string`

The body of the seven-argument form before T30, with two changes:

1. The run is the local function `RunOnce: Boolean`: Oxygene `RunLimited(flatpak run
   --command=/app/dotnet/dotnet <app> Bin/Ex.dll)`, the FPC dialects
   `RunLimitedEnv(ExePath, [], W, HeapEnv, ...)`; it sets `RunOut`, `Code`, `TimedOut`.
   `HeapEnv` is set once before the first run (`''` without the leak check) and kept, so the
   repeats get the same environment (a `-gh` build would otherwise print its report into the
   output). `PinRuntimeConfig` (T25) runs once before the first run.
2. When the first run gives `accepted` (after `LeakVerdict` with the leak check), for
   `K := 2 .. ARepeat`: `RunOnce`; when it did not start, timed out, ended with `Code <> 0`
   or `RunOut <> ExpText`, `Outcome := OUT_FLAKY`, `Detail := '<K>/<ARepeat>'` and the loop
   ends (its condition is `Outcome = OUT_ACCEPTED`).

`ARepeat <= 1`: the loop does not run; the result equals the seven-argument form before T30.
All runs use the same out directory `W`, so files a program leaves there are seen by the next
run. `UT-DialectVerify-442..447`.

### 2.4 Seven- and six-argument `VerifyFile`

Seven: `VerifyFile(..., ALeakCheck, 1, AOK)`. Six: unchanged (seven with `False`).

### 2.5 `VerifyMain`

- `Rep := K_DEFAULT_REPEAT` at the start.
- `--repeat`: the next argument must exist and pass `TryStrToInt` with `1 <= Val <=
  K_REPEAT_MAX`, else `SetUsage` (exit 2); `Rep := Val`; a later `--repeat` overwrites. Exact
  spelling only (`--REPEAT`, `--repeat=3` fall into the unknown-option branch).
- Per file: `ReadTextFile(Files[J], Src)`; `IsConcurrentSource(Src)` → the eight-argument
  `VerifyFile` with `Rep`, else the seven-argument form (one run).

`UT-DialectVerify-448..451`, `UT-qlora_verify-007..009`.

## 3. `DatasetCli`

### 3.1 `TDatasetConfig`, `DefaultDatasetConfig`

New field `Repeats: Integer`, default `K_DEFAULT_REPEAT`. `UT-DatasetCli-114`.

### 3.2 `ParseDatasetArgs`

`--repeat` joins the options with a value. A missing value: `--repeat: value missing`. The
value parsed as the other integers (`TryStrToInt64`, `-1` when it fails); outside
`1..K_REPEAT_MAX`: `--repeat: an integer in 1..1000, got "<V>"`. `UT-DatasetCli-115`.

### 3.3 `VerifyRecord`

- Five-argument form (before T30): calls the new form with `ARepeat` 1.
- New form `VerifyRecord(R, ADir, ATimeout, ARepeat, AEnv, ...)`: writes the blocks as before;
  `Rep := ARepeat` when `IsConcurrentSource` holds for any block of `R`, else 1; calls the
  eight-argument `VerifyFile(main.pas, R.Dialect, ATimeout, AEnv, ADir + 'build', False, Rep,
  OK)`. The rest unchanged.

`UT-DatasetCli-116`, `117`.

### 3.4 `RunDatasetCLI`

Calls the new `VerifyRecord` with `C.Repeats`. A `flaky-output` outcome becomes the reason
`verify: flaky-output` with the detail `k/N` by the existing code (reason `verify: ` +
outcome); the card counts it under `verify`. The card text is unchanged (no repeat count in
it), so a rebuild with `--repeat 1` gives the same card as before T30.

## 4. Errors

No new exceptions. A repeat that cannot start the program (`RunOnce` False) counts as a
differing run.
