# S2L-A1 second referee: own derivations written before reading Part 3 (Steps 0-6, Corollary 3A's proof)

Written 2027-01-01. Read before this file: Part 1 of the report, the Part 2 block (which prints the statements of
Lemmas 1-4 and 9-13 with their short proofs interleaved: these short proofs were therefore seen; I note below where my
derivation agrees with or departs from them), the statement of Theorem 3 and the list (b1)-(b7), and the statement of
Theorem 20' with §2.2-2.4 of the minor-arc report. Not read: Steps 0-6, the proof of Corollary 3A, Part 4 onward,
the earlier referees, the programs.

## (i) The factorisation (Lemma 1)

In a band, n^j < D_j = b^(L_j), so X_j = n^j exactly. With Φ̂(k) = D^(-1) Σ_X Φ(X) e(-kX/D) and X = Σ z_i b^i,
e(-kX/D) = ∏ e(-t z_i b^i) (t = k/D), so the transform of a product over digit blocks is the product of the blocks'
transforms: single guard digit i gives φ_(f_i)(b^i t); the core block (positions G..G+W-1, value z) gives
b^(-W) Σ_z M(z) e(-b^G t z) = M̃(b^G t). For Ψ the core block is P_Θ M, whose transform is
(P_ΘM)~(x) = Σ_(θ∈Θ) M̃(θ) κ_W(x - θ), κ_W(y) = b^(-W) Σ_(z<b^W) e(-yz). Both words: Ĉ = Φ̂₂Φ̂₃ - Ψ̂₂Ψ̂₃ = (guard
product)·Δ(b^G t₂, b^G t₃). Exact. [V, own]

## (ii) The l-sum (Step 2) and what it leaves

Box: t_j = r_j + λ_j/D_j, r_j = θ_j + (l_j + a_j 2^(-d)) b^(-w), λ_j ∈ (ℤ - D_j r_j) ∩ [-B, B]; D_j b^(-w) l_j ∈ ℤ,
so the λ-set does not depend on l. Only three things depend on l mod b^w: the low factors i < w, and e(l_j n^j/b^w)
in N(k). (Positions i ≥ w: b^(i-w) l ∈ ℤ; Δ at b^G t: b^(G-w) l ∈ ℤ.) With ∏_(i<w) φ_i(b^i t) =
b^(-w) Σ_(z<b^w) Lo(z) e(-tz):
  Σ_(l mod b^w) ∏_(i<w) φ_i(b^i t) e(l n^j / b^w) = Lo(z_j) e(-(t - l/b^w) z_j),   z_j = n^j mod b^w,
and combined with the rest of e(t n^j): e((x_j + b^w λ_j/D_j)·⌊n^j/b^w⌋), x_j := b^w θ_j + a_j 2^(-d).
So for fixed (θ, a, λ) the l-summed contribution is exactly
  Σ_(n∈𝔟) ∏_j Lo_j(n^j mod b^w) e((x_j + b^wλ_j/D_j)⌊n^j/b^w⌋) · ∏_(j, i≥w guard) φ(b^(i-w)x_j + b^iλ_j/D_j) · Δ(...),
with no factor b^(2w). Also b^w θ_j ⌊n^j/b^w⌋ = θ_j n^j - θ_j z_j, so the n-dependence is
  [function of n mod b^w2^d: Lo, e(-θ·z), e(a 2^(-d)⌊n^j/b^w⌋)] × e(θ₂n² + θ₃n³) × e(λ-phases),
the first periodic mod b^w 2^d (checked: n → n + b^w 2^d s changes ⌊n^j/b^w⌋ by a multiple of 2^d), the second mod q.
Since b^w 2^d = 2^(w+d) ℓ^w is coprime to q(b-1) (b - 1 = 2ℓ - 1), the complete sum over one period of
n ≡ c mod b-1, n = c + (b-1)m, m mod b^w 2^d q, factors by CRT: [average over n mod b^w 2^d] × [average over m mod q].

