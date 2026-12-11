# Brief: write ONE self-contained proof of the digit-sum theorem

You are a prover and an editor (analytic number theory). Work alone: spawn no subagents. Write only your
deliverables (`PROOF.md`, `check.py`, `check_out.txt`, `NOTES.md`) inside
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10U/`; do not edit any other file anywhere;
no scratch files elsewhere. Edit files with the file-editing tool, not with shell commands. Python
(`python3 -I`, `nice -n 19`, at most 2 processes, **every run under `timeout 300`**; exact integers or Fractions
where a claim is exact) for numerical checks only. Touch no git repository, push nothing, contact no website. Take
times from `date -u` at the moment you write them. **If the harness declines a tool call, stop that step and say
so in your hand-back; do not do the same thing by another tool. Never kill a process.**

## The job

A theorem has been proved across seven files, each building on the earlier ones by "used unchanged" and "replace
this lemma by that". Write **one document that proves it from scratch**: every lemma stated once, in the
generality and with the constants the final theorem needs, with a complete proof. A reader who has only your
`PROOF.md` and a list of classical facts must be able to check everything. No sentence of the form "as in S3",
"see C10", "used unchanged" may remain: the sources are named only in a provenance appendix.

This is a consolidation. **Do not invent new arguments and do not re-tune constants**; keep the parameters and
the numbers of the sources, so that the result is the same theorem. If a source step is wrong or unjustified,
do not fix it silently: write the correct argument and record the place in `NOTES.md` (file, line, what was
wrong). If an error changes the theorem, stop and report that first.

## Sources (read all of them; sibling directories of `C10U/`)

1. `../C10/PROOF.md` ("C10"): §2 (the product formula, Lemma 2.1; the digit cells), §3 (Lemma 3.2 as far as it is
   used), §4 (Lemmas 4.1, 4.2 only), §5 (arc sets, Lemma 5.1), §6 (Lemma 6.2 as far as it is used).
2. `../C10S/PROOF.md` ("C10S"): Lemma 6.2′, the inequality (τ) of §7.2′, Lemma U and §8.3 as far as S3 uses them.
3. `../C10S3/PROOF.md` ("S3"): the theorem for P = X³, base 2ᵏ, n with cubes of exactly w digits. The spine of the
   proof: §2 (characteristic function, the model, exact inversion), §3 (envelope, Lipschitz), §5 (arc mass), §6
   (dichotomy, Dirichlet kernel), §7 (the comparison), §8 (Lemma U*, the edge average, the main term).
4. `../C10S3/PROOF-PRIMES.md` ("SP"): §1 (audit for every integer base), §2.1–2.2 (envelope and the bound ρ for any
   parity), §2.4 (Lemma U* for every integer base).
5. `../C10S3/PROOF-NX.md` ("NX"): all n in an interval by padding with leading zeros; sub-intervals.
6. `../C10D/PROOF.md` ("D"): Part I (Proposition W_d, the inverse theorem for the top coefficient, every degree) and
   Part II (Theorem S_P and Corollary S_P for a general polynomial; the parameters; the redone §8.4; Lemma m₀(P)).
7. `../C10D/PROOF-ALLBASES.md` ("AB"): Lemma 6.3^b and the parameter D_b for a base that is not a prime power.

## The statements to prove (fix the wording, not the mathematics)

Notation to define once: e(x), ‖x‖, digit_i, s_b, U_N, c_N, σ_N², ε_U*(N), L := log₂ b (real),
λ_b := max over primes p | b of ln b/(v_p(b)·ln p).

**Theorem A (inverse theorem for the top coefficient).** For every d ≥ 1 let (a_d, e_d, c_d, f_d) be defined by
(a₁, e₁, c₁, f₁) = (0, 0, 0, 1) and D's recursion. If P(m) = γ_d m^d + … + γ₀ is a real polynomial, M ≥ 1 an integer,
0 < δ ≤ 1 and |Σ_{0≤m<M} e(P(m))| ≥ δM, then some integer 1 ≤ Q ≤ 2^{a_d}δ^{−e_d} has ‖Qγ_d‖ ≤ 2^{c_d}δ^{−f_d}M^{−d}. Give the
table for d ≤ 6, the closed forms e_d = (2/3)(4^{d−1} − 1), f_d = (d − 1)e_d + 2d, and the facts used later
(g_d := 2e_d + f_d ≥ 10, f_d ≥ e_d, f_d ≥ d, e_d + f_d ≥ 8 for d ≥ 2).

**Theorem B (the local limit theorem on an interval).** Let d ≥ 2, (a, e, c, f) := (a_d, e_d, c_d, f_d), g := 2e + f,
B₀(d) := max(e^{x₀(g)}, 2^{2a+c+4}, e^{40}) with x₀(g) the zero of x − 3g·ln(x + 4) on (3g − 4, ∞). Let b ≥ B₀(d) be an
**integer**, P ∈ ℤ[X] of degree d with leading coefficient 1 ≤ ℓ ≤ b^{a′} (a′ ≥ 0 an integer), I a set of M ≥ 1
consecutive integers, w ≥ 1 an integer with 0 ≤ P(n) < b^w on I, κ₀ ∈ {1, …, g} with 2ℓM^d ≥ b^{w−κ₀}, A ≥ 1 real,
and the parameters

  m₀ := ⌈1.8A + (2a′ + κ₀)/(2g)⌉ + 4,  K₁ := e·m₀ + a′ + 1,  K₂ := f·m₀ + κ₀ + 1,
  τ₁ := (2a′ + κ₀ + 2)/(3g),  Y := m₀/3 + 1.2A + 2 + τ₁,  c₁ := 17Y,
  **D := ⌈λ_b·K₁⌉ + K₂ + a′ + ⌈2.2A + m₀/3⌉ + 4**,  W_low := 2D + (K₁ + 2)·⌈c₁L⌉,

with W_low ≤ w ≤ b^A. (This D is AB's D_b; for a prime power it is D's D.) Conclusions (i), (ii), (iii) exactly
as in D's Theorem S_P / AB's Theorem S_P^b, written out in full (the definitions of N, X, y₀, u, ν₊, ν₋, ε, the
additive error 2b^{−1.2A−3/2}, the bound 25λ + 0.43w^{−1/3} under |s − c_w| ≤ C·b·√w, 0 ≤ C ≤ 0.33√(ln w),
λ := (C + 1)D/√w ≤ 10⁻³, the bracket for (b − 1)ν_I(s), the final relative error).

**Theorem C (all 0 ≤ n < m in a fixed base; the final statement).** Let d ≥ 2, b ≥ B₀(d) an integer, P ∈ ℤ[X] of
degree d with leading coefficient ℓ ≥ 1 and P(n) ≥ 0 for every integer n ≥ 0, a′ ≥ 0 an integer with ℓ ≤ b^{a′} and
a′ ≤ log₂ b, H := max(1, the absolute values of the lower coefficients), m ≥ (dH)², w := the number of base-b
digits of P(m), A := max(1, log_b w), D := D(A) with κ₀ = 1, 0 ≤ C ≤ 0.33√(ln w), |s − w(b − 1)/2| ≤ C·b·√w.
Assume (α) w ≥ b, or (β) W_low(1) ≤ w < b and (C + 1)D(1)/√w ≤ 10⁻³. Then #{0 ≤ n < m : s_b(P(n)) = s} = 0 if
R_P(s) = 0, and otherwise it equals m·(b − 1)·ν_m(s)·U_w(s)·(1 + ϑ) with (b − 1)ν_m(s) = R_P(s)(1 + η),
|ϑ| ≤ 25(C + 1)D/√w + 0.43·w^{−1/3} + 1.48·b^{−1/2}·w^{−0.0465}, |η| ≤ (b − 1)/m; the same on {1, …, m}; for fixed b and P
both errors tend to 0 as m → ∞. State B₀(d) for d = 2, 3, 4 (rounded up, saying so), and the values of D and W_low
at d = 3, a′ = 0, A = 1 for a prime power and for b a power of ten. Add the remark on leading coefficients above
b^{⌊log₂ b⌋} (D, revision note) and a Gaussian form of U_w(s) with its error (S3's Lemma U*).

## Structure (suggested; change the order if a dependency requires it, and say so in NOTES)

0. Statements and notation (as above), a one-paragraph outline of the proof, and what is classical.
1. Exponential sums: the Vinogradov-type lemma, van der Corput's inequality, Dirichlet's lemma; proof of Theorem A.
2. Digit-product functions: the product formula for their Fourier transform; cells.
3. The local factor φ₁: the envelope and its sum G = ln b + 4 (every integer b in the range), the bound ρ = 0.96
   away from integers, the Lipschitz bound, the Dirichlet-kernel product.
4. Arc sets and the arc-mass lemma (position-dependent envelopes).
5. The transfer lemma (large exponential sum ⟹ the frequency is on an arc), for a general P on an interval.
6. Rationals against the points J/(b − 1): the b-smooth dichotomy with its recurrence; the inequality (τ).
7. The characteristic function, the model, the exact inversion; the standing inequalities (items 1–7 of D II.4
   with the final D); the comparison sup_θ|χ − χ_mod| ≤ 2b^{−1.2A−3/2} (small sums, large sums).
8. Sums of uniform digits: Lemma U* for every integer base, with its proof; the edge average.
9. Proof of Theorem B: the residue law, (i), (ii) (the computation for D ≥ 60), (iii).
10. Proof of Theorem C: the lemma on m₀(P), the range conditions for w ≥ b (with the final D), the limit.
11. Numbers. Appendix A: the classical facts used, each stated precisely. Appendix B: provenance (which source
    lemma each statement comes from) and the list of differences from the sources.

## Rules of the proof

- **Every proof complete.** Where a source says "the same argument as …", write the argument. Where a source
  proves a lemma for b = 2ᵏ or b = pʲ and a later file extends it, write the final proof once.
- State for each lemma exactly which hypotheses on b it needs (integer ≥ 64, ≥ 128, ≥ B₀, …).
- Write every inequality in the form you use, check it at its extreme points, compute every derivative you
  quote yourself and state the exact range where the sign holds, and round every constant in the safe
  direction, saying which direction that is. Known slips of the sources that must not be copied: D II.7 said
  "decreasing for x ≥ 4" where the derivative is negative only for x > 5; D's table gave 1.14·10¹² for
  1.140624·10¹²; S3 §8.5 uses 6b²/(b² − 1) ≤ 6.0000001 and 0.21/w ≤ 0.01·w^{−0.6534001}, which need b ≥ e^{40} and
  w ≥ 6600 here.
- Say plainly in section 0 what is not new: Theorem A's statement without explicit exponents is Exercise 21 of
  T. Tao, "254B Notes 1: Equidistribution of polynomial sequences in tori" (2010; "Higher order Fourier
  analysis" §1.1), proved there by the same route; and that the problem answered is Problem 2 of Drmota, Mauduit
  and Rivat, J. London Math. Soc. 84 (2011), for integer polynomials in large bases, in the central window.
- `check.py`: one script that re-verifies, section by section, every exact identity at toy size (product
  formula; the model's expansion and the exact inversion for general P in composite and prime-power bases;
  the arc count; the dichotomy by brute force), every exponent identity of Theorem A for d ≤ 6 in exact
  integers, every numerical inequality at its extreme parameters, B₀(d), and the constants of sections 8–10.
  All under `timeout`. You may adapt code from the sources' check scripts (`../C10D/check.py`,
  `../C10D/check_allbases.py`, `../C10S3/check*.py`, `../C10S/check.py`, `../C10/check.py`), but the script must
  stand alone.

## How to work

Write `PROOF.md` section by section with the file-editing tool, saving after each section, so that nothing is
lost. Before writing a section, read the source passages it consolidates. Expect the document to be long
(12,000–18,000 words). If you cannot finish in one run, stop at a section boundary, leave the file consistent,
and say exactly which sections are complete and which are missing.

## Deliver

`PROOF.md`; `check.py` with `check_out.txt`; `NOTES.md` (at most 400 words: what is complete; every place where
you departed from a source or found a slip or an unjustified step in one, with file and line; doubtful points,
most doubtful first). Hand back at most 300 words: complete or which sections are missing; the three theorems'
numbers (the table of Theorem A for d = 2, 3, 4; B₀(d)); every source slip found; the doubtful points.
