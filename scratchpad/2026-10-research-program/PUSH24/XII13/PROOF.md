# XII-13: the bases b = 3M + 1, M prime: everything except the class pairs (2026-12-14, 17:05–18:13 UTC)

*Independently checked 2026-12-14 (`CHECK.md`: no error; the checker's own case-by-case assembly of Theorem C matches §10; class lists, thresholds and the bounds of Theorem D recomputed; all 199,268 and 524,508 witnesses of the exceptional digits verified by its own code; a counterexample search on 300 primes from 4.42·10⁷ to 9.9·10⁸ with exact ends: none). **The bridge run that this text calls "not run" was run on 2026-12-14 after the maintainer allowed it** (`bridgeB.out`, `bridgeB.sample`: every prime 10,819,336 ≤ M < 44,184,955, 1,956,491 primes, 24,414,730 digits, no digit-end undecided) and audited by the checker (its own prime count; its own digit lists and exact ends on 6,000 primes of the range). **So the threshold of Theorem C is M ≥ 10,819,336.** The checked text is kept unchanged as `PROOF-v1.md`; this file differs from it only by this note. To be read into the text below: every sentence saying "not run" for that bridge or "no independent check" is superseded; the thresholds are evaluated in floating point with margins down to 1.15·10⁻⁹ (the checker reproduced each to the integer); §9 and `thresholds.out` state different bounds for |D| (harmless); the step behind "λ₃M − 3" is not written out. The hypothesis (H) is Theorem E of `PUSH24/XII12` (checked once). Still to compute for the family: the class-restricted prober on 3,700,000 ≤ M < 10,819,336 and all digits below. Note added 2026-12-14 19:03 UTC.*

*Third reading 2026-12-15 (`CHECK-C.md`; note added 04:23 UTC): proved as stated. Filled here: §10 now says a ≠ 0 (the
setting of [C12]). The sentences of §0, §11 and §12 that say the finite range was not run, or that no independent check
exists, are marked as superseded by the notes above. The Hann constants behind Theorem B's thresholds (margin about
3·10⁻⁷ at M_B, so M_B depends on their sixth digit) were recomputed only by the second referee (`CHECK-B.md`, experiment 2,
`checkB/mycert.py`, from the definitions of h, h₂), who reproduced every Theorem B threshold to the integer; the first and
third readings did not recompute them.*

