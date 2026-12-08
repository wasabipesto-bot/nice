# Theorem S₃: a local limit theorem for the digit sum of n³ when w ≤ b^A

Written 2026-12-08 (started 05:48 UTC, this text 06:14 UTC). Cites `../C10/PROOF.md` as **C10**, `../C10S/PROOF.md` as
**C10S**, by lemma number. Machine checks: `check.py` (run `nice -n 19 python3 -I -u check.py`, output
`check_out.txt`, exit 0). Weak points and changes against `SKETCH.md`: `NOTES.md`.

**Revision of 2026-12-08 06:28 UTC** (the director, after the outside referee and the independent checker; the prover's text is
`PROOF-v1.md`): two constants rounded in the unsafe direction corrected (0.040822 → 0.04082 in §7.3*(ii); the exponent
in §8.4); c₃(1) written as 45855.4; the commentary of §10 softened (no necessity claimed; the mean shift corrected);
four cosmetic clarifications. No statement of the Theorem or the Corollary changed.

**Result in one line.** Proved for W_low(A, k) ≤ w ≤ b^A, where W_low(A, k) ≍ A²·k = A²·log₂ b (explicit below);
**not** proved for w₀ ≤ w < W_low(A, k) (a precise gap, §10). The corollary covers bases
(3 ln N)^{1/A} ≤ b ≤ 2^{√(3 log₂ N/c₃(A))}, i.e. from an arbitrarily small power of log N up to exp(c√log N).

## 0. Statement

b = 2ᵏ, e(x) = exp(2πix), ‖x‖ = distance to the nearest integer, digit_i(N) = ⌊N/bⁱ⌋ mod b. For w ≥ 1:
𝓘_w := {n ∈ ℕ : b^{w−1} ≤ n³ < b^w}, M_w := #𝓘_w, n uniform on 𝓘_w, s₃(n) := Σ_{i<w} digit_i(n³),
ν(s) := P(n³ ≡ s mod b − 1), R(s) := #{x mod b − 1 : x³ ≡ s}. U_N(x) := the probability that N independent digits
uniform on {0,…,b−1} sum to x; c_N := N(b − 1)/2, σ_N² := N(b² − 1)/12.

**Parameters** (from A ≥ 1 only): a := ⌈A⌉, m₀ := ⌈1.8A⌉ + 4, K₁ := 78m₀ + 1, K₂ := 232m₀ + 1,
D := 311m₀ + 3a + 5 (= K₁ + K₂ + 3a + m₀ + 3), c₁ := 17(m₀/3 + 1.2A + 2), and

  W_low(A, k) := 2D + (K₁ + 2)·⌈c₁k⌉,   k₀ := 15599,   ε_U*(N) := 0.2001/N + (1 + 0.7237√N)e^{−0.4111N} + 0.7237√N·2^{1−N}/(N − 1).

(A = 1: m₀ = 6, K₁ = 469, D = 1874, c₁ = 88.4, W_low(1, k₀) = 6.49·10⁸.)

**Theorem S₃.** Let A ≥ 1, b = 2ᵏ with k ≥ k₀, and w an integer with W_low(A, k) ≤ w ≤ b^A. Put N := w − 2D,
X := D(b − 1), and for an integer s: y₀ := s − c_w, u := y₀²/(2σ_N²), ν₊ := |y₀|X/σ_N², ν₋ := (2|y₀|X + X²)/(2σ_N²),
ε_U := ε_U*(N). If e^{−ν₋} > ε_U e^u, then

  |P(s₃(n) = s) − (b − 1)ν(s)U_w(s)| ≤ ε(b, w, s)·(b − 1)ν(s)U_w(s) + E_add,
  ε(b, w, s) := (e^{ν₊} − e^{−ν₋} + 2ε_U e^u)/(e^{−ν₋} − ε_U e^u),   E_add := 2b^{−1.2A−3/2}.

(ii) If |s − c_w| ≤ C·b√w with 0 ≤ C ≤ 0.33√(ln w) and λ := (C + 1)D/√w ≤ 10^{−3}, the hypothesis holds and
ε(b, w, s) ≤ 25λ + 0.43w^{−1/3}.

(iii) Under (ii): if s is not a cube residue mod b − 1, P(s₃ = s) = 0 = ν(s); if it is, (b − 1)ν(s) ∈
[R(s)(1 − 2b^{1−w/3}), R(s)(1 + 2b^{1−w/3})], (b − 1)ν(s)U_w(s) ≥ 1.36·b^{−1}w^{−1.1535}, E_add ≤ 1.48b^{−1/2}·(b − 1)ν(s)U_w(s), so

  P(s₃(n) = s) = (b − 1)ν(s)U_w(s)·(1 + ϑ),  |ϑ| ≤ 25(C + 1)D/√w + 0.43w^{−1/3} + 1.48b^{−1/2},

and b^{−1/2} ≤ w^{−1/(2A)}: ϑ → 0 as w → ∞, uniformly in b (for fixed A and C in the range).

In the brief's terms: ε(b, w, C) = 25(C + 1)D/√w + 0.43w^{−1/3} → 0 as w → ∞ uniformly in k ≥ k₀;
E_add = 2b^{−1.2A−3/2} and E_add·b√w ≤ 2b^{−0.7A−1/2}, so E_add = o(w^{−1/2}b^{−1}).

**Which condition fixes what.** k₀ = 15599 is fixed by the L¹ condition (K): 1164·ln(k ln 2 + 4) ≤ k ln 2 (κ ≤ 1/3 in
§7.1); it does **not** depend on A. The lower end W_low(A, k) is fixed by the non-dyadic middle product (condition
(ii) of §7.2). The smallness of ε needs only λ = (C + 1)D/√w → 0 (the edge count). See §9.

**Corollary S₃.** Let A ≥ 1, c₃(A) := (K₁ + 2)(c₁ + 1) + 2D (c₃(1) = 45855.4), b = 2ᵏ with k ≥ k₀, w ≥ 1, and
N_w := b^{w/3} (so 𝓘_w = [N_w b^{−1/3}, N_w) ∩ ℕ up to rounding at the ends). If

  max(2^{k₀}, (3 ln N_w)^{1/A}) ≤ b ≤ 2^{√(3 log₂ N_w / c₃(A))},

