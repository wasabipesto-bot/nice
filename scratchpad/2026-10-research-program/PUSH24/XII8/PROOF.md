# XII-8: the middle theorem for m = G·M, M prime (2026-12-14, 05:44–06:55 UTC)

*Independently checked 2026-12-14 (`CHECK.md`: no error; both computations reproduced in full by separate code). This file differs from the checked version `PROOF-v1.md` only in Lemma 8, where an unproved and unused monotonicity claim was removed (2026-12-14 07:20 UTC).*

*Second independent check 2026-12-14 (`CHECK-B.md`, by a referee who wrote its findings before reading the first report): no error; same theorem. To be read into the text below: (G1) the resonance table (`restab.c`) and the grid bound (`thresh.py`) are computed in double precision without certified error bounds; the smallest margins are about 10⁻⁶ (Φ = 0.499999 at M = 343,547) and 3·10⁻⁵ (Lemma 8), far above rounding error for sums of this length, but the text does not say so; (S1) Lemma 5 needs the hypothesis θm > 5; (S2) §6: the orientation is fixed by the split, not chosen; (S4) primes with no generic pair still count in "largest prime with Φ ≥ ½". Note added 2026-12-14 17:30 UTC.*

*Third reading 2026-12-15 (`CHECK-C.md`, 03:16 UTC note): proved as stated, no new gap. One new slip: in Lemma 7's last
line, "M ∤ X because … M ∤ 10a" needs M > 5 (Lemma 6 assumes only M > 3; at M = 5, M | X for every pair a + c = m).
Read M > 5 into Lemma 7; harmless, since every threshold used is far above 5. The third reading also finds that
Theorem 2 holds for any cofactor G ≥ 1 and does not need M ∤ G (a correction to the two earlier reports, not to
this text).*

Everything below is proved here line by line, except the inputs marked **[X5.n]** (Lemma n of
`PUSH24/XII5/PROOF.md`; the exact statements and the hypotheses I checked are in §3) and **[M2]** (Theorem M2 of
`PUSH24/XII2/PROOF2.md`, used only to name what is left out in Theorem 3(c)). Two finite computations are part of
Theorem 3: the resonance table (`restab.c`, §6) and the supremum for the family a + c = m (`thresh.py`, §7).
Every lemma has a test in `check.py` (part letters in brackets; output `check.out`). Nothing is in Lean. (When
this was written nothing here had had an independent check; one followed, see the note at the top.)

## 0. Setting and results

b ≥ 8 is the base, m = b − 1, L = ⌈b/5⌉, e(z) = exp(2πiz), ‖z‖ the distance from z to ℤ. A two-run word is
n = [a]^u [c]^v (u, v ≥ 1, u + v = L, 1 ≤ a ≤ m, 0 ≤ c ≤ m, a ≠ c), so **m·n = a·b^L + (c − a)·b^v − c**. Positions of
digits are counted from 0 at the low end. w = min(u, v), W = max(u, v) = L − w.
f(z) = sinc²(2z)/(1 − 4z²), F = f̂ (F(t) = (2 − |t| + sin(π|t|)/π)/4 on |t| ≤ 2, 0 outside) is the minorant pair of
[X5.3]; D_T(z) = (sin πTz/(T sin πz))² = Σ_{|κ|<T} w_T(κ)e(κz), w_T(κ) = (T − |κ|)/T².

Throughout **m = G·M with M prime** (G is the cofactor; in the data G ∈ {3, 4, 6, 8, 9}, `stats1.out`).

**The designated segments.** With L = u + v, the following intervals of positions of n³ have length w and lie
between two consecutive exponents of the expansion of m³n³ (Lemma 3); the integer X is the "cube" of the segment:

| split | segment [lo, lo + w) | X |
|---|---|---|
| u ≥ v | [v, 2v) | X₁ = 3ac² − 2c³ |
| u ≥ v | [L + v, L + 2v) | X₅ = a³ + 3ac² − 6a²c |
| u ≥ v | [2L, 2L + v) | X₇ = 3a²c − 2a³ |
| u < v | [v, L) | X₁ |
| u < v | [2v, L + v) | X₃ = c³ − 6ac² + 3a²c |
| u < v | [L + 2v, 2L + v) | X₇ |

**The windows.** T₁ = ⌊(w − 3)/2⌋, T₂ = ⌊(W − 3)/2⌋, n₂ = ⌈T₂/2⌉ (w ≥ 5).
Cube window 𝒬 = {lo + 4, …, lo + 2T₁ + 2} (2T₁ − 1 positions of n³ inside a designated segment).
Square window 𝒫 = {L + v + 3, …, L + v + 2T₂ + 1} if u ≥ v (inside the top run of n², the digits forced by a),
𝒫 = {3, …, 2T₂ + 1} if u < v (inside the low run, the digits forced by c).

**Theorem 2 (certificate for the middle).** Let m = G·M, M prime, and suppose G divides a³, a²c, ac², c³. Let
[lo, lo + w) be a designated segment with cube X, M ∤ X, T₁ ≤ M, d = gcd(X, m); suppose m ∤ a² (if u ≥ v), m ∤ c² (if
u < v). If the digits of n² at the positions of 𝒫 are pairwise distinct and none of them equals a digit of n³ at a
position of 𝒬, then

  ½ ≤ Φ := 2·Σ_{j=1}^{2G−1} F(jM/b)·D_{T₁}(jX/(Gm)) + (√(m/d)/T₁)·(b/n₂ − ½) + 3π²/(4b³).

So Φ < ½ exhibits a repeated digit value among the digits of n² and n³: n is not nice. (The proof uses nothing
about 𝒫 and 𝒬 except that they are windows of 2T₂ − 1 and 2T₁ − 1 consecutive positions inside the square run and
the cube segment, at least 3, resp. 4, above the last exponent below them; the statement holds for any such
windows, with T₁ ≤ M.)

**The classes** 𝒦_G(m) (the pair types of the enumeration to 10⁶; `stats0.out`, `stats1.out`):

