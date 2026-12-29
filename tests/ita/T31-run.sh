#!/usr/bin/env bash
# T31 ITa: programs that read standard input (tests/ita/cases/T31-ita.cases.md).
# Results: work/ita/T31 (T31_RESULTS); the independent parts run at once.
set -euo pipefail
P=$(cd "$(dirname "$0")/../.." && pwd)
R=${T31_RESULTS:-$P/work/ita/T31}
BASE=d0a9309   # the last commit before T31
F=$P/tests/ita/T31/files
mkdir -p "$R/new" "$R/old/src"
git -C "$P" archive "$BASE" src | tar -x -C "$R/old"
build() {  # build UNITDIR SRCDIR PROGRAM
  fpc -B -Mobjfpc -Sh -O2 -vew -l- -Fu"$2" -FU"$1" "$2/$3.pas" -o"$1/$3" > "$R/build-$(basename "$1")-$3.log" 2>&1
}
mkdir -p "$R/new/v" "$R/new/d"
build "$R/new/v" "$P/src" qlora_verify & a=$!
build "$R/new/d" "$P/src" qlora_dataset & b=$!
build "$R/old" "$R/old/src" qlora_verify & c=$!
wait $a; wait $b; wait $c
V=$R/new/v/qlora_verify
w=$(mktemp -d); cd "$w"   # a working directory outside the project
# own copies: two filters that open one file at the same moment refuse each
# other (FPC's TFileStream locks it), which gave false no-expected lines
for k in new old; do mkdir -p $k; cp -r "$P/tests/ita/T30/files" $k/T30; cp -r "$P/tests/ita/T24/files" $k/T24; done
# one after the other: Oxygene build directories are named after the clock, so
# filters that build Oxygene at the same time can disturb each other
("$V" --leak-check "$F"/count-objfpc.pas "$F"/checked-fpcdelphi.pas "$F"/prompt-unleashed.pas "$F"/lines-oxygene.pas > "$R/fed.tsv" || true
 cd new; "$V" T30 T24 > "$R/reg-new.tsv" || true
 cd ../old; "$R/old/qlora_verify" T30 T24 > "$R/reg-old.tsv" || true) &
("$V" --timeout 3 "$F/unfed-unleashed.pas" > "$R/unfed.tsv" || true) &
(bb "$P/tests/ita/T31/mkraw.bb" "$F" > "$R/raw.jsonl"; mkdir -p d; cd d; "$R/new/d/qlora_dataset" --valid-percent 0 "$R/raw.jsonl" "$R/ds" > "$R/ds.txt" 2>&1) &
(T19_RESULTS=$R/t19 T19_UNITS=$R/t19-units bash "$P/tests/ita/T19-run.sh" > "$R/t19-run.txt" 2>&1 || true) &
(T20_RESULTS=$R/t20 T20_UNITS=$R/t20-units bash "$P/tests/ita/T20-run.sh" > "$R/t20-run.txt" 2>&1 || true) &
wait
cd "$P"; rm -rf "$w"
out() { local r=NG; [ "$2" -eq 0 ] && r=OK; printf 'ITa-T31-%s\t%s\t%s\t0\t%s\n' "$1" "$r" "$2" "$3"; }
{
  o=$(cut -f4 "$R/fed.tsv" | tr '\n' ' ')
  out 001 "$(( $(grep -c . "$R/fed.tsv") != 4 || $(cut -f4 "$R/fed.tsv" | grep -vc '^accepted$' || true) ))" "four programs with input: $o"
  o=$(cut -f4 "$R/unfed.tsv"); [ "$o" = timeout ] && n=0 || n=1
  out 002 "$n" "without its .stdin file: $o"
  out 003 "$(diff "$R/reg-old.tsv" "$R/reg-new.tsv" | grep -c '^[<>]' || true)" "T24 and T30 files, lines differing from the filter before T31 ($(grep -c . "$R/reg-old.tsv") lines)"
  [ "$(grep -c '"stdin"' "$R/ds/train.jsonl")" = 1 ] && [ "$(grep -c . "$R/ds/train.jsonl")" = 1 ] \
    && [ "$(grep -c 'verify: wrong-output' "$R/ds/rejects.jsonl")" = 1 ] && n=0 || n=1
  out 004 "$n" "qlora_dataset with stdin: $(head -1 "$R/ds.txt")"
  for t in 19 20; do
    s=$R/t$t/summary.tsv; [ -s "$s" ] && n=$(grep -c $'\tNG\t' "$s" || true) || n=99
    out "$([ $t = 19 ] && echo 005 || echo 006)" "$n" "the T$t ITa with this src/: NG cases ($(grep -c $'\tOK\t' "$s" || true) OK)"
  done
} > "$R/summary.tsv"
cat "$R/summary.tsv"
