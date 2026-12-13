#!/usr/bin/env bash
# :coverage-cmd of this project (run from the project root by sdlc.bb).
# Builds every tests/ut/*_test.pas with line information, runs each under
# kcov (lines of src/ only), merges the runs and writes coverage/lcov.info.
# Test failures do not stop the measurement; they are recorded in
# test-results/ut.md. A build failure exits non-zero.
# --skip-solibs: only the statically linked units of src/ are measured.
# -B: rebuild every unit with line info; a stray .ppu next to a source
# (compiled without -gl) would otherwise drop that unit from the coverage.
# Plain Assert(...) in a test is refused: System.Assert does nothing
# without -Sa, so such a check never fails; use AssertTrue and the like.
set -euo pipefail
shopt -s nullglob
proj=$(pwd)
work=$proj/work/ut
rm -rf "$work" coverage
mkdir -p "$work/units" "$work/bin" "$work/kcov" coverage
runs=()
if grep -nEi '(^|[^a-z0-9_.])assert[[:space:]]*\(' tests/ut/*.pas; then
  echo "tests/ut: plain Assert(...) above does nothing without -Sa; use AssertTrue(msg, cond) etc."
  exit 1
fi
for t in tests/ut/*_test.pas; do
  name=$(basename "$t" .pas)
  fpc -B -Mobjfpc -Sh -gl -gw -O- -vew -l- -Fu"$proj/src" -Fu"$proj/tests/ut" \
    -FU"$work/units" "$t" -o"$work/bin/$name" \
    > "$work/$name.build.log" 2>&1 || { cat "$work/$name.build.log"; exit 1; }
  kcov --skip-solibs --include-path="$proj/src" "$work/kcov/$name" "$work/bin/$name" --all --format=plain \
    > "$work/$name.run.log" 2>&1 || echo "$name: tests failed (see work/ut/$name.run.log)"
  runs+=("$work/kcov/$name")
done
[ ${#runs[@]} -gt 0 ] || { echo "no tests/ut/*_test.pas"; exit 1; }
kcov --merge "$work/kcov/merged" "${runs[@]}" > /dev/null
bb "$proj/.sdlc/cobertura2lcov.bb" "$work/kcov/merged/kcov-merged/cobertura.xml" > coverage/lcov.info
