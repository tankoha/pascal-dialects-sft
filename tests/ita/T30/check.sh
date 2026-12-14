#!/usr/bin/env bash
# T30 ITa cases from the outputs of T30-run.sh in RESULTS.
# Usage: check.sh RESULTS HELP_EXIT BAD_COUNT
# Prints: case TAB OK|NG TAB value TAB limit TAB note (OK when value <= limit).
set -euo pipefail
R=$1 help=$2 bad=$3
out() { local r=NG; [ "$2" -le "$3" ] && r=OK; printf 'ITa-T30-%s\t%s\t%s\t%s\t%s\n' "$1" "$r" "$2" "$3" "$4"; }
line() { grep -P "/$2\t" "$1" | cut -f4,5 | tr '\t' ' ' || true; }  # outcome and detail
mm() { [ "$1" = "$2" ] && echo 0 || echo 1; }
out 001 "$(mm "$(line "$R/def.tsv" flaky-objfpc.pas)" 'flaky-output 2/100')" 0 \
  "flaky (marker, other line on run 2), default: $(line "$R/def.tsv" flaky-objfpc.pas) (flaky-output 2/100 expected)"
out 002 "$(mm "$(line "$R/rep5.tsv" flaky-objfpc.pas)" 'flaky-output 2/5')" 0 \
  "flaky, --repeat 5: $(line "$R/rep5.tsv" flaky-objfpc.pas) (flaky-output 2/5 expected)"
n=0; for f in def rep5 rep1; do [ "$(line "$R/$f.tsv" stable-objfpc.pas)" = 'accepted ' ] || n=$((n + 1)); done
out 003 "$n" 0 "stable (two TThread workers), default, --repeat 5 and 1: runs not accepted (count)"
n=0; for f in def rep5 rep1; do [ "$(line "$R/$f.tsv" seq-objfpc.pas)" = 'accepted ' ] || n=$((n + 1)); done
out 004 "$n" 0 "seq (no marker, other line on run 2): runs not accepted (count; accepted = it ran once)"
n=$(diff <(cat "$R/old30.tsv" "$R/old24.tsv") <(cat "$R/rep1.tsv" "$R/rep1-24.tsv") | grep -c '^[<>]' || true)
out 005 "$n" 0 "--repeat 1: lines differing from the filter before T30 ($(cat "$R/old30.tsv" "$R/old24.tsv" | wc -l) lines, T30 and T24 files)"
n=$(diff "$R/old24.tsv" "$R/def24.tsv" | grep -c '^[<>]' || true)
out 006 "$n" 0 "default on the T24 files: lines differing from the filter before T30 ($(wc -l < "$R/old24.tsv") lines)"
n=$bad; grep -qF '[--repeat N]' "$R/help.txt" && [ "$help" = 0 ] || n=$((n + 1))
out 007 "$n" 0 "--help with [--repeat N] (exit $help) and --repeat 0, 1001, x refused with the usage line, exit 2 (count of faults)"
r=$(grep -o '"id":"[^"]*","reason":"[^"]*","detail":"[^"]*"' "$R/ds-def/rejects.jsonl" | tr '\n' ' ' || true)
mm1=$(mm "$r" '"id":"t30-flaky","reason":"verify: flaky-output","detail":"2/100" ')
out 008 "$mm1" 0 "qlora_dataset, default: rejects = $r; $(cat "$R/ds-def.txt")"
n=$(grep -c '"reason":"verify: ' "$R/ds-rep1/rejects.jsonl" || true)
out 009 "$n" 0 "qlora_dataset --repeat 1: verify rejects (count; t30-seq is a near-duplicate of t30-flaky once that is accepted: $(grep -o '"reason":"[^"]*"' "$R/ds-rep1/rejects.jsonl" | tr '\n' ' ')); $(cat "$R/ds-rep1.txt")"
k=$(grep -c '"reason":"verify: flaky-output"' "$R/ds12/rejects.jsonl" || true)
o=$(grep -o '"reason":"[^"]*"' "$R/ds12/rejects.jsonl" | grep -vc 'flaky-output' || true)
out 010 0 0 "the 12 v1.2 records, default: flaky-output $k of $(grep -c '' "$R/raw12.jsonl"), other rejects $o; $(cat "$R/ds12.txt") (reported, not an oracle)"
n=$(grep -c $'\tNG\t' "$R/t19/summary.tsv" || true)
out 011 "$n" 0 "the T19 ITa with this src/: NG cases"
n=$(grep -c $'\tNG\t' "$R/t20/summary.tsv" || true)
out 012 "$n" 0 "the T20 ITa with this src/: NG cases"