then W_low(A, k) ≤ w ≤ b^A, so the Theorem applies. *Proof.* w = 3 ln N_w/ln b ≤ 3 ln N_w ≤ b^A (ln b ≥ 1). And
W_low ≤ 2D + (K₁ + 2)(c₁k + 1) ≤ c₃(A)·k (k ≥ 1), while w = 3 log₂ N_w/k ≥ c₃k ⟺ k² ≤ 3 log₂ N_w/c₃. ∎
The upper limit 2^{√(3 log₂ N/c₃)} grows faster than every power of log N, so for N ≥ N₀(A, A′) the range contains
every base b = 2ᵏ ≥ 2^{k₀} between (3 ln N)^{1/A} and (ln N)^{A′} (N of the form b^{w/3}). The range is non-empty only when 3 log₂ N ≥ c₃k₀² ≈ 1.1·10¹³ (A = 1).

## 1. What is used unchanged

- **C10 Lemma 2.1** (DFT of a digit-product function): arbitrary local functions f_i : {0,…,b−1} → ℂ.
- **C10 §4** (Lemmas 4.1–4.3, Propositions 4.4, **4.5**): Weyl sums over 0 ≤ m < M, any real coefficients.
- **C10 Lemma 6.2(a), first assertion of 6.2(b)**, and **C10S Lemma 6.2′** (threshold 0 < τ ≤ 1/(b + 1)): about
  rationals only; used with K := K₁ + 1 ≥ 1 and b = 2ᵏ ≥ 8.
- **C10 Lemma 3.2 at θ_C10 = 0** (as in C10S §1): b ≥ 64, ‖u‖ ≥ 1/(3b) ⟹ |φ₁(u)| ≤ ρ := 0.96.
- **C10 Lemma 5.1's counting** ("≤ 4 strings per prefix"), reproved with position-dependent envelopes in §5.
- **The telescoping inequality** |∏x_i − ∏y_i| ≤ Σ|x_i − y_i| for |x_i|, |y_i| ≤ 1 (C10 §7.2).
- **C10S Lemma U's proof** (parts (b), (c), (e), and the first estimate of (d)), and **C10S §8.3's computation** (the edge average), restated in §8
  for general N and E (C10S states them for N = b − 2820).

Everything else is proved below.

## 2. The characteristic function, the global model, exact inversion

φ₁(t) := (1/b)Σ_{d<b} e(−dt), |φ₁(t)| = |sin πbt|/(b|sin πt|) ≤ min(1, 1/(2b‖t‖)) (t ∉ ℤ; |sin πt| ≥ 2‖t‖);
μ(y) := (1/b)Σ_{d<b} e(yd) = φ₁(−y), so μ(y)^L = E e(y·Y_L) for Y_L a sum of L uniform digits.

**Lemma 2.0.** s₃(n) ≡ n³ (mod b − 1). *Proof.* N = Σd_ibⁱ ≡ Σd_i as b ≡ 1, and n³ < b^w has all its digits at
positions < w. ∎ Hence P(s₃ = s) = 0 when R(s) = 0 (then ν(s) = 0).

**The true function.** For θ ∈ ℝ, f(d) = e(θd) at every position: e(θs₃(n)) = F(n³), F(N) := ∏_{i<w} e(θ·digit_i N).
C10 Lemma 2.1 (local transform (1/b)Σ_d e(θd)e(−dt) = φ₁(t − θ)):

  χ(θ) := E e(θs₃(n)) = Σ_{h<b^w} F̂_θ(h)Z(h),  F̂_θ(h) = ∏_{i<w} φ₁(bⁱα − θ),  α := h/b^w,  Z(h) := E_{n∈𝓘_w} e(αn³).

**The model.** Edge positions 𝓔 := [0, D) ∪ [w − D, w), middle 𝓜 := [D, w − D) (2D ≤ w), M′ := #𝓜 = w − 2D = N;
Σ^edge(n) := Σ_{i∈𝓔} digit_i(n³) ∈ [0, 2D(b − 1)]. For J ∈ {0,…,b − 2} put x_J := J/(b − 1), μ_J := μ(θ − x_J), and
the digit-product function F_J(N′) := ∏_{i∈𝓔} e(θ·d_i)·∏_{i∈𝓜} μ_J e(x_J d_i) (d_i = digit_i N′). Its middle local
function d ↦ μ_J e(x_Jd) has transform μ_Jφ₁(t − x_J). Since Σ_{i∈𝓜}d_i = s₃ − Σ^edge ≡ n³ − Σ^edge (mod b − 1) for
N′ = n³ (Lemma 2.0) and e(x_J·m) depends on m mod b − 1 only,

  F_J(n³) = μ_J^{M′} e((θ − x_J)Σ^edge(n)) e(Jn³/(b − 1)),

so by C10 Lemma 2.1

  χ_J(θ) := μ_J^{M′}·E_n[e((θ − x_J)Σ^edge(n))·e(Jn³/(b − 1))] = Σ_h F̂_{θ,J}(h)Z(h),
  F̂_{θ,J}(h) := ∏_{i∈𝓔}φ₁(bⁱα − θ)·∏_{i∈𝓜}μ_Jφ₁(bⁱα − x_J),     χ_mod := Σ_{J=0}^{b−2} χ_J.

(No windows: every J is summed at every θ.)

**Lemma 2.2 (exact inversion).** For every integer s,
∫₀¹χ_mod(θ)e(−θs)dθ = (b − 1)·E_n[1[n³ ≡ s (mod b−1)]·U_{M′}(s − Σ^edge(n))].

