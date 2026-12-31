# FIRST.md, referee B, pull request 290 (written before reading the contributed argument; 2026-12-30 23:54 UTC)

Sources: `paired-heads/TRANSFER.md` §§1 to 2.4, `EXPERIMENTS.md` C4.37 and C4.79, the statements of C4.78/C4.79 as
`compile-2026-12-30d/REPORT.md` prints them, and the end statements of 290 as the assignment summarises them.

## 1. What display (2) states

Fixed: 0 < c < 1/4, γ > 0 with 100γ < min(c, 1 − 4c); T = ⌈100/γ⌉ (the record's example). For b "sufficiently
large" (a threshold that may depend on c, γ), every d with T ≤ d ≤ b/10 (real b/10), every real N ≥ b^((1−c+6γ)d),
every shift 0 ≤ ξ < 1, every step T ≤ i ≤ d, with m = ⌊ci⌋, r = i − m, R_* = b^r, D = ⌈b^(m+γi)⌉, the partition of
I = [1/2, 3/4) into M = ⌈b^(m+3γi)/4⌉ equal half-open intervals of length w = 1/(4M):

  Σ_J Pr(J) Σ_{0<|k|∞≤2D} |S_J(k)|² ≤ C(c, γ)·b^(−10γi),

S_J(k) the grid mean over J of e(k·R_*(t², t³)), Pr(J) the share of grid points of I in J. "≪" lets the constant
depend on c and γ only ("constants may depend on c, γ"); uniform in i, d, N, ξ, and in Z (not involved here).
A Lean statement that is (2) must contain: the same m, R_*, D, M, w (ceiling of a real power, natural floor), the
cutoff 2D inclusive, N real with d (not i) in the exponent, the range of i and d, any shift at least on [0, 1), the
condition on c, γ, and a constant (one is stronger than "≪").

## 2. My own derivation from C4.79

Put X = b^m, G = b^(γi), so D = ⌈XG⌉, M = ⌈XG³/4⌉, R = R_* = b^(i−m). `twice_cutoff` needs `Grid M R N w`
(R, N, w > 0, Mw = 1/4, Nw ≥ 2, R ≤ N) and 48Dw ≤ 1, and gives mass ≤ 4D·[A1 + A2 + A3] with
A1 = (32448 + 194688·d(M))/(w²R), A2 = 6912(2D)^(5/3)/(wR²), A3 = 61406100π²/(wR^(2/3)), d(M) = 1 + ⌊log₂M⌋.

- Hypotheses: Mw = 1/4 by definition. XG ≥ 1 gives D ≤ 2XG; 4M ≤ XG³ + 4 ≤ 4XG³ (XG³ ≥ 4/3); 4M ≥ XG³.
  48Dw ≤ 1 ⇐ 96XG/(XG³) ≤ 1 ⇐ G² ≥ 96. R ≤ N: i − m < (1−c)i + 1 ≤ (1−c)d + 6γd needs 6γd ≥ 1 and c ≤ 1.
  Nw ≥ 2: R/(4M) ≥ X³G^36/(4XG³) ≥ 2. Key size: R ≥ X³G^k ⟺ i − m ≥ 3m + kγi ⇐ (4c + kγ) ≤ 1 (m ≤ ci).
- Terms (target: each ≤ 1/(3G^10)), using 4D ≤ 8XG, 1/w ≤ 4XG³, π² ≤ 16, d(M) ≤ G:
  T1 ≤ 8XG·16X²G⁶·227136G/R = 29073408·X³G^8/R; T2 ≤ (2D)^(8/3)·2·6912·4XG³/R² ≤ 16D³·6912·4XG³/R²
  ≤ 3538944·X⁴G⁶/R² (using (2D)^(5/3) ≤ (2D)²); T3 ≤ 8XG·61406100·16·4XG³/R^(2/3) = 31439923200·X²G⁴/R^(2/3).
  With R ≥ X³G^36: T1·3G^10 ≤ 87220224/G^18, T2·3G^10 ≤ 10616832/(X²G^56), T3·3G^10 ≤ 94319769600/G^10.
  So constant ONE holds once G^10 ≥ 9.43·10^10 (G ≥ 12.52); G ≥ 16 gives a factor ≈ 11.7 of room in T3.
- In b: T1 ~ b^((4c−1+8γ)i) (one γ more than the record's 7γ: the logarithm is absorbed by G), T2 ~
  b^((6c−2+6γ)i) (record (17c−6)/3 + 17γ/3: (2D)^(5/3) ≤ (2D)² loses (m+γi)/3), T3 ~ b^(((8c−2)/3+4γ)i) (= record).
  At 36γ = 1 − 4c the third is exactly −20γ: so 36 is the least coefficient for which the third term alone gives
  a 10γ saving asymptotically with a 10γi margin for its constant.
- The logarithm: d(M) ≤ 1 + log₂(b^(m+3γi)) ≤ 1 + i·log₂b ≤ 1 + ib ≤ b³ (i ≤ b, b ≥ 2) ≤ b^(γi) = G if γi ≥ 3.
  Needs m + 3γi ≤ i and i ≤ b (from i ≤ d ≤ b/10). In the record "absorbing the logarithm" is asymptotic.
- Expected: constant one is believable, because γi ≥ 100 in the record's range gives G ≥ b^100 ≥ 2^100; no
  threshold in b beyond those the range forces. Hypotheses without which it must fail: R ≥ X³G^k with k ≥ ~34.7
  at G = 16 in this chain (failing otherwise in T3), 48Dw ≤ 1 (G ≥ ~10), a bound on d(M) (i bounded by b or
  similar: with γi = 4, b = 2 and i large, d(M) ≈ ci + 13 > G = 16), 4c + 36γ ≤ 1 for the b-version.

## 3. Degenerate cases to compute

- equation_two: γ < min(c, 1 − 4c)/100 ≤ 1/500, so ⌈100/γ⌉ ≥ 50001 and the range i ≤ d ≤ ⌊b/10⌋ is EMPTY for
  b < 500010. Smallest case: b = 500010, i = d = 50001, γ = 100/50001 (γi = 100 exactly), c = 1/5, m = 10000.
- joint: γ ≤ 1/36 and γi ≥ 4 force i ≥ 144, so b ≥ 144 (vacuous below). Smallest: b = i = d = 144, c = 0, γ = 1/36
  (equality 36γ = 1 − 4c, R = X³G^36 exactly). Equality with c > 0: c = 1/8, γ = 1/72, b = i = 288.
- finite_saving: X = 1, G = 16, R = G^36 (all equalities), ceilings at integral and non-integral XG, XG³/4.
- Empty frequency range (D = 0) cannot occur (D ≥ 1). b = 2 is in neither range.

## 4. Where I expect the weakness

The Lean bounds the record's object with "constant one" but only because the margin is enormous; the danger is a
parameter mismatch (natural b/10, natural i − m, real vs natural ceilings, Nw ≥ 2), a hypothesis (depth ≤ G,
i ≤ b) that the record's range must supply, and whether c > 0 / 100γ < c are used at all (I expect not: room).
