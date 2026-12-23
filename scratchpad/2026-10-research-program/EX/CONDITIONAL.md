# EX-C: the conditional theorem "Lemma F′ ⇒ nice numbers exist", written out

Written 2026-12-23 05:52 UTC by prover EX-C, alone. Paper = the local read-only clone of `github.com/zeolite311/Nice3-proof`
(commit `389b0ab`), `paper/Conjecture_3.md`, cited as "§k, line n". Labels: **[V]** verified by me (how stated);
**[R]** read only; **[S]** a source's claim, unchecked by me; **[J]** my judgement.
*The two corrections of the referee's report (`EX/REFEREE-CONDITIONAL.md`, verdict 1 (a), (b)) were applied after the report; the refereed text is `EX/c/CONDITIONAL-refereed-2026-12-23.md`.*

## Verdict (five lines)

1. **PROVED CONDITIONALLY** (as a written argument; no step is papered over, no gap found in the chain itself).
2. Hypothesis H1 = **Lemma F′(c\*, K, η)** of §2 with c\* = 5·10⁻¹⁸, K = 3, η_b = (log b)^(−1/4): a *product-only* form (no
   exterior or end test inside it; a fixed K, not every K), averaged over n ∈ A_b. It is open (EX-A: not provable by the paper's §§11–15; not refuted at b ≤ 29).
3. H2 = **Lemma 2** (full-permutation rational phases) as checked once by EX-B; I re-verified R1, the large-sieve step D2
   and the application repair (atypical D′), not S1–S6/D1. Only o(b) is needed from it, not o(1).
4. H3 = the paper's §8 (1), §8 (3a), §10 (2e), §10 (3e) (read once by our reader, never line by line), and §17 (3), (5)
   and the proofs of (4), (6) (read line by line by our reader; re-read by me, with the extension to complex
   low-weight factors checked line by line here). §§11–16 are **not** used.
5. Conclusion: for every sufficiently large admissible prime power b, #nice ≥ (1 − o(1))·(b − 1)·b!/b^b·|A_b| (the
   uniform model's count), so a nice number exists; every o(1) is traced in §5.

## 0. Notation (all from the paper's §1 and §17 unless marked)

- b an admissible prime power (b mod 5 ≠ 1, b mod 4 ≠ 3), L = ⌈b/5⌉, N = b^L, p = L/b. e(x) = exp(2πix). [b] = {0,…,b−1}.
- A_b = {n ∈ I_b : n²(n + 1) ≡ b(b − 1)/2 (mod b − 1)} (§1, line 9). Probabilities and E are for n uniform on A_b.
  On I_b the digit lengths of n² and n³ are constant (their sum is b and each is nondecreasing in n) [V, by hand], so the
  b − L exterior positions and the L middle positions form fixed index sets.
- Middle digits z_i = cube digit L + i, 0 ≤ i < L. X = the exterior digits are pairwise distinct; on X, D = D(n) the L
  unused labels; X_D = X ∩ {D(n) = D}. n is **nice** iff X holds and (z_0,…,z_(L−1)) is a bijection onto D.
- 1_bij^D(z) = 1[(z_0,…,z_(L−1)) is a bijection onto D]. Then #nice/|A_b| = Σ_D E[1_(X_D)·1_bij^D].
- Flatness: for φ : [b] → ℂ, **F(φ) = sup_(β∈ℝ) |mean_(d<b) φ(d) e(βd)|** (β = 0 included, so the mean counts).
- Shifted weights (§17, line 1551): w_j(φ) = sup_(0≤t≤1) |mean_(d<b) φ(d) e(−(j + t)d/b)|, **W(φ) = Σ_(j<b) w_j(φ)**.
- Paper constants (§17, lines 1487–1489): C = 10⁸, Q = ⌊e^(Cb)⌋, s = ⌈10Cb/log b⌉, g = ⌈.01L⌉, w₁ = ⌊.02L⌋, G = w₁ + s,
  σ = 10⁻¹⁴, τ = 10⁻¹⁷. Θ = reduced fractions mod 1 with denominator ≤ Q coprime to b, 0 included.
- y = M_G = the middle digits G,…,L−G−1 read as an integer, m = L − 2G digits, V = b^m; e = the 2G other middle digits
  (the two G-digit ends). For large b, m ≥ 0.19b and G ≤ .03L [V, arithmetic: s = O(b/log b)].
- Π_y F(e, y) = Σ_(θ∈Θ) e(θy)·mean_(y′<V) F(e, y′) e(−θy′) (§17, line 1501): acts on y only, e held fixed.
- 𝒟 = {D : |D| = L, max_(1≤j<b) |mean_(d∈D) e(jd/b)| ≤ b^(−1/4)} (§17, lines 1468–1471).

## 1. The theorem

**Conditional Theorem.** Assume H1, H2, H3 (§2). Then, as b → ∞ through admissible prime powers,

    #{n ∈ A_b : n nice} ≥ (1 − o(1))·(b − 1)·(L!/b^L)·Pr(X)·|A_b| = (1 − o(1))·(b − 1)·(b!/b^b)·|A_b|,

the second form by §8 (1). Since (b − 1)b!/b^b·|A_b| ≥ e^(−b)·b^(L−O(1)) → ∞, a nice number exists for every large
admissible prime power b.

## 2. The hypotheses, exactly

**H1: Lemma F′(c\*, K, η)** with c\* = τ/2 = 5·10⁻¹⁸, K = 3, η_b = (log b)^(−1/4). *There is b₀ such that for every admissible
prime power b ≥ b₀ the following holds. Let φ_j (j running over the canonical digit positions of n² and of n³) be
functions [b] → ℂ with |φ_j| ≤ 1. Suppose a set 𝒥 of cube positions L + i with .01L ≤ i < .99L has |𝒥| ≥ c\*L and
F(φ_j) ≤ η_b for j ∈ 𝒥. Then |E_(n∈A_b) ∏_j φ_j(digit_j(n², n³))| ≤ e^(−Kb).*

Remarks [J]. (a) This is weaker than the brief's F′ in three ways: one K (any K > 1 + 2.2·ln 2 ≈ 2.53 works, §5), one c,
and product tests only (the exterior and end tests are reduced to products below). (b) It is true in the uniform-digit
model: there the average is at most η_b^(c\*L) = e^(−ω(b)). (c) It is strictly beyond the paper's §15, which needs
per-digit U^j norms ≤ b^(−a₀) for j ≤ 10¹³; EX-A shows the paper's route cannot reach it.

**H2: Lemma 2 (EX-B's checked form, `EX/LEMMA2-CHECK.md` §1).** *Fix C > 0, μ > 0. There are ε₀ = ε₀(C, μ) > 0 and δ(b) → 0
such that for all b and all E ⊆ [b] with |E| = M ≥ μb and max_(1≤h<b) |φ_E(h/b)| ≤ ε₀ (φ_E(t) = M⁻¹Σ_(d∈E) e(td)):
Σ_(θ∈Θ, (b−1)θ∉ℤ) |E_σ e(θS_σ)| ≤ δ(b), σ a uniform bijection {0,…,M−1} → E, S_σ = Σ_j b^j σ(j).* Used with C = 10⁸,
μ = 1/6. Only δ(b) = o(b) is needed (§4 step 5). Status: one checker (EX-B, by reading, plus exact experiments that
cannot reach the asymptotic regime). I re-verified: R1 (the real-frequency bound, via the L²-truncated expansion; my
derivation is the same as Lemma B (iii) below applied to 1_E) [V, by hand]; D2 = the large-sieve bound used again in
step 5 below [V, by hand]; the application to D′ (step 5) [V, by hand]. S1–S6 and D1: [R] (EX-B's [V]).

**H3: statements of the paper used** (our reader's status from `Z3/READING-PAPER.md` §3 in brackets).
- §8 (1), line 618: Pr(X) = (b)_(b−L)/b^(b−L)·(1 + O(b^(−1/9))), on A_b (line 612 allows the class) [read once].
- §8 (3a), lines 717–720: Pr(sup_θ |b⁻¹Σ_d g_D(d)e(θd)| > C√(log b/b) | X) = O(b^(−A₀)). Hence Pr(D ∈ 𝒟 | X) = 1 − o(1):
  for 1 ≤ j < b, mean_(d∈D) e(jd/b) = (b/L)(1 − p)·b⁻¹Σ_d g_D(d)e(jd/b) since Σ_d e(jd/b) = 0 [V, by hand] [read once].
- §10 (2e), line 1011: for w ∈ [.01L, .03L] and any test 0 ≤ Ψ ≤ 1 of (D, the two w-digit ends W):
  E[1_X Ψ(D, W)] = E[1_X Ψ(D, W\*)] + e^(−ω(b)), W\* independent uniform digits; valid on A_b (lines 1021) [read once].
- §10 (3e), line 1017 = §17 (2), line 1511: |E[1_(X_D) Φ(V_w) e(κM_w/A)]| ≤ b^(O(1))4^b E⁻¹ if e^b ≤ E ≤ N^(10⁻⁹),
  H(κ) > E^50000, any complex Φ with |Φ| ≤ 1 (line 1514) [read once].
- §17 (3), lines 1520–1524 (cut lemma), (5), lines 1541–1543, and the proofs of (4) and (6), lines 1545–1573 [line by
  line by our reader; re-read by me; the cut lemma re-derived by me: the greedy witnesses are disjoint, total length
  < |I|/σ per side, so < .002L bad cuts among ≈ .01L offered when |I| < τL [V, by hand]].
- Standard tools: the large sieve inequality Σ_r |Σ_(0≤n<X) a_n e(nα_r)|² ≤ (X + δ⁻¹)Σ|a_n|² for δ-separated α_r;
  Hoeffding's inequality for sampling without replacement (Hoeffding 1963, Thm. 4; or the bounded-increment argument
  the paper writes out at line 313).

## 3. Lemma B (the uniform decomposition, step 2 of the brief), with constants

**Lemma B** [V, proof below; numerical sanity check in `EX/c/decomp.py`, `decomp.out`: every inequality holds at
b = 61, 101 for random, single-character, two-character and interval alphabets]. Let v : [b] → ℂ, |v| ≤ 1,
0 < ε ≤ 1/2. Put v̂(h) = mean_d v(d)e(−hd/b), Spec = {h : |v̂(h)| ≥ ε}, k = |Spec|, ρ = ε/π,
B = {x ∈ ℤ/b : ‖hx/b‖ ≤ ρ ∀h ∈ Spec}, s(d) = |B|⁻¹Σ_(x∈B) v(d − x), r = v − s. Then
(i) |s| ≤ 1, |r| ≤ 2; (ii) W(s) ≤ (4 + log b)·(2π/ε)^(ε⁻²/2); (iii) F(r) ≤ 2ε(6 + 2 log(1/ε)).

*Proof.* (i) s is an average of values of v. (ii) k ≤ ε⁻² since Σ_h|v̂(h)|² = mean|v|² ≤ 1. |B| ≥ b(ρ/2)^k: split the
torus T^k into ⌈1/ρ⌉^k ≤ (2/ρ)^k boxes of side ≤ ρ; some box holds ≥ b(ρ/2)^k of the points (hd/b)_(h∈Spec); for a fixed
d₀ in it, the distinct d − d₀ lie in B. ŝ(h) = v̂(h)μ̂(h) with μ̂(h) = |B|⁻¹Σ_(x∈B) e(−hx/b), and Σ_h|μ̂(h)|² = b/|B|
(Parseval), so ‖ŝ‖₁ ≤ ‖v̂‖₂‖μ̂‖₂ ≤ (b/|B|)^(1/2) ≤ (2/ρ)^(k/2) ≤ (2π/ε)^(ε⁻²/2). With Kₜ(x) = mean_(d<b) e(xd/b),
|K(x)| ≤ min(1, 1/(2b‖x/b‖)). For h − j ≡ k (mod b), k ∈ (−b/2, b/2], t ∈ [0, 1]: |K(h − j − t)| ≤ 1 if |k| ≤ 1 and
≤ 1/(2(|k| − 1)) otherwise. Hence Σ_j sup_t |K(h − j − t)| ≤ 3 + Σ_(m≤b/2) 1/m ≤ 4 + log b, and
W(s) ≤ Σ_h|ŝ(h)|·Σ_j sup_t|K(h − j − t)| ≤ (4 + log b)‖ŝ‖₁.
(iii) For h ∈ Spec, |1 − μ̂(h)| ≤ max_(x∈B)|1 − e(hx/b)| ≤ 2πρ = 2ε; for h ∉ Spec, |v̂(h)| < ε and |1 − μ̂| ≤ 2. So
sup_h|r̂(h)| ≤ 2ε, and Σ_h|r̂(h)|² = mean|r|² ≤ 4. Write bβ = j + t. Then mean_d r(d)e(−βd) = Σ_h r̂(h)K(h − j − t).
With H = ⌈ε⁻²⌉ + 1: the terms |k| ≤ H give ≤ 2ε(4 + log H) ≤ 2ε(5 + 2 log(1/ε)); the terms |k| > H give, by Cauchy–Schwarz,
≤ 2·(Σ_(|k|>H) 1/(4(|k| − 1)²))^(1/2) ≤ 2(2(H − 1))^(−1/2) ≤ √2·ε. Sum ≤ 2ε(6 + 2 log(1/ε)). □

**Use.** ε_b = (log b)^(−1/3). For every D, ψ (below) apply Lemma B to v_ψ. Then, uniformly in D and ψ:
F(r/2) ≤ ε_b(6 + (2/3)log log b) ≤ η_b, and log W(s) ≤ ½(log b)^(2/3)(log 2π + ⅓ log log b) + log(4 + log b) = o(log b),
so **W(s) ≤ b^(σ/4)** for b ≥ b₁ [V, arithmetic]. (The outside model's rank ε⁻²/radius cε claim and F(r) ≪ ε log(1/ε) are
confirmed with these constants; the liaison had skimmed the F(r) step.)

## 4. The proof

Fix D ∈ 𝒟 (atypical D are dropped at the end; all terms are ≥ 0). For ψ ∈ T^D put v_ψ(d) = 1_D(d)e(ψ_d).

**Step 1 (torus formula; order of operations)** [V, by hand]. For a middle word z with N_a = #{i : z_i = a}:
∏_i v_ψ(z_i) = 1[all z_i ∈ D]·e(Σ_a N_aψ_a), and ∫_(T^D) e(Σ_a (N_a − 1)ψ_a)dψ = 1[N_a = 1 ∀a ∈ D]. As Σ_a N_a = L = |D|
when all z_i ∈ D, this is 1_bij^D(z). So, by Fubini (finite expectation, continuous bounded integrand),

    E[1_(X_D) 1_bij^D] = ∫_(T^D) e(−Σ_a ψ_a)·E[1_(X_D) ∏_(i<L) v_ψ(z_i)] dψ.                         (1.1)

Define, for each ψ, the **comparison error**

    err_D(ψ) = E[1_(X_D) ∏_(i<L) v_ψ(z_i)] − E[1_(X_D) ∏_(i∉y) v_ψ(z_i)·Π_y(∏_(i∈y) v_ψ)(y)].          (1.2)

Both terms are trigonometric polynomials in ψ (Π_y is a finite sum over Θ and y′ < V), so err_D is continuous and no
measurability question arises; the decomposition of step 2 is used only to bound |err_D(ψ)| pointwise. Integrating
(1.2) against e(−Σψ_a) and exchanging the finite sums of Π_y with the integral (then using step 1 inside Π_y):

    E[1_(X_D) 1_bij^D] = E[1_(X_D)·Π_y 1_bij^D] + ε_D,    |ε_D| ≤ sup_ψ |err_D(ψ)|.                     (1.3)

Every error is absolute; no torus cancellation budget arises because Π_y is evaluated only after integration.

**Step 2 (decomposition).** On middle positions g ≤ i < L − g write v_ψ = s + r by Lemma B (s, r depend on D, ψ only, the
same at every position). Put Φ_ψ = ∏_(i<g or i≥L−g) v_ψ(z_i) (the two g-ends; |Φ_ψ| ≤ 1). Expanding,

    ∏_(i<L) v_ψ(z_i) = Φ_ψ·Σ_(I⊆[g,L−g)) f_I,     f_I = ∏_(i∈[g,L−g)∖I) s(z_i)·∏_(i∈I) r(z_i),              (2.1)

2^(L−2g) terms with coefficient 1 and |f_I| ≤ 2^|I|. Π_y is linear and fixes every digit outside y, so
Σ_I Π_y f_I = ∏_(guards) v_ψ·Π_y(∏_(i∈y) v_ψ). Hence err_D(ψ) = Σ_I E[1_(X_D)Φ_ψ(f_I − Π_y f_I)].

**Step 3 (dense terms, |I| ≥ τL)** [V, by hand, given H1 and §17 (5)]. Inclusion–exclusion (§17, line 1579; [V]: the
sum over S between the image T and E_D = [b]∖D of (−1)^(|E_D|−|S|) is 1[T = E_D], and b − L positions onto b − L labels is a
bijection) writes 1_(X_D) as a signed sum of 2^(b−L) products ∏_(ext j) 1_S(d_j).
- Unprojected: f_I = 2^|I|·∏ s ∏(r/2); each of the 2^(b−L) products has ≥ τL ≥ c\*L designated factors r/2 with
  F ≤ η_b at middle positions in [.01L, .99L), all other factors of modulus ≤ 1. H1: |E[1_(X_D)Φ_ψ f_I]| ≤ 2^L·2^(b−L)e^(−Kb).
- Projected: Π_y f_I = f_x f_z Σ_θ c_θ e(θy), c_θ = mean_(y′) f_y(y′)e(−θy′) = ∏_(i∈y) mean_d φ_i(d)e(−θb^(i−G)d) by
  independence of the digits of a uniform y′. (A) If |I ∩ y| ≥ τL/2: |c_θ| ≤ F(r)^(τL/2) ≤ (2η_b)^(τL/2), |Θ| ≤ Q², so
  |E[…]| ≤ 2^L Q²(2η_b)^(τL/2) = exp(2Cb + O(b) − (τb/40)·log log b·(1 + o(1))) = e^(−ω(b)). (B) Otherwise ≥ τL/2 factors r lie
  in the guards [g, G) ∪ [L − G, L − g) ⊂ [.01L, .99L); for each θ the product 1_S-terms·Φ_ψ·f_x f_z·e(θy) has digit
  factors of modulus ≤ 1 after the normalisation 2^|I∖y|, the y digits carry e(θb^j d); H1 (c\* = τ/2) gives ≤ e^(−Kb) per
  product; §17 (5) gives Σ_θ|c_θ| ≤ (1 + o(1))2^|I∩y|. Total ≤ (1 + o(1))2^L 2^(b−L)e^(−Kb).
- Number of dense I ≤ 2^L. Dense contribution to |err_D(ψ)|: ≤ 2^L(3·2^b e^(−Kb) + 2^L Q²(2η_b)^(τL/2)).

**Step 4 (sparse terms, |I| < τL): §17's comparison with complex factors of weight b^(o(1))** [V, line by line against
lines 1516–1573]. By the cut lemma (3) choose w = w(I) ∈ [g, w₁] with |I ∩ [w, w + j)|, |I ∩ [L − w − j, L − w)| ≤ σj for all j.
Absorb the factors at [g, w) ∪ [L − w, L − g) and Φ_ψ into a test Φ′ of V_w, |Φ′| ≤ 2^|I| (normalise by 2^(−|I|)), and let
f′ = 2^(−|I|)·(factors on M_w), a product of digit functions of modulus ≤ 1. Claim: |E[1_(X_D)Φ′(f′ − Π_y f′)]| ≤ e^(−100b).
The paper's proof of (4) uses, about f, only: (a) |f| ≤ 1 — in (5) (line 1543) and in the low-height part (line 1573:
the coefficient of f − Πf at χ_κ is ⟨f, (1 − Π)χ_κ⟩ by self-adjointness, ≤ ‖(1 − Π)χ_κ‖_∞); (b) (6) for F = f and F = Πf.
(2) does not involve f. So only (6) must be re-proved. For a digit product F on ℤ/Aℤ, |F̂(κ)| ≤ ∏_i w_(κ_(L−2w−1−i))(φ_i)
(digit i sees the frequency b^iκ/A ≡ (κ_(L−2w−1−i) + t)/b, t ∈ [0, 1) fixed by lower frequency digits) [V]. κ with H(κ) ≤ Z
is determined by its u = ⌈log_b 4Z²⌉ top and v = ⌈log_b 4Z⌉ bottom digits (lines 1555; [R]), which see the u lowest and
v highest spatial digits of M_w. Dropping the other factors (each ≤ 1) and summing the specified digits gives
Σ_(H(κ)≤Z)|F̂(κ)| ≤ ∏_(used i) W(φ_i). Used factors: r/2 at ≤ σ(u + v) positions by (3), W(r/2) ≤ b; s at the others,
W(s) ≤ b^(σ/4) (§3); for Πf the y digits carry characters, W ≤ 4 + log b. With u + v ≤ 3log_b Z + 4:
Σ ≤ b^((σ + σ/4 + o(1))(3 log_b Z + 4)) ≤ b^(O(1))Z^(4σ) for b ≥ b₁, i.e. (6) exactly as stated (the overlap case u + v ≥ L − 2w
is the same with all digits used). For Πf this holds character by character, then Σ|c_θ| ≤ 1 + o(1) by (5). The shells
(line 1563, E = min(Z^(1/50000), N^ε) ≥ e^b, 4σ < 1/50000) and the low-height part (U = b^(G−w) ≥ e^(10Cb), Q³/U ≤ e^(−7Cb))
are then verbatim. Uniform in D, ψ, w. Sparse contribution to |err_D(ψ)|: ≤ 2^L·2^(τL)e^(−100b).

**Step 5 (projection of the bijection indicator)** [V, by hand]. Fix e (the 2G end digits) and let D′ = D ∖ {e_i}. If e
is not injective into D, 1_bij^D(e, ·) ≡ 0. Otherwise the y′ < V with 1_bij^D(e, y′) = 1 are exactly the m! values S_σ, σ
a bijection of the m digit positions of y onto D′, so

    Π_y 1_bij^D(e, y) = 1[e inj. into D]·(m!/b^m)·Ξ(D′, y),    Ξ(D′, y) = Σ_(θ∈Θ) e(θy)·E_σ e(−θS_σ).            (5.1)

- *On-congruence part.* a/(b − 1) ∈ Θ for 0 ≤ a < b − 1 (denominator | b − 1, coprime to b, ≤ Q), and S_σ ≡ ΣD′
  (mod b − 1) since b^j ≡ 1. These terms sum to (b − 1)·1[y ≡ ΣD′ (mod b − 1)].
- *The congruence holds on every root counted.* For n ∈ A_b: digit sum(n²) + digit sum(n³) ≡ n² + n³ ≡ b(b − 1)/2 =
  Σ_(a<b) a (mod b − 1). On X_D the exterior sums to Σ_(a∉D) a and e (injective into D) to ΣD − ΣD′, so the digit sum of
  y, hence y itself, is ≡ ΣD′ (mod b − 1).
- *Typical D′* (max_(1≤h<b)|φ_(D′)(h/b)| ≤ ε₀(10⁸, 1/6)): H2 with −θ (Θ = −Θ) gives |Ξ − (b − 1)| ≤ δ(b) on every root
  counted, so Re Ξ ≥ b − 1 − δ(b).
- *Atypical D′* (EX-B's repair, re-verified): for any D′ with m ≥ 2ℓ, ℓ = min{ℓ : b^ℓ ≥ 10Q²}, |Ξ| ≤ Λ := 1.1 b^ℓ/ℓ!.
  Proof: reserve two disjoint blocks of ℓ positions; given the label sets A₁, A₂ of the blocks and the rest of σ, the two
  block orders are independent uniform, so |E_σ e(θS_σ)| ≤ E|β₁(θ)||β₂(θ)|, β_i(θ) = (1/ℓ!)Σ_π e(b^(s_i)θ n_π) over the
  ℓ! distinct integers n_π < b^ℓ. The points b^(s_i)θ, θ ∈ Θ, are distinct and Q⁻²-separated (multiplication by b^(s_i)
  keeps reduced denominators coprime to b), so the large sieve gives Σ_θ|β_i|² ≤ (b^ℓ + Q²)/ℓ!; Cauchy–Schwarz over θ.
  ℓ ≈ 2Cb/log b gives log Λ ≤ ℓ(log b − log ℓ + 1) + 1 = O(Cb log log b/log b) = o(b).

**Step 6 (assembly)** [V, by hand]. Write Ψ_typ(D, W) = 1[D ∈ 𝒟]·1[W inj. into D]·1[D ∖ W typical], Ψ_atyp likewise, W the
two G-digit ends (G ∈ [.01L, .03L]). From (1.3), (5.1), steps 3–4, summing over D ∈ 𝒟 (≤ 2^b sets) and taking real parts:

    #nice/|A_b| ≥ (m!/b^m)[(b − 1 − δ(b))·E[1_X Ψ_typ] − Λ·E[1_X Ψ_atyp]] − 2^b·η_tot,
    η_tot = 2^L(2^(τL)e^(−100b) + 3·2^b e^(−Kb) + 2^L Q²(2η_b)^(τL/2)).

By §10 (2e) at w = G, E[1_X Ψ(D, W)] = E[1_X Ψ(D, W\*)] + e^(−ω(b)). Under W\*, Pr(W\* inj. into D) = (L)_(2G)/b^(2G) and, given
that, D′ is a uniform m-subset of D. For D ∈ 𝒟 (bias ≤ b^(−1/4)), Hoeffding without replacement on the real and imaginary
parts of e(hd/b) and a union over h < b give Pr(D′ atypical) ≤ 4b·exp(−m(ε₀ − b^(−1/4))²/4) ≤ 4b e^(−c₁b), c₁ = ε₀²/100.
Since (m!/b^m)(L)_(2G)/b^(2G) = L!/b^L:

    #nice/|A_b| ≥ (L!/b^L)·Pr(X, D ∈ 𝒟)·[(b − 1 − δ(b))(1 − 4be^(−c₁b)) − Λ·4be^(−c₁b)] − (m!/b^m)(b + Λ)e^(−ω(b)) − 2^b η_tot.

## 5. Ledger: every o(1) and every error, against the main term T := (b − 1)(L!/b^L)Pr(X) ≥ e^(−b) (by §8 (1), b! ≥ (b/e)^b)

| source | size | negligible because |
|---|---|---|
| Pr(D ∉ 𝒟 \| X) | O(b^(−A₀)) (§8 (3a)) | relative |
| δ(b) (H2) | o(1) | δ(b)/(b − 1) → 0; o(b) would do |
| D′ atypical, main term | 4be^(−c₁b) | relative, c₁ fixed |
| D′ atypical, signed part | Λ·4be^(−c₁b) = e^(−c₁b + o(b)) | relative |
| §10 (2e) | e^(−ω(b))·(m!/b^m)(b + Λ) | absolute, ≤ e^(−2b) ≪ T |
| sparse terms (step 4) | 2^b·2^((1+τ)L)e^(−100b) | ≪ e^(−b) |
| dense, unprojected + case B (step 3) | 3·2^(2b+L)e^(−Kb) = 3e^((2.2 ln 2 − K + o(1))b) | needs K > 1 + 2.2 ln 2 ≈ 2.53; K = 3 gives e^(−1.47b) |
| dense, case A (step 3) | 2^(b+2L)e^(2Cb)(2η_b)^(τL/2) | e^(−ω(b)): log(1/η_b) = ¼ log log b → ∞ |
| §8 (1) for the second form of the theorem | O(b^(−1/9)) | relative |

Thresholds are ineffective and astronomical (e.g. (log b)^(1/3) ≳ 10¹⁴·log log b for W(s) ≤ b^(σ/4); log log b > 8·10²⁶ for
case A; ε₀(10⁸, 1/6) ≈ e^(−10¹⁰) in H2 per EX-B), like the paper's. [V, arithmetic]

## 6. What this does and does not settle

- **No gap in the chain** [J, after the checks above]. The brief's six steps are all written: torus and order (step 1),
  decomposition with constants (§3), dense/sparse split and counts (steps 2–3, ledger), the sparse comparison for
  weight-b^(o(1)) complex factors (step 4: the paper's (4) as written covers it once (6) is re-proved, which it is),
  projection with atypical D′ and the congruence (step 5), assembly (step 6).
- **What carries the weight.** H1 (open; EX-A: the paper's dense method ends in U^(s+2), on which quadratic digit phases
  keep norm ≈ 0.88^k, so it cannot give H1; the minimal special case is EX-A's Lemma Q) — [J] as hard as the whole problem.
  H2 — one checker; [J] a real lemma, a second reader of S1–S6 is the cheapest outstanding check. H3 — the paper's §8 and §10
  are the unrefereed inputs (read once here); they are the same inputs the paper's own Theorem 1 rests on.
- **Weakening of F′ that the chain shows is enough** [V]: product tests only; one K > 2.53; c\* = 5·10⁻¹⁸ (any c\* ≤ τ/2);
  the flatness threshold may be lowered to η_b = ε_b(6 + 2 log(1/ε_b)) for any ε_b with ε_b⁻² log(2π/ε_b) ≤ (σ/3)·log b,
  i.e. ε_b of order (log log b/log b)^(1/2) instead of (log b)^(−1/3) (Lemma B (ii) still gives W(s) ≤ b^(σ/4));
  the "uniformly against exterior and end tests" clause of the brief is not needed.
- **Not obtained**: anything unconditional. Without H1 the identity of step 5 concerns the operator Π_y only (as EX-B says).

## Files

- `EX/c/decomp.py`, `EX/c/decomp.out`: Lemma B sanity check (pure Python, ivory under the wrapper, about a minute in all,
  load ≤ 0.03). The M4 was not used. Nothing under /tmp. Nothing of mine left running (ps checked 05:52 UTC).