*Proof.* Each χ_J(θ)e(−θs) is 1-periodic in θ (μ is 1-periodic, Σ^edge and s are integers). Substitute θ = x_J + φ:
∫₀¹χ_J(θ)e(−θs)dθ = e(−x_Js)·E_n[e(Jn³/(b−1))∫₀¹μ(φ)^{M′}e(φ(Σ^edge − s))dφ] and
∫₀¹μ(φ)^{M′}e(φ(v − s))dφ = ∫₀¹E e(φ(Y_{M′} + v − s))dφ = U_{M′}(s − v). Summing over J,
Σ_J e(J(n³ − s)/(b − 1)) = (b − 1)·1[n³ ≡ s]. ∎ (`check.py` §1: the expansions of χ and of each χ_J, and this
identity, at b = 8, w = 5, D = 1, exactly up to 10⁻¹².)

Since s₃ is integer-valued, P(s₃ = s) = ∫₀¹χ(θ)e(−θs)dθ, hence with ω_s := the law of Σ^edge(n) given
n³ ≡ s (mod b − 1) (any law if ν(s) = 0):

  |P(s₃ = s) − (b − 1)ν(s)·Σ_v ω_s(v)U_{M′}(s − v)| ≤ sup_θ |χ(θ) − χ_mod(θ)|.                           (2.1)

## 3. Local factors

**Lemma 3.1* (envelope for any centre).** For c ∈ ℝ let a_c := ⌊b·{c}⌋ (the cell of c mod 1). Put
γ(0) = γ(1) := 1, γ(j) := 1/(2(j − 1)) for j ≥ 2, m″(j) := min(j, b − j) for j ∈ {0,…,b−1}, and
g_c(a) := γ(m″((a − a_c) mod b)). Let b ≥ 64. If t ∈ [a/b, (a + 1)/b) (mod 1) then |φ₁(t − c)| ≤ g_c(a); in particular,
for |μ| ≤ 1, |μφ₁(t − c)| ≤ g_c(a). Σ_a g_c(a) = G_* := 3 + H_{b/2−2} + 1/(b − 2), and 1 ≤ G_* ≤ ln b + 3.33 ≤ G :=
k ln 2 + 4, for every c.

*Proof.* With representatives t ∈ [a/b, (a+1)/b), c ∈ [a_c/b, (a_c+1)/b): t − c ∈ ((a − a_c − 1)/b, (a − a_c + 1)/b),
an open interval; with j := (a − a_c) mod b, t − c ≡ j/b + ξ (mod 1), |ξ| < 1/b, so ‖t − c‖ ≥ ‖j/b‖ − |ξ| >
(m″(j) − 1)/b. For m″(j) ≥ 2: |φ₁(t − c)| ≤ 1/(2b‖t − c‖) < 1/(2(m″(j) − 1)); otherwise |φ₁| ≤ 1. a ↦ (a − a_c) mod b
is a bijection; m″ = 0 once (j = 0), = b/2 once, = l twice for 1 ≤ l ≤ b/2 − 1, so
G_* = 1 + 2 + Σ_{l=2}^{b/2−1} 1/(l − 1) + 1/(b − 2) = 3 + H_{b/2−2} + 1/(b − 2) ≤ 4 + ln(b/2) + 1/62 ≤ ln b + 3.33
(H_n ≤ 1 + ln n), and ln b + 3.33 ≤ k ln 2 + 4. ∎ (`check.py` §2: b = 64…1024, 4000 random (t, c) each, cell ends
included; G_* exact.)

The factor at position i of any of our transforms has argument bⁱα − (centre) with bⁱα in the cell a_{i+1}(h)
(C10 §2: the fractional digits a_1,…,a_w of α, a₁ most significant). So, position by position:

  |F̂_θ(h)| ≤ Γ_θ(h) := ∏_{i<w} g_θ(a_{i+1}),  |F̂_{θ,J}(h)| ≤ Γ_{θ,J}(h) := ∏_{i∈𝓔} g_θ(a_{i+1})·∏_{i∈𝓜} g_{x_J}(a_{i+1}),

and both share the edge product, of modulus ≤ Γ^edge_θ(h) := ∏_{i∈𝓔} g_θ(a_{i+1}).

**Lemma 3.3* (Lipschitz).** |φ₁(x) − φ₁(y)| ≤ πb|x − y| for real x, y. *Proof.* (1/b)Σ_{d<b}|e(−dx) − e(−dy)| ≤
(1/b)Σ_d 2πd|x − y| = π(b − 1)|x − y|. ∎

## 4. Transfer

**Lemma 4.6.** Let b ≥ 64, w ≥ 1, T ≥ 1, h ∈ [0, b^w), α = h/b^w. If |Z(h)| ≥ 1/T, there is a rational r with
denominator ≤ Q_T := 2²⁴⁰T⁷⁸ and |α − r| ≤ V_T b^{−w}, V_T := 2⁷¹⁴T²³². In particular h ∈ 𝒜(w, Q_T, V_T) (C10 §5).

*Proof.* 𝓘_w = {N₁ ≤ n < N₂}, N₁ := ⌈b^{(w−1)/3}⌉, N₂ := ⌈b^{w/3}⌉, M := M_w = N₂ − N₁ ≥ b^{w/3}(1 − b^{−1/3}) − 1 ≥
(3/4)b^{w/3} − 1 ≥ b^{w/3}/2 (b^{−1/3} ≤ 1/4 and b^{w/3} ≥ 4 for b ≥ 64), so M³ ≥ b^w/8. With n = N₁ + m,
αn³ = P(m) := αm³ + 3αN₁m² + 3αN₁²m + αN₁³, and |Σ_{0≤m<M} e(P(m))| = M|Z(h)| ≥ M/T. C10 Proposition 4.5 with
δ = 1/T ∈ (0, 1], γ₃ = α: some integer 1 ≤ Q ≤ 2²⁴⁰T⁷⁸ has ‖Qα‖ ≤ 2⁷¹¹T²³²M^{−3} ≤ 2⁷¹⁴T²³²b^{−w}. With a the integer
nearest Qα and r := a/Q, |α − r| = ‖Qα‖/Q ≤ ‖Qα‖. ∎ (`check.py` §4: 8M_w³ ≥ b^w exactly for b ∈ {64,…,2¹⁶}, w ≤ 60.)

(Simpler than C10 Lemma 6.1: one polynomial, an interval, no residue classes; only γ₃ is used.)

## 5. Arc mass with position-dependent envelopes

