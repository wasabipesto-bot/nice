# The central limit theorem for D(n) (PROOF)

*Note 2026-12-15 03:05 UTC: a second reading (`CHECK-B.md`) found the proof as stated, with no gap; its one slip, that
Lemma 12's coefficient 2.42 could be 1.02, is already stated in the text. The coefficient 2.42 is kept, because the
error budget of §4 is computed with it; nothing changes.*

Written 2026-12-12 05:26–05:50 UTC. Checks: `check.py`, output `check_out.txt` (exit 0). Sketch: `SKETCH.md`.

Notation. b ≥ 2^100 with b mod 5 ≠ 1; L = ⌊(b + 3)/5⌋ (`Conj6.LL`); ℓ = ⌊log₂ b⌋; ℒ = ln b. I_b = `Niceness.I b`;
D(n) = `Niceness.distinctLetters b n`, the number of distinct values among all digits of n² and n³.
Φ, φ_G: the standard normal distribution function and density. θ: a real number with |θ| ≤ 1. (x)_k = x(x−1)⋯(x−k+1);
S(r, k): Stirling numbers of the second kind; B_n = Σ_k S(n, k) (Bell numbers). For a finite set A and a function F,
P_A, E_A are the uniform probability and average over A.

The model. For integers b ≥ 2, g ≥ 1, "the (b, g) model" is g independent uniform digits in {0, …, b−1}
(g balls in b boxes); N_mod = number of values that do not occur (empty boxes), O_mod = b − N_mod (occupied).
μ_N(g) := E N_mod = b(1 − 1/b)^g, m(g) := b − μ_N(g), σ_g² := Var N_mod.

**Target constants.** μ_b := m(b) = b(1 − (1 − 1/b)^b), σ_b² := σ_b² of the (b, b) model (the classical occupancy
variance); c₀ := e⁻¹(1 − 2e⁻¹) = 0.097209…

---------------------------------------------------------------------------------------------------------------

## 0. Results

