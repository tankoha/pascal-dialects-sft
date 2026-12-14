#!/usr/bin/env bash
# ITa of T30: repeated runs of concurrent programs (--repeat N, flaky-output).
# Builds qlora_verify and qlora_dataset from src/, and qlora_verify as it was
# before T30 (src/ of commit d32c24f, from git). Runs, each from a fresh
# directory outside the project, with QLORA_* unset:
#   on tests/ita/T30/files (flaky: a marker, a counter file, another line on
#   run 2; stable: two TThread workers; seq: the flaky program without a
#   marker) the new filter with the default, with --repeat 5 and --repeat 1;
#   the old filter and the new one with --repeat 1 on tests/ita/T24/files and
#   T30/files, and with the default on T24/files (lines must be identical);
#   --help and three bad values of --repeat;
#   qlora_dataset on the planted records (tests/ita/T30/mkraw.bb) with the
#   default and with --repeat 1;
#   qlora_dataset on the 12 v1.2 records (11 train, 1 valid) whose output varied
#   (tch-fpc DESIGN 8.21), default: the count of flaky-output rejects is
#   reported, it is not an oracle (the races are not deterministic);
# then the T19 and T20 ITa with the same src/. Writes
#   work/ita/T30/summary.tsv: case, OK|NG, value, limit, note
# (OK when value <= limit), then the exit codes. Takes a few minutes.
set -euo pipefail
P=$(cd "$(dirname "$0")/../.." && pwd)
unset QLORA_FPC QLORA_FPC_UNLEASHED QLORA_MODEL || true
export HIP_VISIBLE_DEVICES=-1 ROCR_VISIBLE_DEVICES=-1
BASE=d32c24f
F=$P/tests/ita/T30/files
F24=$P/tests/ita/T24/files
R=$P/work/ita/T30
U=$P/work/bin/T30
rm -rf "$R" "$U"
mkdir -p "$R" "$U/new" "$U/old/src"
for f in $(git -C "$P" ls-tree --name-only "$BASE" -- src/ | sed 's|^.*/||'); do
  git -C "$P" show "$BASE:src/$f" > "$U/old/src/$f"
done
build() {  # build UNITDIR SRCDIR PROGRAM
  fpc -B -Mobjfpc -Sh -O2 -vew -l- -Fu"$2" -FU"$1" "$2/$3.pas" -o"$1/$3" > "$R/build-$(basename "$1")-$3.log" 2>&1 \
    || { echo "build failed: $R/build-$(basename "$1")-$3.log" >&2; exit 1; }
}
build "$U/old" "$U/old/src" qlora_verify
build "$U/new" "$P/src" qlora_verify
build "$U/new" "$P/src" qlora_dataset
: > "$R/errors.txt"
codes=""
run() {  # run OUTFILE BINARY ARGS... ; prints the exit code
  local out=$1 bin=$2 w rc=0
  shift 2
  w=$(mktemp -d)
  (cd "$w" && "$bin" "$@") > "$out" 2>> "$R/errors.txt" || rc=$?
  rm -rf "$w"
  echo "$rc"
}
V=$U/new/qlora_verify
rc=$(run "$R/def.tsv" "$V" "$F"); codes="$codes def $rc"
rc=$(run "$R/rep5.tsv" "$V" --repeat 5 "$F"); codes="$codes rep5 $rc"
rc=$(run "$R/rep1.tsv" "$V" --repeat 1 "$F"); codes="$codes rep1 $rc"
rc=$(run "$R/old30.tsv" "$U/old/qlora_verify" "$F"); codes="$codes old30 $rc"
rc=$(run "$R/old24.tsv" "$U/old/qlora_verify" "$F24"); codes="$codes old24 $rc"
rc=$(run "$R/rep1-24.tsv" "$V" --repeat 1 "$F24"); codes="$codes rep1-24 $rc"
rc=$(run "$R/def24.tsv" "$V" "$F24"); codes="$codes def24 $rc"
rc=$(run "$R/help.txt" "$V" --help); help=$rc; codes="$codes help $rc"
bad=0
for v in 0 1001 x; do
  rc=$(run "$R/bad-$v.txt" "$V" --repeat "$v" "$F"); codes="$codes bad$v $rc"
  [ "$rc" = 2 ] && grep -q '^usage: ' "$R/bad-$v.txt" || bad=$((bad + 1))
done
bb "$P/tests/ita/T30/mkraw.bb" "$F" > "$R/raw.jsonl"
rc=$(run "$R/ds-def.txt" "$U/new/qlora_dataset" "$R/raw.jsonl" "$R/ds-def"); codes="$codes ds-def $rc"
rc=$(run "$R/ds-rep1.txt" "$U/new/qlora_dataset" --repeat 1 "$R/raw.jsonl" "$R/ds-rep1"); codes="$codes ds-rep1 $rc"
ids=unleashed-00261,unleashed-00345,unleashed-00568,unleashed-01677,unleashed-00868,unleashed-00076,unleashed-00712,unleashed-00004,unleashed-00004-fix,unleashed-00784,unleashed-01203-fix,unleashed-01203
bb "$P/tests/ita/T30/pick.bb" "$ids" "$P/data/qwen/dataset-v1.2/train.jsonl" \
  "$P/data/qwen/dataset-v1.2/valid.jsonl" > "$R/raw12.jsonl"
rc=$(run "$R/ds12.txt" "$U/new/qlora_dataset" "$R/raw12.jsonl" "$R/ds12"); codes="$codes ds12 $rc"
rc=0
env T19_RESULTS="$R/t19" T19_UNITS="$R/t19-units" \
  bash "$P/tests/ita/T19-run.sh" > "$R/t19-run.txt" 2>> "$R/errors.txt" || rc=$?
codes="$codes t19 $rc"
rc=0
env T20_RESULTS="$R/t20" T20_UNITS="$R/t20-units" \
  bash "$P/tests/ita/T20-run.sh" > "$R/t20-run.txt" 2>> "$R/errors.txt" || rc=$?
codes="$codes t20 $rc"
bash "$P/tests/ita/T30/check.sh" "$R" "$help" "$bad" > "$R/summary.tsv"
printf 'exit codes:%s\n' "$codes" >> "$R/summary.tsv"
cat "$R/summary.tsv"
