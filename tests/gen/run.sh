#!/bin/bash
# Tests of the generator families (T29), the retrieval few-shot (T26),
# rawpaco in the driver (T27), plan-more with features and topics
# (plan.cases.md) and the copy gate (copy.cases.md): bb, clojure.test, no
# network. With
# GEN_TEST_RAWPACO=<rawpaco binary> GEN-LINT-013 also runs the real one.
# Scratch: work/tmp.gen-family.*, work/tmp.gen-fewshot.*, work/tmp.gen-lint.*, work/tmp.gen-plan.*, work/tmp.gen-copy.*,
# data/mistral/runs/t26-test-*, data/mistral/runs/copy-test-*, data/mistral/runs/blocks-test-*, data/mistral/runs/fix-test-*,
# work/tmp.gen-abort.*, data/mistral/runs/abort-test-*, work/tmp.gen-oxygene.*, data/mistral/runs/oxygene-test-* (git-ignored).
# work/tmp.gen-blanks.* (blanks.cases.md, 2026-12-29).
# work/tmp.gen-input.* (input.cases.md, T31).
# GEN-OXY-003 needs work/bin/qlora_verify and flatpak (skipped without; about 1 min).
set -euo pipefail
cd "$(dirname "$0")/../.."
bb tests/gen/family_test.bb
bb tests/gen/fewshot_test.bb
bb tests/gen/lint_test.bb
bb tests/gen/plan_test.bb
bb tests/gen/copy_test.bb
bb tests/gen/blocks_test.bb
bb tests/gen/fix_test.bb
bb tests/gen/abort_test.bb
bb tests/gen/oxygene_test.bb
bb tests/gen/objfpc_test.bb
bb tests/gen/fpcdelphi_test.bb
bb tests/gen/blanks_test.bb
bb tests/gen/input_test.bb