| G | g = gcd(x², m) | condition | τ |
|---|---|---|---|
| 3 | 3 | x³ ≡ τ (mod 3m) | ±9 |
| 8 | 4 | x³ ≡ τ (mod 4m) | ±8, ±24 |
| 9 | 9 | 2x³ ≡ τ (mod 9m) | ±27 |
| 4 | 4 | x³ ≡ τ (mod 4m) | ±8, ±16, ±24, ±32 |

(G = 4 is carried along for completeness only: there v₂(m) = 2 and both digits are even, so Lemma 5 of
`PUSH24/XII2/PROOF.md` already excludes a nice word.)

**Theorem 3 (middle theorem).** Let G ∈ {3, 8, 9, 4}, m = G·M with M prime, let a ≠ c be digits of 𝒦_G(m), and let
(u, v) be a split, u + v = L, w = min(u, v).

(a) *Generic pairs.* If a + c ≠ m, w ≥ 7m/100 and

  M > 343,543 (G = 3), M > 48,313 (G = 8), M > 38,183 (G = 9), M > 193,247 (G = 4),

then two square digits of the longer end coincide, or a square digit of the longer end (window 𝒫) equals a digit
of a designated middle cube segment (window 𝒬). So n = [a]^u [c]^v is not nice.

(b) *The family a + c = m* (then τ_c = −τ_a). The same conclusion holds if
- G = 3, w ≥ 7m/100, m ≥ 1,101,000;
- G = 8, τ_a = ±24, w ≥ 7m/100, m ≥ 447,000;
- G = 9, w ≥ 0.0885·m, m ≥ 949,000 (so M ≥ 105,445);
- G = 4: w ≥ 7m/100 and m ≥ 1,922,000 (τ = ±8), 976,000 (±16), 802,000 (±24), 811,000 (±32).

(c) *Not covered:* G = 8, a + c = m, τ_a = ±8. Both digits are then in the family F(m) of [M2], which excludes a
nice word in every base. The certificate itself cannot decide this case (§7, Remark).

**Corollary 4 (what a nice word must look like).** Let m = G·M, M prime, and n = [a]^u [c]^v nice with a, c ∈ 𝒦_G(m).
- G = 9: m < 949,000. (No condition on the split: Lemma 2(c) gives W ≤ m/9 + 4, hence w ≥ 0.0885·m.)
- G = 3: m < 1,101,000, or W > L − 7m/100 (one run longer than 0.13·m).
- G = 8: m < 447,000, or W > L − 7m/100, or the pair is the one of (c) (impossible by [M2]).

The thresholds lie at or just above the computed range: every base ≤ 1,000,000 is closed by `PUSH24/XII6`, and
the bases b = 3M + 1 with 10⁶ ≤ 3M < 1,101,000 by the run of §8. What is and is not proved for the bases m = G·M
after this is in `NOTES.md` §2.

## 1. Digits away from the junctions

Let p ∈ {2, 3} and m^p n^p = Σ_e Z_e b^e (finitely many exponents e ≥ 0, integers Z_e; expand the p-th power of
a·b^L + (c − a)·b^v − c). Since a + |c − a| + c = 2·max(a, c) ≤ 2m, **Σ_e |Z_e| ≤ (2m)^p**. Explicitly

- p = 2: exponents 0, v, 2v, L, L + v, 2L with X_0 = c², X_v = −2c(c − a), X_{2v} = (c − a)², X_L = −2ac,
  X_{L+v} = 2a(c − a), X_{2L} = a²;
- p = 3: exponents 0, v, 2v, 3v, L, L + v, L + 2v, 2L, 2L + v, 3L with Y_0 = −c³, Y_v = 3c²(c − a),
  Y_{2v} = −3c(c − a)², Y_{3v} = (c − a)³, Y_L = 3ac², Y_{L+v} = −6ac(c − a), Y_{L+2v} = 3a(c − a)², Y_{2L} = −3a²c,
  Y_{2L+v} = 3a²(c − a), Y_{3L} = a³

(coefficients at coinciding exponents are added). Σ_e Z_e = (a + (c − a) − c)^p = 0.

**Lemma 1.** Let 0 ≤ k < pL, let e* be the largest exponent ≤ k, and

  ρ_k := (Σ_{e>k} Z_e·b^{e−k−1}) mod m^p ∈ [0, m^p).

If ρ_k ≠ 0 and k − e* ≥ p + 1, then the digit of n^p at position k is ⌊b·ρ_k/m^p⌋. Moreover

  ρ_k ≡ Σ_{e>k} Z_e·(1 + t_e·m + C(t_e, 2)·m²) (mod m^p), t_e = e − k − 1,

and ρ_k ≡ σ := Σ_{e>k} Z_e (mod m), so ρ_k ≠ 0 whenever m ∤ σ.

*Proof.* The digit is ⌊b·{n^p/b^{k+1}}⌋, and n^p/b^{k+1} = Σ_{e>k} Z_e b^{e−k−1}/m^p + E with
E = Σ_{e≤k} Z_e b^{e−k−1}/m^p, |E| ≤ (2m)^p·b^{−(k−e*)−1}/m^p ≤ 2^p·b^{−p−2}. The first sum is ≡ ρ_k/m^p (mod 1), and
ρ_k/m^p ∈ [m^{−p}, 1 − m^{−p}]. As b ≥ 8, b·|E| ≤ 2^p·b^{−p−1} < m^{−p} (4m² < b³, 8m³ < b⁴). So ρ_k/m^p + E ∈ (0, 1) is
the fractional part. b·ρ_k/m^p is not an integer (gcd(b, m) = 1 and 0 < ρ_k < m^p) and is a multiple of m^{−p}, so
its distance to ℤ is ≥ m^{−p} > b·|E|: adding b·E does not change the floor. The congruence is b^t = (1 + m)^t ≡
1 + tm + C(t, 2)m² (mod m³) for t ≥ 0. ∎
[A: 300 random words, every position with k − e* ≥ p + 1 and ρ_k ≠ 0 (18,350 digits): the form equals the digit of
the big integer; below the margin it fails 1,295 times, so the margin is needed. Part N: 7,420 witnesses inside the
designated windows of class words with b up to 3·10⁶, against the digits of an independent C recurrence.]

