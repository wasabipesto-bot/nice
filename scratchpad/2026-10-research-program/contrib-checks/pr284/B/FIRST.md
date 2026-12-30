# FIRST.md, referee B of pull request 284 (written before reading the contributed argument; 2026-12-30 18:00 UTC)

Read so far: `TRANSFER.md` §§1 to 2.3, C4.37, C4.72, C4.73 in `EXPERIMENTS.md`, and the summary of the end
statements in the assignment. Not yet read: `NOTES.md`, the Lean modules, `check.py`, the compile report.

## What §2.3 states at one frequency (record)

Grid: t_j = (j + ξ)/N, j integer, 0 ≤ ξ < 1, N > 0 real; I = [1/2, 3/4); the grid points in I are the sample space,
uniform. Partition: I cut into equal half-open intervals J of length w (§1: ⌈|I|·b^(m+3γi)⌉ of them, "of length w";
so w = 1/(4m) for an integer m, the last interval ending at 3/4, open there). Pr(J) = #(grid ∩ J)/#(grid ∩ I) (the
normalisation by the whole interval); S_J(k) = mean over grid ∩ J of e(k·z(t)) (the normalisation by the interval's
own count), z(t) = R_*(t², t³) mod 1, k = (u, v); so e(k·z(t)) = e(R_*(ut² + vt³)), 2π convention. The mean square of
(2) at one k is Σ_J Pr(J)|S_J(k)|².

Scales (§1, §2.3): Λ = R_*K, β = R_*/N, the shell K ≤ |k|_∞ < 2K; record's facts used: Nw ≫ 1, βKw = o(1),
√Λ/N = o(1), Kw² = o(1), K^(4/3)w² = o(1), β ≤ b^(−5γi), K ≤ 2D.

Claim per frequency: (i) v = 0 or t₀ = −u/(3v) ∉ [1/4, 1]: |2u + 6vt| ≫ K on I, piece bound with a = 1;
(ii) otherwise pieces with dist(J, t₀) ≥ w: a = dist, the piece bound gives |S_J| ≪ 1/(w√(Λa)); squared, times
Pr(J) ≍ w and summed: Σ w/a over far pieces ≪ 1 + log(1/w); total O((1 + log(1/w))/(w²Λ)), "this includes the a = 1
case"; (iii) the O(1) remaining pieces at the vertex: |S_J| ≪ K^(1/3)/(R_*w) off (3), ≪ Λ^(−1/3)/w on (3), each with
probability O(w). So per frequency: far + no-vertex term ≪ (1 + log(1/w))/(w²Λ), plus O(w)·T² from the near pieces.

## My proof sketch with expected constants

- Counts: n_J = #{j : t_j ∈ J} ∈ {⌊Nw⌋, ⌈Nw⌉} (an interval of length Nw in j holds strictly between Nw − 1 and
  Nw + 1 integers). Nw ≥ 2 ⇒ n_J ≥ 2 (no empty piece) and n_J > Nw − 1 ≥ Nw/2, n_J < Nw + 1 ≤ 3Nw/2. n_I > N/4 − 1
  ≥ N/8 when N ≥ 8 (N ≥ 8 follows from Nw ≥ 2 and w ≤ 1/4). Pr(J) < (3Nw/2)/(N/8) = 12w. True sup of Pr(J)/w I
  expect near 6 (Nw → 2⁺, n_J = 3, n_I ≈ N/4 − 1), so 12w has room ≈ 2.
- Index derivatives: φ(j) = R(ut² + vt³), φ′ = (R/N)(2ut + 3vt²), φ″ = (R/N²)(2u + 6vt) = (R/N²)·6v(t − c).
- C4.73 `grid_sum` on a piece: B ≤ |2u + 6vt| ≤ U, RB/N² ≤ 1/4, span ≤ w, (R/N)wU ≤ 1 ⇒ |Σ| ≤ 13N/√(RB);
  mean: |S_J| ≤ 13N/(n_J√(RB)) ≤ 26/(w√(RB)), |S_J|² ≤ 676/(w²RB).
