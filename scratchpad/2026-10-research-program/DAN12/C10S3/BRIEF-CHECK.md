# Brief: independent check of a written proof (a local limit theorem for the digit sum of cubes)

You are an independent checker (analytic number theory; careful, adversarial). You did not write the proof and
you owe it nothing. Work alone on this host: spawn no subagents; write only scripts and their outputs inside
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10S3/check2/` (create it; nothing anywhere
else); `python3 -I`, `nice -n 19`, at most 2 processes, a few CPU-minutes in total, and **give every script a
hard time limit** (`timeout 300 …`): one process of an earlier agent is hung on this host; do not touch any
process you did not start. Record times with `date -u`. **Do not write a report file**: your report is your
hand-back message. If the harness declines a tool call, do not work around it: say so.

## What to check

`../PROOF.md` (`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10S3/PROOF.md`) claims
Theorem S₃: b = 2ᵏ, k ≥ 15599; n uniform on the integers whose cube has exactly w base-b digits;
W_low(A, k) ≤ w ≤ b^A for a fixed A ≥ 1; then P(s₃(n) = s) = (b − 1)ν(s)U_w(s)(1 + small) up to the additive error
2b^(−1.2A−3/2), where s₃ is the sum of the digits of n³, ν(s) = P(n³ ≡ s mod b − 1) and U_w is the law of the sum of w
independent uniform digits. It builds on two earlier proofs, which have been checked:
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10/PROOF.md` and
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10S/PROOF.md`. Take their lemmas as proved
**as stated**, and check that every use made of them is covered by their statements and hypotheses. Read only
those three files. Do **not** read anything else in those directories (`SKETCH.md`, `NOTES.md`, `check.py`,
outputs, briefs, probes): your reading and your tests must not be shaped by the author's.

## Your job

Assume there is an error and look for it. Two parts, both required.

**Part A: line-by-line reading.** For every numbered item of the new proof: re-derive it yourself; "holds" with a
one-line reason of your own, or the first line that fails and why, classed FATAL (the theorem is not proved by
this route), REPAIRABLE (say exactly how, and whether the statement changes) or COSMETIC. **Check every
inequality in the form written, at its extreme points** (signs for negative arguments, "=" against "≤", strict
against non-strict at 0, constants rounded in the unsafe direction, cross-references). Points that deserve
suspicion:
- The model χ_mod = Σ_J χ_J and the exact inversion identity; (2.1) with the conditional law of the edge sum.
- The envelope for a kernel centred at an arbitrary point (cells next to the centre, wrap-around), its sum, and
  which centre is used at which position.
- The transfer lemma for an interval of n (the application of the inverse theorem of the first earlier proof,
  the interval length against b^(w/3)).
- The arc-mass lemma with position-dependent envelopes: is its proof complete?
- The dichotomy for rationals, uniform in J, and its use with the edge length D.
- §7: for every frequency and every θ, the true product against the sum of b − 1 model products: at most one J
  matters, the others are negligible, the telescoping over up to w ≤ b^A middle factors, the factor b from the sum
  over J, the parameters (m₀, K₁, K₂, D, c₁, W_low), the L¹ condition and k₀ = 15599, the final bound.
- §8: the local limit theorem for sums of uniform digits with no upper restriction on b against N (every term of
  its error; odd N); the edge average; the arithmetic of (ii) and (iii).
- The corollary's range of bases; and whether anything silently needs w outside [W_low, b^A].

**Part B: experiments that could falsify a step** (Python; scripts and outputs in `check2/`). At least:
1. The model identity and the inversion identity exactly at toy size (for example b = 8, w = 5 or 6, D = 1, every
   n of the interval): F_J(n³) against its closed form; ∫χ_mod e(−θs) against the right side for every s.
2. The envelope by brute force for several centres (including centres on cell boundaries) and b ∈ {64, 256, 1024}.
3. The arc-mass lemma with position-dependent envelopes by brute force at small parameters, with random and
   adversarial envelopes.
4. The dichotomy lemma exhaustively for small (b, K) and every J, and by sampling for larger ones.
5. The claim that the other J′ contribute negligibly: the size of φ₁ at the points (J − J′)/(b − 1).
6. The uniform-digit-sum lemma against exact distributions with N much smaller than b (for example b = 256 or
   1024 with N from 4 to 64, even and odd) and with N much larger than b.
7. The statement against sampling at small parameters (for example b = 64 with w = 30 and 120; b = 32 with
   w = 200): the total-variation distance between the sampled law of s₃ and (b − 1)ν(s)U_w(s), and that it shrinks
   as w grows (far below the theorem's range; a sanity check of the statement and of the lattice structure).
8. The arithmetic of the parameters at A = 1 and A = 2 and of the final constants at k = 15599.
A test must be able to fail; say for each what outcome would have contradicted the proof.

## Hand back (your only report; at most 550 words)

A table (item, verdict, your reason or the failing line); the experiments with their numbers and the outcome
that would have falsified; everything you could not verify; and one overall verdict in these words: "no error
found", "repairable errors" or "fatal error". Do not soften a finding and do not inflate one.