**Lemma 2 (a square segment is a lifted arithmetic progression).** Let k₁ ≤ k ≤ k₂ be positions of n² with the
same set {e > k} (so σ and S₁ := Σ_{e>k} e·X_e do not depend on k), k₁ − e* ≥ 3 and m ∤ σ. Write σ = σ₁m + B with
0 ≤ B < m (so B ≥ 1). Then
(a) ρ_k = N_k·m + B with N_k = (σ₁ + S₁ − (k + 1)σ) mod m, and the digit is y_k = N_k + [N_k + B ≥ m];
(b) with l_k := (N_k + B) mod m ∈ [0, m): **y_k ≡ −B + l_k (mod b)** and l_{k+1} ≡ l_k − B (mod m);
(c) y_{k+m/g′} = y_k for g′ = gcd(B, m) whenever both positions are in [k₁, k₂]. For the top run (k > L + v,
σ = a², B = a² mod m) and the low run (k < v, σ = −c²): a nice word has u ≤ m/gcd(a², m) + 4 and
v ≤ m/gcd(c², m) + 3.

*Proof.* (a) By Lemma 1, ρ_k ≡ σ + m(S₁ − (k + 1)σ) (mod m²), which is (σ₁ + S₁ − (k + 1)σ)·m + B; reduce the
first factor mod m. Then b·ρ_k/m² = (m + 1)(N m + B)/m² = N + (N + B)/m + B/m², and since 0 < B/m < 1 the
integer part is N + [N + B ≥ m]. (b) If N + B < m then l = N + B and y = N = l − B. If N + B ≥ m then l = N + B − m and
y = N + 1 = l − B + b. The recursion for l follows from that of N. (c) l has period m/g′ in k and y is determined by l
(0 ≤ y < b). Top run: positions L + v + 3 and L + v + 3 + m/g are both ≤ 2L − 2 (digits of n², because
n² ≥ b^{2L−2}) as soon as u ≥ m/g + 5; low run: positions 3 and 3 + m/g are < v as soon as v ≥ m/g + 4. ∎
[B: the forms (a), (b) on the square windows of 300 words; (c) on class words.]

**Lemma 3 (a cube segment is a quadratic phase; the resonant frequencies see a linear one).** Let k run through
positions of n³ with the same set {f > k}, k − e* ≥ 4, and put X := Σ_{f>k} Y_f, W₁ := Σ_{f>k} f·Y_f,
φ(k) := ρ_k/m³. Suppose m ∤ X. Then
(a) the digit of n³ at position k is ⌊b·φ(k)⌋, with 0 < φ(k) < 1;
(b) for every integer h: h·φ(k) ≡ (hX/m)·C(k, 2) + β_h·k + γ_h (mod 1) with real β_h, γ_h not depending on k;
(c) if m = G·M and G | Y_f for every f > k, then M·φ(k) ≡ X/(Gm²) + (W₁ − (k + 1)X)/(Gm) (mod 1); hence
e(jM·φ(k₀ + κ)) = e(jM·φ(k₀))·e(−jκX/(Gm)) for all integers j, κ (inside the segment);
(d) the six rows of the table in §0 are such segments (for every u, v ≥ 1), with the X given there.

*Proof.* (a) Lemma 1. (b), (c): by Lemma 1, ρ_k = R − νm³ with ν ∈ ℤ and
R = X + m·(W₁ − (k + 1)X) + m²·Q(k), Q(k) := Σ_{f>k} Y_f·C(f − k − 1, 2) ∈ ℤ. Now
C(f − 1 − k, 2) = C(k, 2) − (f − 2)k + C(f − 1, 2), so Q(k) = X·C(k, 2) + c₁k + c₀ with integers c₁, c₀, and
hφ(k) ≡ hX/m³ + h(W₁ − (k + 1)X)/m² + hQ(k)/m, which is (b). For (c), M·φ(k) = R/(Gm²) − νM and
R/(Gm²) = X/(Gm²) + (W₁ − (k + 1)X)/(Gm) + Q(k)/G with Q(k)/G ∈ ℤ.
(d) u ≥ v: the exponents ≤ v are 0, v and the next one is 2v (as L ≥ 2v); those ≤ L + v are 0, v, 2v, 3v, L, L + v
(3v ≤ L + v) and the next is L + 2v (≤ 2L); those ≤ 2L are all but 2L + v, 3L. u < v: the exponents ≤ v are 0, v and the
next is L (< 2v); those ≤ 2v are 0, v, L, 2v and the next is L + v (< 3v, < 2L); those ≤ L + 2v are all but 2L + v, 3L
(2L < L + 2v, 3v < L + 2v) and the next is 2L + v. With Σ_f Y_f = 0, X = −Σ_{f≤lo} Y_f:
−(Y_0 + Y_v) = c³ − 3c²(c − a) = X₁; Y_{2L+v} + Y_{3L} = X₇; using Y_0 + Y_v + Y_{2v} + Y_{3v} = −a³:
−(−a³ + Y_L + Y_{L+v}) = a³ − 3ac² + 6ac(c − a) = X₅; −(Y_0 + Y_v + Y_L + Y_{2v}) = c³ − 3c²(c − a) − 3ac² + 3c(c − a)²
= c³ − 6ac² + 3a²c = X₃. ∎
[C: X = Σ_{f>lo} Y_f and "no exponent strictly inside" for 2,000 random (a, c, u, v); (c) numerically:
max ||U(jM)| − D_T(jX/(Gm))| over class words < 10⁻¹².]

## 2. The quadratic sums (restated from [X5.7], [X5.8(i)], with the proof, because the phase here is general)

