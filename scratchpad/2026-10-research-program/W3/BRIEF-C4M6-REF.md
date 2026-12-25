# Brief for the referee of `W3/C4-M6.md` (conjecture 4, e = 1: the repairs of `W3/C4-M5.md`, the extremal family, Proposition RN, Lemma VS, Corollary KR, the conditional Theorem C2, the statement (RUN))

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
**Your report: `W3/C4-M6-REFEREE.md`; your files: `W3/c4m6-ref/`** (names fixed). You edit nothing else. Rules,
coverage statement and hand-back exactly as in `W3/BRIEF-C4M-REF.md` (M4 folder `~/claude/w3-c4m-ref/`, at most
two processes; every PID recorded at the start, children included; one look at a run when it is due; no
computation on ivory).

## What is claimed (the report is the authority; read it whole)

- **Repairs in `W3/C4-M5.md`** (six dated notes, your defects 1 and 2, and two notes that withdraw "rectangles
  meeting four or more classes are small": the author's finished pinned run has 736 × 2 at pinned b = 24,
  e = 1, s = 2, X = 576 + 18·[0, 736), four classes modulo 24, ratio 0.886 to b^(s+1/3)).
- **[P]:** LB0 (kub(0) ≥ ⌈√(V/(3h))⌉, any shape); LB2 (g even, 4 | 3h: kub(g/gcd(g, 3h) − 1) ≥ 2⌈√(V/(3h))⌉ − 1); the
  order lower bound at b = p^a; Proposition RN (kub(c) ≤ #big + 2 + R(c)·(2√(2V/(3h)) + 2), #big ≤ 3 + (12hg)^(1/3),
  R(c) the number of runs of small consecutive triples, any base); Lemma VS (b = p^a: √(V/(3h)) ≤
  6^(1/4)·b^(3/4)·B^(−1/4)·D_t; (12hg)^(1/3) ≤ 72^(1/3)·b^(1/3)·D_t at every base); Corollary KR; **Theorem C2,
  conditional on (RUN)** (b = p^a, e = 1, s ≥ 2, X in one class: |X||Y| < 2|Y| + 2(5 + 2R₀ + (4.17 + 4.43R₀)·b^(1/3))·b^s).
- **[C]:** exact maxima of kub on progressions with h = p^m at 48 sets; the true order of max kub/D_t at prime
  powers is b^((3−s)/4) "up to a parity factor" (b^(1/2) at s = 1, b^(1/4) at s = 2, bounded from s = 3); R(c) ≤ 1 in
  19 sets. **(RUN)**, open: an absolute R₀ with at most R₀ runs in Z(c) for every class shape and every c at
  prime powers.

## What you do

1. Confirm each of the six notes at its place and that nothing else of the refereed text of `W3/C4-M5.md`
   changed (you have no saved copy: say how you checked). **Recompute the pinned b = 24 rectangle from the
   pinned definitions:** 736 × 2 with X = 576 + 18·[0, 736): is it a (W\*) rectangle, which Y, does it contain
   a carry, how many classes modulo 24 and modulo each prime of 24, and is it the largest at pinned b = 24?
2. Every [P] statement step by step, with verdict and the sentence the record may state. Attend to: in RN,
   "a quadratic with leading coefficient 3h is fixed by two points" and whether all points of a run lie on
   ONE real quadratic (overlapping small triples), the count of isolated points, the two-interval case, and
   whether Lemma Z of `W3/C4-M4.md` may be used at e = 1 for class shapes exactly as stated there (V ≤ g/2?);
   in VS the inequality g ≤ 3·b·h²·P and the case p | 3; in the order lower bound the exact statement and its
   range; in C2 the use of C1 after the repair, the hypothesis s ≥ 2, and what the theorem says at s = 1.
3. **Your fit of the last report (exponent about 0.33 along 2^k and 3^k) against the author's order
   b^((3−s)/4):** at which s was your fit made, and which is right? Recount where needed.
4. **(RUN), exact data, your own program:** R(c) for every class shape and every c at as many prime-power
   sets as an exact count reaches, and at composite bases: the largest R(c) anywhere. **A shape with
   R(c) ≥ 2 at a prime power, or R(c) growing at composite bases, would be a finding: report it first.**
5. Not your task: proving (RUN) or (CL).
