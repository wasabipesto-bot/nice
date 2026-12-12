# XII: conjecture 12 for every base — plan and kill criterion (written 2026-12-12 02:20 UTC, before the work)

**Claim sought.** For every base b, the only nice root of shape [a]^u [c]^v (a ≠ c, a ≠ 0) is 69 in base 10.
Known: the reduction of `DAN12/C12/SKETCH.md` (v ≤ J(c), u ≤ K(a), u + v = L) and a computation to b = 10⁵.

**Plan.**
1. *Exact digit formulas.* Every low digit of n² (n³) is floor(b·{φ(k)}) with φ a polynomial of degree 1 (2) whose
   coefficients have denominators m², m³ (from b⁻¹ ≡ 1 − m + m² mod m³); likewise every leading digit of (a/m)²,
   (a/m)³ and, away from the junction exponents, every middle digit of n², n³. Write them as
   "top base-m digit of an explicit residue, plus 0 or 1". Prove and test exactly.
2. *Slow digits.* From the formulas, find the mechanism that keeps the 2v low digits distinct for v ≈ 0.6·L
   (c = b − 3: the square digits stay in one residue class mod 4, the cube digits in another, and the cube's
   own first self-collision is at k + k' = m/4 − 6). Characterise the digits with J ≥ θL, θ = 0.3, and test the
   characterisation on all bases to a few thousand.
3. *Kill slow pairs* through the middle digits (segments of n² between the exponents 0, v, 2v, L, L+v, 2L are
   arithmetic progressions mod m with slopes ±c², ±(c² − 2ac), ±a², ±(2ac − a²); n³ likewise with quadratics),
   or by a residue-class count, or by a finite enumeration of the slow pair shapes.
4. *Say exactly what the generic (non-slow) case needs* for a proof for every base.

**Kill criterion.** Stop and report the precise obstruction if (i) a formula of step 1 has a counterexample that
cannot be repaired, or (ii) two attempts at step 3 give neither a forced collision nor a finite enumeration.
Independently of step 3: if step 4 shows the generic case needs a pair-correlation (scale 1/m) statement that
elementary arguments cannot give, the conjecture for every base is out of reach on this route, and the
deliverable is the partial results with that obstruction stated.
