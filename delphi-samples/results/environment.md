# Environment

- Delphi: BDS 37.0, bds.exe 37.0.60542.8024, CompilerVersion 37.0, RTLVersion 37.0
- Edition: Community Edition (bds.exe: Personal, registry: Starter)
- Compiler: dcc32 (Win32), Release, called by the IDE: `bds.exe -b main.dproj`.
  This edition refuses dcc32/dcc64 on the command line
  ("This version of the product does not support command line compiling.").
- Main options: `--codepage:65001 -B -Q -CC -NSSystem;System.Win;Winapi`.
  The IDE also passes its own library paths and default unit aliases.
- Run: stdin.txt if present, otherwise empty input; stopped after 10 seconds.
- Output is read as UTF-8, or as code page 932 when it is not valid UTF-8.
  Delphi writes redirected output in the system code page, so characters outside it are lost.
- `run` is `run-error` when the exit code is not 0, and `skipped` when compile failed.
- OS: Windows 10.0.26300.0
- Last run: 2027-01-02
