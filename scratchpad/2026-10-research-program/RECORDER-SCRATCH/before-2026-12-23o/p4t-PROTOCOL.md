# P4T test protocol (fixed before any run)

Written 2026-12-23 22:08 UTC (`date -u` 22:08:27), before any program of P4T was written or run.

## What is tested

(TB) of `W2/P4-SINGLE-LABELS.md` §6 is a per-fibre statement at parameters (κ ≈ 650|J|, band of ≈ 5κ positions)
that have no analogue at any base reachable by exact computation. What can be computed is the *averaged* form that
the sufficiency argument actually uses (stated in the report as (TBA)):

  for a top-band position p and a label set J (every label once, m ≡ 1, E = E(J, m)):
  ρ(p, J) := Pr_{n∈I_b}(E | digit_p(n) ∈ J) / Pr_{n∈I_b}(E)        (and ρ_mod := same numerator / P_b(m)).

(TBA) asserts ρ_mod ≤ C with C absolute as |J| grows. In the uniform model ρ ≡ 1 at every position exactly
(Remark 7.1 of the report, m ≡ 1). A block-level proxy of the fibre form (TB) is also computed:

  ρ_H(p, J) := Pr(E | digit_p ∈ J, H) / Pr(E | H),  H = the top two digits of n (a level-1 block).

(TB) conditions on the top block AND the low part a; conditioning on a as well leaves too few events per cell for
rare E, so the block level is the finest computable proxy. This is a declared limitation.

## Position classes

For power e and level t: top-distance d = ℓ_e − t (d = 1 is the leading digit), bottom-distance t + 1.
Classes: TOP_d^e (d = 1..4 exhaustive runs, 1..8 sampled runs), BOT_k^e (k = 1, 2; sampled 1..4), MID = positions with
top-distance ≥ 3 and bottom-distance ≥ 3 (exhaustive runs) resp. ≥ 10 (sampled runs). The real band Θ(ĥ₁) lies
below the determined top digits, so its analogue is TOP_d with d ≥ 2; d = 1 is reported but not used for verdicts.

## Null (truth known)

(i) The model: the same estimator applied to uniform iid digits on the same positions (ρ = 1 exactly in
expectation, Remark 7.1); calibrates noise. (ii) MID positions of the real data: for a marked middle position the
factorisation "marked digit × rest" is proved on the middle (Lemma M1⁺ of the report), and the edges enter the
statistic identically for band and middle positions, so MID isolates the effect of where the marked digit sits.
The null range = [min, max] of ρ over MID positions, per base and J.

## Runs

- Run A [exhaustive, M4]: b ∈ {17, 18, 19, 20, 22, 23, 24, 25, 27, 28, 29, 30}, all n ∈ I_b. Label sets m ≡ 1:
  small_q = {1..q} and rand_q (fixed seed, labels drawn from all of [b]), q = 1..6. Statistics ρ, ρ_mod per position,
  ρ_H per block for TOP_1..4 and MID positions.
- Run B [sampled, M4]: b ∈ {102, 128, 199, 200} (one per shape b mod 5 = 2, 3, 4, 0), 2·10⁷ uniform samples of I_b
  each (fewer if timing forces it; the number used is reported), label sets rand_q and small_q, q ∈ {2, 4, 6, 8};
  plus the model control (iid digits) at the same b and sample size. Statistic ρ per position class.

## Verdict rules (fixed now)

Let z be the binomial z-score of ρ against the class-free value 1 (normal approximation on the counts).
- **Refutation** (in the tested range, of a constant-C (TBA)): for some class TOP_d^e with d ≥ 2, at ≥ 2 bases,
  ρ ≥ 2·(null max) at the largest q tested, with z ≥ 5, AND the point estimates of ρ increase with q over all
  tested q at those bases. For ρ_H: the 95th percentile over blocks (blocks with ≥ 30 expected events) of a TOP_d
  class (d ≥ 2) ≥ 2× that of MID and increasing with q at ≥ 2 bases.
- **Support**: for every TOP_d^e class with d ≥ 2, every base and J: ρ lies in [null min / 1.25, null max · 1.25] or
  within 3σ of 1; and no class shows a monotone increase in q at more than one base. Same for ρ_H with the 95th
  percentiles.
- **No evidence either way**: anything else, including noise too large to separate the classes.
- Whatever the outcome: these are tests at b ≤ 200, of averaged/proxy forms; they say nothing about b → ∞, about the
  per-fibre (TB), or about |J| near b^(1/3).

## Arithmetic

Parameter arithmetic for any theorem proved here (`params_u2.py`, ivory, seconds) evaluates explicit inequalities
only and is labelled [C] as such.