## (iii) Complete cubic sums (Lemma 9), own constants

Weyl: |S|² ≤ E_u |G_u|, α = 3Au, β = 3Au² + 2Cu, |G_u|² ≤ p^(min(k, v(2α)) - k); G_u = 0 if v(β) < min(v(α), k)
(shift by p^(k-v(α)); or orthogonality if v(α) ≥ k). P(v(u) = s) = p^(-s)(1 - 1/p).
- p ≥ 5, p ∤ A: |S|² ≤ p^(-k) + (1 + p^(-1/2)) p^(-k/2), so |S| p^(k/4) ≤ (1 + 2·5^(-1/2))^(1/2) = 1.376 (k ≥ 1).
- p = 2, A odd: v(2α) = 1 + v(u): |S|² ≤ 2^(-k/2)·(2^(-1/2)/(1 - 2^(-1/2))) + 2^(1-k) = 2.414·2^(-k/2) + 2^(1-k);
  k = 1 trivial; k ≥ 2: |S| 2^(k/4) ≤ (2.414 + 2·2^(-k/2))^(1/2) ≤ 1.848.
- p = 3, A prime to 3: 2.732·3^(-k/2) + 3^(1-k): k ≥ 2 gives ≤ 1.93; k = 1 trivial (3^(1/4) = 1.32).
- p odd, p | A, p ∤ C: v(β) = v(u) < v(α), so only u ≡ 0: |S| ≤ p^(-k/2).
- p = 2, A even, C odd: v(A) ≥ 2: v(β) = 1 + v(u) < v(α) unless v(u) ≥ k - 1: |S|² ≤ 2^(1-k).
  v(A) = 1: no vanishing; v(2α) = 2 + v(u): |S|² ≤ 3.414·2^(-k/2) + 4·2^(-k). For k ≥ 4 this is ≤ 4.414·2^(-k/2)
  (|S| ≤ 2.11·2^(-k/4)); for k ≤ 4 the trivial bound |S| ≤ 1 ≤ 2.11·2^(-k/4) holds. So (i) holds with 2.2, but the
  printed "(1 + 3.414)2^(-k/2)" is valid only for k ≥ 4 (harmless: trivial bound below). Expect to say so.
- (ii) and the reduction (iii): CRT gives unit multipliers; σ = min(k, vA, vC); if v(E) < σ, shift by p^(k-v(E)-1)
  kills it (cubic and quadratic increments have valuation ≥ k, linear k - 1); else divide by p^σ and the sum is
  periodic mod p^(k-σ) with a unit among A/p^σ, C/p^σ; σ = k gives a factor 0 or 1. [V, own]
Exponent 1/4 is weaker than the true 1/3 (e(m³/p³): the m ≡ 0 mod p terms alone give |S| ≈ p^(-1) = p^(-k/3)), so
1/2 must FAIL as a uniform exponent (mutant) and 1/3 must hold up to constants.

## (iv) Two-lift inequality and lift sum (Lemma 11)

For b even, z ↦ e(-xz), e(-(x+½)z) are orthogonal on {0..b-1} (Σ (-1)^z = 0), so |φ(x)|² + |φ(x+½)|² ≤
b^(-1)Σ|f|² ≤ 1, and |φ(x)| + |φ(x+½)| ≤ √2. Phased: |φ(x)| ≤ min(1, 1/(2b‖β - x‖)), and one of β - x, β - x - ½ is
≥ ¼ from ℤ, giving ≤ 1/(2b·¼)·... = 2/b·(1/ (2·sin-version)); with |sin π y| ≥ 1/√2 at ‖y‖ ≥ ¼: |φ| ≤ √2/b; total
≤ 1 + √2/b. Lift: X_i = b^i u + 2^(i-d)ℤ (ℓ odd), |X_i| = 2^(d-i) for i ≤ d; b maps X_i → X_(i+1) two-to-one with
fibres {x, x+½} for i < d (bx + b/2 = bx + ℓ ≡ bx). Induction on the fibre sums F_(i+1)(y) = Σ_(z: bz=y) F_i(z)|φ_i(z)|
gives Σ_(x: b^j x = y) ∏_(i<j) |φ_i(b^i x)| ≤ ∏_(i<min(j,d)) c_i. [V, own]

