# XII-10: the residual classes of m = 9M: sketch and kill tests (written 2026-12-14 10:36 UTC, before any run and before any proof)

Not a proof. The kill tests and their rules are fixed here first. Notation of `PUSH24/XII9/PROOF.md`:
m = 9M, M prime, b = m + 1, E = ⌈0.0885·m⌉; J, K the two ends; a digit x with 3 | x is x = 3x′,
x′³ = 3M·c + y (0 ≤ y < 3M), x′² = M·q₂ + s′ (0 < s′ < M), and its class is (q⁰; t): q⁰·y = 3M·a + t, gcd(a, q⁰) = 1.
A digit with 3 ∤ x has class (q⁰; τ): q⁰·(x³ mod m) = a·m + τ.

## 0. What is to be shown

For every prime M ≥ (threshold of the class), no digit of the class has J ≥ E or K ≥ E.
Classes: 3 | x: (2; ±3), (4; ±1), (4; ±3), (6; ±3), (8; ±1); 3 ∤ x: (2; ±τ), (4; ±τ), (8; ±τ) of the list of XII-9.

## 1. The mechanisms I expect (to be proved or killed)

**A. 3 | x (exact counting).** With 3yk + c = M·η_k + ρ_k (0 ≤ ρ_k < M) the cube digit at position k should be

  D(k) = 9·z_k + c̄_k + γ_k,  z_k = (3y·C(k,2) + c·k + ⌊η_k/9⌋) mod M,  c̄_k = η_k mod 9,  γ_k = [z_k ≥ M − ρ_k] (up to one value of z),

and the square digit y_p = 9·u_p + ρ_S + [u_p ≥ σ*], u_p an arithmetic progression modulo M with step s′
(low end: ρ_S = (−q₂ − 1) mod 9, σ* = s′; high end: ρ_S = q₂ mod 9, σ* = M − s′). The "coset phase" of the cube,
Θ(k) = (3yk + c)/M mod 9, moves by 3t/M per q⁰ steps inside a residue class of k modulo q⁰, and the q⁰ classes are
9/q⁰ apart. A cube digit and a square digit with the same z can be equal only when |Θ(k) − σ_S| < 1 (mod 9),
σ_S = ρ_S + 1 − σ*/M, and then on an arc of z of measure 1 − |Θ(k) − σ_S|. On a rectangle (window of n in
k = k₀ + q⁰n, half-width T₁) × (window of square positions, half-width T₂) × (arc of z, half-width T₃) where the
match is constant, Lemma R of XII-7 gives a collision once

  (T₁²/M)·Σ_p w₂(p)·w₃(u_p) > (√M + 4)·T₁T₂T₃.

Expected worst-case rectangles (over the starting phase), with g = 9/q⁰ − 3|t|E/(q⁰M) the part of the comb's
period not swept in the window: T₁·T₃ ≈ Π·M²/(12|t|), Π = ((1 − g/2)/2)², T₂ ≈ 0.398·M. Predicted thresholds before
losses: (2; ±3) 1.5·10⁶, (4; ±1) 1.6·10⁷, (4; ±3) 3.7·10⁵, (6; ±3) 2.5·10⁵, (8; ±1) 1.2·10⁵. (XII-9 §8 estimated
4·10⁵ for (2; ±3) and (4; ±1); my count of the worst phase is less favourable.)
The count of squares in the arc, Σ_p w₂(p)w₃(u_p) ≈ T₂²T₃²/M, needs: r·x′² mod M is not small for small r.

**B. 3 ∤ x ("Lemma V").** In the certificate replace the median split by weights: α_i ∝ φ_a(a_i) on the a_i ≥ θ,
β_j ∝ φ_b(b_j) on the b_j < θ, θ ≈ m/2, φ a Hann window on its arc. Then |V(h)| = |P(h)||Q(h)| still holds and the
mass bound becomes b·‖α‖₂‖β‖₂ (≈ 1.5·(b/n₂) for Hann windows). For h = jM, 9 ∤ j,
P(jM) = Σ_i α_i e(−jM·a_i/b) has no main term: its Fourier expansion on ℤ/m only meets the frequencies (r − jM)·s/m,
and ‖(r − jM)s/m‖ ≥ |ν_M(r)|/m with ν_M(r) the centred residue of r·x² modulo M. So

  |P(jM)| ≤ [Σ_r c(r − j′)·min(1, m/(2T·|ν_M(r)|))] / [1 − (the same sum with j = 0, r ≠ 0)],  c = Hann transform, j′ = jM/b,