**What is reached.** Under the hypothesis **(H)** on the class 𝒦₃ (the other prover's statement, §0), for every prime
**M ≥ M₃ = 44,184,955** the base b = 3M + 1 has no nice two-run number (Theorem C). For the primes
3,700,000 ≤ M < M₃ a reduction is proved (Theorem R): a nice two-run number must contain a digit of an explicit
list of classes whose own end is ≥ ⌈7m/100⌉; an exact prober for those digits is written, validated and costed (§11).

With Theorem E of `PUSH24/XII12` ((H) for every prime M ≥ 631; finished and independently checked while this was
being written: `PUSH24/XII12/CHECK.md`, 17:55 UTC; I have read its statement, not re-verified it) Theorem C becomes:
**for every prime M ≥ 44,184,955 the base 3M + 1 has no nice two-run number** (Corollary C′, §10).

**What is not reached.** (i) (H) itself is assumed, not proved here. (ii) The finite range below M₃ is designed and
costed but **not run** when this was written (run since: the notes at the top): 1,956,491 primes 10,819,336 ≤ M < M₃ where, after Computation X₂ (run), only the digits with
x³ ≡ ±τ, τ ≤ 22, are left (Theorem R(c); about 7 minutes of CPU, measured on three slices; its launch was declined
by the harness, so it stayed a design); 451,955 primes 3,700,000 ≤ M < 10,819,336 for the prober on the 158 + 6
listed classes (about 1.1 core-hours); and 234,732 primes 333,334 ≤ M < 3,700,000 where no classification is
available at the bar 7/100 and every digit has to be examined (about 232 core-hours of the exact program of XII-6).
(iii) Nothing is in Lean. No independent check of this file had been made when it was written (three since: the notes at the top).

**The goal as posed is true on all the data** (kill test KT-0, §12: 199 bases, m from 10⁵ to 1.59·10⁷, every digit): the
largest end of a digit outside 𝒦₃ is 0.0565·m (class (1; ±2), law m/18), below the bar 0.07·m; no digit with 3 ∤ x
reaches m/25. But it is **not what is proved**: for the class (1; ±2) exact counting reaches the bar 0.07 only from
M ≈ 3.2·10⁹. What is proved instead is the weaker form (G′) of `SKETCH.md` §0, which is enough: the classes
(1; ±t), 2 ≤ t ≤ 6, have ends < 0.13·m (exact counting, from M = 2,276,752), and their words die in the middle
(Theorem D).

**The two places I would attack first.**
1. **§6, Lemma 15 and Lemma 16 (digits with 3 ∤ x and x³ ≡ τ mod m, |τ| ≤ 10; new here, no model in XII-10).** The claim
   that along the positions k ≡ k₀ (mod 3) the cube digit is 3z′ + ϱ shifted by the carry, with z′ an exact quadratic
   modulo M, *across* the places where ⌊(τk + P)/m⌋ jumps (the jump is absorbed in κ = e + δ), and that the square
   positions p ≡ p̄ (mod 3) carry u = z′ + δ′. The threshold M₃ = 44,184,955 is the one of τ = ±10 in this lemma
   (window λ, arc λ₃); an error in λ₃ = 1 − λ − max(0, g)/2 moves M₃.
2. **§7, the frequency h = m = 3M in Theorem B.** For m = 3M the weighted certificate has one resonant frequency
   with a main term: |P(m)||Q(m)| ≈ 0.72 is real (measured 0.7205), and the term is 0.42·D_T(τ/m). Everything with
   3 ∤ x rests on (a) Lemma 18's extension to j = 3 (the main term c(−m/b) is kept, not cancelled), (b) D_T(X₀/m)
   being small unless x³ ≡ τ with |τ| ≤ 22, and (c) the classes |τ| ≤ 22 being caught one by one (certificate for
   11 ≤ |τ| ≤ 22, exact counting for |τ| ≤ 10). If (a) lost a term the threshold M_B = 10,819,336 and the list of
   small τ would change.

(Theorem D is short and rests on XII-8's checked Theorem 2; its new step is the integrality argument of §8.)

Everything below is proved here line by line, except the inputs marked **[C12]**, **[N]**, **[X2.8]**, **[X5.n]**,
**[X7.1]**, **[X7.R]**, **[X7.X]**, **[X8.n]**, **[X10.n]** (§1: exact statements and the hypotheses I checked) and the
hypothesis **(H)**. Two finite computations are part of the results: the class lists and thresholds
(`thresholds.py` → `thresholds.out`, 40 s), part of Proposition A and Theorems A3, A1, B, D, C; the exceptional
primes and the probe of their digits (`compX.sh` → `exc.summary`, `exc_probe.summary`, 1 minute), part of Theorem C.
Every lemma has a test in `check.py` (part letters in brackets; output `check.out`).

## 0. Setting and results

b = 3M + 1, m = b − 1 = 3M, M prime (M ≥ 1,000 throughout, so m is odd, 3 ∤ M), L = ⌈b/5⌉, e(z) = exp(2πiz),
‖z‖ the distance to ℤ, [a]_n the residue of a in [0, n), "centred residue" the residue in (−n/2, n/2].
J(x), K(x) are the ends of [C12]. f(z) = sinc²(2z)/(1 − 4z²), F = f̂ (F(t) = (2 − |t| + sin(π|t|)/π)/4 on |t| ≤ 2),
D_T(z) = (sin πTz/(T sin πz))² = sinc²(Tz)·κ(z), κ(z) = (πz/sin πz)².

**E := ⌈7m/100⌉ (the bar), U := ⌈13m/100⌉.** For every m: L − E ≥ U − 1 and 2(E − 1) < L. [Q] (L ≥ (m + 1)/5 and
E < 0.07m + 1 give L − E > 0.13m − 0.8, so the integer L − E is ≥ ⌊0.13m − 0.8⌋ + 1 ≥ ⌈0.13m⌉ − 1, the integer ⌈0.13m⌉ − 2
being < 0.13m − 0.8; and 2(E − 1) < 0.14m < L.)

**Digits.** T0: x ∈ {0, m, M, 2M}. 3 | x: x = 3x′, 0 < x′ < M; then gcd(x², m) = gcd(x³, m) = 3 and

  3x′³ = M·c + y (1 ≤ y ≤ M − 1),  3x′² = M·q₂ + s′ (1 ≤ s′ ≤ M − 1),

so x² = m·q₂ + 3s′ and x³ = 3m·c + 9y. 3 ∤ x (and M ∤ x): x is a unit modulo m, x² = m·q₂ + s, and
**τ(x)** := the centred residue of x³ modulo m, x³ = P·m + τ(x). **ν_M(r)** := the centred residue of r·s′
(3 | x), resp. of r·x² (3 ∤ x), modulo M.

**Classes.** 3 | x: the class (q⁰; t), 1 ≤ q⁰ ≤ 5, t ≠ 0, is the set of x = 3x′ with q⁰·y = M·a + t, gcd(a, q⁰) = 1
(in words: 3q⁰x′³ ≡ t (mod M) in lowest terms; equivalently q⁰x³ ≡ 9t (mod 9M)). **𝒦₃(m) = (1; ±1)** (XII-8).
3 ∤ x: the class (q⁰; τ), q⁰ ∈ {1, 2, 4, 5}, τ ≠ 0, is the set of x with q⁰·(x³ mod m) = a·m + τ, gcd(a, q⁰) = 1.

**𝒮(m)** := the union of the classes (1; ±t), 1 ≤ t ≤ 6 (digits x = 3x′ with x³ ≡ 9t (mod 9M), 1 ≤ |t| ≤ 6).

**Hypothesis (H)** (the other prover, `PUSH24/XII12`; not checked by me): *for the prime M in question, every digit
x ∈ 𝒦₃(3M) has J(x) ≤ L − ⌈7m/100⌉ and K(x) ≤ L − ⌈7m/100⌉.* (Theorem E of XII-12 states J, K ≤ ⌈13m/100⌉ − 1 for every
prime M ≥ 631, which implies it; `PUSH24/XII12/CHECK.md` reports no error.)

**Proposition A (classification at 7/100).** Let M₀ ∈ {3,700,000; 7,875,024; 44,184,955}, M ≥ M₀ prime, and x a
digit with M ∤ x and J(x) ≥ E or K(x) ≥ E. Then x lies in a class listed in `thresholds.out` §1 for M₀ (the three
lists are in §3). For M₀ = 3,700,000:
3 | x: (1; ±t), t ≤ 6; (2; ±1), (2; ±3), (2; ±5); (3; ±1), (3; ±2), (3; ±4) — 3 ∤ x: 158 classes up to sign
(q⁰ = 1: 88 values |τ| ≤ 149; q⁰ = 2: 37 values ≤ 139; q⁰ = 4: 21 values ≤ 61; q⁰ = 5: 12 values ≤ 22). For
M₀ = M₃: 3 | x: (1; ±t), t ≤ 4; (2; ±1), (2; ±3); (3; ±1), (3; ±2) — 3 ∤ x: (1; ±τ) for the 23 values |τ| ≤ 34 prime
to 3, and (2; ±τ), |τ| ∈ {1, 5, 7, 11, 13, 17, 19, 23, 25}. *The lists are the output of a computation that is
part of the proposition.* (For M₀ < 3,600,000 the certificate says nothing about digits with 3 ∤ x.)

**Theorem A3 (3 | x; exact counting).** Let (q⁰; t) be one of the classes below and M ≥ M_A(q⁰, |t|) prime. Then every
digit x of the class, x ∉ {3, m − 3}, has **J(x) ≤ ⌈βm⌉ − 1 and K(x) ≤ ⌈βm⌉ − 1**, with

| class | bar β | M_A | | class | bar β | M_A |
|---|---|---|---|---|---|---|
| (2; ±1) | 7/100 | 7,875,024 | | (1; ±2) | 13/100 | 1,251,367 |
| (2; ±3) | 7/100 | 7,209,225 | | (1; ±3) | 13/100 | 576,831 |
| (2; ±5) | 7/100 | 5,461,959 | | (1; ±4) | 13/100 | 1,018,154 |
| (3; ±1) | 7/100 | 7,093,566 | | (1; ±5) | 13/100 | 1,584,431 |
| (3; ±2) | 7/100 | 3,511,365 | | (1; ±6) | 13/100 | 2,276,752 |
| (3; ±4) | 7/100 | 4,920,412 | | | | |

*The thresholds are the output of `thresholds.py` (part of the theorem).* M_T3 := 7,875,024, M_S1 := 2,276,752.
(For comparison, not used: at the bar 7/100 the same method gives (1; ±3) from 49,236,708, (1; ±4) from 10,422,035,
(1; ±2) only from 3,169,612,328; and 𝒦₃ at 13/100 from 1,237,368,087.)

**Theorem A1 (3 ∤ x, x³ ≡ τ small; exact counting on the sublattices modulo 3).** Let |τ| ∈ {1, 2, 4, 5, 7, 8, 10} and
M ≥ M_{A1}(|τ|) prime, M_{A1} = 13,462,067; 15,909,335; 23,376,453; 28,974,204; 37,509,678; 40,438,505; 44,184,955.
Let x be a digit with 3 ∤ x, τ(x) = ±|τ| and |ν_M(r)| ≥ 100 for 1 ≤ r ≤ 60. Then J(x) ≤ E − 1 and K(x) ≤ E − 1.

**Theorem B (3 ∤ x; weighted certificate with the discrepancy lemma).** Let M ≥ 5,333,334 be prime and x a digit with
3 ∤ x, M ∤ x, and |ν_M(r)| ≥ N_r for 1 ≤ r ≤ 24,

  **N = (2085, 1619, 1405, 994, 510, 290, 230, 174, 143, 121, 102, 91, 79, 72, 64, 59, 54, 50, 46, 43, 40, 38, 36, 34).**

(a) If |τ(x)| ≥ 23 and M ≥ M_B = 10,819,336, then J(x) ≤ E − 1 and K(x) ≤ E − 1.
(b) If |τ(x)| = 11, 13, 14, 16, 17, 19, 20, 22 and M ≥ 40,292,185; 27,908,346; 23,825,265; 18,214,206; 16,286,252;
13,562,574; 12,610,727; 11,272,682 respectively, the same holds.
*Rests on the computed bounds of `thresholds.out` §4 (part of the theorem).*

**Theorem D (the middle of the word for pairs of 𝒮).** Let M ≥ M_D = 2,000,000 be prime, a ≠ c digits of 𝒮(3M),
u + v = L and min(u, v) ≥ ⌈7m/100⌉. Then n = [a]^u [c]^v is not nice: two square digits of the longer run coincide,
or a square digit of the longer run equals a cube digit of a designated middle segment (X₇ = 3a²c − 2a³ if
a + c ≠ m; X₅ or X₃ if a + c = m). *Rests on Theorem 2 and Lemma 5 of XII-8 and on computed bounds
(`thresholds.out` §3: Φ ≤ 0.24265 for generic pairs, ≤ 0.27163 for a + c = m).* For a, c ∈ 𝒦₃ this is Theorem 3 of
XII-8 again (from M = 2,000,000 instead of 367,000).

**Lemma E (six special digits).** For m = 3M, M ≥ 1,000 prime: J(1) = 0, K(1) = 7; J(2) ≤ 1, K(2) = 7; J(3) ≤ 2,
K(3) = 7; J(m − 1) ≤ 1, K(m − 1) = 7; J(m − 2) ≤ 2√((m − 3)/2) + 2, K(m − 2) ≤ 4√((m + 3)/2) + 4;
J(m − 3) ≤ 3√(4m/27) + 8, K(m − 3) ≤ 6√(4m/27 + 2) + 3. All are ≤ E − 1 for m ≥ 10⁴.

**Computation X (the exceptional digits; part of Theorem C).** Let P* be the profile P*_r = max(N_r, 100) for
r ≤ 24, P*_r = 100 for 25 ≤ r ≤ 60. The digits x with 3 ∤ x of the 32 classes listed at M₃ that violate P*
(|ν_M(r)| < P*_r for some r ≤ 60) at a prime M ≥ M₃, other than 1, 2, m − 1, m − 2, exist for exactly 48,030 primes
(44,186,147 ≤ M ≤ 36,203,714,791); they are 99,634 digits, and each of them has J(x) ≤ E − 1 and K(x) ≤ E − 1 by an
exhibited equality of a cube digit and a square digit inside each end (199,268 witnesses, all re-checked).

**Theorem C.** Let M ≥ M₃ = 44,184,955 be prime and **assume (H) for this M**. Then the base b = 3M + 1 has no nice
two-run number. More precisely, under (H): (S1) every digit x, 1 ≤ x ≤ m − 1, M ∤ x, has J(x), K(x) ≤ L − E;
(S2) every such digit outside 𝒮(m) has J(x), K(x) ≤ E − 1; (S3) no word [a]^u [c]^v with a ≠ c in 𝒮(m) and
min(u, v) ≥ E is nice. (H) is used only for (S1) on 𝒦₃.

**Theorem R (reduction below M₃).** Let M ≥ 3,700,000 be prime, assume (H) for this M, and let n = [a]^u [c]^v be
nice in base 3M + 1. Then n has a digit x (x = a with K(a) ≥ E, or x = c with J(c) ≥ E) such that
(a) 3 ∤ x and x is in one of the 158 classes listed at 3,700,000; or 3 | x, M < 7,875,024 and x is in one of
(2; ±1), (2; ±3), (2; ±5), (3; ±1), (3; ±2), (3; ±4) with M < M_A of that class;
(b) if moreover M ≥ 10,819,336: 3 ∤ x, x is in one of the 49 classes listed at 7,875,024 (q⁰ = 1: 34 values
|τ| ≤ 50; q⁰ = 2: 15 values ≤ 43), and either x violates P* or τ(x) = ±τ with τ ≤ 22 and M below the threshold of τ
in Theorems A1, B;
(c) (with Computation X₂, §11: a finite computation that is part of this statement) if M ≥ 10,819,336: 3 ∤ x,
x satisfies P*, τ(x) = ±τ with τ ∈ {1, 2, 4, 5, 7, 8, 10, 11, 13, 14, 16, 17, 19, 20, 22}, and M is below the threshold
of τ (13,462,067; 15,909,335; 23,376,453; 28,974,204; 37,509,678; 40,438,505; 44,184,955; 40,292,185; 27,908,346;
23,825,265; 18,214,206; 16,286,252; 13,562,574; 12,610,727; 11,272,682). So for 40,438,505 ≤ M < 44,184,955 only the
digits with x³ ≡ ±10 (mod m) are left.

**Measured only (not part of any proof):** the kill test KT-0 (§12).

## 1. Inputs (cited; hypotheses checked)

- **[C12]** (`DAN12/C12/SKETCH.md`; `PUSH24/XII2/PROOF.md` §0): if n = [a]^u [c]^v is nice then u + v = L, v ≤ J(c),
  u ≤ K(a). J(x) is the largest v ≤ L − 1 such that the low v digits of the b-adic x²/m² and −x³/m³ are 2v distinct
  values; K(x) the largest u ≤ L − 1 such that the forced digits (digits z₂+1 … u−3 after the point of (x/m)²,
  digits z₃+1 … u−4 of (x/m)³; z₂ ≤ 1, z₃ ≤ 2 the numbers of leading zeros) are distinct, K ≥ 7 by convention.
  J(0) = 0, J(m) ≤ 1, K(m) = 2 (`PUSH24/XII5/PROOF.md` §0).
- **[N]** (Lemma N(i) of `PUSH24/XII2/PROOF.md`; every b ≥ 3, 1 ≤ x < m): with X = x³,
  F(k) := X·C(k, 2) + X·k/m + X/m² and **D(k) := ⌊b·{F(k)/m}⌋** for k ∈ ℤ, digit j ≥ 1 after the point of (x/m)³ is
  D(j − 1), and digit j ≥ 0 of the b-adic −x³/m³ is D(−j − 1).
- **[X5.1]** (Lemma 1 of `PUSH24/XII5/PROOF.md`; x² = q₂m + s): digit p ≥ 2 of the b-adic x²/m² is N + [N ≥ s],
  N = [(p + 1)s − q₂ − 1]_m; digit j ≥ 1 after the point of (x/m)² is N + [N + s ≥ m], N = [q₂ + (j − 1)s]_m.
- **Windows of an end** (from [C12], [N], [X5.1]; as in `PUSH24/XII10/PROOF.md` §1): *if a cube position
  k ∈ [−C, −1] and a square position p ∈ [2, C − 1] of the low end have the same digit, then J(x) ≤ C − 1; if a
  cube position k ∈ [2, C − 5] (digit k + 1 of (x/m)³) and a square position j ∈ [2, C − 3] of the high end have the
  same digit, then K(x) ≤ C − 1* (C ≥ 9).
- **[X5.2]–[X5.5], [X5.7]** (`PUSH24/XII5/PROOF.md` §§1–4, as restated in XII-7 §1, XII-9 §1, XII-10 §1). If
  J(x) ≥ C or K(x) ≥ C (C ≥ 7), T := ⌊(C − 5)/2⌋ ≥ 1: there are 2T − 1 consecutive square positions with digits
  y_p ≡ A + l_p (mod b), l_p = [l + p·s]_m, and 2T − 1 consecutive cube positions k₀ − T + 1, …, k₀ + T − 1 with
  digits ⌊b{φ(k)}⌋, φ(k) = F(k)/m, all pairwise distinct; a_i, b_j (0 ≤ i, j < T) as there (low end: A = s + 1,
  a_i = [(T + 1 + i)s − q₂ − 1]_m; high end: A = −s, a_i = [q₂ + (z₂ + T + i)s]_m; b_j = [js]_m). F ≥ 0, F(0) = ½,
  F nonincreasing on [0, 2], F′ ≥ −½, F(2 − s) ≤ π²s³/24. For integers a, r ≥ 1 with gcd(a, r) = 1 and r odd:
  e((a/r)·C(k, 2)) = Σ_{t mod r} c_t·e(tk/r) for all k ∈ ℤ, |c_t| = r^(−1/2).
- **[X7.1]** (Theorem 1 of `PUSH24/XII7/PROOF.md`, form (i) of its proof). m = G·M, M prime, M ∤ x, C ≥ 7,
  T = ⌊(C − 5)/2⌋, 1 ≤ T ≤ M, J(x) ≥ C or K(x) ≥ C, d = gcd(x³, m), n₂ = ⌈T/2⌉,
  U(h) := Σ_κ w_T(κ)·e(h·φ(k₀ + κ)), w_T(κ) = (T − |κ|)₊/T², and a function V with V(0) = 1, |V| ≤ 1:
  Σ_{h ∈ Mℤ, |h| < 2b} F(h/b)·e(−h/(2b))·V(h)·U(h) ≤ (√(m/d)/T)·(b/n₂ − ½) + π²/(12b³).
  Here G = 3, M ≥ 3,700,000, T < M (T < 0.11·M).
- **[X7.R]** (Lemma R of `PUSH24/XII7/PROOF.md` §6; M an odd prime). Q(t) = α·C(t, 2) + βt + γ with integers α, β, γ,
  M ∤ α; integers s, c with M ∤ s; 1 ≤ T₁, T₂, T₃ ≤ M; w₁(t) = (T₁ − |t − t₀|)₊, w₂(p) = (T₂ − |p − p₀|)₊ on ℤ,
  w₃(y) = Σ_{y′≡y (M)} (T₃ − |y′ − y₀|)₊ on ℤ/M. Then
  |Σ_{t,p} w₁(t)w₂(p)w₃(Q(t))·[Q(t) ≡ c + ps (mod M)] − (T₁²/M)·Σ_p w₂(p)w₃(c + ps)| ≤ √M·T₁T₂T₃.
- **[X7.X]** (Lemma X of XII-7; b ≥ 9): J(1) = 0, K(1) = 7, J(m − 1) ≤ 1, K(m − 1) = 7.
  **[X2.8]** (Lemma 8 of XII-2; b > 50): J(2) ≤ 1, K(2) = 7.
- **[X8.2]** (Theorem 2 of `PUSH24/XII8/PROOF.md`; independently checked there). m = G·M, M prime, n = [a]^u [c]^v,
  u + v = L, w = min(u, v) ≥ 5, W = L − w, T₁ = ⌊(w − 3)/2⌋, T₂ = ⌊(W − 3)/2⌋, n₂ = ⌈T₂/2⌉; G | a³, a²c, ac², c³; a
  designated segment with cube X (X₁ = 3ac² − 2c³ and X₇ = 3a²c − 2a³ for every split; X₅ = a³ + 3ac² − 6a²c for
  u ≥ v; X₃ = c³ − 6ac² + 3a²c for u < v), M ∤ X, T₁ ≤ M, d = gcd(X, m); m ∤ a² (u ≥ v), m ∤ c² (u < v). If the square
  digits of the window of the longer run are pairwise distinct and none equals a cube digit of the window of the
  segment, then ½ ≤ Φ := 2·Σ_{j=1}^{2G−1} F(jM/b)·D_{T₁}(jX/(Gm)) + (√(m/d)/T₁)·(b/n₂ − ½) + 3π²/(4b³).
- **[X8.5]** (Lemma 5 of XII-8): if moreover G | X, θ ≤ w/m, w ≤ L/2, 0 < θ ≤ 1/10, (1/5 − θ)m > 3.8, the
  non-resonant part of Φ is at most E(θ, G, m) := 8·√(m/G)·(m + 1)/((θm − 4)·((m + 1)/5 − θm − 4)), decreasing in m;
  the resonant part is at most 2·Σ_j F(jM/b)·min(1, (c_G/d_j(X))²), c_G := G·m/(θm − 5), d_j(X) := the distance from
  j·X to the nearest multiple of G·m; and Σ_{j=1}^{2G−1} 2F(jM/b) ≤ G − ½ + 4G/b.
- **[X8.2c]** (Lemma 2(c) of XII-8): if n = [a]^u [c]^v is nice and m ∤ a², then u ≤ m/gcd(a², m) + 4; if m ∤ c²,
  then v ≤ m/gcd(c², m) + 3.
- **[X10.1w]** (Theorem 1w of `PUSH24/XII10/PROOF.md`; any m = G·M, M prime, M ∤ x, C ≥ 7, T = ⌊(C − 5)/2⌋ ≤ M, end
  ≥ C). θ real; α, β probability vectors with α_i = 0 unless a_i ≥ θ, β_j = 0 unless b_j < θ;
  P(h) := Σ_i α_i·e(−h·a_i/b), Q(h) := Σ_j β_j·e(−h·b_j/b), V(h) := e(−hA/b)·P(h)·conj(Q(h)), ρ = √(m/d)/T:
  Σ_{h∈Mℤ, |h|<2b} F(h/b)·e(−h/(2b))·V(h)·U(h) ≤ ρ·(b·‖α‖₂‖β‖₂ − ½) + π²/(12b³).
- **[X10.6]** (Lemma 6 of XII-10; M an odd prime, s′ a unit modulo M, 1 ≤ T₂, T₃ ≤ M, triangles w₂, w₃ with any
  centres, c ∈ ℤ, 1 ≤ R < M/2 − 1, 1 ≤ N_r ≤ |ν(r)| for r ≤ R, ν(r) the centred residue of r·s′):
  S₂ := Σ_p w₂(p)·w₃(c + p·s′) satisfies |S₂ − T₂²T₃²/M| ≤ ε_S·T₂²T₃²/M,
  ε_S := Σ_{1≤|r|≤R} (F_{T₃}(r/M)/T₃²)·min(1, 1/(T₂·sin(πN_{|r|}/M))²) + (M − T₂)/(T₂·T₃²·sin²(π(R + 1)/M)),
  F_T(z) = (sin πTz/sin πz)².
- **[X10.8]** (Lemma 8 of XII-10, the Hann window on ℓ residues; c(ζ), c₂(ζ), h, h₂ as there). (a) the closed
  form of c(ζ) (no hypothesis). The proofs of (b)–(d) give, for every real ζ and ℓ ∈ {(m − 1)/2, (m + 1)/2}:
  |c(ζ) − h(ℓζ/m)| ≤ (4 + 2π|ζ|)/ℓ, |c₂(ζ) − h₂(ℓζ/m)| ≤ (16 + 6π|ζ|)/(3ℓ), |h′| ≤ 0.934, |h₂′| ≤ 0.73; for
  2/ℓ < |ζ|/m ≤ 0.011: c(ζ) ≤ env(|ζ|) := 8.005/(π|ζ|(ζ² − 4.000001)) (m ≥ 1.6·10⁷); the terms with
  |ζ|/m > 0.011 sum to < 10⁻⁸; and (d): Σ_{R₀<|r|<m/2} c₂(r) ≤ 2·Σ_{r>R₀} 128.01/(π(r − 4.000001)⁵) + 10⁻⁸ for R₀ ≥ 6.
- **[X10.9]** (Lemma 9 of XII-10, "Lemma V"; m = G·M, G ≥ 2, M > G prime, s a unit modulo m, a_i = [a₀ + i·s]_m,
  0 ≤ i < T, φ a Hann window on ℓ residues, j = 0 or G ∤ j, j′ = jM/b, 1 ≤ R₀ < M, 1 ≤ N_r ≤ |ν_M(r)|):
  |Σ_{i<T} φ(a_i)·e(−jM·a_i/b) − [j = 0]·T·ℓ/(2m)| ≤ (T·ℓ/(2m))·err_j,
  err_j := [j ≠ 0]·c(−j′)/(T·sin(π/G)) + Σ_{1≤|r|≤R₀} c(r − j′)·min(1, m/(2T·N_{|r|})) + Σ_{R₀<|r|≤m/2} c(r − j′),
  and |Σ φ(a_i)² − 3Tℓ/(8m)| ≤ (3Tℓ/(8m))·err⁽²⁾, err⁽²⁾ := Σ_{1≤|r|≤R₀} c₂(r)·min(1, m/(2T·N_{|r|})) + Σ_{R₀<|r|≤m/2} c₂(r).

## 2. The certificate at the resonant frequencies

**Lemma 1.** Let m = 3M, M prime, M ∤ x, C ≥ 7, T = ⌊(C − 5)/2⌋ ≤ M, and J(x) ≥ C or K(x) ≥ C. Then

  ½ ≤ Σ_{j=1}^{5} 2F(jM/b)·|U(jM)| + (√(m/d)/T)·(b/n₂ − ½) + 3π²/(4b³).  (∗)

*Proof.* In [X7.1] the multiples of M with |h| < 2b are jM, |j| ≤ 6 (6M = 2m < 2b < 7M). The term h = 0 is ½; h and
−h give conjugate terms and |V| ≤ 1; for j = ±6, F(2m/b) = F(2 − 2/b) ≤ π²/(3b³). So
½ − Σ_{j=1}^{5} 2F(jM/b)|U(jM)| − 2π²/(3b³) ≤ (√(m/d)/T)(b/n₂ − ½) + π²/(12b³). ∎

**Lemma 2 (3 | x: linear phases).** If x = 3x′, then for every j ∈ ℤ and every window, |U(jM)| = D_T(j·y/M).
*Proof.* jM·φ(k) = (j/3)·F(k) = j·(X/3)·C(k, 2) + (jX/(3m))·k + jX/(3m²) with X/3 = 9x′³ ∈ ℤ, and
X/(3m) = (3mc + 9y)/(3m) = c + y/M. So e(jMφ(k₀ + κ)) = e(jMφ(k₀))·e(κ·j·y/M), and Σ_κ w_T(κ)e(κz) = D_T(z). ∎ [B1]

**Lemma 3 (3 ∤ x).** Let 3 ∤ x and ϱ_p := ‖p·x³/m‖. For j ∈ {1, 2, 4, 5}:

  |U(jM)| ≤ 3^(−1/2)·Σ_{t mod 3} D_T(t/3 + jX/(3m)) ≤ 3^(−1/2)·[D_T(ϱ_j/3) + 18/T²],

and **|U(3M)| = D_T(τ(x)/m)** exactly.
*Proof.* j = 3: mφ(k) = F(k) ≡ Xk/m + X/m² (mod 1), a linear phase of slope X/m ≡ τ/m. For 3 ∤ j:
jMφ(k) = (jX/3)·C(k, 2) + (jX/(3m))·k + const with gcd(jX, 3) = 1; [X5.7] with r = 3 gives the first bound. Put
z = jX/(3m); 3z = jX/m = N + ε with N ∈ ℤ, |ε| = ϱ_j ≤ ½. For t ≡ −N (mod 3), ‖z + t/3‖ = ϱ_j/3; for the two other
t, ‖z + t/3‖ ≥ (1 − ϱ_j)/3 ≥ 1/6 and D_T ≤ 1/(2T·‖·‖)² ≤ 9/T². ∎ [B2: both inequalities, equality attained.]

**Lemma 4 (the non-resonant part).** Let 0 < α < 1/5, C = ⌈αm⌉, T = ⌊(C − 5)/2⌋. Then (αm − 6)/2 ≤ T ≤ (αm − 4)/2,
n₂ ≥ T/2, and

  (√(m/d)/T)(b/n₂ − ½) + 3π²/(4b³) ≤ Ē_d(m; α) := (√(m/d)/t)·(2b/t − ½) + 3π²/(4b³), t = (αm − 6)/2,

and Ē_d is decreasing in m (αm > 6). *Proof.* As Lemma 4 of XII-9 (which does not use the value of α): C − 5 ∈
[αm − 5, αm − 4); √m/(αm − 6) and 4(m + 1)/(αm − 6) − ½ are positive with negative derivatives. ∎ [A2]

## 3. The class tables

w_j := 2F(jM/b). F(jM/b) = F((j/3)(1 − 1/b)) ≤ F(j/3) + j/(6b) ([X5.3]: F′ ≥ −½), so for b ≥ b₀:
**w_j ≤ w̄_j := 2F(j/3) + 5/(3b₀)**; Σ_{j=1}^{5} 2F(j/3) = 2.5. [A1] Throughout **B = 20**.

**Lemma 5 (one fraction; 3 | x).** Let x = 3x′, ξ = y/M, T ≥ 201, R₃ := Σ_{j=1}^{5} w_j·D_T(jξ). Then one of:
(a) T·‖jξ‖ > B for 1 ≤ j ≤ 5, and R₃ ≤ Σ_j w_j/(4B²);
(b) there are coprime integers a, q⁰ with 1 ≤ q⁰ ≤ 5 and an integer t ≠ 0 with **q⁰·y = M·a + t**, |t| ≤ MB/T,
gcd(q⁰, t) = 1, and R₃ ≤ Σ_{i ≥ 1, i·q⁰ ≤ 5} w_{iq⁰}·D_T(i·t/M) + Σ_{q⁰ ∤ j} w_j/(4B²).
*Proof.* Z := {1 ≤ j ≤ 5 : T‖jξ‖ ≤ B}. For j ∉ Z, D_T(jξ) ≤ 1/(2T‖jξ‖)² < 1/(4B²): (a) if Z = ∅. Otherwise let a_j be
the integer nearest to jξ (j ∈ Z). For j, j′ ∈ Z: |j·a_j′ − j′·a_j| ≤ j‖j′ξ‖ + j′‖jξ‖ ≤ 10B/T < 1, so
a_j/j = a/q⁰ in lowest terms for all j ∈ Z and q⁰ | j. t := q⁰y − Ma; for j = i·q⁰: jξ ≡ i·t/M (mod 1). With
j₁ = i₁q⁰ = min Z: T·i₁|t|/M ≤ B. t ≠ 0 since M ∤ q⁰y (q⁰ ≤ 5 < M, 1 ≤ y < M). A prime ℓ | gcd(q⁰, t) divides M·a, hence
a (ℓ ≤ 5 < M): impossible. ∎

**Lemma 6 (one fraction; 3 ∤ x).** Let 3 ∤ x, M ∤ x, X₀ = x³ mod m, 𝒫 = {1, 2, 4, 5}, ϱ_p = ‖p·X₀/m‖, T ≥ 601, and
(j/3 = p_j/r_j in lowest terms: r_j = 3, p_j = j for 3 ∤ j; r₃ = 1, p₃ = 1)

  R₁ := Σ_{j=1}^{5} w_j·r_j^(−1/2)·[D_T(ϱ_{p_j}/r_j) + (r_j − 1)r_j²/T²].

Then one of: (a) T·ϱ_p/3 > B for every p ∈ 𝒫, and R₁ ≤ Σ_j w_j·r_j^(−1/2)·[1/(4B²) + (r_j − 1)r_j²/T²];
(b) there are coprime integers a, q⁰ with q⁰ ∈ 𝒫 and an integer τ ≠ 0 with **q⁰·X₀ = a·m + τ**, |τ| ≤ 3B·m/T,
gcd(q⁰, τ) = 1, **τ ≡ q⁰x (mod 3)** (so 3 ∤ τ), and

  R₁ ≤ Σ_{j : q⁰ | p_j} w_j·r_j^(−1/2)·[D_T((p_j/q⁰)·τ/(m·r_j)) + (r_j − 1)r_j²/T²] + Σ_{j : q⁰ ∤ p_j} w_j·r_j^(−1/2)·[1/(4B²) + (r_j − 1)r_j²/T²].

*Proof.* As Lemma 5 with Z = {p ∈ 𝒫 : T·ϱ_p/3 ≤ B}: for p, p′ ∈ Z, |p·a_p′ − p′·a_p| ≤ 10·3B/T < 1; so
X₀/m = a/q⁰ + ζ with q⁰ | p for p ∈ Z (the divisors of elements of 𝒫 are in 𝒫), τ := q⁰X₀ − a·m, and for
p = i·q⁰ ∈ 𝒫: ϱ_p = i|τ|/m. For p ∈ 𝒫 not a multiple of q⁰: T·ϱ_p/3 > B, and for the term j = 3 (p = 1, r = 1) with
q⁰ > 1: D_T(ϱ₁) ≤ 1/(2Tϱ₁)² < 1/(36B²). τ ≠ 0 as M ∤ q⁰X₀; a prime ℓ | gcd(q⁰, τ) divides a·m, ℓ ∤ m (ℓ ∈ {2, 5}), so
ℓ | a: impossible. Modulo 3: x³ ≡ x and 3 | m, so τ ≡ q⁰x. ∎ [C3: the dichotomy and both bounds on 1,272 digits.]

**Computation T (`lib13.S3`, `S1`, `table3`, `table1`; `thresholds.out` §1).** Fix M₀ and α = 7/100. For M ≥ M₀:
T/M ∈ [3α/2 − 3/M₀, 3α/2] and T/m ∈ [α/2 − 3/m₀, α/2] (Lemma 4); D_T(z) = sinc²(Tz)·κ(z), κ increasing on
[0, ½), |d sinc²(u)/du| ≤ π. Hence, uniformly in M ≥ M₀,

  the bound of Lemma 5(b) ≤ **S₃(q⁰, t)** := Σ_{i·q⁰ ≤ 5} w̄_{iq⁰}·min(1, [sinc²(1.5α·i·t) + 3π·i|t|/M₀]·κ(i|t|/M₀)) + Σ_{q⁰ ∤ j} w̄_j/(4B²),
  the bound of Lemma 6(b) ≤ **S₁(q⁰, τ)** := Σ_{q⁰ | p_j} w̄_j·r_j^(−1/2)·(min(1, [sinc²(0.5α·i·τ/r_j) + 3π·i|τ|/(m₀·r_j)]·κ(i|τ|/(m₀·r_j))) + (r_j − 1)r_j²/t₀²)
       + Σ_{q⁰ ∤ p_j} w̄_j·r_j^(−1/2)·(1/(4B²) + (r_j − 1)r_j²/t₀²),  i = p_j/q⁰, t₀ = (αm₀ − 6)/2,

and the bounds of the cases (a) are ≤ S₃^∅ = 0.001563, S₁^∅ = 0.001034. The program lists the (q⁰, |t|), 1 ≤ q⁰ ≤ 5,
|t| ≤ B/(1.5α − 3/M₀), gcd(q⁰, t) = 1, with S₃ ≥ ½ − Ē₃(3M₀), and the (q⁰, |τ|), q⁰ ∈ 𝒫, |τ| ≤ 3B/(0.5α − 3/m₀),
gcd(q⁰, τ) = 1, 3 ∤ τ, with S₁ ≥ ½ − Ē₁(3M₀). Results (the lists of Proposition A):

| M₀ | Ē₃, Ē₁ | 3 \| x listed (S₃) | 3 ∤ x listed |
|---|---|---|---|
| 3,700,000 | 0.2805, 0.4858 | (1; 1…6) 2.10, 1.39, 0.88, 0.57, 0.38, 0.24; (2; 1, 3, 5) 0.95, 0.62, 0.30; (3; 1, 2, 4) 0.48, 0.43, 0.27 | q⁰ = 1: 88 values ≤ 149; 2: 37 ≤ 139; 4: 21 ≤ 61; 5: 12 ≤ 22 |
| 7,875,024 | 0.1922, 0.3330 | (1; 1…5); (2; 1, 3); (3; 1, 2) | q⁰ = 1: 34 values ≤ 50; 2: 15 values ≤ 43 |
| 44,184,955 | 0.0812, 0.1406 | (1; 1…4); (2; 1, 3); (3; 1, 2) | q⁰ = 1: 23 values ≤ 34; 2: 1, 5, 7, 11, 13, 17, 19, 23, 25 |

Ē_d decreases in m and S₃, S₁ are valid for every M ≥ M₀, so a list at M₀ is valid for every prime M ≥ M₀.
*Which classes are empty.* By Lemmas 5, 6 a class (q⁰; t) of 3 | x with gcd(q⁰, t) > 1, and a class (q⁰; τ) of 3 ∤ x with
gcd(q⁰, τ) > 1 or 3 | τ, never occurs (and with gcd = 1 the condition "lowest terms" is automatic). For a given prime
M the digits of (q⁰; t) are the cube roots of t/(3q⁰) modulo M, those of (q⁰; τ) the cube roots of τ/q⁰ modulo M with
the one lift x ≡ τ/q⁰ (mod 3): one digit per sign if M ≡ 2 (mod 3), three or none if M ≡ 1 (mod 3). 𝒦₃ is (1; ±1).
[C1: at eight primes from 3,700,001 to 4.4·10⁸ the true resonant part of every digit of a listed class is ≤ S₃, S₁
(largest ratio 1.000000: attained) and every digit of an unlisted class tried (2,705 digits) has resonant +
exact non-resonant part < ½ (largest 0.4690 and 0.4991: the lists are cut at ½). C2: 12,000 random digits.]

*Proof of Proposition A.* E ≥ 7, T ≤ M, T ≥ 601. By Lemmas 1, 4: ½ − Ē_d(m) ≤ Σ_j w_j|U(jM)|, Ē_d(m) ≤ Ē_d(3M₀).
3 | x (d = 3): the right side is R₃ (Lemma 2); (a) of Lemma 5 is impossible (S₃^∅ < ½ − Ē₃), so x is in a class
(q⁰; t) with S₃ ≥ ½ − Ē₃(3M₀). 3 ∤ x (d = 1): the right side is ≤ R₁ (Lemma 3), and Lemma 6 gives a listed class
(q⁰; τ) (case (a) is excluded when S₁^∅ < ½ − Ē₁(3M₀), i.e. M₀ ≥ 3,600,000). ∎

## 4. Why the walls are not used

Theorem W of XII-9 (G = 3) bounds both ends of every digit of an odd class by m/6 + O(√m). The bars here are
0.07·m and 0.13·m, so it closes nothing; it is not used. What replaces it, class by class: (1; ±t), 2 ≤ t ≤ 6: exact
counting at 0.13 and the middle (§5, §8); (3; ±1), (3; ±2), (3; ±4) and the even classes (2; ·): exact counting at
0.07 (§5); 3 ∤ x, (1; ±τ): exact counting on sublattices for |τ| ≤ 10 (§6), the weighted certificate for
|τ| ≥ 11 (§7); (5; ±τ) and (4; ±τ): not listed above 5·10⁶ and 10⁷, and covered by §7 in any case.

## 5. Digits with 3 | x: exact counting (Theorem A3)

Throughout §5: x = 3x′, c, y, q₂, s′ as in §0.

**Lemma 7 (cube digit).** For k ∈ ℤ write 3y·k + c = M·η_k + ρ_k (0 ≤ ρ_k < M), Λ_k := M − ρ_k. Then
(a) F(k) ≡ 9y·C(k, 2) + 3c·k + η_k + ω_k (mod m), ω_k := ρ_k/M + y/M² ∈ [0, 1);
(b) with ι_k := (9y·C(k, 2) + 3c·k + η_k) mod 3M: **D(k) = ι_k + γ_k**, γ_k = [m·ω_k + ι_k + ω_k ≥ m] ∈ {0, 1};
(c) γ_k = 1 if ι_k ≥ 3Λ_k, and γ_k = 0 if ι_k ≤ 3Λ_k − 4;
(d) ι_k = 3·z_k + c̄_k with c̄_k = η_k mod 3 and z_k = (3y·C(k, 2) + c·k + ⌊η_k/3⌋) mod M.
*Proof.* X = 3m·c + 9y, so X·C(k, 2) ≡ 9y·C(k, 2) (mod m); X·k/m = 3ck + 3yk/M; X/m² = c/M + y/M². The non-integral
part of F(k) is (3yk + c)/M + y/M² = η_k + ω_k, and ω_k ≤ (M − 1)/M + (M − 1)/M² < 1: (a). (b): [N] with
f := F(k) mod m = ι_k + ω_k ∈ [0, m): b·f/m = f + f/m, D(k) = ι_k + ⌊ω_k + (ι_k + ω_k)/m⌋, and the floor is 0 or 1.
(c): γ_k = 1 ⇔ ι_k ≥ m − m·ω_k − ω_k = 3Λ_k − (3y/M + ω_k), and 0 ≤ 3y/M + ω_k < 4. (d): the integer
9y·C(k, 2) + 3ck + η_k = 3(3y·C(k, 2) + ck + ⌊η_k/3⌋) + (η_k mod 3), and (3A + r) mod 3M = 3(A mod M) + r. ∎

**Lemma 7′ (square digit).** With (ρ_S, σ*, u₀) = ((−q₂ − 1) mod 3, s′, ⌊(−q₂ − 1)/3⌋ + s′) at the low end and
(q₂ mod 3, M − s′, ⌊q₂/3⌋ − s′) at the high end, the square digit at position p (p ≥ 2 low; p ≥ 1 high) is

  **y_p = 3·u_p + ρ_S + [u_p ≥ σ*],  u_p = (u₀ + p·s′) mod M**  (1 ≤ σ* ≤ M − 1).

*Proof.* [X5.1] with s = 3s′. Low: (p + 1)·3s′ − q₂ − 1 = 3((p + 1)s′ + ⌊(−q₂ − 1)/3⌋) + ρ_S, so N = 3u_p + ρ_S, and
N ≥ 3s′ ⇔ u_p ≥ s′. High: q₂ + (p − 1)·3s′ = 3(⌊q₂/3⌋ + (p − 1)s′) + ρ_S, N = 3u_p + ρ_S, N + 3s′ ≥ 3M ⇔ u_p ≥ M − s′. ∎
[E: both forms against the recurrences of [C12] (first 40 positions of each end) and [N], [X5.1], rule (c): 11,200
comparisons at M = 20,011 … 7,875,031.]

**Lemma 8 (one polynomial along a residue class).** Let x be in the class (q⁰; t), q⁰y = Ma + t. Let k₀ ∈ ℤ,
c° := η_{k₀} mod 3, and for n ∈ ℤ put k = k₀ + q⁰n, e_n := ⌊(ρ_{k₀} + 3t·n)/M⌋. Then ρ_k = ρ_{k₀} + 3tn − M·e_n,
η_k = η_{k₀} + 3a·n + e_n, and

  ι_k = (3·Q(n) + c° + e_n) mod 3M,  Q(n) := 3y·C(k₀ + q⁰n, 2) + c·(k₀ + q⁰n) + a·n + ⌊η_{k₀}/3⌋.

Q(n) = α·C(n, 2) + βn + γ with integers α = 3y·q⁰², β, γ, and M ∤ α. With **z := Q(n) mod M**: if 2 ≤ z ≤ M − 3 and
−6 ≤ c° + e_n ≤ 8, then ι_k = 3z + c° + e_n.
*Proof.* 3y·q⁰ = 3Ma + 3t, so 3y·k + c = M(η_{k₀} + 3an + e_n) + (ρ_{k₀} + 3tn − Me_n), the last bracket in [0, M). Then
9y·C(k, 2) + 3ck + η_k = 3Q(n) + c° + e_n. C(k₀ + q⁰n, 2) = C(k₀, 2) + q⁰k₀·n + q⁰²·C(n, 2) + C(q⁰, 2)·n. M ∤ 3y·q⁰²
(M > 5, M ∤ y). For 2 ≤ z ≤ M − 3: 0 ≤ 3z + c° + e_n ≤ 3M − 1. ∎ [E: 2,250 (digit, base point, n).]

**Lemma 9 (matched arc).** Fix an end ((ρ_S, σ*, u₀) of Lemma 7′) and the class k = k₀ + q⁰n of Lemma 8. For an
integer δ put **𝔡_n := M·(c° + 3δ − ρ_S − 1) + ρ_{k₀} + σ* + 3t·n**. Let I ∋ 0 be a set of integers n with
d₁ ≤ 𝔡_n ≤ d₂ on I, d⁻ := min(d₁, 0), d⁺ := max(d₂, 0), d⁺ − d⁻ ≤ M − 8, and let 𝒜 be the set of residues
z ≡ σ* − d⁻ + 4 + i (mod M), 0 ≤ i ≤ M − (d⁺ − d⁻) − 8. Then δ ∈ {−1, 0, 1}, and for n ∈ I and every integer z ∈ 𝒜
with 2 ≤ z ≤ M − 3: if Q(n) ≡ z (mod M), then

  **D(k₀ + q⁰n) = 3(z − δ) + ρ_S + [z − δ ≥ σ*],**

which is the square digit y_p of every position p with u_p = z − δ.
*Proof.* Let n ∈ I, e = e_n, ρ = ρ_k, Λ = M − ρ, κ := c° + e + 3δ − ρ_S. By Lemma 8, 𝔡_n = M(κ − 1) + ρ + σ* with
0 < ρ + σ* < 2M, and |𝔡_n| ≤ M − 8, so κ ∈ {−1, 0, 1}. For n = 0: 3δ = κ₀ + ρ_S − c° ∈ [−3, 3], so δ ∈ {−1, 0, 1}. Hence
c° + e = κ + ρ_S − 3δ ∈ [−4, 6] and ι_k = 3z + c° + e (Lemma 8). By Lemma 7(c): γ_k = 1 if z ≥ Λ + 2
(3z + c° + e ≥ 3Λ + 6 − 4), γ_k = 0 if z ≤ Λ − 4 (3z + c° + e ≤ 3Λ − 12 + 6). So D(k) = 3(z − δ) + ρ_S + κ + γ_k, and it
remains to show κ + γ_k = w := [z − δ ≥ σ*]. Write z = σ* − d⁻ + 4 + i − M·ε, ε ∈ {0, 1}.
- κ = 0: 𝔡_n = σ* − Λ, so σ* − d⁺ ≤ Λ ≤ σ* − d⁻. ε = 0: z ≥ σ* − d⁻ + 4 ≥ Λ + 4, γ = 1, z − δ ≥ σ* + 3, w = 1.
  ε = 1: z ≤ σ* − d⁺ − 4 ≤ Λ − 4, γ = 0, z − δ ≤ σ* − 3, w = 0.
- κ = 1: 𝔡_n = ρ + σ* ∈ (0, d⁺], Λ = M + σ* − 𝔡_n ≥ M + σ* − d⁺. ε = 0: z ≤ σ* + M − d⁺ − 4 ≤ Λ − 4, γ = 0, and
  z − δ ≥ σ* + 3, w = 1. ε = 1 is impossible: Λ ≤ M gives σ* ≤ d⁺, so z ≤ σ* − d⁺ − 4 < 0.
- κ = −1: 𝔡_n = ρ + σ* − 2M ∈ [d⁻, 0), Λ = σ* − 𝔡_n − M ≤ σ* − d⁻ − M. ε = 1: z ≥ σ* − d⁻ + 4 − M ≥ Λ + 4, γ = 1, and
  z − δ ≤ σ* − d⁺ − 3 < σ*, w = 0. ε = 0 is impossible: Λ ≥ 1 gives z ≥ σ* − d⁻ + 4 ≥ M + 5.
Finally 1 ≤ z − δ ≤ M − 2, so a position p with u_p = z − δ has y_p = 3(z − δ) + ρ_S + w (Lemma 7′). ∎

**The geometry.** For an end bound C (C = E or U) the cube positions of the end are [k_lo, k_hi] = [−C, −1] or
[2, C − 5]; N₀ := ⌊(k_hi − k_lo + 1)/q⁰⌋, **D₀ := 3|t|·(N₀ − 1)/M, g := 3/q⁰ − D₀.**

**Lemma 10 (a matched rectangle of uniform size).** Let 0 < ℓ ≤ ½, ℓ ≤ (1 − g/2)/2, ℓ ≤ D₀, ℓ₁ := ℓ − 1.5|t|/M > 0.
Then there are a residue class k₀ + q⁰ℤ, a set I of c₁ := ⌊ℓ₁·M/(3|t|)⌋ consecutive integers n with 0 ∈ I and all
k₀ + q⁰n (n ∈ I) in [k_lo, k_hi], and δ ∈ {−1, 0, 1}, such that the hypotheses of Lemma 9 hold with
d⁺ − d⁻ ≤ (1 − ℓ)·M (provided ℓM ≥ 8). So 𝒜 has at least ℓM − 7 residues.
*Proof.* Modulo 3M, 𝔡_n ≡ G(k) := 3y·k + c − M(ρ_S + 1) + σ*. By symmetry let t > 0. For 0 ≤ i < q⁰:
G(k_lo + i + q⁰n) ≡ G(k_lo) + 3M·(a·i mod q⁰)/q⁰ + 3t·i/q⁰ + 3t·n (mod 3M), and i ↦ a·i mod q⁰ is a permutation. So the
real numbers P/M, P ≡ G(k_lo + i) (mod 3M) for some i, form a set in which consecutive elements differ by at most
3/q⁰ + 3t/M, and to each belongs the traverse [P/M, P/M + D₀] (the values (P + 3tn)/M, 0 ≤ n ≤ N₀ − 1, of a lift of
G/M along one class). *Case 1: a traverse contains 0.* α := max(P/M, −ℓ), β := α + ℓ: α ≤ 0 ≤ β, [α, β] inside the
traverse (ℓ ≤ D₀), W := max(β, 0) − min(α, 0) = ℓ ≤ 1 − ℓ. *Case 2: none does.* Let P⁺/M be the least element > 0 and
P⁻/M the largest ≤ 0; a₁ := P⁺/M, a₂ := −(P⁻/M + D₀) > 0, a₁ + a₂ ≤ g + 3t/M, min(a₁, a₂) ≤ g/2 + 1.5t/M. Take
[α, β] := [a₁, a₁ + ℓ₁] or [−a₂ − ℓ₁, −a₂]: W = min(a₁, a₂) + ℓ₁ ≤ g/2 + ℓ ≤ 1 − ℓ. In every case [α, β] has length ≥ ℓ₁
and lies in the hull of a progression of step 3t/M, so it contains the values of c₁ consecutive n; take them,
re-index so that one of them is n = 0, and let δ be the integer with 𝔡₀ = that lift (both are ≡ G(k₀) modulo 3M).
Then 𝔡_n ∈ [αM, βM] on I and d⁺ − d⁻ ≤ W·M ≤ (1 − ℓ)M. ∎

**Sizes.** **T₁ := ⌊(c₁ + 1)/2⌋, T₃ := ⌊(ℓM − 6)/2⌋, T₂ := ⌊(C − 3)/2⌋** (the square positions 2, …, 2T₂ ≤ C − 3 lie in
the window of either end).
[F (KT-A): 20 primes M from 20,011 to 1,747,001, every digit of the eleven classes of Theorem A3 at its bar, 682
digit-ends: the rectangle built exactly as in this proof exists with these sizes and W ≤ 1 − ℓ in every case (cases
1/2/3: 526/73/83); the conclusion of Lemma 9 at sampled points of every rectangle; **all 943,601 solutions of the
congruence are real collisions of exact digits.**]

**Proposition 11 (a collision from Lemma R).** In the situation of Lemmas 9, 10 let n₀ be the middle of 2T₁ − 1
consecutive elements of I, z₀ the middle of 2T₃ − 1 consecutive residues of 𝒜, p₀ := T₂ + 1, and
S₂ := Σ_p w₂(p)·w₃(u_p + δ) (triangles of half-widths T₂ around p₀, T₃ around z₀). If
**(T₁²/M)·S₂ > (√M + 8)·T₁T₂T₃**, there are a cube position k = k₀ + q⁰n (|n − n₀| < T₁) and a square position p
(|p − p₀| < T₂) of the end with D(k) = y_p; hence J(x) ≤ C − 1, resp. K(x) ≤ C − 1.
*Proof.* [X7.R] with Q of Lemma 8, s := s′, c := u₀ + δ (T₁, T₂, T₃ ≤ M): the weighted number of pairs (n, p) with
Q(n) ≡ u_p + δ (mod M) is ≥ (T₁²/M)S₂ − √M·T₁T₂T₃. A pair of positive weight has n ∈ I, z := Q(n) mod M ∈ 𝒜, u_p ≡ z − δ;
if 2 ≤ z ≤ M − 3 then u_p = z − δ and Lemma 9 gives D(k) = y_p. The pairs with z ∈ {0, 1, M − 2, M − 1} are at most 8
(two n per z, one p per n), each of weight ≤ T₁T₂T₃. The last sentence is "windows of an end" (§1). ∎
[F: |count − main term| ≤ √M·T₁T₂T₃ on all 682 rectangles (largest ratio 0.053).]

**Lemma 12 = [X10.6]** (an arithmetic progression in an arc). [F: on the 682 rectangles with each digit's own
profile, largest ratio 0.066; H2 for the sublattices of §6, largest ratio 0.19.]

**Lemma 13 (which digits have a small ν_M(r)).** Let x = 3x′ be in the class (q⁰; t) and r ≥ 1, ν integers with
r·s′ ≡ ν (mod M). Then **q⁰²·ν³ ≡ 3r³·t² (mod M)**. If moreover M > q⁰²|ν|³ + 3r³t², ν ≠ 0 and (q⁰; |t|) is one of the
eleven classes of Theorem A3, then (q⁰; t) = (1; ±3), ν = 3r and x ∈ {3, m − 3}.
*Proof.* s′ ≡ 3x′² and q⁰·3x′³ ≡ t (mod M). (r·3x′²)³ = 27r³x′⁶ = 3r³(3x′³)², so q⁰²ν³ ≡ 3r³(q⁰·3x′³)² = 3r³t². Under the
size hypothesis q⁰²ν³ = 3r³t², so 3t²/q⁰² is the cube of the rational ν/r. For q⁰ = 2: v₂(3t²/4) = −2 (t odd). For
q⁰ = 3: v₃(t²/3) = −1 (3 ∤ t). For q⁰ = 1: 3t² is a cube only if v₃(t) ≡ 1 (mod 3) and the rest of t is a cube; among
|t| ≤ 6 this is |t| = 3, ν/r = 3. Then 3x′² ≡ 3, x′ ≡ ±1 (mod M), x′ ∈ {1, M − 1}. ∎
[G1: at 12 primes ≥ M_I per class every digit other than 3, m − 3 has |ν_M(r)| ≥ N for r ≤ R: 262 digits.]

**Theorem A3, proof.** Fix the class, the bar β (C = ⌈βm⌉), an end, and a prime M ≥ M_A. `thresholds.py` fixes
(R, N) for the class and computes M_A as the least integer M₀ ≥ M_I := q⁰²(N − 1)³ + 3R³t² + 1 with (★) below.

| class, bar | g_∞ | ℓ (at M_A) | (R, N) | ε̄_S | M_I | M_A |
|---|---|---|---|---|---|---|
| (2; ±1), 0.07 | 1.185 | 0.2037495 | (100, 100) | 0.01618 | 6,881,197 | 7,875,024 |
| (2; ±3), 0.07 | 0.555 | 0.3612484 | (60, 60) | 0.01858 | 6,653,517 | 7,209,225 |
| (2; ±5), 0.07 | −0.075 | 0.5 | (30, 80) | 0.01862 | 3,997,157 | 5,461,959 |
| (3; ±1), 0.07 | 0.790 | 0.2099983 | (80, 80) | 0.02403 | 5,973,352 | 7,093,566 |
| (3; ±2), 0.07 | 0.580 | 0.3549983 | (40, 60) | 0.02794 | 2,616,412 | 3,511,365 |
| (3; ±4), 0.07 | 0.160 | 0.4599976 | (40, 60) | 0.01815 | 4,920,412 | 4,920,412 |
| (1; ±2), 0.13 | 0.660 | 0.3349904 | (40, 60) | 0.01250 | 973,380 | 1,251,367 |
| (1; ±3), 0.13 | −0.510 | 0.5 | (20, 60) | 0.01734 | 421,380 | 576,831 |
| (1; ±4), 0.13 | −1.680 | 0.5 | (20, 80) | 0.01639 | 877,040 | 1,018,154 |
| (1; ±5), 0.13 | −2.850 | 0.5 | (20, 100) | 0.01595 | 1,570,300 | 1,584,431 |
| (1; ±6), 0.13 | −4.020 | 0.5 | (20, 100) | 0.01595 | 1,834,300 | 2,276,752 |

1. *The window.* N₀ ≥ (C − 6)/q⁰ − 1 and C ≥ 3βM, so D₀ ≥ D_∞ − ε_g and g ≤ g_∞ + ε_g with D_∞ := 9β|t|/q⁰,
   g_∞ := 3/q⁰ − D_∞, ε_g := 3|t|(6 + 2q⁰)/(q⁰M). Take **ℓ := min(½, (1 − (g_∞ + ε_g(M_A))/2)/2, D_∞ − ε_g(M_A))**, a
   constant; for every M ≥ M_A it satisfies the hypotheses of Lemma 10. So T₁ ≥ ℓM/(6|t|) − 1, T₃ ≥ ℓM/2 − 4,
   T₂ ≥ 1.5βM − 2.
2. *The profile.* By Lemma 13 and M ≥ M_I: |ν_M(r)| ≥ N for 1 ≤ r ≤ R, for every digit of the class except 3, m − 3.
3. *The count of squares.* [X10.6] gives S₂ ≥ (1 − ε_S)·T₂²T₃²/M, and ε_S ≤ ε̄_S, the uniform bound of
   `lib13.epsS_uniform`: F_{T₃}(r/M)/T₃² ≤ [sinc²(rℓ/2) + 4πr/M_A]·(1 − (π(R + 1)/M_A)²/6)⁻²;
   T₂·sin(πN/M) ≥ (1.5β − 2/M_A)·πN·(1 − (πN/M_A)²/6); the last term of ε_S is at most
   (1 − 1.5β + 2/M_A)/((1.5β − 2/M_A)·(ℓ/2 − 4/M_A)²·π²(R + 1)²)·(1 − (π(R + 1)/M_A)²/6)⁻². Each is non-increasing in M.
4. *The inequality.* By Proposition 11 it suffices that T₁T₂T₃·(1 − ε̄_S) > M²·(√M + 8), which follows from

    **(★) (ℓ/(6|t|) − 1/M)·(1.5β − 2/M)·(ℓ/2 − 4/M)·(1 − ε̄_S) > (1 + 8/√M)/√M.**

   The left side increases with M, the right side decreases; (★) holds at M_A (`thresholds.out` §2). ∎
[G2: on real digits at the first prime above M_A of each class, 40 digit-ends: (T₁²/M)S₂ > (√M + 8)T₁T₂T₃ and a real
collision in every one (smallest ratio 1.0127). G3: (★) at M_A, not below, and on a grid above.]

## 6. Digits with 3 ∤ x and x³ ≡ τ small: exact counting on the sublattices modulo 3 (Theorem A1)

Throughout §6: 3 ∤ x, M ∤ x, x² = m·q₂ + s, x³ = P·m + τ with τ = τ(x), 1 ≤ |τ| ≤ 22.

**Lemma 14 (digits).** For k ∈ ℤ write τk + P = m·η_k + ρ_k (0 ≤ ρ_k < m), Λ_k := m − ρ_k,
ω_k := ρ_k/m + τ/m², ι_k := (τ·C(k, 2) + P·k + η_k) mod m. Then
(a) F(k) ≡ τ·C(k, 2) + P·k + η_k + ω_k (mod m), and −1/m < ω_k < 1;
(b) if ω_k ≥ 0 or ι_k ≥ 1: D(k) = ι_k + γ_k with γ_k = [ι_k + (m + 1)·ω_k ≥ m] ∈ {0, 1};
(c) in (b): γ_k = 1 if ι_k ≥ Λ_k + 1, and γ_k = 0 if ι_k ≤ Λ_k − 2;
(d) with (σ*, n₀) = (s, s − q₂ − 1) at the low end and (m − s, q₂ − s) at the high end, the square digit at
position p (p ≥ 2 low, p ≥ 1 high) is **y_p = N_p + [N_p ≥ σ*], N_p = (n₀ + p·s) mod m.**
*Proof.* (a) X·C(k, 2) ≡ τ·C(k, 2) (mod m), X·k/m = Pk + τk/m, X/m² = P/m + τ/m². (b) f := ι_k + ω_k; if ω_k ≥ 0, or
ω_k < 0 and ι_k ≥ 1, then 0 ≤ f < m is F(k) mod m (when ω_k < 0: ρ_k = 0, |ω_k| < 1/m), and
D(k) = ⌊f + f/m⌋ = ι_k + ⌊(ι_k + (m + 1)ω_k)/m⌋, the floor being 0 or 1. (c) γ_k = 1 ⇔ ι_k ≥ Λ_k − θ with
θ := ρ_k/m + τ/m + τ/m² ∈ (−1, 2). (d) [X5.1]: N + s ≥ m ⇔ N ≥ m − s. ∎
[H1: 7,200 positions at M = 20,011, 100,003, 1,000,003.]

**Lemma 15 (matched arc; the sublattice).** Fix an end, k₀ ∈ ℤ and δ ∈ {−1, 0, 1}. For j ∈ ℤ put k = k₀ + j,
e_j := ⌊(ρ_{k₀} + τj)/m⌋ (so ρ_k = ρ_{k₀} + τj − m·e_j, η_k = η_{k₀} + e_j), **Q⁰(k) := τ·C(k, 2) + P·k + η_{k₀}** and
**𝔡_j := m(δ − 1) + ρ_{k₀} + σ* + τ·j**. Let I ∋ 0 be a set of integers with d₁ ≤ 𝔡_j ≤ d₂ on I, d⁻ := min(d₁, 0),
d⁺ := max(d₂, 0), d⁺ − d⁻ ≤ m − 8, and 𝒜 the set of residues z ≡ σ* − d⁻ + 4 + i (mod m), 0 ≤ i ≤ m − (d⁺ − d⁻) − 8.
(i) For j ∈ I and every integer z ∈ 𝒜 with 3 ≤ z ≤ m − 4: if Q⁰(k₀ + j) ≡ z (mod m), then
**D(k₀ + j) = (z − δ) + [z − δ ≥ σ*]**, the square digit y_p of every position p with N_p = z − δ.
(ii) Let ϱ := Q⁰(k₀) mod 3. Then Q⁰(k₀ + 3n) = 3·Q′(n) + ϱ with
Q′(n) := ⌊Q⁰(k₀)/3⌋ + n·(τk₀ + τ + P) + 3τ·C(n, 2), an integer polynomial whose C(n, 2)-coefficient 3τ is prime to M;
and if Q′(n) ≡ z′ (mod M) with 1 ≤ z′ ≤ M − 2, then Q⁰(k₀ + 3n) ≡ 3z′ + ϱ (mod m) and 3 ≤ 3z′ + ϱ ≤ m − 4.
(iii) Write ϱ − δ = 3δ′ + ϱ_δ (δ′ ∈ {−1, 0, 1}, ϱ_δ ∈ {0, 1, 2}), p̄ := (ϱ_δ − n₀)·s⁻¹ mod 3, let p_b ≡ p̄ (mod 3) and
n₀ + p_b·s = 3A₀ + ϱ_δ (n₀ the representative in [0, m)). Then for p = p_b + 3p′: N_p = 3·u_{p′} + ϱ_δ with
u_{p′} := (A₀ + p′·s) mod M, and for 1 ≤ z′ ≤ M − 2: **N_p = (3z′ + ϱ) − δ ⇔ u_{p′} = z′ + δ′.**
*Proof.* (i) Let κ := e_j + δ. Then 𝔡_j = m(κ − 1) + ρ_k + σ* with 0 < ρ_k + σ* < 2m and |𝔡_j| ≤ m − 8, so
κ ∈ {−1, 0, 1} and |e_j| ≤ 2. ι_k = (Q⁰(k) + e_j) mod m = z + e_j ∈ [1, m − 2], so Lemma 14(b), (c) apply: γ_k = 1 if
z ≥ Λ_k + 3, γ_k = 0 if z ≤ Λ_k − 4. D(k) = z + e_j + γ_k = (z − δ) + κ + γ_k, and κ + γ_k = [z − δ ≥ σ*] by the three
cases of the proof of Lemma 9 read with M replaced by m (they use only: 𝔡 = m(κ − 1) + ρ + σ*, Λ = m − ρ ∈ [1, m],
γ = 1 for z ≥ Λ + 4, γ = 0 for z ≤ Λ − 4, |δ| ≤ 1, and the definition of 𝒜). 1 ≤ z − δ ≤ m − 2, so N_p = z − δ gives
y_p = (z − δ) + [z − δ ≥ σ*] (Lemma 14(d)).
(ii) C(a + 3n, 2) = C(a, 2) + 3na + 9C(n, 2) + 3n, so Q⁰(k₀ + 3n) = Q⁰(k₀) + 3n(τk₀ + τ + P) + 9τ·C(n, 2).
(3A + ϱ) mod 3M = 3(A mod M) + ϱ. M ∤ 3τ since 0 < |τ| ≤ 22 < M.
(iii) n₀ + p·s = 3(A₀ + p′s) + ϱ_δ, and (3A + r) mod 3M = 3(A mod M) + r; (3z′ + ϱ) − δ = 3(z′ + δ′) + ϱ_δ with
0 ≤ z′ + δ′ ≤ M − 1. ∎

**Lemma 16 (a matched window of uniform size).** Let [k_lo, k_hi] be the cube positions of the end,
N₀ := k_hi − k_lo + 1, **D₀ := |τ|(N₀ − 1)/m, g := 1 − D₀**, and let 0 < λ ≤ D₀, λ₃ := 1 − λ − max(0, g)/2 with λ₃m ≥ 8.
Then there are c₁ := ⌊λm/|τ|⌋ consecutive positions in [k_lo, k_hi] and, for any one of them taken as k₀, a
δ ∈ {−1, 0, 1} such that the hypotheses of Lemma 15 hold on I = {j : k₀ + j is one of these positions} with
d⁺ − d⁻ ≤ (1 − λ₃)·m. So 𝒜 has at least λ₃m − 7 residues.
*Proof.* Modulo m, 𝔡_j ≡ G₁(k) := τk + P + σ* − m for every k₀, δ. Let τ > 0 (else replace 𝔡 by −𝔡). The integers
P_ℓ ≡ G₁(k_lo) (mod m) are m apart, and to each belongs the traverse [P_ℓ/m, P_ℓ/m + D₀]. *Case 1: a traverse contains
0:* [α, β] := [max(P_ℓ/m, −λ), max(P_ℓ/m, −λ) + λ] lies in it (λ ≤ D₀), α ≤ 0 ≤ β, W := max(β, 0) − min(α, 0) = λ.
*Case 2: none does:* let P⁺/m be the least positive one; a₁ := P⁺/m, a₂ := −((P⁺ − m)/m + D₀) = g − a₁ > 0, so g > 0 and
min(a₁, a₂) ≤ g/2; take [a₁, a₁ + λ] or [−a₂ − λ, −a₂]: W ≤ g/2 + λ. In both cases W ≤ 1 − λ₃, the window has length λ
and lies in the hull of a progression of step τ/m, so it contains the values of c₁ consecutive positions. For a base
point k₀ among them let δ be the integer with 𝔡₀ = the lift at k₀ (both ≡ G₁(k₀) mod m); |𝔡₀| < m and
𝔡₀ = m(δ − 1) + (ρ_{k₀} + σ*) force δ ∈ {−1, 0, 1}. ∎

**Sizes on the sublattice.** Take k₀ := the middle one of the positions ≡ (first position) mod 3 of the window (at
least ⌊c₁/3⌋ of them): **T₁ := ⌊(⌊c₁/3⌋ + 1)/2⌋.** The residues z ≡ ϱ (mod 3) of 𝒜 are 3z′ + ϱ with z′ in an arc of
ℤ/M of at least λ₃M − 3 residues: **T₃ := ⌊(λ₃M − 3)/2⌋.** The square positions 2, …, 2T₂⁰ (T₂⁰ := ⌊(E − 3)/2⌋) lie in
the window of either end; those ≡ p̄ (mod 3) are at least ⌊(2T₂⁰ − 1)/3⌋ consecutive p′: **T₂ := ⌊(⌊(2T₂⁰ − 1)/3⌋ + 1)/2⌋.**
As in Proposition 11 ([X7.R] with Q′, s, c := A₀ − δ′; the excluded z′ ∈ {0, M − 1} give at most 4 pairs):
**if (T₁²/M)·S₂ > (√M + 8)·T₁T₂T₃ with S₂ := Σ_{p′} w₂(p′)·w₃(u_{p′} − δ′), the end is ≤ E − 1.**
[H2 (KT-A): 12 primes M from 20,011 to 1,750,009, digits of (1; ±τ), |τ| ≤ 22, 540 digit-ends: the window and
rectangle of this proof exist with these sizes in every case (cases 382/71/87); **all 91,594 solutions of the
congruence on the sublattices are real collisions**; Lemma R's inequality, largest ratio 0.020.]

**Theorem A1, proof.** Let |τ| ≤ 10 as in the statement, M ≥ M_{A1}(|τ|), an end. N₀ ≥ E − 6 ≥ αm − 6 (α = 7/100), so
D₀ ≥ D̃ := α|τ| − 7|τ|/m₀ and g ≤ g̃ := 1 − D̃ (m₀ = 3M_{A1}). Take the constants
**λ := min(D̃, (1 − max(0, g̃)/2)/2), λ₃ := 1 − λ − max(0, g̃)/2** (λ ≤ D₀, and λ₃ ≤ 1 − λ − max(0, g)/2). Then
c₁ ≥ λm/|τ| − 1, T₁ ≥ λM/(2|τ|) − 1, T₂ ≥ αM/2 − 2, T₃ ≥ λ₃M/2 − 4 (all ≤ M). The step of u_{p′} is s mod M, whose
multiples have centred residues ν_M(r); by hypothesis |ν_M(r)| ≥ 100 for r ≤ 60, and [X10.6] gives
S₂ ≥ (1 − ε̄_S)·T₂²T₃²/M with the uniform bound ε̄_S of `lib13.epsS_prof` (the same estimates as in Theorem A3, step 3,
with 1.5β replaced by α/2 and ℓ by λ₃). So the end is ≤ E − 1 as soon as

  **(★₁) (λ/(2|τ|) − 1/M)·(α/2 − 2/M)·(λ₃/2 − 4/M)·(1 − ε̄_S) > (1 + 8/√M)/√M,**

whose left side increases and right side decreases with M; M_{A1}(|τ|) is the least M at which it holds
(`thresholds.out` §4):

| \|τ\| | 1 | 2 | 4 | 5 | 7 | 8 | 10 |
|---|---|---|---|---|---|---|---|
| λ, λ₃ | 0.070, 0.465 | 0.140, 0.430 | 0.280, 0.360 | 0.3375, 0.3375 | 0.3725, 0.3725 | 0.390, 0.390 | 0.425, 0.425 |
| ε̄_S | 0.0410 | 0.0462 | 0.0604 | 0.0666 | 0.0574 | 0.0535 | 0.0470 |
| M_{A1} | 13,462,067 | 15,909,335 | 23,376,453 | 28,974,204 | 37,509,678 | 40,438,505 | 44,184,955 |

∎ [H3: one digit at the first prime above the threshold for τ = 1, 4, 10, six digit-ends: (T₁²/M)S₂ >
(√M + 8)T₁T₂T₃ and a real collision in each (smallest ratio 1.0427).]

## 7. Digits with 3 ∤ x: the weighted certificate (Theorem B)

From here 3 ∤ x, M ∤ x; s = x² mod m is a unit modulo m. **θ := (m + 1)/2** (m is odd). Hann windows φ_a on [θ, m)
(ℓ_a = (m − 1)/2) and φ_b on [0, θ) (ℓ_b = (m + 1)/2); α_i := φ_a(a_i)/Z_a, β_j := φ_b(b_j)/Z_b as in XII-10 §6.

**Corollary (W₃)** of [X10.1w] for G = 3 (the multiples of M with |h| < 2b are jM, |j| ≤ 6; F(2m/b) ≤ π²/(3b³)): if
J(x) ≥ C or K(x) ≥ C, T = ⌊(C − 5)/2⌋ ≤ M, then

  **½ ≤ Σ_{j=1}^{5} 2F(jM/b)·|P(jM)|·|Q(jM)|·|U(jM)| + (√m/T)·(b·‖α‖₂‖β‖₂ − ½) + 3π²/(4b³).**  (W₃)

[J: the inequality (1) behind it, the mass identity and the digit identity on 292 real ends of bases 3M + 1 ≤ 304.]

**Lemma 17 (the Hann window, constants for m = 3M).** Let m = 3M ≥ 1.6·10⁷, ℓ ∈ {(m − 1)/2, (m + 1)/2}, 0 ≤ j ≤ 5,
j′ := jM/b. (b′) For integers |r| ≤ 28: c(r − j′) ≤ h((r − j/3)/2) + 3·10⁻⁵ and c₂(r) ≤ h₂(r/2) + 3·10⁻⁵.
(c′) For R₀ ≥ 6: Σ_{R₀<|r|<m/2} c(r − j′) ≤ Σ_{r>R₀} [env(r − j/3) + env(r + j/3 − 10⁻⁶)] + 10⁻⁸.
(d) as in [X10.8].
*Proof.* (b′) By [X10.8]: |c(ζ) − h(ℓζ/m)| ≤ (4 + 2π|ζ|)/ℓ ≤ 2·(4 + 60π)/(1.6·10⁷ − 1) < 2.41·10⁻⁵ for |ζ| ≤ 30
(|r − j′| ≤ 28 + 5/3); and h(ℓζ/m) differs from h((r − j/3)/2) by at most 0.934·(|ζ|/(2m) + |j′ − j/3|/2) ≤
0.934·16/m < 10⁻⁶ (|ℓ/m − ½| = 1/(2m), j/3 − j′ = j/(3b)). For c₂: (16 + 6π·28)/(3ℓ) < 2.27·10⁻⁵, plus 0.73·28/(2m).
(c′) The proof of [X10.8](c) with j/9 replaced by j/3: for |r| > R₀ ≥ 6, |ζ| = |r − j′| > 4.3 > 2m/ℓ; env decreases;
|r − j′| ≥ r − j/3 for r > 0 and ≥ |r| + j/3 − 10⁻⁶ for r < 0. ∎
[I1: the closed forms by direct summation. I2: at M = 5,333,347 … 1.2·10¹⁰: c − h ≤ 1.0·10⁻⁶, c₂ − h₂ ≤ 4.9·10⁻⁸,
exact tails at most 0.70 of the envelope.]

**Lemma 18 (Lemma V for m = 3M, including j = 3).** In the setting of [X10.9] with G = 3 let j = 3 (so
j′ = m/b). Then

  |Σ_{i<T} φ(a_i)·e(−m·a_i/b)| ≤ (T·ℓ/(2m))·[c(−m/b) + err′₃],
  err′₃ := Σ_{1≤|r|≤R₀} c(r − m/b)·min(1, m/(2T·N_{|r|})) + Σ_{R₀<|r|≤m/2} c(r − m/b).

*Proof.* The proof of [X10.9]: Φ(a) := φ(a)·e(−m·a/b) on ℤ/m, Σ_i Φ(a_i) = (1/m)·Σ_{h mod m} Φ̂(h)·e_m(ha₀)·K_T(hs/m),
|Φ̂(r − m)| = |Φ̂(r)| = (ℓ/2)·c(r − m/b) for h ≡ r (mod m). The term r = 0 is at most (1/m)·(ℓ/2)·c(−m/b)·T (|K_T| ≤ T;
this is the main term, which for 3 ∤ j is absent because there K_T(−js/3) is bounded). For r ≠ 0:
|K_T(rs/m)| ≤ min(T, m/(2|ν|)) with |ν| ≥ |ν_M(r)| ≥ N_{|r|} for |r| ≤ R₀, exactly as there. ∎
[I3: at M = 20,011, 50,021, 100,003, 14 digits each (class digits, x ≡ 1/2, 1/3, 2 mod M, random), both windows:
602 comparisons, no violation; largest |sum|/bound 0.43 for 3 ∤ j and 0.996 for j = 3 (the main term is real).]

**Theorem B, proof.** Let M ≥ M₀ ≥ 5,333,334 (so m ≥ 1.6·10⁷), x as in the statement, τ = τ(x), and suppose J(x) ≥ E
or K(x) ≥ E. Then (W₃) holds with T = ⌊(E − 5)/2⌋, t₀ := (αm₀ − 6)/2 ≤ T, μ₀ := 1/(α − 6/m₀) ≥ m/(2T) (α = 7/100,
m₀ = 3M₀). By [X10.9], Lemmas 17, 18 with R₀ = 24:

  err_j ≤ ērr_j := (h(j/6) + 3·10⁻⁵)/(t₀ sin(π/3)) + Σ_{1≤|r|≤24} (h((r − j/3)/2) + 3·10⁻⁵)·min(1, μ₀/N_{|r|}) + τ_j(24)  (j = 1, 2, 4, 5),
  err₀ ≤ ērr₀, err′₃ ≤ ērr′₃ (the same sums without the first term), err⁽²⁾ ≤ ērr⁽²⁾,

τ_j(24) the envelope sum of Lemma 17(c′). Computed (`thresholds.out` §4): **ērr₀ = 0.03373, ērr⁽²⁾ = 0.04051.** Hence
Z_a ≥ (Tℓ_a/(2m))(1 − ērr₀) > 0, |P(jM)| ≤ ērr_j/(1 − ērr₀) for 3 ∤ j, |P(3M)| ≤ min(1, (h(½) + 3·10⁻⁵ + ērr′₃)/(1 − ērr₀)),
the same for Q, and b·‖α‖₂‖β‖₂ ≤ (3b/T)·Ξ, Ξ := (1 + ērr⁽²⁾)/((1 − ērr₀)²·√(1 − 1/m₀²)) = 1.11442 (as in XII-10 §7;
ℓ_aℓ_b = (m² − 1)/4). The cube factors (Lemma 3): |U(jM)| ≤ 3^(−1/2)(1 + 18/t₀²) for 3 ∤ j, and |U(3M)| = D_T(τ/m) ≤
**D̄(τ) := min(1, [sinc²(α|τ|/2) + 3π|τ|/m₀]·κ(|τ|/m₀), 1/((α − 6/m₀)|τ|)²)** (the first: T|τ|/m ∈
[(α/2 − 3/m₀)|τ|, α|τ|/2] and |d sinc²/du| ≤ π, valid for |τ| < m₀/2 and ≥ 1 otherwise; the second:
D_T(z) ≤ 1/(2T‖z‖)²). So the right side of (W₃) is at most

  **𝔅(τ, M₀) := Σ_{j=1,2,4,5} w̄_j·3^(−1/2)(1 + 18/t₀²)·(ērr_j/(1 − ērr₀))² + c̄₃·D̄(τ) + (√m₀/t₀)(3b₀Ξ/t₀ − ½) + 3π²/(4b₀³),**
  c̄₃ := w̄₃·min(1, ((h(½) + 3·10⁻⁵ + ērr′₃)/(1 − ērr₀))²) = 0.42016,

every ingredient being non-increasing in M₀ (the non-resonant term as in Lemma 4). The first sum is 0.00174; the
non-resonant term is 0.4957 at M₀ = 10⁷, 0.3505 at 2·10⁷, 0.2478 at 4·10⁷. `thresholds.out` §4 gives for each
|τ| ≤ 22 the least M₀ with 𝔅(τ, M₀) < ½ (the list of (b)), and for 23 ≤ |τ| ≤ 400 the largest such M₀ is
**M_B = 10,819,336** (at |τ| = 23: D̄(23) = 0.0517, non-resonant term 0.4765); for |τ| > 400,
D̄(τ) ≤ 1/((α − 6/m₀)·400)² = 0.00128 < D̄(23). So
𝔅 < ½ in the cases (a), (b), contradicting (W₃). ∎
[K1: the bounds with exact transforms and exact T at 12 primes from 5,333,347 to 1.8·10¹⁰ are below the uniform
ones (largest ratio 0.995). K2 (KT-B): at the first primes above M_B and above M₃, 16 digit-ends of digits with the
profile and |τ| ≥ 23: the right side of (W₃) with the measured |P|, |Q|, norms is at most 0.4460; measured
|P||Q| at jM, 3 ∤ j, below 10⁻⁵; at j = 3: 0.7205.]

*Remark (why |τ| ≤ 10 needs §6).* For x³ ≡ τ with small τ the frequency h = m resonates on both sides:
|U(m)| = D_T(τ/m) ≈ sinc²(0.035τ) and |P(m)||Q(m)| ≈ 0.72 (the weights localise the square digits). 𝔅 < ½ then
needs the non-resonant term below 0.08 for τ = 1 (M ≥ 3.9·10⁸; `thresholds.out`). Exact counting does not see this
frequency.

## 8. The middle of the word for pairs of 𝒮 (Theorem D)

**Lemma 19 (generic pairs are not resonant).** Let M > 1,699,299 be prime and a ≠ c in 𝒮(3M) with a + c ≠ m. Then
d_j(X₇) ≥ 360 for 1 ≤ j ≤ 5 (X₇ = 3a²c − 2a³; d_j = distance from jX₇ to 9Mℤ); in particular M ∤ X₇.
*Proof.* a = 3a′, c = 3c′, 3a′³ ≡ t_a, 3c′³ ≡ t_c (mod M), 1 ≤ |t_a|, |t_c| ≤ 6. X₇ = 27a′²(3c′ − 2a′), so
jX₇ = 9·[3j·a′²(3c′ − 2a′)] and d_j(X₇) = 9|η|, η the centred residue of 3j·a′²(3c′ − 2a′) modulo M. Suppose |η| ≤ 39.
Multiply by a′: a′η ≡ j·t_a·(3c′ − 2a′), i.e. 3j·t_a·c′ ≡ a′(η + 2j·t_a). Cube and multiply by 3:
27j³t_a³t_c ≡ t_a(η + 2jt_a)³, and M ∤ t_a: **27j³·t_a²·t_c ≡ (η + 2j·t_a)³ (mod M).** The two sides are at most
27·125·216 = 729,000 and (39 + 60)³ = 970,299 in absolute value; M exceeds their sum, so they are equal. Then
t_a²t_c is the cube of a rational, hence of an integer, which for 1 ≤ |t| ≤ 6 happens only for |t_c| = |t_a|
(`thresholds.out` §3; [M1]). With t_c = σt_a: η + 2jt_a = 3jσt_a, hence 3jt_a·c′ ≡ 3jσt_a·a′ and c′ ≡ σa′ (mod M): c′ = a′
(c = a) or c′ = M − a′ (a + c = m). Both are excluded. If M | X₇ then η = 0 for j = 1. ∎
[M1: at 14 primes from 2,271,593 to 46,979,329, all 2,784 generic ordered pairs of 𝒮: least d_j(X₇) = 65,223; the
congruence and d_j = 9|η| in 8,352 cases; the integer equation has only the 86 solutions η + 2jt_a = 3jt_c.]

**Lemma 20 (the family a + c = m).** Let a ∈ 𝒮(3M) with 3a′³ ≡ t (mod M), and c = m − a. Then c ∈ 𝒮 (with −t),
X₅ ≡ 10a³ and X₃ ≡ −10a³ (mod 3m), a³ ≡ 9t (mod 3m), and for X ∈ {X₅, X₃} and 1 ≤ j ≤ 5: ‖jX/(3m)‖ = 10j|t|/M;
M ∤ X, 3 | X.
*Proof.* Modulo 3m: 3 | a² and 3 | a give a²m ≡ 0, am² ≡ 0, m³ ≡ 0; so a²c ≡ −a³, ac² ≡ a³, c³ ≡ −a³, and
X₅ = a³ + 3ac² − 6a²c ≡ 10a³, X₃ = c³ − 6ac² + 3a²c ≡ −10a³. a³ = 9(3a′³) ≡ 9t (mod 9M). So
jX/(3m) ≡ ±90jt/(9M) = ±10jt/M, and 10j|t| ≤ 300 < M/2. c′ = M − a′ gives 3c′³ ≡ −t. ∎

**Proof of Theorem D.** a, c ∈ 𝒮: 9 | a², c², ac, so 3 divides a³, a²c, ac², c³; gcd(a², m) = gcd(c², m) = 3, so
m ∤ a², m ∤ c²; T₁ ≤ L/4 < M. θ := 7/100 ≤ w/m, w ≤ L/2, (1/5 − θ)m > 3.8. So [X8.2] and [X8.5] apply (G = 3).
*Generic pairs:* X₇ (designated for every split), M ∤ X₇, 3 | X₇, d_j(X₇) ≥ 360 (Lemma 19; M_D > 1,699,299). By [X8.5],
c_G = 3m/(θm − 5) ≤ 42.858 and

  Φ ≤ (2.5 + 12/b)·(c_G/360)² + E(7/100, 3, m) + 3π²/(4b³) ≤ **0.24265** for M ≥ 2,000,000

(`lib13.boundD_generic`; E ≤ 0.20721, decreasing). *The family a + c = m:* X₅ if u ≥ v, X₃ if u < v; by Lemma 20 the
resonant part is Σ_j 2F(jM/b)·D_{T₁}(10j|t|/M) with T₁ = ⌊(w − 3)/2⌋ ∈ [(θm − 4)/2, (m + 5)/20], i.e.
10j|t|T₁/M ∈ j|t|·[1.05 − 60/m, 1.5 + 7.5/m]; with D_T = sinc²·κ and the suprema of sinc² on these intervals (grid of
step 10⁻⁵ plus the Lipschitz term) the resonant part is ≤ 0.06442 (|t| = 1), 0.02163, 0.01080, 0.00645, 0.00431,
0.00304 (|t| = 2, …, 6), and Φ ≤ **0.27163** (`lib13.boundD_family`). In both cases Φ < ½ and [X8.2] gives the
conclusion. ∎
[M1: exact Φ at 8 splits × 2 orientations for every 7th generic pair (at most 0.79 of the bound) and for the 192
pairs a + c = m (at most 0.92 of the bound). M2 (KT-D): at M = 2,000,003, eight words (family in (1; ±2) and in
𝒦₃, (1; ±2) with 𝒦₃ in both orders; two splits each, min(u, v) from ⌈7m/100⌉): Φ ≤ 0.2094 and the two windows share
at least 46,054 digit values (exact digits by XII-8's Lemma 1, re-tested on 5,501 digits of small words against
big integers).]

## 9. The special digits (Lemma E) and the exceptional primes (Computation X)

**Proof of Lemma E.** x = 1, m − 1: [X7.X]. x = 2: [X2.8].
*x = 3.* 9b⁵ = m²(9b³ + 18b² + 27b + 36) + (45b − 36) with 0 ≤ 45b − 36 < m² (b ≥ 47): (3/m)² begins 0, 9, 18, 27, 36.
27b⁴ = m³(27b + 81) + (162b² − 216b + 81) with 0 ≤ 162b² − 216b + 81 < m³ (b ≥ 165): (3/m)³ begins 0, 0, 27, 81. So
z₂ = 1, z₃ = 2, and the forced digits for u = 8 (square digits 2–5, cube digits 3–4) contain 27 twice: K(3) = 7.
Low end: m⁻² ≡ 1 + 2b + 3b² (mod b³), so the three lowest digits of 9/m² are 9, 18, 27, and −27/m³ ≡ 27 (mod b): the
value 27 occurs among the first three digits of both, J(3) ≤ 2.
*x = m − c, c ∈ {2, 3}.* X = (m − c)³ = m³ − 3cm² + 3c²m − c³, so by [N]

  F(k) ≡ A_k + (3c² − c³k)/m − c³/m² (mod m),  A_k := −c³·C(k, 2) + 3c²k − 3c ∈ ℤ.

Let a := A_k mod m. *High end* (k ≥ 2): β_k := c³k − 3c² + c³/m ∈ (0, m); if a ≥ 1 then F(k) mod m = a − β_k/m and
D(k) = ⌊(m + 1)(a − β_k/m)/m⌋ = a + ⌊(a − β_k − β_k/m)/m⌋, i.e. **D(k) = a − [a < β_k(1 + 1/m)]**. *Low end* (k = −κ ≤ −1):
β′ := 3c² + c³κ − c³/m ∈ (0, m), F(k) mod m = a + β′/m, **D(k) = a + [a + β′(1 + 1/m) ≥ m]**. Squares: x² = m(m − 2c) + c²,
so q₂ = m − 2c, s = c², and by [X5.1]: high digit j is c²(j − 1) − 2c for 2 ≤ j < (m + 2c)/c²; low digit p is
c²(p + 1) + 2c for p ≥ 2, c²(p + 1) + 2c − 1 < m.
- c = 2, high: A_k = 10 − 4(k − 2)². r := ⌊√((m + 3)/2)⌋ − 1, k := r + 2, a := 2m + 10 − 4r². (r + 1)² ≤ (m + 3)/2 gives
  a ≥ 8r + 8; (r + 2)² > (m + 3)/2 gives a < 16r + 20; 1 ≤ a < m (m ≥ 107); a ≡ 0 (mod 4) (m odd). β_k(1 + 1/m) < 8r + 5 ≤ a,
  so D(k) = a = 4(j − 2) with j := a/4 + 2 ≤ 4r + 6: the square digit j. Windows of the end C := 4r + 9: k ≤ C − 5,
  j ≤ C − 3. So K(m − 2) ≤ 4r + 8 ≤ 4√((m + 3)/2) + 4.
- c = 2, low: A_{−κ} = 10 − 4(κ + 2)². r := ⌊√((m − 3)/2)⌋, κ := r − 2, a := 2m + 10 − 4r² ∈ [16, 8r + 16], a ≡ 0 (mod 4);
  a + β′(1 + 1/m) < 16r + 13 < m, so D(−κ) = a = 4(p + 2) with p := a/4 − 2 ∈ [2, 2r + 2]: the square digit p. So
  J(m − 2) ≤ max(κ, p + 1) − 1 ≤ 2r + 2 ≤ 2√((m − 3)/2) + 2.
- c = 3, high: n := 1 if M ≡ 1, n := 2 if M ≡ 2 (mod 3) (so nM ≡ 1). k := the largest integer with
  27·C(k, 2) ≤ nm + 17, a := nm − 27C(k, 2) + 27k − 9. Then 27k − 26 ≤ a < 54k − 26, a ≡ A_k (mod m), 1 ≤ a < m,
  a ≡ nm = 3nM ≡ 3 (mod 9), β_k(1 + 1/m) < 27k − 26 ≤ a, so D(k) = a = 9j − 15 with j := (a + 15)/9 ≤ 6k − 2: the
  square digit j. So K(m − 3) ≤ 6k ≤ 6√(4m/27 + 2) + 3.
- c = 3, low: n := 2 if M ≡ 1, n := 1 if M ≡ 2 (mod 3) (so nM ≡ 2). A_{−κ} = −Ψ(κ), Ψ(κ) := 27κ(κ + 3)/2 + 9.
  κ := the largest integer with Ψ(κ) ≤ nm − 33, a := nm − Ψ(κ) ∈ [33, 27κ + 87), a ≡ 6 (mod 9), a + β′(1 + 1/m) < m, so
  D(−κ) = a = 9p + 15 with p := (a − 15)/9 ∈ [2, 3κ + 8): the square digit p. So J(m − 3) ≤ 3κ + 8 ≤ 3√(4m/27) + 8. ∎
[L: at every prime in [1000, 2500], at a geometric sequence of primes up to 4·10⁶ and at 40 random primes up to 10¹¹
the four exhibited pairs are equalities of exact digits
inside the stated windows, within the stated bounds; for M < 60,000 the exact ends of 1, 2, 3, m − 1, m − 2, m − 3.]

**Computation X (`compX.sh`: `exc3.c`, `exc_digits3.py`, `probe3.c`, `probe_check3.py`).**
*The list.* Let (q⁰; τ₀) be one of the 32 classes listed at M₃ (q⁰ ∈ {1, 2}), M ≥ M₃ prime, x a digit of the class
(either sign) with |ν| < P*_r for some 1 ≤ r ≤ 60, ν := ν_M(r) ≠ 0. From q⁰x³ ≡ ±τ₀ and r·x² ≡ ν (mod M):
**q⁰²ν³ ≡ r³τ₀² (mod M).** The integer D := q⁰²ν³ − r³τ₀² vanishes only for q⁰ = 1, τ₀ = c³, ν = rc² (for q⁰ = 2 the
2-adic valuations are ≡ 2 and ≡ 0 mod 3, τ₀ being odd; for q⁰ = 1, τ₀² is the cube of the rational ν/r, so τ₀ is a
cube); the cubes among the listed |τ| are 1 and 8, and then x² ≡ c², x³ ≡ ±c³ (mod M) give x ≡ ±c (mod M) with the
sign of the class, x ≡ x³ ≡ ±c³ ≡ ±c (mod 3) gives the same modulo 3, so x ∈ {c, m − c}, c ∈ {1, 2}: digits of Lemma E. Otherwise M divides one of the 800,832 − 84 nonzero integers D
(32 classes, r ≤ 60, 0 < |ν| < P*_r; |D| ≤ 36,203,715,441 < M₃²). `exc3.c` strips from |D| every prime factor
≤ ⌊|D|/M₃⌋: if D has a prime factor P ≥ M₃ then D = P·c with c ≤ |D|/M₃ < M₃, and what is left is exactly P; it
prints what is left when it is ≥ M₃ and passes Miller–Rabin (a prime always passes): **55,417 triples, 48,030
primes**. Conversely for such a prime M, x₀ := ±τ₀·r·(q⁰ν)⁻¹ mod M is the only residue with both congruences;
`exc_digits3.py` lifts it (3 ∤ x, class by its definition, both congruences and the primality re-checked):
**99,634 digits.**
*The probe.* `probe3.c` (§11) exhibits for each digit and each end a cube position and a square position inside the
window of length E with the same digit: **199,268 digit-ends, none undecided**; every witness re-checked with big
integers from the modular form of the definitions (`probe_check3.py`): 0 wrong (`exc_probe.summary`).
[N1: the summaries. N2: 24 random lines of the input (15,606 integers) refactored by an independent search over
the cofactors: the same 1,373 primes. N3: at 60 primes of the list and 40 random primes in [M₃, 3M₃] the 6,682 digits
of the 32 classes were enumerated by cube roots and their violations of P* computed directly: 77 violations, the
same set as `exc3`'s at every prime.]

## 10. Theorem C and Theorem R

**Proof of Theorem C.** Let M ≥ M₃, (H).
*(S2), 3 | x.* Let x = 3x′ ∉ 𝒮 with an end ≥ E. By Proposition A at M₃, x is in (2; ±1), (2; ±3), (3; ±1) or (3; ±2)
(the listed (1; ±t), t ≤ 4, are in 𝒮). M ≥ M_A for each, and x ∉ {3, m − 3} (these are in (1; ±3)): Theorem A3 at the
bar 7/100 gives both ends ≤ E − 1. Contradiction.
*(S2), 3 ∤ x, M ∤ x.* If x ∈ {1, 2, m − 1, m − 2}: Lemma E. Otherwise suppose an end ≥ E.
(i) If x satisfies P*: if |τ(x)| ≥ 11, Theorem B (a) or (b) (M₃ ≥ 40,292,185 ≥ every threshold there; note 3 ∤ τ(x));
if |τ(x)| ≤ 10, Theorem A1 (M₃ = M_{A1}(10) ≥ M_{A1}(|τ|)). Contradiction.
(ii) If x violates P*: by Proposition A at M₃, x is in one of the 32 listed classes; by §9, x is one of the
99,634 digits of Computation X (or one of c, m − c, excluded), whose ends are ≤ E − 1. Contradiction.
*(S1).* x ∈ 𝒦₃: (H). x ∈ 𝒮 ∖ 𝒦₃: Theorem A3 at the bar 13/100 (M ≥ M_S1), or Lemma E for x ∈ {3, m − 3}: both ends
≤ U − 1 ≤ L − E. x ∉ 𝒮: (S2) and E − 1 ≤ L − E.
*(S3).* Theorem D (M ≥ M_D).
*The words.* Let n = [a]^u [c]^v be nice: u + v = L, u ≤ K(a), v ≤ J(c) ([C12]). a ≠ 0 (n has exactly L digits in the
setting of [C12]). c ≠ 0 (J(0) = 0 < v). A digit of
{m, M, 2M} has run ≤ 7: K(m) = 2, J(m) ≤ 1, and for x ∈ {M, 2M}, m ∤ x² and gcd(x², m) = M, so its run is ≤ m/M + 4 = 7
([X8.2c]). If a digit is in {m, M, 2M} or outside 𝒮, its run is ≤ E − 1 (by (S2); 7 ≤ E − 1), so the other run is
≥ L − E + 1 > 7, the other digit is a digit x with 1 ≤ x ≤ m − 1, M ∤ x, and (S1) bounds its run by L − E:
contradiction. So a, c ∈ 𝒮, both runs are ≤ L − E by (S1), hence both ≥ E, and (S3) says n is not nice. ∎

**Corollary C′.** If Theorem E of XII-12 holds (every x ∈ 𝒦₃(3M) has J(x), K(x) ≤ ⌈13m/100⌉ − 1, for every prime
M ≥ 631), then for every prime M ≥ 44,184,955 the base 3M + 1 has no nice two-run number, and the conclusion of
Theorem R holds for every prime M ≥ 3,700,000 without further hypothesis. *Proof.* ⌈13m/100⌉ − 1 ≤ L − E. ∎

**Proof of Theorem R.** Let M ≥ 3,700,000. (S1) for the digits of 𝒮 holds as above (M ≥ M_S1, Lemma E, (H)); (S3)
holds (M ≥ M_D). Suppose no digit of n is as in (a). Then every digit x of n with M ∤ x, 1 ≤ x ≤ m − 1, outside 𝒮
has its run ≤ E − 1: if its end (on its side) were ≥ E, Proposition A at 3,700,000 would put it in a listed class;
for 3 ∤ x that is (a); for 3 | x the listed classes outside 𝒮 are the six of (a), and those with M ≥ M_A are
excluded by Theorem A3. The argument "the words" above then applies verbatim (it uses (S2) only for the two digits
of n and on their own side) and n is not nice. (b): for M ≥ 10,819,336 use Proposition A at 7,875,024 and
Theorems B, A1 as in (S2)(i): a digit with 3 ∤ x, the profile P* and an end ≥ E has |τ(x)| ≤ 22 and M below the
threshold of |τ(x)|; and 3 | x is impossible because M ≥ M_T3. (c): a digit of a class listed at 7,875,024 that
violates P* at a prime M ≥ 10,819,336 is one of 1, 2, m − 1, m − 2 (Lemma E) or one of the digits of Computation X₂
(the argument of §9 with the 49 classes and the threshold 10,819,336; the cubes among the listed |τ| are again 1
and 8), all of which have both ends ≤ E − 1. ∎

## 11. The finite range (designed, implemented, validated, costed; not run when written: see the notes at the top)

| range of M (prime) | primes | what has to be done | cost |
|---|---|---|---|
| M ≤ 333,333 (b ≤ 10⁶) | — | done: `PUSH24/XII6/run1e6` (every base, exact) | — |
| 333,334 ≤ M < 3,700,000 | 234,732 | every digit: the unmodified `bridge.c` of XII-6 (b ≤ 1.6·10⁷ covers M ≤ 5.3·10⁶); no hypothesis needed | Σ b = 1.39·10¹²; at 6.0·10⁻⁷ s per unit of b (XII-9's measurement on eventeo): **232 core-hours** |
| 3,700,000 ≤ M < 10,819,336 | 451,955 | Theorem R(a): the digits of the 158 classes of 3 ∤ x (331 per prime) and, below 7,875,024, of the six classes of 3 \| x (12 per prime), cut 7/100 | lists 5.7 ms + probe 3.0 ms per prime: **about 1.1 core-hours** |
| 10,819,336 ≤ M < 44,184,955 | 1,956,491 | Theorem R(c): the digits with x³ ≡ ±τ (mod m), τ ≤ 22, M below the threshold of τ, without 1, 2, m − 1, m − 2 (about 12 per prime), cut 7/100; the exceptional digits are done (Computation X₂) | `bridgeB.sh`: lists 0.15 ms, probe 0.08 ms per prime: **about 7 minutes of CPU**; designed and measured on slices, **not run** |

**Computation X₂ (`compX2.sh`; run, 18:09–18:10 UTC; part of Theorem R(c), not of Theorem C).** The pipeline of
Computation X with the 49 classes listed at 7,875,024 and the threshold 10,819,336: 1,226,274 integers
q⁰²ν³ − r³τ² (84 of them zero: the digits 1, 2, m − 1, m − 2), 150,224 triples, **126,026 primes
(10,819,643 ≤ M ≤ 36,203,714,791), 262,254 digits, 524,508 digit-ends, each decided by an exhibited collision inside
the window of length E; every witness re-checked, 0 wrong** (`exc2.summary`, `exc2_probe.summary`).

**The bridge of Theorem R(c)** (`bridgeB.sh`: `mkdig3b.py` | `probe3 run 7 100` | `bridgeB_agg.py`). Measured on three
slices of 20,000 values of M (at 12, 20 and 30 million; 3,623 primes, 62,746 digits, 1,816,519 cube digits computed,
14.5 per digit-end): every digit-end decided; at 20 million: 481 ms of lists (0.3 s of it the sieve), 101 ms of
probe for 1,198 primes. The run over the whole range was prepared and its launch was declined by the harness
(18:12 UTC); it was not started by any other route. If it is run and reports no undecided digit-end, Theorem R(c)
gives: *under (H), no nice two-run number in base 3M + 1 for every prime M ≥ 10,819,336.*

**The prober** `probe3.c` (= `PUSH24/XII10/probe.c` with the cut as a parameter and the predicted intervals of §5
for the cosets of 3ℤ): for each listed digit and each end it looks for a cube position and a square position
inside the window of length C with the same digit and prints the witness; anything else is printed as undecided.
Digit lists: `mkdig3.py` (cube roots modulo M, each digit re-checked against the definition of its class).
**Validation** [P (KT-P), and the cost sample `bridge_cost.out`]: on 24 bases from 120,028 to 15,960,082 the prober
and `bridge.c` (`ends rdig`: its sieve and the definitional recurrences) agree on cuts, digit counts and checksums;
for the classes of the theorems (1,424 digits) no digit-end is long and none is undecided; for the 40 digits of 𝒦₃
at the cut 7/100 the 4 exact long ends are among the 10 digit-ends the prober leaves undecided. Cost sample: ten chunks of 2,000 values of M (1,303 primes, 141,536 digits):
no undecided digit-end; witnesses of the same program re-checked with big integers in Computation X (199,268) and
on 32 bases (3,772).
(H) is needed in this range as well; XII-12 states it from M = 631.

## 12. Proved / computed / measured / assumed

| statement | status |
|---|---|
| (H): every 𝒦₃ digit has both ends ≤ L − ⌈7m/100⌉ | **assumed** here (Theorem E of XII-12, M ≥ 631; checked there, not by me) |
| Lemmas 1–6 (certificate at the five resonant frequencies; one fraction) | **proved** from [X7.1], [X5.7] |
| the lists of Proposition A | **computed (finite, part of the proof)**: `thresholds.py` |
| Lemmas 7–11, 13 (3 \| x: digits modulo 3 and M, matched rectangles), Theorem A3 | **proved**, given (★) (`thresholds.out` §2: **computed, part of the proof**) |
| Lemmas 14–16, Theorem A1 (3 ∤ x, \|τ\| ≤ 10) | **proved**, given (★₁) (`thresholds.out` §4: **computed, part of the proof**) |
| Lemmas 17, 18, Theorem B | **proved**, given the computed bounds 𝔅 < ½ (`thresholds.out` §4: **computed, part of the proof**) |
| Lemmas 19, 20, Theorem D | **proved**, given XII-8's Theorem 2 and Lemma 5 and the computed bounds 0.24265, 0.27163 |
| Lemma E | **proved** (explicit collisions); the cases x = 1, 2, m − 1 cited |
| Computation X: 48,030 primes, 99,634 digits, a collision in both ends of each | **computed (finite, part of the proof)**: `compX.sh`, witnesses re-checked |
| Theorem C (M ≥ 44,184,955, under (H)); Theorem R (M ≥ 3,700,000, under (H)) | **proved**, given all of the above |
| Computation X₂ (126,026 primes ≥ 10,819,336, 262,254 digits), for Theorem R(c) | **computed (finite, part of R(c))**: `compX2.sh`, witnesses re-checked |
| the finite range M < 44,184,955 | **open** when written; since run for 3,700,000 ≤ M < 44,184,955 (bridge run and range A: the notes at the top); 333,334 ≤ M < 3,700,000 still open |
| every digit outside 𝒦₃ has both ends < 0.07·m (the goal (G) as posed) | **measured only** (KT-0); proved here for every digit outside 𝒮 (M ≥ M₃), not for (1; ±t), 2 ≤ t ≤ 6 |
| the largest ends: 𝒦₃ 0.1112·m; (1; ±2) 0.0565·m; nothing else reaches m/25 | **measured only** (KT-0) |

**Double precision.** The thresholds are the least integers at which inequalities evaluated in double precision
hold. Their relative excess at the threshold is at least 1.15·10⁻⁹ (the smallest: (★₁) for τ = ±10 at M₃ itself;
then 2.6·10⁻⁹, 3.3·10⁻⁹, 4.2·10⁻⁹: `thresholds.out` §5), against rounding errors below 10⁻¹² for sums of at most a
few hundred terms; every inequality gains about 1/(2M) per unit of M, so at threshold + 1,000 the excess is above
10⁻⁵. The bounds of Theorem D have margins above 0.2. The exceptional primes of Computation X start at 44,186,147.

**The kill test KT-0** (`SKETCH.md` §1, §4; `kt.summary`): all digits of 199 bases b = 3M + 1 (m from 100,029 to
15,900,009; 160 of them above 10⁶), exact ends of every digit with an end ≥ m/25 (182 digit-ends). Outside 𝒦₃ the
largest end is 0.05651·m (b = 953,872) and 0.05581·m for m ≥ 10⁶, always a digit of (1; ±2); no digit with 3 ∤ x
reaches m/25 in any of the 199 bases. By the rule fixed in advance, (G) stands.

## 13. What a smaller E₃ would give, and what would not

- The bar for a digit outside 𝒮 is L − E₃. With (H) as stated it is 0.07·m, and everything above is at that bar.
- **E₃ = m/9 + O(m^(3/4)) changes nothing in the range that matters.** With the explicit form m/9 + (32/3)M^(3/4) + 24
  of the outside lead, L − E₃ ≥ 0.085·m only for m ≥ 2·10¹²; all thresholds here are below 5·10⁷.
- **What would help: (H′) "every 𝒦₃ digit has both ends ≤ ⌈23m/200⌉ − 1" on the computed range of the other prover**
  (true on all data: the largest 𝒦₃ end for m ≥ 10⁶ is 0.1112·m at m ≈ 2.7·10⁶, and it is its witnesses' cut that
  has to move from 13/100 to 23/200). Then the bar is 17/200 and (`thresholds.out` §6): the classification of
  3 ∤ x starts at M ≈ 1,700,000 instead of 3,600,000 (the all-digit range falls from 232 to 50 core-hours); the
  classes of 3 | x are closed from 3,896,526 instead of 7,875,024; the classes (1; ±τ), |τ| ≤ 22, from 19,628,065
  instead of 44,184,955. The proofs are the same with α = 17/200 (every lemma here is written for a general α or
  β); the profile and Computation X would be rerun.
- The lists do not force anything on the other prover: with (H) as stated the list at M₃ is 8 + 32 classes.
