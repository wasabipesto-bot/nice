# FIRST (referee B, pull request 358), written before reading any proof of the contribution

Read so far: C4.38 §2 (full-heads NOTES lines 79-278), the assignments' reading of 358, and the first 30 lines
of the contribution's NOTES (the objects only). Nothing of the Lean proofs, `check.py` or `reproduce.sh`.

## What the record asks for (C4.38 §2.2, first paragraph, with §2.1's definitions)

Split I = [1/2, 199/200) at 2/3. Piece 1: t in [1/2, 2/3), fast F = t^2, slow S = t^3. Piece 2: t in
[2/3, 199/200), F = t^3, S = t^2. In fast units x = bF the slow coordinate is G(x) = b(x/b)^q, q = 3/2 on piece 1,
q = 2/3 on piece 2, and the slope a = G'(x) = q(x/b)^(q-1) = min(3t/2, 2/(3t)).
My own slope ranges: piece 1, a = 3t/2 runs over [3/4, 1]; piece 2, a = 2/(3t) runs over [400/597, 1]
(400/597 = 0.67002 > 2/3). **At the split the slope is 1 on BOTH sides**; 2/3 is never attained. (The
assignments' sentence "exactly 1 on one side and 2/3 on the other" is not what I derive.)

Level-1 cells: positive-length intersections of a fast unit [k, k+1) (in x) with a slow unit. A cell is long if
its fast span is at least d(a(t_J)), t_J its left end, d(a) = (3/10)(1 + 1/a) + 1/100 = 0.31 + 0.30/a. Since
d > 1/2 a fast unit holds at most one long cell, so "long cells" = "fast units with a long cell".

Sentence to formalise: dropping the O(1) cells at the outer ends and at the split, #long / b tends to
∫_I F' p_a dt = (2/5)ΔF + (19/50)ΔS, p_a = 2/5 + (19/50)a; the record bounds it below by
(19/50)([t^2]_I + [t^3]_I) > 0.608. Only the LOWER bound is used later (§2.2 continues with the forbidden set).

My exact value (`coef.py`, `coef.out`): ΔF = 190776173/216000000, ΔS = 774227/1080000,
(2/5)ΔF + (19/50)ΔS = 337879303/540000000 = 0.625702..., equal to the contribution's coefficient; the record's
cruder (19/50)(...) = 243215181/400000000 = 0.60804 (> 0.608 holds).

## My own derivation of a finite form

With 356's `count` as given (per piece: |#Long − Σ_{i<n} p(a(A+i))| ≤ 50b/K + 64 under K ≥ 1,
b ≥ (700K^8)^2, b/8 ≤ A, A + n ≤ b, slope in [2/3, 1] on [A, A+n]):
- A = ⌈bu⌉, B = ⌊bv⌋, n = B − A. Hypotheses: A ≥ b/4 ≥ b/8 resp. A ≥ 8b/27 ≥ b/8; B ≤ 4b/9 resp.
  B ≤ (199/200)^3 b ≤ b; slope at x in [bu, bv] lies in [3/4, 1] resp. [400/597, 1]. Must be checked for REAL x
  in [A, B] (B − A may be 0 or negative for tiny b; natural subtraction?).
- Σ_{i<n} p(a(A+i)) = (2/5)n + (19/50)Σ G'(A+i). Lower bound by G(B) − G(A) minus the Riemann error: q = 3/2,
  G' increasing, left sum ≤ integral, error ≤ G'(B) − G'(A) ≤ 1/4; q = 2/3, G' decreasing, left sum ≥ integral,
  no loss. (Alternatively, as the notes announce, by G(k+1) − G(k) ≤ G'(k) + sup|G''|/2.)
- n ≥ b(v − u) − 2 (two roundings, each < 1); G(B) − G(A) ≥ b(S(v) − S(u)) − 2 (slope ≤ 1).
- Per piece loss from rounding and Riemann ≤ (2/5)·2 + (19/50)·(2 + 1/4) < 2; two pieces < 4; plus 2·64 = 128:
  I expect #first + #second ≥ c·b − 100b/K − 132 with c = 337879303/540000000. The claimed 146 leaves room.
- K = 10000: 100/K = 1/100, c − 1/100 − 0.615 = 0.000702...; 146 is absorbed from b ≥ about 2.1·10^5, far below
  the threshold (700·10^32)^2 = 4.9·10^69 that 356 imposes.

## What would refute it; tests; weak points

- A slope outside [2/3, 1] anywhere on [A, A+n] (it is not: see above), or a hypothesis of `count` stated on a
  different interval (e.g. [A, A+n+1], or a strict slope bound < 1 which fails at the split).
- The Riemann-sum direction wrong on one piece; a natural subtraction B − A with B < A; ⌈·⌉/⌊·⌋ of a real.
- Double counting across the split: the last unit of piece 1 ends at x ≤ 4b/9, i.e. t ≤ 2/3, the first of
  piece 2 starts at t ≥ 2/3; cells half-open, so disjoint in t. But the end statement counts two finite sets of
  OFFSETS; disjointness in t is not needed for a sum of two cardinals, only for the later use (360).
- Exact tests: the coefficient; at small b (no content there, since 356 needs 4.9·10^69), the inner inequalities:
  the rounding bounds, the Riemann/telescoping inequality on both pieces at ends and ties (bu integral), and the
  direct count of units with a long cell against Σp(a) for moderate b (an empirical check of 356's error, which
  I take as given).
- Weakest places expected: the inward rounding cost (146) and whether the Lean sum is over the correct index
  range; real versus natural b and the cast of ⌈bu⌉; the final numeric step 0.615 (room only 0.0007b).