𝒜(w, Q, V), p := ⌈log_b(2Q²)⌉, s := ⌈log_b(2V + 1)⌉ as in C10 §5.

**Lemma 5.1*.** Let g^{(1)},…,g^{(w)} : {0,…,b−1} → [0, 1] with Σ_a g^{(j)}(a) ≤ G for every j, G ≥ 1.
(a) If p + s ≤ w and ω(h) ≤ ∏_{j≤p} g^{(j)}(a_j)·∏_{j>w−s} g^{(j)}(a_j) for all h, then Σ_{h∈𝒜} ω(h) ≤ 4G^{p+s}.
(b) Always Σ_{h∈𝒜} ∏_{j=1}^w g^{(j)}(a_j(h)) ≤ 4G^{p+s}.

*Proof.* (a) C10 Lemma 5.1's argument, which does not involve g, shows: the h ∈ 𝒜 with a given prefix
π = (a₁,…,a_p) have (a₁,…,a_{w−s}) among ≤ 4 strings, each beginning with π, and (a_{w−s+1},…,a_w) arbitrary. So
Σ_{h∈𝒜, prefix π} ω(h) ≤ 4∏_{j≤p} g^{(j)}(π_j)·∏_{j>w−s} Σ_a g^{(j)}(a) ≤ 4∏_{j≤p} g^{(j)}(π_j)·G^s, and summing over π,
Σ_π ∏_{j≤p} g^{(j)}(π_j) = ∏_{j≤p} Σ_a g^{(j)}(a) ≤ G^p. (b) If p + s ≤ w, apply (a) (the dropped factors are ≤ 1).
Otherwise Σ over all h of ∏_j g^{(j)}(a_j) = ∏_{j≤w} Σ_a g^{(j)}(a) ≤ G^w ≤ G^{p+s}. ∎
(`check.py` §3: brute force over all h, seven (b, w, Q, V), random envelopes, both parts.)

## 6. Rationals near the fixed points x_J; the Dirichlet kernel

**Lemma 6.3 (dichotomy, uniform in J).** Let b = 2ᵏ ≥ 8, K ≥ 1, r rational with denominator ≤ b^K, J ∈ {0,…,b − 2}.
(a) bⁱr − x_J ≡ bⁱ(r − x_J) (mod 1) for every i ≥ 0.
(b) If r − x_J is dyadic, bⁱr ≡ x_J (mod 1) for every i ≥ K + 1.
(c) Otherwise ‖bⁱr − x_J‖ ≥ b^{−K−1} for every i ≥ K + 1, and for every 0 < τ ≤ 1/(b + 1), among any K + 2 consecutive
integers i ≥ K + 1 there is one with ‖bⁱr − x_J‖ ≥ τ.
(d) r − x_J is dyadic for at most one J; such a J (called J*) exists iff (b − 1)r is dyadic.

*Proof.* (a) (bⁱ − 1)x_J = J(bⁱ − 1)/(b − 1) ∈ ℤ. The denominator of r − x_J divides q(b − 1) < b^{K+1}
(q ≤ b^K the denominator of r). (b) C10 Lemma 6.2(a) with K + 1, and (a). (c) C10 Lemma 6.2(b), first assertion, and
C10S Lemma 6.2′, both with K + 1 in place of K, and (a). (d) If r − x_J and r − x_{J′} are dyadic, so is
(J − J′)/(b − 1), whose reduced denominator is odd; hence it is an integer and J = J′ (|J − J′| < b − 1). If
r − x_J = d′ is dyadic, (b − 1)r = J + (b − 1)d′ is dyadic. Conversely, if (b − 1)r = j/2^v (j ∈ ℤ), choose
J ∈ {0,…,b−2} with 2^vJ ≡ j (mod b − 1) (2 is invertible mod the odd b − 1); then r − x_J = (j − 2^vJ)/(2^v(b − 1)) is
an integer over 2^v. ∎ (`check.py` §5: every reduced r of denominator ≤ b^K and every J, for (b, K) = (4,1), (4,2),
(4,3), (8,1), (8,2), (16,1), (16,2) and a sample for (64,1), with the extreme τ = 1/(b + 1).)

**Lemma 6.4 (Dirichlet kernel).** For integers D′ ≥ 0, L ≥ 1 and real y,
∏_{i=D′}^{D′+L−1} φ₁(bⁱy) = b^{−L}Σ_{d<b^L} e(−d·b^{D′}y), of modulus ≤ min(1, 1/(2b^L‖b^{D′}y‖)) (read as 1 when b^{D′}y is an integer).
*Proof.* Expanding the product, d = Σ_{l<L} d_{D′+l}b^l runs once over [0, b^L). |Σ_{d<L′}e(−dz)| =
|sin πL′z|/|sin πz| ≤ 1/(2‖z‖). ∎ (`check.py` §6.)

Since bⁱx_J ≡ x_J, the model's middle product is such a kernel: ∏_{i∈𝓜}φ₁(bⁱα − x_J) = ∏_{i∈𝓜}φ₁(bⁱ(α − x_J)).

## 7. The comparison χ − χ_mod

**Standing hypotheses** (all from §0, verified in §9): k ≥ k₀ (so b ≥ 2^{15599}; in particular k ≥ 1197, b ≥ 128,
and (K): G = k ln 2 + 4 ≤ b^{1/1164}); W_low(A, k) ≤ w ≤ b^A. T₀ := b^{m₀}. Then:
- Q_{T₀} = 2²⁴⁰b^{78m₀} ≤ b^{K₁}, V_{T₀} = 2⁷¹⁴b^{232m₀} ≤ b^{K₂} (k ≥ 714);
- p₀ := ⌈log_b(2Q_{T₀}²)⌉ = ⌈481/k + 156m₀⌉ = 156m₀ + 1 and s₀ := ⌈log_b(2V_{T₀} + 1)⌉ ≤ ⌈716/k + 232m₀⌉ = 232m₀ + 1
  (2V + 1 ≤ 3V ≤ 2⁷¹⁶b^{232m₀}); so p₀, s₀ ≤ D and p₀ + s₀ ≤ 388m₀ + 2 ≤ 2D ≤ w;
