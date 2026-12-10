# Brief: the digit-sum local limit theorem for every degree and every integer polynomial

You are a prover (analytic number theory). Work alone: spawn no subagents. Write only your deliverables
(`PROOF.md`, `check.py`, `check_out.txt`, `NOTES.md`) inside
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10D/`; do not edit any other file anywhere;
no scratch files elsewhere. Edit files with the file-editing tool, not with shell commands. Python
(`python3 -I`, `nice -n 19`, at most 2 processes, **every run under `timeout 300`**; exact integer roots by Newton
iteration, never floating point) for numerical checks only. Touch no git repository, push nothing, contact no
website. Take times from `date -u` at the moment you write them. **If the harness declines a tool call, stop that
step and say so in your hand-back; do not do the same thing by another tool. Never kill a process.**

## Read first

In `../C10S3/`: `PROOF.md` ("S3": Theorem S₃, digit sum of n³ in base 2ᵏ, n with cubes of exactly w digits),
`PROOF-PRIMES.md` (prime-power bases b = pʲ ≥ B₀ = e^10812.16; Corollary F: a fixed-base theorem with
A = max(1, log_b w)), `PROOF-NX.md` (all n ≤ m by padding with leading zeros; Corollary Fˣ). Each has been read by
three readers. `../C10/PROOF.md` §2, §4, §5 and `../C10S/PROOF.md` as far as they are cited. In this directory:
`SKETCH.md` (two observations, a predicted statement, a probe) and `probe.py`.

## What to prove

**Part I. An inverse theorem for the TOP coefficient, every degree, explicit constants.**

> **Proposition W_d.** For every d ≥ 1 there are explicit integers a_d, e_d, c_d, f_d ≥ 0 such that: if
> P(m) = γ_d m^d + … + γ₀ is a real polynomial, M ≥ 1 an integer, 0 < δ ≤ 1 and |Σ_{0≤m<M} e(P(m))| ≥ δM, then some
> integer 1 ≤ Q ≤ 2^{a_d}δ^{−e_d} has ‖Qγ_d‖ ≤ 2^{c_d}δ^{−f_d}M^{−d}.

By induction on d from the geometric sum (d = 1), using only C10 Lemmas 4.1 and 4.2: difference once
(Δ_hP has degree d − 1 and top coefficient d·γ_d·h), apply W_{d−1} on the many h with a large differenced sum,
pigeonhole the denominator, then Lemma 4.1. These are Steps 1–2 of the proof of C10 Proposition 4.5; Steps 3–4
(the second coefficient) are NOT needed here, and it is they that produce the exponents 78 and 232. Give the
recursion for (a_d, e_d, c_d, f_d) in closed form or as a table for d ≤ 6, treat the small-M case honestly (the
bound must hold for every M ≥ 1), and state the values at d = 2, 3, 4. My own recursion is in `SKETCH.md`; derive
yours independently and then say where the two differ.

**Part II. The theorem for a general polynomial.** Let d ≥ 2, P ∈ ℤ[X] of degree d with leading coefficient
a_d ≥ 1 and P(n) ≥ 0 for every integer n ≥ 0. Let b = pʲ be a prime power, s_b the base-b digit sum,
R_P(s) := #{x mod b − 1 : P(x) ≡ s (mod b − 1)}.

> **Theorem S_P (aim).** There is an explicit B₀(d) such that for every prime power b ≥ B₀(d), every such P with
> a_d ≤ b^{a′} (a′ ≥ 0 an integer that may enter the constants), every m ≥ m₀(P) (explicit, e.g. in terms of d and
> the height of P), with w := the number of base-b digits of P(m) and A := max(1, log_b w), under explicit
> conditions on w of the kind of Corollary Fˣ, for 0 ≤ C ≤ 0.33√(ln w) and |s − w(b − 1)/2| ≤ C·b·√w:
>
>   #{0 ≤ n < m : s_b(P(n)) = s} = m·(b − 1)·ν_m(s)·U_w(s)·(1 + ϑ),   (b − 1)ν_m(s) = R_P(s)(1 + η),
>
> with explicit bounds for ϑ and η that tend to 0 as m → ∞ with b and P fixed; and the count is 0 when R_P(s) = 0.

Organise it so that the dependence is visible: state every changed lemma for an abstract inverse-theorem input
"W(d; a, e, c, f)" and give the parameters (m₀-of-the-proof, K₁, K₂, D, c₁, W_low, the base threshold, the side
conditions of the form "log₂ b ≥ …") as explicit functions of (d, a, e, c, f, A, a′, κ₀). Then substitute Part I.
State B₀(d) numerically for d = 2, 3, 4, and the constants D, W_low and the final error bound at d = 3, a′ = 0.

What I expect to change (verify; do not trust): (1) the transfer lemma (S3 Lemma 4.6, NX Lemma 4.6ˣ): the Weyl sum
is over n in an interval with phase αP(n); only its top coefficient α·a_d matters, so α is within V_T·b^(−w) of a
rational of denominator ≤ a_d·Q_T; the interval's length against b^(w/d) (P(m) ≤ 2a_d·m^d for m ≥ m₀(P)); the
κ₀ of NX for sub-intervals. (2) All bookkeeping that carried 78, 232, 240, 711/714: K₁, K₂, p₀, s₀, D, the
condition (K) (κ ≤ 1/3 with κ = (2e + f)·ln G/ln b), W_low, c₁, the conditions "2²⁴⁰ ≤ b" etc. (3) The residue
law: s_b(P(n)) ≡ P(n) mod b − 1; ν_m against R_P(s)/(b − 1) (P mod b − 1 has period b − 1 in n); the lower bound
for the main term used against the additive error (R_P(s) ≥ 1 when non-zero). (4) Nothing on the digit side
(product formula, envelopes, arc mass, the dichotomy at J/(b − 1) and its p-adic form, the Dirichlet kernel,
Lemma U, the edge average): confirm lemma by lemma that the polynomial does not enter, in one table.

Points to settle explicitly, each with a sentence in the proof:
- Is anything needed about gcd(a_d, b) or gcd(a_d, b − 1)? About the lower coefficients? About monotonicity of P
  on [0, m)? (If P is not monotone near 0, w is still the digit length of max_{n<m} P(n) = P(m − 1) or so for
  m ≥ m₀(P): define w precisely.)
- **Consistency at d = 3, P = X³ (a kill criterion):** your theorem must reproduce the statement of
  `PROOF-NX.md` (same main term, same shape of error) wherever both apply, with constants at least as good; if
  it does not, stop and report the discrepancy as the first line of your hand-back.
- Confirm or refute: no step of S3, PRIMES or NX uses the second-coefficient conclusion of C10 Proposition 4.5.
- Optional, only if it is free: integer-valued P ∈ ℚ[X] (the form in which the literature poses the problem).

## Rules of the proof

- **Complete, or a precise gap.** Do not weaken the statement silently. A gap is a good result: name the line.
- Cite S3, PRIMES, NX, C10, C10S by lemma where used unchanged, with one line on why the hypotheses hold; prove
  in full everything that changes. Part I is proved in full.
- Write every inequality in the form you use, check it at its extreme points, compute every derivative you quote
  yourself, and round every constant in the safe direction, saying which direction that is.
- `check.py`: the exponent arithmetic of Part I as exact integer computations for d ≤ 6; the differencing
  identity and Lemma 4.2 numerically at degrees 4 and 5; every changed inequality of Part II at extreme
  parameters; the product formula and the exact inversion for a general P at toy size (for example b = 5, 7, 8,
  9; degrees 2, 3, 4; one non-monic P), to 10⁻¹⁰; B₀(d) for d = 2, 3, 4 by solving the condition numerically
  with the direction of rounding stated. All under `timeout`.

## Deliver

`PROOF.md`, `check.py` with `check_out.txt`, `NOTES.md` (at most 250 words: what is proved; where you departed
from this brief; doubtful points, most doubtful first). Hand back at most 250 words: proved or gap; the theorem
exactly as proved; the table (a_d, e_d, c_d, f_d) and B₀(d) for d = 2, 3, 4; the doubtful points.
