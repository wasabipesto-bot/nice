# PR 112, referee B: before reading the proof (§1 statement only read)

Written 2026-12-20 ~02:30 UTC, after reading PROOF.md §1 and DAN12/C10/PROOF.md §§0–7.

## The statements in my own words

Fix δ = 1/1000. b ≥ 2 integer, b ≢ 1 (mod 5). I_b = {n ≥ 1 : ℓ_b(n²) + ℓ_b(n³) = b}. Law: n uniform on one
nonempty class {n ∈ I_b : n ≡ r (mod b−1)}, or on a nonempty union of such classes (A_b = the classes with
r²(r+1) ≡ b(b−1)/2 mod b−1). Word = the b digits of n² and n³ (leading digits included).

(1) For every ε-free uniformity: there are functions ε(b) = O((log b)² b^{−1+δ}) such that for every b large, every
admissible class/union, every partition of {0..b−1} into l ≤ b^δ intervals of sizes m_i ≥ b^{1−δ}:
Pr(C_i = m_i ∀i) = (1 + θε(b)) · b!/b^b ∏ m_i^{m_i}/m_i!, |θ| ≤ 1.

(2) sup over intervals I with min(p,1−p) ≥ 2b^{−δ}, over admissible laws, over t ∈ ℤ of
|σ Pr(C = t) − φ((t − bp)/σ)| → 0 as b → ∞ (σ² = bp(1−p)).

(3) For each A ≥ 1, k ≥ 0 there are D = O_{A,k}(log b) and b₀(A,k) such that for b ≥ b₀, every admissible law,
every choice of interior tests (sets U with J intervals, Jb/|U| ≤ b^δ; k arbitrary exceptions) and of edge
partitions (≤ b^δ intervals per position): Σ_y |Pr(F, Y=y) − p₀ Pr(Y=y)| ≤ b^{−A} p₀.

## What must be true in general bases (my own derivation before reading §2)

- Lengths: ⌊2x⌋ + ⌊3x⌋ over x ∈ [j, j+1) takes 5j, 5j+1, 5j+2, 5j+3, never 5j+4; ℓ(n²)+ℓ(n³) = ⌊2x⌋+⌊3x⌋+2 with
  x = log_b n, so totals ≡ 2,3,4,0 (mod 5) only: b ≡ 1 (mod 5) gives I_b = ∅ for EVERY b (no size condition).
- Sieve: digit sum ≡ value (mod b−1); a permutation of 0..b−1 has digit sum b(b−1)/2. b even: ≡ 0 (class n ≡ 0
  works). b odd: ≡ (b−1)/2; n²(n+1) is even and b−1 even, so for b ≡ 3 (mod 4) the target is odd: A_b = ∅.
  For b ≡ 1 (mod 4), CRT: odd prime powers of b−1 take n ≡ 0; at 2^e ∥ b−1 (e ≥ 2) n = 2^{e−1} − 1 works. So the
  sieve's class set is nonempty; A_b ≠ ∅ once every class meets I_b (large b).
- Power of two in C10: Lemma 6.2 (dyadic r: q | b^K when q = 2^v ≤ b^K). For general b a denominator q ≤ b^K
  made of primes of b divides b^{⌈K log₂ b⌉}, NOT b^K (b = 2·p: q = 2^v, v up to K log₂ b): the edge width must
  grow like log b. Lemma 3.2 (ρ = 0.96) is specific to the half alphabet; for an allowed set of b^{1−δ} labels the
  per-position contraction at ‖t‖ ≥ 1/(3b) is only 1 − Θ(b^{−2δ}) (interval of length b^{1−δ}), so the number of
  contracting positions must be ≫ b^{2δ}·(A log b); fine (≈ b/K of them) but the bound must be proved.
- Global congruences (digit sum mod b−1 fixed by the class, alternating sum mod b+1 a square/cube): invisible to
  interval tests only because the corresponding frequency vectors have Θ(b/j) nonzero entries; the proof has to
  dispose of them (they are "non-b-adic" rationals with denominators (b−1)^3·q).

## What would refute it; small tests

- (2)/(1) are asymptotic: no finite refutation; trend only. Exact: the empty cases for every b 5..400; the
  algebraic lemmas: envelope |(1/|U|)Σ_{x∈U}e(−xt)| ≤ Jb/(2|U|min(a,b−1−a)); the "K+1 consecutive positions"
  lemma for general b and r with a prime ∤ b; q | b^{⌈K log₂ b⌉}; the identity for B_y/P_*.
- Numerics b = 7..29 (b ≢ 1 mod 5) exhaustive per class: count in an interval of ⌊b/2⌋ labels against the
  Gaussian; Pr(C = m) for a two-part partition against the binomial main term.

## Where I expect the weak points

(a) the relative error in (1) when the target is exponentially small — needs a majorant uniform over interior
strings (order of quantifiers); (b) edge width and the b-adic dichotomy in non-power-of-two bases; (c) the
contraction (5) on sets of b^{1−δ} labels and its use against the arc counts G^{p+s} where G now carries b^δ;
(d) leading-digit bias (the top digit of n² lies in [b^{2/3}, b) or similar): harmless only if kept in the edges.
