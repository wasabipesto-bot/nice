# Pull request 284, referee A: FIRST (written from the record alone, before the contributed proofs; 2026-12-30 18:00 UTC)

## What the record's §2.3 says for one frequency (C4.37, `paired-heads/TRANSFER.md` §1, §2, §2.3)

Objects (§1). I = [1/2, 3/4); samples t = (j + ξ)/N in I, j integer, 0 ≤ ξ < 1, N > 0 real; "averages are over grid
points". I is cut into n_J = ⌈|I|·b^(m+3γi)⌉ equal half-open intervals of length w; so n_J·w = 1/4 exactly (w is
defined by the cut, "w ≍ b^(−m−3γi)"; the record's m = ⌊ci⌋ is NOT the number of intervals). Pr(J) = (samples in J)
/ (samples in I); S_J(k) = mean over the samples in J of e(k·z(t)), z(t) = R_*(t², t³) mod 1, so for k = (u, v)
S_J = mean of e(R_*(ut² + vt³)). "Each J contains Nw + O(1) points and Pr(J) ≍ w". Display (2) is
Σ_J Pr(J) Σ_(0<|k|∞≤2D) |S_J(k)|²; at one frequency the quantity is Q(k) = Σ_J Pr(J)|S_J(k)|².

The step at one k (shell K ≤ |k|∞ < 2K, Λ = R_*K):
- piece bound: on a piece where |phase''| in j is ≫ Λa/N² with one sign, unnormalised sum O(N/√(Λa)), 0 < a ≤ 1
  (now C4.73 `grid_sum`: B ≤ |2u + 6vt| ≤ U, RB/N² ≤ 1/4, (n−1)/N ≤ w, (R/N)wU ≤ 1 give 13N/√(RB));
- v = 0 or t₀ = −u/(3v) ∉ [1/4, 1]: |2u + 6vt| ≫ K on I, a = 1;
- otherwise J with dist(J, t₀) ≥ w: a = dist(J, t₀); "after normalizing, squaring and averaging over these intervals
  the cost per frequency is O((1 + log(1/w))/(w²Λ)) by summing w/a; this includes the a = 1 case";
- the remaining O(1) intervals at a vertex: probability O(w) each, |S_J| bounded by the near estimates (off (3):
  ≪ K^(1/3)/(R_* w); on (3): ≪ Λ^(−1/3)/w); per frequency O(w)·T².
So for one k: Q(k) ≪ (1 + log(1/w))/(w²Λ) + w·T², T the near bound. Nothing sums over k here (that is (2) and the shell
sums, claim 285).

## Constants I expect (to be re-derived)

- Window: #(samples in [x, x+w)) ∈ (Nw − 1, Nw + 1); #(samples in I) > N/4 − 1 ≥ N/8 when N ≥ 8 (N ≥ 8 follows from
  Nw ≥ 2 and w ≤ 1/4). P_i ≤ (Nw + 1)/(N/8) = 8w + 8/N ≤ 12w using 1/N ≤ w/2. Empty J impossible since Nw − 1 ≥ 1.
- Mean bound from `grid_sum`: |S_i| ≤ 13N/(√(RB)·n_i) ≤ 26/(w√(RB)) with n_i ≥ Nw/2; |S_i|² ≤ 676/(w²RB).
- No vertex: B = K/4 (I expect K/2 to be available too) gives 2704/(w²RK) after Σ P_i = 1; U ≤ 13K on I (any upper
  bound ≤ 16K is what 16βKw ≤ 1 pays for); RB/N² ≤ RK/N² ≤ 1/4.
- Vertex in [1/4, 1]: |v| ≥ K/3 (since |u| = 3|v|c ≤ 3|v|), |2u + 6vt| = 6|v||t − c| ≥ 2K|t − c|. Ranked far pieces
  r = 1, 2, … on each side at distance ≥ r·w give B ≥ 2Krw (or Krw); E ≤ 12w·676/(w²R·Krw) = 8112/(w²RK r); both
  sides 16224·H_m/(w²RK) (with B = Krw; with 2Krw it would be half). No factor m.
- Near: not far ⇔ c − 2w < x_i < c + w: an open window of length 3w for the left ends, at most 3 of them; 36w = 3·12w.
  That window gives x_i − w < c < x_i + 2w, inside the near-vertex hypothesis x − w ≤ c ≤ x + 2w of 282.
- per_mode: (2704 + 16224·H_m)/(w²RK) + 36w·T² covers both cases (the no-vertex case alone gives the first term).

## Where a formal statement could fall short

1. P_i normalised by the interval's own count (then Σ E_i is not (2)) or by N/4 instead of the true count.
2. Coverage of I: last interval [1/2 + (m−1)w, 3/4) must be included; samples counted exactly once (half-open).
3. The far test must be a property of the interval, not of the samples; the ranking must be injective on each side
   (two intervals with the same rank would double the harmonic sum) and the rank ≤ m.
4. The curvature hypothesis of `grid_sum` is on the open span of the samples of J_i, which lies in J_i: the lower
   bound must hold for t in the closed hull, e.g. near the right end of a left interval (t < x_i + w ≤ c − w).
5. v = 0: Lean's c = −u/(3·0) = 0 lies outside [1/4, 1], which is the right case, but the bound |2u| ≥ 2K needs
   |u| ≥ K, which follows from the shell only because v = 0.
6. The scale conditions: Nw ≥ 2, RK/N² ≤ 1/4, 16βKw ≤ 1, mw = 1/4 must hold for the record's i-step parameters for
   large b (I expect: RK/N² ≤ b^((1+γ)i − 2(1−c+6γ)d)·O(1), 16βKw ≪ b^(−7γi), Nw ≫ b^(…)); the record also needs the
   near bounds T of 282 with their own scale conditions (24βKw² ≤ δ, 96βKw² ≤ 1), which this structure may not carry.
7. H_m against log(1/w): H_m ≤ 1 + log m = 1 + log(1/(4w)); harmless.
8. The near T must be assumed only on near intervals, and `mode_off`/`mode_cubic` must discharge 282's hypotheses
   (Nw ≥ 2, shell, 1/4 ≤ c ≤ 1, x − w ≤ c ≤ x + 2w, d ≥ 1, β ≤ 1, RKa³ = 1 …) from the near test exactly.
