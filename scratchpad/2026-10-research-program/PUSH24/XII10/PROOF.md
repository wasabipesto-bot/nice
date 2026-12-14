# XII-10: the residual classes of m = 9M. Conjecture 12 for b = 9M + 1, M prime ≥ 4,775,437 (2026-12-14, 10:36–12:47 UTC)

*Independently checked 2026-12-14 (`CHECK.md`: no error; every constant, the class lists, the exceptional digits of Theorem B(b) and all their witnesses reproduced by separate code; the bridge over the 200,353 primes 1,777,778 ≤ M < 4,775,437 run and verified; a counterexample search on 304 primes up to 2.4·10⁸ found none). The checked text is kept unchanged as `PROOF-v1.md`; this file differs from it only by this note. Corrections from the check, to be read into the text below: (1) Theorem A, step 2: for the two digits (m ± 3)/2 the stated bound should read (M − 3)/4 − 9, not (M − 3)/4 (the profile M/5 that is used remains valid); (2) Theorem B(b): "exactly 25,037 primes" is a computed fact (reproduced in both directions by the check), not proved in the text; (3) Lemma 8(c): the factor is 1.00061, not 1.0007 (1.0007·8 exceeds 8.005; with 1.00061 the bound holds); (4) `compX.sh` deletes the witness file after use: the witnesses are regenerated identically by the prober and a copy is kept by the check under `check2/`. Note added 2026-12-14 14:07 UTC.*

**What is reached.** For every prime **M ≥ M₁ = 4,775,437** the base b = 9M + 1 has no nice two-run number
(Theorem C). The analytic part is complete for every residual class of XII-9: each class has an explicit
threshold above which none of its digits has an end ≥ ⌈0.0885·m⌉; for the one class whose threshold is high, a
middle-of-the-word theorem (Theorem D) takes over from M = 4,775,437.

| class | threshold (primes M ≥) | by |
|---|---|---|
| 3 \| x: (2; ±3) | 1,552,263 | exact counting (Theorem A) |
| 3 \| x: (4; ±3) | 388,061 | exact counting |
| 3 \| x: (6; ±3) | 271,314 | exact counting |
| 3 \| x: (8; ±1) | 136,820; the two digits (m ± 3)/2: 311,261 | exact counting |
| 3 \| x: (4; ±1) | ends: **16,161,395**; no nice word: **4,775,437** | exact counting (Theorem A); the middle (Theorem D) |
| 3 ∤ x: (2; ±τ), (4; ±τ) (16 classes up to sign) | 1,777,778 | weighted certificate + Lemma V (Theorem B), and an exact probe of 150,870 exceptional digits at 25,037 primes (Computation X) |
| 3 ∤ x: (8; ±τ), (2; ±79, ±83, ±97), (4; ±77, ±85) | 1,777,778 | XII-9's certificate itself (they leave its list at M₀ = 1,777,778) |

**What is not reached.** A statement for the primes 1,777,778 ≤ M < 4,775,437 (200,353 primes): there only the
class (4; ±1) is open (2 or 6 digits per base), and an exact prober for it is written, validated and costed
(§9: about half a minute on one core of eventeo); **it has not been run**. Below 1,777,778 nothing is changed (XII-9
Corollary 5 for 10⁶ ≤ M ≤ 1,777,777; the range M < 10⁶ of XII-9 §10). Nothing is in Lean. No independent check
has been made of this file.

**The two places I would attack first.**
1. **§3, Lemma 3 and Lemma 4** (the matched rectangle): that on the arc of z stated there, for every n of the
   window, the cube digit is *exactly* 9(z − δ) + ρ_S + [z − δ ≥ σ*], including the carry (one ambiguous value of
   z next to the carry line, the reductions modulo 9M at z ∈ {0, 1, M − 2, M − 1}, the shift δ when the residue
   modulo 9 wraps), and that the worst starting phase leaves a window of Δ-length ℓ = (1 − g/2)/2 with arc ℓ·M.
   All thresholds of Theorem A are 1/ℓ⁴ times constants; an error in ℓ moves M₁ (ℓ is tested: the smallest
   observed product is within 4 % of ℓ² in every class, `ktA.summary`).
2. **§5–§7, the weighted certificate and Lemma 9**: that XII-7's Theorem 1 survives the replacement of the
   median split by weights (mass b·‖α‖₂‖β‖₂), and that |P(jM)| for 9 ∤ j is bounded by the Fourier expansion on
   ℤ/m with *no* main term — every frequency met is (r − jM)·s/m, whose distance to ℤ is at least |ν_M(r)|/m.
   The non-resonant term is 0.458 of the 0.5 available at M = 1,777,778, so the 3 ∤ x part has little room there:
   an error of 8 % in the norm bound ‖α‖₂‖β‖₂ would move its threshold (to about 2.1·10⁶; the bridge would then
   also need those classes up to it).

(Theorem D is short and rests on XII-8's checked Theorem 2; its one new step is the integrality argument of §8, which
is where it would break. If it did, M₁ would be 16,161,395, from Theorem A alone.)

Everything below is proved here line by line, except the inputs marked **[C12]**, **[N]**, **[X5.n]**,
**[X7.1]**, **[X7.R]**, **[X8.n]**, **[X9.n]** (§1: exact statements and the hypotheses I checked). Two finite
computations are part of the results: the thresholds and lists (`thresholds.py` → `thresholds.out`, 5 s), which are
part of Theorems A, B, C, D; the exceptional primes and the probe of their digits (`compX.sh`: `exc.c`, `exc_digits.py`,
`probe.c`, `probe_check.py` → `exc.out`, `exc_digits.in`, `exc_probe.S.out`, `exc_probe.verify`; 5 s), which are part of Theorem B. Every lemma has a
test in `check.py` (part letters in brackets; output `check.out`).

## 0. Setting and results

b = 9M + 1, m = b − 1 = 9M, M prime, L = ⌈b/5⌉, e(z) = exp(2πiz), e_M(z) = e(z/M), ‖z‖ the distance to ℤ.
**E = E(m) = ⌈0.0885·m⌉ = ⌈177m/2000⌉.** J(x), K(x) are the ends of [C12]. A digit is 1 ≤ x ≤ m − 1 with M ∤ x.
For integers a, n, [a]_n is the residue of a in [0, n) and "centred residue" means the residue in (−n/2, n/2].
K_T(z) := Σ_{0≤j<T} e(jz), so |K_T(z)| = |sin πTz / sin πz| ≤ min(T, 1/|sin πz|) ≤ min(T, 1/(2‖z‖)), and
F_T(z) := |K_T(z)|² = Σ_{|κ|<T} (T − |κ|)·e(κz) (so D_T = F_T/T² in the notation of XII-9).

**Digits with 3 | x.** x = 3x′, 1 ≤ x′ < 3M, M ∤ x′. Write

  x′³ = 3M·c + y (0 ≤ y < 3M),  x′² = M·q₂ + s′ (1 ≤ s′ ≤ M − 1).

Then x² = m·q₂ + 9s′ (so s = x² mod m = 9s′ and q₂ is also the quotient of x² by m) and x³ = 9m·c + 27y. The class
(q⁰; t) is: q⁰·y = 3M·a + t with gcd(a, q⁰) = 1 (as in XII-9 §0). **ν_M(r)** := the centred residue of r·x′²
modulo M (r ≥ 1).

**Digits with 3 ∤ x.** s = x² mod m is a unit modulo m. The class (q⁰; τ) is: q⁰·(x³ mod m) = a·m + τ, gcd(a, q⁰) = 1.
**ν_M(r)** := the centred residue of r·x² modulo M.

**Theorem A (3 | x; exact counting).** Let (q⁰; t) be one of (2; ±3), (4; ±1), (4; ±3), (6; ±3), (8; ±1) and let
M be a prime with M ≥ M_A(q⁰, |t|), where

  M_A(2, 3) = 1,552,263, M_A(4, 1) = 16,161,395, M_A(4, 3) = 388,061, M_A(6, 3) = 271,314,
  M_A(8, 1) = 136,820 for the digits x ≠ (m ± 3)/2 and 311,261 for x = (m ± 3)/2.

Then every digit x of the class (q⁰; t) of the base 9M + 1 has **J(x) ≤ E − 1 and K(x) ≤ E − 1**. More
precisely: inside each end of length E there are a position k of the cube and a position p of the square with
the same digit, with k in one residue class modulo q⁰, in an explicit window of about ℓM/(3|t|) consecutive members
of that class, and the common digit 9(z − δ) + ρ_S + [z − δ ≥ σ*] with z in an explicit arc of ⌊ℓM⌋ − 7 residues
modulo M (ℓ = ℓ(q⁰, t): §3; ℓ = 0.2711, 0.0868, 0.3855, 0.4237, 0.2934 for the five classes).
*The thresholds are the output of `thresholds.py` (a computation that is part of the theorem).*

**Theorem B (3 ∤ x; "Lemma V" and the weighted certificate).** Let M ≥ 1,777,778 be prime, m = 9M, and let x be
a digit, 3 ∤ x, of one of the 16 classes

  (2; ±τ), τ ∈ {7, 11, 25, 29, 43, 47, 61, 65};  (4; ±τ), τ ∈ {5, 13, 23, 31, 41, 49, 59, 67}.

(a) If |ν_M(r)| ≥ N_r for r = 1, …, 12, where

  **N = (1043, 810, 735, 544, 311, 147, 129, 88, 79, 61, 55, 46)**,

then J(x) ≤ E − 1 and K(x) ≤ E − 1.
(b) The digits x of these classes with |ν_M(r)| < N_r for some r ≤ 12 exist for exactly 25,037 primes
M ≥ 1,777,778 (the largest is 18,049,792,417); they are 150,870 digits in all, and each of them has
J(x) ≤ E − 1 and K(x) ≤ E − 1.
*(a) rests on the computed inequality of `thresholds.out` §3 (largest value 0.46518 < ½). (b) is a finite
computation that is part of the theorem (Computation X: the list of primes by factoring 129,152 integers, and
for each digit of the list an exhibited equality of a cube digit and a square digit inside both ends).*

**Theorem D (the middle of the word for the class (4; ±1)).** Let M ≥ 4,775,437 be prime, m = 9M, 𝒞₄(m) the set
of digits of the class (4; ±1) and 𝒦₉(m) that of (2; ±1). Let n = [a]^u [c]^v (u + v = L) be a two-run word in base
9M + 1 with a ≠ c, a, c ∈ 𝒞₄(m) ∪ 𝒦₉(m), not both in 𝒦₉(m), and min(u, v) ≥ 4m/45 − 3.8. Then n is not nice: two square
digits of the longer run coincide, or a square digit of the longer run equals a cube digit of a designated middle
segment (the segment of X₇ = 3a²c − 2a³ if a + c ≠ m; of X₅ or X₃ if a + c = m).
*Rests on Theorem 2 and Lemma 5 of XII-8 and on two computed bounds (`thresholds.out` §4: 0.41011 and 0.27403).*

**Theorem C.** Let M ≥ 4,775,437 be prime. Then the base b = 9M + 1 has no nice two-run number.
More precisely, for every prime M ≥ 1,777,778: if n = [a]^u [c]^v is nice in base 9M + 1, then M < 4,775,437, one of
a, c is a digit of the class (4; ±1) whose own end is ≥ E (K(a) ≥ E, resp. J(c) ≥ E), the other is a digit of
(4; ±1) or of 𝒦₉, and both runs are ≥ 4m/45 − 3.8. For M ≥ 16,161,395 the conclusion "no nice two-run number" follows
from the ends alone (Theorems A, B), without Theorem D.
*Theorem C rests on Theorems A, B, D, on XII-9's Proposition A and Theorem 4 at M₀ = 1,777,778 (the lists recomputed:
`thresholds.out` §1), and through them on [X8.2], [X8.4], [X8.2c], [X7.1], [X5.n], [C12].*

