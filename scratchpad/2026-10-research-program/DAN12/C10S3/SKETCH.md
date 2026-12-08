# The digit sum of cubes: a local limit theorem when the base grows like a power of log N

Director's notes, 2026-12-08 05:45 UTC. Not a proof. The statement, how it differs from Theorem S (`../C10S/PROOF.md`), and a kill
criterion written before the probe and before any prover.

## Why this statement

- Drmota, Mauduit and Rivat (2011) list the local limit theorem for the sum of digits of P(n), deg P ≥ 3, in a
  **fixed** base as open. Theorem S (2026-12-07) is about n² and n³ together on the set A_b, with as many digits as
  the base has values. The statement the literature would recognise is about **n³ alone, n in an interval**.
- The accounting of the conjecture-10 proof does not use the number of digits w: the L¹ mass is only ever summed
  over arcs (G^(p+s), with p + s about 388·log_b T), never over all frequencies (G^w). So w and b decouple, and the
  base may grow very slowly against N: any w ≤ b^A, that is b ≥ (log N)^(1/A), for every fixed A.

## Statement aimed at

b = 2ᵏ. For w ≥ 1 let 𝓘_w := {n : b^(w−1) ≤ n³ < b^w} (the n whose cube has exactly w base-b digits), n uniform on
𝓘_w, s₃(n) := the sum of the base-b digits of n³, ν(s) := P_{n∈𝓘_w}(n³ ≡ s mod b − 1), U_w as before.

**Theorem S₃ (aim).** For every A ≥ 1 there are k₀(A), w₀(A) such that for b = 2ᵏ, k ≥ k₀(A), w₀(A) ≤ w ≤ b^A and
every integer s with |s − w(b − 1)/2| ≤ C·b·√w:

  P_{n∈𝓘_w}(s₃(n) = s) = (b − 1)·ν(s)·U_w(s)·(1 + o(1)) + o(w^(−1/2)·ν-free error),

with explicit errors. (s₃(n) ≡ n³ mod b − 1, so the probability is 0 when s is not a cube residue; the factor
(b − 1)ν(s) is the lattice structure. For a cube residue with one cube root it is 1.)

## What differs from Theorem S

1. **No periodicity.** n³ mod b − 1 is not constant, so χ(θ) = E e(θ·s₃) is not 1/(b − 1)-periodic. Cut the circle
   into the b − 1 windows W_J = J/(b − 1) + [−1/(2(b − 1)), 1/(2(b − 1))). On W_J write θ = J/(b − 1) + θ′.
2. **The arcs at J/(b − 1) are main terms.** For r ≡ J/(b − 1) + dyadic, bⁱr ≡ J/(b − 1) for i past the dyadic part,
   and the middle factor φ₁(bⁱα − θ) is ≈ φ₁(−θ′) = μ(θ′). Model on W_J, defined through its local functions:
   edge positions keep f(d) = e(θd); middle positions get the function d ↦ μ(θ′)·e(Jd/(b − 1)), whose transform is
   μ(θ′)·φ₁(t − J/(b − 1)). Since the digits of N sum to N mod b − 1, this model equals
   μ(θ′)^(#mid)·e(θ′·Σ^edge(n))·e(J·n³/(b − 1)), so χ_mod,J(θ) = μ(θ′)^(#mid)·E_n[e(θ′Σ^edge(n))·e(Jn³/(b − 1))].
3. **Other arcs on W_J.** For rational r of denominator ≤ b^K not of the form J/(b − 1) + dyadic, positions with
   ‖bⁱr − J/(b − 1)‖ ≥ τ must recur (the map x ↦ bx has the fixed points J′/(b − 1); the argument of Lemma 6.2′ of
   Theorem S applied to r − J/(b − 1), whose denominator is at most (b − 1)·b^K); then both the true and the model
   middle factors are ≤ 0.96 there. Arcs at J′/(b − 1) + dyadic with J′ ≠ J are of this kind.
4. **Transfer.** n runs over an interval, so the inverse theorem (C10 Proposition 4.5) applies to
   P(m) = α(N₁ + m)³ directly: simpler than C10 Lemma 6.1.
5. **Thresholds.** Target size (b − 1)ν(s)U_w(s) ≈ ν(s)(b−1)·√(6/(π w))/b·…: of order w^(−1/2)/(number of cube roots)…;
   additive error must be o(w^(−1/2)·(b−1)ν): choose T₀ = b^m with m ≈ A (as in Theorem J), edge length
   D ≈ 233m + 8 + log_b w (telescoping over w middle factors).
6. **Inversion.** Summing the b − 1 windows: Σ_J e(J(n³ − s)/(b − 1)) = (b − 1)·1[n³ ≡ s]. So
   P(s₃ = s) ≈ (b − 1)·Σ_v P(n³ ≡ s mod b − 1, Σ^edge = v)·U_mid(s − v). Then an elementary lemma: the residue of n
   mod b − 1, the low D digits (n mod b^D) and the top digits of n³ (an interval condition on n) are independent
   up to O(b^(2D+2)/|𝓘_w|), which gives ν(s) as a factor; and Lemma U with the edge average of Theorem S.

## Kill criterion (fixed before the probe and the prover)

Not proved if (a) sampling at small bases does not approach (b − 1)ν(s)U_w(s) as w grows; or (b) the prover cannot
make step 3 uniform over the windows, or the main-term bookkeeping of steps 2 and 6 does not close. The precise
gap is then the result. Success: Theorem S₃ for fixed A with explicit errors; the dependence of k₀ and w₀ on A
stated.
