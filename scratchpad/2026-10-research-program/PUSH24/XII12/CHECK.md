# XII-12: independent check (2026-12-14, 17:26–17:55 UTC)

Checker: a separate agent that did not write `PROOF.md`. Work in `check2/` (sources, outputs) and on eventeo in
`~/research/xii12check/`. The author's directory `~/research/xii12/` was only read; the author's processes were not
touched.

## Verdict

**No ERROR found. No GAP in Theorem E. Theorem E is correct as stated; the Corollary follows from it and XII-8 Theorem 3
(with that theorem's own inherited caveat G1, below).** Every lemma of §2–§5 re-derived line by line; the threshold
recomputed with my own exact-rational code (same M_an = 654,387,561); **all 136,035,453 witnesses re-verified by my own
verifier** (own sieve, own class check, digits from Lemma 1 with plain modular exponentiation on every end); the class
re-enumerated by Cantor–Zassenhaus for 25,879 primes; exact ends from the carry/long-division definitions for every
digit with 5 ≤ M < 5,077, 520 digits in [10⁷, 10⁸) and 26 digits in [5.1·10⁸, 6.544·10⁸). Only SLIPs (stale §7 table,
docstring).

## The statements as I would sign them

**Theorem E.** For every prime M ≥ 631, m = 3M, and every x ∈ 𝒦₃(m) = {3x' : 0 < x' < M, 3x'³ ≡ ±1 (mod M)}
(equivalently gcd(x², m) = 3 and x³ ≡ ±9 (mod 9M)), the ends J(x), K(x) (exactly bridge.c's `J_exact`, `K_exact`)
satisfy J(x), K(x) ≤ ⌈13m/100⌉ − 1 (< 0.13m, and ≤ L − ⌈7m/100⌉). It is false at M = 619 (x' = 477: K = 244, U = 242).
Proof structure: exact ends for 631 ≤ M < 5,077; verified witnesses for 101 ≤ M < 654,400,000 (all digit-ends except
43, all at M ≤ 5,059, of which the 10 with M ≥ 631 have exact ends < U); analytic Theorem A for M ≥ 654,387,561.

**Corollary.** For every prime M ≥ 367,001, no nice two-run number [a]^u[c]^v (a ≠ c, u + v = L) in base 3M + 1 has
both a ∈ 𝒦₃(3M) and c ∈ 𝒦₃(3M). Inputs: Theorem E; XII-8 Theorem 3 (a), (b) for G = 3 (checked twice; its finite
computations are double precision, not interval-certified: XII-8 CHECK-B G1, margin there ≈10⁻⁶ at M = 343,547);
the C12 reduction "nice ⇒ u ≤ K(a), v ≤ J(c)" (not re-checked here).

**What it gives for conjecture 12, and what not.** It closes exactly the words whose two digits both lie in 𝒦₃(3M), for
prime M ≥ 367,001 (below that the exact runs to m ≤ 10⁶ and XII-8 §8 already cover what they cover). Digits outside 𝒦₃,
and mixed pairs (one digit in 𝒦₃, one outside), are untouched; bases m ≠ 3·prime are untouched. **No base above 10⁶ is
closed by this result.** The useful by-product is the reduction stated in PROOF §10 (a base 3M + 1 closes once every
digit outside 𝒦₃ has both ends ≤ L − U), which is a programme, not a result.

## Findings

No ERROR. No GAP in the proof of Theorem E.

- **SLIP 1 (PROOF §7, K1/K2/K6 rows and §9; status line).** Stale at hand-back. K1 is complete (`kill_big.out` ends with
  `done`): 8 primes, 18 digits, largest end 0.08992·m (M = 690,000,011, K), not "max 0.0698·m"; no end ≥ U. K2: the
  large-M part of `check.py` A now runs (288 comparisons, 0 failures; the eventeo `check.log` of the author's own run
  still shows the old crash, written by the earlier version). K3–K5 have now run (below). K6: M = 100,869,311
  (r = 931) done, E_sq = 7.26·10⁻⁶; 6.55·10⁸ still running in the author's PID 490869 at 17:46 UTC.
- **SLIP 2 (`check.py` docstring and section F header).** F announces "E_sq exact vs the Lemma 6 bound at small M"
  but the code tests only the closed form of the hexagon sum and the geometric bound; no E_sq-vs-bound comparison.
- **SLIP 3 (Lemma 6, large j).** |S(j)| ≤ (2a + 1 + 2 min(…))/(2|sin πθ|): the derivation gives 2a + 2 min(…); the +1
  is harmless slack (the bound used is weaker than needed).
- **SLIP 4 (§6.1 wording).** "27 digit-ends with an end ≥ U" and NOTES' "10 genuine, 33 artefacts" are consistent but
  read as contradictory: the 27 include 17 at M < 101 (outside the witness run); of the 43 fail lines (M ≥ 101) 10
  are genuine violations (all M ≤ 619) and 33 artefacts (all 10 fail lines with M ≥ 631 have exact ends < U).
- **SLIP 5 (definition edge).** At M = 5 and 11 my definitional K differs from bridge.c's (bridge.c returns L − 1
  when L − 1 < 8). Irrelevant for M ≥ 23 where Lemma 2 is used.
- **Inherited caveat (not a finding against this file):** XII-8 G1 (double-precision computations) is an input of the
  Corollary.

## Re-derivation (analytic part, the author's named places first)

- **Lemma 1** (a) trivial. (b) checked: W·m^e = (T_j m^e − R)/b^{j+1} is an integer w ≡ c_j; T_j/b^{j+1} =
  c_j/m^e + R/(m^e b^{j+1}) + I ∈ [0,1) forces I = 0 (R > 0, or R < 0 and c_j ≥ 1) or I = 1 (R < 0, c_j = 0); the floor
  identities ⌊(N+θ)/D⌋ = ⌊N/D⌋ (θ ∈ [0,1)) and ⌊(N−θ)/D⌋ = ⌊(N−1)/D⌋ (θ ∈ (0,1]) need |R| ≤ b^j (R < b^j for R > 0).
  **Ranges:** low square needs x² < b^j: j ≥ 2; low cube needs X ≤ b^j: X < m³ < b³, so j ≥ 3 always suffices (and
  j = 2 can fail, as §8.2 says). High: every index. The closed forms: binomial expansions (1+m)^{±n} mod m^e,
  C(−n,2) = C(n+1,2), and ⌊b·frac(G/m)⌋ = ⌊ρG⌋ mod b — all correct; c_j ≠ 0 since M ∤ x', so the −1 correction is
  inert. F(k) = 3Q(k) + θ_C(k) exactly (X = Pm + 9t, 3 | P), Q mod M has leading coefficient 3t/2 ≢ 0, r³ ≡ 3.
- **Lemma 2 / windows:** J ≥ U ⇔ steps 0..U−1 succeed (needs U ≤ L − 1, true for M ≥ 23); K ≥ U ⇒ the forced set at
  u = U is distinct (sets increase with u). z₂ ≤ 1, z₃ ≤ 2 from x ≥ 3. Windows high k ∈ [2, U−5], p ∈ [1, U−4]; low
  k ∈ [−U, −4] (position 3..U−1), p ∈ [3, U] (position 2..U−1): inside both Lemma 1's ranges and the forced sets.
- **Lemma 3:** F(k) − S(p) = mz + h(k) − 3n under (2); ρm z = bz; (3) kills the floor. Correct.
- **Lemma 4 (named place 1):** pieces P_n, N_n give D(K) ∈ [H₃, 1 − 2H₃ − δ]; gaps of lengths 2H₃ and γ = 1 + 4H₃ + 2δ
  (checked); pieces of length 1 − 3H₃ − δ ≥ 3/M. Covering claim checked in both cases (α in a long-enough piece; else
  the next gap ends before α + 3/M + γ and the next piece holds [g, g + 3/M]). ℓ ≥ γ + 6/M ⇔ 36a ≤ 3S − M − 26/3, and
  3S ≥ 3U − 21 gives it with the constant 30 (slack 1/3). Y: a residue with y₀ in any half-open interval of length
  1/M exists. (iii) both signs re-done: σ = +1: y + ρD < D(K) + 2H₃ + 1/M + 1/m ≤ 1 since δ = 1/M + 1/m; σ = −1
  symmetric. p₀ = floor midpoint works (⌊(U−5)/2⌋ ≥ N − 1). **No off-by-one.** Tested additionally with my own exact
  solver for K (no scan) at the four first primes above M_an with a nonempty class and at M ≈ 10¹⁰: 52 digit-ends,
  127,712 support points (corners, grids, random), 0 violations (`check2/place_big.py`).
- **Lemma 5:** autocorrelation ⇒ Ŵ ≥ 0, Σ Ŵ = 1, Ŵ(0,0) = B/M²; Fejér ŵ ≥ 0, Σ ŵ = 1; the p-sum forces z = r(l − j);
  l = 0 gives Main and Main·V(j)P_rel(rj); l ≠ 0: complete Gauss sum of a quadratic with leading coefficient 3tl/2 ≢ 0
  modulo the odd prime M, |G| = √M exactly; |C_*| ≤ √M by positivity. Lifts unique (12a < M, 2N − 1 < M).
- **Lemma 6:** z(j)³ ≡ 3j³, nonzero, so |z|³ ≥ M − 3J₀³ ≥ Z₀³, same for differences; i-th positive value ≥ iZ₀;
  Jordan; total ζ(2)(M/(NZ₀))². Large j: hexagon column sum re-derived (formula matches), angle ranges correct;
  Σ_{z≠0} P_rel = M/N − 1.
- **Theorem A / threshold:** my `check2/myanal.py` (own bounds, separate sin bounds for the two angles) gives the same
  uniform threshold **654,387,561** (g(1 − E) = 1.0000111 there, 0.9999720 one below); `anal.py` reproduced. Pointwise
  with exact a, N, B at M = 654,387,561: 1.0000115. 3·500³ + 650³ = 649,625,000 ≤ M_an.
- **Corollary arithmetic:** max(u, v) ≤ U − 1 < 0.13m ⇒ w > (m+1)/5 − 0.13m > 0.07m; M ≥ 367,001 ⇒ m ≥ 1,101,003 ≥
  1,101,000 and M > 343,543; hypotheses of XII-8 Thm 3 (m = 3M, M prime, a ≠ c ∈ 𝒦₃, u + v = L) match. The general
  ⌈13m/100⌉ − 1 ≤ L − ⌈7m/100⌉ argument in §0 is correct.

## Audit of the computations

| item | result |
|---|---|
| (a) what a witness asserts | low record (j_c, j_s): digit j_c of the b-adic −x³/m³ equals digit j_s of x²/m², j_c ∈ [3, U−1], j_s ∈ [2, U−1] ⇒ a repeat at step max(j_c, j_s) ≤ U − 1 ⇒ J ≤ U − 1. High (i_c, i_s): cube digit index i_c ∈ [z₃, U−5] equals square digit index i_s ∈ [z₂, U−4] ⇒ the forced set at u = U repeats ⇒ K ≤ U − 1. Both ends of every digit have their own record. |
| the 43 | 2 × 68,017,748 = 136,035,496 = 136,035,453 + 43; my fail list is identical to the author's (43 lines, max M = 5,059); my exact ends: 10 genuine (M ∈ {103,…,619}), 33 artefacts; the 10 with M ≥ 631 all have end < U |
| (b) primes | my segmented sieve (`check2/myver.c`): every block equal to `blocks.ver`; total 34,010,340 in [101, 654,400,000); π(10⁸) − 25 = 5,761,430 reproduced; 34,009,688 ≥ 5,077 consistent; coverage [101, 654,400,000) without gap, 66 blocks; checksum Σ M mod 2⁶⁴ = 10,821,697,118,132,878 (per block in `check2/myver_blocks.txt`) |
| (b) class | every record: 0 < x' < M, 3x'³ ≡ t = ±1, distinct, count 2 / 6 / 0 (Euler criterion); independently **Cantor–Zassenhaus roots for 25,879 primes** (12,905 with M ≡ 1 mod 3; 52,132 digits; all primes in [5,077, 25,077) and [654,380,000, 654,400,000) plus a hash sample of ≈1/1500 across the range): 0 disagreements (`check2/roots.py`) |
| (c) witnesses | **all 136,035,453** re-verified by `check2/myver.c` (68,017,748 digits, every block), digits from Lemma 1 with b^{±n} mod m^e both by binomial expansion and by plain modular exponentiation (equal on every end); 0 bad (exceeds the 200,000-digit / 200-block request) |
| (c) exact ends, definitional | `check2/myends.c` (carry recurrences / long division only): 520 digits with 10⁷ ≤ M < 10⁸: 0 ends ≥ U, max 0.1109·m; 26 digits with 5.13·10⁸ ≤ M < 6.544·10⁸ (5 above 6.54·10⁸): 0 ends ≥ U, max 0.1064·m (`mid.out`, `big.out`) |
| (d) small M | every class digit, 5 ≤ M < 5,077: 1,314 digits; equal to the author's `small_ends.out` on 1,312 (the two others: SLIP 5, M = 5, 11). 631 ≤ M < 5,077: 563 primes, 373 with digits, 1,102 digits, all ends < U, max 0.12587·m (M = 1,009, x' = 676). 27 digit-ends ≥ U, all M ≤ 619; M = 619, x' = 477: K = 244 ≥ U = 242 confirmed |
| (e) `check.py` (copy, my dir) | all sections, TOTAL FAILURES 0. **C:** 2,893 criterion pairs (M = 101, 211, 401, 557) all digit-equal. **D:** 32 digit-ends, 60,978 support points, all in region (3) and windows; end-to-end 2 solutions with equal digits. **E:** 12 configurations, max |C_direct − C_Fourier| = 7.8·10⁻¹⁴; C₀, C_*, |G| = √M bounds hold. A: 226,596 + 288 comparisons, 0 failures; G: M_an reproduced; H: 1,080 witnesses |
| author's runs | `kill_big.out` finished: no end ≥ U, max 0.08992·m. `esq.out`: M = 10⁶ (three roots) and 100,869,311 done; 6.55·10⁸ still running at 17:46 UTC. PROOF §7 does not yet match them (SLIP 1) |

## What I did not check

- The C12 reduction (nice ⇒ u ≤ K(a), v ≤ J(c), u + v = L) and the definitions of J, K as the right ends for it
  (taken from `DAN12/C12` and XII-8, checked elsewhere).
- XII-8 Theorem 3 itself (taken as checked twice; G1 inherited).
- The outside consultation's chirp lemma / certificate (not used by the proof).
- PROOF §10 (judgement, not claimed).
- Lean: none.

Nothing of mine is left running on eventeo (checked 17:46 UTC); the author's files and PIDs 490867/490869 untouched.