**Lemmas of independent use** (hypotheses weaker than "G = 9"; §10): Lemma 6 (an arithmetic progression modulo
a prime in an arc, with Fejér weights); Theorem 1w (the certificate with weights, any m = G·M); Lemma 9 (the sums
P(jM) for m = G·M and a unit s modulo G).

## 1. Inputs (cited; hypotheses checked)

- **[C12]** (`DAN12/C12/SKETCH.md`; `PUSH24/XII2/PROOF.md` §0): if n = [a]^u [c]^v is nice then u + v = L, v ≤ J(c),
  u ≤ K(a). J(x) is the largest v ≤ L − 1 such that the low v digits of the b-adic x²/m² and −x³/m³ are 2v distinct
  values; K(x) the largest u ≤ L − 1 such that the forced digits (digits z₂+1 … u−3 after the point of (x/m)²,
  digits z₃+1 … u−4 of (x/m)³; z₂ ≤ 1, z₃ ≤ 2 the numbers of leading zeros) are distinct.
- **[N]** (Lemma N(i) of `PUSH24/XII2/PROOF.md`; every b ≥ 3, 1 ≤ x < m): with X = x³,
  F(k) := X·C(k, 2) + X·k/m + X/m² and **D(k) := ⌊b·{F(k)/m}⌋** for k ∈ ℤ, digit j ≥ 1 after the point of (x/m)³ is
  D(j − 1), and digit j ≥ 0 of the b-adic −x³/m³ is D(−j − 1).
- **[X5.1]** (Lemma 1 of `PUSH24/XII5/PROOF.md`; x² = q₂m + s): digit p ≥ 2 of the b-adic x²/m² is N + [N ≥ s],
  N = [(p + 1)s − q₂ − 1]_m; digit j ≥ 1 after the point of (x/m)² is N + [N + s ≥ m], N = [q₂ + (j − 1)s]_m.
  In both cases the digit is ≡ A + l (mod b) with A = s + 1, l = [p·s − q₂ − 1]_m (low), A = −s, l = [q₂ + j·s]_m (high).
- **Windows of an end.** By [C12], [N], [X5.1]: *if a cube position k ∈ [−E, −1] and a square position p ∈ [2, E − 1] of
  the low end have the same digit, then J(x) ≤ E − 1; if a cube position k ∈ [2, E − 5] (digit k + 1 of (x/m)³) and a
  square position j ∈ [2, E − 3] of the high end have the same digit, then K(x) ≤ E − 1.* (Low: J(x) ≥ E would make
  the digits 0 … E − 1 of both expansions distinct; cube digit j is D(−j − 1). High: if K(x) = u ≥ E (≥ 9), the forced
  digits for u contain the square digits 2 … E − 3 and the cube digits 3 … E − 4, because z₂ ≤ 1, z₃ ≤ 2.)
- **[X5.2], [X5.3], [X5.4-form], [X5.5-proof]** (`PUSH24/XII5/PROOF.md` §§1–3, as restated in `PUSH24/XII7/PROOF.md`
  §1). If J(x) ≥ E or K(x) ≥ E (E ≥ 7), T := ⌊(E − 5)/2⌋ ≥ 1: there are 2T − 1 consecutive square positions
  k_c − T + 1, …, k_c + T − 1 with digits y_p ≡ A + l_p (mod b), l_p = [l + p·s]_m, and 2T − 1 consecutive cube
  positions k₀ − T + 1, …, k₀ + T − 1, digits ⌊b{φ(k)}⌋, φ(k) = F(k)/m, all 2(2T − 1) digits pairwise distinct.
  a_i := l_{k_c+i}, b_j := [j·s]_m (0 ≤ i, j < T); then l_{k_c+i−j} = [a_i − b_j]_m, the a_i are distinct elements of
  [0, m), and so are the b_j. f(z) = sinc²(2z)/(1 − 4z²), F = f̂ ≥ 0, F(0) = ½, F(t) = (2 − |t| + sin(π|t|)/π)/4 on
  |t| ≤ 2; Ψ_y(φ) := Σ_ν f(b(φ − ν) − y − ½) = (1/b)·Σ_{|h|<2b} F(h/b)·e(h(φ − (y + ½)/b)), and Ψ_y(φ) ≤ 0 whenever
  0 ≤ y < b and ⌊b{φ}⌋ ≠ y; for an integer Δ, Σ_h F(h/b)·e(−hΔ/b) = b·[b | Δ]. (Low end: A = s + 1, a_i =
  [(T + 1 + i)s − q₂ − 1]_m; high end: A = −s, a_i = [q₂ + (z₂ + T + i)s]_m.)
- **[X7.1-proof]** (the proof of Theorem 1 of `PUSH24/XII7/PROOF.md`; m = G·M, M prime, M ∤ x, 1 ≤ T ≤ M): with
  w_T(κ) = (T − |κ|)₊/T² and U(h) := Σ_κ w_T(κ)·e(h·φ(k₀ + κ)): |U(h)| ≤ ρ := √(m/d)/T for every h with M ∤ h,
  1 ≤ |h| ≤ 2m − 1 (d = gcd(x³, m)); the only other non-multiples of M with |h| < 2b are ±(2m + 1), where
  F ≤ π²/(24b³); F(2m/b) ≤ π²/(3b³).
- **[X7.R]** (Lemma R of `PUSH24/XII7/PROOF.md` §6; M an odd prime). Q(t) = α·C(t, 2) + βt + γ with integers α, β, γ,
  M ∤ α; integers s, c with M ∤ s; 1 ≤ T₁, T₂, T₃ ≤ M; w₁(t) = (T₁ − |t − t₀|)₊, w₂(p) = (T₂ − |p − p₀|)₊ on ℤ,
  w₃(y) = Σ_{y′≡y (M)} (T₃ − |y′ − y₀|)₊ on ℤ/M. Then
  |Σ_{t,p} w₁(t)w₂(p)w₃(Q(t))·[Q(t) ≡ c + ps (mod M)] − (T₁²/M)·Σ_p w₂(p)w₃(c + ps)| ≤ √M·T₁T₂T₃.
  [D2: re-tested here by brute force on 150 random instances.]
- **[X9.A], [X9.3], [X9.T], [X9.W], [X9.4]** (`PUSH24/XII9/PROOF.md`: Proposition A with its Computation T, Lemma 3,
  Theorem W with its application, Theorem 4), **at M₀ = 1,777,778 instead of 10⁶.** Computation T is stated there
  for any M₀ ("Fix M₀ … for every prime M ≥ M₀"), and the proofs of Proposition A, of the application of Theorem W
  (hypothesis M ≥ 900·q·|τ|; bound + 6 < 0.0885·m, a difference increasing in M) and of Theorem 4 use M₀ only through
  the lists. Rerun at M₀ = 1,777,778 (`thresholds.out` §1; the same code `lib9.table9`, `table1`): thresholds
  ½ − Ē₉ = 0.415823, ½ − Ē₁ = 0.247468; the listed classes with 3 | x are the same 17 as at 10⁶; with 3 ∤ x there
  are 49: q⁰ = 1 (18 values of |τ|), 5 (11), 7 (4), all closed by the walls (900·q|τ| ≤ 510,300 ≤ M₀, bound + 6 ≤
  0.05624·m), and **q⁰ = 2: |τ| ∈ {7, 11, 25, 29, 43, 47, 61, 65}; q⁰ = 4: |τ| ∈ {5, 13, 23, 31, 41, 49, 59, 67}.**
  So: *for a prime M ≥ 1,777,778, a nice two-run number n = [a]^u [c]^v in base 9M + 1 has a ∈ ℛ′(m) with K(a) ≥ E,
  or c ∈ ℛ′(m) with J(c) ≥ E, where ℛ′(m) is the set of digits of the five classes of Theorem A and the 16 classes
  of Theorem B.* (XII-9's check covered M₀ = 10⁶; at M₀ = 1,777,778 part M of `check.py` tests the lists on real
  digits of six primes: listed classes below S₉, S₁, unlisted ones excluded.)
  [X9.3]: for 3 ∤ x, 1 ≤ j ≤ 17, j/9 = p/r in lowest terms and ϱ_p = ‖p·x³/m‖:
  |U(jM)| ≤ r^(−1/2)·[D_T(ϱ_p/r) + (r − 1)r²/T²].
- **[X8.2c]** (Lemma 2(c) of `PUSH24/XII8/PROOF.md`): if n = [a]^u [c]^v is nice and m ∤ a², then u ≤ m/gcd(a², m) + 4; if
  m ∤ c², then v ≤ m/gcd(c², m) + 3. **[X8.4]**: used only inside [X9.4].
- **[X8.2]** (Theorem 2 of `PUSH24/XII8/PROOF.md`; independently checked there). m = G·M, M prime, n = [a]^u [c]^v, u + v = L,
  w = min(u, v) ≥ 5, W = L − w, T₁ = ⌊(w − 3)/2⌋, T₂ = ⌊(W − 3)/2⌋, n₂ = ⌈T₂/2⌉; G | a³, a²c, ac², c³; a designated segment with cube X
  (X₁ = 3ac² − 2c³ and X₇ = 3a²c − 2a³ for every split; X₅ = a³ + 3ac² − 6a²c for u ≥ v; X₃ = c³ − 6ac² + 3a²c for u < v), M ∤ X,
  T₁ ≤ M, d = gcd(X, m); m ∤ a² (u ≥ v), m ∤ c² (u < v). If the square digits of the window 𝒫 of the longer run are pairwise
  distinct and none equals a cube digit of the window 𝒬 of the segment, then
  ½ ≤ Φ := 2·Σ_{j=1}^{2G−1} F(jM/b)·D_{T₁}(jX/(Gm)) + (√(m/d)/T₁)·(b/n₂ − ½) + 3π²/(4b³).
- **[X8.5]** (Lemma 5 of `PUSH24/XII8/PROOF.md`): if moreover G | X, θ ≤ w/m, w ≤ L/2, 0 < θ ≤ 1/10, (1/5 − θ)m > 3.8, then the
  non-resonant part of Φ is at most E(θ, G, m) := 8·√(m/G)·(m + 1)/((θm − 4)·((m + 1)/5 − θm − 4)), decreasing in m; the
  resonant part is at most 2·Σ_j F(jM/b)·min(1, (c_G/d_j(X))²) with c_G := G·m/(θm − 5) and d_j(X) := the distance from j·X to
  the nearest multiple of G·m; and Σ_{j=1}^{2G−1} 2F(jM/b) ≤ G − ½ + 4G/b.

# Part A. The classes with 3 | x: exact counting

## 2. The digits modulo 9 and modulo M

Throughout Part A: x = 3x′ as in §0, M ≥ 11.

**Lemma 1 (cube digit).** For k ∈ ℤ write 3y·k + c = M·η_k + ρ_k with 0 ≤ ρ_k < M, and put Λ_k := M − ρ_k. Then
(a) F(k) ≡ 27y·C(k, 2) + 9c·k + η_k + ω_k (mod m), with ω_k := ρ_k/M + y/(3M²) ∈ [0, 1);
(b) with ι_k := (27y·C(k, 2) + 9c·k + η_k) mod 9M:  **D(k) = ι_k + γ_k**, γ_k = [m·ω_k + ι_k + ω_k ≥ m] ∈ {0, 1};
(c) γ_k = 1 if ι_k ≥ 9Λ_k, and γ_k = 0 if ι_k ≤ 9Λ_k − 10;
(d) ι_k = 9·z_k + c̄_k with c̄_k = η_k mod 9 and z_k = (3y·C(k, 2) + c·k + ⌊η_k/9⌋) mod M.