- for every T ≥ 1: p_T + s_T ≤ (481 + 716)/k + 388 log_b T + 2 ≤ 3 + 388 log_b T (k ≥ 1197);
- D ≥ K₁ + K₂ + 2, D ≥ K₂ + 4, D ≥ K₁ + 1; M′ = w − 2D ≥ (K₁ + 2)⌈c₁k⌉.

Δ_θ(h) := F̂_θ(h) − Σ_J F̂_{θ,J}(h), so χ − χ_mod = Σ_h Δ_θ(h)Z(h).

**7.1 Small sums.** T_j := T₀2^j, 𝓗_j := {h : 1/T_{j+1} ≤ |Z(h)| < 1/T_j} (j ≥ 0). By Lemma 4.6 (T = T_{j+1}),
𝓗_j ⊂ 𝒜(w, Q_{T_{j+1}}, V_{T_{j+1}}). By §3, |Δ_θ(h)| ≤ Γ_θ(h) + Σ_J Γ_{θ,J}(h); each of these b products is of the
form of Lemma 5.1*(b) (envelopes g_θ or g_{x_J}, each with sum G_* ≤ G, Lemma 3.1*). So

  Σ_{h∈𝓗_j}|Δ_θ(h)Z(h)| ≤ (1/T_j)·b·4G^{p+s} ≤ 4bG³·T_{j+1}^κ/T_j,  κ := 388 ln G/ln b ≤ 1/3 by (K),

≤ 4bG³2^{1/3}T_j^{−2/3}; summing, Σ_j ≤ 4·2^{1/3}/(1 − 2^{−2/3})·bG³T₀^{−2/3} ≤ 13.62·bG³b^{−2m₀/3} =: E_small.
(Lemma 5.1*(b) covers T so large that p_T + s_T > w, as in C10 §7.1.) The factor b — the b − 1 model terms — is the
price of summing over all J; it is absorbed by m₀.

**7.2 Large sums.** 𝓗_big := {h : |Z(h)| ≥ 1/T₀}. For h ∈ 𝓗_big, Lemma 4.6 (T = T₀) gives r of denominator
≤ b^{K₁} with |α − r| ≤ b^{K₂−w} (choose the representative of r with |α − r| = ‖α − r‖); so for i ∈ 𝓜
(D ≤ i ≤ w − D − 1), |bⁱ(α − r)| ≤ b^{K₂−D−1}. Write F̂_θ(h) = Edge·Mid, F̂_{θ,J}(h) = Edge·μ_J^{M′}Mid_J with
Edge := ∏_{i∈𝓔}φ₁(bⁱα − θ) (|Edge| ≤ Γ^edge_θ(h)), Mid := ∏_{i∈𝓜}φ₁(bⁱα − θ), Mid_J := ∏_{i∈𝓜}φ₁(bⁱα − x_J).
Apply Lemma 6.3 with K := K₁.

*Model terms that are not dyadic.* If r − x_J is not dyadic: by Lemma 6.3(c) at i = D ≥ K₁ + 1,
‖b^D(r − x_J)‖ ≥ b^{−K₁−1}, so ‖b^D(α − x_J)‖ ≥ b^{−K₁−1} − b^{D+K₂−w} ≥ b^{−K₁−1} − b^{−K₁−2} ≥ b^{−K₁−1}/2
(w − D ≥ D ≥ K₁ + K₂ + 2), and by Lemma 6.4 |μ_J^{M′}Mid_J| ≤ |Mid_J| ≤ b^{K₁+1−M′}. At most b − 1 such J:
together ≤ b^{K₁+2−M′}.

*Case J* exists* (Lemma 6.3(d)). For i ∈ 𝓜 (i ≥ K₁ + 1), bⁱα − x_{J*} ≡ uᵢ := bⁱ(α − r) (mod 1) (Lemma 6.3(a),(b)),
|uᵢ| ≤ b^{K₂−D−1}. With θ″ := θ − x_{J*}: φ₁(bⁱα − θ) = φ₁(uᵢ − θ″) and μ_{J*}φ₁(bⁱα − x_{J*}) = φ₁(−θ″)φ₁(uᵢ). By
Lemma 3.3*, |φ₁(uᵢ − θ″) − φ₁(−θ″)| ≤ πb|uᵢ| and |φ₁(−θ″)φ₁(uᵢ) − φ₁(−θ″)| ≤ |φ₁(uᵢ) − φ₁(0)| ≤ πb|uᵢ|. Telescoping
over the M′ ≤ w middle factors: |Mid − μ_{J*}^{M′}Mid_{J*}| ≤ 2πw·b^{K₂−D}. (This holds for **every** θ: no window.)

*Case no J*.* Let J be nearest to θ: θ = x_J + θ′, |θ′| ≤ 1/(2(b − 1)) (the arcs x_J + [−1/(2(b−1)), 1/(2(b−1))) tile
the circle). r − x_J is not dyadic; by Lemma 6.3(c) with τ = 0.84/b (≤ 1/(b + 1) as b ≥ 6), every K₁ + 2 consecutive
indices of 𝓜 contain an i with ‖bⁱr − x_J‖ ≥ 0.84/b, and since bⁱα − θ = bⁱ(α − r) + (bⁱr − x_J) − θ′,

  ‖bⁱα − θ‖ ≥ 0.84/b − b^{K₂−D−1} − 1/(2(b − 1)) ≥ 1/(3b)                                              (τ)

(C10S §7.2′, (τ): valid for b ≥ 128 when b^{K₂−D−1} ≤ b^{−5}, i.e. D ≥ K₂ + 4). So |φ₁(bⁱα − θ)| ≤ ρ (C10 Lemma 3.2,
θ_C10 = 0). 𝓜 contains N_ρ := ⌊M′/(K₁ + 2)⌋ disjoint blocks of K₁ + 2 consecutive indices: |Mid| ≤ ρ^{N_ρ}.

