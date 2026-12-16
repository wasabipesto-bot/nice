# XII-15: Theorem S, a classification of long ends that is uniform in the factorisation of b − 1 (2026-12-16)

*Checked by two independent readings on 2026-12-16 (`READING-A.md`, `READING-B.md`: (a) and (b) proved as stated;
(c) proved, its write-up completed) and revised after them (see the last section). Nothing is in Lean.* The route (an exact square-address coordinate, a determinant that puts
all Fourier modes of small quadratic denominator on one line, projection onto that line as a positive averaging) is
the one sketched by an outside model in `ADVISOR/2026-12-16-c12uniform.astra63-2.txt`. I took it as a lead only: every
lemma below is proved here, every constant is derived here, and three parts are **not** the sketch's: the treatment of
unit digits (§9, which replaces the sketch's unaudited steps C.1–C.2 by a different chain: a two-dimensional step, a
resultant, an explicit set 𝔈(m) of at most 18 digits, and for those an elementary "sweeping" argument with a finite
table), the form of condition (S) (the inequality 2Q + |τ|/g ≤ 10, which is sharper than the
sketch's "Q ≤ 4, |τ| ≤ 8d"), and the ledger (§10: the sketch's Fourier norms were analytic over-estimates by a factor
about 3; mine are evaluated series with rigorous tails, which is why the threshold is lower than the sketch's 10²⁰).
The inputs that are cited and not re-proved are marked **[C12]**, **[X5.1]**, **[X5.7]**; their exact statements and
the hypotheses I checked are in §1.

## 0. Setting and result

b ≥ 3 is the base, m = b − 1, L = ⌈b/5⌉, e(z) = exp(2πiz), ‖z‖ the distance from z to ℤ, {z} the fractional part,
[n]_m ∈ {0, …, m − 1} the residue of n modulo m, C(k, 2) = k(k − 1)/2 for every integer k, rad(g) the product of the
primes dividing g. A digit is 1 ≤ x ≤ m − 1. For a digit x:

- X = x³; x² = q₂·m + s with 0 ≤ s < m; **g = gcd(x², m)** = gcd(s, m); **d = gcd(x³, m)**; M = m/g;
- R is an integer with R·(s/g) ≡ 1 (mod M) (it exists: gcd(s/g, M) = 1; for M = 1 take R = 0). Then **R·s ≡ g (mod m)**
  and, multiplying R·x² ≡ g by x, **R·X ≡ g·x (mod m)**;
- F(k) = X·C(k, 2) + X·k/m + X/m², z(k) = {F(k)/m}, **D(k) = ⌊b·z(k)⌋** ∈ {0, …, m} for every integer k;
- J(x), K(x): the low and high ends of [C12] (§1). An end is **long** if it is ≥ ⌈m/10⌉.

**Theorem S (uniform classification of long ends).** Let 1 ≤ x ≤ m − 1 and suppose J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉.

**(a) Non-unit digits.** If g ≥ 2 and **m ≥ 10¹⁶**, then 2 ≤ g ≤ 9 and x satisfies

> **(S)** there are integers Q ≥ 1, A, τ with **Q·x³ = g·m·A + τ, gcd(Q, A) = 1, τ ≠ 0 and 2Q + |τ|/g ≤ 10.**

Always g·rad(g) | τ (Lemma G), so Q ≤ 4, |τ| ≤ 8g ≤ 8d and d | τ. Moreover (Proposition 7, the sharpened form
**(S⁺)**) the class (g; Q; |τ|) of x is one of the following **15**:

| g | d | classes (Q; \|τ\|) of (S⁺) |
|---|---|---|
| 2 | 2 | (1; 8)\*, (4; 4)\* |
| 3 | 3 | (1; 9) |
| 4 | 4, 8 | (1; 8)\*, (1; 16), (2; 16)\* |
| 5 | 5 | (1; 25) |
| 6 | 6 | (1; 36) |
| 7 | 7 | (1; 49) |
| 8 | 8 | (1; 64)\* |
| 9 | 9, 27 | (1; 27)\*, (1; 54), (2; 27), (2; 54)\*, (3; 27) |

A star marks the **rational-cube classes**: those in which u²/(Q²g) is the cube of a rational (u = |τ|/g); they are
the only classes in which a bounded integer relation between the two quadratic coordinates is possible (Lemma R′). (S) with g·rad(g) | τ (and 64 | τ for g = 8)
allows 36 classes; the other 21 are impossible: in each of them u²/(Q²g) is not a rational cube and
(g − |τ|/10)/(2Q) < 1, which contradicts the law "outside the rational-cube classes, an end of length αm needs
2Q + α|τ| ≤ g" (§9.5). In the classes (2; 1; 8), (2; 4; 4), (4; 2; 16), (8; 1; 64), (9; 2; 54) the digit is moreover
*degenerate*: its small Fourier modes lie on the line ℤ·(1, −2), ℤ·(2, −1), ℤ·(1, −1), ℤ·(1, −2), ℤ·(1, −1) with
quadratic denominator r₀ ≤ 23, 4, 31, 13, 189.

If moreover 5 ∤ m and m ≢ 2 (mod 4) (the only bases in which a nice number can exist), then **g ∈ {3, 4, 7, 8, 9}** and
the class is one of **11**: (3; 1; 9); (4; 1; 8), (4; 1; 16), (4; 2; 16); (7; 1; 49); (8; 1; 64); (9; 1; 27), (9; 1; 54),
(9; 2; 27), (9; 2; 54), (9; 3; 27). (The six classes that occur among the 80,025 long ends of the bases 1,001 ≤ b ≤ 10⁶ with 5 ∤ m are
(3; 1; 9), (4; 1; 8), (4; 1; 16), (4; 2; 16), (9; 1; 27), (9; 2; 27), apart from four ends at m < 2,000: `t4b`.)

**(b) Unit digits.** If g = 1 and **m ≥ 2·10¹⁷**, the hypothesis is impossible: **no unit digit has a long end**
(J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉ for every x with gcd(x, m) = 1).

So for every m ≥ 2·10¹⁷ and every digit x: a long end forces 2 ≤ g ≤ 9 and (S⁺).

**(c) The bar 3m/40** (the one the pair problem needs; §13.2, Theorem S′): for m ≥ 10²⁰ a non-unit digit with an end
≥ ⌈3m/40⌉ has g ≤ 12, 2Q + |τ|/g ≤ 13 and lies in one of 25 explicit classes. Unit digits are not treated at that bar.

The proof of (b) has two halves. *First half (Fourier, §9.1–9.3):* a unit digit with a long end lies in the explicit set
**𝔈(m)** of at most 18 digits: (E1) 9 | m and x ∈ {m/3 ± 1, 2m/3 ± 1}; (E2) 4 | m and x ∈ {m/2 ± 1}; (E3a) 27 | m and
x = a·m/9 ± 1, a ∈ {1, 2, 4, 5, 7, 8}; (E3b) 3 | m, 9 ∤ m and x = Z + a·m/3 with Z = ±1, a ∈ {1, 2}, a·m/3 ≡ Z (mod 3).
*Second half (elementary, §9.4):* every unit digit of the form ±1 + a·m/h with h ∈ {2, 3, 9} has both ends
< ⌈m/10⌉, by an explicit square–cube collision at a cube position |k| ≤ √(2m) + 487; this half holds from m ≥ 10¹² and
rests on a finite table (17,656 residue classes, computed exactly by `tests/t6_sweep.py`).

**Exceptional classes, including the rational-cube digits.** There is **no exception** in the theorem. In (a), the
digits where the Fourier argument loses a dimension (x = m − 2, m − 3, the non-trivial cube roots of ±8, …) are
covered, because the projection argument never needs two-dimensional equidistribution; for them (S) holds as for every
other digit (the theorem does not bound their ends below m/10: they are the digits that really have long ends). In (b)
the argument does need the second dimension; the digits where it is lost for good are those of 𝔈(m) (together with 1
and m − 1), and they are treated directly.

**Ledger's binding lines (§10).** (a): pass 1 at g = 2, least m 4.57·10¹⁵; for g ≥ 3 the binding line is pass 2 at
g = 3, Q = 4, |τ| = 9, least m 2.46·10¹⁵. (b): pass 1 at g = 1, least m 1.72·10¹⁷.

## 1. The cited statements and their hypotheses

**[C12]** (`PUSH24/XII2/PROOF.md` §0, "Reduction"; proved in `DAN12/C12`). "If n = [a]^u[c]^v is nice then u + v = L,
v ≤ J(c) and u ≤ K(a), where J(c) is the largest v ≤ L − 1 such that the low v digits of c²/m² and −c³/m³ (b-adic) are
2v distinct values, and K(a) is the largest u ≤ L − 1 such that the *forced* digits (digits z₂+1 … u−3 after the point
of (a/m)² and z₃+1 … u−4 of (a/m)³, z₂, z₃ the numbers of leading zeros, z₃ ≤ 2) are distinct, with K ≥ 7 by
convention." I use only the **definitions** of J and K (and, in §13, the reduction). The condition defining K is
monotone in u, and z₂ ≤ 1, z₃ ≤ 2 (XII5 Lemma 2: (x/m)² ≥ m⁻² > b⁻², (x/m)³ > b⁻³). No hypothesis on m.

**[X5.1]** (`PUSH24/XII5/PROOF.md` Lemma 1, "digit forms"). "Let 1 ≤ x < m, x² = q₂m + s with 0 ≤ s < m. (a) Low
square. Digit k of the b-adic x²/m² is … for k ≥ 1 it is y_k = N_k + [N_k ≥ s], N_k = [(k + 1)s − q₂ − 1]_m, except
that y₁ = (N₁ + [N₁ ≥ s] + 1) mod b when b | x². (b) High square. Digit j ≥ 1 of (x/m)² is y_j = N + [N + s ≥ m]
(N = [q₂ + (j − 1)s]_m). (c) Cubes. Digit j ≥ 0 of −X/m³ is ⌊b{F(−j − 1)/m}⌋ and digit j ≥ 1 of (x/m)³ is
⌊b{F(j − 1)/m}⌋." I use (a) for k ≥ 2 only, (b) and (c). Hypotheses: the proof uses b ≡ 1 (mod m), gcd(b, m) = 1 and
purely periodic expansions; **no hypothesis on the factorisation of m** (third readings: `contrib-checks/pr50/CHECK-C.md`
line 22, "purely periodic expansions with gcd(b, m) = 1 and b ≡ 1 (mod m). No hypothesis on m"; `pr48/CHECK-C.md`
line 20, "generic"; `pr46/CHECK-C.md` line 22, "uses b ≡ 1 + m, b^k ≡ 1 + km (mod m²), gcd(m², b) = 1 only"). Re-tested
here from the definitions (long division and the b-adic inverse): 1,232,552 digits, 0 mismatches (`tests/t1.out`,
part 0).

**[X5.7]** (`PUSH24/XII5/PROOF.md` Lemma 7, "expansion"). "Let r ≥ 1, gcd(a, r) = 1, ψ(k) = aC(k, 2)/r, and η = 0
(r odd), η = 1/2 (r even). Then e(ψ(k)) = Σ_{t mod r} c_t e((t + η)k/r) for all k ∈ ℤ, with |c_t| = r^(−1/2) for
every t." Hypotheses: gcd(a, r) = 1 only; the proof computes the modulus of a complete quadratic sum by squaring
(orthogonality Σ_k e(auk/r) = r·[r | u]) and works for every r, in particular for r divisible by 4 or by several
primes (`pr50/CHECK-C.md` lines 30–34 examined exactly this point: "this is the point where a composite modulus
divisible by 4 could break. It does not"; also `pr48/CHECK-C.md` lines 25–26). Nothing else of XII5 is used: not
Theorem C, not the minorant, not the subgroup masses (Lemma 9, the one part of XII5 whose use needs a divisor
structure).

## 2. The square-address criterion and the windows

**Lemma A (square-address criterion).** Let ε ∈ {1, −1}, k an integer, and let t be a real number and j′ an integer
with **F(k) − ε·x²/m = t + g·j′**. Put z = z(k) and z′ = {z + ε·s/m}. Suppose

 (i) −z′ ≤ t < 1 − z′ (that is, ⌊z′ + t⌋ = 0; in particular −1 < t < 1), and (ii) 1/b ≤ z′ < 1 − 1/b.

Then: (ε = 1) D(k) equals digit j after the point of (x/m)² for every j ≥ 1 with **j − 1 ≡ R·j′ (mod M)**;
(ε = −1) D(k) equals digit κ of the b-adic x²/m² for every κ ≥ 2 with **κ + 1 ≡ R·j′ (mod M)**.

*Proof.* Since b·z = m·z + z and m·z = F(k) − m⌊F(k)/m⌋,

 (1) D(k) = ⌊F(k) + z⌋ − m·⌊F(k)/m⌋ ≡ ⌊F(k) + z⌋ (mod m).

*High end, ε = 1.* F(k) = q₂ + g·j′ + s/m + t, so ⌊F(k) + z⌋ = q₂ + g·j′ + ⌊z + s/m + t⌋, and by (i)
⌊z + s/m + t⌋ = ⌊z + s/m⌋ + ⌊z′ + t⌋ = ⌊z + s/m⌋ =: w ∈ {0, 1}. Hence D(k) ≡ q₂ + g·j′ + w (mod m).
Let j ≥ 1 with j − 1 ≡ R·j′ (mod M). Then (j − 1)·s ≡ R·j′·s ≡ g·j′ (mod m) (the first because M | j − 1 − R·j′ and
g | s, the second because R·s ≡ g mod m), so N := [q₂ + (j − 1)s]_m ≡ q₂ + g·j′, and by [X5.1](b) the square digit
is y = N + [N + s ≥ m]. Put l = [N + s]_m ∈ [0, m). If N + s < m then l = N + s ≥ s and y = l − s; if N + s ≥ m then
l = N + s − m < s and y = N + 1 = l − s + b. So y ≡ l − s (mod b), and since 0 ≤ y ≤ m: **D(k) = y if and only if
(D(k) + s) mod b = l.** Now 0 ≤ D(k) + s < 2m, so (D(k) + s) mod b = D(k) + s − b·w′ with w′ = [D(k) + s ≥ b]
= [b·z ≥ b − s] = [z ≥ 1 − s/b]. Compare with w = [z ≥ 1 − s/m]: as s/m ≥ s/b, w′ ≠ w only if 1 − s/m ≤ z < 1 − s/b,
and then z′ = z + s/m − 1 ∈ [0, s/(mb)) ⊂ [0, 1/b), excluded by (ii). Also D(k) + s = m (the one value for which
(D(k) + s) mod b is not in [0, m)) means z ∈ [1 − (s+1)/b, 1 − s/b), i.e. z + s/m ∈ [1 − (m − s)/(mb), 1 + s/(mb)),
i.e. z′ ≥ 1 − (m − s)/(mb) ≥ 1 − 1/b or z′ < s/(mb) < 1/b; both are excluded by (ii) (for s = 0 the first reads
z′ ≥ 1 − 1/b, excluded by the strict inequality in (ii)). So under (ii), w′ = w and (D(k) + s) mod b = D(k) + s − b·w
∈ [0, m), and it is ≡ D(k) + s − w ≡ q₂ + g·j′ + s ≡ N + s (mod m). Two elements of [0, m) congruent modulo m are
equal: (D(k) + s) mod b = l, so D(k) = y.

*Low end, ε = −1.* F(k) = g·j′ − q₂ − s/m + t, so by (1) and (i), D(k) ≡ g·j′ − q₂ + ⌊z − s/m⌋ (mod m), and
⌊z − s/m⌋ = −w with w := [z < s/m]. Let κ ≥ 2 with κ + 1 ≡ R·j′ (mod M); then (κ + 1)s ≡ g·j′ (mod m), and by
[X5.1](a) the square digit is y = N + [N ≥ s] with N = [(κ + 1)s − q₂ − 1]_m ≡ g·j′ − q₂ − 1. Put l = [N − s]_m. If
N ≥ s then l = N − s and y = l + s + 1 ≤ m; if N < s then l = N − s + m and y = N = l + s + 1 − b. So
y = (l + s + 1) mod b, and **D(k) = y if and only if (D(k) − s − 1) mod b = l.** Here −s − 1 ≤ D(k) − s − 1 ≤ m − 1,
so (D(k) − s − 1) mod b = D(k) − s − 1 + b·w′ with w′ = [D(k) ≤ s] = [b·z < s + 1] = [z < (s + 1)/b]. As
s/m ≤ (s + 1)/b, w′ ≠ w only if s/m ≤ z < (s + 1)/b, and then z′ = z − s/m ∈ [0, (m − s)/(mb)) ⊂ [0, 1/b), excluded.
D(k) = s (the value for which (D(k) − s − 1) mod b = m) means z ∈ [s/b, (s + 1)/b), i.e. z − s/m ∈
[−s/(mb), (m − s)/(mb)), i.e. z′ > 1 − 1/b or z′ < 1/b; excluded. So under (ii), (D(k) − s − 1) mod b
= D(k) − s − 1 + b·w ∈ [0, m) and it is ≡ D(k) − s − 1 + w ≡ g·j′ − q₂ − s − 1 ≡ N − s (mod m), hence equal to l,
and D(k) = y. ∎
[Test: `t1_address.py`, 318,729 exact cases with (i) and (ii) (all digits of every m ≤ 60; 28 adversarial m; 30 random
m < 20,000), of which 62,576 with ⌊z + εs/m⌋ = 1 and 63,168 with −1: 0 failures. In situ at 150 real long ends: `t4`.]

**Corollary A (the forbidden arc).** With the notation of Lemma A and −1 < t < 1: if D(k) is **different** from the
square digit at an address ≡ R·j′ (mod M), then **‖z′ + t/2‖ ≤ |t|/2 + 1/b.**

*Proof.* (i) or (ii) fails. If (ii) fails, ‖z′‖ ≤ 1/b. If (i) fails: for t > 0, z′ ≥ 1 − t, so z′ + t/2 ∈
[1 − t/2, 1 + t/2); for t < 0, z′ < −t = |t|, so z′ + t/2 ∈ [−|t|/2, |t|/2); for t = 0, (i) holds. ∎

**Lemma B (windows).** Let E ≥ 8 and suppose K(x) ≥ E (case ε = 1) or J(x) ≥ E (case ε = −1). Then
(a) *cube window:* the integers k ∈ 𝒲 := [2, E − 5] (ε = 1), resp. [−E, −1] (ε = −1), carry cube digits D(k) of the
end; 𝒲 contains at least E − 6 consecutive integers;
(b) *square addresses:* put 𝒜 := {1, …, E − 4} (ε = 1), resp. {3, …, E − 2} (ε = −1). For every k ∈ 𝒲 and every
integer ρ ∈ 𝒜, the square digit at address ρ (digit j = ρ + 1 of (x/m)², resp. digit κ = ρ − 1 of x²/m²) is
**different from D(k)**;
(c) E − 4 ≤ M, hence **g ≤ m/(E − 4)**; for E = ⌈m/10⌉ and m > 440 this gives g ≤ 10;
(d) in the circle ℝ/ℤ, the arc I := [1/M, (E − 4)/M] (ε = 1), resp. [3/M, (E − 2)/M] (ε = −1) has length
(E − 5)/M ≥ g·(1/10 − 5/m) when E = ⌈m/10⌉; if V = ρ₀/M with ρ₀ an integer and V mod 1 is an interior point of I,
then ρ₀ ≡ ρ (mod M) for some ρ ∈ 𝒜.

*Proof.* ε = 1: by [C12] and monotonicity the forced digits for u = E are distinct: square digits j ∈ [z₂ + 1, E − 3]
⊇ [2, E − 3] and cube digits at positions [z₃ + 1, E − 4] ⊇ [3, E − 4], which by [X5.1](c) are D(k) for
k = position − 1 ∈ [2, E − 5]. ε = −1: the low E digits (positions 0, …, E − 1) of x²/m² and of −X/m³ are 2E
distinct values; the latter are D(−1), …, D(−E), and I use the square positions κ ∈ [2, E − 3] ⊂ [2, E − 1], for
which [X5.1](a) applies. This gives (a) and (b). (c): in the proof of Lemma A the high square digit y_j determines
l_j = [q₂ + j·s]_m (y ↦ l is injective), and l_j = l_{j′} iff M | j − j′; the E − 4 digits j ∈ [2, E − 3] are
distinct, so E − 4 ≤ M; the low end has the same count of distinct square digits κ ∈ [2, E − 3]. (d): the length is
(E − 5)/M = (E − 5)g/m ≥ (m/10 − 5)g/m, and it is < 1 by (c); an interior point ρ₀/M has ρ₀ mod M strictly between
the end addresses. ∎

## 3. Fejér averages of quadratic phases

For an integer T ≥ 1 let w_T(κ) = (T − |κ|)₊/T², a probability on |κ| < T, and D_T(y) := Σ_κ w_T(κ)e(κy)
= sin²(πTy)/(T² sin²(πy)) ∈ [0, 1]. "E_T" denotes the w_T-average over 2T − 1 consecutive integers around a centre.

**Lemma C.** Let θ be a real number whose class modulo 1 is a/r in lowest terms (r ≥ 1), and β, γ real. Then for
every integer k₀ and T ≥ 1,

 |Σ_κ w_T(κ)·e(θ·C(k₀ + κ, 2) + β·(k₀ + κ) + γ)| ≤ **ϱ_T(r)** := √r/T if r ≥ T, and 1/√r + r^{3/2}/(4T²) if r < T.

In both cases **ϱ_T(r) ≤ 1/√r + √r/T**.

*Proof.* C(k, 2) is an integer, so θ may be replaced by a/r. By [X5.7], e(aC(k, 2)/r) = Σ_{t mod r} c_t e((t + η)k/r)
with |c_t| = r^{−1/2}. So the sum is Σ_t c_t·e(γ + ξ_t k₀)·D_T(ξ_t) with ξ_t = (t + η)/r + β, and its absolute value
is at most r^{−1/2}·Σ_{t mod r} D_T(ξ₀ + t/r) = r^{−1/2}·Σ_κ w_T(κ)e(κξ₀)·Σ_t e(κt/r) = r^{1/2}·Σ_{r | κ} w_T(κ)e(κξ₀)
≤ r^{1/2}·Σ_{r | κ} w_T(κ). With N = ⌊(T − 1)/r⌋, T²·Σ_{r|κ} w_T(κ) = T(2N + 1) − rN(N + 1). If r ≥ T, N = 0 and the
bound is √r/T. If r < T, the concave quadratic T(2N + 1) − rN(N + 1) in real N is at most T²/r + r/4 (at
N = T/r − 1/2), giving 1/√r + r^{3/2}/(4T²) ≤ 1/√r + √r/(4T). ∎
[Test: `t3` part C: 2,440 random cases (largest ratio to the bound 0.994) and a second batch with β resonant to the Gauss
expansion (largest ratio 1.000000: the bound is attained).]

## 4. Quadratic denominators: one line of small modes

Fix a digit x and an integer Q ≥ 1 (the step of a progression; Q = 1 in the first pass). For v = (l, n) ∈ ℤ² put

 **θ_Q(v) := Q²·(l + n·R)·X/m,  r_Q(v) := its reduced denominator = m/gcd(m, Q²(l + nR)X)** (a divisor of m).

Call v ≠ 0 **small** (for Q) if r_Q(v) < (m/d)^{1/2}/(Q·|v|₂), where |v|₂ = (l² + n²)^{1/2}.

**Lemma D.** (i) If v, v′ are linearly independent, then (m/d) | r_Q(v)·r_Q(v′)·Q²·det(v, v′); hence
r_Q(v)·r_Q(v′) ≥ m/(d·Q²·|v|₂·|v′|₂). (ii) r_Q((l, 0)) ≥ m/(d·Q²·|l|) and r_Q((0, n)) ≥ m/(g²·Q²·|n|). (iii) All small
vectors lie on one line through the origin; if **m ≥ Q²·max(d, g⁴/d)**, this line is not a coordinate axis. (iv) If v
is not small, then r_Q(v)^{−1/2} ≤ √Q·(d/m)^{1/4}·|v|₂^{1/2}.

*Proof.* (i) m | r_Q(v)Q²(l + nR)X and m | r_Q(v′)Q²(l′ + n′R)X. Multiply the first by r_Q(v′)·n′, the second by
r_Q(v)·n, and subtract: m | r_Q(v)r_Q(v′)Q²X·(ln′ − l′n). Divide by d: gcd(X/d, m/d) = 1, so
(m/d) | r_Q(v)r_Q(v′)Q²·det. The determinant is a non-zero integer of absolute value ≤ |v|₂|v′|₂ (Hadamard).
(ii) gcd(m, c·X) ≤ |c|·gcd(m, X) gives the first. For the second, n·R·X ≡ n·g·x (mod m) and
gcd(m, Q²ngx) ≤ Q²|n|g·gcd(m, x) ≤ Q²|n|g² (gcd(m, x) divides gcd(m, x²) = g). (iii) Two independent small vectors
would give r_Q(v)r_Q(v′) < (m/d)/(Q²|v|₂|v′|₂), against (i). (l, 0) small would need m/(dQ²|l|) < (m/d)^{1/2}/(Q|l|),
i.e. m < d·Q²; (0, n) small would need m/(g²Q²|n|) < (m/d)^{1/2}/(Q|n|), i.e. m < Q²g⁴/d. (iv) is the definition. ∎
[Test: `t2` D1: 23,402 exact divisibilities; D2: 46,175 axis bounds; D3: brute force over all |l|, |n| ≤ 40 for 1,896
triples (m, x, Q) at 40 moduli: 10,766 small vectors in all, always collinear.]

**Corollary D.** Let c(v) (v ∈ ℤ² ∖ {0}) be complex numbers with Σ|c(v)| < ∞, let ℓ be a line through 0 containing
all small vectors, and for every v let φ_v be a real polynomial of degree ≤ 2 in an integer variable whose
C(·, 2)-coefficient is ≡ θ_Q(v) (mod 1). Then for every T ≥ 1 and every centre,

 |Σ_{v ∉ ℓ} c(v)·E_T e(φ_v)| ≤ √Q·(d/m)^{1/4}·Σ_{v≠0}|c(v)|·|v|₂^{1/2} + (√m/T)·Σ_{v≠0}|c(v)|.

*Proof.* Lemma C with r = r_Q(v) ≤ m, Lemma D(iv), and ϱ_T(r) ≤ r^{−1/2} + √m/T. ∎

## 5. Trapezoids and the projection

For 0 < β ≤ a with a + β < 1 let **U_{a,β}** be the function on ℝ/ℤ equal to (1/β)·(1_{[−a/2, a/2]} ∗ 1_{[−β/2, β/2]}),
and allow translates. It is continuous, 0 ≤ U ≤ 1, U = 1 on an arc of length a − β (the plateau), U = 0 outside an
arc of length a + β (the support), ∫U = a, and

 Û(0) = a, **Û(n) = sin(πan)·sin(πβn)/(π²βn²)** (n ≠ 0), so |Û(n)| ≤ min(a, 1/(π|n|), 1/(π²βn²)).

Put S₀(a, β) := Σ_{n≠0}|Û(n)| and S_{1/2}(a, β) := Σ_{n≠0}|n|^{1/2}|Û(n)|. For every N ≥ 1,

 S₀ ≤ 2Σ_{n=1}^{N}|Û(n)| + 2/(π²βN),  S_{1/2} ≤ 2Σ_{n=1}^{N} n^{1/2}|Û(n)| + 4/(π²β√N)

(Σ_{n>N} n^{−2} ≤ 1/N, Σ_{n>N} n^{−3/2} ≤ 2/√N). The ledger evaluates these with N = 200,000. (Closed forms, for a
reader without a computer: a + S₀ ≤ √(a/β) by Cauchy–Schwarz and Parseval, and S_{1/2} ≤ (√(1/2 + β)·√(a/β) +
0.5733)/√β by splitting at ⌈1/(2β)⌉. For the two trapezoids of ledger line 1 they give 2.29, 17.5 and 1.98, 18.2
instead of the evaluated 1.66, 5.48 and 1.54, 6.26 [`ledger_values.out`; `t3` E1], and would raise the thresholds by
about two orders of magnitude.)

**The test function.** For trapezoids U = U_{a_U, β_U} and P = U_{a_P, β_P} (translated) write w = a_U, p = a_P, and

 Φ(V, y) := U(V)·(1 − P(y)) = Σ_{(l,n)} c(l, n)·e(nV + ly), c(l, n) = Û(n)·P̃(l), P̃(0) = 1 − p, P̃(l) = −P̂(l),

an absolutely convergent series. Its norms are

 **B₀ := Σ_{(l,n)≠0}|c| = (w + S₀(U))·(1 − p + S₀(P)) − w(1 − p),**
 **B₁ := S_{1/2}(U)·(1 − p + S₀(P)) + (w + S₀(U))·S_{1/2}(P) ≥ Σ_{(l,n)≠0}|c(l, n)|·(l² + n²)^{1/4}**

(because (l² + n²)^{1/4} ≤ |l|^{1/2} + |n|^{1/2}).

**Lemma E (projection onto a line).** Let v₀ = (l₀, n₀) be a primitive integer vector with l₀ ≠ 0 and n₀ ≠ 0. For all
real V, y,

 Σ_{(l,n) ∈ ℤv₀} c(l, n)·e(nV + ly) = ∫₀¹ U(V − l₀u)·(1 − P(y + n₀u)) du ≥ **w − p**.

If |l₀| = 1, the integral is moreover ≥ w − p·(a_U + β_U + 1/|n₀|).

*Proof.* U(V − l₀u)(1 − P(y + n₀u)) = Σ c(l, n)e(nV + ly)e((ln₀ − nl₀)u), absolutely convergent; integrating over
u ∈ [0, 1] keeps the terms with ln₀ = nl₀, i.e. (l, n) ∈ ℚv₀ ∩ ℤ² = ℤv₀. Since 0 ≤ U ≤ 1 and P ≥ 0, U(1 − P) ≥ U − P
pointwise; ∫₀¹U(V − l₀u)du = w and ∫₀¹P(y + n₀u)du = p because l₀, n₀ are non-zero integers. For the last claim,
∫₀¹U(V ∓ u)P(y + n₀u)du ≤ ∫_{supp} P(y + n₀u)du over an arc of length a_U + β_U; u ↦ P(y + n₀u) has period 1/|n₀| and
integral p/|n₀| over a period, and the arc is covered by at most (a_U + β_U)|n₀| + 1 periods. ∎
[Test: `t3` E2: 400 random cases by quadrature (least excess over w − p: 0.0056); the Fourier sum over the line equals
the integral in 60 cases (difference ≤ 1.2·10⁻⁵, the truncation); the refined bound for (1, ∓4): largest ratio 0.69.]

## 6. The first coordinate

Since g | X, the number F(k) − ε·x²/m is, modulo g, **T(k) := X·k/m + X/m² − ε·x²/m (mod g)**, linear in k. Put
f(k) := T(k)/g mod 1 = β₀·k + f₀ with **β₀ = X/(g·m)**. For 0 < a₀ ≤ 1/2 let Λ(f) = (1 − ‖f‖/a₀)₊ on ℝ/ℤ.

**Lemma F.** (i) For every real λ, the function f ↦ Λ(f)·e(λ·f̃) on ℝ/ℤ (f̃ ∈ (−1/2, 1/2] the representative of f) has
Fourier coefficients a₀·sinc²(a₀(j − λ)) ≥ 0 (sinc y = sin(πy)/(πy)), and Σ_j a₀·sinc²(a₀(j − λ)) = 1.
(ii) Let Q₁ ≥ 1, δ > 0 and suppose **‖q·β₀‖ > δ for every 1 ≤ q ≤ Q₁.** Then for every T ≥ 1 and every centre, with
e₁ := 1/(T·δ),

 E_T Λ(f(k)) ≥ **a₀ − (π²/6)·a₀·e₁² − (1/(3a₀Q₁²))·(1 + (π²/4)·e₁²)**.

*Proof.* (i) ∫_{−a₀}^{a₀}(1 − |f|/a₀)e(−(j − λ)f)df = a₀sinc²(a₀(j − λ)); the function is continuous with absolutely
summable coefficients, so its Fourier series converges to it everywhere; at f = 0 the value is 1.
(ii) E_T e(j·f(k)) = e(j·f(k_c))·D_T(jβ₀), and Λ̂(j) = a₀sinc²(a₀j) ≥ 0, so E_TΛ(f(k)) ≥ a₀ − 2Σ_{j≥1}Λ̂(j)D_T(jβ₀).
Use D_T(y) ≤ min(1, 1/(4T²‖y‖²)) (|sin πy| ≥ 2‖y‖). By hypothesis any two of the points jβ₀ whose indices differ by at
most Q₁ are more than δ apart on the circle. *Block 1 ≤ j ≤ Q₁:* these points and the point 0 are pairwise more than δ
apart, so on each side of 0 the i-th nearest is at distance > iδ: Σ_{j≤Q₁}D_T(jβ₀) ≤ 2Σ_{i≥1}1/(4T²i²δ²) = (π²/12)e₁²,
and Λ̂(j) ≤ a₀. *Block iQ₁ < j ≤ (i+1)Q₁, i ≥ 1:* the points are pairwise more than δ apart, so at most one lies within
δ/2 of 0 (its D_T is ≤ 1) and on each side the others are at distances > (ν − 1/2)δ, ν = 1, 2, …:
Σ D_T ≤ 1 + 2Σ_{ν≥1}1/(4T²δ²(ν − 1/2)²) = 1 + (π²/4)e₁²; and Λ̂(j) ≤ 1/(π²a₀j²) ≤ 1/(π²a₀i²Q₁²), Σ_i i^{−2} = π²/6. ∎
[Test: `t3` F: 300 random real β₀ satisfying the hypothesis, least value of E_TΛ minus the bound 0.0086; L: the sum in
(i) equals 1 within the truncation, 40 random (a₀, λ).]

## 7. Pass 1: a small resonance modulo g·m

**Proposition 1.** Let E = ⌈m/10⌉, m > 440, and suppose J(x) ≥ E or K(x) ≥ E (so g ≤ 10 by Lemma B). Let Q₁ = 60,
κ = 300, a₀ = 0.035, β = 0.016, γ = 0.012, and with ι := 1/10 − 5/m let

 U = U_{(ι−β)g, βg} (support inside I), P = U_{(a₀+γ)g + 2g/m, γg} centred at 0, T = ⌊(E − 5)/2⌋ ≥ m/20 − 3.

If **(L1) g·(ι − β − a₀ − γ − 2/m)·Λ₋ > (d/m)^{1/4}·B₁ + (√m/T)·B₀**, where Λ₋ is the bound of Lemma F(ii) with
e₁ = m/(κT), and if m ≥ max(d, g⁴/d) and m > d·Q₁, then there are integers Q, A, τ with

 **Q·X = g·m·A + τ, gcd(Q, A) = 1, 1 ≤ Q ≤ Q₁, 0 < |τ| ≤ κ·g.**

*Proof.* Suppose no 1 ≤ q ≤ Q₁ has ‖q·β₀‖ ≤ κ/m. Take the Fejér window of half-width T inside the cube window 𝒲
(2T − 1 ≤ E − 6, Lemma B(a)). For k in it let f̃(k) ∈ (−1/2, 1/2] represent f(k), **t(k) := g·f̃(k)** (a lift of T(k)
modulo g), j′(k) := (F(k) − εx²/m − t(k))/g ∈ ℤ, and

 V(k) := R·j′(k)/M = (R/m)(F(k) − εx²/m − t(k)), y(k) := z(k) + ε·s/m + t(k)/2, G(k) := Λ(f(k))·U(V(k))·(1 − P(y(k))).

*G vanishes.* If Λ(f(k)) > 0 then |t(k)| < a₀g ≤ 0.35 < 1. If also U(V(k)) > 0, then V(k) mod 1 is interior to I, so by
Lemma B(d) and (b) the address R·j′(k) is that of a square digit of the window, which differs from D(k); by Corollary
A, ‖y(k)‖ ≤ |t(k)|/2 + 1/b < (a₀g + 2g/m)/2, which is half the plateau of P; so P(y(k)) = 1. Hence **G(k) = 0 for
every k of the window.**

*Fourier expansion.* e(n·V(k)) = e(n·R·F(k)/m)·e(−εnRx²/m²)·e(−(nRg/m)·f̃(k)) and e(l·y(k)) = e(l·F(k)/m)·e(εls/m)·
e((lg/2)·f̃(k)). So G(k) = Σ_{(l,n)} c(l, n)·e(const_{l,n})·[Λ(f)e(λ_{l,n}f̃)](f(k))·e((l + nR)F(k)/m), with
λ_{l,n} = lg/2 − nRg/m. Let ℓ = ℤv₀ be a line containing all small vectors for Q = 1; by Lemma D(iii) it can be taken
with l₀n₀ ≠ 0 (if there is no small vector take v₀ = (1, 1)). *On the line:* for each k, by Lemma E,
Σ_{(l,n)∈ℓ} c(l, n)e(nV(k) + ly(k))·Λ(f(k)) ≥ (w − p)·Λ(f(k)). *Off the line:* expand Λ(f)e(λf̃) by Lemma F(i):
each term is c(l, n)·a₀sinc²(a₀(j − λ_{l,n}))·e(j·f(k) + (l + nR)F(k)/m + const), a quadratic phase in k with
C(k, 2)-coefficient θ₁((l, n)) and some linear coefficient; the coefficients over j are non-negative with sum 1. By
Corollary D (uniform in the linear phase), the off-line part of E_T G is at most (d/m)^{1/4}B₁ + (√m/T)B₀ in absolute
value. Therefore

 0 = E_T G ≥ (w − p)·E_TΛ(f(k)) − (d/m)^{1/4}B₁ − (√m/T)B₀,

with w − p = g(ι − β − a₀ − γ − 2/m) > 0. By Lemma F(ii) with δ = κ/m, E_TΛ ≥ Λ₋. This contradicts (L1).
So some 1 ≤ q ≤ Q₁ has ‖q·X/(gm)‖ ≤ κ/m: q·X = g·m·A′ + τ′ with |τ′| ≤ κg. τ′ ≠ 0: otherwise m | q·X, so
(m/d) | q·(X/d), and as gcd(X/d, m/d) = 1, (m/d) | q ≤ Q₁, against m > d·Q₁. Finally divide q, A′, τ′ by c = gcd(q, A′)
(c divides τ′ = q·X − g·m·A′). ∎

*Why (L1) for one m gives it for all larger m.* The trapezoids chosen for a given M₀ stay admissible for m ≥ M₀ (ι and
T/m grow with m, 2g/m decreases), with the same B₀, B₁ and margin, while Λ₋ grows and the right side decreases. The
ledger evaluates (L1) at M₀ and also reports, by bisection, the least M₀ at which this rule of choice succeeds.

## 8. Pass 2: the drifting grid on a progression

**Lemma G (divisibility).** If Q·X = g·m·A + τ for integers Q, A, τ, then **g·rad(g) | τ**. For g = 8, 64 | τ.
Moreover d ≤ d_max(g) with d_max = 1, 2, 3, 8, 5, 6, 7, 8, 27, 10 for g = 1, …, 10, and d_max = 11, 24, 13 for
g = 11, 12, 13 (used in §13.2).

*Proof.* Let p | g, a = v_p(x) ≥ 1, e = v_p(m) ≥ 1. Then v_p(g) = min(2a, e), v_p(Q·X) ≥ 3a, v_p(g·m·A) ≥ min(2a, e) +
e. If e ≥ 2a: v_p(g) = 2a, and 3a ≥ 2a + 1, 2a + e ≥ 2a + 1. If e < 2a: v_p(g) = e, and 3a ≥ 2a ≥ e + 1, 2e ≥ e + 1.
So v_p(τ) ≥ v_p(g) + 1. For g = 8: min(2a, e) = 3 forces e = 3 and a ≥ 2, so v₂(τ) ≥ min(6, 6). v_p(d) = min(3a, e):
if v_p(g) = 1 then e = 1 and v_p(d) = 1; if v_p(g) = 2 then (a = 1, e ≥ 2) or (a ≥ 2, e = 2) and v_p(d) ≤ 3; if
v_p(g) = 3 then e = 3 and v_p(d) = 3. For g = 11 and g = 13 (v_p(g) = 1) this gives d = g; for g = 12 = 2²·3 it gives
v₂(d) ≤ 3 and v₃(d) = 1, so d ≤ 24. ∎ [`t2` G1: 17,604 exact cases for τ; the bound d ≤ d_max(g) on 2,462 digits with g ≤ 10.
g = 11, 12, 13: `rev1216/verify.py`, every digit with gcd(x², m) = g for m = g·k ≤ 600g: d_max 11, 24, 13 attained, and
g·rad(g) | τ for Q ≤ 5.]

**Lemma H (drifting grid).** Let Q·X = g·m·A + τ with gcd(Q, A) = 1, and let k₁ ≤ k₂ be integers. There is an integer
k* with k₁ − Q/2 ≤ k* ≤ k₂ + Q/2 and a real t* ≡ T(k*) (mod g) with

 **|t*| ≤ ½·(g/Q − |τ|·(k₂ − k₁)/(Q·m))₊ + |τ|/(2m).**

Moreover T(k* + Q·v) ≡ t* + τ·v/m (mod g) for every integer v.

*Proof.* X/m = g·A/Q + τ/(Q·m), so T(k) ≡ c₀ + g·(A·k mod Q)/Q + τ·k/(Q·m) (mod g) with a constant c₀, and
T(k + Q) − T(k) ≡ Q·X/m ≡ τ/m (mod g), which is the last claim. For real y put φ(y) = c₀ + τ·y/(Q·m). As y runs over
[k₁, k₂], φ(y) moves monotonically over an interval of length Δ = |τ|(k₂ − k₁)/(Qm); on the circle ℝ/(g/Q)ℤ its
distance from 0 is therefore ≤ ½(g/Q − Δ)₊ at some y₀ ∈ [k₁, k₂]. So φ(y₀) + g·i₀/Q is within ½(g/Q − Δ)₊ of g·ℤ for
some i₀ ∈ {0, …, Q − 1}. As gcd(A, Q) = 1, the integers k with A·k ≡ i₀ (mod Q) form a class modulo Q; take k* in it
with |k* − y₀| ≤ Q/2. Then T(k*) ≡ φ(k*) + g·i₀/Q and |φ(k*) − φ(y₀)| ≤ |τ|/(2m). ∎ [`t2` G2: 417 exhaustive exact searches over all integers within Q/2 of [k₁, k₂].]

**Proposition 2 (pass 2).** Let E = ⌈m/10⌉ and J(x) ≥ E or K(x) ≥ E, and let Q·X = g·m·A + τ with gcd(Q, A) = 1,
τ ≠ 0, u := |τ|/g. Let ν, ρ, β, γ > 0, **T₂ := ⌊m·min(ν/u, ρ/Q)⌋ ≥ 1**, α₁ := 1/10 − 2ρ − 9/m, ι = 1/10 − 5/m and

 **t̄ := (1 − α₁·u)₊/(2Q) + u/(2m) + ν** (in units of g).

Let U = U_{(ι−β)g, βg} (support inside I), P = U_{(t̄+γ)g + 2g/m, γg} centred at 0, and suppose g·t̄ < 1,
(t̄ + 2γ)g + 2g/m < 1, m ≥ Q²·max(d, g⁴/d). Let ℓ = ℤv₀ (l₀n₀ ≠ 0) be a line containing all small vectors for Q, and
let π₋ be a lower bound for ∫₀¹U(V − l₀u)(1 − P(y + n₀u))du valid for all V, y (by Lemma E, π₋ = g(ι − β − t̄ − γ −
2/m) always qualifies). Then

 **(L2) π₋ ≤ √Q·(d/m)^{1/4}·B₁ + (√m/T₂)·B₀.**

The same holds with t̄ replaced by any t̄′ ≥ t̄ (in P, in the two conditions and in π₋) for which the conditions still
hold: the proof uses t̄ only through |t(v)| ≤ g·t̄ ≤ g·t̄′. The ledger uses this: for a range of Q or u it takes one
trapezoid, with t̄′ evaluated at the worst end of the range.

*Proof.* Let [k_lo, k_hi] = 𝒲 (k_hi − k_lo ≥ E − 7). Put k₁ = k_lo + Q·T₂, k₂ = k_hi − Q·T₂; then
(k₂ − k₁)/m ≥ (E − 7)/m − 2ρ ≥ α₁. Take k*, t* from Lemma H. The integers k* + Q·v, |v| ≤ T₂ − 1, lie in 𝒲
(k* − Q(T₂ − 1) ≥ k₁ − Q/2 − Q·T₂ + Q ≥ k_lo, and symmetrically). Put **t(v) := t* + τ·v/m**: a lift of
T(k* + Q·v) modulo g, with |t(v)| ≤ |t*| + |τ|T₂/m ≤ g·t̄ < 1. With j′(v) = (F(k) − εx²/m − t(v))/g ∈ ℤ (k = k* + Qv),

 V(v) := (R/m)(F(k) − εx²/m − t(v)), y(v) := z(k) + εs/m + t(v)/2, G(v) := U(V(v))·(1 − P(y(v))).

As in Proposition 1, G(v) = 0 for |v| ≤ T₂ − 1: if U(V(v)) > 0 the address is in the window, D(k) differs from that
square digit, and by Corollary A ‖y(v)‖ ≤ |t(v)|/2 + 1/b ≤ (g·t̄ + 2g/m)/2, half the plateau of P.
n·V(v) + l·y(v) is, modulo 1, a real polynomial of degree 2 in v with C(v, 2)-coefficient Q²(l + nR)X/m = θ_Q((l, n))
(C(k* + Qv, 2) = C(k*, 2) + Q²C(v, 2) + v(Qk* + C(Q, 2)); the terms in t(v) are linear in v). Hence, by Lemma E on the
line and Corollary D off it, 0 = E_{T₂}G ≥ π₋ − √Q(d/m)^{1/4}B₁ − (√m/T₂)B₀. ∎
[`t2` P1: T(k + Q) − T(k) ≡ τ/m (mod g), and the second difference of nV + ly along the progression is ≡ θ_Q (mod 1):
exact, 11,736 checks.]

*Monotonicity in m* as for (L1): fixed trapezoids chosen at M₀ stay admissible (t̄ decreases with m).

**Proof of Theorem S(a).** Let g ≥ 2, m ≥ 10¹⁶, and a long end. By Lemma B, g ≤ 10. By Proposition 1 (ledger lines L1,
g = 2, …, 10) there is a primitive Q·X = g·m·A + τ with Q ≤ 60, 0 < |τ| ≤ 300g. By Lemma G, u = |τ|/g is a multiple of
rad(g), in particular an integer ≥ 2. Suppose 2Q + u ≥ 11. Apply Proposition 2 with the parameters of the ledger
(ρ = 0.0005; β = γ = 0.26·S, ν = 0.03·S, where S := ι − (1 − α₁u)₊/(2Q) − u/(2m) is the room between the address arc
and the least forbidden arc; for a range of Q or u the worst end of the range is used in each term): (L2) with
π₋ = g(ι − β − t̄ − γ − 2/m) = 0.45·S·g − 2g/m fails in every one of the 447 cases that cover
{1 ≤ Q ≤ 60, 2 ≤ u ≤ 300, rad(g) | u, 2Q + u ≥ 11} for g = 2, …, 10 (ledger lines L2; Q = 1, …, 9 singly, then
[10, 14], [15, 24], [25, 60]; the multiples u ≤ 12 of rad(g) singly, then [13, 300]). This is a contradiction; so 2Q + u ≤ 10, which is
(S). For g = 10, u ≥ 10 and Q ≥ 1 make (S) impossible, so g ≤ 9; the table in §0 lists the multiples u of rad(g) (of 8
for g = 8) with 2Q + u ≤ 10. If 5 ∤ m and m ≢ 2 (mod 4): g = 5 needs 5 | m, and g ∈ {2, 6} needs v₂(m) = 1 (if 4 | m
and 2 | x then 4 | g, and g = 6 has v₂(g) = 1), so g ∈ {3, 4, 7, 8, 9}. ∎

## 9. Unit digits

Throughout §9.1–9.3 **g = d = 1** (so M = m, R·x² ≡ 1 and R·X ≡ x modulo m), m ≥ 2·10¹⁷, and x has a long end.

### 9.1 Passes 1 and 2

**Step 1.** By Proposition 1 (ledger L1, g = 1) there is a primitive Q·X = m·A + τ with Q ≤ 60,
0 < |τ| ≤ 300. By Proposition 2 with π₋ = w − p (ledger L2, g = 1: 118 cases), every pair (Q, |τ|) with 2Q + |τ| ≥ 11 is
excluded **except** the 18 pairs with Q ≤ 5, |τ| ≤ 8, Q ≠ |τ| that the ledger does not attempt (they need more room than
m = 2·10¹⁷ gives; Step 2 removes them). So **Q ≤ 5 and |τ| ≤ 8, and (Q, |τ|) ∉ {(4, 4), (5, 5)}.**

### 9.2 The two-dimensional step

**Lemma R (resultant).** Let g = 1, Q·X = m·A + τ, v₀ = (l₀, n₀) and r₀ = r_Q(v₀). Then
**m | r₀·Q³·τ·(l₀³τ² + n₀³Q²).**

*Proof.* m | r₀Q²(l₀ + n₀R)X and R·X ≡ x give m | r₀Q²·Y with Y = l₀X + n₀x. Q·Y = l₀(mA + τ) + n₀Qx ≡ a + c·x (mod m)
with a = l₀τ, c = n₀Q; so m | r₀Q²(a + cx). a + cx divides a³ + c³x³, so m | r₀Q²(a³ + c³X), and multiplying by Q,
m | r₀Q²(Qa³ + c³(mA + τ)), i.e. m | r₀Q²(Q·l₀³τ³ + n₀³Q³τ). ∎ [`t2` R1: exact, 4,892 cases.]

**Proposition 3 (the two-dimensional step).** Let g = 1, Q ≤ 5, 1 ≤ |τ| ≤ 8, primitive as above. Then the set of small
vectors for Q is not empty; the primitive vector v₀ = (l₀, n₀) of its line and r₀ = r_Q(v₀) satisfy, for every
admissible choice of trapezoids in Proposition 2 and with **μ′ := w·(1 − p) − √Q·m^{−1/4}·B₁ − (√m/T₂)·B₀**:

 **(L3) μ′ ≤ Σ_{j≠0}|Û(j·n₀)|·|P̂(j·l₀)|·(gcd(j, r₀)/r₀)^{1/2} ≤ r₀^{−1/2}·Λ(v₀), Λ(v₀) := Σ_{j≠0}|j|^{1/2}|Û(jn₀)||P̂(jl₀)|
 ≤ 0.5294/|l₀n₀|.**

Consequently, with the ledger's trapezoids (L3: β = 0.01, γ = 0.04, ν = 0.002, ρ = 0.0005; μ′ ≥ 0.0447 in all 40
cases): |l₀n₀| ≤ 11, r₀ ≤ (11.835/|l₀n₀|)², **l₀³τ² + n₀³Q² = 0**, and therefore **|τ|/Q is the cube of a rational c/e
and v₀ = ±(e², −c²)**.

*Proof.* Use the construction of Proposition 2 (same k*, t(v), V, y, G; G(v) = 0). Now keep the zero mode separately:
E_{T₂}G = w(1 − p) + Σ_{v≠0}c(v)E e(φ_v). If no vector were small, Corollary D (with any line) would give
0 ≥ w(1 − p) − √Q m^{−1/4}B₁ − (√m/T₂)B₀ = μ′ > 0. So there are small vectors; let ℤv₀ be their line (l₀n₀ ≠ 0 by
Lemma D(iii)). For v = j·v₀ the coefficient θ_Q(v) = j·θ_Q(v₀) has denominator r₀/gcd(j, r₀), so by Lemma C
|E e(φ_v)| ≤ (gcd(j, r₀)/r₀)^{1/2} + √m/T₂; off the line Corollary D applies. Summing, 0 ≥ μ′ − Σ_{j≠0}|c(jv₀)|·
(gcd(j, r₀)/r₀)^{1/2}, which is the first inequality of (L3) (|c(jv₀)| = |Û(jn₀)||P̂(jl₀)| for j ≠ 0, as l₀ ≠ 0). The
second uses gcd(j, r₀) ≤ |j|, the third |Û(n)| ≤ 1/(π|n|), |P̂(l)| ≤ 1/(π|l|) and 2ζ(3/2)/π² < 0.5294. So
|l₀n₀| ≤ 0.5294/μ′ =: N₀ ≤ 11.835 and r₀ ≤ (N₀/|l₀n₀|)². Then
r₀Q³|τ|·(|l₀|³τ² + |n₀|³Q²) ≤ N₀²·Q³|τ|(τ² + Q²)·max(|l₀|, |n₀|)³/(l₀n₀)² ≤ N₀³Q³|τ|(τ² + Q²) ≤ 2.39·10⁷ < m, so by Lemma R
the integer l₀³τ² + n₀³Q² vanishes. Comparing p-adic valuations in l₀³τ² = −n₀³Q²: 2(v_p(τ) − v_p(Q)) =
3(v_p(n₀) − v_p(l₀)), so 3 | v_p(τ) − v_p(Q) for every p: |τ|/Q = (c/e)³ in lowest terms, and l₀³/n₀³ = −e⁶/c⁶ with
gcd(l₀, n₀) = 1 gives (l₀, n₀) = ±(e², −c²). ∎

**Step 2.** Among the pairs left by Step 1, |τ|/Q is a rational cube only for (Q, |τ|) = (1, 1), (2, 2), (3, 3) (c = e
= 1, **v₀ = ±(1, −1)**) and (1, 8) (c = 2, e = 1, **v₀ = ±(1, −4)**): for Q ≤ 5 and |τ| ≤ 8, |τ|·e³ = Q·c³ with
gcd(c, e) = 1 forces e³ | Q, so e = 1, and c³ = |τ|/Q ∈ {1, 8}; (4, 4) and (5, 5) were removed in Step 1.

**Proposition 4 ((1, 8) is impossible).** For g = 1, Q = 1, |τ| = 8: apply Proposition 2 with the line ℤ(1, −4) of
Step 2 and, by the last sentence of Lemma E, π₋ = w − p·(a_U + β_U + 1/4). Ledger L4 (β = γ = 0.01, ν = 0.002):
t̄ = 0.1060, p = 0.1160, π₋ ≥ 0.0494, right side of (L2) ≤ 0.0017. So (L2) fails: contradiction. ∎

**Proposition 5 (the denominator on the line (1, −1)).** For (Q, |τ|) = (Q, Q), Q ∈ {1, 2, 3}, the first inequality of
(L3) with v₀ = ±(1, −1) holds only for **r₀ ∈ {1, 2, 3, 4} (Q = 1), r₀ ∈ {1, 2} (Q = 2), r₀ = 1 (Q = 3)** (ledger L5:
trapezoids β = 0.006 and γ = 0.04, 0.01, 0.01, giving μ′ = 0.0465, 0.0712, 0.0784; by the second inequality of (L3),
r₀ ≤ (Λ(v₀)/μ′)² = 8.34, 5.74, 4.29, and for every such r₀ the sum Σ_{j≠0}|Û(j)||P̂(j)|(gcd(j, r₀)/r₀)^{1/2} is
evaluated with 20,000 terms and the tail bound 2/(π²·20,000)).

### 9.3 Reduction to 𝔈(m)

**Lemma T.** For m ≥ 9 the digits 1 and m − 1 have J ≤ 1 and K ≤ 7.

*Proof.* x = 1: low digits of 1/m² = Σ(κ + 1)b^κ and of −1/m³ = Σ C(κ + 2, 2)b^κ both start with 1, so J(1) = 0. High:
q₂ = 0, s = 1, y_j = j − 1 (digit 2 is 1, z₂ = 1); D(k) = C(k, 2) for small k, so the cube digits after the point are
0, 0, 1, 3, … (z₃ = 2, digit 3 is D(2) = 1). For u ≥ 7 the forced digits contain square digit 2 and cube digit 3, both
equal to 1; so K(1) ≤ 7 (the convention). x = m − 1: x²/m² = 1 + 2Σb^κ + Σ(κ + 1)b^κ has digits 4, 4, 5, …: J ≤ 1.
High: x² = (m − 2)m + 1, digit 1 of (x/m)² is y₁ = m − 2 ([X5.1](b): N = m − 2, N + s < m); and
{F(0)/m} = X/m³ = 1 − 3/m + 3/m² − 1/m³, b·X/m³ = m − 2 + 2/m² − 1/m³, so cube digit 1 is D(0) = m − 2 too
(z₂ = z₃ = 0): the forced digits for u ≥ 5 collide, K ≤ 7. ∎ [`t5`, class T: exact, every m tested.]

**Proposition 5′ (reduction).** A unit digit with a long end (m ≥ 2·10¹⁷) belongs to 𝔈(m).

*Proof.* By Steps 1–2 and Propositions 4, 5: Q ∈ {1, 2, 3}, τ = Q·Z with Z ∈ {1, −1}, and
m | r₀Q²(l₀ + n₀R)X ≡ ± r₀Q²(X − x) = ± r₀Q²·x(x² − 1); x is a unit, so m | r₀Q²(x² − 1). From Q(X − Z) = m·A with
gcd(Q, A) = 1: Q | m and X ≡ Z (mod m/Q). Put h = gcd(m, r₀Q²) (so Q | h): x² ≡ 1 and X ≡ Z modulo m/h, hence
**x ≡ x·x² = X ≡ Z (mod m/h)**. Also X − Z = (x − Z)(x² + xZ + 1).

*Q = 1* (h | r₀ ∈ {1, 2, 3, 4}, X ≡ Z mod m). Write x − Z = (m/h)·a′; m | X − Z gives h | a′·(x² + xZ + 1). If h is
even, m is even, x is odd and x² + xZ + 1 is odd, so for h ∈ {2, 4}: h | a′ and x ≡ Z (mod m). For h = 3:
x² + xZ + 1 ≡ (x − Z)² (mod 3), so either 3 | a′ (x ≡ Z mod m) or x ≡ Z (mod 3), and then 3 | (m/3)a′ forces 9 | m.
So x ∈ {1, m − 1}, excluded by Lemma T (⌈m/10⌉ > 7), or 9 | m and x = Z + a·m/3, a ∈ {1, 2}: **(E1)**.

*Q = 2* (h | 4r₀ | 8): 2X = mA + 2Z with A odd, so m is even, x is odd, and X − Z = (m/2)A has v₂(X − Z) = v₂(m) − 1;
x² + xZ + 1 is odd, so v₂(x − Z) = v₂(m) − 1. As h is a power of 2, the odd part of m divides x − Z. Hence
x − Z ≡ m/2 (mod m): x = m/2 + Z, a unit only if 4 | m: **(E2)**.

*Q = 3* (h | 9): 3X = mA + 3Z with 3 ∤ A, so 3 | m, 3 ∤ x, v₃(X − Z) = v₃(m) − 1 =: e − 1, and the prime-to-3 part of
m divides x − Z. Let f = v₃(x − Z) ≥ e − 2. If f ≥ 1: x² + xZ + 1 = (x − Z)² + 3xZ has v₃ = 1, so f + 1 = e − 1,
f = e − 2 ≥ 1: 27 | m and x = Z + a·m/9 with 3 ∤ a: **(E3a)**. If f = 0: x² + xZ + 1 ≡ (x − Z)² ≢ 0 (mod 3), so
e − 1 = 0: 3 ‖ m, h = 3, x = Z + a·m/3 with a ∈ {1, 2}, and 3 ∤ x forces a·m/3 ≢ −Z, i.e. a·m/3 ≡ Z (mod 3): **(E3b)**.
(e = 2 is impossible: f ≥ 1 would give f = 0, and f = 0 gives e = 1.) ∎
[`t2` U1: for 1,081 random unit digits Z + a·m/h with Q·x³ ≡ Q·Z (mod m) primitive: m | r₀Q²(x² − 1) on the line (1, −1), and
x ≡ Z (mod m/gcd(m, r₀Q²)).]

### 9.4 The digits ±1 + a·m/h: an explicit collision

Let **m = h·N with h ∈ {2, 3, 9}, x = Z + a·N with Z ∈ {1, −1}, 1 ≤ a ≤ h − 1, gcd(x, m) = 1.** Every digit of 𝔈(m) is
of this form ((E1): h = 3; (E2): h = 2; (E3a): h = 9; (E3b): h = 3). Fix the end ε ∈ {1, −1} and put w = 2h² and

- c := (2Za + a²N) mod h, q̂ := (2Za + a²N − c)/h, c̃ := −c·(1 + cN)⁻¹ mod h, e := 3a + 3Za²N + a³N², ψ′ := 3Za² + a³N;
- Ψ(k) := h·e·k + ψ′ − ε·c·h, ψ_k := Ψ(k) mod h², **τ₀(k) := ψ_k/h²**, σ(k) := (Z·k + 3a/h − ε)/m + Z/m²;
- **J(k) := (X·C(k, 2) − ε·q̂ + ⌊Ψ(k)/h²⌋) mod h, ω₁(k) := (−ε(ch + a²) + c̃·J(k)·h)/h² mod 1, ω₂(k) := ω₁(k) + c̃/h.**

**Lemma U (normal form).** (1) s = 1 + cN, q₂ = q̂, R ≡ 1 + c̃N (mod m), X = Z + eN.
(2) For every integer k, **F(k) − ε·x²/m = X·C(k, 2) − ε·q₂ + Ψ(k)/h² + σ(k)** (an identity of rationals).
(3) Let |k| ≤ m/h² − 5. If ψ_k ≠ 0, the two lifts of Lemma A are t₊ = τ₀(k) + σ(k) ∈ (0, 1) with j′₊ ≡ J(k) (mod h), and
t₋ = t₊ − 1 with j′₋ = j′₊ + 1. If ψ_k = 0, t₀ := σ(k) is a lift (|t₀| < 1/h²), with j′₀ ≡ J(k) (mod h).
(4) With z′ = {z(k) + ε·s/m} and δ := (t + ε(1 + 2aZ/h))/m + ε/m² (|δ| < 5/m): for the lift (t, j′) = (t₊, j′₊) or
(t₀, j′₀), **R·j′/m ≡ z′ + ω₁(k) − δ (mod 1)**; for (t₋, j′₋), **R·j′/m ≡ z′ + ω₂(k) − δ (mod 1)** (δ taken at t₋).
(5) τ₀(k), J(k), ω₁(k), ω₂(k) depend only on the residues of N modulo h³ and of k modulo w = 2h².
(6) For integers k₀, λ: **z(k₀ + w·λ) ≡ z(k₀) + q(λ)/m (mod 1), q(λ) := Z·(w²·C(λ, 2) + λ·(w·k₀ + C(w, 2) + 6ahZ + w/m)).**

*Proof.* (1) x² − 1 = N(2Za + a²N) = N(c + h·q̂), so x² = q̂·m + 1 + cN with 0 < 1 + cN < m. (1 + c̃N)(1 + cN)
= 1 + N(c + c̃(1 + cN)) ≡ 1 (mod hN) by the choice of c̃ (1 + cN ≡ x² is a unit modulo h). X − Z = (x − Z)(x² + xZ + 1)
= aN·(3 + 3ZaN + a²N²). (2) X/m = Z/m + e/h, so X·k/m = Zk/m + ek/h and X/m² = Z/m² + e/(h²N) = Z/m² + 3a/(hm) + ψ′/h²
(e = 3a + Nψ′); and x²/m = q₂ + 1/m + c/h. Sum: F(k) − εx²/m = X·C(k, 2) − εq₂ + [ek/h + ψ′/h² − εc/h] + [Zk/m + 3a/(hm) −
ε/m + Z/m²]. (3) |σ(k)| ≤ (|k| + 4)/m + 1/m² < 1/h². If ψ_k ≠ 0, Ψ(k)/h² + σ(k) has integer part ⌊Ψ(k)/h²⌋ and fractional
part ψ_k/h² + σ(k) ∈ (0, 1); if ψ_k = 0, F(k) − εx²/m − σ(k) is the integer X·C(k, 2) − εq₂ + Ψ(k)/h². (4) Write
F(k) = m(n₁ + z) and z = z′ − εs/m + n₂ with integers n₁, n₂. Then j′ = F(k) − εx²/m − t = m(n₁ + n₂) + m·z′ − εs − εx²/m
− t, so j′/m ≡ z′ − ε(s/m + x²/m²) − t/m (mod 1), and R·j′/m = j′/m + c̃·j′/h ≡ j′/m + c̃·(j′ mod h)/h. Insert
s/m = c/h + 1/m and x²/m² = (a/h + Z/m)² = a²/h² + 2aZ/(hm) + 1/m²; for t₋ use j′₋ ≡ J + 1. (5) c, c̃ and X mod h depend
on N mod h; q̂ mod h and e mod h² on N mod h²; ψ′ mod h³ on N mod h³; C(k, 2) mod h on k mod 2h; Ψ(k) mod h³ on
k mod h². (6) F(k)/m = (Z/m + e/h)(C(k, 2) + k/m + 1/m²) and C(k₀ + wλ, 2) − C(k₀, 2) = w²C(λ, 2) + λ(wk₀ + C(w, 2)).
The part (e/h)·[w²C(λ, 2) + λ(wk₀ + C(w, 2))] is an integer (w²/h = 4h³ and (wk₀ + C(w, 2))/h = 2hk₀ + h(2h² − 1) are
integers); (e/h)·wλ/m = 2λe/N = 6aλ/N + 2λψ′ ≡ 6ahλ/m (mod 1); the part with Z/m is
Z·[w²C(λ, 2) + λ(wk₀ + C(w, 2)) + wλ/m]/m. ∎
[Test: `t6` part 1: 22,786 exact cases on real (h, N, a, Z, ε, k), also with h ∈ {4, 5, 6, 7}: (1)–(6), 0 failures.]

**The table.** For each of the 17,656 classes (h, a, Z, ε, N mod h³) with gcd(Z + aN, h) = 1, `t6_sweep.py` (part 2,
exact rationals) finds a residue k₀ modulo w and one of three situations, with I₁ := [0, 1/10]:

- (a) ψ_{k₀} ≠ 0 and the set (I₁ − ω₁) ∩ [0, 1 − τ₀) has measure ≥ 1/20;
- (b) ψ_{k₀} ≠ 0 and the set (I₁ − ω₂) ∩ [1 − τ₀, 1) has measure ≥ 1/20;
- (z) ψ_{k₀} = 0 (then the arc I₁ − ω₁, cut at the point 0, has a piece of length ≥ 1/20).

The least measure over all classes is **41/810 > 1/20** (h = 9; it is 1/10 for h = 2 and h = 3); the situation chosen
is (a) in 9,573 classes, (b) in 5,832 and (z) in 2,251 [`t6.out`, part 2]. In each case the set contains an arc 𝔞 of
length ≥ 1/40 (a set of the form arc ∩ arc has at most two components).

**Proposition 6.** Let m = h·N ≥ 10¹², h ∈ {2, 3, 9}, x = Z + a·N a unit digit. Then
**J(x) < ⌈m/10⌉ and K(x) < ⌈m/10⌉**; more precisely the end ε has a square–cube collision at a cube position
|k| ≤ √(2m) + 3w + 1.

*Proof.* Suppose the end ε is ≥ E = ⌈m/10⌉, and use the windows 𝒲, 𝒜, I of Lemma B. Let k₀ and 𝔞 be given by the table
for the class of (h, a, Z, ε, N mod h³). Take k₀′ ≡ k₀ (mod w) in [2, w + 1] (ε = 1), resp. [−w, −1] (ε = −1), and walk
outwards: k_λ := k₀′ + ε·w·λ, λ = 0, 1, …, λ₁ := ⌈√(2m)/w⌉ + 1. Then |k_λ| ≤ √(2m) + 3w + 1 =: k_max ≤ min(E − 5, m/h² − 5),
so k_λ ∈ 𝒲 and Lemma U(3) applies; by Lemma U(5), τ₀, J, ω₁, ω₂ are the same for all k_λ.

*Sweeping.* By Lemma U(6), z′(k_λ) ≡ z′(k₀′) + q(ελ)/m. Put κ := w·k₀′ + C(w, 2) + 6ahZ + w/m. For ε = 1,
Z·q(λ) = w²C(λ, 2) + λκ with κ ≥ C(w, 2) − 6ah > 0: it increases from 0, by steps w²λ + κ ≤ w²(λ + 2), and it is
≥ w²C(λ, 2). For ε = −1, Z·q(−λ) = w²λ(λ + 1)/2 − λκ with −w² < κ < w²: it increases from 0, by steps
w²(λ + 1) − κ ∈ (0, w²(λ + 2)), and it is ≥ w²C(λ, 2). (The inequalities on κ: C(w, 2) = h²(2h² − 1), 6ah ≤ 6h(h − 1),
and w/2 + 6ah + 1 ≤ w²/2 for h ∈ {2, 3, 9}.) In both cases the points z′(k_λ), 0 ≤ λ ≤ λ₁, move round the circle in
one direction, by steps ≤ η := w²(λ₁ + 2)/m ≤ (w√(2m) + 4w²)/m, over a total length ≥ w²C(λ₁, 2)/m ≥ 1. Hence **every
arc of length ≥ η contains some z′(k_λ).**

*The collision.* Let 𝔞′ be 𝔞 shortened by (k_max + 12)/m at both ends; its length is ≥ 1/40 − 2(k_max + 12)/m ≥ η (ledger
line 14: m ≥ 10¹² is ample). Take λ with z′ := z′(k_λ) ∈ 𝔞′ and k = k_λ. In situation (a) use the lift t₊: z′ < 1 − τ₀ −
(k_max + 12)/m ≤ 1 − t₊ and z′ ≥ 12/m ≥ 1/b, so (i) and (ii) of Lemma A hold; and by Lemma U(4), R·j′₊/m ≡ z′ + ω₁ − δ ∈
[7/m, 1/10 − 7/m], interior to I. In situation (b) use t₋ = t₊ − 1: z′ ≥ 1 − τ₀ + (k_max + 12)/m ≥ 1 − t₊ = −t₋ and
z′ < 1 − 12/m, so (i), (ii) hold; and R·j′₋/m ≡ z′ + ω₂ − δ ∈ [7/m, 1/10 − 7/m]. In situation (z) use t₀ = σ(k): |t₀| ≤
(k_max + 5)/m ≤ z′ ≤ 1 − (k_max + 12)/m, so (i), (ii) hold; and R·j′₀/m ≡ z′ + ω₁ − δ ∈ [7/m, 1/10 − 7/m]. (The interior of I
contains (3/m, 1/10 − 4/m) at both ends, since (E − 4)/m ≥ 1/10 − 4/m.) By Lemma B(d) the address R·j′ is ≡ ρ (mod m) for
some ρ ∈ 𝒜, and by Lemma A, D(k) equals the square digit at that address; by Lemma B(b) it differs from it.
Contradiction. ∎
[Test: `t6` part 3, exact: for 800 real (m, x, ε) with m between 10¹² and 10²¹ of the four shapes (198 E1, 200 E2,
214 E3a, 188 E3b), the collision predicted by the table occurs (D(k) equals the square digit at the address, Lemma A
(i), (ii) hold, k and the address are inside the windows, |k| ≤ √(2m) + 3w + 2; largest |k|/√(2m) = 0.993). Part 4: the
same exact check once for **every** one of the 17,656 classes of the table (one base between 10¹³ and 10¹⁴ per class):
the predicted collision occurs in every class. `t5`: exact ends of the digits of 𝔈(m): at most 3.2·√m for m ≥ 10⁶.]

**Proof of Theorem S(b).** A unit digit with a long end lies in 𝔈(m) (Proposition 5′); the digits of 𝔈(m) are of the
form of Proposition 6, which says that they have no long end. ∎

### 9.5 The same two-dimensional step for non-unit digits: (S⁺)

**Lemma R′ (resultant, every g).** Let Q·X = g·m·A + τ, v₀ = (l₀, n₀), r₀ = r_Q(v₀). Then
**m | r₀·Q³·τ·(l₀³τ² + n₀³Q²g³).**

*Proof.* As Lemma R with R·X ≡ g·x: m | r₀Q²(l₀X + n₀g·x), Q(l₀X + n₀gx) ≡ a + c·x (mod m) with a = l₀τ, c = n₀Qg, so
m | r₀Q²(a + cx), hence m | r₀Q²(a³ + c³X), and after multiplication by Q, m | r₀Q²(Q·a³ + c³τ) = r₀Q³τ(l₀³τ² + n₀³Q²g³). ∎
[`t7_resultant.py`: 46,640 exact cases, all g, 0 failures.]

**Proposition 7.** Let g ≥ 2, m ≥ 10¹⁶, x with a long end and Q·X = g·m·A + τ as in (S), u = |τ|/g, and
t̄₀ := (1 − α₁u)₊/(2Q) + u/(2m) (α₁ = 1/10 − 0.001 − 9/m). **If g·t̄₀ ≤ 0.98, then u²/(Q²g) is the cube of a rational
c/e (in lowest terms), the small vectors for Q lie on the line ℤ·(e, −c), and r_Q((e, −c)) ≤ (N₀/(ce))²** with the N₀ of
the ledger (lines L6).

*Proof.* Repeat the proof of Proposition 3 with the trapezoids U = U_{(ι−β)g, βg}, P = U_{(t̄+γ)g + 2g/m, γg}, where
room := 1/g − t̄₀ ≥ 0.02/g, β = 0.01, ν = min(0.002, room/10), γ = min(0.04, 0.3·room), t̄ = t̄₀ + ν (so the support of P is
shorter than 1): G vanishes on the progression of Proposition 2; the zero mode is w(1 − p); μ′ := w(1 − p) −
√Q(d/m)^{1/4}B₁ − (√m/T₂)B₀ is > 0 in all 26 classes concerned (ledger L6: μ′ ≥ 0.0228); so small vectors exist, their line
ℤv₀ is not an axis, (L3) holds as written, |l₀n₀| ≤ N₀ := 0.5294/μ′ and r₀ ≤ (N₀/|l₀n₀|)². Then
r₀Q³|τ|(|l₀|³τ² + |n₀|³Q²g³) ≤ N₀³Q³|τ|(τ² + Q²g³) ≤ 6.6·10⁹ < m, so by Lemma R′, l₀³τ² + n₀³Q²g³ = 0, i.e.
(n₀/l₀)³ = −u²/(Q²g). ∎

**Proof of (S⁺).** Of the 36 classes allowed by (S) and Lemma G, 26 have g·t̄₀ ≤ 0.98 (ledger L6: the largest value is
0.914 for (9; 2; 54), then 0.832 for (8; 1; 64)); among these, u²/(Q²g) is a rational cube only for (2; 1; 8) (c/e = 2),
(2; 4; 4) (1/2), (4; 2; 16) (1), (8; 1; 64) (2), (9; 2; 54) (1). The other 21 are impossible by Proposition 7. The
remaining 10 classes have g·t̄₀ ≥ 1.05: (3; 1; 9), (4; 1; 8), (4; 1; 16), (5; 1; 25), (6; 1; 36), (7; 1; 49), (9; 1; 27),
(9; 1; 54), (9; 2; 27), (9; 3; 27); there the forbidden arc can cover the whole circle and the step says nothing. ∎

*What this is.* Proposition 7 is the bar-1/10 case of an **end-length law**: for a slow coset digit outside the
rational-cube classes, an end of length αm requires (g − α|τ|)/(2Q) ≥ 1 − o(1), i.e. **α ≤ (g − 2Q)/|τ| + o(1)**
(the square–cube part of the coset law: 1/9 for (3; 1; 9), 1/8 for (4; 1; 16), 1/12 for (4; 1; 24), 5/49 for (7; 1; 49)).
The cases α = 1/10 (here) and α = 3/40 (Theorem S′, §13.2) are proved, each with its ledger; the general statement with
o(1) is not written.

## 10. Ledger: every place where the size of m is used

Computed by `tests/ledger.py` (library `tests/ledger_lib.py`; output `tests/ledger.out`; an earlier run with the unit
threshold 10¹⁸ and the full pass 2 for g = 1 is kept as `tests/ledger_run1_MB1e18.out`), `tests/ledger6.py` (lines 15,
output `ledger6.out`), `tests/ledger_values.py` (the individual norms of the binding lines) and `tests/t6_sweep.py`
(line 14). `ledger.py` was run again after the library was parametrised by the bar for §13.2
(`ledger_rerun.out`, identical to `ledger.out`). Each series is a
partial sum of N = 200,000 non-negative terms plus the tail bound of §5, multiplied by 1 + 10⁻⁹. "Least m" is the
least threshold (bisection to 0.1 %) at which the stated rule of choice of the parameters verifies the inequality; by
the monotonicity remarks each inequality then holds for every larger m.

| # | where | inequality | parameters | least m | used at |
|---|---|---|---|---|---|
| 0a | Lemma B(c) | g ≤ 10 | m/(m/10 − 4) < 11 | 441 | all |
| 0b | Prop. 1 | τ ≠ 0: m > d·Q₁ | Q₁ = 60, d ≤ 27 | 1,621 | all |
| 0c | Lemma D(iii) | line not an axis: m ≥ Q²·max(d, g⁴/d) | Q ≤ 60, g ≤ 10 | 3.6·10⁶ | all |
| 0d | Lemma T | ⌈m/10⌉ > 7 | | 71 | (b) |
| **1** | **Prop. 1, g = 1** | **(L1): 1.187·10⁻³ > 1.126·10⁻³ at 2·10¹⁷** | a₀ = .035, β = .016, γ = .012, Q₁ = 60, κ = 300 | **1.72·10¹⁷** | **(b) binding** |
| **2** | **Prop. 1, g = 2** | **(L1): 2.373·10⁻³ > 1.930·10⁻³ at 10¹⁶** | same | **4.57·10¹⁵** | **(a) binding** |
| 3 | Prop. 1, g = 3 | (L1) | same | 4.94·10¹⁴ | (a) |
| 4 | Prop. 1, g = 4 (d ≤ 8) | (L1) | same | 1.91·10¹⁴ | (a) |
| 5 | Prop. 1, g = 5, …, 10 | (L1) | same | ≤ 3.28·10¹³ | (a) |
| 6 | Prop. 2, g = 2 | (L2) fails; worst case Q = 5, u = 2 | ρ = .0005, β = γ = .26S, ν = .03S | 1.35·10¹⁵ | (a) |
| **7** | **Prop. 2, g = 3** | **(L2) fails; worst case Q = 4, u = 3: 1.637·10⁻² > 1.087·10⁻² at 10¹⁶** | same | **2.46·10¹⁵** | **(a), binding for g ≥ 3** |
| 8 | Prop. 2, g = 4, …, 10 | (L2) fails; worst cases in `ledger.out` | same | ≤ 7.82·10¹³ | (a) |
| 9 | Prop. 2, g = 1 | (L2) fails outside the box and at (4, 4), (5, 5); worst case Q = 6, u = 1 | same | 1.36·10¹⁶ | (b) |
| 10 | Prop. 3 | μ′ ≥ 0.0447 > 0 in the 40 cases Q ≤ 5, \|τ\| ≤ 8 | β = .01, γ = .04, ν = .002 | < 10¹⁴ | (b) |
| 11 | Prop. 3 | resultant: m > N₀³Q³\|τ\|(τ² + Q²) | largest right side 2.39·10⁷ | 2.39·10⁷ | (b) |
| 12 | Prop. 4 | (L2) fails with π₋ = 0.0494 | β = γ = .01, ν = .002 | < 10¹³ | (b) |
| 13 | Prop. 5 | survivors r₀ | β = .006; γ = .04, .01, .01 | evaluated at 2·10¹⁷ | (b) |
| 14 | Prop. 6 | 1/40 ≥ ((w + 2)√(2m) + 4w² + 6w + 26)/m and √(2m) + 3w + 1 ≤ min(m/10, m/h²) − 5 | w = 2h², h ∈ {2, 3, 9} | 3.5·10⁵, 1.4·10⁶, 9.5·10⁷ | (b) |
| 15 | Prop. 7 | μ′ ≥ 0.0228 > 0 in the 26 classes with g·t̄₀ ≤ 0.98; resultant: m > N₀³Q³\|τ\|(τ² + Q²g³), largest right side 6.6·10⁹ | β = .01, ν ≤ .002, γ ≤ .04; series with 50,000 terms | evaluated at 10¹⁶ | (a), (S⁺) |
| 16 | Theorem S′ (§13.2), bar 3/40, g ≥ 2 | (L1) and (L2) with α = 3/40; worst cases: pass 2 at g = 2 (Q = 6, u = 2), g = 4 (the same), g = 3 (Q = 4, u = 6); pruning evaluated at 10²⁰ | a₀ = .026, β = .012, γ = .009, Q₁ = 80, κ = 400; pass 2 as above | 6.60·10¹⁹, 3.09·10¹⁸, 4.68·10¹⁷ | (c) |

**M₀ = 10¹⁶ for (a)** (maximum of lines 0, 2–8, 15: 4.57·10¹⁵, rounded up; for the classes g ≥ 3 alone the maximum is
2.46·10¹⁵) **and M₀ = 2·10¹⁷ for (b)** (maximum of lines 0, 1, 9–14: 1.72·10¹⁷, rounded up). For (c): 10²⁰ (line 16). Line 1 has a margin of
5 % at 2·10¹⁷ and no slack beyond the rigorous tail bounds: it is the line to re-derive first.

*Where the 1.72·10¹⁷ comes from* (`tests/ledger_values.out`). Line 1 is g(ι − β − a₀ − γ)·Λ₋ = 0.037·0.032070 =
1.1866·10⁻³ against m^{−1/4}·B₁ + (√m/T)·B₀ with U = U_{.084, .016} (w + S₀ = 1.6602, S_{1/2} = 5.4811), P = U_{.047, .012}
(1 − p + S₀ = 2.4489, S_{1/2} = 6.2585), so B₁ = 5.4811·2.4489 + 1.6602·6.2585 = 23.813 and B₀ = 3.986; the second
term is 1.8·10⁻⁷. (23.813/1.1866·10⁻³)⁴ = 1.62·10¹⁷ with N = 200,000 terms; the bisection, which uses 20,000 terms and
therefore larger tail bounds, reports 1.72·10¹⁷. For g ≥ 2 the left side gains the factor g and the norms shrink
(g = 2: B₁ = 16.226; g = 3: B₁ = 12.632), while d^{1/4} ≤ g^{3/8}: the threshold falls roughly like d/g⁶. Line 7 (g = 3,
Q = 4, u = 3, m = 10¹⁶): S = 0.012125, t̄ = 0.088239, U = U_{.290543, .009457}, P = U_{.274174, .009457}, B₁ = 39.258,
B₀ = 6.517, √4·(3/m)^{1/4}·B₁ + (√m/T₂)·B₀ = 1.0871·10⁻² against g(w − p) = 1.6369·10⁻².

## 11. Tests (all exact unless marked; outputs in `tests/`)

| test | what | result |
|---|---|---|
| `t1_address.py` → `t1.out` | [X5.1] digit forms from the definitions; Lemma A | 1,232,552 digits and 318,729 Lemma-A cases, 0 failures |
| `t2_arith.py` → `t2.out` | Lemma D (i)–(iii), progression identities, Lemma G, Lemma H, Lemma R, the shape of §9.3 | 23,402 + 46,175 + 1,896 (10,766 small vectors) + 11,736 + 17,604 + 2,462 + 417 + 4,892 + 1,081 checks, 0 failures |
| `t3_analytic.py` → `t3.out` (double precision) | Lemma C, trapezoid coefficients and norms, Lemma E, Lemma F | 0 violations; Lemma C's bound is attained (ratio 1.000000) |
| `t4_data.py` → `t4.out`, `t4b_classes.py` → `t4b.out` | the conclusion of Theorem S on all 80,025 ends ≥ ⌈m/10⌉ of the bases 1,001 ≤ b ≤ 10⁶ with 5 ∤ m; my J, K against the data; Lemma A inside real windows | no unit digit; all satisfy (S); 80,021 are in a class of (S⁺), the other 4 at m ≤ 1,964; my J, K = data on 150 sampled ends; 133 in-situ lifts, 0 violations |
| `t5_except.py` → `t5.out` | exact ends of the digits of 𝔈(m) and of 1, m − 1 | all m ≤ 20,000 with 3 \| m or 4 \| m (36,298 digits of 𝔈) and 607 random m up to 10¹¹: for m ≥ 10⁶ every end is ≤ 3.2·√m; 9 long ends, all at m < 1,000 (the data file has none for 1,000 ≤ m ≤ 10⁶ with 5 ∤ m) |
| `t6_sweep.py` → `t6.out` | Lemma U (part 1), the table of Proposition 6 (part 2), the predicted collisions (part 3) | 22,786 exact cases; 17,656 classes, least overlap 41/810; 800 predicted collisions at m from 10¹² to 10²¹, all present; part 4: every class checked once on a real base (17,656 exact collisions) |
| `t7_resultant.py` → `t7.out` | Lemma R′ | 46,640 exact cases, 0 failures |
| `ledger.py`, `ledger6.py`, `ledger_values.py`, `ledger_a075.py` | the ledger (and the bar 3/40) | all lines hold |
| `ledger_crosscheck.py` → `ledger_crosscheck.out` | line 1 by an independent evaluation (10⁶ terms, no tail) | the series lie below the ledger's bounds and within the tail of them: S_{1/2}(U) ∈ [5.437, 5.481], S_{1/2}(P) ∈ [6.200, 6.258] |

Adversarial moduli used in t1, t2, t7: highly composite (720, 840, 1260, 2520, 5040, 55440, 720720), prime powers
(2¹⁰, 2¹², 2²⁰, 3⁶, 3⁹, 3¹², 5⁶, 7⁵), many small prime factors (2310, 30030, 510510, 2⁶·3⁴·5·7), m = d·P
(4·1009, 9·1013, 8·997, 3·2003, 4·250007, 7·100003, 27·10007, 12·100003, 36·10007), the rows 2·3^e, 4·3^e, 9·2^i, and
random m up to 10¹³.

**Which hypotheses hold below M₀.** The data (m ≤ 10⁶, 5 ∤ m) are far below both thresholds, so they test the *statement*,
not the ledger: Lemmas A, B, C, D, E, F, G, H, R, R′, T, U hold for every m and are tested as such, and Proposition 6
needs only m ≥ 10⁸; what fails below M₀ is the size of the off-line error in (L1)–(L3), i.e. Propositions 1–5 and 7
have no content there. That every long end of the data with m ≥ 1,965 nevertheless lies in a class of (S⁺), and that no
unit digit has one above m = 1,000, is evidence that the true threshold is far lower, not a consequence of the theorem.
(Below 1,000 the statement is false: `t5` finds unit digits of 𝔈(m) with a long end at m = 204, 234, 270.)

## 12. What fails and why; what is not proved

Nothing in the statement of Theorem S is left unproved, and no step of the sketch that I used turned out to be false
(the square-address lemma, the determinant, the projection, the first pass); the parts I did not use (its second-pass
ledger and its unit-digit part) I did not check, so I cannot say whether they fail. What did not survive from the
sketch, what the proof does not give, and where it is weakest:

1. **The sketch's unit-digit part (its C.1–C.2) was not audited and is not used.** Its C.1 bounds the denominator of the
   exceptional direction by 40,000 and its C.2 then needs conditional equidistribution on residue classes modulo
   h ≤ 160,000 (its (57)) and a chain of case distinctions that the model itself flagged. Here Proposition 3 gives
   |l₀n₀| ≤ 11 and r₀ ≤ 140 at once, Proposition 5 gives r₀ ≤ 4, the arithmetic of §9.3 leaves ≤ 18 explicit digits, and
   Proposition 6 removes them by a deterministic sweep (no equidistribution) and a finite table. *Why Fourier
   averaging cannot remove 𝔈(m):* for those digits the orbit (z′, V) lies on boundedly many translates of the diagonal
   and the pair (address arc, forbidden arc) could be nested for every k; whether it is depends on the **phases**
   ω₁, ω₂, τ₀ of each residue class, which an average does not read. The table is where they are read.
2. **For unit digits the law 2Q + |τ| ≤ 10 is not what pass 2 proves at 2·10¹⁷**: the 18 pairs with Q ≤ 5, |τ| ≤ 8,
   2Q + |τ| ≥ 11, Q ≠ |τ| are out of its reach there (the worst, (5, 1), needs 4.5·10¹⁸ and (4, 3) needs 7.4·10¹⁷:
   `tests/ledger_run1_MB1e18.out`). They are removed by Proposition 3 instead (none is a cube pair). Nothing is lost.
3. **The sketch's turn-2 ledger for the second pass (its A.7, corrected three times in the answer) was not audited as
   written**; I did not use its rows. Its difficulty (the row 5 ≤ Q ≤ 9 at |τ| = g) disappears with Lemma G: for g ≥ 2,
   |τ| ≥ 2g, and the hardest case is then Q = 4, |τ| = 3g (g ∈ {3, 9}), ledger line 7.
4. **A computation is part of the proof**: the table of Proposition 6 (17,656 classes, exact rational arithmetic, a few
   minutes; `t6` part 4 re-checks every class once on a real base by exact digits) and the evaluation of the series of
   §5 in the ledger (double precision, non-negative terms, rigorous tails). Neither is a search whose completeness
   matters beyond the enumeration of the residue classes.
5. **Almost nothing is proved about the size of the ends inside (S⁺)** (the m/8 and m/9 coset laws, the sketch's Lemmas
   5–6): only the pruning of Proposition 7. **Below the bar ⌈m/10⌉** there is only Theorem S′ (§13.2: the bar 3m/40,
   non-unit digits, m ≥ 10²⁰, derived late and to be checked after Theorem S); **unit digits at the bar 3m/40 are not
   treated**. The method extends to any fixed bar α at the price of a new ledger and, for unit digits, of a new table.
6. **The thresholds are not optimal.** The binding lines are m^{−1/4} estimates. Three unused improvements, in order of
   cost: (i) the axis modes (l = 0 or n = 0) have denominators ≥ m/(g²Q²|n|), resp. m/(dQ²|l|) (Lemma D(ii)) and could be
   taken out of B₁: at line 1 this replaces B₁ = 23.81 by 18.06 and would lower that threshold by a factor 3;
   (ii) keeping (l² + n²)^{1/4} instead of |l|^{1/2} + |n|^{1/2}; (iii) the m^{−1/2} off-line bound that retains the
   denominator of the exceptional direction (the sketch's last remark). I derived a ledger for none of them.
7. **Below the thresholds the theorem says nothing**, and the theorem does not use 5 ∤ m or m ≢ 2 (mod 4); it makes no
   claim that the classes of the table in §0 are non-empty.

## 13. What this gives for conjecture 12

### 13.1 What is proved

By [C12], a nice two-run number [a]^u[c]^v has u ≤ K(a), v ≤ J(c), u + v = L > m/5, so K(a) ≥ ⌈m/10⌉ or J(c) ≥ ⌈m/10⌉.
For m ≥ 2·10¹⁷ with 5 ∤ m and m ≢ 2 (mod 4), Theorem S says: **the digit with the longer end is a slow coset digit in
one of the 11 classes of (S⁺)** (g ∈ {3, 4, 7, 8, 9}), whatever the factorisation of m; every other digit, in particular
every unit digit, has both ends < ⌈m/10⌉. Consequently, if a is not in (S⁺) then v ≥ L − ⌈m/10⌉ + 1 > m/10 and c is in
(S⁺) (and symmetrically). This removes, at a polynomial size and for every factorisation, the obstruction "divisors of
m and the inversion of τ modulo m/D" that every row proof had to treat by hand. It does not settle the conjecture.

### 13.2 The bar: Theorem S′ at 3m/40 for non-unit digits

The argument has no preferred bar. At a bar α (ends ≥ ⌈αm⌉, 0 < α < 1/5) Lemmas A–H, R′ do not change, and
Propositions 1, 2, 7 hold word for word with **ι = α − 5/m, α₁ = α − 2ρ − 9/m, T = ⌊(E − 5)/2⌋ ≥ αm/2 − 3, E = ⌈αm⌉**
(these are the only places where 1/10 enters: the length of the address arc, the length of the cube window, and the
drift of the grid over it; Lemma B gives g ≤ m/(E − 4)). The conclusion of pass 2 becomes **2Q + |τ|/g ≤ ⌊1/α⌋** (every
integer pair with 2Q + u > 1/α has to be excluded; the room of the hardest case is (n·α − 1)/(2Q) with n the least
integer above 1/α). What changes is the ledger.

**The bar that the pair problem needs is 3m/40**: the shorter end of an end-passing pair is ≥ L − (the longest end),
and the longest end is m/8 + O(1) in the data (the director's exact computation `exp1/RESULT.md` finds the shorter end
≥ 0.075·m for every m ≥ 10⁵). I ran the ledger of passes 1, 2 and of the pruning at α = 3/40 for non-unit digits
(`tests/ledger_a075.py` → `ledger_a075.out`: the same code as `ledger.py`, `ledger6.py` with ALPHA = 0.075; Q₁ = 80,
κ = 400, a₀ = 0.026, β = 0.012, γ = 0.009 in pass 1; the same rule in pass 2; 579 cases):

> **Theorem S′ (bar 3m/40, non-unit digits).** Let m ≥ **10²⁰**, g = gcd(x², m) ≥ 2 and J(x) ≥ ⌈3m/40⌉ or
> K(x) ≥ ⌈3m/40⌉. Then g ≤ 12 and Q·x³ = g·m·A + τ with gcd(Q, A) = 1, τ ≠ 0, **2Q + |τ|/g ≤ 13**; moreover the class
> (g; Q; |τ|) is one of the following 25 (a star marks the rational-cube classes):
> g = 2: (1; 8)\*, (2; 16)\*, (4; 4)\*; g = 3: (1; 9), (1; 27)\*; g = 4: (1; 8)\*, (1; 16), (1; 24), (2; 16)\*, (3; 24)\*;
> g = 5: (1; 25); g = 6: (1; 36); g = 7: (1; 49); g = 8: (1; 64)\*; g = 9: (1; 27)\*, (1; 54), (1; 81), (2; 27), (2; 54)\*,
> (3; 27); g = 10: (1; 100); g = 11: (1; 121); g = 12: (1; 72), (2; 72), (3; 72).
> If 5 ∤ m and m ≢ 2 (mod 4), the first statement (g ≤ 12, 2Q + |τ|/g ≤ 13) holds already from m ≥ 4·10¹⁸, and of the
> 25 classes 19 remain (g ∈ {3, 4, 7, 8, 9, 11, 12}).

*Proof.* Propositions 1, 2 and 7 at α = 3/40, with the ledger `ledger_a075.out`: pass 1 holds from 8.85·10¹⁶ (g = 2),
1.07·10¹⁶ (g = 3), 4.2·10¹⁵ (g = 4), less for g ≥ 5; pass 2 from 6.60·10¹⁹ (g = 2, worst case Q = 6, u = 2, where the room
is 0.004), 3.09·10¹⁸ (g = 4, the same case), 4.68·10¹⁷ (g = 3, Q = 4, u = 6), less for the other g; g = 13 needs u ≥ 13 and
is impossible. Of the 68 classes with 2Q + u ≤ 13 (rad(g) | u; 8 | u for g = 8), 43 have (g − α₁|τ|)/(2Q) ≤ 0.98 and
u²/(Q²g) not a rational cube and are excluded by Proposition 7 (evaluated at m = 10²⁰: μ′ > 0 and the resultant bound
below m in every case). At this bar Lemma B gives g ≤ 13, and Lemma G is used with d_max(11) = 11, d_max(12) = 24,
d_max(13) = 13. Two admissibility conditions are tight at g = 13 and hold: the trapezoid U = U_{(ι−β)g, βg} needs
ι·g = 13(3/40 − 5/m) < 1 (it is 0.975), and the lift of Proposition 1 needs a₀·g < 1 (it is 0.338). ∎

**Status of Theorem S′.** It was derived at the end of the session from the proof of Theorem S by changing the one
parameter; the three propositions were not re-written with α and the ledger at 3/40 was run once. A referee should
check Theorem S first and then confirm that 1/10 enters only where stated. The list agrees with the director's data:
the classes found in end-passing pairs, (4; 1; 8), (4; 1; 16), (4; 1; 24), (3; 1; 9), (9; 2; 27), are all in it, and
(4; 1; 24) is in it at the bar 3/40 and not at the bar 1/10, as Law A of §13.4 predicts (α ≤ 1/12).

**Unit digits at the bar 3m/40: not done.** The chain of §9 applies with a larger box (Q ≤ 6, |τ| ≤ 11); the cube pairs
are then (Q, Q) for Q ≤ 4 and (1, 8) ((4, 4) is allowed by pass 2 as soon as α ≤ 1/12, and (1, 8) has only 0.010 of
room in the refined projection); Proposition 5 has to be redone, 𝔈 becomes larger (h | 16·r₀ for Q = 4) and
Proposition 6 needs its table for the new h. The director's computation finds unit digits in end-passing pairs only
for m ≤ 1,432. So at the bar 3m/40 the classification is proved for non-unit digits only.

### 13.3 Why pairs survive, and what the exact computation says

*Pairs of slow coset digits really pass the end test.* The report's conditional family (z = 70n + 25,
P = (z² + z + 1)/7 prime, m = 4P, a = 2z, c = m − 2: a³ ≡ 8, c³ ≡ −8 modulo 4m, both in class (4; 1; 8)) has
K(a) ≥ m/10, J(c) ≥ m/10 and K(a) + J(c) ≥ L; only the collision *between* the two ends (the high cube digit 14(z − 1)
of a is a low square digit of c) excludes the pair. So no theorem "long ends do not pair" is true.

*The director's exact computation* (`exp1/RESULT.md`, every end-passing ordered pair for 1,001 ≤ m ≤ 10⁶; not my
work, quoted from the director's message): 28,301 pairs in 16,053 bases, **all at m = G·P with P the largest prime
factor and G ∈ {3, 4, 6, 8, 9}**; above m = 31,622 both digits lie in the classes (4; 1; 8), (4; 1; 16), (4; 1; 24)
(G = 4, 8), (3; 1; 9) (G = 3, 6), (9; 2; 27) (G = 9); every split is excluded by a collision between a forced high
digit of a and a forced low digit of c at depth ≤ 17·√m; the consultation's gap test (its Lemma 7) never fires above
m = 1,432 and its "+2" variant fails at 102 splits. These classes are classes of (S⁺), except (4; 1; 24), which is the
shorter digit and lives below the bar 1/10 (§13.2).

### 13.4 Two end-length laws, and why a composite m/g shortens the ends

Theorem S uses **only square–cube collisions**, and that is why it is blind to the factorisation of m: it can say
which digits may have long ends, never that a composite cofactor shortens them. Two laws are involved.

**Law A (square–cube; from the machinery of Theorem S).** For a slow coset digit of class (g; Q; τ) outside the
rational-cube classes, an end of length αm needs **α ≤ (g − 2Q)/|τ| + o(1)**, independently of the factorisation.
Proved at α = 1/10 (Proposition 7) and at α = 3/40 (Theorem S′); for general α it is the same proof with a ledger
depending on α. It gives 1/9
for (3; 1; 9), 1/8 for (4; 1; 16), 1/12 for (4; 1; 24), 5/49 for (7; 1; 49). It says nothing for the rational-cube
classes with (g − α|τ|)/(2Q) ≥ 1, in particular for (4; 1; 8) (x = m − 2 and the cube roots of ±8), where the truth
m/8 + O(1) comes from cube–cube collisions.

**Law B (cube–cube; the reflection wall with a divisor).** Input, **not re-proved here**: the reflection wall in its
general-divisor form [W-D] (stated as proved in the consultation prompt §2.3; `PUSH24/XII14` Lemma W is the case
m/D prime; the liaison's test e3 found it never violated on the 80,025 long ends): *if q·X = m·ζ + τ, D | m, q·D ≥ 4,
6|τ|q·D² ≤ m, and the integers c with τ(2c − 1) + 2ζ ≡ 0 (mod m/D) form a progression of step σ, then both ends are
≤ σ + 4qD + 5.* For a digit of (S) take q = Q, ζ = g·A, τ = ±g·u: the centre congruence is ±u(2c − 1) + 2A ≡ 0 modulo
**m_D := (m/D)/gcd(g, m/D)**; it is solvable iff gcd(2u, m_D) | 2A ∓ u, and then σ = m_D/gcd(2u, m_D). So

> **E(x) ≤ min over the divisors D of m with Q·D ≥ 4, 6|τ|Q·D² ≤ m and a solvable centre congruence of
> m_D/gcd(2u, m_D) + 4Q·D + 5.**

*This is the mechanism by which a composite cofactor shortens the ends:* on each residue class of k the cube digits of
a slow coset digit are an exact quadratic in k with leading coefficient τ/Q, and D(k) = D(k′) as soon as
(k − k′)·(τ(k + k′ − 1) + 2ζ) ≡ 0 (mod m) away from a digit boundary; a factorisation m = D·(m/D) splits this congruence
into k ≡ k′ (mod Q·D) and a centre condition modulo m/D, and the centres are then only m_D apart. When m/g is prime the
only splittings have D | G, and the walls are ≥ m/9 apart (m/4 for g = 4, improved to m/8 by half-integral centres);
every further prime factor of the cofactor brings the walls closer by that factor.

*What Theorem S and Law B give together* (conditional on [W-D] only). Let m ≥ 2·10¹⁷, 5 ∤ m, m ≢ 2 (mod 4), and let x
have a long end; x is in a class of (S⁺), so |τ|Q ≤ 108 and the primes of g and 2u are in {2, 3, 7}. Write m = G·H with
G the 7-smooth part of m. (i) If 11 ≤ G ≤ √(m/648), take D = G: m_D = H is prime to g and 2u, and both ends are
≤ m/G + 16G + 5 < m/10. (ii) If G ≤ 10 and H has a prime factor p ≤ √(m/648)/G, take D = G·p: both ends are
≤ m/(Gp) + 16Gp + 5 < m/10. So a long end forces one of:

 (1) **m = G·P**, P prime, G ∈ {3, 4, 7, 8, 9} (g | G; G ∈ {2, 5, 6, 10} are excluded by the two congruences);
 (2) **m = G·P₁·P₂**, G as in (1), P₁ ≤ P₂ primes with P₁ > √m/255 (a balanced semiprime cofactor; three prime factors
 above √m/255 would exceed m);
 (3) **G > √(m/648)** (the 7-smooth part of m is larger than about √m/25: "heavy-smooth" bases, to which the rows 2^e,
 3^e, 4·3^j, 9·2^i belong).

### 13.5 The statement the data suggest, and what remains unproved for it

> **Conjecture L (long ends).** There is M₁ such that for m ≥ M₁ with 5 ∤ m and m ≢ 2 (mod 4): if some digit has an
> end ≥ ⌈m/10⌉, then m = G·P with P prime and G ∈ {3, 4, 8, 9}, or m = 2^i·3^j.
> **Conjecture P (pairs).** For such m, an end-passing pair (K(a) + J(c) ≥ L) exists only if m = G·P with P prime and
> G ∈ {3, 4, 8, 9}. (Without the two congruences: G ∈ {3, 4, 6, 8, 9}.)

Conjecture P follows from Conjecture L for the bases m ≠ 2^i·3^j, because the longer end of an end-passing pair is
≥ ⌈m/10⌉: the bar 1/10 is enough for this statement, the bar 3/40 is needed only to describe the second digit. In the
bases 1,001 ≤ b ≤ 10⁶ with 5 ∤ m (the coverage of the data file) both hold exactly (the report's e1 for L: 37,093 bases with a long end, all G·P with
G ∈ {3, 4, 6, 8, 9} or 2^i·3^j, 24 bases; the director's computation for P). For the five cofactors the conjecture 12
itself is settled above explicit prime thresholds by the earlier theorems (the director's statement; I did not
re-read them).

What is proved towards Conjecture L: Theorem S (the digit is in (S⁺)). What remains, in order:

1. **[W-D] itself**, in the general-divisor form: a proof to be written (I expect the proof of `XII14` Lemma W to go
   through with m/D in place of the prime, the centres being a progression of step σ by the solvability condition; I
   did not check it).
2. **Case (2), the balanced semiprime cofactor**: the hypothesis 6|τ|Q·D² ≤ m fails for D = G·P₁ with P₁ of size √m,
   and the two-pair argument of the wall (the phase ρ = (3/2)·qD²τ/m must stay below 1/4) no longer applies. A
   mechanism that should replace it: the pairs (c − i·QD, c + i·QD), i = 1, 2, 3, have digit cells that can separate
   them only if their midpoint phases φ₀ + θ·i², θ = Q·D²·τ/(2m) mod 1/2, are all within about 3D|τ|/m of an integer,
   which forces ‖2θ‖ ≲ 8·D|τ|/m (second difference), i.e. Q·τ·D ≡ j (mod m/D) with |j| ≲ 8|τ|: an explicit arithmetic exception instead of
   a size condition. This is a suggestion, not a lemma; the data (no long end at any m = G·P₁·P₂ ≤ 10⁶, although many of
   those violate 6|τ|Q·D² ≤ m for every usable D: for g = 4, |τ| = 8 and D = P₁ the hypothesis reads 12·P₁ ≤ P₂) say that
   some such statement is true.
3. **Case (3), heavy-smooth m**: to make m_D prime to 2u one has to put the whole {2, 3, 7}-part of m into D, which is
   then too large; with a smaller D the centre congruence has the solvability condition gcd(2u, m_D) | 2A ∓ u, a
   condition on the digit (the parity and 3-adic class of A), and when it fails there is no wall from that D. This is
   exactly what the row proofs fought (τ = ±27 at 3 | m; the half shift). Theorem S reduces it to Q ≤ 3, |τ| ≤ 64, but
   does not remove it; the 24 bases 2^i·3^j with a long end show that the exception is real.
4. **Case (1) with G = 7** (class (7; 1; 49)): Law A allows ends up to (5/49)·m > m/10 and Law B gives only m/7; no
   long end occurs in the data. Open (the cofactor 7 is also open in `XII14`).
5. For Conjecture P beyond Conjecture L: nothing (see above), but to *use* it, i.e. to exclude the pairs at m = G·P,
   one needs the cross-end collision theorems for the classes of §13.3 (existing for prime cofactors: F–F, M2, M3,
   MixGF), the bar 3/40 for the second digit, and no computation reaches the window 1.6·10⁷ < m < 2·10¹⁷.

## 14. Where a referee should attack first

1. **Line 1 of the ledger** (5 % margin): the evaluation of B₁ for the two trapezoids, the lower bound Λ₋ of Lemma
   F(ii) (block argument), and the claim that the off-line bound is uniform in the linear phase introduced by the lift
   (Lemma F(i): the coefficients a₀sinc²(a₀(j − λ)) are non-negative with sum 1 for every real λ).
2. **Lemma A**, the only place where digits enter: the two boundary zones (the wrap [z ≥ 1 − s/b] against
   ⌊z + s/m⌋, and the missing digit value m − s, resp. s), both inside ‖z′‖ < 1/b.
3. **Lemma D(i) with Q > 1** (one factor Q², not Q⁴) and the claim that the on-line modes in Proposition 3 have
   denominator exactly r₀/gcd(j, r₀).
4. **Proposition 3 → Step 2**: that the line of small vectors is the same object in Propositions 3, 4 and 5 (it depends
   on x, m and Q only, not on the test functions).
5. **The window bookkeeping** (Lemma B: the index sets 𝒲, 𝒜 and the constants 5/m, 9/m in ι and α₁).
6. The arithmetic of Proposition 5′ (the three cases Q = 1, 2, 3).
7. **Proposition 6**: Lemma U(3)–(5) (that τ₀, J, ω₁, ω₂ depend only on N mod h³ and k mod 2h²), the three situations
   of the table and the margins (12/m, 5/m, k_max/m), and the sweep (monotone, steps ≤ η, total length ≥ 1). The table
   itself should be recomputed independently.

## Revision of 2026-12-16 after two readings

Applied about 04:07 UTC by a reviser, after `READING-A.md` (A) and `READING-B.md` (B). No statement and no threshold of
Theorem S (a), (b) or S′ changed. Checks: `rev1216/verify.py` → `rev1216/verify.out` (exact arithmetic, eventeo).
The ledger was re-run on eventeo after the revision (`rev1216/ledger.out`, `rev1216/ledger6.out`): both identical to
`tests/ledger.out`, `tests/ledger6.out` byte for byte. (`ledger.py` prints the cruder line-0c bound Q₁²·g⁴ = 3.6·10⁷;
it is still a valid bound, so the script was left unchanged.)

1. §9.2 Prop. 3 (statement and proof): N₀ ≤ 11.83 → 11.835 (twice). A, slip 1. Least μ′ over the 40 cases is
   0.044732 at (1, 1) with the ledger's own code, N = 200,000; 0.5294/0.044732 = 11.8349. |l₀n₀| ≤ 11 unchanged.
2. §12 item 1: r₀ ≤ 139 → r₀ ≤ 140 (the same slip: N₀² = 140.06). A, slip 1 (consequence). Same check.
3. §10 ledger line 0c: 3.6·10⁷ → 3.6·10⁶. A, slip 2. g | d gives g⁴/d ≤ g³ ≤ 1000, d ≤ 27; exact maximum of
   Q₁²·max(d, g⁴/d) over g ≤ 10, g | d ≤ d_max(g) is 3,600,000 (`verify.out`).
4. §8 Prop. 2: added the sentence that any t̄′ ≥ t̄ satisfying the conditions may be used, and that the ledger takes
   one trapezoid per range of (Q, u) with t̄′ at the worst end. A, slip 4. Checked against the proof (t̄ enters only
   via |t(v)| ≤ g·t̄ and the plateau of P) and against `ledger_lib.pass2` (t̄′ from Q_lo, u_lo, u_hi).
5. §8 Lemma G: added d_max(11) = 11, d_max(12) = 24, d_max(13) = 13 and their proof (one sentence). B, change for (c).
   Direct enumeration of every digit with gcd(x², m) = g, m = g·k ≤ 600g: d values {11}, {12, 24}, {13}; and
   g·rad(g) | τ for Q ≤ 5 in 1,830,845 cases, 0 failures.
6. §13.2 proof of Theorem S′: added g ≤ 13, the use of d_max(11..13), and the two conditions tight at g = 13:
   ι·g = 13(3/40 − 5/m) = 0.975 < 1 (trapezoid U) and a₀·g = 0.026·13 = 0.338 < 1 (lift). B, change for (c).
   Recomputed exactly at m = 10²⁰ (`verify.out`).
7. Coverage of the data file `XII11/data/elines_1001_1e6.txt`: "bases ≤ 10⁶" → "bases 1,001 ≤ b ≤ 10⁶ with 5 ∤ m"
   in §0 (the six classes), §11 rows t4 and t5, the §11 paragraph "Which hypotheses hold below M₀" ("m ≤ 10⁶, 5 ∤ m")
   and §13.5 ("bases 1,001 ≤ b ≤ 10⁶ with 5 ∤ m (the coverage of the data file)"). B, slip 1. Checked:
   `XII6/bridge.c` `do_base` returns at once for b ≡ 1 (mod 5); the file has 80,025 lines, 0 with b ≡ 1 (mod 5),
   b from 1,005 to 999,957; e1 of §13.5 is from this file (`ADVISOR/2026-12-16-c12uniform.md` line 38).
8. §9.5 proof of (S⁺): 0.922 → 0.914 for (9; 2; 54), 0.848 → 0.832 for (8; 1; 64) (these are g·t̄₀; the old values
   were g·(t̄₀ + ν)). B, slip 2. Exact: 0.9135…, 0.8320; the next is 0.8120 (4; 1; 24); the least value of the other
   group is 1.0545, so the cut 0.98 and the ≥ 1.05 group are unchanged.

Not applied:

- A, slip 3 (§0: r₀ ≤ 189 → 188 for (9; 2; 54)). The proof's own ledger (line 15, 50,000 terms) gives
  (N₀/|l₀n₀|)² = 189.1 (`tests/ledger6.out`, re-run identical); 188.95 is the referee's sharper evaluation with
  2·10⁶ terms (with 200,000 terms the ledger prints 189.0: `rev1216/ledger6_N200k.out`). r₀ ≤ 189 is what the stated
  ledger supports and is true; A calls it "weaker but true".
- B, slip 3 (§10 line 15: "largest right side 6.6·10⁹" is "a uniform over-estimate; per class ≤ 3.4·10⁷"). The
  6.55·10⁹ is the per-class bound of the cube class (9; 2; 54) (`tests/ledger6.out`); Proposition 7 needs the
  resultant there too (it puts the small vectors on ℤ(1, −1)). 3.4·10⁷ is the largest over the 21 excluded classes
  only ((4; 2; 8)). The text is correct as written.
