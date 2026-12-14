# C6M notes (2026-12-14, 12:51–13:22 UTC)

## Route and what changed against the outside lemma order

1. Re-derived every residue of answer 1 (9)–(14) by hand (PROOF Lemma 2.3, 2.4). All formulas right, with three
   precisions: the square bottom digit is 2d + E − r (answer 3 wrote E + 2d − r − 1); the middle cube string has
   u = p − 2, so its exact carry rule is y + z ≥ p − 1 (the clean way to say this is ζ₂ = z + 1); the top and bottom
   strings have u = 1 and the exact rule y + z ≥ p. With these, the digit formulas are exact (no O(1) exceptions
   inside the clean ranges), confirmed against big integers at k = 13, 17, 19 (0 mismatches) and at the composite
   k = 15, 21.
2. Clean windows: w = 7 (square), 11 (cube) from (α + β)^m < b^w; the formulas actually fail only 4–7 positions
   above each site. The windows cost the constant −33 in the main term (Lemma 8.2), irrelevant beyond k ≈ 20.
3. Counting identity (Lemma 4.1): with pre-carry injectivity, |C₀ \ S₀| = Σ #{δ_i ∉ S₀} − Σ N_ij exactly; checked
   exactly at 13, 17, 19.
4. The main term needs no limit argument: Σ|Ω_ij| = Σ_{v ∉ p − S₀} #{ζ > v}·#{ζ < v} (a one-line
   factorisation over the 3|R| carry coordinates), an exact cubic in q in each residue class (interpolated, checked
   against the direct definition at 49 values of q), leading coefficient 192 = 27000·8/1125. M(q) ≥ 847p/1125 − 34
   by nonnegative coefficients after q = 24 + x.
5. The error term. First estimate (box staircase in y): error ≈ p^{3/4}, k₀ in the hundreds (521). Second (sawtooth
   expansion of each carry indicator and products of Wiener norms): ≈ 4.5λ⁵ per pair, k₀ ≈ 89. Final (Lemma 7.2):
   in the variable v the region is, on each of two windows, a product of intervals whose one moving end is affine in
   v (or in v/2 on a parity class); summing the geometric series in r and s first and then in y gives
   λ²(λ + ι) + lower order per progression, 13 progressions, Weil constant 4: error ≈ 52·λ³·√p, k₀ = 57.
   This is the advisor's "split by parity, sum the geometric series first" made explicit.
6. Weil: cited for rational functions on P¹ (Weil/Bombieri/Perel'muter), with the pole analysis on the conic's two
   points at infinity done in the text; |sum| ≤ 4√p in all cases, including the degenerate γ = 0 cases (≤ 2√p or ≤ 1).
   Sanity: exhaustive at p = 23, 31 (worst 3.51√p).
7. k = 31: the analytic bound is 1000× short there (ratio 0.0009), so a C bitmap over the proved formulas
   (1.29·10⁹ cube positions, 2³¹-bit bitmaps, a few minutes on eventeo under nice 10): |S₀ ∪ C₀| = 0.752885·b ≥ 3b/4.

## Numbers

| k | D(n_k)/b exact | |S₀ ∪ C₀|/b | measured max |N_ij − main|/√p | main − 847p/1125 |
|---|---|---|---|---|
| 13 | 0.75098 | 0.74854 | 0.03 | −32.70 |
| 17 | 0.75279 | 0.75266 | 0.04 | −32.64 |
| 19 | 0.75273 | 0.75269 | 0.05 | −33.06 |
| 31 | — | 0.752885 | — | — |

Proved-bound ratios margin/error: k = 55: 0.71, 56: 0.95, 57: 1.27, 61: 4.15, 89: 2.2·10⁴.

## What would lower k₀ (not needed: no Mersenne exponent lies in 32…60)

The Weil constant (4 → 2 for γ = 0 frequencies), λ_p by the sharper (2/π)(ln(2p/π) + γ), and pairing the 4
geometric terms; each is worth a factor ≲ 2, i.e. about one or two units of k. Reaching k = 31 analytically would need
a factor 1100: not available from this method.

## Dead ends / not done

- The other 63 members of the family (dh, dd ∈ 2…9) are not proved: already the injectivity condition
  3h + 3d + 12 > p of Lemma 3.2 needs dh ≥ dd − 3 (case B; dd − 4 in case A), and the other linear conditions were
  not rechecked for them; outside that range O(1) boundary collisions would need an extra lemma.
- Composite p: K3 shows the failure is exactly pre-carry injectivity (10,855 / 19,620 repeats at k = 15); nothing
  here addresses it.

## Process

Kill rules fixed in `killtests.py` before the first run (13:01 UTC); all passed. eventeo: at most two processes,
nice 10, timeouts; nothing left running (13:19 UTC). ivory: only the k = 13 kill test and `main_terms.py` (< 5 s each,
nice 19, ulimit).
