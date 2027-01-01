# FIRST (referee A, pull request 316), written 06:02 UTC 2027-01-01 from the record text and the claim only

**What the record's third paragraph of C4.37 §3 says.** Sample: t = (j + ξ)/N, j integer, t in I = [1/2, 3/4);
E_t the uniform mean over those j. R_* = b^r, β = R_*/N, P(t) = (t², t³), z(t) = R_*P(t) mod 1. G(t): complex,
|G| ≤ 1, depending only on the first r digits of t² and t³ (i.e. on ⌊R_* t²⌋, ⌊R_* t³⌋, floors at terminating
expansions). F: the smoothed f, ‖F‖∞ ≤ 2, ‖∇F‖∞ ≪ D, D = ⌈b^(m+γi)⌉. H = ⌊b^(−γi)/β⌋ ≫ b^(4γi).
Sentences, in order:
1. "Average the grid expression after translating j by h = 0, …, H − 1, with end loss O(H/N)": E_t G F(z(t)) is
   compared with H^(−1) Σ_h E_t G(t + h/N) F(z(t + h/N)); the translated sample differs from the original by at
   most h points at each end, so the change is O(H/#W) = O(H/N) with |GF| ≤ 2.
2. "G is unchanged except at a set of probability O(b^(−γi)), because the change in R_*P(t) has each coordinate
   bounded by 4b^(−γi) and §2.4 applies": for s = h/N ≤ H/N, R_*s ≤ Hβ ≤ b^(−γi), and d/dt of R_*t² and R_*t³ is at
   most 2·(3/4) and 3·(3/4)² < 2 times R_*; so each coordinate moves by at most ~2b^(−γi) (4b^(−γi) is generous);
   the floor can only change when a coordinate of z(t) is within that distance of an integer (below it), whose
   probability is O(b^(−γi)) by §2.4's last sentence ("distance ≤ 4b^(−γi) to an integer", "exact boundary hits").
3. "At endpoints one can extend the digit tests by their definitions over the slightly larger interval": the
   translated t + h/N may leave I; G is defined there by the same digits.
4. Taylor: z(t + h/N) = z(t) + hβP′(t) + O(R_*(H/N)²) mod 1, effect on F O(D b^(−2γi)/R_*) (using
   R_*(H/N)² = (Hβ)²/R_* ≤ b^(−2γi)/R_*).
5. "it remains to bound E_t G(t) A(t, z(t)), A(t, z) = H^(−1) Σ_{h<H} F(z + hβP′(t))".
Quantifiers: every such G, f (through F), ξ, N ≥ b^((1−c+6γ)d), b large; implied constants depend on c, γ only.
Total error: O(H/N + b^(−γi) + D b^(−2γi)/R_*), all ≪ b^(−γi/2) as (5) needs.

**What a finite Lean statement must contain** to do that work: (i) the same sample (window of j with t_j in
[1/2, 3/4), half-open, any real ξ), its uniform mean; (ii) a multiplier U of the pair of floors ⌊R t²⌋, ⌊R t³⌋,
bounded by one on the sample (no hypothesis outside the window, or a stated one); (iii) the difference of
E U(d(t_j)) F(Z(t_j)) and E U(d(t_j)) A(t_j, Z(t_j)) with A exactly the record's A (same β = R/N, P′ = (2t, 3t²),
h from 0 to H − 1, normalised by H), bounded by an explicit end loss ~H/#W, a Taylor term ~D R (H/N)², and a
strip probability whose bound is exactly an already-recorded statement (C4.82 `coarse`: which width, which
scale); (iv) at the record's parameters, a bound O(b^(−γi)) with the constant explicit.
Note: the record's route moves G too (G(t + h/N)) and then says G is unchanged; a Lean route may keep G at t in
both terms (a different but equivalent bookkeeping: the strip charge then appears in the comparison of
G(t+h/N) with G(t), or, if U is read at the original t throughout, as the charge for F-values only on bad points);
I must check whichever is stated is a valid replacement of the chain of sentences 1 to 5.

**What would refute it**: a point where ⌊R P(t + s)⌋ ≠ ⌊R P(t)⌋ while no coordinate of Z(t) is within 4ε of an
integer (displacement larger than 4ε, e.g. for t near 3/4 or s near 1/4); an end loss larger than 4h/#W for
h > #W; Taylor remainders not bounded by the stated sum; an interchange that does not give A (order of h, sign).

**Small exact cases**: end loss for sequences with values ±2 on tiny intervals (n = 0, 1, h > n); displacement
extremes at t = 3/4, s = 1/4, Rs = ε in exact rationals; remainders R s², R s²(3t + s) exactly; the notes'
R = 5, t = 63/100, s = 1/100 floor change; constants 32, 40π, 36π² from 4H/#W ≤ 32ε (#W ≥ N/8), 40πDR(H/N)² ≤
40πε² (D ≤ R), 4·9π²ε.

**Where a proof of this shape is weakest**: (a) the strip hypothesis: whether C4.82 `coarse` bounds exactly the
event used (closed strips at width 4ε around integers, both coordinates, the same window and normalisation);
(b) the multiplier on translated indices outside the window (the record's sentence 3); (c) the wrap mod 1 in the
Taylor step; (d) whether the Lean difference is the record's "G unchanged" step or something that sidesteps it
(then what the statement is worth as a replacement of sentences 1 to 5).