## (v) Lemma 13's count, expected

#θ with lcd in [Q, 2Q) is ≍ Q³ and #a = 4^d, but the sum of guard products behaves like an ℓ¹ mass over a
separated set: points y = b^(j0)x have denominators dividing q_j 2^d (q_j < 2Q), so distinct y's are ≥ 1/(4Q²2^d)
apart in one coordinate; with m = ⌈log_b(8Q²2^d)⌉ each b^(-m)-cell holds ≤ 1 pair; block sum ≤ (4 + ln b)^(2m) ·
b^(r*) (Lemma 12; non-phased σ ≤ b); fibres below the block ≤ e^(2√2G/b) 2^(r0/2); above ≤ 1. Expected:
  Σ 𝓛 ≤ e^(2√2G/b) 2^(r0/2) (b·8Q²2^d)^(ε_b + δ),
i.e. the report's form. The pigeonhole: ⌊(G-w)/m⌋ ≥ (G-w)/(2m) ≥ 7G/(16m) when m ≤ (G-w)/2. [V, own]

## (vi) The expected exponent, and the assembly

Per (θ, a) after the l-sum and completion: |E_n| ≤ 2.2·2^(-(d-2w)₊/4) (2-adic, Lemma 10(a): v₂A = 2w or v₂C = w)
× 2.2^(ω(q)) (b-1)^(3/4) q^(-1/4) (odd part, Lemma 10(b): gcd(q, A, C) | (b-1)³). Then Σ over Q = 2^k of
Q^(-1/4 + 1/40 + 2ε') converges iff ε' < 9/80 (ε' ≤ 1/10 gives ratio 2^(-0.025), sum ≈ 58.2); Σ over d > G - w of
2^(-(d-2w)/4 + dε') ≈ 2^(-(G-3w)/4 + Gε') ≤ 2^(-(5/32 - ε')G) using w ≤ G/8; geometric factor ≤ 1/(1 - 2^(-0.15)) ≈ 10.
So κ = 5/32 - ε with ε' ≤ ε ≤ 1/10. The offsets: λ summed BEFORE absolute values (Dirichlet kernel over the top v
digits), L¹ cost ≈ ln(2B) per coordinate; the n-dependence of the kernel spoils periodicity, so completion must be by
blocks of one period with the kernel's variation as the error (n ≈ b^L, period ≤ b^(w+1) B H, kernel slope ≈ B²).

## Where I expect the argument to be delicate

1. The model share in Case B (and Case A): per (θ, a, λ) it is ≤ |𝔟|·2.4 H⁴ B b^(-W); summed over #θ ≤ H³, #a ≤ B²,
   #λ ≤ 9B² it is ≈ H⁷B⁵ b^(-W). With only W ≥ G and (b2) H⁴ ≤ b^G/5 this is NOT small; it needs W ≈ 0.34b (true:
   W₂ = L₂ - 2G ≥ 2L - 1 - 2G). Check which condition the proof uses.
2. Completion with a non-periodic Dirichlet weight (Step 4), and the restriction to a class mod b - 1.
3. The replacement at the centre (Step 3): must be done after the l-sum (the low factors must keep their l-dependence).
4. The Case-A errors must be ≤ e^(-100b)-size, not 2^(-G): (b5) cannot do it (b5' or similar needed).
5. Lemma 9 at p = 2, v(A) = 1, small k (the printed inequality holds only for k ≥ 4; the claim survives).
6. Lemma 2's covering: every k whose t is within B/D of a pair of lcd ≤ B lies in a box; d ≤ log₂B.
7. The d-range of Case B is nonempty only when (G/1000) log₂ b > G - w, i.e. b > 2^875: harmless.
