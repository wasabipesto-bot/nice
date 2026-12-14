# XII-13, referee B: second independent check of `PROOF-v1.md` (2026-12-14, 21:43–22:19 UTC)

## Verdict

**No ERROR found. No GAP that affects a statement. Four SLIPs (all cosmetic or presentational).** Theorems R, D and C
hold as stated, given their cited inputs ([C12], [N], [X5.n], [X7.1], [X7.R], [X8.2], [X8.5], [X10.n]), hypothesis (H)
and the two finite computations (Computation T = `thresholds.py`, Computation X = `compX.sh`). The two places the author
asked to be attacked first both hold: the sublattice lemmas (§6, Lemmas 15, 16 and the sizes of Theorem A1) are right
line by line and on 196 exact digit-ends; the main term at h = m in Theorem B is real, correctly kept, and the
certificate still closes. My independent re-implementations of the class lists, of (★₁) and of the Theorem B bound
reproduce every list and every threshold of `thresholds.out` exactly (to the integer).

## The theorems as I would sign them

m = 3M, M prime, E = ⌈7m/100⌉, U = ⌈13m/100⌉, L = ⌈(m + 1)/5⌉, 𝒮 = ∪_{1≤|t|≤6} (1; t) (x = 3x′, 3x′³ ≡ t mod M),
𝒦₃ = (1; ±1). (H)(M): every x ∈ 𝒦₃(3M) has J(x), K(x) ≤ L − E.