**Lemma 4.** Let T ≥ 1, k₀ ∈ ℤ, and ψ(k) ≡ (a/r)·C(k, 2) + βk + γ (mod 1) with integers a, r ≥ 1, gcd(a, r) = 1 and
real β, γ. If r ≥ T then |Σ_κ w_T(κ)·e(ψ(k₀ + κ))| ≤ √r/T.

*Proof.* [X5.7]: e((a/r)C(k, 2)) = Σ_{t mod r} c_t·e((t + η)k/r) with |c_t| = r^{−1/2} (η = 0 for r odd, ½ for r
even). Hence the sum is at most r^{−1/2}·Σ_{t mod r} D_T((t + η)/r + β), and Σ_{t mod r} D_T(z + t/r)
= r·Σ_{r|κ} w_T(κ)e(κz) ≤ r·w_T(0) = r/T when r ≥ T (only κ = 0 is a multiple of r in |κ| < T). ∎
[X5.7] and [X5.8(i)] are stated in XII5 for the end's phase F_x(k)/m; their proofs use only the shape above (the
linear coefficient is arbitrary). [D1: 400 random (a, r, β, T ≤ r, k₀) by direct summation; largest ratio 0.996.]

**Corollary 4′.** In the setting of Lemma 3 let m = G·M with M prime, M ∤ X, T ≤ M, d = gcd(X, m), and
U(h) := Σ_κ w_T(κ)·e(h·φ(k₀ + κ)) (window inside the segment). Then |U(h)| ≤ √(m/d)/T for every integer h with
M ∤ h.
*Proof.* Write h/m = p/ℓ in lowest terms (ℓ ≥ 1; h ≠ 0), e₀ = gcd(ℓ, X), r = ℓ/e₀, a = pX/e₀. Then hX/m = a/r,
gcd(a, r) = 1 (gcd(p, ℓ) = 1 and gcd(X/e₀, ℓ/e₀) = 1), and r | m/d (prime by prime:
v_q(r) = max(0, v_q(ℓ) − v_q(X)) ≤ v_q(m/d)). M | ℓ because M ∤ h, and M ∤ e₀ because M ∤ X; so M | r and
r ≥ M ≥ T. Lemma 3(b) and Lemma 4. ∎ [D2: on real windows, 3,960 (window, h); largest ratio 0.954.]

## 3. The certificate: proof of Theorem 2

Inputs, with the hypotheses checked:
- **[X5.3]** Ψ_y(φ) := Σ_ν f(b(φ − ν) − y − ½) = (1/b)·Σ_{|h|<2b} F(h/b)·e(h(φ − (y + ½)/b)), and Ψ_y(φ) ≤ 0 whenever
  0 ≤ y < b and ⌊b{φ}⌋ ≠ y. F ≥ 0, F(0) = ½, F nonincreasing on [0, 2], |F′| ≤ ½, F(2 − s) ≤ π²s³/24 for 0 < s ≤ 1.
  (No hypothesis on y, φ beyond those stated.)
- **[X5.4]** (median split) and **[X5.5]** (mass): for integers l_p = [l + p·s]_m (p in a window of 2T − 1
  consecutive integers centred at k_c) that are pairwise distinct, with a_i = l_{k_c+i}, b_j = [j·s]_m (0 ≤ i, j < T)
  and n₂ = ⌈T/2⌉, there are I, J ⊂ {0, …, T − 1}, |I| = |J| = n₂, and ε ∈ {0, 1} with
  l_{k_c+i−j} = a_i − b_j + εm on I × J; and for digits y_p ≡ A + l_p (mod b), with v the law of p = k_c + i − j
  ((i, j) uniform on I × J) and V(h) := Σ_p v_p·e(−h·y_p/b): **Σ_{h∈ℤ} F(h/b)·|V(h)| ≤ b/n₂**.
  Their proofs use only: the l_p form an arithmetic progression modulo m, are distinct, lie in [0, m), and
  y_p ≡ A + l_p (mod b). These hold here by Lemma 2(b) with s = −B, A = −B (distinct digits ⇒ distinct l_p).

*Proof of Theorem 2.* The positions of 𝒫 are ≥ 3 above the last exponent below them (L + v, resp. 0), have the
same set {e > k} (= {2L}, σ = a²; resp. all exponents but 0, σ = −c²), and are digits of n² (≤ 2L − 2). So Lemma 2
applies (m ∤ σ). The positions of 𝒬 are ≥ lo + 4 and < lo + w, so Lemma 3 applies (M ∤ X gives m ∤ X), with
G | Y_f for all f because every Y_f is an integer combination of a³, a²c, ac², c³.

Let k₀ = lo + T₁ + 3 and k_c be the centres of 𝒬 and 𝒫. By hypothesis the digits y_p (p ∈ 𝒫) are distinct, and
y_p ≠ ⌊b·φ(k)⌋ for p ∈ 𝒫, k ∈ 𝒬; so Ψ_{y_p}(φ(k)) ≤ 0. Average over p ~ v and k = k₀ + κ, κ ~ w_{T₁}:

  0 ≥ (1/b)·Σ_{|h|<2b} F(h/b)·e(−h/(2b))·V(h)·U(h).  (1)

