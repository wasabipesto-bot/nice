# FIRST.md — expectations before reading the designer's proofs (§5.5–§6)

Written after reading §0–§3, §7 and Appendix C.1, C.2, C.7–C.10, C.14–C.16 only.

## Scale (C.2)
Expected sound; quick paper checks done:
- `harm_le`: dyadic blocks [2^i, 2^(i+1)) each sum ≤ 1, n < 2^Λ(n) ⇒ Λ blocks. n = 0 gives 0 ≤ 1. Fine.
- `LL_cube`: m < 2^Λ ⇒ m³ < 2^(3Λ) ⇒ LL(m³) ≤ 3Λ; m = 0 gives 1 ≤ 3. Fine.
- `dyadic_pow`: (j+1)·8·10⁶ ≤ x − 1 with j = ⌊log₂ x⌋ ≥ 31. To recompute exactly.
- `Big.T_large`: 400000·Λ³ ≤ Λ⁴ ⟺ Λ ≥ 400000; 10³⁶ ≤ Λ⁴ from Λ ≥ 3·10⁹. Fine.
- Delicate only in the kernel (numeral), not mathematically.

## Tail (C.7)
All four divisibility lemmas reduce to: m | yX ⇒ m | gcd(X,m)·y, and gcd(m+1, m) = 1. Expected sound.
`spaced_sum`: 1/(J+1+tD) ≤ 1/(tD), t < M/D ⇒ ≤ 1/J + H_{⌊M/D⌋}/D ≤ 1/J + Λ(M)/D. Expected sound.

## Drift (C.8)
`qY_class`: C(k₀+2ri,2) − C(k₀,2) = 2rik₀ + ri(2ri−1) is divisible by r: sound.
`drift_bound`: on each of the 2r classes the phase is linear with step −2pX/m ≡ −e₀/m; geometric sum
≤ 1/(2‖e₀/m‖) = m/(2|e₀|) (uses 2|e₀| ≤ m); 2r classes ⇒ rm/|e₀|. Sound if each class sum uses
|Σ e(iφ)| ≤ 1/|sin πφ| ≤ 1/(2‖φ‖). Testable on small data.
`sum_range_classes`: ℕ-subtraction (N + q − 1 − ρ) never truncates (ρ ≤ q − 1). Testable.

## Freq (C.9) — the most delicate
- `bin_weyl` **(main suspicion)**: the bound m/A + A² has no logarithm and no lower bound on A. The Weyl
  differencing bound is |S|² ≤ N + N²/q' + O((N + q') log q') with q' = m/gcd(νX, m) ≥ A²; this gives
  m/A + O(√(m log m)), and √(m log m) ≤ A² needs A ≳ (m log m)^(1/4). For A small (say A = 2..m^(1/4))
  the claim relies on the exact Gauss-sum size N/√q' and boundary terms only. Possible failure: q' = A²
  with the quadratic Gauss sum at full size, or q' ≈ m with incomplete Gauss sums of size √m·log m
  exceeding m/A + A² when A ≈ m^(1/3). Test exhaustively at small m.
- `freq_lemma`: the conclusion bounds the WHOLE ‖qsum‖ by one bin's (p, r):
  2p²‖qsum‖ ≤ r²K(m+1). Needs the chosen bin to dominate all others, or an argument through hE
  (‖qsum‖ ≥ 48Λ(m+1)/A). Check that the choice of j in the proof makes this follow; the factor 2 and
  the constants of the envelope sum (Σ|binc| ≤ c·Λ) must fit "48".
  |p| ≤ 2GA⁵ from r(h + j(m+1)) = pm with |j| ≤ A³, r ≤ GA², 2|h| ≤ m+1: check (needs m ≥ some size).
  e₀ ≡ 2pX with |e₀| ≤ GA³: this needs a separate argument (where does a small e₀ come from?).
  Drift clause: q e₀ ≡ 2pτ; |q e₀| + |2pτ| ≤ KGA³ + 4KGA⁵ ≤ 5KGA⁵ < m ⇒ q e₀ = 2pτ. Fits.
- `force_relation`: proved in scratch.

## Binary (C.10)
- `big_mode`: Parseval, 19/400 ≥ 1/32. Sound.
- `block_of_mode`: |R̂| ≤ |R| ≤ (m+1)/(2H³⁵) ≤ ‖f̂‖/2; |Q| ≤ 16 ⇒ factor 32. Sound.
- `lift_fine`: freq_lemma with G = H, A = H³⁶ (A/(32H³⁵) ≥ 48Λ ⟸ H ≥ 1536Λ): r ≤ H⁷³, |p| ≤ 2H¹⁸¹,
  hbig 4H²⁵⁴ ≤ m, drift with K = H⁷: 5H¹⁸⁸ < m. Factor 16 = 32/2. Check `Rep` definition.
