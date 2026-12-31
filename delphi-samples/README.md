# Delphi samples for a check with a real compiler

Japanese version: [README_jp.md](README_jp.md). The tally is in Japanese: [TALLY_jp.md](TALLY_jp.md).

Delphi programs written by devstral, collected to be compiled with a real Delphi.
They were checked only approximately, with Free Pascal 3.3.1 (Unleashed fork), so an
accepted program may still fail in Delphi. Snapshot of 2026-12-31 16:25 JST; the main run was still going.

- `accepted/`: 368 programs that passed the check
- `hold/<label>/`: 265 programs that did not compile, by label (A 180, B 50, C 15, D 8, Q unsure 12)
- `index.tsv`: list of all programs

One folder per program: `main.dpr` (named `main.pas` in the check, same content and line numbers),
its units, `expected.txt` and `stdin.txt` if there are any, `error.log` (hold only), `meta.json`.

IDs start with the run: `p1`-`p4` pilots, `s2` main run, `cs` `devstral-self`, `cf` `devstral-fixed`,
`cx` `devstral-fixed-ex`. The suffix `-a0` marks a failed attempt of a job that was accepted later.

**Programs `cf-*` and `cx-*` must never become training data:** Claude wrote their task texts.
Their `meta.json` has `"never_training": true`.

Sources and texts are checked out with CRLF (`.gitattributes`). 11 source files hold non-ASCII
characters in UTF-8 without a BOM.