*Proof.* X = 27x′³ = 9m·c + 27y, so X·C(k, 2) ≡ 27y·C(k, 2) (mod m); X·k/m = 9ck + 3yk/M; X/m² = c/M + y/(3M²). The
non-integral part of F(k) is (3yk + c)/M + y/(3M²) = η_k + ρ_k/M + y/(3M²), and ρ_k/M + y/(3M²) ≤ (M − 1)/M + (3M − 1)/(3M²)
< 1. This is (a). (b): [N] with f := F(k) mod m = ι_k + ω_k ∈ [0, m): b·f/m = f + f/m, so D(k) = ι_k + ⌊ω_k + (ι_k + ω_k)/m⌋
and 0 ≤ ω_k + (ι_k + ω_k)/m < 2. (c): γ_k = 1 ⇔ ι_k ≥ m − m·ω_k − ω_k = 9Λ_k − (3y/M + ω_k), and 0 ≤ 3y/M + ω_k < 10.
(d): 27y·C(k, 2) + 9ck + η_k = 9(3y·C(k, 2) + ck + ⌊η_k/9⌋) + (η_k mod 9), and (9A + r) mod 9M = 9(A mod M) + r for
0 ≤ r < 9. ∎

**Lemma 1′ (square digit).** With (ρ_S, σ*, u₀) = ((−q₂ − 1) mod 9, s′, ⌊(−q₂ − 1)/9⌋ + s′) at the low end and
(q₂ mod 9, M − s′, ⌊q₂/9⌋ − s′) at the high end, the square digit at position p (p ≥ 2 low; p ≥ 1 high) is

  **y_p = 9·u_p + ρ_S + [u_p ≥ σ*],  u_p = (u₀ + p·s′) mod M.**  (1 ≤ σ* ≤ M − 1.)

*Proof.* [X5.1] with s = 9s′. Low: (p + 1)·9s′ − q₂ − 1 = 9((p + 1)s′ + ⌊(−q₂ − 1)/9⌋) + ρ_S, so N = 9u_p + ρ_S, and
N ≥ 9s′ ⇔ u_p ≥ s′ (0 ≤ ρ_S ≤ 8). High: q₂ + (p − 1)·9s′ = 9(⌊q₂/9⌋ + (p − 1)s′) + ρ_S, N = 9u_p + ρ_S, and
N + 9s′ ≥ 9M ⇔ u_p + s′ ≥ M. ∎
[A: 12 bases, M from 20,011 to 3,000,017, every digit of the five classes: the first 40 positions of each end
against the recurrences of [C12], 120 random positions against [N], [X5.1]; (b)–(d) and the rule (c) at every
tested position; 0 failures.]

**Lemma 2 (one polynomial along a residue class).** Let k₀ ∈ ℤ, c° := η_{k₀} mod 9, and for n ∈ ℤ put k = k₀ + q⁰n,
e_n := ⌊(ρ_{k₀} + 3t·n)/M⌋. Then ρ_k = ρ_{k₀} + 3tn − M·e_n, η_k = η_{k₀} + 9a·n + e_n, and

  ι_k = (9·Q(n) + c° + e_n) mod 9M,  Q(n) := 3y·C(k₀ + q⁰n, 2) + c·(k₀ + q⁰n) + a·n + ⌊η_{k₀}/9⌋.

Q(n) = α·C(n, 2) + βn + γ with integers α = 3y·q⁰², β, γ, and M ∤ α. Consequently, with **z := Q(n) mod M**:
if 2 ≤ z ≤ M − 3 and −10 ≤ c° + e_n ≤ 18, then ι_k = 9z + c° + e_n.

*Proof.* 3y·q⁰ = 9M·a + 3t (the class), so 3y·k + c = M·η_{k₀} + ρ_{k₀} + (9Ma + 3t)n = M(η_{k₀} + 9an + e_n) + (ρ_{k₀} + 3tn − Me_n),
and the last bracket is in [0, M). Then 27y·C(k, 2) + 9ck + η_k = 9Q(n) + c° + e_n. C(k₀ + q⁰n, 2) = C(k₀, 2) + q⁰k₀·n +
q⁰²·C(n, 2) + C(q⁰, 2)·n. M ∤ 3y·q⁰²: M > 8 ≥ q⁰ and M ∤ y (M ∤ x′). For 2 ≤ z ≤ M − 3: 0 ≤ 18 − 10 ≤ 9z + c° + e_n ≤
9(M − 3) + 18 < 9M. ∎
[B: 2,850 (digit, base point, n): the three identities exactly.]

## 3. Matched rectangles

Fix an end, i.e. (ρ_S, σ*, u₀) of Lemma 1′, and the residue class k = k₀ + q⁰n of Lemma 2. For an integer δ put

  **𝔡_n := M·(c° + 9δ − ρ_S − 1) + ρ_{k₀} + σ* + 3t·n** (an integer, linear in n).

In words: 𝔡_n/M is the difference between the "coset phase" (3yk + c)/M of the cube and the phase
ρ_S + 1 − σ*/M of the squares, lifted from ℝ/9ℤ; modulo 9M, 𝔡_n ≡ G(k) := 3y·k + c − M(ρ_S + 1) + σ*.

**Lemma 3 (matched arc).** Let I be a set of integers n with 0 ∈ I, let δ ∈ ℤ, and suppose d₁ ≤ 𝔡_n ≤ d₂ for
n ∈ I, with d⁻ := min(d₁, 0), d⁺ := max(d₂, 0) and d⁺ − d⁻ ≤ M − 8. Let 𝒜 be the set of residues
z ≡ σ* − d⁻ + 4 + i (mod M), 0 ≤ i ≤ M − (d⁺ − d⁻) − 8 (an arc of M − (d⁺ − d⁻) − 7 residues). Then δ ∈ {−1, 0, 1},
and for every n ∈ I and every integer z ∈ 𝒜 with 2 ≤ z ≤ M − 3: if Q(n) ≡ z (mod M), then

  **D(k₀ + q⁰n) = 9(z − δ) + ρ_S + [z − δ ≥ σ*],**

which is the square digit y_p of every position p with u_p = z − δ.

*Proof.* Let n ∈ I, e = e_n, ρ = ρ_k, Λ = M − ρ, κ := c° + e + 9δ − ρ_S ∈ ℤ. Then 𝔡_n = M(κ − 1) + ρ + σ* with
0 < ρ + σ* < 2M, and |𝔡_n| ≤ M − 8, so κ ∈ {−1, 0, 1}. For n = 0: e₀ = 0, so 9δ = κ₀ + ρ_S − c° ∈ [−9, 9]: δ ∈ {−1, 0, 1}.
Hence c° + e = κ + ρ_S − 9δ ∈ [−10, 18], and by Lemma 2, ι_k = 9z + c° + e. By Lemma 1(c): γ_k = 1 if z ≥ Λ + 2
(9z + c° + e ≥ 9Λ + 18 − 10), γ_k = 0 if z ≤ Λ − 4 (9z + c° + e ≤ 9Λ − 36 + 18). So

  D(k) = 9z + c° + e + γ_k = 9(z − δ) + ρ_S + κ + γ_k,

and it remains to show κ + γ_k = w := [z − δ ≥ σ*]. Write z = σ* − d⁻ + 4 + i − M·ε with ε ∈ {0, 1} (possible because
5 ≤ σ* − d⁻ + 4 + i ≤ σ* + M − d⁺ − 4 < 2M).
- κ = 0: 𝔡_n = σ* − Λ, so σ* − d⁺ ≤ Λ ≤ σ* − d⁻. If ε = 0: z ≥ σ* − d⁻ + 4 ≥ Λ + 4, so γ = 1, and z − δ ≥ σ* + 3, w = 1.
  If ε = 1: z ≤ σ* − d⁺ − 4 ≤ Λ − 4, so γ = 0, and z − δ ≤ σ* − 3, w = 0.
- κ = 1: 𝔡_n = ρ + σ* ∈ (0, d⁺], Λ = M + σ* − 𝔡_n ≥ M + σ* − d⁺. If ε = 0: z ≤ σ* + M − d⁺ − 4 ≤ Λ − 4, γ = 0, and
  z − δ ≥ σ* + 3, w = 1. ε = 1 is impossible: Λ ≤ M gives σ* ≤ 𝔡_n ≤ d⁺, so z ≤ σ* − d⁺ − 4 < 0.
- κ = −1: 𝔡_n = ρ + σ* − 2M ∈ [d⁻, 0), Λ = σ* − 𝔡_n − M ≤ σ* − d⁻ − M. If ε = 1: z ≥ σ* − d⁻ + 4 − M ≥ Λ + 4, γ = 1, and
  z − δ ≤ σ* − d⁺ − 4 + 1 < σ*, w = 0. ε = 0 is impossible: Λ ≥ 1 gives z ≥ σ* − d⁻ + 4 ≥ M + 5.
In every case κ + γ = w. Finally 1 ≤ z − δ ≤ M − 2, so a position p with u_p = z − δ has y_p = 9(z − δ) + ρ_S + w
(Lemma 1′). ∎

**The geometry.** Let the cube positions of the end be the interval [k_lo, k_hi] ([−E, −1] or [2, E − 5]),
N₀ := ⌊(k_hi − k_lo + 1)/q⁰⌋, and

  **D₀ := 3|t|·(N₀ − 1)/M,  g := 9/q⁰ − D₀.**

**Lemma 4 (a matched rectangle of uniform size).** Let ℓ be a real number with 0 < ℓ ≤ ½, ℓ ≤ (1 − g/2)/2 and
ℓ ≤ D₀, and ℓ₁ := ℓ − 1.5|t|/M > 0. Then there are a residue class k₀ + q⁰ℤ, a set I of

  c₁ := ⌊ℓ₁·M/(3|t|)⌋

consecutive integers n with 0 ∈ I and all k₀ + q⁰n (n ∈ I) in [k_lo, k_hi], and δ ∈ {−1, 0, 1}, such that the
hypotheses of Lemma 3 hold with d⁺ − d⁻ ≤ (1 − ℓ)·M. So the arc 𝒜 has at least ℓM − 7 residues.

*Proof.* By symmetry (replace 𝔡 by −𝔡) let t > 0. For i = 0, …, q⁰ − 1 the class of k_lo + i contains the positions
k_lo + i + q⁰n, 0 ≤ n ≤ N₀ − 1. G(k_lo + i) = G(k_lo) + 3y·i and 3y = (9Ma + 3t)/q⁰, so modulo 9M

  G(k_lo + i + q⁰n) ≡ G(k_lo) + 9M·(a·i mod q⁰)/q⁰ + 3t·i/q⁰ + 3t·n.

i ↦ a·i mod q⁰ is a permutation of {0, …, q⁰ − 1} (gcd(a, q⁰) = 1). Hence the real numbers P/M, P ≡ G(k_lo + i) (mod 9M)
for some i, form a set 𝒮 ⊂ ℝ in which consecutive elements differ by at most 9/q⁰ + 3t/M (they are the points
G(k_lo)/M + 9j/q⁰ + ε_j, j ∈ ℤ, with 0 ≤ ε_j < 3t/M depending on j mod q⁰), and to each P/M ∈ 𝒮 belongs the *traverse*
[P/M, P/M + D₀], the values (P + 3tn)/M, 0 ≤ n ≤ N₀ − 1, of a lift of G/M along one class.
*Case 1: a traverse [P/M, P/M + D₀] contains 0.* Put α := max(P/M, −ℓ), β := α + ℓ. Then α ≤ 0 ≤ β and
[α, β] ⊂ [P/M, P/M + D₀] (ℓ ≤ D₀), and W := max(β, 0) − min(α, 0) = ℓ ≤ 1 − ℓ.
*Case 2: no traverse contains 0.* Let P⁺/M be the least element of 𝒮 that is > 0 and P⁻/M the largest that is ≤ 0;
they are consecutive, and P⁻/M + D₀ < 0. Put a₁ := P⁺/M > 0, a₂ := −(P⁻/M + D₀) > 0. Then
a₁ + a₂ ≤ 9/q⁰ + 3t/M − D₀ = g + 3t/M, so min(a₁, a₂) ≤ g/2 + 1.5t/M. If a₁ ≤ a₂ take [α, β] := [a₁, a₁ + ℓ₁] (inside the
traverse of P⁺, as ℓ₁ ≤ D₀); otherwise [α, β] := [−a₂ − ℓ₁, −a₂] (inside the traverse of P⁻). In both cases
W = min(a₁, a₂) + ℓ₁ ≤ g/2 + ℓ ≤ 1 − ℓ.
In every case the chosen traverse belongs to one class i and one lift, [α, β] has length ≥ ℓ₁ and lies in the hull
of the progression (P + 3tn)/M, 0 ≤ n ≤ N₀ − 1, of step 3t/M; so it contains the values of at least ⌊ℓ₁M/(3t)⌋ = c₁
consecutive n. Take c₁ of them, let k₀ be the position of one of them (re-index n so that it is n = 0), and let δ be
the integer with 𝔡₀ = that lift at n = 0 (it exists: both are ≡ G(k₀) modulo 9M, and 𝔡₀ runs through that class as
δ runs through ℤ). Then 𝔡_n ∈ [αM, βM] on I, d⁺ − d⁻ ≤ W·M ≤ (1 − ℓ)M ≤ M − 8 (ℓM ≥ 8). Lemma 3 gives δ ∈ {−1, 0, 1}. ∎

