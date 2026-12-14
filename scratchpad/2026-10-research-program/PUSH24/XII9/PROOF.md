# XII-9: the bases b = 9M + 1, M prime: a reduction theorem (2026-12-14, 07:23–08:36 UTC)

**The goal (a complete theorem "for every prime M ≥ M₀ the base 9M + 1 has no nice two-run number") is not reached.**
What is proved is a reduction to an explicit, short list of residual digit classes, all with even denominator
(Theorem 4), and, by an exact computation on those classes, the conjecture for the 55,010 bases with
10⁶ ≤ M ≤ 1,777,777 (Corollary 5). The statement (S) of the brief ("every digit outside 𝒦₉ has both ends below
0.0885·m") is supported by every measurement (largest non-class end 0.0645·m), and is proved here, for M ≥ 10⁶, for
every digit x with M ∤ x outside the residual classes (the eight digits jM enter only through their runs, §5).
Nothing is in Lean. Independently checked 2026-12-14 (`CHECK.md`: no error; the class tables recomputed by separate
code, exact ends on 500 bases of Corollary 5, a counterexample search on 300 further bases). This file differs from the
checked version `PROOF-v1.md` in this sentence and in two wordings the check marked as slips (§0, the class definition
and the remark after Theorem W; revision of 2026-12-14 10:09 UTC).

**The two places I would attack first.**
1. **§3, the two class tables** (Lemmas 5, 6 and Computation T): that the resonant part of the certificate is
   bounded by a function of one rational approximation only (the dichotomy "no small frequency, or exactly one
   fraction a/q⁰"), and that for 3 ∤ x the Gauss expansion at the sixteen frequencies jM, 9 ∤ j, really gives
   r^(−1/2)·D_T(‖p·x³/m‖/r). If a resonant term were lost there, digits outside the lists could have long ends. The
   lists are short only because of the filters "τ ≡ ±q⁰ (mod 9)" and "lowest terms".
2. **§4, the walls with step 9q** (Lemmas W1–W6): the claim that for q·x³ = P·m + τ with q odd, two cube positions
   symmetric about a wall and 9q·e″ apart have phases differing by exactly τe″/M modulo m, with the parity
   bookkeeping (e″ ≡ S mod 2, e″·l even), and the sweep identity Θ(w). The whole odd half of the lists (62 classes)
   is closed by it, with the constant M/2 = m/18.

Everything below is proved here line by line, except the inputs marked **[C12]**, **[N]**, **[X5.n]**, **[X7.1]**,
**[X8.n]** (exact statements and the hypotheses I checked: §1). Two finite computations are part of the
results: the class tables (`tables.py` → `tables.out`), which are part of Theorem 4; the class-restricted run
(`rdig_run.sh` → `rd/`), which is part of Corollary 5; nothing else. Every lemma has a test in `check.py` (part
letters in brackets; output `check.out`).

## 0. Setting and results

b is the base, m = b − 1 = 9M with M prime, L = ⌈b/5⌉, e(z) = exp(2πiz), ‖z‖ the distance from z to ℤ. A digit is
1 ≤ x ≤ m − 1; X = x³, s = x² mod m, d = gcd(X, m). J(x), K(x) are the low and high ends of [C12]. For M ∤ x:
either 3 ∤ x (gcd(x², m) = 1, d = 1), or x = 3x′ with 0 < x′ < 3M, M ∤ x′ (gcd(x², m) = 9, d = 9).
f(z) = sinc²(2z)/(1 − 4z²), F = f̂ (F(t) = (2 − |t| + sin(π|t|)/π)/4 on |t| ≤ 2), D_T(z) = (sin πTz/(T sin πz))².

**α = 0.0885 = 177/2000, E(m) = ⌈αm⌉, T(m) = ⌊(E − 5)/2⌋, n₂ = ⌈T/2⌉.**

**Classes.** (Lemmas 5, 6.)
- For 3 | x: the class (q⁰; t), 1 ≤ q⁰ ≤ 17, t ≠ 0, is the set of x = 3x′ with q⁰·y = 3M·a + t, y = x′³ mod 3M,
  gcd(a, q⁰) = 1. In words: q⁰·x′³ ≡ t (mod 3M), and the fraction a/q⁰ so defined is in lowest terms (the
  formal definition is the equation q⁰·y = 3M·a + t with gcd(a, q⁰) = 1; "nearest fraction" in the first version was loose).
  **𝒦₉(m) = (2; ±1)** (the class of XII-8: gcd(x², m) = 9, 2x³ ≡ ±27 mod 9m).
- For 3 ∤ x: the class (q⁰; τ), q⁰ ∈ {1, 2, 4, 5, 7, 8, 10, 11, 13, 14, 16, 17}, τ ≠ 0, is the set of x with
  q⁰·(x³ mod m) = a·m + τ, gcd(a, q⁰) = 1. In words: q⁰·x³ ≡ τ (mod m) in lowest terms.

**The residual set ℛ(m)** (M₀ = 10⁶; `tables.out`): the digits x, M ∤ x, in one of
- 3 | x: **(2; ±3), (4; ±1), (4; ±3), (6; ±3), (8; ±1)** — five classes up to sign;
- 3 ∤ x: **(2; ±τ), τ ∈ {7, 11, 25, 29, 43, 47, 61, 65, 79, 83, 97}; (4; ±τ), τ ∈ {5, 13, 23, 31, 41, 49, 59, 67, 77, 85};
  (8; ±τ), τ ∈ {1, 17, 19, 35, 37, 53}** — 27 classes up to sign.

On average a base has 182 digits in ℛ(m) (10,007,724 digits in the 55,010 bases of Corollary 5).

**Proposition A (classification at α = 0.0885 for m = 9M).** Let M ≥ 10⁶ be prime, m = 9M, and let x be a digit
with M ∤ x and J(x) ≥ ⌈0.0885·m⌉ or K(x) ≥ ⌈0.0885·m⌉. Then x lies in one of 17 classes (q⁰; ±t) if 3 | x, or one of
78 classes (q⁰; ±τ) if 3 ∤ x, listed in `tables.out` (block M₀ = 1000000): for 3 | x

  q⁰ = 1: |t| ≤ 4; q⁰ = 2: |t| ∈ {1, 3}; q⁰ = 3: |t| = 3; q⁰ = 4: |t| ∈ {1, 3}; q⁰ = 5: |t| ≤ 3; q⁰ = 6: |t| = 3;
  q⁰ = 7: |t| ≤ 3; q⁰ = 8: |t| = 1,

and for 3 ∤ x the classes with q⁰ ∈ {1, 2, 4, 5, 7, 8} and |τ| ≤ 100, τ ≡ ±q⁰ (mod 9), given there. *The lists are
the output of a computation (Computation T, §3), which is part of this proposition.*

**Theorem W (walls with step 9q).** Let m = G·M with G ≥ 3 odd and M an odd prime, 1 ≤ x ≤ m − 1, and suppose
q·x³ = P·m + τ with integers q ≥ 1 odd, P, τ, M ∤ τ, and **M ≥ 100·G·q·|τ|**. Then any set of consecutive integers k
on which the cube digits D(k) are pairwise distinct has at most M/2 + 1 + G·q·(6 + √(2M/(G·q·|τ|))) elements. Hence

  J(x) ≤ M/2 + 1 + 6Gq + √(2GqM/|τ|),  K(x) ≤ M/2 + 7 + 6Gq + √(2GqM/|τ|).

For G = 9 this is m/18 + O(√m): every digit in an odd-denominator class of the lists has both ends below 0.0565·m (M ≥ 10⁶,
M ≥ 900·q·|τ|; the largest value over the pairs (q, τ) that occur is 0.05648·m. The first version said "q ≤ 7, |τ| ≥ 1",
which is false for the pairs (5; ±1) and (7; ±1) (0.05664·m and 0.05685·m); these cannot occur modulo 9 and are in no
list: `CHECK.md`, slip 1). The constant M/2 is sharp: the digit m − 3 (q = 1, τ = −27) has J = m/18 − 1.5 at
b = 1,000,072 (measured: J = 55,558).

**Theorem 4 (reduction).** Let M ≥ 10⁶ be prime, b = 9M + 1, m = 9M, and let n = [a]^u [c]^v be a nice two-run
number in base b. Then **a ∈ ℛ(m) and K(a) ≥ ⌈0.0885·m⌉, or c ∈ ℛ(m) and J(c) ≥ ⌈0.0885·m⌉.**
Equivalently: if no digit of ℛ(m) has an end ≥ ⌈0.0885·m⌉ (on the side where it is used), base b has no nice
two-run number. *Theorem 4 rests on the computed lists of Proposition A, on Theorem 3 of XII-8 for the pairs of
class digits, and on the cited lemmas of XII-5 and XII-7.*

**Corollary 5 (computed range).** For every prime M with 1,000,000 ≤ M ≤ 1,777,777 (55,010 primes; bases
9,000,028 ≤ b ≤ 15,999,940) the base b = 9M + 1 has no nice two-run number. *This rests on Theorem 4 and on an
exact computation (Computation R, §6): for each of these bases, every digit of ℛ(m) (10,007,724 digits in all) is
shown to have J < ⌈0.0885·m⌉ and K < ⌈0.0885·m⌉ by an exhibited digit collision (the probe sieve of
`PUSH24/XII6/bridge.c`).*

**Measured only (kill test, §7; not part of any proof):** in the 9,357 bases 9M + 1 examined with all their digits
(every base with 10⁵ < b ≤ 10⁶, and 158 bases up to b = 1.58·10⁷), no digit outside 𝒦₉ has an end above 0.0645·m; the
largest ends of digits of ℛ(m) are those of (2; ±3).

**Not proved:** that the digits of ℛ(m) have short ends for every M (§8 says what each class needs). So no
infinite family of composite m is closed.

## 1. Inputs (cited; hypotheses checked)

- **[C12]** (`DAN12/C12/SKETCH.md`, restated in `PUSH24/XII2/PROOF.md` §0): if n = [a]^u [c]^v is nice then
  u + v = L, v ≤ J(c), u ≤ K(a). J(0) = 0, J(m) ≤ 1, K(m) = 2 (`PUSH24/XII5/PROOF.md` §0).
- **[N]** (Lemma N(i) of `PUSH24/XII2/PROOF.md`; valid for every b ≥ 3 and 1 ≤ x < m): with
  F(k) := X·C(k, 2) + X·k/m + X/m² and **D(k) := ⌊b·{F(k)/m}⌋** for every integer k, digit j ≥ 1 after the point of
  (x/m)³ is D(j − 1) and digit j ≥ 0 of the b-adic −x³/m³ is D(−j − 1). Consequently (proof of Lemma W there, with
  [C12]): if v ≤ J(x) then D(−1), …, D(−v) are pairwise distinct; if K(x) = u ≥ 8 then D(k), k = z₃, …, u − 5, are
  pairwise distinct, for some z₃ ∈ {0, 1, 2}.
- **[X5.3]** F ≥ 0, F(0) = ½, F nonincreasing on [0, 2], F′ ≥ −½, F(2 − s) ≤ π²s³/24 for 0 < s ≤ 1.
- **[X5.2], [X5.7], [X5.8]** (windows; Gauss expansion; `PUSH24/XII5/PROOF.md` §§1, 4): if J(x) ≥ E or K(x) ≥ E
  (E ≥ 7, T = ⌊(E − 5)/2⌋ ≥ 1) there is a window of 2T − 1 consecutive cube positions k₀ − T + 1, …, k₀ + T − 1 whose
  digits are ⌊b{φ(k)}⌋, φ(k) = F(k)/m. For integers a, r ≥ 1 with gcd(a, r) = 1 and r odd,
  e((a/r)·C(k, 2)) = Σ_{t mod r} c_t·e(tk/r) for all k ∈ ℤ, with |c_t| = r^(−1/2).
- **[X7.1]** (Theorem 1 of `PUSH24/XII7/PROOF.md`, in the form (i) displayed in its proof; checked there). Let
  m = G·M with M prime, M ∤ x, E ≥ 7, T = ⌊(E − 5)/2⌋ with 1 ≤ T ≤ M, and J(x) ≥ E or K(x) ≥ E. With
  U(h) := Σ_κ w_T(κ)·e(h·φ(k₀ + κ)), w_T(κ) = (T − |κ|)₊/T², and a function V with V(0) = 1, |V(h)| ≤ 1 (the transform
  of the law of the square digits),

    Σ_{h ∈ Mℤ, |h| < 2b} F(h/b)·e(−h/(2b))·V(h)·U(h) ≤ (√(m/d)/T)·(b/n₂ − ½) + π²/(12b³).

  Hypotheses used here: G = 9, M prime ≥ 10⁶ (so M ∤ G), T ≤ M (true: T < 0.45·M).
- **[X8.2c]** (Lemma 2(c) of `PUSH24/XII8/PROOF.md`): if n = [a]^u [c]^v is nice and m ∤ a², then
  u ≤ m/gcd(a², m) + 4; if m ∤ c², then v ≤ m/gcd(c², m) + 3.
- **[X8.4]** (Corollary 4 of `PUSH24/XII8/PROOF.md`, G = 9; independently checked, `PUSH24/XII8/CHECK.md`): if
  m = 9M, M prime, and n = [a]^u [c]^v is nice with a, c ∈ 𝒦₉(m), then m < 949,000.

## 2. The certificate at the resonant frequencies

**Lemma 1.** Let m = 9M, M prime, M ∤ x, E ≥ 7, T = ⌊(E − 5)/2⌋ ≤ M, and J(x) ≥ E or K(x) ≥ E. Then

  ½ ≤ Σ_{j=1}^{17} 2F(jM/b)·|U(jM)| + (√(m/d)/T)·(b/n₂ − ½) + 3π²/(4b³).  (∗)

*Proof.* In [X7.1] the multiples of M with |h| < 2b are h = jM, |j| ≤ 18. The term h = 0 is F(0) = ½. The terms h and
−h are complex conjugates, and |V| ≤ 1, so the terms 1 ≤ |j| ≤ 17 are at least −Σ_{j=1}^{17} 2F(jM/b)|U(jM)|. For
j = ±18, h = ±2m and F(2m/b) = F(2 − 2/b) ≤ π²(2/b)³/24 = π²/(3b³), |U| ≤ 1. So
½ − Σ 2F|U| − 2π²/(3b³) ≤ (√(m/d)/T)(b/n₂ − ½) + π²/(12b³). ∎

**Lemma 2 (3 | x: the resonant phases are linear).** If x = 3x′, then for every integer j and every window,
|U(jM)| = D_T(j·x′³/(3M)).
*Proof.* jM·φ(k) = (j/9)·F(k) = j·(X/9)·C(k, 2) + (jX/(9m))·k + jX/(9m²), and X/9 = 3x′³ is an integer. So
e(jMφ(k₀ + κ)) = e(jMφ(k₀))·e(κ·jX/(9m)), and Σ_κ w_T(κ)e(κz) = D_T(z). X/(9m) = 27x′³/(81M). ∎
[B1: from the definition, 204 (digit, window, j), both ends: error ≤ 9·10⁻¹⁵.]

**Lemma 3 (3 ∤ x: Gauss expansion).** Let 3 ∤ x, 1 ≤ j ≤ 17, j/9 = p/r in lowest terms (r ∈ {1, 3, 9}), and
ϱ_p := ‖p·X/m‖. Then

  |U(jM)| ≤ r^(−1/2)·Σ_{t mod r} D_T(t/r + jX/(9m)) ≤ r^(−1/2)·[D_T(ϱ_p/r) + (r − 1)·r²/T²].

*Proof.* jMφ(k) = (pX/r)·C(k, 2) + (jX/(9m))·k + const with gcd(pX, r) = 1. By [X5.7] (r odd),
U(jM) = e(c)·Σ_{t mod r} c_t·Σ_κ w_T(κ)·e((t/r + jX/(9m))(k₀ + κ)), which gives the first bound (this is the inequality in
the proof of [X5.8]). Put z = jX/(9m); then r·z = pX/m, and r·z = N + ε with N ∈ ℤ, |ε| = ϱ_p ≤ ½. For t ≡ −N (mod r),
‖z + t/r‖ = |ε|/r; for every other t, z + t/r = (c + ε)/r (mod 1) with c ≢ 0 (mod r), so ‖z + t/r‖ ≥ (1 − |ε|)/r ≥ 1/(2r)
and D_T ≤ 1/(2T·‖·‖)² ≤ r²/T². ∎ [B2: 170 (digit, window, j): both inequalities hold, with equality attained (ratio 1.000000).]

**Lemma 4 (the non-resonant part).** With E = ⌈αm⌉: (αm − 6)/2 ≤ T ≤ (αm − 4)/2, n₂ ≥ T/2, and

  (√(m/d)/T)(b/n₂ − ½) + 3π²/(4b³) ≤ Ē_d(m) := (√(m/d)/t)·(2b/t − ½) + 3π²/(4b³), t = (αm − 6)/2.

Ē_d is decreasing in m for αm > 6. Ē₉(9·10⁶) = 0.112237, Ē₁(9·10⁶) = 0.336711.
*Proof.* E − 5 ∈ [αm − 5, αm − 4), so (αm − 6)/2 ≤ T ≤ (αm − 4)/2. √m/(αm − 6) has derivative
(−αm − 6)/(2√m(αm − 6)²) < 0; 2b/t − ½ = 4(m + 1)/(αm − 6) − ½ is positive with derivative −4(6 + α)/(αm − 6)² < 0;
b⁻³ decreases. ∎ [A3]

## 3. The class tables

Write w_j := 2F(jM/b). By [X5.3], F(jM/b) = F((j/9)(1 − 1/b)) ≤ F(j/9) + j/(18b), so for every base b ≥ b₀,
**w_j ≤ w̄_j := 2F(j/9) + 17/(9b₀)**; Σ_{j=1}^{17} 2F(j/9) = 8.5. [A1, A2] Throughout **B = 20**.

**Lemma 5 (one fraction; 3 | x).** Let x = 3x′, M ∤ x′, y = x′³ mod 3M, ξ = y/(3M), T ≥ 700, and
R₉ := Σ_{j=1}^{17} w_j·D_T(jξ). Then one of:
(a) T·‖jξ‖ > B for all 1 ≤ j ≤ 17, and R₉ ≤ Σ_j w_j/(4B²);
(b) there are coprime integers a, q⁰ with 1 ≤ q⁰ ≤ 17 and an integer t ≠ 0 with **q⁰·y = 3M·a + t**, |t| ≤ 3MB/T, and

  R₉ ≤ Σ_{i ≥ 1, i·q⁰ ≤ 17} w_{iq⁰}·D_T(i·t/(3M)) + Σ_{q⁰ ∤ j} w_j/(4B²).

In (b): no prime other than 3 divides gcd(q⁰, t); if 3 | q⁰ then 3 | t; if 9 | q⁰ then 9 ∤ t.
*Proof.* Let Z = {1 ≤ j ≤ 17 : T‖jξ‖ ≤ B}. D_T(z) ≤ 1/(2T‖z‖)², so j ∉ Z gives D_T(jξ) < 1/(4B²); this is (a) when
Z = ∅. Let Z ≠ ∅ and for j ∈ Z let a_j be the integer nearest to jξ. For j, j′ ∈ Z,
|j·a_j′ − j′·a_j| ≤ j·‖j′ξ‖ + j′·‖jξ‖ ≤ 34B/T < 1, so a_j/j = a_j′/j′ =: a/q⁰ in lowest terms, and q⁰ | j for every
j ∈ Z. Put ζ = ξ − a/q⁰ (a real number) and t = 3M·q⁰·ζ = q⁰·y − 3M·a ∈ ℤ. For j = i·q⁰ (any i), jξ ≡ i·q⁰ζ = i·t/(3M)
(mod 1), so D_T(jξ) = D_T(it/(3M)); for q⁰ ∤ j, j ∉ Z. With j₁ = i₁q⁰ = min Z: T·i₁|t|/(3M) ≤ B. t ≠ 0: otherwise
M | q⁰·y, impossible since q⁰ ≤ 17 < M and M ∤ x′. If a prime ℓ ≠ 3 divides q⁰ and t, it divides 3M·a, hence a,
against gcd(a, q⁰) = 1. If 3 | q⁰ then 3 | q⁰y − 3Ma. If 9 | q⁰ and 9 | t then 9 | 3Ma, so 3 | a. ∎

**Lemma 6 (one fraction; 3 ∤ x).** Let 3 ∤ x, M ∤ x, X₀ = x³ mod m, 𝒫 = {1, 2, 4, 5, 7, 8, 10, 11, 13, 14, 16, 17},
ϱ_p = ‖p·X₀/m‖, T ≥ 7000, and R₁ := Σ_{j=1}^{17} w_j·r_j^(−1/2)·[D_T(ϱ_{p_j}/r_j) + (r_j − 1)r_j²/T²] (j/9 = p_j/r_j).
Then one of:
(a) T·ϱ_p/9 > B for every p ∈ 𝒫, and R₁ ≤ Σ_j w_j·r_j^(−1/2)·[1/(4B²) + (r_j − 1)r_j²/T²];
(b) there are coprime integers a, q⁰ with q⁰ ∈ 𝒫 and an integer τ ≠ 0 with **q⁰·X₀ = a·m + τ**, |τ| ≤ 9B·m/T,
gcd(q⁰, τ) = 1, **τ ≡ ±q⁰ (mod 9)**, and

  R₁ ≤ Σ_{j : q⁰ | p_j} w_j·r_j^(−1/2)·[D_T((p_j/q⁰)·τ/(m·r_j)) + (r_j − 1)r_j²/T²] + Σ_{j : q⁰ ∤ p_j} w_j·r_j^(−1/2)·[1/(4B²) + (r_j − 1)r_j²/T²].

*Proof.* As for Lemma 5 with Z = {p ∈ 𝒫 : T·ϱ_p/9 ≤ B} and Ξ = X₀/m: for p, p′ ∈ Z, |p·a_p′ − p′·a_p| ≤ 34·9B/T < 1.
So Ξ = a/q⁰ + ζ with q⁰ | p for all p ∈ Z (hence 3 ∤ q⁰ and q⁰ ∈ 𝒫), τ := m·q⁰·ζ = q⁰·X₀ − a·m ∈ ℤ, and for p = i·q⁰ ∈ 𝒫:
ϱ_p = ‖i·τ/m‖ = i|τ|/m (it is < ½). For p ∈ 𝒫 not a multiple of q⁰: T·ϱ_p/r ≥ T·ϱ_p/9 > B. τ ≠ 0 since M ∤ q⁰X₀. A prime
ℓ | gcd(q⁰, τ) divides a·m, and ℓ ∤ m (ℓ ≠ 3, ℓ < M), so ℓ | a: impossible. x³ ≡ ±1 (mod 9) for 3 ∤ x, and 9 | m, so
τ ≡ q⁰·X₀ ≡ ±q⁰ (mod 9). ∎
[C1–C3: the dichotomy recovers (q⁰, t), (q⁰, τ) on 4,326 + 23,496 class digits and classifies 12,000 random digits.]

**Computation T (`lib9.S9`, `lib9.S1`, `tables.py`; output `tables.out`).** Fix M₀ and b₀ = 9M₀ + 1. For every prime
M ≥ M₀, by Lemma 4, T/(3M) ∈ [3α/2 − 1/M₀, 3α/2] and T/m ∈ [α/2 − 3/(9M₀), α/2]. D_T(z) = sinc²(Tz)·κ(z) with
κ(z) = (πz/sin πz)² increasing on [0, ½), and |d sinc²(u)/du| ≤ π (sinc(u) = ∫₀¹ cos(πus)ds, so |sinc′| ≤ π/2). Hence,
uniformly in M ≥ M₀,

  the bound of Lemma 5(b) ≤ **S₉(q⁰, t)** := Σ_{i·q⁰ ≤ 17} w̄_{iq⁰}·min(1, [sinc²(1.5α·i·t) + π·i|t|/M₀]·κ(i|t|/(3M₀)))
                    + Σ_{q⁰ ∤ j} w̄_j/(4B²),
  the bound of Lemma 6(b) ≤ **S₁(q⁰, τ)** := Σ_{q⁰ | p_j} w̄_j·r_j^(−1/2)·(min(1, [sinc²(0.5α·i·τ/r_j) + 3π·i|τ|/(9M₀·r_j)]·κ(i|τ|/(9M₀·r_j))) + (r_j − 1)r_j²/t₀²)
                    + Σ_{q⁰ ∤ p_j} w̄_j·r_j^(−1/2)·(1/(4B²) + (r_j − 1)r_j²/t₀²),  i = p_j/q⁰, t₀ = (9αM₀ − 6)/2,

and the bounds of the cases (a) are ≤ S₉^∅ = 0.005313, S₁^∅ = 0.002284. The program evaluates S₉ for every
1 ≤ q⁰ ≤ 17 and 1 ≤ |t| ≤ B/(1.5α − 1/M₀) (= 150) allowed by Lemma 5, and S₁ for every q⁰ ∈ 𝒫 and
1 ≤ |τ| ≤ 9B/(0.5α − 3/(9M₀)) (= 4,067) allowed by Lemma 6, and lists those with
S₉ ≥ ½ − Ē₉(9M₀), resp. S₁ ≥ ½ − Ē₁(9M₀). Result for **M₀ = 10⁶** (thresholds 0.387763 and 0.163289):

| 3 \| x: q⁰ | \|t\| listed | S₉ | closed by |
|---|---|---|---|
| 1 | 1, 2, 3, 4 | 2.87, 1.29, 0.71, 0.42 | walls, (q, τ) = (1, ±27t) |
| 2 | 1 | 2.43 | — this is 𝒦₉ |
| 2 | 3 | 0.67 | **residual** |
| 3 | 3 | 0.63 | walls, (q, τ) = (1, ±27) |
| 4 | 1, 3 | 1.48, 0.58 | **residual** |
| 5 | 1, 2, 3 | 1.16, 0.84, 0.53 | walls, (5, ±27t) |
| 6 | 3 | 0.48 | **residual** |
| 7 | 1, 2, 3 | 0.73, 0.59, 0.42 | walls, (7, ±27t) |
| 8 | 1 | 0.59 | **residual** |

| 3 ∤ x: q⁰ | \|τ\| listed | largest S₁ | closed by |
|---|---|---|---|
| 1 | 1, 8, 10, 17, 19, …, 98, 100 (23 values ≡ ±1 mod 9) | 3.64 | walls, (1, τ) |
| 2 | 7, 11, 25, 29, 43, 47, 61, 65, 79, 83, 97 | 1.51 | **residual** |
| 4 | 5, 13, 23, 31, 41, 49, 59, 67, 77, 85 | 0.63 | **residual** |
| 5 | 4, 13, 14, 22, 23, 31, 32, 41, 49, 58, 59, 67, 68, 76, 77 | 0.44 | walls, (5, τ) |
| 7 | 2, 11, 16, 20, 25, 29, 34, 38, 43, 47, 52, 61, 65 | 0.26 | walls, (7, τ) |
| 8 | 1, 17, 19, 35, 37, 53 | 0.21 | **residual** |

Since Ē_d decreases in m and S₉, S₁ are valid for every M ≥ M₀, the lists are valid for every prime M ≥ 10⁶. (For
larger M₀ they shrink: at M₀ = 10⁸ the even classes left are (2; 3), (4; 1), (4; 3), (8; 1) and (2; τ ≤ 47), (4; τ ≤ 31);
`tables.out`.) [C0–C4: for 16 primes M from 10⁶ to 4·10⁸ the true resonant part of every class digit, computed from
Lemmas 2 and 3 with the exact T, is ≤ S₉, S₁ (largest ratio 1.0000: the bound is attained), and every digit of an
unlisted class (3,688 with 3 | x, 15,756 with 3 ∤ x) has resonant part + exact non-resonant part < ½ (largest 0.4802
and 0.4978: the lists are cut exactly at ½).]

*Proof of Proposition A.* M ≥ 10⁶, E = ⌈αm⌉ ≥ 7, T ≤ M, T ≥ 7000. By Lemma 1 and Lemma 4,
½ − Ē_d(m) ≤ Σ_j w_j|U(jM)|, and Ē_d(m) ≤ Ē_d(9·10⁶). If 3 | x the right side is R₉ (Lemma 2); case (a) of Lemma 5 is
impossible (S₉^∅ < 0.38), so x is in a class (q⁰; t) with S₉(q⁰, |t|) ≥ ½ − Ē₉(9·10⁶): a listed class. If 3 ∤ x the right
side is ≤ R₁ (Lemma 3), and Lemma 6 with S₁ gives a listed class in the same way. ∎

## 4. Walls with step G·q

Setting: m = G·M, G ≥ 3 odd, M an odd prime, 1 ≤ x ≤ m − 1, X = x³, and **q·X = P·m + τ** with q ≥ 1 odd, P, τ ∈ ℤ, M ∤ τ.
F, D as in [N]; ψ(k) := {b·F(k)/m}. An integer S is a *wall* if τ(S − 1) + 2P ≡ 0 (mod M); the walls are one residue
class modulo M (M ∤ τ), and contain integers of both parities (M is odd). For a wall S write τ(S − 1) + 2P = l·M.

**Lemma W1 (reflected pairs).** Let S be a wall, e″ ≥ 1 with e″ ≡ S (mod 2), e = G·q·e″, k₁ = (S + e)/2, k₂ = (S − e)/2
(integers, as Gq is odd). Then F(k₁) − F(k₂) ≡ τ·e″/M (mod m).
*Proof.* F(k₁) − F(k₂) = X·(C(k₁, 2) − C(k₂, 2)) + X·e/m = X·e(S − 1)/2 + X·e/m. X·e = (Pm + τ)·G·e″, and e″(S − 1) is even
(S odd, or e″ even). So X·e(S − 1)/2 ≡ τ·G·e″(S − 1)/2 (mod m), an integer; X·e/m = P·G·e″ + τe″/M. The integer part is
G·e″·(τ(S − 1) + 2P)/2 = m·(e″·l/2), and e″·l is even because e″·l·M = e″τ(S − 1) + 2Pe″ is even and M is odd. ∎

**Lemma W2 (collision criterion).** In Lemma W1 put λ(e″) := |τ|·e″·b/(M·m). If τ > 0 and ψ(k₂) < 1 − λ(e″), or τ < 0 and
ψ(k₂) ≥ λ(e″), then D(k₁) = D(k₂).
*Proof.* Let y = {F(k₂)/m}, δ = τe″/(Mm), so {F(k₁)/m} ≡ y + δ (mod 1), and b·y = D(k₂) + ψ(k₂), D(k₂) ≤ b − 1. If
τ > 0 and ψ(k₂) + bδ < 1: b(y + δ) < D(k₂) + 1 ≤ b, so y + δ ∈ [0, 1) is the fractional part and
D(k₁) = ⌊D(k₂) + ψ(k₂) + bδ⌋ = D(k₂). If τ < 0 and ψ(k₂) − λ ≥ 0: b(y + δ) ≥ D(k₂) ≥ 0, same conclusion. ∎

**Lemma W3 (sweep).** Let S be a wall, e₀″ ∈ {1, 2} with e₀″ ≡ S (mod 2), and for integers w ≥ 0 let e″_w = e₀″ + 4w,
k₂(w) = (S − G·q·e″_w)/2. Then ψ(k₂(w)) − ψ(k₂(0)) ≡ Θ(w) (mod 1),

  **Θ(w) = (τ·w/M)·[G·q·(e₀″ + 2w) − 2] − 2τw/(G·M²).**

*Proof.* b·F(k)/m = F(k) + F(k)/m, F(k) ≡ Xk/m + X/m² (mod 1), so
ψ(k) ≡ (X/m)·C(k + 1, 2) + X(k + 1)/m² + X/m³ (mod 1). With k = k₂(w), k° = k₂(0): k − k° = −2Gq·w and
C(k + 1, 2) − C(k° + 1, 2) = (k − k°)(k + k° + 1)/2 = −q·A, A := G·w·[S + 1 − G·q·(e₀″ + 2w)] ∈ ℤ. So
(X/m)·(−qA) = −(Pm + τ)A/m ≡ −τA/m, and (X/m²)(k − k°) = −2Gw(Pm + τ)/m² = −2GwP/m − 2Gwτ/m². Adding,
−(Gw/m)·[τ(S + 1) + 2P − τGq(e₀″ + 2w)] − 2Gwτ/m², and τ(S + 1) + 2P = l·M + 2τ; the term −(Gw/m)·lM = −wl is an integer.
G/m = 1/M and G/m² = 1/(G·M²). ∎

**Lemma W4.** If ‖Θ(w)‖ ≥ λ(e″_w) for some w ≥ 1, then D(k₁) = D(k₂) for the pair with e″ = e₀″ or the pair with e″ = e″_w.
*Proof.* Otherwise, by Lemma W2, for τ > 0 both ψ(k₂(0)) and ψ(k₂(w)) lie in [1 − λ(e″_w), 1) (λ increases with e″), for
τ < 0 both lie in [0, λ(e″_w)); their difference, ≡ Θ(w), would have ‖Θ(w)‖ < λ(e″_w). ∎

**Lemma W5 (choice of w).** Suppose **M ≥ 100·G·q·|τ|**. Let H(w) := w·[G·q·(e₀″ + 2w) − 2] and let w be the least integer
≥ 1 with |τ|·H(w)/M ≥ ¼. Then 2 ≤ w < 1 + √(M/(8Gq|τ|)), e″_w < 6 + √(2M/(Gq|τ|)), and ‖Θ(w)‖ ≥ λ(e″_w).
*Proof.* |τ|H(1)/M ≤ |τ|(4Gq − 2)/M < 0.04, so w ≥ 2 and |τ|H(w − 1)/M < ¼. H(w − 1) ≥ 2Gq(w − 1)² (as Gq·e₀″ − 2 > 0),
so w − 1 < √(M/(8Gq|τ|)). H(w) − H(w − 1) = Gq(e₀″ + 4w − 2) − 2 < Gq·e″_w, so
¼ ≤ |τ|H(w)/M < ¼ + Gq|τ|·e″_w/M < ¼ + 6Gq|τ|/M + √(2Gq|τ|/M) ≤ ¼ + 0.06 + 0.1415. The second term of Θ is
c := 2|τ|w/(GM²) < 10⁻³. So |Θ(w)| ∈ [¼ − c, 0.4515] and ‖Θ(w)‖ ≥ ¼ − c > 0.249. And
λ(e″_w) < (6|τ|/M + √(2|τ|/(GqM)))·(1 + 1/m) ≤ (0.06 + 0.1415)/(Gq)·(1 + 1/m) < 0.068. ∎

**Lemma W6 (run bound) = Theorem W.** Under M ≥ 100Gq|τ|, if the D(k) are pairwise distinct for k in a set I of n
consecutive integers, then n < M/2 + 1 + G·q·E*, E* := 6 + √(2M/(Gq|τ|)).
*Proof.* Let I = [A, A + n − 1]. For a wall S with 2A + GqE* ≤ S ≤ 2A + 2n − 2 − GqE*, the four positions (S ± Gq·e″)/2,
e″ ∈ {e₀″, e″_w} (w from Lemma W5, e″ < E*) lie in I, and Lemmas W4, W5 give two equal digits. A real interval of length
ℓ contains at least ⌊ℓ⌋ consecutive integers, and M consecutive integers contain a wall. So
2n − 2 − 2GqE* < M. ∎
J and K: by [N], J(x) < M/2 + 1 + GqE* and (if K ≥ 8) K(x) − 6 < M/2 + 1 + GqE*.
[D1–D4: W1 and W3 exactly (rational arithmetic) on 1,386 pairs and 1,848 sweeps for 77 digits, 3 | x and 3 ∤ x,
q ∈ {1, 5, 7}, M from 60,000 to 250,000; on 462 walls the chosen w obeys its bound (at most 0.982 of it),
‖Θ‖ ≥ 0.2511 > λ (at most 0.0162) and two equal cube digits are found at the predicted positions; exact J, K of the
77 digits ≤ bound (at most 0.9963 of it). D5: 27,667 digit-ends of the kill test with an odd representation in the
range of the hypothesis, all ≤ bound + 6, the largest at 0.9987 of it: the constant M/2 is sharp.]

**Application to m = 9M (G = 9).** A digit x = 3x′ of a class (q⁰; t) with q⁰ odd has q⁰·X = 27(3Ma + t) = 9a·m + 27t;
dividing by 3^i, i = v₃(q⁰) ≤ 2, (q, P, τ) = (q⁰/3^i, 9a/3^i, 27t/3^i), integers, with q odd and M ∤ τ. A digit
3 ∤ x of a class (q⁰; τ) with q⁰ odd has q⁰·X = P·m + τ directly. For the odd classes of Computation T at M₀ = 10⁶:
100·9·q·|τ| ≤ 510,300 ≤ M (largest: q = 7, τ = 81), and M/2 + 54q + √(18qM/|τ|) + 7 ≤ 0.0565·m < ⌈0.0885·m⌉ (`tables.out`:
largest value 508,322.3 at M = 10⁶; the difference 0.7965·M − M/2 − √(18qM/|τ|) increases with M). So **no digit of a
listed class with odd q⁰ has an end ≥ ⌈0.0885·m⌉.**

## 5. The digits with M | x

x = jM, 1 ≤ j ≤ 8. For 3 ∤ j, gcd(x², m) = M and m ∤ x²: a nice word has u ≤ 13, resp. v ≤ 12 ([X8.2c]). For j ∈ {3, 6},
x/m = j/9 and m | x²; since b ≡ 1 (mod 9), (x/m)² = 1/9 or 4/9 has all digits after the point equal (to M, resp. 4M), so
the forced square digits repeat and K(x) = 7; in ℤ_b, x²/m² = j²/81 with 1/9 = −M·Σ_{k ≥ 0} b^k, whose digits are b − M,
then b − M − 1 for ever (4/9: b − 4M, then b − 4M − 1), so J(x) ≤ 2. [E1]

## 6. Theorem 4 and Corollary 5

*Proof of Theorem 4.* Let E = ⌈0.0885·m⌉. Call a digit *long* if it is a with K(a) ≥ E or c with J(c) ≥ E. By
Proposition A and §4, a long digit x with M ∤ x, 1 ≤ x ≤ m − 1, lies in an even class of the two tables, i.e. in
𝒦₉(m) = (2; ±1) or in ℛ(m). ((2; ±1) is 𝒦₉: 2x′³ ≡ ±1 (mod 3M) ⇔ 54x′³ ≡ ±27 (mod 81M), with gcd(x², m) = 9.)
Suppose the conclusion fails: no long digit is in ℛ(m). Then for each of the two digits, one of: it is in 𝒦₉(m); or it
is not long, so its run is ≤ E − 1; or M divides it or it is 0 or m, so its run is ≤ 13 (§5, [C12]).
- If both digits are in 𝒦₉(m): [X8.4] (m ≥ 9·10⁶ > 949,000) says n is not nice.
- Otherwise one run is ≤ E − 1 (as 13 ≤ E − 1), so the other is ≥ L − E + 1 ≥ (m + 1)/5 − 0.0885·m > m/9 + 4 (m > 9,772).
  If the other digit is in 𝒦₉(m), [X8.2c] bounds its run by m/9 + 4: contradiction. If not, its run is also ≤ E − 1 and
  u + v ≤ 2E − 2 < 0.177·m + 2 < L: contradiction. ∎

**Computation R (`mkrdig.py`, `ends rdig`, `rdig_run.sh`; outputs `rd/r_*.out`).** For every prime M in
[1,000,000, 1,777,778) the program lists the digits of ℛ(m) (cube roots modulo M of ±t/q⁰, resp. ±τ/q⁰, all lifts to
3M, resp. 9M, each tested against the definition of the class including "lowest terms"), and for each digit runs
the low and the high probe sieve of `bridge.c` at the cut C = ⌈0.0885·m⌉. A digit is discarded only on an exhibited
equality of two digits inside the window of length C (a proof that the end is < C; `PUSH24/XII6/NOTES.md`, validated
there and again here on ten bases, `validate.out`). Result: **55,010 bases, 10,007,724 digits, every digit discarded
on both sides; no digit of ℛ(m) has J ≥ C or K ≥ C.** The run took 12 minutes on one process (08:10–08:22 UTC).
A second pass over the same digits at the cut ⌈0.065·m⌉ (`rd65/`, 5 minutes on three processes) discards every
digit as well: in this range the digits of ℛ(m) have both ends below 0.065·m (not needed for Corollary 5).
[G1–G3, G61–G64: every prime of the range present once with the right cut, in both passes; digit lists recomputed
for 300 sampled primes, same counts and checksums. A first version of the list generator wrongly included the 𝒦₉ digits in the class (6; ±3)
(it ignored "lowest terms"); the run then reported exactly those digits as long, 10 in 32 bases, which shows that the
test detects long ends.]

*Proof of Corollary 5.* Theorem 4 and Computation R. ∎

## 7. Proved / computed / measured

| statement | status |
|---|---|
| Lemma 1 (∗), Lemmas 2–4 (resonant phases, error term) | **proved** here from [X7.1], [X5.7] |
| Lemmas 5, 6 (one fraction) | **proved** |
| the lists of Proposition A (17 + 78 classes at M₀ = 10⁶) | **computed (finite, part of the proof)**: `tables.py`, 2 s |
| Theorem W (walls, step Gq, any odd G) | **proved** |
| Theorem 4 (reduction) | **proved**, given the lists, [X8.4], [X8.2c], [X7.1], [X5.n], [C12] |
| Corollary 5 (55,010 bases, 10⁶ ≤ M ≤ 1,777,777) | **computed (finite, part of the proof)**: `rdig_run.sh`, 12 min |
| every digit outside 𝒦₉ has both ends < 0.0885·m (statement (S)) | **measured only**: all digits of 9,357 bases (kill test) |
| the digits of ℛ(m) have ends ≤ 0.0645·m | **measured only** (kill test); **computed** < 0.065·m for 10⁶ ≤ M ≤ 1,777,777 (`rd65/`) |
| the form (i) of [X7.1] at M ≈ 10⁶ on real ends ≥ 0.0885·m | tested here (`check.out` H1: four digits of 𝒦₉ with ends 0.093–0.108·m, full windows; the resonant sum including h = 0 is −0.002, against the bound 0.08–0.10), a test of a cited input at the size where it is used |

**The kill test** (`SKETCH.md` §1, §4; `kt_high.summary`, `kt_low.summary`): all digits of every base b = 9M + 1 with
100,000 < b ≤ 1,000,000 (9,199 bases) and of 158 bases with 10⁶ < m ≤ 1.58·10⁷; exact ends of every digit with an end
≥ m/25. No digit outside 𝒦₉ has an end ≥ 0.0885·m; the largest is 0.0645·m (class (2; ±3), b = 291,430) below 10⁶ and
0.0621·m above. The digits with an end ≥ m/25 are, in decreasing order of their largest end: 𝒦₉ (0.1111·m);
(2; ±3) (0.0645); (1; ±1 … ±4) (0.0556 = 1/18, the walls); (1; ±5) (0.053); (4; ±1) (0.052 at b ≈ 10⁵; 151 digit-ends,
none above b = 10⁶); (1; ±6), (3; ±3), (2; ±5) (≤ 0.044). **No digit with 3 ∤ x reaches m/25 in any of the 9,357 bases.**
(2,235 digit-ends are ≥ ⌈0.0885·m⌉, all of 𝒦₉; `check.out` F1.)

## 8. What remains for m = 9M

**The residual classes, and what each needs.** In every class the measured ends are far below 0.0885·m; the
certificate cannot see it, for two different reasons.

1. **3 | x, (2; ±3), (4; ±1), (4; ±3), (6; ±3), (8; ±1).** Here the square digits lie in two cosets of 9ℤ and the cube
   digits of the positions k ≡ k₀ (mod q⁰) in two cosets that drift at speed 3t/(q⁰M) per q⁰ steps. The cube digits
   enter the squares' cosets (for q⁰ ≥ 5 they are in them from the start; for (2; ±3) after 0.0617·m positions, the
   law 5/81 of `PUSH24/XII7/SKETCH.md`), and then collide at once. The minorant f has integral ½ and negative
   lobes on the neighbouring cosets, so (∗) tolerates an overlap of about 0.15 of a coset (`PUSH24/XII7/PROOF.md` §5):
   S₉ = 0.67, 1.48, 0.58, 0.48, 0.59 instead of < 0.39. **Needs: exact counting (Lemma R of XII-7).** On the positions
   k ≡ k₀ (mod q⁰) the cube digit is 9·z_n + c̄ + [carry] with z_n an exact quadratic modulo M and c̄ constant while
   ⌊Ω_k⌋ is; the square digit is 9·u_p + ρ + [wrap] with u_p an arithmetic progression modulo M; on an arc of digit
   values where carry and wrap are constant, a collision is z_n ≡ u_p (mod M) with z_n in the arc. Lemma R gives a
   collision once T₁T₂T₃ > M^(5/2) (half-widths of the three windows). My estimates of the thresholds (not proofs):
   M ≳ 4·10⁵ for (2; ±3) and (4; ±1), 10⁵ for (6; ±3), (8; ±1), (4; ±3). The count of squares in the arc needs
   r·x′² ≢ small (mod M) for small r; with q⁰x′³ ≡ t that leaves, for M > 2·10⁶, only x′ ≡ ±1/2 (mod M) in (8; ±1)
   (the digits (m ± 3)/2 and their two other lifts), to be done by hand.
   An alternative for the pairs: Theorem 2 of XII-8 applies to any two digits divisible by 3, so the pairs
   (ℛ₉ ∪ 𝒦₉)² could be closed in the middle (a Lemma A for these classes: integrality needs M ≳ 8·10⁸, below that a
   table like XII-8's Computation T, about 20 minutes).
2. **3 ∤ x, (2; ±τ), (4; ±τ), (8; ±τ).** Here there is no coset separation (the square digits run through all residues
   modulo 9 with period 9), and the true ends are below m/25. But the sixteen frequencies jM, 9 ∤ j, carry weight
   Σ w_j·r_j^(−1/2) = 3.15, and (∗) uses |V(jM)| ≤ 1. For x³ ≡ τ/q⁰ with small τ all the frequencies with q⁰ | p_j
   resonate (weight 1.51 for q⁰ = 2, 0.63 for q⁰ = 4, 0.21 for q⁰ = 8). **Needs: |V(jM)| ≤ 0.3 for 9 ∤ j**, i.e. that the
   nine sub-progressions (positions ≡ ι mod 9) of the square progression have the same distribution on the digit
   circle. That is a discrepancy bound for the rotation by (x² mod M)/M over 0.044·M points, and fails only if
   d·x² ≡ ν (mod M) with d ≲ 20, |ν| ≲ 23/d (my estimate of what the discrepancy bound needs). Together with q⁰·x³ ≡ τ
   this forces q⁰²·ν³ ≡ d³·τ² (mod M); the two sides are below 8·10⁷, and equality is impossible for q⁰ ∈ {2, 4} (2-adic
   valuations: 2·v₂(q⁰) + 3v₂(ν) = 3v₂(d) has no solution, τ being odd), and for q⁰ = 8 it forces τ = ±1 and x ≡ ±1/2
   (mod M). **So for M ≳ 10⁸ these classes should be closable by the certificate itself** (a "Lemma V": the
   median-split half-sums at the frequencies jM are small when the rotation by x²/M has no convergent of small
   denominator). Not written, and the constants above are estimates. Exact counting is worse here (it loses the
   factor 9 of the sub-progressions, or must count modulo 9M on arcs: my estimate M ≳ 10⁸–10¹⁰).
   Walls do not help for even q⁰ (sketch, not proved): the step 9q⁰e″ is even, so only the even walls are exact; the
   odd ones carry an offset of a fraction of a digit cell, or do not exist; the gaps between usable walls reach 2M,
   i.e. a run up to m/9 + O(√m), no better than the square period.
3. **The bridge between.** For M from 1.78·10⁶ up to the analytic thresholds only the digits of ℛ(m) need the probe
   sieve (182 digits per base; 13 ms per base here, list generation in Python included). `bridge.c` stops at
   b = 1.6·10⁷ (m³ < 2⁷²); a version with 128-bit phases would reach M ≤ 4.7·10⁸ (m < 2³²; 2.5·10⁷ primes). Its cost is
   not that of the present run scaled: 86 % of the sieve time goes to the two digits of (2; ±3) per base (measured on
   32 bases), whose first collision is near position 0.0617·m, so their cost grows like m. A prober for larger m has
   to start those digits at the predicted position (where the cube digits enter the squares' cosets). Not written.

**What a complete theorem for m = 9M would then be:** all digits for M < 10⁶ (§10); Theorem 4; ℛ(m) by computation
up to the thresholds of items 1 and 2; items 1 and 2 above them.

## 9. m = 3M, m = 8M, a bounded cofactor G, smooth m (a judgement with reasons, not proofs)

- **What carries over unchanged.** Lemma 1 holds for m = G·M with 2G − 1 resonant frequencies; for digits with
  G | x³ the phases are linear (Lemma 2), otherwise Lemma 3 with denominators r | G (for even r with the twist η = ½ of
  [X5.7]); Lemmas 5, 6 give one fraction a/q⁰, q⁰ < 2G; the lists are finite for each G. The non-resonant term is
  Ē_d ≈ 8/(α²·√(d·m)), so the reduction starts near m = (16/α²)² whatever G is (4.2·10⁶ at α = 0.0885); α is the end
  bound one needs, and that depends on G. Theorem W holds for every odd G (bound m/(2G) + O(√m)).
- **Why 9M is the favourable case.** Two accidents: the class 𝒦₉ has square period m/9 < L/2, so its own runs are
  bounded for free and every other digit only needs an end below L − m/9 ≈ 0.089·m; and the walls give
  m/18 < 0.089·m for every odd denominator.
- **m = 3M.** For x ∈ 𝒦₃ (x³ ≡ ±9 mod 9M), x³ = P·m ± 9: q = 1, τ = ±9, an odd class. Theorem W (G = 3,
  M ≥ 2,700) gives J, K ≤ m/6 + √(2M/3) + 25. That is a proved end bound for the G3 core (new, as far as I know: the
  notes of XII-8 say nothing better than m/3 was proved; `check.out` D6 tests it on ten digits, whose ends are at
  most 0.62 of the bound), but Theorem 3 needs
  0.13·m for the unbalanced splits, and the truth is 0.111 + o(1) (the drift law 1/9, a cube–square effect). So the
  class digits themselves need exact counting, and every other listed class needs an end below L − 0.13·m = 0.07·m,
  where the walls give only m/6. **Nothing closes without the sharp law; I expect the same residual structure plus
  the odd classes.**
- **m = 8M.** The class digits with τ = ±8 have ends ≤ m/8 + O(√m) (XII-2), below 0.13·m, so Theorem 3 would cover
  every split of F-pairs (already closed) and, once the same wall lemma is written for τ = ±24, of all class pairs.
  The other digits then need ends below 0.075·m. For even G the step G·q·e″ is always even, so only walls of one
  parity survive: spacing 2M, run ≤ m/8 + O(√m), not enough. **So for 8M every listed class, odd or even, is
  residual**; and odd x has even denominators r ∈ {2, 4, 8}, where [X5.7] carries the twist η = ½.
- **A bounded cofactor G in general.** The reduction is mechanical; what it leaves is always (i) the classes with a
  true long end (coset separation, q < g/2) and their partners, and (ii) every class the walls do not reach.
- **The single lemma that would turn "m = G·M" into "every m with a prime factor above m^(1−ε)".** A sharp end law
  with an error uniform in G: *for m = G·M, M prime, M ∤ x, every end is at most c(g, q, τ)·m + C·√(G·m)*, with
  c the coset-separation constant min(1/g, (g − 2q)/|τ|) (0 for g ≤ 2q) and C absolute. It replaces the tables (whose
  size grows with G) by one statement; it is exact counting on rectangles modulo M with the structure modulo G kept
  exact (the main term is the count of solutions modulo G, the error a Gauss sum modulo M). With it the long ends
  are classified for G up to m^ε, and what remains is a middle theorem uniform in G (Theorem 2 of XII-8 is already
  uniform; its Lemma A is not).
- **Smooth m.** Nothing here survives. Every bound uses a complete Gauss sum modulo a prime M that is at least the
  window length T ≈ m/23; for smooth m every frequency is resonant in the sense of Lemma 1. The ends there are short
  for another reason (walls for every divisor, `PUSH24/XII2`), and no uniform statement is known.

## 10. The finite range below M₀ = 10⁶

Bases b = 9M + 1 ≤ 10⁶ are covered by `PUSH24/XII6/run1e6`. Between: **67,954 bases** (M prime,
111,119 ≤ M ≤ 999,983; list `fr_bases.txt`, Σ b = 3.33·10¹¹), for the unmodified all-digit program. Measured cost on
eventeo (`fr_cost.out`, 20 bases spread over the list): 58.95 s of CPU for Σ b = 98,105,312, i.e. 6.0·10⁻⁷ s per unit
of b (0.73 s at b = 10⁶, 5.2 s at b = 9·10⁶); one of the 20 needed the second pass (+59 %), against 9.4 % of the
kill-test bases. **Estimate: 56–60 core-hours on eventeo, about 19–20 hours on three processes** (±15 %). Script
`fr_run.sh` (three processes, resumable, one output file per base), merge and verification `fr_merge.py`. Not run.
