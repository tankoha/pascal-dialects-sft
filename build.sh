#!/usr/bin/env bash
# Builds the programs of src/ (qlora_verify, qlora_dataset, qlora_eval) into
# work/bin/, from the repository root or anywhere else. Needs only fpc 3.2.2.
# A build failure prints the log and exits non-zero.
set -euo pipefail
proj=$(cd "$(dirname "$0")" && pwd)
out=$proj/work/bin
mkdir -p "$out/units"
for p in qlora_verify qlora_dataset qlora_eval; do
  fpc -B -Mobjfpc -Sh -O2 -vew -l- -Fu"$proj/src" -FU"$out/units" \
    "$proj/src/$p.pas" -o"$out/$p" > "$out/$p.build.log" 2>&1 \
    || { cat "$out/$p.build.log"; exit 1; }
  echo "built $out/$p"
done