**Sizes.** With Lemma 4 put **T₁ := ⌊(c₁ + 1)/2⌋, T₃ := ⌊(ℓM − 6)/2⌋** (so 2T₁ − 1 ≤ c₁ and 2T₃ − 1 ≤ ℓM − 7), and
**T₂ := ⌊(E − 3)/2⌋** (the square positions 2, …, 2T₂ ≤ E − 3 lie in the window of either end).
[C: on 21 bases (M from 20,011 to 1,777,031), 588 digit-ends: the rectangle built exactly as in this proof
exists with these T₁, T₃ and W ≤ 1 − ℓ in every case (cases 1/2/3 = "contains 0 / a₁ ≤ a₂ / a₂ < a₁": 311 / 135 / 142);
the conclusion of Lemma 3 holds at every n of the window and five points of the arc for M ≤ 200,003, at 400 random
points otherwise, with the carry computed from its definition; all 5,373,168 solutions of the congruence are real
collisions. KT-A (220 bases, all digits of the five classes, rule "largest product"): 307,748,311 solutions, all real
collisions; the smallest product (Δ_b − Δ_a)(1 − W) observed is 0.0763, 0.0076, 0.1489, 0.1796, 0.0863 against ℓ² =
0.0735, 0.0075, 0.1486, 0.1795, 0.0861: the worst phase is attained.]

## 4. Counting: Proposition 5, Lemma 6, Lemma 7, Theorem A

**Proposition 5 (a collision from Lemma R).** In the situation of Lemmas 3, 4 let n₀ be the middle of 2T₁ − 1
consecutive elements of I, z₀ the middle of 2T₃ − 1 consecutive residues of 𝒜, p₀ := T₂ + 1, and

  S₂ := Σ_p w₂(p)·w₃(u_p + δ),  w₂(p) = (T₂ − |p − p₀|)₊,  w₃ = the triangle of half-width T₃ around z₀ on ℤ/M.

If **(T₁²/M)·S₂ > (√M + 8)·T₁T₂T₃**, then there are a cube position k = k₀ + q⁰n (|n − n₀| < T₁) and a square position
p (|p − p₀| < T₂) of the end with D(k) = y_p. Hence J(x) ≤ E − 1 (low end), resp. K(x) ≤ E − 1 (high end).

*Proof.* [X7.R] with Q of Lemma 2 (M ∤ α), s := s′ (M ∤ s′), c := u₀ + δ, and the three triangles (T₁ ≤ M/6, T₂ < M/2,
T₃ ≤ M/2): the weighted number 𝒩 of pairs (n, p) with Q(n) ≡ u_p + δ (mod M) satisfies 𝒩 ≥ (T₁²/M)S₂ − √M·T₁T₂T₃.
A pair of positive weight has n ∈ I, z := Q(n) mod M ∈ 𝒜 and u_p ≡ z − δ. If 2 ≤ z ≤ M − 3, then u_p = z − δ (both in
[0, M)), and Lemma 3 gives D(k) = y_p. The pairs with z ∈ {0, 1, M − 2, M − 1}: for each such z at most two n in a
window of fewer than M consecutive integers have Q(n) ≡ z (a quadratic congruence modulo a prime), and for each n
at most one p in a window of fewer than M positions has u_p ≡ z − δ (s′ is a unit); so at most 8 pairs, each of
weight ≤ T₁T₂T₃. If 𝒩 > 8·T₁T₂T₃ a pair with 2 ≤ z ≤ M − 3 exists. The last sentence is §1 ("windows of an end"):
k ∈ [k_lo, k_hi] and 2 ≤ p ≤ 2T₂ ≤ E − 3. ∎
[D1: |𝒩 − (T₁²/M)S₂| ≤ √M·T₁T₂T₃ on all rectangles of part C (largest ratio 0.086) and of KT-A (largest 0.13).]

**Lemma 6 (an arithmetic progression in an arc).** Let M be an odd prime, s′ a unit modulo M, 1 ≤ T₂, T₃ ≤ M,
w₂, w₃ triangles as above (any centres), c ∈ ℤ, 1 ≤ R < M/2 − 1, and suppose N_r ≤ |ν(r)| for 1 ≤ r ≤ R, where ν(r)
is the centred residue of r·s′ modulo M and N_r ≥ 1. Then S₂ := Σ_p w₂(p)·w₃(c + p·s′) satisfies

  |S₂ − T₂²T₃²/M| ≤ ε_S·T₂²T₃²/M,
  **ε_S := Σ_{1≤|r|≤R} (F_{T₃}(r/M)/T₃²)·min(1, 1/(T₂·sin(πN_{|r|}/M))²) + (M − T₂)/(T₂·T₃²·sin²(π(R + 1)/M)).**

*Proof.* w₃(v) = (1/M)·Σ_{r mod M} ŵ₃(r)·e_M(rv) with |ŵ₃(r)| = F_{T₃}(r/M) (the periodised triangle is the autocorrelation
of an interval of T₃ residues), and Σ_p w₂(p)·e(pθ) = e(p₀θ)·F_{T₂}(θ). So
S₂ = (1/M)·Σ_r ŵ₃(r)·e_M(rc + rp₀s′)·F_{T₂}(rs′/M); the term r = 0 is T₂²T₃²/M and
|S₂ − T₂²T₃²/M| ≤ (1/M)·Σ_{r≢0} F_{T₃}(r/M)·F_{T₂}(rs′/M) (r over −(M − 1)/2, …, (M − 1)/2). For 1 ≤ |r| ≤ R:
F_{T₂}(rs′/M) ≤ min(T₂², 1/sin²(π|ν(r)|/M)) ≤ min(T₂², 1/sin²(πN_{|r|}/M)). For |r| > R: F_{T₃}(r/M) ≤ 1/sin²(π|r|/M) ≤
1/sin²(π(R + 1)/M), and Σ_{r≢0} F_{T₂}(rs′/M) = Σ_{u≢0} F_{T₂}(u/M) = M·T₂ − T₂² (r ↦ rs′ permutes the residues;
Σ_{u mod M} F_T(u/M) = M·T for T ≤ M). Divide by T₂²T₃²/M. ∎
[E1: on the rectangles of part C, with each digit's own ν; E2: 400 synthetic progressions by brute force,
including steps 1/4, 1/3, 2/5 and steps ≤ 5: never violated, largest ratio 0.91 (E1: 0.43).]

**Lemma 7 (which digits have a small ν_M(r)).** Let x = 3x′ be a digit of the class (q⁰; t), and let r ≥ 1, ν be
integers with r·x′² ≡ ν (mod M). Then q⁰²·ν³ ≡ r³·t² (mod M). If moreover M > q⁰²|ν|³ + r³t² and ν ≠ 0, then
(q⁰; t) = (8; ±1), r = 4ν, and x = (m + 3t)/2.

*Proof.* q⁰·x′³ ≡ t (mod M) (the class, read modulo M). So q⁰²ν³ ≡ q⁰²r³x′⁶ ≡ r³t². Under the size hypothesis the two
sides are equal integers. For q⁰ ∈ {2, 4} (t odd): the 2-adic valuation of q⁰²ν³ is ≡ 2 or 1 (mod 3), that of r³t² is
≡ 0. For (6; ±3): 36ν³ = 9r³, i.e. 4ν³ = r³, the same contradiction. For (8; ±1): 64ν³ = r³, so r = 4ν, and
4ν·x′² ≡ ν with M ∤ ν (0 < |ν| < M) gives 4x′² ≡ 1, x′ ≡ ±1/2 (mod M); then 8x′³ ≡ t forces x′ ≡ t/2 (mod M). Modulo 3
the class gives 2x′ ≡ t. The only x′ in (0, 3M) with both is (3M + t)/2, i.e. x = (9M + 3t)/2. ∎
(For (6; ±3) the proof uses only M > 4|ν|³ + r³.)
[F: 80 primes above the bound of each class: no digit other than (m ± 3)/2 has |ν_M(r)| < N for r ≤ R (988 digits);
the digits (m ± 3)/2 of (8; ±1) have ν_M(4k) = k and |ν_M(r)| ≥ M/5 for 4 ∤ r.]

**Theorem A, proof.** Fix the class, an end, and a prime M ≥ M_A. `thresholds.py` fixes for each class integers
(R, N) and computes M_A as the least integer M₀ ≥ M_I := q⁰²(N − 1)³ + R³t² + 1 at which the inequality (★) below
holds; it then holds for every M ≥ M₀ (monotonicity below).

| class | g_∞ | ℓ (at M_A) | (R, N) | ε̄_S | M_I | M_A |
|---|---|---|---|---|---|---|
| (2; ±3) | 0.915750 | 0.2710553 | (40, 60) | 0.00607 | 1,397,517 | 1,552,263 |
| (4; ±1) | 1.652625 | 0.0868436 | (200, 80) | 0.00419 | 15,888,625 | 16,161,395 |
| (4; ±3) | 0.457875 | 0.3855110 | (30, 20) | 0.01089 | 352,745 | 388,061 |
| (6; ±3) | 0.305250 | 0.4236626 | (20, 15) | 0.01803 | 170,785 | 271,314 |
| (8; ±1) | 0.826313 | 0.2934068 | (30, 12) | 0.03290 | 112,185 | 136,820 |
| (8; ±1), x = (m ± 3)/2 | | 0.29342 | R = 40, N_{4k} = k, N_r = M/5 (4 ∤ r) | 0.36356 | — | 311,261 |

1. *The window.* N₀ ≥ (E − 6)/q⁰ − 1 and E ≥ 0.7965·M, so D₀ ≥ D_∞ − ε_g and g ≤ g_∞ + ε_g with D_∞ := 2.3895|t|/q⁰,
   g_∞ := (9 − 2.3895|t|)/q⁰, ε_g := 3|t|(6 + 2q⁰)/(q⁰M). Take **ℓ := (1 − (g_∞ + ε_g(M_A))/2)/2**, a constant; for every
   M ≥ M_A it satisfies the hypotheses of Lemma 4 (0 < ℓ ≤ ½ because g_∞ > 0; ℓ ≤ D_∞ − ε_g(M_A) ≤ D₀, checked by the
   program for each class). So T₁ ≥ ℓM/(6|t|) − 1, T₃ = ⌊(ℓM − 6)/2⌋ ≥ ℓM/2 − 4, T₂ ≥ 0.39825·M − 2.
2. *The profile.* By Lemma 7 and M ≥ M_I: |ν_M(r)| ≥ N for 1 ≤ r ≤ R, for every digit of the class except
   x = (m ± 3)/2 in (8; ±1), for which ν_M(4k) = k and |ν_M(r)| ≥ M/5 if 4 ∤ r (r ≤ 40): there 4s′ ≡ 1 (mod M), so
   r·s′ ≡ k + i·s′ for r = 4k + i, 1 ≤ i ≤ 3, and i·s′ ≡ (i + jM)/4 for the j ∈ {1, 2, 3} that makes it an integer, whose
   centred residue has absolute value ≥ (M − 3)/4.
