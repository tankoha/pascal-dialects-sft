#!/bin/bash
# Tests of the generator families (T29) and the retrieval few-shot (T26): bb, clojure.test, no network.
# Scratch directories go to work/tmp.gen-family.*, work/tmp.gen-fewshot.* and data/mistral/runs/t26-test-* (git-ignored).
set -euo pipefail
cd "$(dirname "$0")/../.."
bb tests/gen/family_test.bb
bb tests/gen/fewshot_test.bb
