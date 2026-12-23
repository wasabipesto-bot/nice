# Round 6 design notes (running)

Started 2026-12-23 15:25 UTC (date -u). Designer alone.

## Read
- TOOLS/IVORY-RULES.md, BRIEF-LEG.md rules: done
- conj12s/README.md full; AUDIT-INT10.md §§0-8 full
- DESIGN-ROUND5.md full
- progression-grid PROOF.md (C12.69) FULL; nonunit-box PROOF.md FULL; spaced-lifts §§1,2,5,6,7,8 full, §§3,4 not;
  XII15 §§2–5, §8 (Lemma G, H, Prop 2) full; §§6–7 part; divisor-ranks §5.3 full, §1 statement only via Ranks.lean;
  unit-list PROOF.md full (§1 start..§7); phase-box, heavy-seven: headings + statements only;
  contrib-checks/pr102 CHECK-A full, CHECK-B §§ items 1,4,5 full; DESIGN-LAYER-I.md §§0,2–4 full.
- TARGET chosen: c12_69 (reasons in DESIGN-ROUND6.md Part 1).
- eventeo dir ~/research/f12s-design6 (copy of f12s-audit10/build, 140 oleans; compile.sh from f12s-layeri).
- 15:33 R6Probe (Mathlib #checks) exit 1: 3 names absent (expected negatives), rest present.
- 15:36 R6Defs exit 0 (16 sorry); 15:40 R6Layer exit 0; 15:43 R6Ledger exit 0.
- 15:47 R6Defs (T5 changed to signed n), R6Layer, R6Ledger recompiled exit 0 (16/18/8 sorry decls); R6Reuse exit 0
  after removing Lumen.FiniteSquare.lemmaC (absent); R6Probe exit 0 after removing three absent names.
- sha256 (first 16): R6Defs 5c50d0352c8ada7b, R6Layer 0717f829837dbb35, R6Ledger 6a48d03623638e03,
  R6Probe ccb94ce38a9e0d92, R6Reuse f26657a2390852d3.
- DESIGN-ROUND6.md written; finished 15:53 UTC (date -u). Nothing of mine running on eventeo or ivory.
- If continuing: next step is leg 1/2 of Part 4; open items: Leaf.check and Cover are sorry-defs (format is leg 13's).