3. *The count of squares.* Lemma 6 gives S₂ ≥ (1 − ε_S)·T₂²T₃²/M, and ε_S ≤ ε̄_S, the uniform bound computed by
   `lib10.thrA_holds`: F_{T₃}(r/M)/T₃² = sinc²(rT₃/M)·(πr/M / sin(πr/M))² ≤ [sinc²(rℓ/2) + 4πr/M_A]·(1 − (π(R + 1)/M_A)²/6)⁻²
   (|rT₃/M − rℓ/2| ≤ 4r/M and |d sinc²/du| ≤ π; sin u ≥ u(1 − u²/6)); T₂·sin(πN/M) ≥ (0.39825 − 2/M_A)·πN·(1 − (πN/M_A)²/6);
   for the profile M/5: T₂·sin(π|ν|/M) ≥ (0.39825 − 2/M_A)·M_A·sin(π/8); the last term of ε_S is at most
   (0.60175 + 2/M_A)/((0.39825 − 2/M_A)·(ℓ/2 − 4/M_A)²·π²(R + 1)²)·(1 − (π(R + 1)/M_A)²/6)⁻². Every one of these is
   non-increasing in M.
4. *The inequality.* By Proposition 5 it suffices that T₁T₂T₃·(1 − ε̄_S) > M²·(√M + 8), which follows from

    **(★) (ℓ/(6|t|) − 1/M)·(0.39825 − 2/M)·(ℓ/2 − 4/M)·(1 − ε̄_S) > (1 + 8/√M)/√M.**

   The left side increases with M and the right side decreases; (★) holds at M_A (`thresholds.out` §2: it fails at
   M_A − 1). ∎
[G1: on real digits of the bases of part C with M ≥ M_A: (T₁²/M)S₂ > (√M + 8)T₁T₂T₃ and a real collision in every one of
228 digit-ends (smallest ratio 1.027). G2: (★) at M_A, not at M_A − 1, and on a grid above. G3: (4; ±1) at three primes
≥ 16,161,395. KT-A, rule K4: `ktA.summary`.]

*Remark (why (4; ±1) is forty times worse).* The comb of q⁰ = 4 phases has period 9/4 and moves by D₀ = 0.597 in the
window; in the worst phase the nearest tooth stays 0.826 away from the squares, so the cube digits meet the squares'
residues only on an arc of 0.174·M, shrinking linearly to nothing. The true end there is 0.037·m (the law 1/27),
and collisions start as soon as the arcs meet; but a rectangle inside that triangle has T₁T₃ ≤ ℓ²M²/12 with
ℓ = 0.087, and Lemma R needs T₁T₂T₃ > M^(5/2).

# Part B. The classes with 3 ∤ x: Lemma V and the weighted certificate

## 5. The certificate with weights

**Theorem 1w.** Let m = G·M with M prime, 1 ≤ x ≤ m − 1, M ∤ x, E ≥ 7, T = ⌊(E − 5)/2⌋ with 1 ≤ T ≤ M, and
J(x) ≥ E or K(x) ≥ E. With a_i, b_j (0 ≤ i, j < T), A, φ, k₀, U(h), ρ of §1, let θ be a real number and let
α = (α_i), β = (β_j) be probability vectors with α_i = 0 unless a_i ≥ θ and β_j = 0 unless b_j < θ. Put
P(h) := Σ_i α_i·e(−h·a_i/b), Q(h) := Σ_j β_j·e(−h·b_j/b), V(h) := e(−hA/b)·P(h)·conj(Q(h)). Then |V(h)| = |P(h)||Q(h)| and

  Σ_{h∈Mℤ, |h|<2b} F(h/b)·e(−h/(2b))·V(h)·U(h) ≤ ρ·(b·‖α‖₂‖β‖₂ − ½) + π²/(12b³).

*Proof.* For i, j in the supports, 0 < a_i − b_j < m, so l_{k_c+i−j} = [a_i − b_j]_m = a_i − b_j and the square digit at
the position p = k_c + i − j (one of the 2T − 1 positions) is ≡ A + a_i − b_j (mod b). All these digits differ from
every cube digit of the window, so Ψ_{y_p}(φ(k₀ + κ)) ≤ 0. Average over (i, j) ~ α ⊗ β and κ ~ w_T and expand Ψ:

  0 ≥ (1/b)·Σ_{|h|<2b} F(h/b)·e(−h/(2b))·V(h)·U(h),  V(h) = Σ_{i,j} α_iβ_j·e(−h(A + a_i − b_j)/b).

Σ_{h∈ℤ} F(h/b)·|P(h)|² = Σ_{i,i′} α_iα_{i′}·b·[b | a_i − a_{i′}] = b·‖α‖₂² (the a_i are distinct elements of [0, m)), the same
for Q, so Σ_h F(h/b)|V(h)| ≤ b·‖α‖₂‖β‖₂ by Cauchy–Schwarz. The terms h and −h are conjugate. For M ∤ h,
1 ≤ |h| ≤ 2m − 1: |U(h)| ≤ ρ; for h = ±(2m + 1): F ≤ π²/(24b³), |V|, |U| ≤ 1 ([X7.1-proof]). So

  |Σ_{M∤h} F·e·V·U| ≤ ρ·(b‖α‖₂‖β‖₂ − Σ_{h∈Mℤ} F(h/b)|V(h)|) + π²/(12b³) ≤ ρ·(b‖α‖₂‖β‖₂ − ½) + π²/(12b³)

(the term h = 0 of the subtracted sum is F(0)·|V(0)| = ½). Multiply the displayed inequality by b. ∎

**Corollary (W).** For G = 9 (the multiples of M with |h| < 2b are jM, |j| ≤ 18; F(2m/b) ≤ π²/(3b³)):

  **½ ≤ Σ_{j=1}^{17} 2F(jM/b)·|P(jM)|·|Q(jM)|·|U(jM)| + ρ·(b·‖α‖₂‖β‖₂ − ½) + 3π²/(4b³).**  (W)

With α, β uniform on the two halves of the median split this is Lemma 1 of XII-9 before |V| ≤ 1 is used.
[H: on 591 real ends of bases m = 9M, 3M, 8M ≤ 632 (ends ≥ 13), with Hann weights and with random weights and a
random threshold: the full sum is ≤ 0 (largest −9.4·10⁻⁸), the mass identity and the digit identity y ≡ A + a_i − b_j hold.
The inequality of Theorem 1w itself holds trivially at these sizes (its right side is about 9), so this tests the
inequality (1) of the proof and the two identities, not the constants; the constants are tested at full size by K and KT-B.]

## 6. Hann weights and Lemma V

From here m = 9M, 3 ∤ x, M ∤ x, so s = x² mod m is a unit modulo m. **θ := (m + 1)/2.** For integers ℓ ≥ 3 and θ₀
with [θ₀, θ₀ + ℓ) ⊂ [0, m] the *Hann window* is φ(a) := ½(1 − cos(2π(a − θ₀)/ℓ)) for θ₀ ≤ a < θ₀ + ℓ and 0 for the other
a ∈ [0, m). The two windows used: **φ_a** on [θ, m) (ℓ_a = (m − 1)/2) and **φ_b** on [0, θ) (ℓ_b = (m + 1)/2). The weights:

  α_i := φ_a(a_i)/Z_a, β_j := φ_b(b_j)/Z_b,  Z_a := Σ_{i<T} φ_a(a_i), Z_b := Σ_{j<T} φ_b(b_j).

They satisfy the support condition of Theorem 1w (φ_a(a) > 0 only for a > θ, φ_b(a) > 0 only for 0 < a < θ).
h(w) := |sinc(w)/(1 − w²)| (h(±1) = ½), h₂(w) := |sinc(w)/((1 − w²)(1 − w²/4))| (limits at w = ±1, ±2).

**Lemma 8 (the Hann window).** Let φ be a Hann window on ℓ residues, φ̃(ζ) := Σ_a φ(a)·e(−aζ/m) for real ζ,
z := ζ/m, δ := 1/ℓ, and c(ζ) := |φ̃(ζ)|/(ℓ/2), c₂(ζ) := |Σ_a φ(a)²·e(−aζ/m)|/(3ℓ/8).
(a) Σ_a φ(a) = ℓ/2, Σ_a φ(a)² = 3ℓ/8, and, when the denominator is not 0,

  c(ζ) = |sin(πℓz)|·sin²(πδ)·|cos(πz)| / (ℓ·|sin(πz)|·|sin²(πz) − sin²(πδ)|).

(b) Let m ≥ 1.6·10⁷ and ℓ ∈ {(m − 1)/2, (m + 1)/2}. For 0 ≤ j ≤ 17, j′ := jM/b and integers |r| ≤ 12:
  c(r − j′) ≤ h((r − j/9)/2) + 2·10⁻⁵ and c₂(r) ≤ h₂(r/2) + 2·10⁻⁵.
(c) Under the same hypotheses, for R₀ ≥ 6: Σ_{R₀<|r|<m/2} c(r − j′) ≤ τ_j(R₀) := Σ_{r>R₀} [env(r − j/9) + env(r + j/9 − 10⁻⁶)] + 10⁻⁸,
  env(u) := 8.005/(π·u·(u² − 4.000001)).
(d) Under the same hypotheses: Σ_{R₀<|r|<m/2} c₂(r) ≤ τ⁽²⁾(R₀) := 2·Σ_{r>R₀} 128.01/(π·(r − 4.000001)⁵) + 10⁻⁸.

*Proof.* (a) With a = θ₀ + a′: φ = ½ − ¼e(a′δ) − ¼e(−a′δ), and Σ_{a′<ℓ} e(a′u) = e((ℓ − 1)u/2)·sin(πℓu)/sin(πu) =: K(u). The sums of
e(±a′δ) and e(±2a′δ) over a′ < ℓ vanish (ℓ ≥ 3), which gives ℓ/2 and 3ℓ/8 (φ² = ⅜ − ½cos + ⅛cos(4π·)). With u = −z:
K(u ± δ) = e((ℓ − 1)u/2)·e(∓δ/2)·sin(πℓu)/sin(π(u ± δ)) (because e(±(ℓ − 1)δ/2) = −e(∓δ/2) and sin(πℓu ± π) = −sin πℓu), and
e(∓δ/2)/sin(π(u ± δ)) = e(u/2)·(cot π(u ± δ) − i). The coefficients ½, −¼, −¼ have sum 0, so

  |φ̃(ζ)| = |sin(πℓz)|·|½·cot(πz) − ¼·cot(π(z + δ)) − ¼·cot(π(z − δ))|,

and cot π(z + δ) + cot π(z − δ) = sin(2πz)/(sin²πz − sin²πδ), so the bracket is ½cot πz − ¼sin 2πz/(sin²πz − sin²πδ) =
−½·sin²(πδ)·cos(πz)/(sin(πz)·(sin²πz − sin²πδ)): the formula. In the same way (coefficients ⅜, −¼, −¼, 1/16, 1/16, sum 0)

  |Σ φ²·e(−aζ/m)| = |sin(πℓz)|·(1/16)·|Δ⁴_δ cot(π·)(z)|,  Δ⁴_δ f(z) := f(z − 2δ) − 4f(z − δ) + 6f(z) − 4f(z + δ) + f(z + 2δ).