The term h = 0 is 1/(2b). The terms h and −h are complex conjugates.
*Non-resonant h* (M ∤ h). For 1 ≤ |h| ≤ 2m − 1: |U(h)| ≤ ρ := √(m/d)/T₁ (Corollary 4′, T₁ ≤ M). The only other
non-multiples of M with |h| < 2b are h = ±(2m + 1) (2m = 2G·M), where F = F(2 − 1/b) ≤ π²/(24b³) and |V|, |U| ≤ 1
(Corollary 4′ would cover them too).
With [X5.5] (and F(0)|V(0)| = ½): |Σ_{M∤h} F·e·V·U| ≤ ρ·(b/n₂ − ½) + π²/(12b³).
*Resonant h = jM*, 1 ≤ |j| ≤ 2G. By Lemma 3(c), U(jM) = e(jMφ(k₀))·Σ_κ w_{T₁}(κ)e(−jκX/(Gm)), so
**|U(jM)| = D_{T₁}(jX/(Gm))**; and |V| ≤ 1. For j = ±2G, F(2m/b) = F(2 − 2/b) ≤ π²/(3b³).
Multiplying (1) by b: 0 ≥ ½ − 2Σ_{j=1}^{2G−1} F(jM/b)D_{T₁}(jX/(Gm)) − 2π²/(3b³) − ρ(b/n₂ − ½) − π²/(12b³). ∎
[E: on 60 collision-free pairs of short windows of real words (m = G·M ≤ 549) the sum (1), computed from the
definitions with the median split built as in [X5.4], is ≤ 0 (largest value −9.9·10⁻⁸); the split identities hold on
every I × J; Σ_h F|V| ≤ b/n₂ (ratio 1.0000000000 is attained); every non-resonant |U(h)| ≤ ρ (largest ratio 0.86);
|U(jM)| = D_T to 10⁻¹⁵. On 26 window pairs with a collision the sum (1) is positive 15 times, so (1) is not
vacuous. At these sizes Φ ≥ ½ holds trivially (Φ ≥ 39); Φ < ½ occurs only near m ≈ 10⁶, where part N exhibits the
collisions.]

## 4. The two parts of Φ as explicit functions

Put d_j(X) := G·m·‖jX/(Gm)‖ (the distance from jX to the nearest multiple of G·m; an integer).

**Lemma 5.** In Theorem 2 let moreover G | X and θ ≤ w/m, w ≤ L/2, with 0 < θ ≤ 1/10 and (1/5 − θ)m > 3.8. Then
(a) the non-resonant part is at most E(θ, G, m) := 8·√(m/G)·(m + 1) / ((θm − 4)·((m + 1)/5 − θm − 4)), and E is
decreasing in m;
(b) the resonant part is at most B(X) := 2·Σ_{j=1}^{2G−1} F(jM/b)·min(1, (c_G/d_j(X))²), c_G := G·m/(θm − 5);
(c) Σ_{j=1}^{2G−1} 2F(jM/b) ≤ G − ½ + 4G/b.

*Proof.* (a) d = G·gcd(X/G, M) = G (M ∤ X), so ρ = √M/T₁ and ρ(b/n₂ − ½) ≤ √M·b/(T₁n₂). T₁ ≥ (w − 4)/2 and
n₂ ≥ T₂/2 ≥ (L − w − 4)/4. The product (w − 4)(L − w − 4) increases with w on w ≤ L/2, and L ≥ (m + 1)/5. For the
monotonicity write E = 8G^{−1/2}·[(m + 1)/(θm − 4)]·[√m/((1/5 − θ)m − 3.8)]; both brackets are positive and have
negative derivatives (numerators −(4 + θ) and −((1/5 − θ)m + 3.8)/(2√m)).
(b) D_T(z) ≤ 1 and D_T(z) ≤ 1/(T·sin π‖z‖)² ≤ 1/(2T‖z‖)²; ‖jX/(Gm)‖ = d_j/(Gm) and 2T₁ ≥ w − 4 > θm − 5.
(c) F(jM/b) = F((j/G)(1 − 1/b)) ≤ F(j/G) + j/(2Gb) ≤ F(j/G) + 1/b, and Σ_{j∈ℤ} F(j/G) = G·Σ_n f(nG) = G (Poisson; f
vanishes at the nonzero integers), so Σ_{j≥1} 2F(j/G) = G − ½. ∎ [F]

## 5. The classes

**Lemma 6 (normal forms).** Let M > 3 be prime, m = G·M, x ∈ 𝒦_G(m) with τ = τ(x).
- G = 3: x = 3x′, 0 < x′ < M, and 3x′³ ≡ t (mod M), t = τ/9 = ±1.
- G = 8: x = 2x′, 0 < x′ < 4M, x′ odd, M ∤ x′, x′³ ≡ t (mod 4M), t = τ/8 ∈ {±1, ±3}, and x′ ≡ t (mod 4).
- G = 4: x = 2x′, 0 < x′ < 2M, M ∤ x′, x′³ ≡ t (mod 2M), t = τ/8 ∈ {±1, ±2, ±3, ±4}, and x′ ≡ t (mod 2).
- G = 9: x = 3x′, 0 < x′ < 3M, M ∤ x′, 2x′³ ≡ t (mod 3M), t = τ/27 = ±1, and x′ ≡ −t (mod 3).
In every case M ∤ x, gcd(x², m) < m, and **G divides xyz for all x, y, z ∈ 𝒦_G(m)**. Conversely each x′ as described
gives a digit of the class.

*Proof.* g | x² forces 3 | x (g = 3, 9) or 2 | x (g = 4). G = 3: gcd(9x′², 3M) = 3 ⇔ M ∤ x′; 27x′³ ≡ 9t (mod 9M) ⇔
3x′³ ≡ t (mod M). G = 8: gcd(4x′², 8M) = 4 ⇔ x′ odd and M ∤ x′; 8x′³ ≡ 8t (mod 32M) ⇔ x′³ ≡ t (mod 4M); x′ odd gives
x′² ≡ 1 (mod 8), so x′ ≡ x′³ ≡ t (mod 4). G = 4: gcd(4x′², 4M) = 4 ⇔ M ∤ x′; 8x′³ ≡ 8t (mod 16M) ⇔ x′³ ≡ t (mod 2M);
x′ ≡ x′³ (mod 2). G = 9: gcd(9x′², 9M) = 9 ⇔ M ∤ x′; 54x′³ ≡ 27t (mod 81M) ⇔ 2x′³ ≡ t (mod 3M); mod 3,
2x′ ≡ 2x′³ ≡ t, so x′ ≡ 2t ≡ −t. Products xyz are divisible by 27 (G = 3, 9) or 8 (G = 4, 8). ∎
[G: 𝒦_G(m) by brute force over all x < m equals the construction from cube roots for every prime 11 ≤ M < 400
and 40 random primes below 6,000 (114 primes per G); the cube-root routine against x³ ≡ r and Euler's criterion
on 4,866 (p, r), including primes with 3^k | p − 1.]

