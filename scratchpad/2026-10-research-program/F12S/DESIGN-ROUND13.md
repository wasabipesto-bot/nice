# Design of Lean round 13 (package `F12S/conj12s/`)

The package `F12S/conj12s/` is a Lean check of the ASSEMBLY of the written proof of conjecture 12 from named
hypotheses. It is NOT a Lean proof of conjecture 12. A round removes one hypothesis by proving it in Lean from its
written text; thirteen hypotheses remain after rounds 11 and 12 (integration claimed, under audit).

## State and next step

(Current state only; rewritten at every step. Last written 2026-12-24 12:33 UTC.)

- Started 2026-12-24 12:28 UTC. Read so far: `TOOLS/IVORY-RULES.md`, `F12S/BRIEF-DESIGN11.md`,
  `F12S/conj12s/F12S/Remaining18.lean` (the thirteen fields), the round-10 design's rates and field table,
  the round-12 audit's phase 2 (per-module times, the false K1, the twelve raised options), and IN FULL the three
  candidate texts `contrib/lumen/nine-bridge` (`c12_40`), `three-dyadic` (`c12_41`), `ternary-ends`
  (`c12_35`).
- Not yet done: Part 1 (the choice with numbers), the frozen statements, their tests, the sketch, the leg plan.
- Nothing compiled, nothing run, nothing of mine on eventeo; the hold file `~/research/keep-up.f12s-design13`
  does not exist yet.
- Next step: read XII5 Lemma 9, the contributed Lean files of the candidates, and the built sources of rounds 11
  and 12 for what a round-13 leg can import; then write Part 1.