- **Theorem D.** For every prime M ≥ 2,000,000, all a ≠ c in 𝒮(3M) (either order), every split u + v = L with
  min(u, v) ≥ E: [a]^u [c]^v is not nice. (Unconditional apart from XII-8's Theorem 2 and Lemma 5.)
- **Theorem C.** For every prime M ≥ 44,184,955 with (H)(M), the base 3M + 1 has no nice two-run number. With
  Theorem E of XII-12 as input: for every prime M ≥ 44,184,955, unconditionally (Corollary C′).
- **Theorem R.** For every prime M ≥ 3,700,000 with (H)(M): a nice two-run number [a]^u [c]^v must have a digit x on
  its own side (x = a with K(a) ≥ E, or x = c with J(c) ≥ E) with (a) 3 ∤ x in one of the 158 classes listed at
  3,700,000, or 3 | x in one of (2; ±1, ±3, ±5), (3; ±1, ±2, ±4) with M below that class's M_A; (b) if M ≥ 10,819,336:
  3 ∤ x in one of the 49 classes listed at 7,875,024 and either x violates P* or |τ(x)| ≤ 22 with M below its
  threshold; (c) with Computation X₂ (part of the statement): x satisfies P*, |τ(x)| ∈ {1, 2, 4, 5, 7, 8, 10, 11, 13,
  14, 16, 17, 19, 20, 22} and M below that τ's threshold.

I would sign them in exactly this form; the text's statements are the same.

## My assembly of Theorem C (case by case)

*Disclosure:* the proof file came into my context in one read, so §10 was in front of me before I wrote this. I wrote
the case list below from the statements of §0 only and then compared; it matches §10 with no missing case.

Let n = [a]^u [c]^v be nice, a ≠ c, u, v ≥ 1, u + v = L, u ≤ K(a), v ≤ J(c) ([C12]); a ≠ 0 (leading digit),
c ≠ 0 since J(0) = 0.

1. **Digits in T0 ∖ {0} = {m, M, 2M}.** K(m) = 2, J(m) ≤ 1; for M, 2M: gcd(x², m) = M, so run ≤ 3 + 4 = 7 by
   [X8.2c]. Run ≤ 7 ≤ E − 1.
2. **Digit outside 𝒮, 1 ≤ x ≤ m − 1, M ∤ x (S2): end on its side ≤ E − 1.**
   - 3 | x: if an end ≥ E, Prop. A at M₃ puts x in (1; ±1…±4), (2; ±1), (2; ±3), (3; ±1), (3; ±2); outside 𝒮 leaves
     the four with q⁰ ∈ {2, 3}, all closed at 7/100 by Theorem A3 (M_A ≤ 7,875,024 ≤ M₃); 3, m − 3 ∈ 𝒮 so the
     exception of A3 does not arise. 
   - 3 ∤ x ∈ {1, 2, m − 1, m − 2}: Lemma E.
   - 3 ∤ x, other, satisfies P*: τ(x) ≡ x (mod 3) so 3 ∤ τ; |τ| ≥ 23: Theorem B(a) (M ≥ M_B); |τ| ∈ {11, …, 22},
     3 ∤ τ: Theorem B(b) (all thresholds ≤ 40,292,185 < M₃); |τ| ≤ 10: Theorem A1 (P* ⊇ the A1 profile; all thresholds
     ≤ M₃, τ = ±10 equal to M₃).
   - 3 ∤ x, other, violates P*: an end ≥ E puts x in one of the 32 classes at M₃ (Prop. A, which needs no profile);
     then x is one of 1, 2, m − 1, m − 2 (the 84 zero integers) or a digit of Computation X, whose ends are short by
     exhibited witnesses.
3. **Digit in 𝒮 (S1): end ≤ L − E.** 𝒦₃: (H). (1; ±t), 2 ≤ t ≤ 6: Theorem A3 at 13/100 (M ≥ 2,276,752) gives
   ≤ U − 1 ≤ L − E ([Q]); x ∈ {3, m − 3} (the profile exceptions of (1; ±3)): Lemma E.
4. **Pair types.** If one digit is in case 1 or 2, its run is ≤ E − 1, the other run is ≥ L − E + 1 > 7, so the other
   digit is not 0 and not in T0; if it is outside 𝒮 its run is ≤ E − 1 < L − E + 1, if in 𝒮 its run is ≤ L − E:
   contradiction either way. (This covers: 𝒦₃ with anything outside 𝒮; (1; ±t) with anything outside 𝒮; two digits
   outside 𝒮; the special digits 1, 2, m − 1, m − 2 (outside 𝒮) and 3, m − 3 (in 𝒮); M | x.)
5. **Both digits in 𝒮** (both in 𝒦₃; one in 𝒦₃ and one (1; ±t); two (1; ±t) digits; a + c = m or not): both runs
   ≤ L − E, so both ≥ E, and Theorem D (either order, every split) says n is not nice.
6. **Ceilings.** [Q]: L − E ≥ U − 1 and 2(E − 1) < L hold for every m (re-derived; the integer step is right).
   Every "≤ bar − 1" conclusion is from a window of length C = ⌈βm⌉, matching E and U exactly.

Comparison with §10: the same cases; the author uses (S2) only for the two digits of n, as I do. No pair type is missing.

## Findings

### ERROR
None.

### GAP
None that affects a statement. (The nearest thing is SLIP 2 below: the τ < 0 case of Lemma 16 is one sentence.)

### SLIP
1. **Two different values for the largest integer of Computation X.** §9 says |D| ≤ 36,203,715,441 (this is the true
   maximum, 4·2084³ + 625, which I re-derived); `thresholds.out` §1 prints "largest |integer| ≤ 36338714816" (the sum of
   the two separate maxima, 4·2084³ + 60³·25²). Both are < M₃², so nothing depends on it; the file and the text
   should say the same thing.
2. **Lemma 16, τ < 0 (§6):** "let τ > 0 (else replace 𝔡 by −𝔡)". The construction is symmetric (an interval of
   length λ inside a monotone traverse, distance to 0), so it is true, but 𝒜 is defined from d⁻, d⁺ asymmetrically
   and the reader has to check that only d⁺ − d⁻ matters. My experiment builds the window directly for both signs
   (98 digit-ends with τ < 0): it exists with W ≤ (1 − λ₃)m in every case.
3. **[F] of §5 reports "cases 1/2/3"** for Lemma 10, whose proof has two cases (case 2 has two sub-choices).
   Cosmetic.
4. **"The words" (§10) does not say a ≠ 0.** The leading digit of n is non-zero by definition, so nothing is missing;
   it is a one-word omission next to "c ≠ 0".

## What I re-derived by hand

- **§6 in full (the new part).** Lemma 14(a)–(d) (including the ω < 0, ρ = 0 corner and θ ∈ (−1, 2)); Lemma 15(i):
  𝔡_j = m(κ − 1) + ρ_k + σ*, κ = e_j + δ ∈ {−1, 0, 1}, |e_j| ≤ 2, ι = z + e_j ∈ [1, m − 2], the γ thresholds z ≥ Λ + 3 /
  z ≤ Λ − 4, and all six sub-cases (κ ∈ {−1, 0, 1} × ε ∈ {0, 1}) of the Lemma 9 argument re-done with m in place of
  M, including the two impossible ones; (ii) the identity C(a + 3n, 2) = C(a, 2) + 3na + 9C(n, 2) + 3n, the jump e_j
  absorbed in κ (the polynomial Q⁰ uses η_{k₀} only), C(n, 2)-coefficient 3τ prime to M; (iii) p̄, A₀, δ′, and
  N_p = 3z′ + ϱ − δ ⇔ u_{p′} = z′ + δ′ with 0 ≤ z′ + δ′ ≤ M − 1. Lemma 16: both cases, δ ∈ {−1, 0, 1}, the count
  ⌊λm/|τ|⌋ of progression points in a closed window inside the hull. Sizes: T₁ ≥ λM/(2|τ|) − ½, T₂ ≥ αM/2 − 7/6,
  T₃ ≥ λ₃M/2 − 2 (the text's −1, −2, −4 are weaker, so safe); the residues of 𝒜 in the class ϱ form an arc of ≥ λ₃M − 3
  residues of ℤ/M (the map z ↦ (z − ϱ)/3 preserves cyclic order since m = 3M); the excluded z′ ∈ {0, M − 1} give
  ≤ 4 pairs (≤ 2 n per z′ in a window shorter than M, one p′ per n), so √M + 8 is conservative. The congruence
  counted is Q′(n) ≡ A₀ − δ′ + p′s (mod M), [X7.R] with α = 3τ. ε̄_S: the Lipschitz constant π for sinc² (true max
  ≈ 1.7), the κ factor via sin x ≥ x − x³/6, monotonicity in M of each piece. (★₁) and the constants λ, λ₃ for
  every τ (the table of §6 is right; τ = ±10: λ = λ₃ = (1 + D̃)/4 = 0.425).
- **The main term at h = m.** Lemma 3 (j = 3: mφ(k) ≡ Xk/m + X/m², linear phase of slope τ/m, |U(m)| = D_T(τ/m)
  exactly). Lemma 18: for j = 3 the factor e(−3a/3) = 1, so the Hann transform peaks at r = 0 where |K_T(0)| = T: the
  main term c(−m/b) ≈ h(½) = (2/π)/(3/4) = 0.8488 per side is not cancelled, and the K_T bound for r ≠ 0 uses
  |centred residue of rs mod m| ≥ |ν_M(r)|. So |P(m)|, |Q(m)| ≤ (h(½) + 3·10⁻⁵ + ērr′₃)/(1 − ērr₀) = 0.91669 each,
  c̄₃ = w̄₃·0.91669² = 0.42016 (w̄₃ ≈ 2F(1) = ½); the measured 0.7205 is 0.849², i.e. h(½)², so the main term is
  the whole of it. The certificate still closes because the resonant factor is D_T(τ/m) ≈ sinc²(0.035τ), small for
  |τ| ≥ 23 (0.0517 at 23; 23 is the worst of 23…400 and |τ| > 400 is bounded by 1/((α − 6/m₀)·400)²); for
  11 ≤ |τ| ≤ 22 it closes only once the non-resonant term drops below ½ − 0.0017 − 0.42·D̄(τ); for |τ| ≤ 10 it would
  need M ≥ 3.9·10⁸ (τ = 1), hence §6.
- **Theorem B's constants.** Lemma 17 (b′), (c′) (the 2.41·10⁻⁵ + 10⁻⁶ < 3·10⁻⁵ budget; the envelope shift by j/3);
  Ξ from ℓ_aℓ_b = (m² − 1)/4; the bound on |U(jM)| for 3 ∤ j (Lemma 3 via [X5.7], r = 3, the two far t give ≤ 9/T²).
- **Classification for G = 3.** Lemmas 1–6 line by line (the j = ±6 terms, h = 0 term ½, the dichotomy with
  10·3B/T < 1, ϱ_p = i|τ|/m because i|τ|/m ≤ 300/601 < ½, τ ≡ q⁰x (mod 3) so 3 ∤ τ, the j = 3 term for q⁰ > 1 bounded by
  1/(36B²)), w_j ≤ w̄_j, the uniform S₃, S₁ (T/M and T/m windows of length 3/M₀, 3/m₀; κ increasing), Lemma 4.
- **Exact counting for 3 | x (§5).** Lemma 7 (a)–(d), Lemma 7′, Lemma 8 (the jump in e_n, α = 3yq⁰²), Lemma 9 (all
  cases; c° + e ∈ [−4, 6] ⊂ [−6, 8]), Lemma 10 (the coset spacing 3/q⁰ + 3t/M via the permutation i ↦ ai mod q⁰,
  a₁ + a₂ ≤ g + 3t/M), sizes, Lemma 13 (the three valuation arguments; for q⁰ = 1, |t| ≤ 6 only t = ±3, ν = 3r,
  x ∈ {3, m − 3}; t = ±6 gives 108, not a cube), step 1 of Theorem A3 (D₀ ≥ D_∞ − ε_g), (★). I did not recompute
  the eleven M_A (the first check did; my class lists contain the same eleven classes).
- **Theorem D.** Hypotheses of [X8.2] for every pair of 𝒮 and every split: G = 3 divides a³, a²c, ac², c³ (3 | a, c);
  m ∤ a², c² (gcd = 3); T₁ ≤ L/4 < M; M ∤ X; θ = 7/100 ≤ w/m, w ≤ L/2. Lemma 19: X₇ = 27a′²(3c′ − 2a′), the cube
  identity 27j³t_a²t_c ≡ (η + 2jt_a)³, 729,000 + 970,299 = 1,699,299 < M, t_a²t_c a cube with |t| ≤ 6 only for
  |t_c| = |t_a| (checked all 36 pairs by hand), then c′ ≡ ±a′. Lemma 20 (mod 3m = 9M). The generic bound
  (2.5)(42.858/360)² + E(0.07, 3, m) = 0.0354 + 0.2072 at M = 2·10⁶; the family's resonant part by my own estimate
  0.0645 (|t| = 1: sinc² ≤ 0.047 on [1.05, 1.5], ≤ 0.0167 on [2.1, 3], …) against the text's 0.06442.
- **Lemma E**: x = m − 2 both ends (the a ≥ 8r + 8, a < 16r + 20, a ≡ 0 mod 4 steps, the window C = 4r + 9), the
  closed form of F(k) for x = m − c, the D(k) = a ∓ [·] rules; the x = 3 expansions. The c = 3 ends I only read.
- **Computation X's logic**: q⁰²ν³ ≡ r³τ₀² (mod M); the 84 zeros (60 for τ₀ = 1, 24 for τ₀ = 8: 4r < 100 ⇔ r ≤ 24)
  and that they give only x ∈ {1, 2, m − 1, m − 2}; |D| < M₃² so one prime factor ≥ M₃ at most; trial division up
  to |D|/M₃ leaves exactly that prime; uniqueness of the digit per (class, sign, r, ν, M).
- **Thresholds and monotonicity**: every one of the inequalities (Ē_d, S₃, S₁, (★), (★₁), 𝔅) has its M-dependence
  pointing the right way, and the constants fixed at M₀ (λ, λ₃, ε̄_S, ērr, c̄₃) are valid for every larger M (each is
  a bound that only improves with M). Double precision: the smallest relative excess, 1.15·10⁻⁹ ((★₁), τ = 10, at M₃),
  is 10⁵ times the rounding error of a 120-term sum; I reproduced it (1.147·10⁻⁹).

**Only read:** the cited inputs ([X7.1], [X7.R], [X8.2], [X8.5], [X10.6], [X10.8], [X10.9], [X10.1w], [X5.n]) as
stated; (H) / Theorem E; Lemma E for c = 3; Theorem R(c)'s Computation X₂ and the §11 bridge (not part of C).

## Experiments (all scripts and outputs in `checkB/`)

1. **Independent re-implementation of Computation T and (★₁)** (`myclass.py` → `myclass.out`, written from §3, §6
   without opening `lib13.py`): the lists at 3,700,000, 7,875,024 and 44,184,955 are identical to `thresholds.out` §1
   (12 / 9 / 8 classes with 3 | x; 88 + 37 + 21 + 12, 34 + 15, 23 + 9 classes with 3 ∤ x, value for value), and the
   A1 thresholds for |τ| = 1, 2, 4, 5, 7, 8, 10 are 13,462,067; 15,909,335; 23,376,453; 28,974,204; 37,509,678;
   40,438,505; **44,184,955** (ratio at M₃: 1.0000000011; at M₃ − 1: 0.99999999).
2. **Independent recomputation of Theorem B's bound** (`mycert.py` → `mycert.out`): ērr₀ = 0.033728,
   ērr⁽²⁾ = 0.040509, Ξ = 1.114415, resonant j ≠ 3 part 0.00174, |P(m)| bound 0.916692, c̄₃ = 0.420162; thresholds
   for |τ| = 11, 13, 14, 16, 17, 19, 20, 22, 23 equal to the text's (40,292,185 … 11,272,682; M_B = 10,819,336), τ = 23
   the worst of 23…400. (A first version with a sloppier h₂ at w = 1, 2 moved several thresholds by +1: the
   thresholds are sharp to the integer, as §12 says; the text's values are the right ones for the stated bounds.)
3. **The sublattice lemma against exact digits** (`sublat.py` → `sublat.out`): 10 primes 20,011 … 80,021, 14 digits
   per |τ| ∈ {1, 2, 4, 5, 7, 8, 10} (both signs, all three δ occurring), both ends: **196 digit-ends**. Exact digits by
   b-adic and long division of big integers (not by [N], [X5.1]). Lemma 14(d) holds on all sampled positions; the
   Lemma 16 window exists with W ≤ (1 − λ₃)m in 196/196; the sizes T₁, T₂, T₃ fit; **every solution of the congruence
   on the sublattice is a real collision (0 violations), and the weighted congruence count equals the weighted count
   of true collisions on the rectangle in 196/196**; |count − (T₁²/M)S₂| ≤ 0.035·√M·T₁T₂T₃ (Lemma R's bound with
   room).
4. **Exact ends of every listed digit** (`endsB.c`, run on eventeo; definitional long division for the high end,
   [X5.1]/[N] for the low end; the program agrees with a pure big-integer implementation of [C12]'s definitions,
   `refends.py`, on **every digit** of M = 101, 337, 1009): candidates = every 3 | x with |q⁰·3x′³ mod M| ≤ 6
   (q⁰ ≤ 5) and every 3 ∤ x with |q⁰x³ mod m| ≤ 160 (q⁰ ∈ {1, 2, 4, 5}), a superset of every list. Primes above M₃:
   44,184,971; 44,186,147 (the first exceptional prime of Computation X); 50,000,017; 73,000,003; 120,000,007. Between:
   3,700,001; 5,000,011; 7,875,031; 9,000,011; 10,819,307. 6,490 digits (`analyze_listed.out`): **no digit outside 𝒮
   has an end ≥ E; no (1; ±t), 2 ≤ t ≤ 6, digit reaches U; every 𝒦₃ end ≤ L − E.** Largest ends: 3 ∤ x ≤ 0.0008·m;
   3 | x outside 𝒮 ≤ 0.0006·m; (1; ±2) 0.0536·m (M = 5,000,011); 𝒦₃ 0.0711·m (M = 9,000,011, above E, below L − E).
5. **Every digit, three primes** (eventeo, `eventeo_out/all_*.txt`): M = 500,009, 1,000,003, 1,100,009 (6.3·10⁶
   digits, both exact ends each). Only three digits reach m/25, all at M = 1,000,003 and all in 𝒦₃ (0.0741·m,
   0.0514·m, 0.0713·m); everything else is < m/25 < E. No long end outside the lists.

eventeo: one process at a time under `nice -n 10` and `timeout`, about 18 minutes of CPU in all; ivory: each run
under the rule-2 wrapper, a few seconds each. Nothing of mine is left running on either machine.

## What I did not check

- (H) / Theorem E of XII-12; the cited lemmas of XII-2, XII-5, XII-7, XII-8, XII-10 beyond their statements.
- The eleven M_A of Theorem A3 by recomputation (re-derived the method and the inequality only).
- Computation X itself (the factoring, the 99,634 digits, the 199,268 witnesses) and Computation X₂, the bridge, the
  prober `probe3.c`: not re-run, not sampled. My experiment 4 probes one exceptional prime (44,186,147) by exact ends.
- Lemma E for c = 3 by hand (only read; its bounds hold on M = 337, 1009 and on the three all-digit primes).
- The family bound 0.06442 of Theorem D to all digits (my estimate agrees to 3 · 10⁻⁴).

## Against the first check

(Written after everything above; `CHECK.md` opened only now.)

**Agreement.** Same verdict: no ERROR, no missing case in the assembly of Theorem C, the two named places (§6 and the
frequency h = m) sound. Same SLIP on the two values of the largest integer of Computation X (its SLIP 2, my SLIP 1).
Our independent class lists and A1 thresholds agree with each other and with the text to the integer.

**What I found that it did not.**
- It lists the Hann constants of Theorem B (ērr₀, ērr⁽²⁾, ērr_j, ērr′₃, c̄₃) as not recomputed (its GAP 2). I
  recomputed them from the text (experiment 2): 0.033728, 0.040509, (0.036375, 0.037505, 0.041842, 0.045266), 0.036918,
  c̄₃ = 0.420162, Ξ = 1.114415, and all Theorem B thresholds come out identical. **Its GAP 2 is closed by this check.**
- The converse direction of the sublattice count: on 196 digit-ends the weighted congruence count equals the weighted
  count of true collisions on the rectangle (no collision is missed, not only no false one).
- Every digit (both exact ends) at three primes (M = 500,009, 1,000,003, 1,100,009): no long end outside 𝒦₃; its
  search took every digit only of the listed classes plus 10 random digits per prime.
- SLIPs 2–4 (Lemma 16's one-sentence τ < 0 case; "cases 1/2/3" for a two-case proof; a ≠ 0 not said). All cosmetic.
- Sensitivity: a perturbation of order 10⁻⁸ in one constant (my first, sloppier h₂) moved several Theorem B
  thresholds by +1. This is consistent with the stated margins (10⁻⁹ at the threshold) and is not an error, but it
  shows the thresholds are sharp to the integer: any later change to a constant must re-run `thresholds.py`.

**What it found that I did not.**
- The full re-verification of Computations X and X₂ with its own witness checker and independent enumeration on
  2,200 primes each, and the audit of the bridge run (the threshold 10,819,336 for Theorem C given the run): I did
  not touch these.
- A3's eleven thresholds recomputed (I re-derived the method only).
- Lemma E at 400 primes; the h = m measurement on 2,200 real digit-ends; the counterexample search on 300 primes up
  to 9.9·10⁸ and the candidate-word statistic (largest (K(a) + J(c))/L = 0.921).
- Its SLIP 1 (PROOF.md stale after the bridge run) and SLIP 3 (the ⌊A/3⌋ step for the arc of z′, which I re-derived
  in the same way but did not flag).

**Disagreement (classification only).** Its GAP 1 (thresholds are least integers of double-precision inequalities,
margins down to 1.15·10⁻⁹): I would not call this a gap. Each inequality is a sum of at most a few hundred terms of
size ≤ 1; the double-precision error is ≤ 10⁻¹³ relative, 10⁴ below the smallest margin; and the margin grows by about
1/(2M) per unit of M above each threshold, so nothing near the threshold is at risk. A rational or interval
re-evaluation would be a formality. On the family bound of Theorem D it got 0.27191 against the text's 0.27163 with a
cruder grid; my rough estimate of the resonant part (0.0645) is on the text's side; both are far below ½.
