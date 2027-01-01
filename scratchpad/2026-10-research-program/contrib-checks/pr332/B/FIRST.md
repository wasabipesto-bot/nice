# PR 332 (integral-six), referee B: FIRST.md

Written 2027-01-01 from 11:58 UTC, from the recorded text (TRANSFER.md §2, §3; EXPERIMENTS C4.37, C4.88 to C4.90,
C4.92) and the Lean STATEMENTS of ISSpace, ISEnergy, ISRecord only. Not yet read: the proofs, NOTES.md beyond its
first 40 lines (the statement of the identity), check.py, the sources of 326/328/330 beyond what the statements need.

## 1. Display (6) of the record, word for word (TRANSFER.md §3, fourth paragraph)

"Thus it suffices to bound the independent integral
  (1/|I|) ∫_I ∫ |A(t,z)|² dz dt = Σ_k |F̂(k)|² (1/|I|) ∫_I |H^{-1} Σ_{h=0}^{H-1} e(hβ k·P'(t))|² dt.   (6)"
with (§1) I = [1/2, 3/4), P(t) = (t², t³), e(x) = exp(2πix), β = R_*/N; (§3) H = ⌊b^{-γi}/β⌋,
A(t,z) = H^{-1} Σ_{h<H} F(z + hβP'(t)), F = f * (F_D ⊗ F_D) the record's convolution (a trigonometric polynomial
of coordinate degree at most D, Σ|F̂|² ≤ 4). "∫ dz" is over the two-torus with its probability measure.

In my symbols: V(t) = P'(t) = (2t, 3t²); for k = (u, v), k·V(t) = 2ut + 3vt². With |I| = 1/4:
  LHS = 4 ∫_{[1/2,3/4)} ( ∫_{[0,1)²} |A(t,z)|² dz ) dt      (Lebesgue measure; the unit square has area 1),
  RHS = Σ_{k ∈ Z², |k|∞ ≤ D} |a_k|² · Q_k,   Q_k := 4 ∫_{[1/2,3/4)} |p_k(t)|² dt,
  p_k(t) = H^{-1} Σ_{h<H} e(hβ(2ut + 3vt²)).
Test functions: the record applies it to one F (its convolution); as an identity it is a statement about every
trigonometric polynomial F(z) = Σ_{k∈B_D} a_k e(k·z), B_D = [−D, D]² ∩ Z².

## 2. My derivation

F(z + hβV) = Σ_k a_k e(k·z) e(hβ k·V), so A(t, z) = Σ_k c_k(t) e(k·z) with c_k(t) = a_k p_k(t) (finite sum, H ≥ 1).
|A|² = Σ_{k,l∈B_D} c_k conj(c_l) e((k−l)·z), real and ≥ 0. For n ∈ Z²: ∫_{[0,1)²} e(n·z) dz = [n = 0] (product of
two one-dimensional integrals; open, half-open or closed square differ by a null set). Finite linearity gives
  ∫_S |A(t,z)|² dz = Σ_k |a_k|² |p_k(t)|²        for every real t (the diagonal; only a FINITE sum is exchanged).
Each |p_k(t)|² is a finite sum of terms e(β(h−h')(2ut+3vt²)), continuous in t, bounded by 1 when H ≥ 1; so the
outer integrand equals a continuous bounded function on I pointwise (not just a.e.), it is integrable on I, and
  4∫_I ∫_S |A|² dz dt = Σ_k |a_k|² · 4∫_I |p_k|² dt     (finite linearity again).
No Fubini and no exchange beyond finite sums: the inner integral is evaluated exactly at each t. Conditions: none
on a_k (any complex), none on β (any real, either sign, zero allowed), any D ≥ 0, H ≥ 1. H = 0: with Lean's 0⁻¹ = 0,
A ≡ 0 and p_k ≡ 0, both sides 0 (formal; no meaning). Integrability needed: of z ↦ |A(t,z)|² on S (continuous,
bounded, finite measure) and of t ↦ inner integral on I (equals a continuous function). The inner integral must be
the real integral of the real function |A|² (a Bochner integral of a real function), not the integral of a complex
cast; the first has the same value, but the statement must say which.

Degenerate cases (what each side must give):
- H = 1 or β = 0: p_k ≡ 1, Q_k = 1, A = F: both sides Σ|a_k|² = ∫_S|F|² (Parseval).
- F constant (D = 0): both sides |a_0|² (p_0 ≡ 1 for every H ≥ 1, β).
- One mode k: |A|² = |a_k|²|p_k(t)|² pointwise, both sides |a_k|² Q_k.
- Opposite modes k, −k: p_{−k} = conj(p_k), Q_{−k} = Q_k; the cross terms e(±2k·z) integrate to 0; sum
  (|a_k|² + |a_{−k}|²) Q_k. (If k = 0 the two coincide.)
- 0 ≤ Q_k ≤ 1 for H ≥ 1 (|p_k| ≤ 1 and 4·|I| = 1); Q_0 = 1.

## 3. The energy bound (what `weighted_energy` must be)

ℰ(F) = Σ_k |a_k|² Q_k with 0 ≤ Q_k ≤ 1. Split B_D into L = {|k|∞ ≤ b^{m/3}} (m = ⌊ci⌋) and its complement
in B_D. On L: Q_k ≤ 1, so Σ_L |a_k|² Q_k ≤ Σ_L |a_k|² ≤ 16π² G^{-10} (hypothesis, G = b^{γi}). Off L (K = |k|∞ >
b^{m/3}): Q_k ≤ 3G^{-4} (330's `high`, as announced), so Σ_{B_D∖L} |a_k|² Q_k ≤ 3G^{-4} Σ_{B_D} |a_k|² ≤ 3G^{-4}
(energy ≤ 1). Total ℰ(F) ≤ 16π² G^{-10} + 3G^{-4}. This constant is what the two inputs give, with no loss; a
max instead of a sum is impossible in general (both parts can carry mass). Needed: L as a subset of B_D is the
box of height ⌊b^{m/3}⌋ (exact boundary: |k|∞ ≤ x iff |k|∞ ≤ ⌊x⌋ for integers); `high` must hold for every k with
K > b^{m/3} at exactly β = b^{i−m}/N and H = ⌊G^{-1}/β⌋, with the same normalisation (factor 4, interval I,
phase 2ut + 3vt²) as Q_k; if `high` needs d ≤ b/10 or K ≤ D, so does the bound. No need of d ≤ b/10 by my
derivation (only the record's scales through `high`).

## 4. Comparing the sample mean of |A|² with ℰ(F) (what `measured` must contain)

E_j |A(t_j, z(t_j))|² over the sample t_j = (j + ξ)/N ∈ I against ℰ(F) needs: (a) display (4) applied to the test
|A(τ_J, ·)|²/4 (degree ≤ 2D, norm ≤ 1 when |F| ≤ 2) at frozen times τ_J per cell J; (b) the cost of freezing t in
the first argument: |A|² moves by O(D H|β| w) by the gradient bound (needs a Lipschitz bound on F, ~8πD);
(c) the count weights Pr(J) replaced by 4w (error O(1/(Nw))); (d) unfreezing in continuous measure on each J at the
same cost, giving 4∫_I Σ|a_k|²|p_k(t)|² dt; (e) the identification of that diagonal with the spatial integral
(inner identity of §2). 328's `time_mean` is announced to do (a) to (d) with S = Σ|a_k|² 4∫|p_k|²; 332 must only
add (e) via the identity, with the same F = poly D a, the same D = cutoff, the same β = R/N, H = steps, the same
sample window and normalisation. Constant: whatever `time_mean` has ((512π + 1)G^{-3}) unchanged.

## 5. The end bound (`test`)

Cauchy–Schwarz on the sample: |E_j U A|² ≤ E_j|U|² E_j|A|² ≤ E_j|A|² (|U| ≤ 1 on the sample), then §4 and §3:
≤ 16π² G^{-10} + 3G^{-4} + (512π + 1)G^{-3}. Against C4.92's (16π² + 1024π + 837)G^{-3} ≈ 4211.9 G^{-3}: here
≈ 1609.5 G^{-3} + lower order, smaller, because the integrated high response decays like G^{-4} (vs 833G^{-3}
sampled) and the freezing constant is 512π + 1 (vs 1024π + 4). For the prepared F of C4.88 the hypotheses Σ|a|² ≤ 1,
low sum ≤ 16π²b^{-10γi}, |F| ≤ 2, Lipschitz 8πD must be exactly conclusions of `prepared_test`.

## 6. Where I expect a statement of this shape to fall short

- The inner integral a complex integral, or `space` defined with a different A (conjugation, β·V vs βP).
- The factor 4 or the interval on one side only; `timeSpectrum` of 328 with another normalisation than Q_k.
- `high` of 330 with other H, β, phase or normalisation; its low/high boundary not the complement of C4.88's box.
- `time_mean` of 328 with a different sample window, a different D, a hypothesis not discharged (Lipschitz).
- Not the record's convolution: F is the finite node sum of C4.85/C4.88; (6) is proved for polynomials, and the
  identification with the record's F̂ stays on paper; nothing about (5), (1) or conjecture 4 (OPEN).
- The range: the end statements carry ⌈100/γ⌉ ≤ i and 100γ < min(c, 1 − 4c): b ≥ 500,010, i ≥ 50,001; no
  content at a reachable size. `six`, `inner_*`, `outer_*`, `energy_eq`, `unit_response` hold at every size.
