# Pull request 282, referee A: FIRST (written 2026-12-30 17:51 UTC, from the record alone, before the contributed proofs)

## What the record's §2.3 says near the vertex (TRANSFER.md lines 123-152)

Setting (§1): R = R_* > 0, N > 0, β = R/N, t_j = (j + ξ)/N (j integer, ξ arbitrary), e(x) = exp(2πix); frequency
k = (u, v) in the shell K ≤ max(|u|, |v|) < 2K; vertex t0 = −u/(3v) with v ≠ 0 and t0 ∈ [1/4, 1]; J = [x, x + w) a
partition interval; S_J(k) = MEAN over the grid points of J of e(R(u t² + v t³)) (normalised by #J = Nw + O(1)).
Λ = RK; δ = min(β, K^(−1/3)) (§2.2); (3): ‖βu²/(3v)‖ ≤ 2δ (closed).

"The remaining O(1) intervals at a vertex": those J with dist(J, t0) < w (the far case takes dist ≥ w). Every point of
such J has |t − t0| < 2w. Claims, for every such J and every k of the shell with t0 ∈ [1/4, 1]:
- (N1) the index derivative differs from its vertex value by O(βKw²) = o(δ) (because Kw² = o(1), K^(4/3)w² = o(1));
- (N2) OFF (3): the first estimate of §2.1, split at the vertex, gives |S_J| ≪ 1/(Nwδ) ≤ K^(1/3)/(R w);
- (N3) ON (3) (in fact always): |S_J| ≪ Λ^(−1/3)/w: discard |t − t0| ≤ a := Λ^(−1/3) trivially, apply the piece bound
  with this a on the two remaining sides; the extra rounding point is harmless as N ≫ Λ^(1/3).
Quantifiers: implied constants absolute; uniform in u, v, ξ, J, i; the "o(·)" are for b → ∞ under the §1 parameters.

## My own derivation (to compare against)

Index derivative of f(j) = R(u t_j² + v t_j³): f′ = β(2ut + 3vt²). At t0: 2u t0 + 3v t0² = −u²/(3v), so f′(t0) = −X with
X = βu²/(3v). Identity: f′(t) − f′(t0) = β(t − t0)(2u + 3v(t + t0)) = 3βv(t − t0)² (as 2u + 6v t0 = 0): the sign of v,
magnitude 3β|v|(t − t0)² ≤ 3β·2K·4w² = 24βKw² when |v| < 2K and |t − t0| ≤ 2w. Off (3), ‖X‖ > 2δ, so −X ∈ (z + 2δ,
z + 1 − 2δ) for z = ⌊−X⌋, and if 24βKw² ≤ δ the derivative lies in ONE strip [z + δ, z + 1 − δ] on the whole span (both
sides), δ′ = δ; δ < 1/4 automatically off (3) (if δ ≥ 1/4, (3) always holds: the off case is empty). f′ is monotone on
t ≤ t0 and on t ≥ t0 separately (bend 2u + 6vt = 6v(t − t0) one sign per side): two applications of C4.72
`shifted_grid`, 2·2/(πδ) = 4/(πδ). A sample at t0 belongs to one side only.
Expected constants: unnormalised 4/(πδ); with #J ≥ Nw − 1 ≥ Nw/2 (Nw ≥ 2): mean ≤ 8/(πNwδ); 1/(Nδ) = max(1/R, βd/R)
≤ d/R for β ≤ 1, d ≥ 1 (d = K^(1/3)): mean ≤ (8/π)d/(Rw) ≤ 4d/(Rw) (room 8/π vs 4).
Cubic: central band |t − t0| ≤ a holds at most 2Na + 1 samples; on each side |2u + 6vt| = 6|v||t − t0| ≥ 6|v|a ≥ 2Ka
(K ≤ 3|v|); C4.73 `grid_sum` with B = Ka gives 13N/√(RKa) = 13Na (RKa³ = 1), two sides 26Na; total 1 + 28Na. Its
hypotheses: RB/N² = 1/(Na)² ≤ 1/4 iff Na ≥ 2; span ≤ 2w; U ≤ 6·2K·2w = 24Kw, (R/N)·(2w)·24Kw = 48βKw² (96 with the
window 4w). From 96βKw² ≤ 1: Na ≥ 96^(1/3)(Nw)^(2/3) ≈ 4.58(Nw)^(2/3), so Na ≥ 2 once Nw ≥ 0.29 and a ≥ 2w (no outer
samples) once Nw ≤ 12: a case split is needed, or the statement must carry Na ≥ 2. Mean: (1 + 28Na)/(Nw/2) =
2/(Nw) + 56a/w ≤ 57a/w iff Na ≥ 2 (true when Nw ≥ 2 by the bound above: Na ≥ 7.27).
Window: #{j : t_j ∈ [x, x + w)} ∈ (Nw − 1, Nw + 1); ≥ Nw/2 for Nw ≥ 2.
Implied hypotheses: c ∈ [1/4, 1] gives |u| = 3|v|c ≤ 3|v|, so K ≤ max(|u|, |v|) ≤ 3|v|; |v| < 2K. dist(J, c) < w gives
c ∈ (x − w, x + 2w) and then |t − c| < 2w on J.
Record's scales: K ≤ 2D ≤ 4b^(m+γi), w ≤ b^(−m−3γi), β ≤ b^(−5γi): 24Kw² ≤ 96b^(−m−5γi), 24βK^(4/3)w² ≪ b^(−2m/3−(29/3)γi):
both 24βKw² ≤ δ and 96βKw² ≤ 1 hold for large b (to be checked in the report with constants).

## Where a formal statement could fall short

- Strip only checked at the samples or on each side's span rather than on the whole real span used; sample at the vertex
  counted twice or dropped; the off case not empty-safe when δ ≥ 1/4; δ ≤ 1/2 for C4.72.
- Cubic bound: Na < 2 makes `grid_sum`'s RB/N² ≤ 1/4 false; a radius a below one mesh; empty sides; vertex outside the
  grid span; samples beyond 2w; the window U and w′ in (R/N)w′U ≤ 1.
- Means: normalisation by #J (record) vs by Nw; N = R/β used; β ≤ 1 and d ≥ 1 needed for 1/(Nδ) ≤ d/R.
- Against the record: (3) with ≤ and radius 2δ; δ = min(β, K^(−1/3)) vs a general d; the near set dist < w vs the
  contribution's closed range; the record's S_J average vs sums.