and the certificate closes the class when Σ_j w_j·r_j^(−1/2)·D_j·|P(jM)||Q(jM)| + 1.5·Ē₁(m)·(1 + …) < ½.
The digits with a small ν_M(r), r ≤ R₀, satisfy q⁰²ν³ ≡ r³τ² (mod M); for q⁰ ∈ {2, 4} the integer q⁰²ν³ − r³τ² is never 0,
so they exist only for the finitely many primes dividing it: an explicit finite list of (M, digit), each checked by
an exact probe.

## 2. Kill tests (rules fixed now)

**KT-A (the five classes with 3 | x).** Bases: 220 primes M: the first prime after each of 200 equally spaced points of
[100,000; 1,777,000] and after each of 20 equally spaced points of [20,000; 100,000). For every digit of the five
classes (both signs) and both ends:
1. the exact end (definitional recurrences, capped at E): J, K;
2. the digit forms of §1.A at 400 random positions per digit and end (cube and square), against the definitional
   digits;
3. the rectangle chosen by the rule of §1.A (the residue class and window maximising (Δ_b − Δ_a)(1 − W)); the
   weighted count C of solutions of z_n ≡ u_p + δ in it, the main term (T₁²/M)·Σ w₂w₃, the bound (√M + 4)·T₁T₂T₃; and
   for every solution found, whether the two real digits are equal.
Above m ≈ 1.6·10⁷: the same on 6 primes near M = 2·10⁶, 5·10⁶, 10⁷, 2·10⁷, 5·10⁷, 10⁸ with ends from an exhibited
collision (my own big-integer code), not exact ends.

Rules.
- (K1) If any class digit at M ≥ 500,000 has an exact end ≥ E: the statement of §0 is false for that class;
  reported at once, the proof for that class stops.
- (K2) If a solution of the congruence inside a rectangle that the rule calls matched is not a real collision,
  or a digit form fails: the mechanism is wrong; reported at once; no proof is written on it.
- (K3) If |C − main| > √M·T₁T₂T₃ + 4T₁T₂T₃ anywhere: Lemma R or its use is wrong; reported at once.
- (K4) If for a digit whose hypotheses hold (M above the threshold I will claim for its class, ν_M(r) not small)
  main ≤ bound: the claimed threshold is wrong; it is raised until the test passes on all 220 bases, and that is
  said.
- Recorded whatever the outcome: per class the largest end/m, the smallest ratio main/bound and where, the
  smallest Σ w₂w₃/(T₂²T₃²/M).

**KT-B (the classes with 3 ∤ x).** The same 220 primes. For every digit of the classes (2; ±τ), (4; ±τ), (8; ±τ) of
XII-9's list at M₀ = 10⁶, both ends:
1. |P(jM)|, |Q(jM)| for j = 1, …, 17, 9 ∤ j, with the Hann weights of §1.B (C, double precision), the bound of
   §1.B computed from the digit's own ν_M(r), r ≤ R₀, and Z, ‖α‖₂ against their bounds;
2. the same with the median split (|P||Q| as in XII-9), for comparison;
3. exact ends of the digit (capped at E).
Above m ≈ 1.6·10⁷: 6 primes as in KT-A, quantities 1 and an exhibited collision.

Rules.
- (K5) If any such digit at M ≥ 500,000 has an exact end ≥ E: §0 is false for its class; reported at once.
- (K6) If a measured |P(jM)| or |Q(jM)| exceeds the bound of §1.B for that digit (beyond rounding 10⁻⁹), or Z, ‖α‖₂
  violate theirs: Lemma V is wrong as stated; reported at once.
- (K7) If for a digit with no small ν_M(r) the certificate sum with the measured |P||Q| is ≥ ½ at a prime M above
  the threshold I will claim: the threshold is wrong and is raised.
- Recorded: per class the largest measured Σ_j w_j r_j^(−1/2)|P||Q| against what the proof needs; how many digits
  per base have a small ν_M(r).

**KT-C (the prober, before it is used for anything).** Its decisions (collision exhibited inside the window of
length E) on every digit of ℛ(m) for 200 primes below 1,777,778 against the class-restricted run of XII-9 (which
discarded every digit), each exhibited collision re-checked with big integers from the definitions; and on 20
primes with m > 1.6·10⁷ against big-integer ends. Rule: one wrong collision (two digits that are not equal, or a
position outside the window) and the prober is not used.

