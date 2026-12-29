# Detailed design — programs that read standard input (T31)

Based on `docs/external-design/T31-external.md` and `docs/system-flow/T31-system.md`. The program
flow is `docs/program-flow/T31-stdin-flow.md`.

## 1. Module structure

| Source file | T31 change |
|---|---|
| `src/DialectVerify.pas` | exported `StdinPathFor`, `RunLimitedInput`; internal `FeedInput`, `RunFed` (the body of `RunLimitedEnv`); `VerifyFile` reads `<name>.stdin` |
| `src/DatasetFilter.pas` | `TRawRecord.Stdin`, `HasStdin`; `ParseRecord` |
| `src/DatasetCli.pas` | `VerifyRecord` writes `main.stdin` |
| all other `src/` files | unchanged |

## 2. `DialectVerify`

### 2.1 `StdinPathFor(ASrcName)`

`ExpectedPathFor` with the extension `.stdin`. `UT-DialectVerify-452`.

### 2.2 `RunFed`, `RunLimitedEnv`, `RunLimitedInput`, `FeedInput`

`RunFed(…, AInput, AFeed, …)` is the former `RunLimitedEnv`; `RunLimitedEnv` calls it with `AFeed`
False (the pipe stays open and empty, as before), `RunLimitedInput` with True.

With `AFeed`: after the start the write end is made non-blocking; at the head of each round of
the polling loop `FeedInput` writes what the pipe takes. All written, or the reader gone: the
write end is closed, so the program sees the end of its input. A program that does not read
cannot block the verifier.

`FeedInput(AHandle, AText, ADone)`: the count written so far, or -1 when done. An error other than
`EAGAIN` (`EPIPE`) means done. `SIGPIPE` is ignored during the call only and restored, because
a child started later inherits an ignored signal. `UT-DialectVerify-453..455`.

### 2.3 `VerifyFile`

`Feed := ReadTextFile(StdinPathFor(ASrcName), InText)`; `RunOnce` calls `RunFed` with both, for the FPC
dialects and Oxygene. `UT-DialectVerify-456..460`.

## 3. `DatasetFilter`, `DatasetCli`

`HasStdin` is True when the field is present, else `Stdin` is `''`; a value that is no string:
`schema: stdin`, checked after `expected_stdout`. `VerifyRecord` writes `main.stdin` when `HasStdin`,
also for an empty text. `UT-DatasetFilter-011`, `UT-DatasetCli-120`.
