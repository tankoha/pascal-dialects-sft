# Cases — devstral's repair hints for objfpc (`data/mistral/family.edn`)

2026-12-24, with the 15 hints (user: "入れて試行 2"), after the pilots of
2026-12-10 (tch-fpc, 9/20) and `data/mistral/runs/objfpc-pilot` (7/20). The
first matching pattern wins, so the cases fix which hint a message gets. The
messages are those FPC 3.2.2 gave for the wrong forms. Run:
`bash tests/gen/run.sh`.

| Case ID | Title | Target | Input (short) | Expected result | Notes |
|---|---|---|---|---|---|
| GEN-OBJ-001 | Each message gets its hint | hints (family.bb) | one or more compiler messages for each of the 15 patterns | the hint chosen contains the text of the case | also `"IMPLEMENTATION" expected but "END"` (class closed early) against `... but "BEGIN"` (unit layout) |
| GEN-OBJ-002 | No hint where none fits | hints (family.bb) | `Duplicate identifier "TList$1$crc..."`, `Identifier not found "TRandom"` | no hint | the first is explained in dialects.md |
| GEN-OBJ-003 | Other dialects unchanged | hints (family.bb) | `"=" expected but "<" found` for `unleashed` | no hint | the `generic` keyword would be wrong there |
