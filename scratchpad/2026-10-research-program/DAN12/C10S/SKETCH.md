# A local limit theorem for the digit sum of n² and n³ in a growing base

Director's notes, 2026-12-07 05:44 UTC. Not a proof. The statement, why the conjecture-10 proof should reach it, the one place
where it differs, and a kill criterion written before the probe and before any prover.

## Why this statement

- Drmota, Mauduit and Rivat (2011) list a local limit theorem for the sum of digits of a polynomial of degree
  ≥ 3 in a **fixed** base as open (`../../L7/2026-12-06.md`). In a **growing** base the conjecture-10 machinery
  (`../C10/PROOF.md`) may give it, because the L¹ norm of a digit-product function is X^o(1) there.
- For niceness: a nice n has digit sum exactly b(b − 1)/2. The theorem would give the exact asymptotic share of
  roots with that digit sum, as conjecture 10 does for the balance between the halves of the alphabet.

## Statement aimed at

b = 2ᵏ, 4 ∤ k, A_b as in C10. Σ(n) := (sum of the base-b digits of n²) + (sum of the base-b digits of n³). On A_b,
Σ(n) ≡ n² + n³ ≡ 0 (mod b − 1), so Σ lives on the lattice (b − 1)ℤ. Let U_b(s) be the probability that b
independent uniform digits sum to s.

**Theorem S (aim).** For k ≥ k₀ and every s ∈ (b − 1)ℤ with |s − b(b − 1)/2| ≤ C·b^(3/2):

  P_{n∈A_b}(Σ(n) = s) = (b − 1)·U_b(s)·(1 + o(1)),

in particular P(Σ = b(b − 1)/2) = √(6/(πb))·(1 + o(1)). (The factor b − 1 is the lattice.)

## Why the conjecture-10 proof should reach it

The test function is f(d) = e(θd). Its transform is a shift of the transform of the constant: φ_θ(t) = φ₁(t − θ),
with mean μ(θ) = φ₁(−θ).

1. χ(θ) = E e(θΣ) has period 1/(b − 1) on A_b, so only |θ| ≤ 1/(2(b − 1)) is needed, and
   P(Σ = s) = (b − 1)∫ over that window of χ(θ)e(−θs)dθ.
2. Lemma 2.1 (product formula), §4 (inverse theorem), Lemma 6.1 (transfer), Lemma 3.3 (Lipschitz) do not see f.
3. Envelope (Lemma 3.1): |φ_θ(t)| ≤ min(1, 1/(2b‖t − θ‖)): the same envelope shifted by θ, the same G up to a
   constant. Lemma 5.1 uses the envelope only through 0 ≤ g ≤ 1 and Σg = G (as noted in `../C10J/PROOF.md`).
4. **The one real difference: non-dyadic arcs.** In C10 a middle factor is ≤ 0.96 when ‖bⁱr‖ ≥ 1/(2b). Here
   |φ_θ(bⁱα)| ≤ 0.96 needs ‖bⁱα − θ‖ ≥ 1/(3b), and for θ = J/(b − 1), r = J/(b − 1) every factor has modulus 1: those
   arcs carry the lattice. Inside the window they do not: if |θ| ≤ 1/(2(b − 1)) and ‖bⁱr‖ ≥ τ := 0.84/b then
   ‖bⁱr − θ‖ ≥ 1/(3b) + b⁻⁵; and for non-dyadic r with denominator ≤ b^K, among any K + 1 consecutive i ≥ K one has
   ‖bⁱr‖ ≥ τ (if ‖bⁱr‖ < τ then either ‖b^(i+1)r‖ = b‖bⁱr‖, or ‖b^(i+1)r‖ ≥ 1 − 0.84 > τ). So C10's argument goes
   through with the threshold 1/(2b) replaced by τ. To be proved, not assumed.
5. Dyadic arcs: middle factors within πb‖t‖ of μ(θ), as in C10. Model: the edge digits as they are, the middle
   digits independent and uniform; χ_mod(θ) = μ(θ)^(M′)·E e(θΣ^edge).
6. Inversion. Outside the window |χ_mod| ≤ 0.96^(M′), so the window integral of χ_mod is P(Σ_mod = s) up to
   that. Then P(Σ_mod = s) = Σ_v P(Σ^edge = v)·U_(M′)(s − v) against U_b(s) = Σ_v U_E(v)·U_(M′)(s − v): both are
   averages of U_(M′) over shifts of at most E(b − 1), tiny against its width b^(3/2). **New work:** explicit
   bounds for the distribution of a sum of independent uniform digits near its centre (M′ is even, so the centred
   characteristic function D(θ)^(M′), D(θ) = sin(πbθ)/(b sin πθ), is non-negative).

## Kill criterion (fixed before the probe and the prover)

The attempt ends as "not proved" if (a) sampling at b = 32 … 2048 shows P(Σ = b(b − 1)/2)/((b − 1)U_b(centre)) not
tending to 1; or (b) the prover cannot make step 4 uniform on the window, or cannot make step 6 explicit. A
precise statement of the gap is then the result. Success is Theorem S for the central value with an explicit
error; the off-centre range and a single power (the digit sum of n³ alone, where the arcs at J/(b − 1) are main
terms and the model must carry n³ mod b − 1) are bonuses.