(b) For a C¹ function g, |Σ_{a=θ₀}^{θ₀+ℓ−1} g(a) − ∫_{θ₀}^{θ₀+ℓ} g| ≤ ∫_{θ₀}^{θ₀+ℓ} |g′|. With g(u) = φ(u)·e(−uζ/m): ∫|g′| ≤ Var(φ) + (2π|ζ|/m)·(ℓ/2)
≤ 2 + π|ζ|, and |∫ g| = (ℓ/2)·h(ℓζ/m) (the transform of the Hann window on an interval of length ℓ). So
|c(ζ) − h(ℓζ/m)| ≤ (4 + 2π|ζ|)/ℓ ≤ 92/ℓ < 1.16·10⁻⁵ for |ζ| ≤ 14. h = |H| with H(w) = ∫_{−1/2}^{1/2} (1 + cos 2πu)·e(−wu) du, so
|H′| ≤ 2π·∫|u|(1 + cos 2πu)du = π/2 − 2/π < 0.934; |ℓ/m − ½| = 1/(2m) and |j′ − j/9| ≤ 2/b move the argument of h by at
most 14/(2m) + 1/b. Total < 1.2·10⁻⁵. For φ²: ∫|g′| ≤ 2 + (3π/4)|ζ|, |∫g| = (3ℓ/8)·h₂(ℓζ/m), and
|c₂(ζ) − h₂(ℓζ/m)| ≤ (16 + 6π|ζ|)/(3ℓ) < 1.1·10⁻⁵ for |ζ| ≤ 12; h₂ = |H₂| with |H₂′| ≤ (4π/3)·∫|u|(1 + cos 2πu)²du < 0.73, and the
argument moves by at most 12/(2m).
(c) For 2δ < |z| ≤ 0.011, by (a) and sin²πz − sin²πδ = sin π(|z| − δ)·sin π(|z| + δ), sin v ≥ v(1 − v²/6):
c(ζ) ≤ π²δ²/(ℓ·π|z|·π²(z² − δ²))·(1 − (0.0111π)²/6)⁻³ ≤ 1.0007·(m/ℓ)³/(π|ζ|(ζ² − (m/ℓ)²)) ≤ env(|ζ|), because m/ℓ ≤ 2 + 3·10⁻⁷. For
0.011 < |z| ≤ ½ + 2/m: c(ζ) ≤ π²δ²/(ℓ·sin(0.011π)·(sin²(0.0109π) − π²δ²)) < 2.5·10⁵·δ³, and the sum over fewer than m such r is
< 2.5·10⁵·m/ℓ³ < 10⁻⁸. env is decreasing, |r − j′| ≥ r − j/9 for r > 0 and ≥ |r| + j/9 − 10⁻⁶ for r < 0.
(d) (cot πu)⁗ = 24/(πu⁵) + g⁗(u) with g(u) = cot πu − 1/(πu) = −πu/3 − π³u³/45 − 2π⁵u⁵/945 − …, |g⁗(u)| ≤ 1 for |u| ≤ 0.012. By the
mean value form of the fourth difference, for 2δ < |z| ≤ 0.011: c₂(ζ) ≤ (8/(3ℓ))·(1/16)·δ⁴·[24/(π(|z| − 2δ)⁵) + 1] ≤
128.01/(π(|ζ| − 4.000001)⁵). For |z| > 0.011: |(cot πu)⁗| ≤ 10¹¹ on [0.0109, 0.9891], so c₂ ≤ δ⁵·10¹¹/6 and the sum over fewer than m
terms is < 10⁻⁸. ∎
[I1: (a) by direct summation, 72 (m, window, ζ); I2: (b)–(d) at 7 primes M from 1,777,781 to 1.8·10¹⁰: largest c − h = 1.0·10⁻⁶,
largest c₂ − h₂ = 4.9·10⁻⁸, exact tails at most 0.71 of τ_j and 0.14 of τ⁽²⁾; I3: the closed forms and envelopes of h, h₂.]

**Lemma 9 ("Lemma V").** Let m = G·M with G ≥ 2 and M > G prime, b = m + 1, s a unit modulo m, a₀ ∈ ℤ, T ≥ 1,
a_i := [a₀ + i·s]_m (0 ≤ i < T), φ a Hann window on ℓ residues, j an integer with j = 0 or G ∤ j, j′ := jM/b, 1 ≤ R₀ < M, and
N_r ≥ 1 with N_r ≤ |ν_M(r)| for 1 ≤ r ≤ R₀ (ν_M(r) the centred residue of r·s modulo M). Then

  |Σ_{i<T} φ(a_i)·e(−jM·a_i/b) − [j = 0]·T·ℓ/(2m)| ≤ (T·ℓ/(2m))·err_j,
  **err_j := [j ≠ 0]·c(−j′)/(T·sin(π/G)) + Σ_{1≤|r|≤R₀} c(r − j′)·min(1, m/(2T·N_{|r|})) + Σ_{R₀<|r|≤m/2} c(r − j′),**

and |Σ_{i<T} φ(a_i)² − 3Tℓ/(8m)| ≤ (3Tℓ/(8m))·err⁽²⁾, err⁽²⁾ := Σ_{1≤|r|≤R₀} c₂(r)·min(1, m/(2T·N_{|r|})) + Σ_{R₀<|r|≤m/2} c₂(r).
(Here G = 9, and 9 ∤ j, 0 ≤ j ≤ 17.)

*Proof.* Φ(a) := φ(a)·e(−jM·a/b) on a ∈ [0, m) is a function on ℤ/m, and Σ_{i<T} Φ(a_i) = (1/m)·Σ_{h mod m} Φ̂(h)·e_m(ha₀)·K_T(hs/m),
Φ̂(h) = Σ_a Φ(a)·e_m(−ha). Write h ≡ r − jM with r ∈ (−m/2, m/2]. Then jM·a/b + (r − jM)·a/m = (a/m)·(r − jM/b), so
|Φ̂(r − jM)| = |φ̃(r − j′)| = (ℓ/2)·c(r − j′).
- r = 0: for j = 0 the term is (1/m)·(ℓ/2)·T, the main term. For j ≠ 0: K_T(−jM·s/m) = K_T(−js/G), and G ∤ js (G ∤ j, s a unit
  modulo G), so ‖js/G‖ ≥ 1/G and |K_T| ≤ 1/sin(π/G).
- r ≠ 0: let ν be a residue of (r − jM)·s modulo m of least absolute value; ‖(r − jM)s/m‖ = |ν|/m and |K_T| ≤ min(T, m/(2|ν|)).
  Now ν ≡ r·s (mod M), so ν = ν_M(r) + c·M with an integer c, and |ν| ≥ |ν_M(r)| (if c ≠ 0 then |ν| ≥ M − |ν_M(r)| ≥ |ν_M(r)|).
  For 1 ≤ |r| ≤ R₀: |ν_M(r)| = |ν_M(|r|)| ≥ N_{|r|}. For |r| > R₀ use |K_T| ≤ T.
The second statement is the same with φ² and j = 0 (the main term is (1/m)·(3ℓ/8)·T). ∎
The lemma does not use the class of x: it holds for every progression with a unit step.
[J: 27 digits at M = 20,011, 50,021, 100,003 (class digits, x ≡ 1/2, 1/3, 2 mod M, random), both windows, all j: 1,116
comparisons, largest |sum|/bound 0.92. KT-B: 36,738 class digits of 220 bases, three progressions each: no measured
value above its bound (largest ratio 0.92; `ktB.summary`).]

## 7. Theorem B

*Proof of (a).* Let M ≥ 1,777,778, x a digit of the class (q⁰; τ) (q⁰ ∈ {2, 4}) with |ν_M(r)| ≥ N_r for r ≤ 12, and suppose
J(x) ≥ E or K(x) ≥ E. Then (W) holds with the Hann weights of §6 (T = ⌊(E − 5)/2⌋, (αm − 6)/2 ≤ T < M; d = 1, ρ = √m/T). Write
μ₀ := 1/(0.0885 − 6/m₀) ≥ m/(2T) and t₀ := (0.0885·m₀ − 6)/2 ≤ T, m₀ := 9·1,777,778. By Lemmas 8, 9 (R₀ = 12; m ≥ 1.6·10⁷):

  err_j ≤ ērr_j := [j ≠ 0]·(h(j/18) + 2·10⁻⁵)/(t₀ sin(π/9)) + Σ_{1≤|r|≤12} (h((r − j/9)/2) + 2·10⁻⁵)·min(1, μ₀/N_{|r|}) + τ_j(12),
  err⁽²⁾ ≤ ērr⁽²⁾ := Σ_{1≤|r|≤12} (h₂(r/2) + 2·10⁻⁵)·min(1, μ₀/N_{|r|}) + τ⁽²⁾(12),

for both windows (the bounds do not depend on the window). Computed: ērr₀ = 0.05914, ērr⁽²⁾ = 0.06518 (so Ξ ≤ 1.2033). Hence
Z_a ≥ (Tℓ_a/(2m))(1 − ērr₀) > 0, |P(jM)| ≤ ērr_j/(1 − ērr₀), the same for Q, and

  ‖α‖₂² = Σ φ_a(a_i)²/Z_a² ≤ (3m/(2Tℓ_a))·(1 + ērr⁽²⁾)/(1 − ērr₀)²,  b·‖α‖₂‖β‖₂ ≤ (3b/T)·Ξ,  Ξ := (1 + ērr⁽²⁾)/((1 − ērr₀)²·√(1 − 1/m₀²))

(ℓ_a·ℓ_b = (m² − 1)/4). The cube factors, with X₀ = x³ mod m = (a·m + τ)/q⁰ and j/9 = p/r in lowest terms ([X9.3]):
- q⁰ | p (i := p/q⁰): ϱ_p = i|τ|/m, and |U(jM)| ≤ r^(−1/2)·[min(1, (sinc²(0.04425·i|τ|/r) + 3πi|τ|/(m₀r))·κ(i|τ|/(m₀r))) + (r − 1)r²/t₀²], the
  uniform bound of XII-9's Computation T (κ(z) = (πz/sin πz)²);
- q⁰ ∤ p (this includes j = 9): p·X₀/m = pa/q⁰ + pτ/(q⁰m) and q⁰ ∤ pa, so ϱ_p ≥ ϱ := 1/q⁰ − p|τ|/(q⁰m₀) and
  |U(jM)| ≤ r^(−1/2)·[(r/(2t₀ϱ))² + (r − 1)r²/t₀²]; here |P||Q| ≤ 1 is used.
2F(jM/b) ≤ w̄_j := 2F(j/9) + 17/(9b₀) (XII-9 §3). The non-resonant term is at most (√m/t)(3bΞ/t − ½) + 3π²/(4b³) with
t = (0.0885m − 6)/2, which decreases in m. Altogether the right side of (W) is at most the number `lib10.certU(q⁰, τ, M₀)`
evaluated at M₀ = 1,777,778, for every M ≥ M₀ (every ingredient is non-increasing in M). `thresholds.out` §3:

| class | resonant part ≤ | non-resonant part ≤ | total ≤ |
|---|---|---|---|
| (2; ±7) | 0.00709 | 0.45808 | **0.46518** |
| (2; ±11), …, (2; ±65) | 0.00664 … 0.00135 | 0.45808 | ≤ 0.46472 |
| (4; ±5), …, (4; ±67) | 0.00302 … 0.00115 | 0.45808 | ≤ 0.46110 |

All are < ½, contradicting (W). So J(x) ≤ E − 1 and K(x) ≤ E − 1. ∎
[K: the per-base bounds of Lemma 9 with exact transforms and exact T, at 11 primes from 1,777,781 to 1.8·10¹⁰, are below
the uniform ones. KT-B: the right side of (W) with the *measured* |P|, |Q|, norms is 0.50 at M ≈ 1.0·10⁶ and at most 0.3585 at the six large primes (1,152 digit-ends without a small ν_M(r); rule K7).]

