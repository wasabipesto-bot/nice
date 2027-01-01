# S2L-A1 referee: first derivations, written before reading the proofs of Part 3

Read at this point: the report's Part 1 objects, the Part 2 parameter line and statement list, the statement of
Theorem 3 and the list (b1)–(b6) of §3.0 with the Step 0 set-up. Caveat: in Part 2 the statements of Lemmas 1–13
carry their short proofs inline, so I have seen those sketches; the derivations below are nevertheless my own
and are checked against them only afterwards. Part 3 Steps 1–6 and Corollary 3A are unread at this point.

Notation as in the report: b = 2ℓ, t_j = k_j/D_j, φ_f(x) = b⁻¹Σ_{z<b} f(z)e(−xz), v = v₂.

## (i) The factorisation (Lemma 1)

On a band n^j < D_j = b^{L_j}, so the word of n is the digit string of X_j = n^j and F(w(n)) = Φ₂(n²)Φ₃(n³). Fourier on
ℤ/D_j: Φ_j(X) = Σ_k Φ̂_j(k)e(kX/D_j), Φ̂_j(k) = D_j⁻¹Σ_X Φ_j(X)e(−tX). Writing X = Σ_i z_ib^i, e(−tX) = ∏_i e(−b^itz_i)
and Φ_j is a product over digits, so the transform factorises over any partition of positions into blocks; a block
of consecutive positions [s, s+W) with a mask M on its value Y contributes b^(−W)Σ_Y M(Y)e(−b^s tY) = M̃(b^s t).
For the core s = G, W = W_j. The model term replaces M_j by P_ΘM_j (the same outside the core, because the Lean kernel
is a product of two independent θ-sums — to be checked against Part 1: yes, Σ_{θ,θ'}). Hence
  D|A_b| = Σ_𝔟 Σ_{k₂,k₃} [∏_{j, i∉core_j} φ_{f_{j,i}}(b^it_j)]·[M̃₂M̃₃ − (P_ΘM₂)~(P_ΘM₃)~](b^Gt₂, b^Gt₃)·N(k),
N(k) = Σ_{n∈𝔟} e(t₂n² + t₃n³). Also (P_ΘM)~(x) = Σ_{θ∈Θ} M̃(θ)κ(x − θ), κ(y) = b^(−W)Σ_{z<b^W} e(−yz). Exact.
Delicate only in bookkeeping (which of M₂, M₃ reads which core).

## (ii) The l-sum (Step 2)

Box frequencies k_j = D_jr_j + λ_j, r_j = θ_j + (l_j + a_j2^(−d))b^(−w). Because D_jb^(−w)l_j ∈ ℤ, the admissible λ-set
{λ ∈ ℤ − D_jr_j : |λ| ≤ B} does not depend on l_j. Among the factors of Ĉ(k)N(k) only the bottom block
β_j(t) = b^(−w)Σ_{z<b^w} g_j(z)e(−tz) and N depend on l_j (every atom at i ≥ w sees b^il_jb^(−w) ∈ ℤ). With
u_j := t_j − l_jb^(−w) (l-free):
  Σ_{l_j mod b^w} β_j(t_j)e(t_jn^j) = Σ_z g_j(z)e(−u_jz)e(u_jn^j)·[z ≡ n^j mod b^w] = g_j(n^j mod b^w)·e(u_j b^w⌊n^j/b^w⌋).
So, exactly, with x_j := b^wu_j = b^wθ_j + a_j2^(−d) + b^wλ_j/D_j,
  Σ_{l₂,l₃} Bot(t)N(k) = Σ_{n∈𝔟} g₂(n² mod b^w)g₃(n³ mod b^w)·e(x₂⌊n²/b^w⌋ + x₃⌊n³/b^w⌋)        (★)
This must be done before any absolute value (the l-sum is where b^(2w) frequencies collapse to one weighted sum).
What is left is an n-sum with weights depending on n mod b^w. Writing n = t + b^wm:
  ⌊n²/b^w⌋ = ⌊t²/b^w⌋ + 2tm + b^wm²,  ⌊n³/b^w⌋ = ⌊t³/b^w⌋ + 3t²m + 3tb^wm² + b^(2w)m³,
so the dyadic part of the phase is (Am³ + Cm² + Em)/2^d with A = a₃b^(2w), C = (a₂ + 3a₃t)b^w, E = 2a₂t + 3a₃t².
a₃ odd ⇒ v(A) = 2w; a₃ even ⇒ a₂ odd ⇒ v(C) = w (a₂ + 3a₃t odd). The θ-part is ⌊n^j/b^w⌋b^wθ_j = n^jθ_j − (n^j mod b^w)θ_j:
a period-q phase times a weight in n mod b^w. The offset part b^wλ_j⌊n^j/b^w⌋/D_j varies by up to ~B over the band
and is NOT periodic: this is where replacement/completion on short pieces and the Dirichlet-kernel treatment of the
λ-sum against the top digits must enter, and where I expect the real difficulty.
Moduli for completion: 2^(w+d)ℓ^w (from t and m mod 2^d) is coprime to (b−1)q (gcd(ℓ, 2ℓ−1) = 1, q coprime to b);
q and b−1 need not be coprime, so the period-q factor and the class mod b−1 must be completed together
(n = c + (b−1)m, m mod q).

## (iii) Complete cubic sums (Lemma 9), own constant

S = p^(−k)Σ_{m mod p^k} e(f(m)/p^k), f = Am³ + Cm² + Em. Differencing: |S|² = E_u G_u with
G_u = E_m e(((f(m+u) − f(m))/p^k) and f(m+u) − f(m) = αm² + βm + const, α = 3Au, β = 3Au² + 2Cu. Hence |S|² ≤ E_u|G_u|,
|G_u|² = p^(−k)Σ_{s: p^k | 2αs} e((αs² + βs)/p^k) ≤ p^(min(k, v_p(2α)) − k).
Vanishing: if v(β) < min(v(α), k) then G_u = 0 (if v(α) ≥ k it is a nontrivial linear sum; otherwise m ↦ m + p^(k−v(α))
fixes αm² mod p^k and multiplies by e(βp^(−v(α))·p^(k−k)... ) = e(β/p^(v(α))) with p^(v(α)) ∤ β, ≠ 1).
- p ∤ A: v_p(2α) = v_p(6) + v(u); summing over v(u) = s with density (1 − 1/p)p^(−s):
  |S|² ≤ p^(−k) + p^(v_p(6)/2)(1 + p^(−1/2))p^(−k/2). Numerically |S|p^(k/4) ≤ √(p^(−1/2) + p^(v(6)/2)(1 + p^(−1/2))):
  p = 2: √(0.707 + 2.414) = 1.77; p = 3: √(0.577 + 2.732) = 1.82; p ≥ 5: √(0.448 + 1.448) = 1.38.
- p | A, p ∤ C, p odd: v(β) = v(u) < v(α) for u ≢ 0, so only u = 0 survives: |S| ≤ p^(−k/2).
- p = 2, A even, C odd: if v(A) ≥ 2, v(β) = 1 + v(u) < v(α) = v(A) + v(u), so only u ∈ {0, 2^(k−1)} survive:
  |S|² ≤ 2^(1−k), |S|2^(k/4) ≤ 2^(1/2 − k/4) ≤ 1.19. If v(A) = 1 the vanishing argument FAILS for odd u
  (3Au and 2C both have valuation 1, so v(3Au + 2C) ≥ 2): use the generic bound with v(2α) = 2 + v(u):
  |S|² ≤ 2^(−k) + 2^(−k/2)/(1 − 2^(−1/2)) = 2^(−k) + 3.414·2^(−k/2), |S|2^(k/4) ≤ √(0.707 + 3.414) = 2.03 (k ≥ 1).
  (Where a proof claims "v(β) = 1 + v(u)" without the v(A) ≥ 2 proviso it would be wrong; check.)
So 2.2 is a valid constant with room (my maxima 2.03 at p = 2, 1.82 at p = 3). Exponent 1/4 is what Weyl
differencing gives; Hua's 1/3 is sharper; 1/2 is false in general (e.g. S = p^(−k)Σe(m³/p^k) at k = 3 or 2-adic
degenerate cases are of size p^(−k/3)) — to test.
Reduction to a general modulus M: 1/M = Σ_{p^k‖M} c_p/p^k with c_p a unit, so the average factorises into prime-power
averages of c_pf; with σ = min(k, v_pA, v_pC): v_pE < σ ⇒ the factor is an average of a function of period p^(k−v_pE)
with the shape of (ii) ⇒ 0; otherwise divide by p^σ: factor ≤ 2.2·p^(−(k−σ)/4) (or = 1 when σ = k). Product:
≤ 2.2^(ω(M))(M/gcd(M, A, C))^(−1/4). Exact.

## (iv) Two lifts and the lift sum (Lemma 11)

(e(−xz))_z and ((−1)^z e(−xz))_z are orthogonal on {0..b−1} for b even (Σ(−1)^z = 0), each of norm √b; Bessel gives
|φ_f(x)|² + |φ_f(x+½)|² ≤ b⁻¹·b⁻¹‖f‖²·... = ‖f‖²/b ≤ 1, so |φ_f(x)| + |φ_f(x+½)| ≤ √2. Phased f: with y = β − x,
|φ(x)| + |φ(x+½)| = (|sin πby|/b)(1/|sin πy| + 1/|cos πy|) (b/2 ∈ ℤ); the larger of |sin πy|, |cos πy| is ≥ 1/√2, so
that term ≤ √2/b and the other ≤ 1: sum ≤ 1 + √2/b. Lift sum: X₀ = {u + a2^(−d)}, b^i(u + a2^(−d)) = b^iu + aℓ^i2^(i−d);
|X_i| = 2^(d−i) for i ≤ d, x ↦ bx is 2-to-1 from X_i to X_(i+1) with fibres {x, x+½} (bℓ·½... b·½ = ℓ ∈ ℤ).
S_j(y) := Σ_{x∈X₀, b^jx=y} ∏_{i<j}|φ_{g_i}(b^ix)| satisfies S_(j+1)(y') = Σ_{y: by = y'} |φ_{g_j}(y)|S_j(y) ≤ c_{g_j}max S_j
for j < d and ≤ max S_j for j ≥ d; so S_j ≤ ∏_{i<min(j,d)} c_{g_i}. Pairs: product of the two fibres.

## (v) Expected count in the short-block lemma (Lemma 13)

Over (θ of lcd ∈ [Q,2Q), a mod 2^d) the terms ∏_{w≤i<G}|φ(b^(i−w)x_j)|: choose a block [j₀, j₀+m) of relative positions
with few non-phased masks; y = b^(j₀)x determines θ (the b-coprime primary component of y is b^(j₀+w)θ and
multiplication by b is injective on it), and for fixed θ the a with b^(j₀)x = y are one fibre of (iv) — over ALL a mod
2^d, which only enlarges the sum, so the restriction "not both even" is harmless. Below the block: ≤ ∏c ≤
(1+√2/b)^(2G)2^(r₀/2). Distinct y differ in some coordinate by ≥ 1/lcm(den) ≥ 1/(q_jq'_j2^d) > 1/(4Q²2^d) ≥ 2b^(−m) if
b^m ≥ 8Q²2^d, so a b^(−m)-cell holds one y; block sum ≤ (grid envelope)² = ∏_{block positions, both words} σ(g_i) ≤
(4 + ln b)^(2m)b^(r*); above ≤ 1. Pigeonhole: r* ≤ r₀/⌊(G−w)/m⌋ ≤ 2r₀m/(G−w) ≤ 16r₀m/(7G). So I expect
Σ ≤ e^(2√2G/b)2^(r₀/2)(4 + ln b)^(2m)b^(r*) ≈ (bQ²2^d)^(ε_b + δ) up to the c-product — i.e. the statement as written.
What must then be true for Theorem 3: the (Q2^d)^(ε) loss has to be beaten by the q^(−1/4) and 2^(−(d−2w)/4) savings,
which needs ε < 1/4 in each — ε_b + δ ≤ ε ≤ 1/10 gives room — and the dominant term is d = G − w + 1:
2^(−(G−3w)/4) = 2^(−5G/32) with w = G/8: the source of 5/32.

## Where I expect the argument to be delicate

1. The λ-sum (|λ_j| ≤ B, (2B+1)² ≈ b^(G/500) values): it cannot be bounded termwise against a 2^(−5G/32) saving
   (B² = 2^(G log₂ b/500) ≫ 2^(5G/32) for b > 2^(78)), so it must be taken inside, against the top-digit kernel, with
   a Dirichlet-kernel average costing O(log B)² — but λ only runs over a short window, not a period b^v.
2. The n-dependence of the offset phase λ_j n^j/D_j (up to ~B turns over the band) versus completion in short pieces:
   the pieces must be long compared with the period 2^(w+d)ℓ^w(b−1)q ≤ b^w·B·b·H yet short enough that the offset
   phase is nearly constant; with H = e^(C₀b) the period is ~H·b^(G/8+G/1000): is a band long enough?
   (L_j ~ b/2·..., |𝔟| ~ b^(b/5)-ish, while H = e^(C₀b) with C₀ ≈ 10⁸: H ≫ b^(b/5)?? e^(10⁸ b) vs b^(b/5) = e^(b ln b /5):
   needs ln b > 5·10⁸. So b₀ ≥ exp(5C₀) at least; check that (b2) H⁴ ≤ b^G/5 indeed forces it (G ≈ 0.6ηb:
   4C₀b ≤ 0.6ηb ln b ⇒ ln b ≥ 6.7C₀/η). Consistent with "b₀ ≥ exp(cC₀/η)".)
3. Lemma 9 at p = 2 with v₂(A) = 1 (see (iii)).
4. Lemma 4's count of cleared pairs and "b^Gθ ∈ Θ" (Θ needs gcd(q, b) = 1 and q ≤ H; b^Gθ_j has the same denominator).
5. Whether Case B (q ≤ H, d > G − w) also needs a_j odd "for the j" that makes the model term small (Lemma 3's
   last clause), and whether d is "the larger depth" consistently with a not both even.