**Lemma 7 (the family a + c = m).** Let a ∈ 𝒦_G(m) and c = m − a. Then c ∈ 𝒦_G(m), τ(c) = −τ(a), and modulo G·m:
- G ∈ {3, 4, 9}: X₁ ≡ 5a³, X₇ ≡ −5a³, X₅ ≡ 10a³, X₃ ≡ −10a³;
- G = 8: X₁ ≡ 5a³, X₇ ≡ 4m − 5a³, X₅ ≡ 10a³, X₃ ≡ −10a³.
Consequently, for every integer j,
- G = 3: jX₅/(Gm) ≡ −jX₃/(Gm) ≡ ±30j/m (mod 1);
- G = 4: jX₅/(Gm) ≡ −jX₃/(Gm) ≡ ±20·|t|·j/m, t = τ/8;
- G = 8: jX₅/(Gm) ≡ −jX₃/(Gm) ≡ ±10·|t|·j/m, t = τ/8 ∈ {±1, ±3};
- G = 9: jX₁/(Gm) ≡ −jX₇/(Gm) ≡ j/2 ± 15j/(2m) (so ≡ ±15i/m for j = 2i, and within 127.5/m of ½ for odd j ≤ 17).
In all cases M ∤ X.

*Proof.* Modulo G·m we have m² ≡ 0, so a²c ≡ a²m − a³, ac² ≡ a³ − 2a²m, c³ ≡ 3a²m − a³; hence X₁ ≡ 5a³ − 12a²m,
X₇ ≡ 3a²m − 5a³, X₅ ≡ 10a³ − 12a²m, X₃ ≡ −10a³ + 18a²m. For G ∈ {3, 4, 9}, G | a², so a²m ≡ 0. For G = 8,
a² = 4x′² ≡ 4 (mod 8), so a²m ≡ 4m. c³ ≡ −a³ (mod g·m) (g | a²) and gcd(c², m) = gcd(a², m) give c ∈ 𝒦_G, τ(c) = −τ(a).
G = 3, 4: a³ ≡ τ (mod G·m). G = 8: a³ ≡ τ + 4mι (ι ∈ {0, 1}), 10a³ ≡ 10τ (mod 8m), and 10τ/(8m) = 10t/m.
G = 9: 2·(5a³) ≡ 5τ (mod 9m) and 9m is odd, so 5a³ ≡ (5τ + 9m)/2, and j(5τ + 9m)/(18m) = j/2 + 5τj/(18m),
|5τ|/18 = 7.5. M ∤ X because X ≡ ±5a³ or ±10a³ (mod M) and M ∤ 10a. ∎
[H: all four congruences and the reduced phases, exactly, on the 535 pairs a + c = m of the data set (G = 4: 425,
G = 3: 56, G = 9: 54) and on 526 fresh class digits of G = 3, 4, 8, 9.]

## 6. Generic pairs are not resonant

**Lemma A (arithmetic).** Let m = G·M, M prime, a ≠ c in 𝒦_G(m) with a + c ≠ m. If

  M > 121,024 (G = 3), M > 5,903,326 (G = 8), M > 725,355 (G = 9), M > 1,206,829 (G = 4),

then for X ∈ {X₁, X₇} and every 1 ≤ j ≤ 2G − 1: d_j(X) ≥ h_G, with h₃ = 360, h₈ = 496, h₉ = 702, h₄ = 240. In
particular M ∤ X.

*Proof.* X₁(a, c) = X₇(c, a) and the hypotheses are symmetric, so take X = X₇ = 3a²c − 2a³ = λ³X′,
X′ = 3a′²c′ − 2a′³ (λ = 3 for G = 3, 9; λ = 2 for G = 4, 8; notation of Lemma 6). Suppose d_j(X₇) < h_G.

*G = 8.* G·m = 64M and jX₇ = 8jX′, so d_j = 8·dist(jX′, 8Mℤ) and the centred residue η of jX′ mod 8M has |η| ≤ 61.
Modulo M: a′η ≡ j·a′³·(3c′ − 2a′) ≡ j·t_a·(3c′ − 2a′), i.e. 3jt_a·c′ ≡ a′·(η + 2jt_a). Cubing and using a′³ ≡ t_a,
c′³ ≡ t_c, M ∤ t_a: **(η + 2jt_a)³ ≡ 27j³t_a²t_c (mod M)**. Both sides are integers of absolute value at most
(61 + 2·15·3)³ = 3,442,951 and 27·15³·27 = 2,460,375, and M exceeds their sum: they are equal. So t_a²t_c is the
cube of a rational, hence of an integer; for t ∈ {±1, ±3} this forces |t_c| = |t_a|, t_c = σt_a (σ = ±1),
η + 2jt_a = 3jσt_a, and then 3jt_a·c′ ≡ 3jσt_a·a′, c′ ≡ σa′ (mod M) (M ∤ 3jt_a). If σ = 1: c′ ≡ t_c = t_a ≡ a′ (mod 4),
so c′ ≡ a′ (mod 4M) and c′ = a′, c = a. If σ = −1: c′ ≡ −a′ (mod 4) and (mod M), 0 < a′ + c′ < 8M, so a′ + c′ = 4M and
a + c = m. Both are excluded.

*G = 4.* G·m = 16M, d_j = 8·dist(jX′, 2Mℤ), |η| ≤ 29. The same congruence holds; the bounds are
(29 + 2·7·4)³ = 614,125 and 27·7³·16·4 = 592,704. t_a²t_c is a cube with t ∈ {±1, …, ±4} only if |t_c| = |t_a| (4t_c,
9t_c, 16t_c are cubes only for t_c = ±2, ±3, ±4). σ = 1: c′ ≡ a′ (mod 2) and (mod M): c = a. σ = −1: a′ + c′ = 2M: a + c = m.

