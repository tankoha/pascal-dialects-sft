# Program flow — repeated runs of concurrent programs (T30)

Control flow of the T30 additions to `DialectVerify` and `DatasetCli`. Details:
`docs/detailed-design/T30-detailed.md`. Unchanged flows: `T06-DialectVerify-flow.md`,
`T22-oxygene-flow.md`, `T24-leakcheck-flow.md`, `T25-pin-flow.md`, `T19-qlora_dataset-flow.md`.

## `IsConcurrentSource` flow

```mermaid
flowchart TD
    A([IsConcurrentSource AText]) --> L[T := LowerCase AText]
    L --> W[tab, LF, CR → blank; runs of blanks → one blank]
    W --> M{T contains for parallel, async, await,<br/>lock&#40;, lock &#40;, tthread or beginthread?}
    M -->|yes| Y([True])
    M -->|no| N([False])
```

`UT-DialectVerify-441`.

## `VerifyFile` run part (eight arguments)

```mermaid
flowchart TD
    B[build ok, no expect-error] --> H{FPC dialect?}
    H -->|yes| E[LogPath; HeapEnv := HEAPTRC=log=... when leak check]
    H -->|Oxygene| P[PinRuntimeConfig]
    E --> R1[Ran := RunOnce]
    P --> R1
    R1 --> T{Ran and timed out?}
    T -->|yes| TO([timeout])
    T -->|no| C{Ran and Code ≠ 0?}
    C -->|yes| RE([run-error])
    C -->|no| X{Ran?}
    X -->|no| SK([skipped could not start])
    X -->|yes| Q{expected file read and equal to RunOut?}
    Q -->|no, file read| WO([wrong-output])
    Q -->|no file| NE([no-expected])
    Q -->|yes| AC[Outcome := accepted; with leak check: LeakVerdict]
    AC --> K0[K := 2]
    K0 --> LP{Outcome = accepted and K ≤ ARepeat?}
    LP -->|no| Done([Outcome as it is])
    LP -->|yes| R2[RunOnce]
    R2 --> D{started, in time, Code = 0<br/>and RunOut = ExpText?}
    D -->|yes| INC[K := K + 1] --> LP
    D -->|no| FL[Outcome := flaky-output; Detail := K/ARepeat] --> INC
```

`UT-DialectVerify-442..447`.

## `VerifyMain` per file

```mermaid
flowchart TD
    F([file]) --> RD[ReadTextFile → Src]
    RD --> CS{IsConcurrentSource Src?}
    CS -->|yes| V8[VerifyFile ..., Leak, Rep, OK]
    CS -->|no| V7[VerifyFile ..., Leak, OK — one run]
```

`--repeat N`: `1 <= N <= 1000` else usage (exit 2); default `K_DEFAULT_REPEAT`.
`UT-DialectVerify-449..451`.

## `DatasetCli.VerifyRecord` (with `ARepeat`)

```mermaid
flowchart TD
    A([VerifyRecord R, ADir, ATimeout, ARepeat]) --> W[write main.pas, unit files, main.expected]
    W --> R[Rep := 1]
    R --> B{any block IsConcurrentSource?}
    B -->|yes| RR[Rep := ARepeat] --> V
    B -->|no| V[VerifyFile main.pas, R.Dialect, ATimeout, AEnv, ADir/build, False, Rep]
    V --> OUT([True when accepted, class compiled-run or fpc-approx, no expect-error])
```

The five-argument form calls this one with `ARepeat` 1. `UT-DatasetCli-116`, `117`.
