# Pull request 288, referee B: FIRST (written 2026-12-30 20:22 UTC, from TRANSFER.md §§1–2.3 and C4.37 only)

## Display (2) of the record

Grid: t = (j + ξ)/N with j ∈ Z, fixed 0 ≤ ξ < 1, N > 0 real; only the grid points in I = [1/2, 3/4) count.
I is cut into equal half-open intervals J of length w (their number is ⌈|I| b^(m+3γi)⌉, so w·#J = 1/4 exactly).
Pr(J) = (grid points in J)/(grid points in I); S_J(k) = mean over the grid points of J of e(k·z(t)),
z(t) = R_*(t², t³) mod 1, so for integer k = (u, v), e(k·z(t)) = e(R_*(u t² + v t³)) (reduction mod 1 is
invisible). Display (2):

    Σ_J Pr(J) Σ_{k ∈ Z², 0 < |k|_∞ ≤ 2D} |S_J(k)|²  ≪  b^(−10γi).

Set of frequencies: max-norm, origin excluded, cutoff inclusive at 2D (D = ⌈b^(m+γi)⌉ an integer), all signs, the
axes included (v = 0 included). Normalisation: probability weights (sum 1), averages (not unnormalised sums), no
further factor. The record's own m (= ⌊ci⌋) is NOT the number of intervals; the number of intervals is ≈ 1/(4w).

## The dyadic step in the record (§2.3, last paragraph)

Per shell K ≤ |k|_∞ < 2K (§2.2: 1 ≤ K ≤ 2D) the cost is ≪ K·C(K) with
C(K) = (1 + log(1/w))/(w²R_*) + K^(5/3)/(wR_*²) + 1/(wR_*^(2/3)). "The powers of K sum geometrically. With K replaced
by 2D ..." So the step is: Σ over dyadic K of K·C(K) ≪ (2D)·C(2D), with no count of the scales.

## My proof sketch with constants

Take L ≥ 0 integer, n = depth L = 0 if L = 0, else 1 + ⌊log₂ L⌋. Every pair with 0 < h = height ≤ L has a unique
j = ⌊log₂ h⌋ ∈ [0, n), and lies in band 2^j (2^j ≤ h < 2^(j+1)); the band 2^(n−1) is clipped at L (heights
2^(n−1)..L; when L = 2^(n−1) it holds height L only). Mass is additive over a disjoint union of frequency sets
(weights and means do not depend on the set). Per piece j: K = 2^j ≤ L, so 24Lw ≤ 1 gives 24Kw ≤ 1 and the shell
bound K·rate(∛K) applies to any subset of band K. Since rate is increasing in its D argument (only through D⁵),
rate(∛K) ≤ rate(∛L). So total ≤ rate(∛L)·Σ_{j<n} 2^j = (2^n − 1)·rate(∛L) ≤ (2L − 1)·rate(∛L) < 2L·rate(∛L),
because 2^(n−1) ≤ L. At L = 0 both sides 0. Equality 2^n − 1 = 2L − 1 exactly at L a power of two (and L = 1); the
bound 2L is never attained (off by one). Harmonic: H_m ≤ 1 + ⌊log₂ m⌋ (blocks [2^k, 2^(k+1)) contribute ≤ 1 each);
H_0 = 0 = depth 0; equality only at m = 0, 1. Record's 1 + log(1/w) with m = 1/(4w): depth m ≈ log₂(1/w) − 1, i.e.
1/ln 2 ≈ 1.44 times the natural log: same order, explicit constant.

Expected final form at L = 2D: mass over frequencies(2D) ≤ 4D·[(32448 + 194688·depth m)/(w²R) + 6912·(2D)^(5/3)/(wR²)
+ 61406100π²/(wR^(2/3))], under Grid and 24·2D·w ≤ 1 i.e. 48Dw ≤ 1. The record has Dw ≪ b^(−2γi), so 48Dw ≤ 1 for
large b (sentence "Then β ≤ b^(−5γi), Nw ≫ 1 and Dw ≪ b^(−2γi)"). R ≤ N: β = R_*/N ≤ b^(−5γi) < 1.

## Where such a sum can lose

1. A factor counting the scales: bounding each shell by L·C(L) gives n·L·C(L) ~ L log L. Must use Σ 2^j.
2. The top shell charged at 2^n > L (up to 2L): then its hypothesis would be 24·2^n·w ≤ 1, i.e. 48Lw ≤ 1, and its
   cost 2^n·rate(∛2^n); harmless in order but a different hypothesis.
3. The root argument: rate at ∛L instead of ∛(2^j); room in the middle term about Σ 2^(8j/3) vs (2^n − 1)L^(5/3).
4. The harmonic number as log: log₂ vs ln; m = 0, 1.
5. The record's shells go to K = 2D, i.e. heights up to 4D − 1 (more than needed): any finite statement with cutoff
   2D inclusive is narrower in the right direction.

## Degenerate cases to test

L = 0 (empty, depth 0, sum 0); L = 1 (8 pairs, one band); L = 2 (band 2 clipped to height 2: 16 pairs); L = 3 (band 2
whole); L = 2^k (top band = height L only, 8L pairs) and 2^k ± 1; the axes (u = 0 or v = 0), all four sign
quadrants; the origin (must be in no band; band 2^j has j ≥ 0 so K ≥ 1 excludes it; a mutant including it adds
|S_J(0)|² = 1 to every J, so +1 to the mass). Counts: #frequencies L = (2L+1)² − 1; #band K = (4K−1)² − (2K−1)²
= 12K² − 4K; clipped top band = (2L+1)² − (2K−1)².

## A finite statement that replaces the step must contain

the exact set (0 < max ≤ L inclusive), the same weights/means as 286 (and as (2)), a hypothesis implying each shell's
hypothesis (24Kw ≤ 1 for all K ≤ L), the bound (2^n − 1)·rate or ≤ 2L·rate, no factor of n, and the identification
L = 2D. The saving b^(−10γi) itself (putting in R_*, w, D as powers of b) is NOT a finite step and is not expected here.