- U: |2u + 6vt| < 4K + 9K = 13K on I (|u|, |v| < 2K, t < 3/4); so 16βKw ≤ 1 gives (R/N)w·16K ≤ 1 (U = 16K).
- No vertex: v = 0: |2u| ≥ 2K. v ≠ 0, c ∉ [1/4, 1]: |2u + 6vt| = 6|v||t − c| ≥ (3/2)|v| (|t − c| > 1/4); if |v| < K/4 then
  |u| ≥ K and |2u + 6vt| ≥ 2K − (9/2)(K/4) = (7/8)K. So B = K/4 holds in all sub-cases (I would expect B = 3K/8).
  With B = K/4: Σ Pr|S|² ≤ 676·4/(w²RK) = 2704/(w²RK) (ΣPr = 1). RB/N² ≤ RK/N² ≤ 1/4 if B ≤ K.
- Vertex c ∈ [1/4, 1] (v ≠ 0): |u| = 3c|v| ≤ 3|v|, so the shell gives |v| ≥ K/3 and 6|v| ≥ 2K; on a piece at distance
  d from c: |2u + 6vt| ≥ 2Kd. d ≤ 1/2, so B = 2Kd ≤ K. Far: the k-th far piece on one side has d ≥ kw, so Σ_far w/d ≤
  2H_m (two sides), each term Pr|S|² ≤ 12w·676/(w²R·2Kd). Total ≤ 12·338·2·H_m/(w²RK) = 8112·H_m/(w²RK). A constant
  16224 = 2·8112 would be room by a factor 2 (or B = Kd).
- Near: not far ⇔ x ∈ (c − 2w, c + w), x on the lattice 1/2 + wℤ: at most 3 pieces, probability < 36w; if |S_J| ≤ T
  there: ≤ 36w·T².
- mode_off: T = 4D/(Rw) from 282's near_off (δ = min(β, 1/D)); mode_cubic: T = 57a/w with RKa³ = 1. The near tests of
  282 ask x − w ≤ c ≤ x + 2w, which the near set (c − 2w, c + w) meets.

## Where it must fail if a hypothesis is dropped (my mutants)

- RK/N² ≤ 1/4 dropped: v = 0, ξ = 0, Ru/N² an integer q: every sample is 1, ΣE = 1 > 2704/(w²N²q) for q large.
- 16βKw ≤ 1 dropped: many stationary points per piece; failure of the final bound plausible only with coherent
  alignment; may be room.
- Pr(J) by the piece's own count: ΣPr = m; fails ΣPr = 1 at once, and the bound for m large.
- Far test strict: up to 4 near pieces (vertex on a cut); "at most three" fails; 36w likely still holds (room).
- H_m → constant: under 16βKw ≤ 1 a far piece rarely holds a stationary point; likely room, not failure.
- 12w lowered: true sup ≈ 6w; mutants 6w (expect fail near the sup?) and 5w.
- Closed J_i: a grid point on a cut counted twice ⇒ ΣPr > 1.

## Degenerate cases to test

c exactly on a cut (near = 2 pieces; pieces at distance exactly w far); c = 1/4, c = 1 (vertex case), c slightly
outside; c ∉ I but in [1/4, 1] (all pieces far or one near); v = 0 (Lean's c = −u/0 = 0 must land in "outside");
m = 1 (one piece, w = 1/4, Pr = 1); a piece with no sample (excluded by Nw ≥ 2: check where used); equality in the far
test; ξ arbitrary, Nw non-integral, both signs of u, v.

## Where I expect a formal statement to fall short

The definition of S_i on an empty piece (0/0); whether the probability uses the count of I and not of the union of
pieces; the treatment of v = 0 in c; the far test vs. distance; whether H_m appears with an extra factor; whether
the near bound T is assumed on all near pieces (including those not meeting the 282 hypotheses); whether `Scales`
holds at the record's parameters (Nw ≥ 2, RK/N² ≤ 1/4, 16βKw ≤ 1 for large b from §1).