Hence in both cases |Mid − Σ_J μ_J^{M′}Mid_J| ≤ η′ := 2πw·b^{K₂−D} + ρ^{N_ρ} + b^{K₁+2−M′}, and
|Δ_θ(h)| ≤ η′·Γ^edge_θ(h) on 𝓗_big ⊂ 𝒜(w, Q_{T₀}, V_{T₀}). Γ^edge_θ satisfies the hypothesis of Lemma 5.1*(a)
(p₀ + s₀ ≤ w; prefix digits a₁..a_{p₀} ↔ positions 0..p₀ − 1 ⊂ [0, D); suffix digits ↔ positions in [w − s₀, w) ⊂
[w − D, w); the other factors are ≤ 1). With |Z| ≤ 1:

  Σ_{h∈𝓗_big}|Δ_θ(h)Z(h)| ≤ 4G^{p₀+s₀}·η′ =: E_big.

**Proposition 7.3*.** Under the standing hypotheses, sup_{θ∈ℝ}|χ(θ) − χ_mod(θ)| ≤ E_small + E_big ≤ 2b^{−1.2A−3/2}.
(Every h with Z(h) ≠ 0 is in 𝓗_big or in exactly one 𝓗_j; all bounds are uniform in θ.)

*The numbers.* (K) gives G³ ≤ b^{3/1164} and G^{p₀+s₀} ≤ G^{388m₀+2} ≤ b^{m₀/3+1/582}. Since m₀ ≥ 1.8A + 4,
2m₀/3 ≥ 1.2A + 8/3, so E_small ≤ 13.62·b^{1 + 0.0026 − 1.2A − 8/3} ≤ b^{−1.2A−3/2} (13.62 ≤ b^{0.164}). Each term
of η′ is ≤ b^{−m₀/3−1.2A−2}:
(i) 2πw b^{K₂−D} ≤ 2πb^{A+K₂−D} and D − K₂ = K₁ + 3a + m₀ + 3 ≥ 3A + m₀ + 3 ≥ 2.2A + m₀/3 + 3 (2π ≤ b);
(ii) N_ρ ≥ ⌈c₁k⌉, so ρ^{N_ρ} ≤ exp(−0.04082·17(m₀/3 + 1.2A + 2)k) ≤ exp(−ln 2·(m₀/3 + 1.2A + 2)k) (ln(1/0.96) =
0.0408219… ≥ 0.04082, and 17·0.04082 = 0.69394 ≥ ln 2 = 0.693147);
(iii) M′ ≥ (K₁ + 2)c₁k ≥ K₁ + 4 + m₀/3 + 1.2A.
So E_big ≤ 4·b^{m₀/3+1/582}·3b^{−m₀/3−1.2A−2} = 12b^{1/582−1.2A−2} ≤ b^{−1.2A−3/2}. ∎
(`check.py` §P: these inequalities for A ∈ {1, 1.3, 2, 3.7, 5, 10, 47.2, 100, 1000}, k ∈ {k₀, k₀ + 1, 40000, 10⁶}.)

## 8. Inversion and the main term

**Lemma U* (uniform digit sums, uniform in b, any N).** Let b ≥ 64 be even, N ≥ 4 an integer. For every integer x,
with y := x − c_N,

  |σ_N√(2π)·U_N(x) − e^{−y²/(2σ_N²)}| ≤ ε_U*(N) = 0.2001/N + (1 + 0.7237√N)e^{−0.4111N} + 0.7237√N·2^{1−N}/(N − 1),

and ε_U*(N) ≤ 0.21/N for N ≥ 64.

