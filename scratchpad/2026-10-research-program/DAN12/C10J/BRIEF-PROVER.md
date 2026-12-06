# Brief: prove exact balance among 2ʲ blocks of the alphabet (an extension of a written proof)

You are a prover (analytic number theory: exponential sums, digit functions, local limit theorems). Work alone:
spawn no subagents. Write only inside
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10J/`. Python (`python3 -I`, `nice -n 19`,
at most 2 processes, a few CPU-minutes) for numerical checks only. Touch no git repository, push nothing, contact
no website. Take times from `date -u` at the moment you write them.

## Read first

1. `SKETCH.md` here: the statement aimed at, why the existing proof should reach it, the step the director is
   least sure of, the kill criterion.
2. `../C10/PROOF.md`, all of it: the written proof of the case j = 1 (Dan Stoyell's conjecture 10), which you are
   extending. It was read line by line by three independent readers; treat its lemmas as proved, but check for
   each one you use that its statement really covers your use.
3. `probe_*.out` here: sampled block counts at b = 32 … 2048 against the multinomial model.

## The theorem to prove

Notation of `../C10/PROOF.md`: b = 2ᵏ, 4 ∤ k, A_b. For j ≥ 1 put m = 2ʲ and let the block of a digit d be
⌊d·m/b⌋ (its top j bits). For n ∈ A_b let N_c(n), c = 0 … m − 1, be the number of base-b digits of n² and of n³
(with multiplicity, leading digits included) in block c. n is *balanced at level j* if N_c(n) = b/m for every c.

**Theorem J.** For every fixed j ≥ 1 there are k₀(j) and an explicit ε_j(b) → 0 (b → ∞) such that for every
b = 2ᵏ with k ≥ k₀(j) and 4 ∤ k:

  |P_{n∈A_b}(n balanced at level j) / M_j(b) − 1| ≤ ε_j(b),  M_j(b) = b! / ((b/m)!ᵐ · mᵇ).

Wanted with it, if they come at no extra cost: (i) the comparison behind it, sup over angle vectors of
|χ(θ) − χ_mod(θ)| ≤ E_tot(j, b) for the characteristic function of the vector (N_c); (ii) the same asymptotics for
every target vector (s_c) with Σs_c = b and max|s_c − b/m| ≤ C√b, with the multinomial point probability in
place of M_j(b); (iii) how large j may be as a function of k if every constant is followed (the director's
estimate: the L¹ condition gives j ≤ k/2400 or so; the edge count against the fluctuation gives 8ʲ ≪ b).

## What is expected to change, and what is not (the director's reading; verify, do not trust)

- Unchanged because they do not see the test function: Lemma 1.1, 1.2; Lemma 2.1 (stated for arbitrary f_i); §4
  (the inverse theorem); Lemma 6.1 (transfer); Lemma 3.3 (Lipschitz, any f with |f| ≤ 1).
- Lemma 3.1 (envelope): f is constant on m intervals of length b/m, so φ is a sum of m geometric sums; the
  envelope and G grow by a factor of about m. Lemma 5.1 (arc mass) then has to be read with the new envelope.
- Lemma 3.2 (ρ) and Lemma 6.2 (non-dyadic rationals): for block-constant f with |f| ≤ 1,
  |φ(t)| ≤ |sin(πBt)|/(B|sin πt|) with B = b/m. Note the rational r = 1/(b − 1): ‖r·bⁱ‖ = 1/(b − 1) for every i, so
  no threshold above 1/b can be used for non-dyadic arcs, and at ‖t‖ ≈ 1/b the bound is only ρ_j = 1 − c/m², not
  0.96. The product over the middle positions is then exp(−c′·b/m²)-small, which has to beat the target
  M_j(b) ≈ b^(−(m−1)/2).
- §7 (the comparison χ − χ_mod): the threshold on the size of the Weyl sum, the number of edge positions and
  E_tot must be re-chosen so that E_tot ≪ M_j(b).
- §8 (inversion): Fourier inversion on [0, 1)ᵐ, and elementary two-sided bounds for multinomial point
  probabilities near the centre with explicit constants (the edge digits move the target by at most their
  number).
- §9: the constants; k₀(j) explicit if you can, otherwise effective with the binding conditions named.

## Rules of the proof

- **Complete, or a precise gap.** If a step does not go through, stop and write exactly what fails, what would
  be needed, and what weaker statement your argument does prove (for example a fixed j only, or balance up to a
  bounded defect). A precise gap is a good result; a proof with a soft step is not.
- Cite `../C10/PROOF.md` by lemma number where you use it unchanged, and say in one line why its hypotheses hold
  in your use. Everything that changes is proved in full in your file. Nothing else is cited except standard
  facts you name (Stirling's bounds with explicit constants count as standard if stated).
- Do not weaken the statement silently, and do not strengthen what `../C10/PROOF.md` proves by reading more
  into a lemma than its statement.
- `check.py`: a numerical check of every new or changed lemma at parameters where it can fail (the envelope,
  ρ_j, the r = 1/(b − 1) example, the multinomial bounds), written so that a false lemma would make it exit
  non-zero.

## Deliver

`PROOF.md` (self-contained apart from the cited lemmas of `../C10/PROOF.md`), `check.py` with its output, and
`NOTES.md` (at most 250 words: what is proved, with which constants; what changed against the sketch; every
point you are less than sure of, most doubtful first). Hand back a summary of at most 200 words: proved or gap,
the statement exactly as proved, the range of j, the doubtful points.
