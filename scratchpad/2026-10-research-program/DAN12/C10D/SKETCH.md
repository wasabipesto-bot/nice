# C10D: the digit-sum local limit theorem for every degree and every integer polynomial (opened 2026-12-10 05:52 UTC)

**Aim.** C10F.1 (2026-12-09) is the fixed-base local limit theorem for s_q(n³), q a prime power ≥ e^10812, n ≤ m.
Problem 2 of Drmota–Mauduit–Rivat (2011) is posed for every integer-valued polynomial of degree d ("remains open
for d ≥ 3"). Aim: the same theorem for every P ∈ ℤ[X] of degree d ≥ 2 with positive leading coefficient, in
prime-power bases q ≥ q₀(d), with q₀ explicit.

**Two observations (mine, this morning, from reading C10S3/PROOF.md §4 and §7 and C10/PROOF.md §4).**

1. *The polynomial enters the proof in one place only.* The digit side (product formula, envelopes, arc mass,
   dichotomy at the points J/(b − 1), the Dirichlet kernel, Lemma U, the edge average) never sees n³. The
   polynomial is used in: the congruence s ≡ P(n) mod b − 1 (any integer polynomial); the residue law ν; the
   length of the interval; and the transfer lemma (S3 Lemma 4.6, NX Lemma 4.6ˣ), which turns "|E e(αP(n))| ≥ 1/T"
   into "α is within V_T·b^(−w) of a rational of denominator ≤ Q_T".
2. *The transfer lemma uses only the top coefficient.* S3 Lemma 4.6 says so itself ("only γ₃ is used"), yet it
   quotes C10 Proposition 4.5, whose constants (Q ≤ 2²⁴⁰δ⁻⁷⁸, width 2⁷¹¹δ⁻²³²) are those of the SECOND coefficient
   (Step 4 of its proof). Steps 1–2 alone give the top coefficient with Q ≤ 2³¹δ⁻¹⁰ and width 2⁸²δ⁻²⁸M⁻³ for
   M ≥ 2³⁵δ⁻¹² (so about 2¹⁰⁴δ⁻³⁶M⁻³ for every M). The base threshold comes from κ = (2e + f)·ln G/ln b ≤ 1/3 with
   (e, f) the two exponents: 3·388 = 1164 today; with (10, 36) it is 168, and 168·ln(ln b + 4) ≤ ln b holds from
   ln b ≈ 1190 instead of 10812. The "top coefficient only" statement also has a two-step induction on the degree:
   difference once (degree d − 1 for d·γ_d·h on many h), pigeonhole the denominator, Vinogradov's lemma (C10 4.1).
   My recursion, to be checked against the prover's: e₁ = 0, f₁ = 1; e_d = 4e_{d−1} + 2 (so e_d = (2/3)(4^{d−1} − 1):
   2, 10, 42, 170); f_d = max(2f_{d−1} + 4e_{d−1} + 4, d(4e_{d−1} + 4)) (8, 36, 176): the second term is the
   small-M case.

**Predicted statement.** For d ≥ 2, P ∈ ℤ[X] of degree d, leading coefficient a_d ≥ 1, P(n) ≥ 0 on ℕ, prime power
q ≥ q₀(d) (q₀ from 3(2e_d + f_d)·ln(ln q + 4) ≤ ln q and side conditions; about e^190, e^1190, e^6895 for d = 2, 3, 4
if the recursion above is right; corrected 2026-12-10 after the prover had started: I first wrote e^152 and e^6600
from mis-evaluated sums 2e + f, which are 12, 56, 260), m ≥ m₀(P), w = the number of base-q digits of P(m):
#{n ≤ m : s_q(P(n)) = k} = m·R_P(k)·U_w(k)·(1 + o(1)) for |k − w(q − 1)/2| ≤ C·q·√w, with
R_P(k) = #{x mod q − 1 : P(x) ≡ k}, and 0 when R_P(k) = 0. The leading coefficient should cost only log_q(a_d) in
the denominator bound (the rational for α has denominator ≤ a_d·Q).

**Kill criteria (written before any proof work).**
- K1. The top-coefficient inverse theorem does not close by induction with explicit constants: stop the general
  degree; keep the degree-3 improvement only if it stands on Steps 1–2 of the proof already read three times.
- K2. A step of S3 / PRIMES / NX turns out to need a lower coefficient, a coprimality (a_d with q or q − 1), or
  monotonicity that the statement lacks: restrict the hypotheses and say so. If the restricted statement does not
  cover monic polynomials of degree 4, stop.
- K3. At d = 3, P = X³ the new theorem disagrees with C10S3/PROOF-NX.md (another main term, or a range the old
  proof contradicts): stop, and re-read BOTH; that would be a defect in yesterday's result.
- K4. The probe disagrees with the model's shape for general P. **Done before the prover: it agrees** (below).
- Budget: one prover run, my line-by-line reading, one independent checker that sees only the proofs. No paid
  outside referee unless the proof stands and the result is worth one (December spend is at $5.41 of $10).

**Probe (2026-12-10 05:52 UTC; `probe.py`, outputs `probe_1.out`…`probe_3.out`).** 400,000 random n per case with P(n) of
exactly w digits; the law of s_b(P(n)) against (b − 1)ν(s)U_w(s) with U_w exact. Off-lattice values: 0 in every
case. With no edge correction the total-variation distance is 2–24 % at w = 14–24 (the low and high digits are
far from uniform at this size: at b = 8 half of all cubes end in the digit 0); without the residue factor it is
15–67 %. With the model of the proof's exact inversion (E edge digits at each end kept as they are, the middle
w − 2E uniform), it falls toward the sampling noise as E grows in every case tried:

| base, P | w | E = 1 | E = 2 | E = 3 | E = 4 | noise |
|---|---|---|---|---|---|---|
| 8, n³ | 24 | 0.058 | 0.027 | 0.013 | 0.008 | 0.004 |
| 8, n² | 24 | 0.054 | 0.018 | | 0.007 | 0.005 |
| 8, n⁴ | 24 | 0.140 | 0.085 | | 0.034 | 0.005 |
| 12, 5n³ + n² + 2 | 20 | 0.026 | 0.013 | 0.007 | | 0.006 |
| 9, 3n³ + n | 22 | 0.009 | 0.004 | 0.004 | | 0.004 |
| 16, n⁴ − n² + 7n | 24 | 0.010 | 0.008 | 0.008 | | 0.008 |
| 27, n⁵ + 1 | 24 | 0.044 | 0.030 | 0.019 | | 0.011 |
| 10, n⁵ | 24 | 0.064 | | 0.039 | | 0.006 |
| 6, 7n³ + 1 | 30 | 0.037 | | 0.009 | | 0.005 |

(At b = 27, w = 14 the interval holds only 4,915 integers, so that row of `probe_2.out` measures nothing.) Powers
in bases sharing a factor with n converge slowly (long runs of low zero digits), as the proof's hundreds of edge
positions would suggest. Nothing here tests the theorem at its bases; it tests the shape of the main term for
general P, non-monic and composite cases included.