**Theorem A (Kolmogorov bound, general parameters).** Let b ≥ 2^100, b mod 5 ≠ 1, Ω ≥ 1 real, q ≥ 2 an even integer,
ρ ≥ 1 and j ≥ 1 integers, and put (Lean's parameters with σ = 1, top block h = 0)

  λ = (161j + 53ρ + 4)(ℓ + 1) (= `lamE b j ρ 1`),  κ = 26(3j + ρ) + 1 (= `kapE j ρ`),  η = 6λ + 2κ + 13.

Assume
 (A1) q ≥ 4e²Ω²;  (A2) j ≥ e²q and j ≥ ρℒ;  (A3) b^ρ ≥ 5e(q + 1)²(49.28·Ω√b)^q;
 (A4) 3λ + κ + 2 ≤ L;  (A5) η ≤ 0.001·b;  (A6) Ω ≤ 0.15√b and q ≤ 0.24·b.
Then there is an integer g with b − η ≤ g ≤ b and σ_g ≥ 0.3√b such that

  sup_x |P_{I_b}(D(n) ≤ μ_b + xσ_b) − Φ(x)| ≤ 3/b + (6.34·2^−q + 0.66/σ_g)/π + 3.048/Ω + 2η/(σ_g√(2π)) + 2.42η/σ_g²
                                            + (2Ω/π + 0.4)·10e·b^(1−ρ)/σ_g.
(The last term is the cost of centring Z at its mean on R before applying Esseen's lemma, Lemma 9; added after the
check. The coefficient 2.42 is not sharp: 1.02 suffices, §3.)

**Corollary A (the rate).** For every b ≥ 2^100 with b mod 5 ≠ 1 (2^100 ≡ 1 mod 5 itself is excluded; the least
admissible base is 2^100 + 1),

  **sup_x |P_{n∈I_b}(D(n) ≤ μ_b + xσ_b) − Φ(x)| ≤ 180·(ln b)^(2/3)·b^(−1/6).**

(Take Ω = 0.0255·b^(1/6)ℒ^(−2/3), q = 2⌈2e²Ω²⌉, ρ = ⌈0.81q⌉ + 2, j = ⌈ρℒ⌉; §4. At the least admissible base
b = 2^100 + 1 the right side is 0.0292 and the computed bound of Theorem A (with the centring term) is 0.0289, a
1 % margin; `check_out.txt` §3.)

**Corollary A′ (the stated constants).** With μ̃_b = (1 − e⁻¹)b and σ̃_b² = c₀·b the same holds with 180(ln b)^(2/3)b^(−1/6)
+ 1.3/√b. Moreover |μ_b − μ̃_b| ≤ 1 and |σ_b² − c₀b| ≤ 0.7, so σ_b² ~ b·e⁻¹(1 − 2e⁻¹).

**Theorem B (all moments).** For every fixed integer i ≥ 1, as b → ∞ through b mod 5 ≠ 1,
E_{n∈I_b}[((D(n) − μ_b)/σ_b)^i] → E[G^i] (G standard normal). No rate is claimed for B.

So the central limit theorem holds **in distribution with the explicit Kolmogorov rate O((log b)^(2/3)b^(−1/6)) and with
convergence of every fixed moment**; the rate is the method's (§7), the model's own rate is O(b^(−1/2)).

**What is used, exactly.**
- *Machine-checked (Lean package `PUSH24/E/edge`, audited in `AUDIT.md`)*: `Edge.binom_moment` (Occupancy.lean:206),
  `Edge.card_excE_le` (ResonanceK.lean:155), `Edge.card_I_ge` (Roots.lean:84), `Edge.card_partial_le` (Roots.lean:100),
  `Edge.card_block_fibres` (Roots.lean:149), `Edge.block_mod` (Arith.lean:165), `Edge.card_midE` (Arith.lean:171),
  `Edge.distinct_vs_missing` (Roots.lean:227), `Edge.mu_near` (Roots.lean:294), and the definitions `lamE`, `kapE`,
  `excE`, `midE`, `missing`, `GoodFibre` (Defs.lean). Nothing from the unformalised paper proof `E/PROOF.md` is used.
- *Cited from the literature* (two classical facts, §6): Esseen's smoothing inequality; the convergence of moments
  under uniform integrability (only for Theorem B).
- *Proved here*: everything else, including the model's CLT (via real-rootedness, Lemma 2; no occupancy CLT is cited).

---------------------------------------------------------------------------------------------------------------

## 1. The model

**Lemma 1 (law and factorial moments).** In the (b, g) model, P(O_mod = m) = S(g, m)(b)_m / b^g, and for every k ≥ 0
E C(N_mod, k) = C(b, k)(1 − k/b)^g, i.e. E (N_mod)_k = (b)_k(1 − k/b)^g.

*Proof.* A g-tuple with exactly m distinct values is a set of m values and a surjection onto it:
C(b, m)·m!·S(g, m) = (b)_m S(g, m) tuples. C(N, k) counts the k-sets of values that
do not occur; a fixed k-set does not occur with probability (1 − k/b)^g. ∎ (check §1: brute force, 6 cases, all k.)

**Lemma 2 (the occupied count is a sum of independent Bernoulli variables).** Let g ≥ 1, d = min(g, b). There are
p₂, …, p_d ∈ (0, 1) such that O_mod has the law of 1 + ξ₂ + ⋯ + ξ_d with independent ξ_i ~ Bernoulli(p_i).

*Proof.* Put A_g(x) = Σ_m S(g, m)(b)_m x^m. From S(g+1, m) = mS(g, m) + S(g, m−1) and (b)_{m+1} = (b)_m(b − m):
 A_{g+1}(x) = x·A_g′(x) + x·Σ_m S(g, m)(b)_m(b − m)x^m = x[(1 − x)A_g′(x) + bA_g(x)] = x(1 − x)^(b+1)·(A_g(1 − x)^(−b))′
on x < 1. *Claim:* for g ≥ 1, A_g has degree d_g = min(g, b) and d_g simple real zeros, one at 0 and the others < 0.
g = 1: A₁ = bx. Step: let 0 = z₁ > z₂ > ⋯ > z_d be the zeros of A_g (d = d_g) and F = A_g(1 − x)^(−b) on (−∞, 1).
Rolle gives a zero of F′ in each (z_{i+1}, z_i): d − 1 zeros, all negative. Put G = (1 − x)A_g′ + bA_g; its zeros on
(−∞, 1) are those of F′. Coefficient of x^d in G: (b − d)·c_d, c_d > 0 the leading coefficient of A_g.
 – If d < b: F(x) → 0 as x → −∞ (degree d < b) and F(z_d) = 0, F ≢ 0 on (−∞, z_d), so |F| has an interior maximum
   there: one more zero of F′ in (−∞, z_d). So G, of degree exactly d, has d simple negative zeros.
 – If d = b: deg G ≤ b − 1, and G(0) = A_g′(0) = S(g, 1)(b)₁ = b ≠ 0, so G ≢ 0 has exactly its b − 1 Rolle zeros.
In both cases A_{g+1} = xG has degree min(g + 1, b) and simple real zeros, 0 and negative ones. Hence
A_g(x) = c·x·∏_{i=2}^{d}(x + r_i) with r_i > 0, and by Lemma 1, E x^{O_mod} = A_g(x)/A_g(1) = x·∏_{i=2}^{d}((1 − p_i) + p_i x)
with p_i = 1/(1 + r_i). ∎ (check §1: the recurrence and, by exact Sturm sequences, min(g, b) distinct real zeros in
(−∞, 0], for b ≤ 10, g ≤ 14.) [This real-rootedness is, as far as I know, classical (it is the method of Harper 1967
applied to the occupancy polynomial); nothing here depends on that attribution.]

**Lemma 3 (mean and variance).** Let x_t = (1 − 1/b)^t, y_t = (1 − 2/b)^t and f(t) = b(x_t − y_t) − b²(x_t² − y_t)
for real t ≥ 0. Then (a) σ_g² = f(g) = b(b−1)(1−2/b)^g + b(1−1/b)^g − b²(1−1/b)^(2g); (b) for b ≥ 1000 and 0 ≤ t ≤ b,
|f′(t)| ≤ 4.03; (c) for b ≥ 10, |f(b) − c₀b| ≤ 0.7; (d) |μ_b − (1 − e⁻¹)b| ≤ 1 and, for g ≤ b,
|m(g) − μ_b| ≤ b − g; (e) if b ≥ 2^100 and b − g ≤ 0.001b then σ_g² ≥ 0.09b and |σ_g² − σ_b²| ≤ 4.03(b − g).

*Proof.* (a) E N² = E N + E(N)₂ (Lemma 1, k = 1, 2), and b(b−1)y − b²x² + bx = b(x − y) − b²(x² − y).
(b) Put L₁ = −ln(1 − 1/b) ∈ [1/b, 1/b + 1/b²], ε′ = ln((1 − 1/b)²/(1 − 2/b)) = ln(1 + 1/(b(b−2))) ∈ [0, 1/(b(b−2))], so
−ln(1 − 2/b) = 2L₁ + ε′. Differentiating, f′ = 2L₁[b x² + b(b−1)(x² − y)] − b(b−1)ε′y − bL₁x. Since
y/x² = (1 − 1/(b−1)²)^t, 0 ≤ x² − y ≤ x²·t/(b−1)², so the bracket is in [0, b + b·t/(b−1)] ⊂ [0, 2.002b]. Hence
f′ ∈ [−(b−1)/(b−2) − 1.001, 2(1.001/b)(2.002b)] ⊂ [−2.003, 4.008].
(c) With x = x_b, y = y_b: e⁻¹(1 − 1/b) ≤ e^(−1−1/b) ≤ x ≤ e⁻¹ and e⁻²(1 − 4/b) ≤ y ≤ e⁻² (ln(1−u) ∈ [−u−u², −u] for
u ≤ 1/2). Upper: b(x − y) ≤ b(e⁻¹ − e⁻²) + 4e⁻², and x² − y ≥ x²(1 − e^(−b/(b−1)²)) ≥ x²(a − a²/2) with a = b/(b−1)²,
which gives b²(x² − y) ≥ e⁻²b(1 − b/(2(b−1)²)) ≥ e⁻²(b − 0.62); so f(b) ≤ c₀b + 4.62e⁻² ≤ c₀b + 0.63. Lower:
b(x − y) ≥ b(e⁻¹ − e⁻²) − e⁻¹ and b²(x² − y) ≤ e⁻²b³/(b−1)² ≤ e⁻²(b + 2.35); so f(b) ≥ c₀b − 0.69.
(d) The first is `Edge.mu_near` with g = b: −1 ≤ b(1−1/b)^b − b/e ≤ 0. The second: m(g) − μ_b = b(x_b − x_g) and
0 ≤ x_g − x_b = x_g(1 − (1 − 1/b)^(b−g)) ≤ (b − g)/b.
(e) By (b), |σ_g² − σ_b²| ≤ 4.03(b − g) ≤ 0.00403b; by (c), σ_b² ≥ 0.0972b − 0.7; so σ_g² ≥ 0.0931b − 0.7 ≥ 0.09b. ∎
(check §1: (a) exactly; (b) max |f′| = 0.040 on the tested range; (c) the difference tends to 0.0191.)

**Lemma 4 (moments of the model).** Let Z_mod = (N_mod − μ_N(g))/σ_g. For every k ≥ 1 with 2k ≤ eσ_g²:
E Z_mod^(2k) ≤ e·√(2k)·(2k)^k.

*Proof.* By Lemma 2, N_mod − μ_N = −Σ_i X_i with X_i = ξ_i − p_i independent, E X_i = 0, |X_i| ≤ 1, Σ Var X_i = σ_g².
For |X| ≤ 1, E X = 0, v = E X²: E e^(θX) = 1 + Σ_{r≥2} θ^r E X^r/r! ≤ 1 + v(e^|θ| − 1 − |θ|) ≤ exp(v(e^|θ| − 1 − |θ|)).
So for |t| ≤ σ_g: E e^(±tZ_mod) ≤ exp(σ_g²(e^(|t|/σ_g) − 1 − |t|/σ_g)) ≤ exp((t²/2)e^(|t|/σ_g)) ≤ exp(et²/2), using
e^u − 1 − u ≤ (u²/2)e^u. Since t^(2k)z^(2k)/(2k)! ≤ cosh(tz): E Z^(2k) ≤ (2k)!·t^(−2k)·exp(et²/2). Take t² = 2k/e
(≤ σ_g² by hypothesis): E Z^(2k) ≤ (2k)!(e²/(2k))^k ≤ e√(2k)(2k/e)^(2k)(e²/(2k))^k = e√(2k)(2k)^k, by n! ≤ e√n(n/e)^n. ∎
(check §1: exact model moments, b ∈ {30, 60, 100, 200}, k ≤ 6.)

**Lemma 5 (characteristic function of the model).** Let ψ(u) = E e^(iuZ_mod). For |u| ≤ σ_g/2:
|ψ(u) − e^(−u²/2)| ≤ 0.19·|u|³σ_g⁻¹·e^(−0.405u²). Consequently ∫_{−σ_g/2}^{σ_g/2} |ψ(u) − e^(−u²/2)|/|u| du ≤ 0.66/σ_g.

*Proof.* Z_mod = −Σ X_i/σ_g (Lemma 2); the claim is symmetric in u, so take the sum Σ X_i. Put s = u/σ_g, |s| ≤ 1/2,
v_i = p_i(1 − p_i) ≤ 1/4. From e^(iy) = 1 + iy − y²/2 + θ|y|³/6 and E|X_i|³ = v_i(p_i² + (1−p_i)²) ≤ v_i:
E e^(isX_i) = 1 + z_i, z_i = −s²v_i/2 + θ|s|³v_i/6, |z_i| ≤ (7/12)v_i s² ≤ 7/192. Since |log(1 + z) − z| ≤ |z|²/(2(1 − |z|))
≤ 0.519|z|² there, log ψ = Σ z_i + θ·0.519 Σ|z_i|², with Σ z_i = −u²/2 + θ|u|³/(6σ_g) and
Σ|z_i|² ≤ max|z_i|·Σ|z_i| ≤ (7/48)s²·(7/12)u² = (49/576)u⁴/σ_g². So |log ψ(u) + u²/2| ≤ |u|³/(6σ_g) + 0.0442u⁴/σ_g²
≤ 0.19|u|³/σ_g =: ε, and ε ≤ 0.095u² as |u|/σ_g ≤ 1/2. Then |ψ − e^(−u²/2)| = e^(−u²/2)|e^w − 1| with |w| ≤ ε, and
|e^w − 1| ≤ |w|e^|w| ≤ εe^(0.095u²). Integral: 0.19σ_g⁻¹∫u²e^(−0.405u²)du = 0.19·√π/(2·0.405^(3/2))/σ_g = 0.6533/σ_g. ∎
(check §1: exact occupancy laws b = 20, 60, 120 and 30 random Bernoulli sums; the worst ratio left/right is 0.285.)

---------------------------------------------------------------------------------------------------------------

## 2. From the moment lemma to the characteristic function on the covered roots

**Setting.** Fix integers j, ρ ≥ 1, σ_E ≥ 1 (Lean's `σ`), h ≥ 0, and put λ = `lamE b j ρ σ_E` =
(161j + 53ρ + σ_E + 3)(ℓ + 1), κ = `kapE j ρ`, s = λ, m = L − 2 − h, T = m − λ, G = `midE λ κ λ m` (the positions
(2, t), λ + 2λ ≤ t ≤ 2m − κ − 2, and (3, t), 3λ ≤ t ≤ 3m − κ − 2), g = #G. Assume

 (P) 3λ + κ + 2 + h ≤ L.

Then, by `card_midE`, g = 5m − 2κ − 2 − 6λ, and since b mod 5 ≠ 1 gives b ≤ 5L ≤ b + 3:
 **b − (6λ + 2κ + 5h + 12) ≤ g ≤ b − 7**; write η := 6λ + 2κ + 5h + 13 ≥ b − g.
For n put N(n) = `missing b G n` (the number of values v < b at no position of G) and, if g ≥ 1,
Z(n) = (N(n) − μ_N(g))/σ_g.

*Fibres.* For H ≥ 0 and a < b^λ let F(H, a) = {H b^m + a + x b^λ : x < b^T} (b^T elements). A *full block* is an H with
[H b^m, (H + 1)b^m) ⊂ I_b. **R** := the union of F(H, a) over full blocks H and a ∉ `excE b j ρ σ_E`.

**Lemma 6 (one fibre; from `binom_moment`).** Assume (P), and let k ≥ 0 with e²k ≤ j and ρℒ ≤ j. For every full or
not full H, every a < b^λ with a ∉ `excE b j ρ σ_E`:
 |E_{F(H,a)} C(N, k) − C(b, k)(1 − k/b)^g| ≤ 5e^k·C(b, k)·b^(−ρ);  hence |E_F (N)_k − E (N_mod)_k| ≤ 5e^k b^(k−ρ).

*Proof.* `GoodFibre b j ρ σ_E λ T (H b^(λ+T) + a) G` holds: every p ∈ G has p.1 ∈ {2, 3} and λ + 2λ ≤ p.2 (definition
of `midE` with s = λ); p.2 + κ + 2 ≤ 2m = 2(λ + T) for squares and ≤ 3m for cubes; p.2 + 1 ≤ 3m − κ − 1 ≤ 3L ≤ b;
λ + λ + κ ≤ T = m − λ is (P); and (H b^m + a) mod b^λ = a mod b^λ = a (`block_mod`, λ ≤ s), a ∉ `excE`. Apply
`binom_moment` with this fibre, K = j (`hK : K ≤ j`), q = k, ρ ≥ 1: dividing by b^T,
|E_F C(N, k) − C(b, k)(1 − k/b)^g| ≤ C(b, k)[2b^(−ρ)(1 + k/b)^g + 3C(g, j)(k/b)^j]. Now (1 + k/b)^g ≤ e^(kg/b) ≤ e^k, and
for k ≥ 1, C(g, j)(k/b)^j ≤ (gk/b)^j/j! ≤ k^j/j! ≤ (ek/j)^j ≤ e^(−j) ≤ b^(−ρ) (j ≥ e²k, j ≥ ρℒ); for k = 0 both
sides vanish. So the error is ≤ C(b, k)(2e^k + 3)b^(−ρ) ≤ 5e^k C(b, k) b^(−ρ). Multiply by k! and use Lemma 1. ∎
(check §2: the closed-form inequality on a grid.)

**Lemma 7 (central moments on R).** Assume (P), e²q ≤ j, ρℒ ≤ j, R ≠ ∅. For 1 ≤ i ≤ q:
 |E_R Z^i − E Z_mod^i| ≤ 5e^i B_{i+1} b^(i−ρ)/σ_g^i.

*Proof.* R is a disjoint union of fibres of equal size b^T (distinct (H, a) give disjoint sets: H = ⌊n/b^m⌋,
a = n mod b^λ), so E_R is the average of the fibre averages and Lemma 6 holds for E_R. With μ = μ_N(g) ∈ [0, b]:
(N − μ)^i = Σ_r C(i, r)(−μ)^(i−r) Σ_{k≤r} S(r, k)(N)_k, so
|Δ(N − μ)^i| ≤ Σ_r C(i, r) b^(i−r) Σ_{k≤r} S(r, k)·5e^k b^(k−ρ) ≤ 5e^i b^(i−ρ) Σ_r C(i, r)B_r = 5e^i B_{i+1} b^(i−ρ). ∎
(check §2: the three identities and the chain on 300 random cases.)

**Lemma 8 (characteristic functions).** Assume (P), (A1) q ≥ 4e²Ω² (q even, Ω ≥ 1), e²q ≤ j, ρℒ ≤ j,
(A3) b^ρ ≥ 5e(q + 1)²(49.28Ω√b)^q, σ_g ≥ 0.3√b and q ≤ eσ_g². Let ψ_R(u) = E_R e^(iuZ). Then for |u| ≤ Ω:
 |ψ_R(u) − ψ(u)| ≤ (|u|/Ω)·3.17·2^(−q),  hence ∫_{−Ω}^{Ω} |ψ_R − ψ|/|u| du ≤ 6.34·2^(−q).

*Proof.* |e^(iy) − Σ_{i<q}(iy)^i/i!| ≤ |y|^q/q!; apply it under E_R and E_mod (q even, so |Z|^q = Z^q):
|ψ_R(u) − ψ(u)| ≤ Σ_{1≤i≤q} |u|^i|ΔE Z^i|/i! + 2|u|^q E Z_mod^q/q!   (the i = 0 term vanishes; E_R Z^q ≤ E Z_mod^q + |ΔE Z^q|).
By Lemma 7, σ_g ≥ 0.3√b, B_{i+1} ≤ (i+1)^(i+1) and (i+1)^(i+1)/i! ≤ (i+1)e^(i+1):
|u|^i|ΔE Z^i|/i! ≤ 5e(i + 1)(e²|u|/0.3)^i b^(i/2−ρ) ≤ (|u|/Ω)·5e(i + 1)(24.64Ω√b)^i b^(−ρ), and the sum over i ≤ q is
≤ (|u|/Ω)·5e(q + 1)²(24.64Ω√b)^q b^(−ρ) ≤ (|u|/Ω)·2^(−q) by (A3). By Lemma 4 (q ≤ eσ_g²) and q! ≥ √(2πq)(q/e)^q:
2|u|^q E Z_mod^q/q! ≤ (|u|/Ω)·2Ω^q e√q q^(q/2)/q! ≤ (|u|/Ω)(2e/√(2π))(eΩ/√q)^q ≤ (|u|/Ω)·2.169·2^(−q) by (A1). ∎

**Lemma 9 (Kolmogorov distance on R).** Under the hypotheses of Lemma 8 and Ω ≤ σ_g/2:
 Δ_R := sup_x |P_R(Z ≤ x) − Φ(x)| ≤ (6.34·2^(−q) + 0.66/σ_g)/π + 3.048/Ω + (2Ω/π + 0.4)·10e·b^(1−ρ)/σ_g,
and the same bound holds for P_R(Z < x).

*Proof.* [E] needs a distribution with vanishing expectation, and E_R Z need not vanish. Put ε := E_R Z and
Z′ := Z − ε. Since E Z_mod = 0, Lemma 7 with i = 1 gives |ε| ≤ 5e·B₂·b^(1−ρ)/σ_g = 10e·b^(1−ρ)/σ_g. Apply [E] to
F = P_R(Z′ ≤ ·) (expectation 0) and G = Φ (|G′| ≤ 1/√(2π), γ(u) = e^(−u²/2), γ(0) = 1, γ′(0) = 0, F − G → 0 at ±∞),
cutoff Ω: sup|F − Φ| ≤ π⁻¹∫_{−Ω}^{Ω}|ψ_{Z′}(u) − e^(−u²/2)|/|u| du + 24/(π√(2π)Ω). Now ψ_{Z′}(u) = e^(−iuε)ψ_R(u), so
|ψ_{Z′} − e^(−u²/2)| ≤ |ψ_R − ψ| + |ψ − e^(−u²/2)| + |u||ε|; use Lemma 8, Lemma 5 (|u| ≤ Ω ≤ σ_g/2) and
∫_{−Ω}^{Ω}|ε|du = 2Ω|ε|; 24/(π√(2π)) = 3.0477. Finally P_R(Z ≤ x) = F(x − ε) and |Φ(x − ε) − Φ(x)| ≤ |ε|/√(2π) ≤ 0.4|ε|.
For "<" take left limits (Φ is continuous). ∎

---------------------------------------------------------------------------------------------------------------

## 3. From R to I_b: the uncovered roots and the edge

**Lemma 10 (covering).** Under (P): #(I_b ∖ R) ≤ (2b^(−1−h) + b^(−σ_E))·#I_b.

*Proof.* A root outside every full block lies in a block not contained in I_b: at most 2b^m of them
(`card_partial_le`), and #I_b ≥ b^(L−1) = b^(1+h)·b^m (`card_I_ge`). A full block is the disjoint union of the fibres
F(H, a), a < b^λ (`card_block_fibres` with s = λ); the excluded ones are the a ∈ `excE`, at most b^(λ−σ_E) of them
(`card_excE_le`: #excE·b^σ_E ≤ b^λ), i.e. a fraction ≤ b^(−σ_E) of every full block. ∎

**Lemma 11 (the edge is a deterministic sandwich).** For n ∈ I_b: D_mid(n) ≤ D(n) ≤ D_mid(n) + η, D_mid := b − N.

*Proof.* `distinct_vs_missing` (its hypothesis on G: (2, t) with t ≤ 2m − κ − 2 < 2L − 1 and (3, t) with
t ≤ 3m − κ − 2 < 3L − 2, as m ≤ L − 2) gives b − N ≤ D and D + g ≤ (b − N) + b; and b − g ≤ η. ∎

**Lemma 12 (Gaussian comparison).** For r > 0, c ∈ ℝ: sup_x |Φ(rx + c) − Φ(x)| ≤ |c|/√(2π) + |r − 1|/(min(r, 1)√(2πe)).

*Proof.* |Φ(rx + c) − Φ(rx)| ≤ |c| sup φ_G. |Φ(rx) − Φ(x)| ≤ |r − 1||x|·φ_G(min(r, 1)|x|) ≤ |r − 1|/min(r, 1)·sup_y yφ_G(y),
and sup yφ_G(y) = φ_G(1) = 1/√(2πe). ∎

**Proof of Theorem A.** Take σ_E = 1, h = 0 in §2: λ, κ, η are as in Theorem A ((P) is (A4)). Then b − g ≤ η ≤ 0.001b
(A5), so by Lemma 3(e) σ_g ≥ 0.3√b and |σ_g² − σ_b²| ≤ 4.03η; (A6) gives Ω ≤ 0.15√b ≤ σ_g/2 and q ≤ 0.24b ≤ eσ_g²;
(A1)–(A3) are Lemma 8's remaining hypotheses (e²q ≤ j and ρℒ ≤ j are (A2)). R ≠ ∅ by Lemma 10. So Lemma 9 gives Δ_R.

Fix x, put y = μ_b + xσ_b. On R, by Lemma 11, {D_mid ≤ y − η} ⊂ {D ≤ y} ⊂ {D_mid ≤ y}, and
{D_mid ≤ z} = {N ≥ b − z} = {Z ≥ (m(g) − z)/σ_g}, so |P_R(D_mid ≤ z) − Φ((z − m(g))/σ_g)| ≤ Δ_R (using 1 − Φ(w) = Φ(−w)
and the "<" form of Lemma 9). Hence |P_R(D ≤ y) − Φ((y − m(g))/σ_g)| ≤ Δ_R + η/(σ_g√(2π)). Now
(y − m(g))/σ_g = rx + c with r = σ_b/σ_g, |c| = |μ_b − m(g)|/σ_g ≤ η/σ_g (Lemma 3(d)), and
|r − 1| = |σ_b² − σ_g²|/(σ_g(σ_b + σ_g)) ≤ 4.03η/σ_g² ≤ 0.045, so by Lemma 12
|P_R(D ≤ y) − Φ(x)| ≤ Δ_R + 2η/(σ_g√(2π)) + (4.03/0.955)η/(σ_g²√(2πe)) ≤ Δ_R + 2η/(σ_g√(2π)) + 2.42η/σ_g²
(1.02η/σ_g² would do; 2.42 is kept, not sharp).
Finally |P_{I_b}(A) − P_R(A)| ≤ #(I_b ∖ R)/#I_b ≤ 2/b + 1/b (Lemma 10) for every event A. ∎

---------------------------------------------------------------------------------------------------------------

## 4. Proof of Corollaries A and A′

Let ℒ = ln b ≥ 69.31, B₁ = b^(1/6)ℒ^(−2/3) (increasing for ℒ ≥ 4; B₁ ≥ 6160 at b = 2^100), Ω = 0.0255B₁ ≥ 157,
q = 2⌈2e²Ω²⌉, ρ = ⌈0.81q⌉ + 2, j = ⌈ρℒ⌉. Sizes: 4e²Ω² ≤ q ≤ 4e²Ω² + 4 ≤ 29.6Ω²; ρ ≤ 0.81q + 3 ≤ 24Ω²;
j ≤ ρℒ + 1 ≤ 24.01Ω²ℒ; ℓ + 1 ≤ ℒ/ln 2 + 1 ≤ 1.4572ℒ. Hypotheses of Theorem A:
- (A1) by construction. (A2) j ≥ ρℒ ≥ 0.81·69.3q ≥ e²q.
- (A3) ln of the right side ≤ ln(5e) + 2ln(q + 1) + q(ln 49.28 + ln Ω + ℒ/2) ≤ 2.61 + 2ln(q + 1) + q(3.898 + 2ℒ/3) (Ω ≤ b^(1/6));
  the left is ρℒ ≥ (0.81q + 2)ℒ; the difference is ≥ q(0.1433ℒ − 3.898) + 2ℒ − 2.61 − 2ln(q + 1) ≥ 6.03q − 2ln(q+1) > 0.
- Sizes of the edge: 161j + 53ρ + 4 ≤ 3866Ω²ℒ + 1272Ω² + 4 ≤ 3885Ω²ℒ, so λ ≤ 5662Ω²ℒ²; κ = 78j + 26ρ + 1 ≤ 1883Ω²ℒ ≤ 27.2Ω²ℒ²;
  **η ≤ 34,030·Ω²ℒ² = 22.13·b^(1/3)ℒ^(2/3)**.
- (A5) η ≤ 0.001b ⟸ b^(2/3) ≥ 22,130ℒ^(2/3) ⟸ b ≥ 3.3·10⁶·ℒ: true. (A4) 3λ + κ + 2 ≤ η/2 ≤ 0.0005b ≤ (b − 1)/5 ≤ L.
- (A6) Ω ≤ b^(1/6) ≤ 0.15√b; q ≤ 29.6b^(1/3) ≤ 0.24b.
The bound of Theorem A, with σ_g ≥ 0.3√b: 3.048/Ω = 119.53ℒ^(2/3)b^(−1/6); 2η/(σ_g√(2π)) ≤ 2·22.13/(0.3·2.5066)·ℒ^(2/3)b^(−1/6)
= 58.86ℒ^(2/3)b^(−1/6); 2.42η/σ_g² ≤ 595ℒ^(2/3)b^(−2/3); 0.66/(πσ_g) ≤ 0.71b^(−1/2); 6.34·2^(−q)/π ≤ 2^(−700000); 3/b;
and the centring term (2Ω/π + 0.4)·10e·b^(1−ρ)/σ_g ≤ (b + 1)·28·b^(1−ρ) ≤ b^(3−ρ) ≤ b^(−5·10⁵) (Ω ≤ b^(1/6), σ_g ≥ 1,
ρ ≥ 0.81q ≥ 0.81·4e²·157² ≥ 5.9·10⁵). The last five are ≤ 0.01ℒ^(2/3)b^(−1/6) together for b ≥ 2^100. Total ≤ 178.4·ℒ^(2/3)b^(−1/6) ≤ 180ℒ^(2/3)b^(−1/6). ∎
(check §3 recomputes every hypothesis and the bound with the exact ceilings for b = 2^k·{1, 1.5, 1.999},
100 ≤ k ≤ 3000: all hold, bound/(ℒ^(2/3)b^(−1/6)) = 178.2 at 2^100, decreasing to 177.3.)

*Corollary A′.* By Lemma 3(c), σ_b² ≥ c₀b − 0.7 ≥ 0.0961b. P(D ≤ μ̃ + xσ̃) = P(D ≤ μ_b + x′σ_b) with
x′ = r̃x + c̃, r̃ = σ̃/σ_b, c̃ = (μ̃ − μ_b)/σ_b; |c̃| ≤ 1/(0.31√b), |r̃ − 1| ≤ 0.7/σ_b² ≤ 7.3/b. Lemma 12 adds
≤ 0.4/(0.31√b) + 2·7.3/(b√(2πe)) ≤ 1.3/√b. ∎

---------------------------------------------------------------------------------------------------------------

## 5. Proof of Theorem B (moments)

Let W = (D − μ_b)/σ_b on I_b. Theorem A gives W ⇒ G. By the moment-convergence theorem [B] it suffices to show,
for each k ≥ 1, sup_{b ≥ b₀(k)} E_{I_b} W^(2k) < ∞. Fix k and take (§2) ρ = k + 1, σ_E = 2k, h = 2k,
j = ⌈max(2e²k, (k + 1)ℒ)⌉, q = 2k. Then λ, κ, η = O_k(log² b), so for b ≥ b₀(k): (P) holds, η ≤ 0.001b (hence
σ_g ≥ 0.3√b, Lemma 3(e)), and 2k ≤ eσ_g².
- Off R: |W| ≤ b/σ_b ≤ 3.3√b and #(I_b ∖ R)/#I_b ≤ 2b^(−1−2k) + b^(−2k) ≤ 3b^(−2k) (Lemma 10): contribution
  ≤ 3·3.3^(2k)·b^(−k) → 0.
- On R: by Lemma 11 and Lemma 3(d), W = −(σ_g/σ_b)Z + δ with |δ| ≤ (η + |m(g) − μ_b|)/σ_b ≤ 2η/σ_b → 0, and σ_g/σ_b ≤ 2.
  So E_R W^(2k) ≤ 2^(2k−1)(4^k E_R Z^(2k) + δ_max^(2k)), and by Lemma 7 (e²·2k ≤ j, ρℒ ≤ j) and Lemma 4:
  E_R Z^(2k) ≤ e√(2k)(2k)^k + 5e^(2k)B_{2k+1}b^(2k−ρ)/(0.09b)^k = e√(2k)(2k)^k + O_k(b^(−1)).
Hence sup E_{I_b} W^(2k) < ∞, and E W^i → E G^i for every i (take 2k ≥ i + 1). ∎

---------------------------------------------------------------------------------------------------------------

## 6. Cited (exact statements)

[E] **Esseen's smoothing inequality.** Feller, *An Introduction to Probability Theory and Its Applications*, Vol. II,
2nd ed. (1971), §XVI.3, Lemma 2 (quoted from memory, no library offline): *Let F be a probability distribution with
vanishing expectation and characteristic function φ. Suppose that F − G vanishes at ±∞ and that G has a derivative
g such that |g| ≤ m. Finally, suppose that g has a continuously differentiable Fourier transform γ such that
γ(0) = 1 and γ′(0) = 0. Then for all x and T > 0*
 |F(x) − G(x)| ≤ (1/π)∫_{−T}^{T} |φ(t) − γ(t)|/|t| dt + 24m/(πT).
(Used once, Lemma 9, with G = Φ, g = φ_G, m = 1/√(2π), γ(t) = e^(−t²/2), and F the law of Z − E_R Z under P_R; the
first version applied it to Z itself, whose mean is not 0 — a GAP found by the check, repaired in Lemma 9.)

[B] **Moments under uniform integrability.** Billingsley, *Probability and Measure*, 3rd ed. (1995), Theorem 25.12 and
its Corollary: if X_n ⇒ X and sup_n E|X_n|^(r+ε) < ∞ for some ε > 0, then E|X|^r < ∞ and E X_n^r → E X^r.
(Used only for Theorem B.)

Not cited, proved instead: the occupancy CLT (Rényi 1962; Kolchin–Sevast'yanov–Chistyakov, *Random Allocations*,
1978; Englund 1981 gives sup|·| ≤ C/σ for the model). Our Lemmas 2, 4, 5 give the model's characteristic-function
estimate directly; with Esseen they give the model's Kolmogorov distance ≤ 0.66/(πσ_g) + O(1/σ_g) as a by-product.

---------------------------------------------------------------------------------------------------------------

## 7. Where the edge went, and why the exponent is 1/6

The edge is handled deterministically (Lemma 11): D differs from the middle count b − N by at most η = b − g positions'
worth, for *every* root, and the centring μ_b is the same for every fibre (no fibre-dependent centring is needed). The
price is η/σ_b in the Kolmogorov distance. But η is not O(log² b) here: the moment transfer of order q needs ρ ≈ 0.81q
(to beat the normalisation σ^(−q) ≈ b^(−q/2) and the Taylor growth), and the moment lemma needs j ≥ ρ ln b (the
Bonferroni tail e^(−j) ≤ b^(−ρ)); Lean's λ is linear in j, so **η ≈ 6λ ≈ 3.4·10⁴·Ω²(ln b)²** (q ≈ 30Ω²). The
Esseen cutoff Ω costs 3/Ω and needs q ≈ 30Ω². Balancing 3/Ω against η/σ_b ≈ 10⁵Ω²(ln b)²/√b gives Ω ≈ b^(1/6)(ln b)^(−2/3)
and the rate (ln b)^(2/3)b^(−1/6). **If the edge had grown faster than this (λ of order √b for Ω → ∞) the route would
fail; it does not, because λ is linear in j and j only logarithmic in b per unit of Ω².** The route would give
O(b^(−1/2+ε)) if E1 held with an edge independent of j (λ = O(log² b) for all j ≤ √b), which is not proved.

What is lost and what is genuine: the edge's true effect on D is an O(η) *mean shift* plus fluctuations of order √η
(the probe at b ≤ 60 sees the mean 0.04–0.26 below the model over all digits); for the CLT only o(√b) matters.

## 8. Not proved

1. A rate better than (ln b)^(2/3)b^(−1/6); the model's O(b^(−1/2)) is not reached (§7).
2. A rate in Theorem B (moments): the proof is qualitative through [B]; a rate O_i(η/√b + 1/√b) is extractable from
   Lemma 7 with the model's cumulants but is not written out.
3. Local limit theorem (P(D = k) ≈ φ_G(·)/σ_b): not attempted; moments of order q ≲ b^(1/3) cannot see single values.
4. Large deviations (e.g. P(D = b), niceness): out of reach, as in `E/PROOF.md` §6.3.
5. Small bases: everything is for b ≥ 2^100 (inherited from the Lean lemmas); the probe at b ≤ 60 tests conclusions only.
6. The same CLT for N_A, A ≠ {0} (values occurring exactly r times): Lean's `binom_moment` covers A = {0} only.