*G = 3.* G·m = 9M and jX₇ = 27jX′, so d_j = 9·dist(3jX′, Mℤ); the centred residue η of 3jX′ mod M has |η| ≤ 39.
a′η ≡ 3j·a′³(3c′ − 2a′) ≡ j·t_a(3c′ − 2a′) (as 3a′³ ≡ t_a), i.e. 3jt_a·c′ ≡ a′(η + 2jt_a). Cube and multiply by 3:
27j³t_a³t_c ≡ t_a(η + 2jt_a)³, so (η + 2jt_a)³ ≡ 27j³t_c (mod M) (t_a² = 1). Bounds (39 + 10)³ = 117,649 and
27·5³ = 3,375: equality, η + 2jt_a = 3jt_c, c′ ≡ t_at_c·a′ (mod M). As 0 < a′, c′ < M: c′ = a′ (c = a) or c′ = M − a′
(a + c = m).

*G = 9.* G·m = 81M, d_j = 27·dist(jX′, 3Mℤ), |η| ≤ 25, jX′ ≡ η (mod M). 2a′η ≡ j·2a′³(3c′ − 2a′) ≡ j·t_a(3c′ − 2a′), i.e.
3jt_a·c′ ≡ 2a′(η + jt_a). Cube and multiply by 2: 27j³t_a³t_c ≡ 8t_a(η + jt_a)³, so 8(η + jt_a)³ ≡ 27j³t_c (mod M).
Bounds 8·(25 + 17)³ = 592,704 and 27·17³ = 132,651: equality, 2(η + jt_a) = 3jt_c, c′ ≡ t_at_c·a′ (mod M). With
x′ ≡ −t (mod 3): if t_c = t_a then c′ ≡ a′ (mod 3M), c = a; if t_c = −t_a then a′ + c′ ≡ 0 (mod 3M), a′ + c′ = 3M,
a + c = m.

Finally, if M | X₇ then G·M | X₇ (G | X₇, gcd(G, M) = 1), so G·X₇ ≡ 0 (mod G·m) and d_G(X₇) = 0. ∎
[I: the displayed congruences and d_j = 8|η|, 9|η|, 27|η| on every class pair and every j of 15 primes per G
(30,586 cases); the cube tables; the four bounds; the conclusion d_j ≥ h_G on at least 14 primes above the bound
per G (least distances 12,636; 22,072; 1,824,093; 17,584 for G = 3, 8, 9, 4).]

**Corollary A.** Under Lemma A, with θ = 7/100: B(X₇) ≤ R_A(G) := (G − ½ + 4G/b)·(c_G/h_G)², and
R_A(G) + E(7/100, G, m) + 3π²/(4b³) < ½ for every m = G·M with M above the bound of Lemma A:

| G | h_G | bound on M | R_A at the bound | E at the bound | sum |
|---|---|---|---|---|---|
| 3 | 360 | 121,024 → use M ≥ 400,000 | 0.0354 | 0.4634 (at m = 1.2·10⁶) | 0.4988 |
| 8 | 496 | 5,903,326 | 0.3982 | 0.0452 | 0.4434 |
| 9 | 702 | 725,355 | 0.2851 | 0.1147 | 0.3998 |
| 4 | 240 | 1,206,829 | 0.1984 | 0.2001 | 0.3985 |

(E decreases in m and R_A decreases in m, so the inequality persists.) [J: recomputed.]

**Computation T (the resonance table, `restab.c`, outputs `tab_G*_th07.out`).** For every prime M with
20,000 ≤ M < M_end(G) (M_end = 1,100,000; 6,100,000; 800,000; 1,300,000 for G = 3, 8, 9, 4: beyond the bounds of
Lemma A, resp. beyond 400,000 for G = 3), the program builds 𝒦_G(m) (cube roots modulo M, Chinese remainder
theorem, each digit verified against the definition), and for every ordered pair a ≠ c, a + c ≠ m, computes B(X) for
the four cubes (B = ∞ if M | X) and B(pair) := max(min(B(X₁), B(X₅), B(X₇)), min(B(X₁), B(X₃), B(X₇))), the two
orientations. In the last column E is taken with L itself in place of (m + 1)/5 (the proof of Lemma 5(a) gives
that), and ε = 3π²/(4b³). Result:

| G | primes | pairs | largest B(pair) | least best-segment distance min_j d_j | largest prime with max B + E + ε ≥ ½ |
|---|---|---|---|---|---|
| 3 | 83,452 | 333,192 | 0.000520 | 1,332 | 343,543 |
| 8 | 416,984 | 13,339,520 | 0.000140 | 5,968 | 48,313 |
| 9 | 61,689 | 245,304 | 0.000168 | 11,637 | 38,183 |
| 4 | 97,759 | 10,143,792 | 0.000732 | 1,792 | 193,247 |

So in the whole range no generic class pair is anywhere near resonance: the resonant part is below 10⁻³, and the
threshold is the one of the non-resonant part, E(7/100, G, m) < ½.
[K: `check.py` recomputes digits, pairs, max B(pair) and Φ with its own (Python) implementation for 1,850 primes
(the per-prime lines `tab_sample_G*.out` of `restab … all`: largest deviation 5·10⁻¹³); the summary lines are read
from the output files; Φ ≥ ½ at the four threshold primes and < ½ at the next five primes of each G.]

*Proof of Theorem 3(a).* Lemma 6 gives the hypotheses of Theorem 2 (G | a³, …; m ∤ a², c²; T₁ ≤ w/2 ≤ L/4 < M
since G ≤ 9) and G | X. Let θ = 7/100; w ≤ L/2 always. If M is in the range of Computation T and above the last
column, choose the orientation of (u, v) and in it the designated segment with the least B(X) (finite, so M ∤ X):
Φ ≤ B(pair) + E + 3π²/(4b³) < ½ by Lemma 5 and the table. If M is above the range of the table, it is above the
bound of Lemma A (and ≥ 400,000 for G = 3): use X₇ and Corollary A. Theorem 2 gives the conclusion. ∎

## 7. The family a + c = m

