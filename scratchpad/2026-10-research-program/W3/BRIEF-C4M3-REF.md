# Brief for the referee of `W3/C4-M3.md` (conjecture 4, e = 0: Proposition R, Lemmas R and W, Theorem KP, and Theorem MP: the size bound for every (W\*) rectangle at prime-power bases)

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
You refereed `W3/C4-M.md` and `W3/C4-M2.md`; `W3/C4-M3.md` is the same author's third leg. **It claims a theorem
(Theorem MP); nothing of it is recorded before your verdict.** Your report: `W3/C4-M3-REFEREE.md`; your files:
`W3/c4m3-ref/` (names fixed). You edit nothing else. Rules, coverage statement and hand-back exactly as in
`W3/BRIEF-C4M-REF.md` (M4 folder `~/claude/w3-c4m-ref/`, at most two processes; record the PIDs of everything
you start, at the start; a computation over a few seconds runs on the M4, not on ivory). The author's job
`runC` may still run on the M4 in its own folder: never touched.

## What is claimed (the report is the authority; read it whole)

- **Proposition R [P]:** let C₀ ≥ 6 and suppose every hard triple has max over c of kub(c) ≤ C₀·D. Then every
  triple has |Y(triple)| ≤ C₀·D, and every (W\*) rectangle at e = 0 has |X||Y| < 2|Y| + 2C₀·b^s. (Your own
  item 3 of the last report; the author's proof is to be checked as written. It cites Theorem NB1 of
  `W3/C4-M2.md` for the non-hard triples: **your defect 1 there (the clause for g < P is false; the true bound
  is 2(P − 1) + g < 6D) is not yet repaired in the text. Check that Proposition R and everything after it use
  only what is true.**)
- **For b = p^k [P]:** Lemma R (u·w(w + c′) ≡ r (mod p^E), u a unit, p | c′: at most 2 unit solutions w for odd
  p; at most 4 for p = 2 provided 4 | c′ or E ≤ 2; without the proviso false, 64 solutions at E = 12); Lemma W
  (if t + m < 2γ then V/p^(t+m) ≤ p^(m+q)/P ≤ h); **Theorem KP:** for every shape with g ≥ P and every c,
  kub(c) ≤ √(3h) + 2ρ·(p²/(p² − 1))·h + ρ·p/(p − 1), ρ = 4 for p = 2 and 2 for odd p; hence kub ≤ C₀·D with
  C₀ = 20.41 (p = 2), 9.24 (p = 3), 8.41 (p ≥ 5); **Theorem MP:** for b = p^k and e = 0, pinned or virtual,
  every (W\*) rectangle, with or without a carry, has |X||Y| < 2|Y| + 2C₀·b^s, below 42.82·b^s (p = 2),
  20.48·b^s (p = 3), 18.82·b^s (p ≥ 5).
- The author's own cautions: **Theorem MP was not tested directly on rectangles**; the p = 2 proviso of Lemma
  R was added after a failed test, "and holds wherever the lemma is used"; composite b is not claimed (two
  losses named: 2^ω(g), and (αβP)_b/P in Lemma W).

## What you do (the slow reading; no deadline)

1. Every [P] statement step by step, with your verdict and the sentence the record may state. Attend to:
   - Lemma R at p = 2 and p = 3 (is the proviso really satisfied at EVERY use in Theorem KP: check each use,
     with the values of c′ and E there), at E = 1, 2, and when r is not a unit.
   - Theorem KP: the split of z by valuation (z = 0; valuations at and above γ; the top term √(3h); every
     geometric sum and where p²/(p² − 1) and p/(p − 1) come from); p | 3h and p ∤ 3h; p = 3 with the factor 3
     in 3h; k ≥ 2 (b a proper prime power: is g always a power of p, and is the argument in terms of p or of
     b); the passage from the bound in h to C₀·D with the three numerical constants.
   - Theorem MP: exactly which earlier statements it uses, of which report, and that each is proved as used;
     the range "pinned or virtual"; whether "|X| ≥ 2, |Y| ≥ 2" or other side conditions are needed; whether
     the constant is right when |Y| is close to b^s.
2. Your own programs from the pinned definitions:
   - **Theorem MP directly on rectangles:** the largest |X||Y|/b^s over all (W\*) rectangles at prime-power
     parameter sets with e = 0 that your exhaustive search reaches (b = 2, 3, 4, 5, 7, 8, 9, 16, 25, 27, … at
     the largest s feasible), against the three constants, and how far below them the data stays.
   - Lemma R exhaustively at small p^E including p = 2 with and without the proviso; Theorem KP on every
     shape, h and c at parameter sets of your choice, with kub recounted by brute force from Lemma K's
     definition; one mutation test per statement that fails in range.
3. One paragraph [J]: of the two losses the author names for composite b, which is real (seen in exact
   counts) and which is an artefact of the proof? Use exact kub values at composite b with several primes.
4. Not your task: proving the composite case; e = 1.