## 3. Results (added 2026-12-14 12:16 UTC and later, after the runs; nothing above was changed)

**KT-A** (`ktA.py` → `ktA.summary`; eventeo, one process, 10:43–12:15 UTC; 220 primes M from 20,011 to 1,777,031;
6,288 digit-ends of the five classes).
- **K1: no kill.** No class digit has an exact end ≥ E, at any M of the list. Largest exact end/m (M ≥ 500,000; all M):
  (2; ±3) 0.06105; 0.06212 — (4; ±1) 0.03785; 0.03897 — (4; ±3) 0.01299; 0.01494 — (6; ±3) 0.00112; 0.00578 —
  (8; ±1) 0.00094; 0.00357. (Laws: 5/81 = 0.0617 and 1/27 = 0.0370 for the first two.)
- **K2: no kill.** No digit form failed (400 random and 30 definitional positions per digit and end); every one of the
  307,748,311 solutions of the congruence inside a matched rectangle is an equality of two real digits (600 more had
  z ∈ {0, M − 1}, the values the proof exempts); the matched condition held at every sampled point.
- **K3: no kill.** Largest |C − main|/((√M + 4)T₁T₂T₃) = 0.129. (Lemma R's bound is never approached: the true error is
  about a tenth of it.)
- **K4.** The proof-type rectangle wins (main > bound) on every digit-end with M ≥ M_A: (2; ±3) 96 digit-ends, smallest
  ratio 1.27; (4; ±3) 644, 1.15; (6; ±3) 1,472, 1.05; (8; ±1) 1,400, 1.64. (4; ±1): no M of the list is ≥ 16,161,395; the
  largest M of the list with main ≤ bound is 1,768,583 (ratio falls to 0.05 at M = 32,003). No threshold was raised.
- The prediction of §1.A about the worst phase is confirmed to three digits: smallest (Δ_b − Δ_a)(1 − W) observed
  0.0763, 0.0076, 0.1489, 0.1796, 0.0863 against Π = 0.0735, 0.0075, 0.1486, 0.1795, 0.0861.
- Σ w₂w₃/(T₂²T₃²/M) ∈ [0.9999, 1.0000] for every digit except (m ± 3)/2 in (8; ±1): 0.977 and 1.025.
- Deviation from §1.A: the proof exempts z ∈ {0, 1, M − 2, M − 1} (8 pairs), not {0, M − 1} (4), so its inequality has
  √M + 8; the test used √M + 4 and compared the real digits for every z ∉ {0, M − 1}.

