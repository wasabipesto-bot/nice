# Brief: Theorem S₃ for prime-power bases, and the fixed-base corollary

You are a prover (analytic number theory: exponential sums, digit functions, local limit theorems). Work alone:
spawn no subagents. Write only your deliverables (`PROOF-PRIMES.md`, `check_primes.py`, `check_primes_out.txt`,
`NOTES-PRIMES.md`) inside `/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10S3/`; do not edit
any other file there; no scratch files anywhere else. Edit files with the file-editing tool, not with shell
commands. Python (`python3 -I`, `nice -n 19`, at most 2 processes, **every run under `timeout 300`**) for
numerical checks only; integer roots by an exact Newton iteration, never by a float-seeded search. Touch no git
repository, push nothing, contact no website. Take times from `date -u` at the moment you write them. **If the
harness declines a tool call, stop that step and say so in your hand-back; do not do the same thing by another
tool.**

## Read first

1. `PROOF.md` in that directory, all of it: Theorem S₃ for b = 2ᵏ (checked by three readers). It is what you extend.
2. `FIXED-BASE.md`: the director's deduction that Theorem S₃, with A := log_b w, gives a local limit theorem in a
   **fixed** base. Not yet checked by anyone: check it as part of your work.
3. `../C10/PROOF.md` (§4, Lemmas 2.1, 3.2, 5.1, 6.2) and `../C10S/PROOF.md` (Lemma 6.2′, Lemma U) as far as
   `PROOF.md` cites them.

## What to prove

**(1) Theorem S₃ for prime-power bases.** Let p be a prime, j ≥ 1, b = pʲ (so every prime and every prime power,
including b = 2ᵏ), with b ≥ B₀, B₀ the least real with 1164·ln(ln B₀ + 4) ≤ ln B₀ (about 2^15599; give it). Then the
statement of Theorem S₃ of `PROOF.md` holds verbatim (same parameters, same constants if they survive; say which
change), with "dyadic" replaced by "denominator a power of p".

The director's reading of where b = 2ᵏ is used in `PROOF.md` (verify each; find any other place):
- C10 Lemma 6.2(a) and the first assertion of (b), C10S Lemma 6.2′, and Lemma 6.3 of `PROOF.md`: rationals whose
  denominator is a power of 2. For b = pʲ: a rational y with denominator pᵛ ≤ b^(K+1) has bⁱy ∈ ℤ for i ≥ K + 1; for any
  other rational y, bⁱy ∉ ℤ for every i ≥ 0 and ‖bⁱy‖ ≥ 1/den(y) (the denominator of bⁱy divides den(y)); the
  recurrence argument of Lemma 6.2′ needs only that lower bound and τ ≤ 1/(b + 1). Part (d) of Lemma 6.3 needs
  gcd(p, b − 1) = 1. State and prove the lemma for b = pʲ in full.
- Parity of b: Lemma 3.1* counts cells assuming b even; C10 Lemma 3.2 (|φ₁(u)| ≤ 0.96 for ‖u‖ ≥ 1/(3b)) is proved
  through two half-sums, which needs b even; Lemma U* says "b even"; G := k·ln 2 + 4 should read ln b + 4. Give the
  odd-b versions with proofs (b = pʲ is odd for p > 2).
- Everything else (the product formula, the inverse theorem, the transfer lemma, the arc mass, the model and its
  exact inversion, §7's bookkeeping, §8) should be independent of the arithmetic of b: confirm it line by line
  and say so, or say what changes.

**(2) Corollary F (fixed base), for these bases.** For b = pʲ ≥ B₀ fixed and w → ∞: the statement and proof of
`FIXED-BASE.md`, verified or corrected: in particular that **nothing in the proof of Theorem S₃ fails when A
grows with w** (every place where A, m₀, K₁, K₂, D, c₁ enter: the standing hypotheses of §7, the inequalities (i)–(iii)
of Proposition 7.3*, Lemma 4.6, the use of w ≤ b^A, §8.4–8.5), and the explicit error
25(C + 1)D/√w + 0.43w^(−1/3) + 1.48·b^(−1/2)·w^(−0.0465) with D ≤ 563·log_b w + 1563 for every w ≥ b.

**(3) Remarks, not proofs (at most 150 words each):** (a) what changes for a general integer base (the low edge
must cover the index at which bⁱr stabilises, up to about K₁·log₂ b); (b) what is needed to pass from "n whose cube
has exactly w digits" to "n ≤ x" for arbitrary x (sub-intervals in the transfer lemma; summing over lengths).

## Rules of the proof

- **Complete, or a precise gap.** If a step does not go through, stop and write exactly what fails and what
  weaker statement you do prove.
- Cite `PROOF.md`, C10 and C10S by lemma number where you use them unchanged, with one line on why the hypotheses
  hold for b = pʲ. Everything that changes is proved in full.
- **Write every inequality in the form you actually use, check it at its extreme points, and round every
  constant in the safe direction, saying which direction that is** (the last three proofs each had an unsafe
  rounding or a mis-stated inequality).
- `check_primes.py`: numerical checks of every new or changed lemma at parameters where it can fail (odd prime
  bases such as 67, 127, 257, 1021; prime powers such as 81, 125, 243, 343), exit non-zero on failure; a sampling
  sanity check of the statement in a small prime base (for example b = 67 or 127 with w = 30 and 120: the
  total-variation distance between the sample and (b − 1)ν(s)·Gaussian shrinks with w), under `timeout`.

## Deliver

`PROOF-PRIMES.md`, `check_primes.py` with `check_primes_out.txt`, `NOTES-PRIMES.md` (at most 250 words: what is
proved; what changed; every point you are less than sure of, most doubtful first). Hand back at most 250 words:
proved or gap, the statements exactly as proved, whether `FIXED-BASE.md` stands, the doubtful points.