- `lift_coarse`: A = H³: H² ≥ 49152Λ ⟸ H ≥ 1536Λ. r ≤ H⁷, |p| ≤ 2H¹⁶.
- `lifts_exist`: uniqueness |pr' − p'r| < m+1; triple additivity numerator ≲ 8H³³⁴ < m+1. 0 ∈ S case.
- `chain_fourier`: algebra (symmetrisation), sound.
- `smooth_idem`: (H+2)²·H⁻³⁴·H³¹ ≤ 1 ⟸ H ≥ 4. Sound.
- `binary_obstruction`: depends on Lumen.Chain.obstruction's exact hypotheses (exponents 7,2,3,10).

## Decomp (C.14)
- `anchor_gcd`: (N−2)·gcd ≤ m; depends on the zero-phase argument (≤ 2 positions with labels 0, m).
- `block_relation`: needs linear_estimate's hN (N₂·g ≤ 3m from anchor_gcd: N₂g ≤ m + 2g ≤ 3m) and
  force_relation's hN (N₃ ≤ m: len(n³) ≤ b − len(n²) ≤ m). Role of hX2 to be seen (sLab_linear?).
- `nice_decomp`: constant 3 + 64Λ²(6 + 10q): 6 square + 10q cube linear classes, 1 for range b,
  2 for zero phases. R.card + 60 = 6·3 + 10·4 trims + 2 zero phases. Check the trim counts and that
  `blk` with q = 3 / 4 is what the digit lemmas need. Last clause b + 2 ok.

## Short / Long (C.15, C.16)
- `long_end_gcd` needs b ≥ 10⁶ and a long square block of the longer run: gcd(x², m) ≤ 11 means the
  block has length > m/12 − 2... depends on len(n²) ≈ 2L and block sizes; suspicious constants.
- `short_relation`: q ≤ T⁶, 2|τ| ≤ T⁶: from block_relation with G ≤ 121, A = ? (q ≤ 4GA⁵ ≤ T⁶ needs
  A ≤ T^(6/5)/...); hforce needs N₂N₃ ≥ 48·64Λ³b²/A — so the blocks must have length ≈ m. Check.
- `short_case`: w·T³⁷ ≤ m. Check the exponent 37 against the ledger.
- `long_gcd`: 4T⁷⁴ = 4(T³⁷)²? from m < wT³⁷: square block length ≥ w-ish ⇒ gcd(x², m) ≤ (m+2·…)/w ≤ T³⁷…;
  gcd(x³) ≤ gcd(x²)² ⇒ T⁷⁴, factor 4 from +2 slop. Check.
- `long_ends`, `long_common`, `form_relation`, `mixed_gcd`, `mixed_ne`: exponents 530, 454, 4624, 4550,
  64·Rb; H = T⁴⁶³⁰ must make BinData hold: H⁴⁰¹ ≤ m needs 4630·401 = 1,856,630 ≤ 2·10⁶ ✓;
  hrel q ≤ H⁷ etc. from D ≤ T⁴⁶²⁴ and 64·T⁴⁵⁵⁰ ≤ H⁷ trivially; hG gcd(X3, m) ≤ H; hRc 2|R|H³⁵ ≤ m+1
  needs |R| ≤ … (blocks outside QS∪LS must be short); hmean m+1 ≤ 20|Sf| ≤ 19(m+1) — the mean of f
  in two regimes is the most delicate assembly step; hW ≤ H(m+1) from (3 + 64Λ²(6+10q))b ≤ H·b needs
  q ≤ T^(something) ≪ H.
- `mixed_gcd`: gcd(c²(3a−2c), m) | V²(27U − 8V): check algebraically — 27U − 8V ≡ q(27a³ − 8c³) and
  V² ≡ q²c⁶; c⁶·(27a³ − 8c³)... 27a³ − 8c³ = (3a − 2c)(9a² + 6ac + 4c²) ✓ so c²(3a−2c) | c⁶(27a³−8c³);
  hence g | q³c⁶(27a³−8c³) ≡ V²(27U − 8V) mod m and g | m ✓. Sound.
- `mixed_ne`: U ≠ 0; if V = 0 the second is U²·27·0... wait V = 0 ⇒ U²(0 − 8U) = −8U³ ≠ 0 ✓; if V ≠ 0 and
  27U = 8V and 27V = 8U ⇒ 27²U = 8·27V = 64U ⇒ U = 0. Sound.
- `form_relation`: X3 at any k is a combination of a³, a²c, ac², c³ with integer coefficients of
  absolute sum ≤ 64 (jz3 coefficients summed over subsets of junctions): (a + (c−a))³-type expansion;
  need Σ over junctions above k of |coefficients in the monomial basis| ≤ 64. To check.