**Computation X (the exceptional digits; part of Theorem B(b)).**
*The list.* Let x be a digit of the class (q⁰; τ) at a prime M ≥ 1,777,778 with |ν| < N_r for some 1 ≤ r ≤ 12, ν := ν_M(r).
ν ≠ 0 (M ∤ r·x²), and q⁰·x³ ≡ τ, r·x² ≡ ν (mod M) give q⁰²ν³ ≡ r³τ² (mod M) as in Lemma 7. The integer q⁰²ν³ − r³τ² is not 0
(2-adic valuations, q⁰ ∈ {2, 4}, τ odd). So M divides one of the 129,152 integers D(q⁰, |τ|, r, ν) = q⁰²ν³ − r³τ²
(16 classes, 1 ≤ r ≤ 12, 0 < |ν| < N_r), all of absolute value < 1.9·10¹⁰. Conversely, if a prime M ≥ 1,777,778 divides
D(q⁰, |τ|, r, ν), then for each sign of τ, x₀ := τ·r·(q⁰ν)⁻¹ mod M is the only residue with q⁰x₀³ ≡ τ and r·x₀² ≡ ν, and the
digits in question are the lifts x ≡ x₀ (mod M), 3 ∤ x, q⁰·(x³ mod m) ≡ τ (mod m). `exc.c` divides |D| by every prime p ≤ 181,020
while p² does not exceed what is left (181,020² > 3.2·10¹⁰ > |D|, so what is left is 1 or a prime, and a prime factor ≥ 1,777,778
of D is never removed) and prints what is left if it is ≥ 1,777,778:
**30,213 triples, 25,037 primes** (`exc.out`); `exc_digits.py` builds the digits and re-checks each against the two
congruences and the definition of its class: **150,870 digits** (`exc_digits.in`).
*The probe.* `probe.c` (§9) exhibits for each of these digits and each end a cube position and a square position inside
the window of length E with the same digit: **301,740 digit-ends, none undecided** (`exc_probe.S.out`: per base the count,
the checksum of the digit list and of the witnesses). Every witness was re-checked with big integers from the modular
form of the definitions (`probe_check.py wit`): 301,740 witnesses, 0 wrong (`exc_probe.verify`; the 123 with all positions below 3,000 also against the
recurrences of [C12]).
[L: 300 of the integers D refactored by another routine; on 220 primes (120 random in [1,777,778; 6·10⁶], 100 of the list)
every class digit violates the profile if and only if it is in the list.]

# Part C. Assembly, bridge, generality

## 8. Theorem D and Theorem C

**Proof of Theorem D.** Every x ∈ 𝒞₄ ∪ 𝒦₉ is x = 3x′ with q_x·x′³ ≡ t_x (mod 3M), q_x ∈ {4, 2}, t_x = ±1, M ∤ x′, and
gcd(x², m) = 9. So 27 divides a³, a²c, ac², c³, and m ∤ a², m ∤ c²: the hypotheses of [X8.2] on the digits hold (G = 9).
Put w = min(u, v) and θ := 4/45 − 3.8/m; then θ ≤ w/m, w ≤ L/2, θ ≤ 1/10, (1/5 − θ)m = m/9 + 3.8 > 3.8, and
T₁ ≤ L/4 < M.

*Generic pairs (a + c ≠ m).* Use the segment of X₇ = 3a²c − 2a³ = 27X′, X′ = a′²(3c′ − 2a′) (designated for every split).
**Claim: d_j(X₇) ≥ 486 for 1 ≤ j ≤ 17.** d_j(X₇) = 27·dist(jX′, 3Mℤ); suppose it is < 486, so j·X′ ≡ η (mod M) with an
integer |η| ≤ 17. Multiply by q_a·a′: q_a·a′·η ≡ j·(q_a a′³)(3c′ − 2a′) ≡ j·t_a·(3c′ − 2a′), i.e. 3j·t_a·c′ ≡ a′·(q_a·η + 2j·t_a) (mod M).
Cube and multiply by q_a·q_c: 27j³·t_a³·q_a·(q_c c′³) ≡ q_c·(q_a a′³)·(q_a η + 2j t_a)³, i.e. (t_a² = 1, M ∤ t_a)

  27·j³·q_a·t_c ≡ q_c·(q_a·η + 2j·t_a)³ (mod M).

The two sides are integers of absolute value at most 27·17³·q_a and q_c·(17q_a + 34)³; the largest sum over
(q_a, q_c) ∈ {(4, 4), (4, 2), (2, 4)} is 530,604 + 4,244,832 = 4,775,436 < M. So they are equal.
- (q_a, q_c) = (4, 2): 54·j³·t_c = (4η + 2j·t_a)³; the 2-adic valuation of the left side is ≡ 1 (mod 3). Impossible.
- (2, 4): 27·j³·t_c = 16·(η + j·t_a)³; valuations 3v₂(j) and 4 + 3v₂(·). Impossible.
- (4, 4): 27·j³·t_c = (4η + 2j·t_a)³, so 4η + 2j·t_a = 3j·t_c, and then 3j·t_a·c′ ≡ a′·3j·t_c gives c′ ≡ t_a t_c·a′ (mod M)
  (M ∤ 3j). Modulo 3 the class gives x′ ≡ t_x (4x′³ ≡ x′). If t_c = t_a: c′ ≡ a′ (mod 3M), c = a. If t_c = −t_a:
  c′ ≡ −a′ (mod 3M), a′ + c′ = 3M, a + c = m. Both are excluded.
((2, 2) is the excluded case "both in 𝒦₉".) This proves the claim. In particular M ∤ X₇ (otherwise 9X₇ ≡ 0 modulo 81M and
d₉(X₇) = 0), and 9 | X₇. By [X8.5], with c_G = 9m/(θm − 5) = 9/(4/45 − 8.8/m):

  Φ ≤ (8.5 + 36/b)·(c_G/486)² + E(θ, 9, m) + 3π²/(4b³) ≤ **0.41011** for M ≥ 4,775,437

(`lib10.boundD_generic`; with θ = θ(m): c_G ≤ 101.2503 and E(θ, 9, m) = 24·√m·(m + 1)/((4m/45 − 7.8)·m) ≤ 0.04118, two explicit
functions of m that decrease).
So Φ < ½ and [X8.2] gives the conclusion.

*The family a + c = m.* If a ∈ 𝒦₉ then c = m − a ∈ 𝒦₉ (c′ = 3M − a′, 2c′³ ≡ −2a′³); so a, c ∈ 𝒞₄ and t_c = −t_a. Modulo 9m:
m² ≡ 0 and a²m ≡ 0 (9 | m, 9 | a²), so a²c = a²m − a³ ≡ −a³, ac² = a(m − a)² ≡ a³, c³ ≡ −a³, and
**X₅ ≡ 10a³, X₃ ≡ −10a³ (mod 9m)** (as in Lemma 7 of XII-8). With 4a′³ = 3M·a₀ + t_a (a₀ odd, because 3M·a₀ ≡ −t_a mod 4):
j·10a³/(9m) = 10j·a′³/(3M) = 5j·a₀/2 + 5j·t_a/(6M). So for X ∈ {X₅, X₃}: ‖jX/(9m)‖ = 5i/(3M) for even j = 2i, and
= ½ − 5j/(6M) for odd j; M ∤ X (M ∤ 10a) and 9 | X. Use X₅ if u ≥ v, X₃ if u < v. T₁ = ⌊(w − 3)/2⌋ with
4m/45 − 3.8 ≤ w ≤ L/2 ≤ (m + 5)/10, so 0.4M − 3.9 ≤ T₁ ≤ 0.45M, and 5i·T₁/(3M) ∈ [0.6666·i, 0.75·i]. Hence, with
D_T(z) = sinc²(Tz)·κ(z), κ(z) = (πz/sin πz)²:

  resonant part ≤ Σ_{i=1}^{8} w̄_{2i}·sup_{[0.6666i, 0.75i]} sinc²·κ(40/(3M)) + Σ_{j odd} w̄_j·1.01/(0.39M)² ≤ **0.23285**,

and with [X8.5](a): Φ ≤ 0.23285 + 0.04118 + 3π²/(4b³) ≤ **0.27403** < ½ (`lib10.boundD_family`: the suprema on a grid of
step 10⁻⁵ with the Lipschitz term). [X8.2] gives the conclusion. ∎
[Q: 26 primes from 4,775,447 to 10⁹ + 123, 1,088 ordered pairs, 88 with a + c = m: least d_j(X₇) of a generic pair 255,393;
exact Φ at 8 splits per pair at most 0.0406 (generic) and 0.2595 (family); the congruences and phases of the family
exactly; the integer equation 27j³q_at_c = q_c(q_aη + 2jt_a)³ has, for 1 ≤ j ≤ 17, |η| ≤ 17, only the 14 solutions
η = j(3t_c − 2t_a)/4 of (4, 4). R: on six words at M = 4,775,447 (family, mixed with 𝒦₉ in both orders; two splits each) the
exact digits of the square window of the longer run and of the cube window of the designated segment (XII-8's Lemma 1,
re-tested against big integers on small words) have at least 320,907 values in common: the conclusion on real digits.
Theorem D had no kill test fixed in advance (`SKETCH.md` §4).]

**Proof of Theorem C.** Let M ≥ 1,777,778 be prime and n = [a]^u [c]^v nice in base 9M + 1. By [X9.A]–[X9.4] at M₀ = 1,777,778
(§1) there is a digit x ∈ ℛ′(m), x = a with K(a) ≥ E or x = c with J(c) ≥ E. By Theorem B, x is not in a class with 3 ∤ x. By
Theorem A (1,777,778 ≥ M_A for (2; ±3), (4; ±3), (6; ±3), (8; ±1) and for the digits (m ± 3)/2), x ∈ 𝒞₄, and
M < M_A(4, 1) = 16,161,395. Let y be the other digit. gcd(x², m) = 9, so by [X8.2c] the run of x is ≤ m/9 + 4, and the run of y
is ≥ L − m/9 − 4 ≥ 4m/45 − 3.8 > E (m > 13,000). By [C12] the end of y on its side is ≥ E. So y ∉ {0, m} and M ∤ y (those have
runs ≤ 13: XII-9 §5, §6), and by [X9.A] and the walls y lies in an even class of the lists: y ∈ 𝒦₉ or y ∈ ℛ′(m); by Theorems A,
B again, y ∈ 𝒦₉ ∪ 𝒞₄. Then gcd(y², m) = 9, the run of y is ≤ m/9 + 4, and the run of x is ≥ 4m/45 − 3.8 as well. If
M ≥ 4,775,437 this contradicts Theorem D. ∎

**Corollary (what a computation has to add).** If for every prime M with 1,777,778 ≤ M ≤ 4,775,431 (200,353 primes) every
digit of the class (4; ±1) of the base 9M + 1 has J < E and K < E, then no base 9M + 1 with M prime ≥ 1,777,778 has a nice
two-run number; with XII-9's Corollary 5 the same holds from M = 10⁶ on.

*Remark (the same range without the ends).* Theorem D's proof needs M > 4,775,436 only for the integrality step. For
1,777,778 ≤ M ≤ 4,775,436 one could instead tabulate, for every prime and every pair of 𝒞₄ ∪ 𝒦₉, the exact resonant
part of the best designated segment, as XII-8's Computation T does for 𝒦₉; I have not written that table. The prober
of §9 does the same job through the ends.

## 9. The bridge (designed, implemented, validated, costed; not run)

**The prober** (`probe.c`, 246 lines, `cc -O2`; 128-bit integers; any base with m < 2⁴⁰). Input: lines "b n x₁ … x_n". For each
digit and each end it looks for a cube position and a square position *inside the window of length E* (§1) with the same
digit and prints the witness (k, p, digit); a digit-end without a witness is printed as undecided (`U`). Nothing else is
ever concluded, so the only thing that could make a decision wrong is a wrong digit form:
- cube: with X = X₂m² + X₁m + X₀ and G := X₁m + X₀(km + 1) = q·m² + W (0 ≤ W < m²): F(k) mod m = ι + W/m², ι = (X₀·C(k, 2) + X₂ + X₁k + q) mod m,
  and D(k) = ι + [W·b + ι·m² ≥ m³] ([N]; X·(km + 1)/m² = X₂(km + 1) + X₁k + G/m²);
- square: [X5.1]; a cube digit d is compared with the one square value N + [N ≥ s] (low; N = d or d − 1) whose position
  p + 1 ≡ (N + q₂ + 1)·(s/g)⁻¹ (mod m/g) is then tested for 2 ≤ p ≤ E − 1 (high end alike), and the square digit at p is recomputed.
