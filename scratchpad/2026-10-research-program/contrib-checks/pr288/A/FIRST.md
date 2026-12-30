# PR 288, referee A: FIRST (written 2026-12-30 20:21 UTC, from the record only, before the contributed proofs)

## What the record states (C4.37, `paired-heads/TRANSFER.md` §1, §2.2, §2.3)

Setting (§1): I = [1/2, 3/4); grid t = (j + ξ)/N in I, j integer, 0 ≤ ξ < 1, N > 0 real; at step i:
R_* = b^r, β = R_*/N ≤ b^(−5γi), D = ⌈b^(m+γi)⌉, w ≍ b^(−m−3γi); I cut into equal half-open intervals J of
length w; z(t) = R_*·(t², t³) mod 1; e(x) = exp(2πix). Averages over grid points.

Display (2): Σ_J Pr(J) · Σ_{k ∈ Z², 0 < |k|_∞ ≤ 2D} |S_J(k)|² ≪ b^(−10γi), with
S_J(k) = mean over the grid points t of J of e(k·z(t)) = e(R_*(u t² + v t³)) for k = (u, v) (the reduction mod 1
is invisible for integer k), Pr(J) = (grid points in J)/(grid points in I). So: the frequency set is the max-norm
square of radius 2D, closed (inclusive cutoff), origin excluded, all signs and both axes; no normalising factor
beyond Pr(J) and the mean; the implied constant depends on c, γ only, uniformly in ξ, N, Z.

Sum over the dyadic scales (§2.2 first line and §2.3 last paragraph): shells K ≤ |k|_∞ < 2K, 1 ≤ K ≤ 2D (K a
power of two implicitly); per shell, Σ_J Pr(J) Σ_{k in shell} |S_J(k)|² ≪ K(1 + log(1/w))/(w²R_*) +
K^(8/3)/(wR_*²) + K/(wR_*^(2/3)); "the powers of K sum geometrically. With K replaced by 2D" the three exponents
of b over i are 4c − 1 + 7γ, (17c − 6)/3 + 17γ/3, (8c − 2)/3 + 4γ, each < −20γ; the logarithm (≍ i log b) and
the constants are absorbed for b large, giving (2).

Quantifiers in the summation step: for every K = 2^j with 2^j ≤ 2D the shell bound holds with constants
independent of K; then Σ_{K} [K·A + K^(8/3)·B + K·C] ≤ (const)·[(2D)·A + (2D)^(8/3)·B + (2D)·C]; the top shell
2^j ≤ 2D < 2^(j+1) is cut at 2D (the frequencies of height in (2D, 2^(j+1)) are not in (2)).

## What a finite statement must contain to replace the summation step

- the set {(u, v) ∈ Z²: 0 < max(|u|, |v|) ≤ L} exactly, L = 2D, as a disjoint union of the dyadic pieces
  (pieces clipped at the inclusive top), checked at L = 0, 1, powers of two and neighbours;
- the same weights Pr(J) (shares of the grid points of I) and the same means S_J, phase R_*(ut² + vt³);
- a per-shell input whose hypotheses hold for EVERY K = 2^j ≤ L from hypotheses stated once at L;
- a total of the form (const)·[L·(H or log)/(w²R_*) + L^(8/3)/(wR_*²) + L/(wR_*^(2/3))] (order L in the first
  and third terms, L^(8/3) in the middle), with no factor counting the scales (depth L ≍ log L);
- the harmonic factor of the per-frequency sum (H_m in C4.77) bounded by O(1 + log(1/w)) = O(log m).

## Where it could fall short (to attack)

- the top shell charged at 2^(depth L) > L (then a hypothesis like 24Kw ≤ 1 is needed at 2L, not at L), or
  the bound in 2L not L (a constant factor only, harmless for (2), but must be stated);
- a middle term written as (2^depth − 1)·L^(5/3) instead of Σ 2^(8j/3): still order L^(8/3) (constant loss ≤ 2);
- an extra factor depth L (≍ i log b) — absorbable in (2) by b^(−γi) in fact, but forbidden by the claim;
- the set differing from (2): origin included, height < L, cutoff at D not 2D, missing axes;
- the weights normalised per interval, or w with mw ≠ 1/4 (the record's ⌈|I|/w⌉ intervals tile I only if
  w = |I|/m);
- hypotheses (R_* ≤ N, Nw ≥ 2, 24Lw ≤ 1, ...) stated in Lean but not derivable at the record's parameters
  (the record gives β ≤ b^(−5γi), Nw ≫ 1, Dw ≪ b^(−2γi): these give R_* ≤ N, 48Dw ≤ 1 for b large);
- the right side of (2), ≪ b^(−10γi), is a statement in b and i: a finite Lean bound in L, R, w, m can at most
  give the left side ≤ explicit expression; substituting the parameters and the exponent arithmetic are not
  in such a statement.