**KT-B** (`ktB.c` → `ktB.summary`; 10:51–11:50 UTC for the sums, exact ends 11:56–12:01; the same 220 primes;
36,738 digits of the 27 classes of XII-9's list at 10⁶).
- **K5: no kill.** No end ≥ E. The largest end of any of these digits is 0.0048·m (at M = 24,001); per class the largest is
  0.003–0.005·m and occurs at M ≤ 56,003 (the summary keeps one maximum per class).
- **K6: no kill.** No measured Z, ‖α‖₂², |P(jM)|, |Q(jM)| above its bound of Lemma 9 (three progressions per digit, 16
  frequencies); the largest measured/bound is 0.92 (a digit of (8; ±1) with x ≡ ±1/2 mod M), so the bound is nearly
  attained when ν_M(r) is small.
- 2,070 of the 36,738 digits have a small ν_M(r) relative to the profile N of Theorem B (most at small M, where N_r is
  not small against M; 1,320 of them are in the class (8; ±1), which contains the digits x ≡ ±1/2 mod M).
- With the measured |P|, |Q| and norms the largest right side of (W) per class is 0.714 at M = 504,521 and 0.502–0.507 at
  M ≈ 1.0·10⁶ for the classes (2; ·), (4; ·) (resonant part ≤ 0.0001 in those rows; 0.012 for one digit with a small
  relation at M = 24,001): it is the non-resonant term. So with measured values (W) fails from about M = 1.03·10⁶ on;
  with the proved bounds, from 1,777,778.
- With the median split (every fifth prime, 7,236 digits): |V(jM)| ≤ 0.007 on the classes (2; ·), (4; ·), 0.05 on (8; ±1).
  So the truth does not need the Hann weights; the proof does.
- **K7:** no prime of the list is ≥ 1,777,778; see the six large primes below.

**The six large primes** (M = 2,000,003; 5,000,011; 10,000,019; 20,000,003; 50,000,017; 100,000,007): 
KT-A (`ktA_big.summary`; 12:15–12:45 UTC; 144 digit-ends of the five classes; rule "largest product" and the uniform
rule up to M = 20,000,003, the rectangle of the proof of Lemma 4 with its exact sizes at 50,000,017 and 100,000,007 —
a deviation from "the same" made for the running time, 11 minutes at 10⁸ as it is):
- K2, K3: no kill. 98,478,167 solutions of the congruence, each an equality of two real digits; largest
  |C − main|/bound 0.086.
- K4: main > bound on every digit-end with M ≥ M_A: (2; ±3) 28 digit-ends, smallest ratio 2.07; (4; ±3) 28, 2.86;
  (6; ±3) 32, 2.83; (8; ±1) 40, 6.69; **(4; ±1): 8 digit-ends at M = 20,000,003, 50,000,017, 100,000,007 (≥ 16,161,395),
  smallest ratio 1.51**; at M = 10,000,019 < M_A(4, 1) the ratio is 0.997 (uniform rule) and 1.01 (largest product), at
  2,000,003 and 5,000,011 below 1: the threshold of (4; ±1) is where the theory puts it.
- Ends: every one of the 72 digits has an exhibited collision in both ends (`probe`: 43 to 68 cube digits per base for
  all 12 digits and both ends).
KT-B (`ktB_big.summary`; 12:01–12:17 UTC; 582 digits of the 16 classes of Theorem B):
- K6: no measured value above its bound (largest measured/bound 0.22).
- **K7: no kill.** For the 1,152 digit-ends without a small ν_M(r) the right side of (W) with the measured |P|, |Q| and norms
  is at most 0.3585 (at M = 2,000,003; the resonant part is below 10⁻⁶). Six digits have a small ν_M(r): the class (2; ±29) at
  M = 20,000,003, where x² ≡ 171 (mod M); that prime and those six digits are in the list of Computation X (`exc.out`:
  `X 2 29 1 171 20000003`; `exc_probe.S.out`: n = 6, und = 0), as they must be.
- Ends: every digit has an exhibited collision in both ends (about 2,000 cube digits per base for 90–108 digits).

**KT-C** (`ktC.py` → `ktC.summary`; 91 s): the prober is used. 200 primes below 1,777,778 (35,916 digits of XII-9's ℛ(m)):
every digit-end decided, the `S` lines identical to XII-9's class-restricted run in cut, count and checksum, 71,832
witnesses re-checked from the definitions, 0 wrong. 20 primes with m > 1.6·10⁷ (M up to 5,000,011; 2,364 digits): all
decided, 0 wrong witnesses, and the exact big-integer ends (none ≥ E; largest 0.0606·m) agree with the witnesses.

## 4. Addendum: Theorem D (added 2026-12-14 11:35 UTC, while the kill tests were running)

The class (4; ±1) came out of §1.A with a threshold of 1.6·10⁷ (the worst phase leaves a window of Δ-length 0.087).
I then added a middle-of-the-word argument for pairs containing a digit of (4; ±1) (PROOF §8, Theorem D), which was not in
this sketch. **No kill test was fixed for it in advance**; what was done, after the bound was computed:
- `check.py` Q: at 26 primes from 4,775,447 to 10⁹ every ordered pair of digits of (4; ±1) ∪ 𝒦₉ (1,088 pairs): the
  least distance d_j(X₇) of a generic pair is 255,393 (the proof needs 486), the exact Φ is ≤ 0.041 (generic) and
  ≤ 0.260 (a + c = m);
- `check.py` R: on six words at M = 4,775,447 (the family a + c = m, a digit of 𝒦₉ with one of (4; ±1) in both orders; two
  splits each, with min(u, v) at and near 4m/45 − 3.8), with the exact digits of n², n³ in the two windows (XII-8's digit
  forms, re-tested against big integers on 5,129 digits of small words): the square window of the longer run and the cube
  window of the designated segment share at least 320,907 digit values in every word.
A reader should treat Theorem D as less tested than Theorems A and B: its premise was not put at risk before the proof.