- order of the probes: for x = 3x′ in a class q⁰ ≤ 8, |t| ≤ 4, the prober computes G(k) mod 9M (§3) for the q⁰ residue classes and
  starts in each at the n where |𝔡_n| is least, going outwards while |𝔡_n| < M — the positions where the cube and the square
  digits can share a residue modulo 9. Then, and for all other digits, the window is scanned from its beginning. So a digit of
  (2; ±3) no longer costs 0.06·m probes (XII-9's sieve spent 86 % of its time there): over all digits of ℛ(m) the prober
  computes 37 cube digits per digit-end, and 2.9 for the digits of (4; ±1).
Output per base: `S b C=<E> n=<digits> und=<undecided> probes=… chk=<FNV-1a of the digit list> wchk=<FNV-1a of the witnesses>`;
with the option `w` also the witnesses. Digit lists: `mkdig.py` (modes `c41` = the class (4; ±1), `res` = all 21 even classes,
`r9old` = XII-9's ℛ(m)).

**Validation (KT-C, `ktC.summary`).** (1) 200 primes 10⁶ ≤ M ≤ 1,777,777, the 35,916 digits of XII-9's ℛ(m): every
digit-end decided by an exhibited collision (XII-9's class-restricted run discarded every one of these digits), every `S` line
equal to XII-9's in cut, digit count and checksum; all 71,832 witnesses re-checked with big integers (modular form of the
definitions; those at small positions also against the recurrences of [C12]): 0 wrong; 37.3 cube digits computed per digit-end.
(2) 20 primes with m > 1.6·10⁷ (M from 1,777,781 to 5,000,011), the 2,364 digits of the 21 even classes: every digit-end decided,
0 wrong witnesses; exact ends J, K of every digit by the big-integer recurrences of [C12]: none ≥ E (largest 0.0606·m), each
consistent with its witness. (3) Computation X: 301,740 witnesses at 25,037 primes up to 1.8·10¹⁰, 0 wrong. (4) The cube digit
form of the prober against big integers at 5,400 (b, x, k), b up to 9·10¹⁰ + 1, k of both signs (`probe_check.py digits`).

**What a merge must verify** (`bridge_merge.py`): every prime of the range exactly once (own sieve); for each base E = ⌈177m/2000⌉;
n and chk equal to an independent recomputation of the digit list (for (4; ±1): 2 digits if M ≡ 2 (mod 3), 0 or 6 otherwise, each
re-checked against 4x′³ ≡ ±1 (mod 3M)); und = 0 and no `U` line; the last line `PROBE-END`. On a sample of bases the run is repeated
with `w` and the witnesses are re-checked from the definitions (`probe_check.py wit`), and wchk must agree.

**Cost** (measured on eventeo, one process, `nice -n 10`, the five workers of another run active; `bridge_cost.out`):

| mode | sample | primes | digits | cube digits computed | lists (Python) | probe (C) |
|---|---|---|---|---|---|---|
| `c41` | 12 chunks of 2,000 values of M from 1,777,778 to 16,161,395 | 1,507 | 2,974 | 17,162 (2.9 per digit-end) | 0.42–0.57 s per chunk | 3 ms per chunk |
| `c41` | 2 chunks of 20,000 values of M (at 1,777,778 and at 4,755,437) | 2,691 | 5,384 | 33,681 | 0.45, 0.47 s | 15 ms each |
| `res` | the same 12 chunks of 2,000 | 1,507 | 165,702 | 3,377,680 (10.2 per digit-end) | 0.50–0.65 s per chunk | 51–71 ms per chunk |

The list generation is almost all fixed cost per chunk (start of Python, XII-9's tables, a sieve up to the end of the chunk:
0.43 s; the 20,000-chunks cost the same as the 2,000-chunks). Per prime: probe 11 µs (`c41`), 0.45 ms (`res`); lists about
20 µs (`c41`), below 2 ms (`res`; not separable from the fixed cost in this sample).
**Totals for the range Theorem C leaves** (1,777,778 ≤ M < 4,775,437; 200,353 primes; about 400,000 digits of (4; ±1)):
`./bridge_run.sh 1777778 4775437 100000` is 30 chunks, **about 20–30 seconds of one core (below 0.01 core-hour)**; the merge
with its recomputations about as much. In mode `res` (all 21 even classes, 115 digits per prime; a check that does not rest on
Theorems A, B): at most 8 minutes (0.13 core-hour). For the longer range up to 16,161,395 (907,297 primes): about 2 minutes
(`c41`), at most 40 minutes (`res`). No digit of the sample was undecided. (The cost sample and a trial of the two scripts
touched about 3,000 of the 200,353 primes, 1.5 %; their outputs were not kept. The range itself was not run.)

Script: `bridge_run.sh MLO MHI STEP [MODE]` (chunks of STEP values of M, resumable, one output per chunk, complete iff its last
line is `PROBE-END`). **Not run.**

## 10. Generality: the hypotheses on G, and what follows for 3M and 8M

**Hypotheses actually used.**
- *Lemma 6* (a progression in an arc): any odd prime M and unit step; no G.
- *Theorem 1w*: any m = G·M, M prime, M ∤ x, T ≤ M (exactly the hypotheses of XII-7's Theorem 1).
- *Lemma 8*: no G ((b)–(d): m ≥ 1.6·10⁷ and |ℓ/m − ½| ≤ 1/(2m)). *Lemma 9*: any G ≥ 2 with M > G, a unit step, G ∤ j.
- *Proposition 5*: any situation in which, on a window of one residue class of k, the cube digit is g·z + (a constant
  depending on the arc) with z an exact quadratic modulo M with leading coefficient prime to M, and the square digit
  g·u + (constant), u a progression modulo M.
- *Lemmas 1–4, 7* are written for G = 9 and 3 | x only (the constants 9, 27, 3y, the residue modulo 9 of the cube digit).
  The same computation for m = g·M and digits with g | x², g | x³ mod m gives a comb of q⁰ teeth at distance g/q⁰ on a
  circle of length g, a drift of (x³ mod g·m)·N/(q⁰·m) per window of N positions, and ℓ = (1 − (g/q⁰ − D₀)/2)/2; I have
  not written it out, and the two paragraphs below use it as an estimate.

**m = 3M (estimates, not proofs).** For the class 𝒦₃ (x = 3x′, 3x′³ ≡ ±1 mod M; XII-8) the cube digit is 3z_k + c̄_k + γ_k with
c̄_k = ⌊(3tk + c)/M⌋ mod 3 (3x′³ = Mc + t) and z_k a quadratic modulo M: one tooth (q⁰ = 1) on a circle of length 3, moving by
3|t|/M = 9/m cosets per position, and the squares occupy two cosets. So an end is free of square–cube collisions for at
most (3 − 2)·m/9 = m/9 positions: the measured law 1/9. To prove an end bound α·m by Lemma R one needs the window of
Lemma 4 inside the first α·m positions: D₀ = 9α, g = 3 − 9α, ℓ = (9α − 1)/4, which is positive exactly for α > 1/9. At the
α = 0.13 that XII-8's Theorem 3 needs: ℓ = 0.0425, T₁ ≈ ℓM/6, T₃ ≈ ℓM/2, T₂ ≈ 0.195·M, and T₁T₂T₃ > M^(5/2) needs
**M ≳ 1.2·10⁹**. So exact counting does prove "the 𝒦₃ digits have ends below 0.13·m", but only from M ≈ 10⁹ on — three
orders of magnitude above XII-8's thresholds; between, a bridge on the two to six class digits per base (with the
predicted start: about 6·10⁷ primes) or a tool sharper than a rectangle inscribed in the triangle of overlap. Theorem W's
m/6 is not improved for smaller M. For the digits with 3 ∤ x of 3M, Theorem 1w and Lemma 9 apply as they stand (the
frequencies jM with 3 ∤ j have no main term); the end bound needed there is 0.07·m instead of 0.0885·m, so the
non-resonant term is (0.0885/0.07)² larger at equal m, and the analogue of Theorem B(a) would start near m ≈ 3.7·10⁷
(M ≈ 1.2·10⁷), again with a finite list of exceptional primes.

**m = 8M (estimates, not proofs).** For the class digits (x = 2x′, x′ odd, x′³ ≡ t mod 4M, τ = 8t) the squares lie in
cosets of 4ℤ, the cube phase moves by t/M = 8t/m cosets (of 4ℤ) per position on a circle of length 4 with one tooth, and
the free drift is 4 − 2 = 2: ends ≤ m/(4|t|) by coset separation, i.e. m/12 for τ = ±24 (for τ = ±8 the walls of XII-2 at
m/8 come first). For τ = ±24 and the bound 0.13·m that Theorem 3 of XII-8 needs: D₀ = 3.12, g = 0.88, ℓ = 0.28, and
Lemma R would close it from M ≈ 10⁵ on — **this is the "wall lemma for τ = ±24" that XII-9 §9 asked for, by another
route**, once Lemmas 1–4 are rewritten with g = 4. For the odd digits of 8M, Lemma 9 holds (unit step, 8 ∤ j) and
Theorem 1w holds; the cube side needs [X5.7] with the twist η = ½ for the even denominators r ∈ {2, 4, 8}, as XII-9 §9 says.
The end bound needed for a non-class digit is 0.075·m; the analogue of Theorem B(a) would start near m ≈ 3·10⁷ (M ≈ 4·10⁶).
What does not transfer without new work: the class lists (XII-9's Computation T is for G = 9), and for even G the walls
(XII-9 §9), so the odd-denominator classes, which Theorem W closes for 9M, would have to be closed by exact counting too.

## 11. Proved / computed / measured

| statement | status |
|---|---|
| Lemma 1, 1′, 2 (digits modulo 9 and M), Lemma 3 (matched arc), Lemma 4 (uniform rectangle) | **proved** |
| Proposition 5, Lemma 6, Lemma 7 | **proved** (from [X7.R]) |
| Theorem A: thresholds 1,552,263; 16,161,395; 388,061; 271,314; 136,820 / 311,261 | **proved**, given the computed inequality (★) (`thresholds.out` §2: **computed, part of the proof**) |
| Theorem 1w, Corollary (W) | **proved** (from XII-5/XII-7's lemmas as cited) |
| Lemma 8 (Hann window), Lemma 9 (Lemma V) | **proved** |
| Theorem B(a) | **proved**, given the computed bound 0.46518 < ½ (`thresholds.out` §3: **computed, part of the proof**) |
| Theorem B(b): 25,037 primes, 150,870 digits, each with an exhibited collision in both ends | **computed (finite, part of the proof)**: `compX.sh` (5 s; identical outputs on ivory and eventeo); witnesses re-checked |
| the class lists at M₀ = 1,777,778 | **computed (part of the proof)**, by XII-9's Computation T rerun |
| Theorem D (pairs with a digit of (4; ±1), M ≥ 4,775,437) | **proved**, given XII-8's Theorem 2 and Lemma 5 and the computed bounds 0.41011, 0.27403 (`thresholds.out` §4: **computed, part of the proof**) |
| Theorem C (M ≥ 4,775,437; from the ends alone for M ≥ 16,161,395) | **proved**, given all of the above and XII-9's Proposition A, Theorem W, Theorem 4, XII-8's Theorems 2, 3 |
| the class (4; ±1) for 1,777,778 ≤ M < 4,775,437 | **open**; prober validated and costed, not run |
| the true ends of the residual digits (≤ 0.0621·m for (2; ±3), ≤ 0.039·m for (4; ±1), ≤ 0.015·m for the others; ≤ 0.0048·m for 3 ∤ x) | **measured only** (KT-A, KT-B: 220 bases) |
| the worst phase of Lemma 4 is attained (products within 4 % of ℓ²) | **measured only** |
| the measured moduli of P(jM), Q(jM) (9 ∤ j) are at most 0.92 of the bound of Lemma 9 (36,738 digits; up to 0.72 for digits with a small ν_M(r)); with the median split the modulus of V(jM) is ≤ 0.007 on the classes (2; ·), (4; ·) | **measured only** (KT-B) |
| at six primes from 2,000,003 to 100,000,007: the right side of (W) with measured values ≤ 0.3585; every digit of the 21 even classes has an exhibited collision in both ends | **measured only** (KT-B, K7; `ktA_big.probe`, `ktB_big.probe` on eventeo) |
| the statements of §10 for 3M and 8M | **estimates, not proved** |

No statement of Theorems A, B, C, D rests on a measurement.
