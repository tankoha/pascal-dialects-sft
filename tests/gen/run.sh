#!/bin/bash
# Tests of the generator families (T29): bb, clojure.test, no network.
# Scratch directories go to work/tmp.gen-family.* (git-ignored).
set -euo pipefail
cd "$(dirname "$0")/../.."
bb tests/gen/family_test.bb
