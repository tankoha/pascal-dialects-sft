#!/bin/bash
# Tests of the generator families (T29), the retrieval few-shot (T26) and
# rawpaco in the driver (T27): bb, clojure.test, no network. With
# GEN_TEST_RAWPACO=<rawpaco binary> GEN-LINT-013 also runs the real one.
# Scratch: work/tmp.gen-family.*, work/tmp.gen-fewshot.*, work/tmp.gen-lint.*,
# data/mistral/runs/t26-test-* (git-ignored).
set -euo pipefail
cd "$(dirname "$0")/../.."
bb tests/gen/family_test.bb
bb tests/gen/fewshot_test.bb
bb tests/gen/lint_test.bb
