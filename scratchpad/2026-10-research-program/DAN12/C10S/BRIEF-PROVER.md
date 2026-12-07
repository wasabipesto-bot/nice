# Brief: prove a local limit theorem for the digit sum of n² and n³ in a growing base

You are a prover (analytic number theory: exponential sums, digit functions, local limit theorems). Work alone:
spawn no subagents. Write only inside
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10S/` (your deliverables only: `PROOF.md`,
`check.py`, `check_out.txt`, `NOTES.md`; do not edit `SKETCH.md`, this brief, `probe.py` or the probe outputs; no
scratch files anywhere else). Edit files with the file-editing tool, not with shell commands. Python
(`python3 -I`, `nice -n 19`, at most 2 processes, a few CPU-minutes) for numerical checks only. Touch no git
repository, push nothing, contact no website. Take times from `date -u` at the moment you write them. **If the
harness declines a tool call, stop that step and say so in your hand-back; do not do the same thing by another
tool.**

## Read first

1. `SKETCH.md` here: the statement aimed at, the reading of which steps of the existing proof carry over, the one
   real difference (non-dyadic arcs), the new work in the inversion, the kill criterion.
2. `../C10/PROOF.md`, all of it: the written proof you are extending (three independent readers; treat its lemmas
   as proved, but check for each one you use that its statement covers your use).
3. `../C10J/PROOF.md`: yesterday's extension of the same proof to another test function, as a model of how to
   cite the earlier proof by lemma and re-prove only what changes.
4. `probe_*.out` here: sampling at b = 32 … 512 against the model.

## The theorem to prove

Notation of `../C10/PROOF.md`: b = 2ᵏ, 4 ∤ k, I_b, A_b, w₂, w₃. For n ∈ A_b let Σ(n) be the sum of the base-b
digits of n² plus the sum of the base-b digits of n³. Let U_n(x) be the probability that n independent digits,
uniform on {0, …, b − 1}, sum to x.

**Theorem S.** There are k₀ and an explicit ε(b) → 0 such that for every b = 2ᵏ with k ≥ k₀ and 4 ∤ k:

  |P_{n∈A_b}(Σ(n) = b(b − 1)/2) / ((b − 1)·U_b(b(b − 1)/2)) − 1| ≤ ε(b),

together with an explicit two-sided estimate of (b − 1)·U_b(b(b − 1)/2) against √(6/(πb)).

Wanted with it if they come at little extra cost: (i) the comparison sup over |θ| ≤ 1/(2(b − 1)) of
|χ(θ) − χ_mod(θ)| ≤ E_tot; (ii) the same asymptotics for every s ∈ (b − 1)ℤ with |s − b(b − 1)/2| ≤ C·b^(3/2);
(iii) a remark, not a proof, on what changes for the digit sum of n³ alone (there the arcs at J/(b − 1) carry
main terms and the model has to carry n³ mod b − 1) and for bases that are not powers of two.

## What is expected to change (the director's reading; verify, do not trust)

- Σ(n) ≡ n² + n³ ≡ 0 (mod b − 1) on A_b: prove it in one line; hence χ(θ) = E e(θΣ) has period 1/(b − 1) and
  P(Σ = s) = (b − 1)∫_{|θ|≤1/(2(b−1))} χ(θ)e(−θs)dθ for s ∈ (b − 1)ℤ.
- Test function f(d) = e(θd), |f| = 1, mean μ(θ) = φ₁(−θ), transform φ_θ(t) = φ₁(t − θ). The envelope is C10's
  shifted by θ; Lemma 5.1 uses the envelope only through 0 ≤ g ≤ 1 and Σg = G.
- Non-dyadic arcs: the sketch's step 4 (threshold τ ≈ 0.84/b instead of 1/(2b); the window |θ| ≤ 1/(2(b − 1)) is
  what keeps ‖bⁱr − θ‖ ≥ 1/(3b) + b⁻⁵ at those positions). Both middle products must be shown small: the true one
  (factors φ_θ(bⁱα)) and the model's (factors μφ₁(bⁱα)).
- Dyadic arcs and the model: as C10, with μ = μ(θ).
- Inversion: the window integral of χ_mod against the full-circle integral (|μ(θ)| ≤ 0.96 outside the window);
  then the comparison of Σ_v P(Σ^edge = v)·U_(M′)(s − v) with U_b(s) = Σ_v U_E(v)·U_(M′)(s − v). This needs explicit
  control of U_(M′) under shifts of at most E(b − 1) near its centre, and the size of U_b at its centre: elementary
  but new; prove it in full with explicit constants (the centred characteristic function is D(θ)^(M′) with
  D(θ) = sin(πbθ)/(b·sin πθ), and M′ is even).
- Constants: the threshold on the Weyl sums, the number of edge positions and k₀ may stay C10's if the target
  (of order b^(−1/2)) allows; say what you chose and why.

## Rules of the proof

- **Complete, or a precise gap.** If a step does not go through, stop and write exactly what fails, what would
  be needed, and what weaker statement your argument does prove. A precise gap is a good result; a proof with a
  soft step is not.
- Cite `../C10/PROOF.md` by lemma number where you use it unchanged, with one line on why its hypotheses hold.
  Everything that changes is proved in full. Nothing else is cited except standard facts you name.
- **Write every inequality in the form you actually use and check it at its extreme points** (yesterday's
  extension stated one logarithm inequality with the wrong sign for negative arguments, and rounded one
  constant down).
- `check.py`: a numerical check of every new or changed lemma at parameters where it can fail, written so that a
  false lemma makes it exit non-zero; include the probe's numbers against your final formula at small b as a
  sanity check of the statement.

## Deliver

`PROOF.md`, `check.py` with `check_out.txt`, and `NOTES.md` (at most 250 words: what is proved, with which
constants; what changed against the sketch; every point you are less than sure of, most doubtful first). Hand
back a summary of at most 200 words: proved or gap, the statement exactly as proved, the doubtful points.