By Lemma 7 the resonant part is explicit. Put x := T₁·C/m with
C = 30 (G = 3; G = 8, τ = ±24), C = 20|t| (G = 4), C = 15 (G = 9), and use the central segment (X₅ for u ≥ v, X₃ for
u < v) for G = 3, 4, 8 and X₁ for G = 9. With D_T(z) = sinc²(Tz)·(πz/sin πz)² (an identity for 0 < z < 1):

  resonant part = 2·Σ_{j=1}^{2G−1} F(jM/b)·sinc²(j·x)·(πjC/m / sin(πjC/m))²  (G = 3, 4, 8),
  resonant part ≤ 2·Σ_{i=1}^{8} F(2iM/b)·sinc²(i·x)·(πiC/m / sin(πiC/m))² + Σ_{j odd} 2F(jM/b)/(T₁·sin(0.49π))²  (G = 9;
  the odd j have ‖z_j‖ ≥ ½ − 127.5/m ≥ 0.49).

**Lemma 8 (supremum over the splits; `thresh.exc_sup`).** For m ≥ m₀ and θm ≤ w ≤ L/2 put y = w/m ∈ [θ, 0.1 + 0.5/m₀].
Then x ∈ [C(y/2 − 2/m₀), C·y/2], F(jM/b) ≤ F(j/G) + 1/m₀, the factor (πz/sin πz)² is at most its value at
z = jC/m₀, and the non-resonant part is at most Ē(y, m₀) := 8√(m₀/G)(m₀ + 1)/((ym₀ − 4)((m₀ + 1)/5 − ym₀ − 4))
(Lemma 5(a) with w in place of θm; decreasing in m, and on a y-interval at most the larger end value because the
denominator is concave in y). The function S(x) = Σ 2F̃_jκ_j·sinc²(jx) has Lipschitz constant ≤ Σ 2F̃_jκ_j·πj
(|sinc′| ≤ π/2). Cutting [θ, 0.1 + 0.5/m₀] into 20,000 cells and bounding S on each cell by its value at the middle
of the x-interval plus the Lipschitz term gives an upper bound Φ̄(G, τ, θ, m₀) of Φ valid **for every m ≥ m₀ and
every admissible w at once**. (Revision of 2026-12-14 07:20 UTC: the first version added "nonincreasing in m₀" here; that was
asserted without proof and is not used: only the bound computed at the stated m₀ is used, and it holds for every
m ≥ m₀ by the ingredients just listed. So the thresholds below are valid, but are not claimed to be the least grid
points. `CHECK.md`, GAP 1.) Computed values:

| G | τ | θ | m₀ | Φ̄ | worst y |
|---|---|---|---|---|---|
| 3 | ±9 | 0.07 | 1,101,000 | 0.49988 | 0.0822 |
| 8 | ±24 | 0.07 | 447,000 | 0.49980 | 0.0803 |
| 9 | ±27 | 0.0885 | 949,000 | 0.49997 | 0.0885 |
| 4 | ±8, ±16, ±24, ±32 | 0.07 | 1,922,000; 976,000; 802,000; 811,000 | < 0.49996 | 0.07 |

(With 60,000 cells the same bounds are 0.49976, 0.49895, 0.49992 and < 0.49982.)
[L: `check.py` recomputes Φ̄ with 60,000 cells and compares it with the exact Φ of Theorem 2, computed from real
class digits a, c = m − a, at 12 values of m ≥ m₀ per row (every integer w for the first two, every 13th for the
others; both orientations): 1.6 million evaluations, Φ ≤ Φ̄ − 0.0045 < ½ each time.]

*Proof of Theorem 3(b).* Lemma 6 and Lemma 7 give the hypotheses of Theorem 2 (M ∤ X, G | X); Φ ≤ Φ̄ < ½. ∎

*Proof of Corollary 4.* G = 9: by Lemma 2(c), W ≤ m/9 + 4, so w ≥ L − m/9 − 4 ≥ 4m/45 − 3.8 ≥ 0.0885·m for
m ≥ 9,772; a pair is generic or has a + c = m; m ≥ 949,000 gives M ≥ 105,445 > 38,183, so Theorem 3(a) or (b) applies.
G = 3, 8: Theorem 3 with w ≥ 7m/100, i.e. W ≤ L − 7m/100. ∎

**Remark (why (c) is out of reach of the certificate).** For G = 8, a + c = m, τ = ±8 the phase is x = 10·T₁/m ≤ 0.5,
so D_{T₁}(X₅/(Gm)) = sinc²(x) ≥ 0.405 and the j = 1 term alone is ≥ 0.40 (≈ 0.60 at w = 0.075·m); X₁, X₇ ≡ ±5a³ are
worse. The square factor |V(M)| could help only through the parity pattern of the square digits modulo 8, which
is the coset separation of the ends again. These pairs are F–F pairs: [M2].

## 8. The finite range

1. **b ≤ 1,000,000**: `PUSH24/XII6/run1e6/MERGE.txt` (every base, exact).
2. **G = 3, 10⁶ ≤ m < 1,101,000** (2,638 bases b = 3M + 1): `gapG3.*.out`, the unmodified binary of
   `PUSH24/XII6/bridge.c` run on each base (`gap_run.sh`): complete, 12 end-passing pairs (all of class digits, 4
   with a + c = m), 3 words through the digit-sum congruence, **no nice word**, no self-check failure
   (`check.out` N3).
3. Theorem 3 needs nothing else for the classes of §0 with G ∈ {8, 9}: its thresholds (447,000 and 949,000) are
   below 10⁶.
4. **The conclusion of Theorem 3 on exact digits** (`wincol.c`, `check.out` N1, N2): 7,420 words in the scope of
   the theorem (6,777 from the end-passing pairs of the run to 10⁶ at three splits; 501 from the end-passing pairs
   of 1,000 fresh bases b = 8M + 1, 9M + 1 above 10⁶; 142 random class pairs, generic and a + c = m, G = 3, 8, 9, m up to
   3·10⁶): each has Φ < ½ (largest 0.4777) and at least 3,285 digit values common to the windows 𝒬 and 𝒫; each
   witness is reproduced by Lemma 1.