*Proof.* Let 𝒟(θ) := sin(πbθ)/(b sin πθ) (𝒟(0) := 1); E e(θ(d − (b−1)/2)) = 𝒟(θ) for a uniform digit d (geometric sum),
so E e(θ(Y_N − x)) = 𝒟(θ)^N e(−θy) for all θ (y need not be an integer), and U_N(x) = ∫_{−1/2}^{1/2} E e(θ(Y_N − x))dθ =
∫_{−1/2}^{1/2}𝒟^N cos(2πθy)dθ (𝒟 real and even). This replaces C10S Lemma U (a) and removes its parity hypothesis.
Then |U_N(x) − Γ(y)| ≤ T₁ + T₂ + T₃ exactly as there (θ₀ = 1/(2b), a = π²N(b² − 1)/6), with T₁, T₃ bounded by C10S
Lemma U (c), (e) verbatim: σ_N√(2π)T₁ ≤ 0.2001/N, σ_N√(2π)T₃ ≤ e^{−0.4111N} (these use b ≥ 64, N ≥ 4 only).
*T₂, the change.* On θ₀ ≤ |θ| < 1/b (total length 1/b), 0 ≤ 𝒟 ≤ e^{−0.4111} (C10S (d)); on 1/b ≤ |θ| ≤ 1/2,
|𝒟(θ)| ≤ 1/(2b|θ|), and 2∫_{1/b}^∞(2bθ)^{−N}dθ = 2^{1−N}/(b(N − 1)). So T₂ ≤ b^{−1}(e^{−0.4111N} + 2^{1−N}/(N − 1)), and
σ_N√(2π) = √(πN(b² − 1)/6) ≤ 0.7237·b√N gives σ_N√(2π)T₂ ≤ 0.7237√N(e^{−0.4111N} + 2^{1−N}/(N − 1)): **no factor b**
(C10S bounded T₂ by e^{−0.4111N} on the whole circle and kept b√N, which is not uniform in b). For N ≥ 64:
N(1 + 0.7237√N)e^{−0.4111N} and N·0.7237√N·2^{1−N}/(N − 1) decrease (logarithmic derivatives ≤ 1.5/N − 0.4111 < 0
and = 1.5/N − ln 2 − 1/(N − 1) < 0), and at N = 64 their sum is < 10^{−8} ≤ 0.0099. ∎
(`check.py` §7: every x, b = 64 (N = 4…40, 64, 65, 127, 200), 128, 256, 4096 (N = 4…16), 2¹⁵ (N = 4, 5, 6), odd N
included; N·error ∈ [0.14, 0.155] against N·ε_U*. At b = 2¹⁵, N = 4 C10S's ε_U is 9160, ε_U*(4) = 0.583.)

**Lemma 8.2 (edge average, general).** Let E′ ≥ 1, N ≥ 4, X := E′(b − 1)/2, s ∈ ℤ, y₀ := s − c_{N+E′}, ω any probability on
{0,…,E′(b − 1)}, u, ν₊, ν₋ as in §0 (with this X, N), ε := ε_U*(N). Then
σ_N√(2π)·Σ_v ω(v)U_N(s − v) ∈ [g₀e^{−ν₋} − ε, g₀e^{ν₊} + ε], g₀ := e^{−u}. If e^{−ν₋} > εe^u, then for any two such
laws ω, ω′, R := Σω(v)U_N(s − v)/Σω′(v)U_N(s − v) satisfies

  |R − 1| ≤ (e^{ν₊} − e^{−ν₋} + 2εe^u)/(e^{−ν₋} − εe^u).                                                  (8.3)

*Proof.* C10S §8.3 verbatim with Lemma U* for Lemma U: c_{N+E′} − c_N = X, s − v = c_N + y with y := y₀ + X − v,
|y − y₀| ≤ X, y₀² − 2|y₀|X ≤ y² ≤ y₀² + 2|y₀|X + X²; apply Lemma U* termwise and average. Both sums lie in [L, H]/(σ_N√(2π))
with L = g₀e^{−ν₋} − ε > 0, H = g₀e^{ν₊} + ε, so R − 1 ≤ (H − L)/L, 1 − R ≤ (H − L)/H ≤ (H − L)/L; divide by g₀. ∎
(`check.py` §8: (8.3) at the extreme configurations of 20000 random parameter sets, ratio 1.000000.)

**Proof of the Theorem.** (E′ := 2D, so X = D(b − 1), N = M′ = w − 2D ≥ 64, c_{N+E′} = c_w.) By (2.1) and
Proposition 7.3*, |P(s₃ = s) − (b − 1)ν(s)Σ_vω_s(v)U_N(s − v)| ≤ E_add. U_w(s) = Σ_v U_{2D}(v)U_N(s − v) (w digits =
2D edge + N middle digits), so Lemma 8.2 with ω = ω_s, ω′ = U_{2D} gives |Σ_vω_sU_N(s − v) − U_w(s)| ≤ ε(b, w, s)U_w(s).
Multiply by (b − 1)ν(s) and add. (If ν(s) = 0 the main terms vanish.) ∎

**8.4 Proof of (ii).** Let r := w/N. λ ≤ 10^{−3} gives D² ≤ 10^{−6}w, 2D/w ≤ 2·10^{−6}/D ≤ 2·10^{−9}, r ≤ 1.00000001;
b²/(b² − 1) ≤ 1 + 10^{−9000}; σ_N² = w(b² − 1)/(12r).
- u = 6y₀²r/(w(b² − 1)) ≤ 6.0000001C² ≤ 6.0000001·0.1089·ln w ≤ 0.6534001 ln w, so e^u ≤ w^{0.6534001};
- ν₊ = 12r|y₀|D(b − 1)/(w(b² − 1)) ≤ 12rCD·b/((b + 1)√w) ≤ 12.0000002λ ≤ 0.0121;
- X²/(2σ_N²) = 6rD²(b − 1)/((b + 1)w) ≤ 6.0000001λ² ≤ 0.0061λ; ν₋ ≤ ν₊ + 0.0061λ ≤ 12.0062λ ≤ 0.0121;
- ε_U ≤ 0.21/N ≤ 0.2100001/w; ε_Ue^u ≤ 0.2100001·w^{−0.3465999} ≤ 0.2100001·w^{−1/3}, and as w ≥ 10⁶D² ≥ 3.5·10¹²,
  w^{−0.3465999} ≤ (3.5·10¹²)^{−0.3465999} ≤ 4.6·10^{−5}.
Numerator of ε: ≤ ν₊e^{ν₊} + ν₋ + 2ε_Ue^u ≤ 12.0000002·1.01218λ + 12.0062λ + 0.4200002w^{−1/3} ≤ 24.153λ + 0.4201w^{−1/3}
(e^{0.0121} ≤ 1.01218). Denominator: ≥ 1 − ν₋ − ε_Ue^u ≥ 1 − 0.0121 − 10^{−5} ≥ 0.98789. Quotient ≤ 24.45λ + 0.4253w^{−1/3}.
∎ (`check.py` §8: the exact expression ε(b, w, s) at 110 extreme cases — D up to 10⁸, λ = 10^{−3}, C = 0, 1, 2 and the
largest C allowed — is at most 0.694 times 25λ + 0.43w^{−1/3}.)

**8.5 Proof of (iii).** The n ∈ 𝓘_w in one class mod b − 1 number ⌊M_w/(b − 1)⌋ or ⌈M_w/(b − 1)⌉, so
(b − 1)ν(s) ∈ R(s)·[1 − (b − 1)/M_w, 1 + (b − 1)/M_w], and (b − 1)/M_w ≤ 2b^{1−w/3} (Lemma 4.6's M_w ≥ b^{w/3}/2).
If R(s) ≥ 1: (b − 1)ν(s) ≥ 0.999. By Lemma U* with N = w, y = y₀: y₀²/(2σ_w²) ≤ 6.0000001C² ≤ 0.6534001 ln w, so
σ_w√(2π)U_w(s) ≥ w^{−0.6534001} − 0.21/w ≥ 0.99w^{−0.6534001} (w ≥ 6600), and σ_w√(2π) ≤ 0.7237b√w; so
(b − 1)ν(s)U_w(s) ≥ 0.999·0.99/0.7237·b^{−1}w^{−1.1534001} ≥ 1.36b^{−1}w^{−1.1535}. Then
E_add/((b − 1)ν(s)U_w(s)) ≤ (2/1.36)b^{−1.2A−1/2}w^{1.1535} ≤ 1.48b^{−1.2A−1/2+1.1535A} ≤ 1.48b^{−1/2} (w ≤ b^A).
If R(s) = 0, Lemma 2.0. ∎ (`check.py` §9: the ν bounds exactly for b = 64, 128, w = 7…10.)

## 9. The conditions

Used: k ≥ 1197 (p_T + s_T ≤ 3 + 388 log_b T), k ≥ 716 (K₁, K₂, p₀, s₀), b ≥ 128 ((τ)), b ≥ 64 (Lemmas 3.1*, U*, 4.6,
C10 3.2), and

- **(K)** κ = 388 ln G/ln b ≤ 1/3 with G = k ln 2 + 4, i.e. Φ(k) := k ln 2 − 1164 ln(k ln 2 + 4) ≥ 0. Φ′(k) =
  ln 2·(1 − 1164/(k ln 2 + 4)) > 0 for k ≥ 1674, and the least k ≥ 1197 with Φ(k) ≥ 0 is **k₀ = 15599**
  (`check.py` §P: Φ(15598) < 0 ≤ Φ(15599), and Φ ≥ 0 on [15599, 35599]; monotone beyond). This is the only condition on k
  and it does not involve A: the comparison has one exponent (n³) instead of C10's two, so the L¹ condition is
  G ≤ b^{1/1164} instead of b^{1/2328}, and T₀ = b^{m₀} enters E_small only through T₀^{−2/3}.
- **(W)** W_low(A, k) ≤ w: only for (ii) of §7.2, the non-dyadic middle product ρ^{N_ρ} ≤ b^{−(m₀/3+1.2A+2)}.
- **w ≤ b^A**: only in (i) of §7.2 (the telescoping over ≤ w middle factors, absorbed by D − K₂ ≥ 2.2A + m₀/3 + 3) and in
  the comparison of E_add with w^{−1/2}b^{−1}.
- **λ ≤ 10^{−3}, C ≤ 0.33√(ln w)**: only for the simplified form (ii); the general form needs e^{−ν₋} > ε_Ue^u.

What was chosen: m₀ from A so that E_small ≤ b^{−1.2A−3/2} (target b^{−1.2A}, not b^{−A/2}, so that (iii) holds for C up to
0.33√ln w, where U_w(s) can be as small as w^{−1.15}/b); D from m₀ and A so that D ≥ K₁ + K₂ + 2 (Lemma 6.4) and (i).

## 10. The gap: w₀ ≤ w < W_low(A, k)

**Not proved:** the statement for w below W_low(A, k) ≈ (K₁ + 2)c₁·k·(1 + o(1)) — 41636·log₂ b at A = 1, about
4300A²·log₂ b for large A (for instance a fixed large w and b → ∞). The brief's w₀(A) ≤ w is **not** reached; the corollary's base range is capped at 2^{√(3log₂N/c₃(A))}.

**Exactly what fails.** Only the case "no J*" of §7.2: the bound |Mid| ≤ ρ^{N_ρ} must beat b^{−m₀/3−1.2A−2}, which needs
N_ρ ≫ k. Everything else (§§2–6, 7.1, the J* case, the model terms, §8) holds for every w ≥ 2D + max(64, K₁ + 4 + m₀/3 + 1.2A)
(D, K₁ depend on A only).

**Where the written argument stops (commentary; no necessity is claimed).** Take θ = 1/(2(b − 1)) (the boundary
between the arcs of x₀ and x₁) and α = 1/(b² − 1). Then bⁱα − θ ≡ ∓1/(2(b + 1)) for every i (`check.py` §10), so every
factor of F̂_θ has modulus |φ₁(1/(2(b + 1)))| → 2/π, while (b − 1)α = 1/(b + 1) is not dyadic, so no model term is near
1 (all are ≤ b^{K₁+2−M′}). For the h with h/b^w nearest to α (|α − h/b^w| ≤ b^{−w}, perturbing only the top few
positions), |Δ_θ(h)| ≈ (2/π)^{w−O(1)}. A comparison that bounds |Δ_θ(h)Z(h)| term by term would therefore need (2/π)^w·|Z(h)| ≪ 1/(b√w) for such h, that
is, a bound for |Z(h)| at these frequencies (Z(h) is taken at the rounded frequency, not at the rational itself).
Cancellation in the signed sum over h, or a comparison in L¹(dθ), might avoid this. None of it is attempted. Nothing here says the theorem fails for
small w; and for fixed w (not tending to ∞) a relative error → 0 is impossible anyway (the leading digit of n³ is not
uniform: the mean of s₃ − c_w stays near −b/4 to −b/3 in the samples, the leading digit of n³ having mean about b/4 instead of
b/2; `check.py` §11 and the probes).

**What is proved in that range instead:** nothing beyond the trivial; the weaker statement the argument gives is the
Theorem itself with the hypothesis (W).

## 11. Small bases (no claim)

`check.py` §11 computes the exact law of s₃ on 𝓘_w for b = 8 (w = 9…21, up to 10⁶ values of n) and b = 16 (w = 6…15)
against (b − 1)ν(s)U_w(s) with the exact U_w: the total variation distance is 0.183 → 0.120 (b = 8) and 0.231 → 0.100
(b = 16), with √w·TV roughly constant (0.55 at b = 8; 0.36–0.39 at b = 16 for w ≥ 9): the 1/√w edge effect of
Lemma 8.2, ν₊ ≍ D/√w with D = O(1) at these b. Without the factor (b − 1)ν(s) (the U_w alone) the distance stays ≈ 0.59 at
b = 8 (7 has 3 cube residues), while at b = 16 cubing is a bijection mod 15 and the two models nearly
coincide (the class counts differ by at most one). The director's
probes (b = 32, 64, 128, w = 30…480, sampled) show the same: TV 0.084, 0.042, 0.025 at b = 64, w = 30, 120, 480 (halving
per factor 4 in w), against 0.857 without the cube-residue factor.

## Appendix: what is cited

C10 Lemma 2.1, §4 (Proposition 4.5), Lemma 3.2 (θ_C10 = 0), Lemma 5.1's counting, Lemma 6.2(a) and the first half of
6.2(b), the telescoping inequality; C10S Lemma 6.2′, Lemma U parts (b), (c), (e), §8.3's computation and (τ) of §7.2′.
Standard: finite Fourier inversion on ℤ and on ℤ/b^wℤ, H_n ≤ 1 + ln n, |sin πt| ≥ 2‖t‖. Nothing else.
