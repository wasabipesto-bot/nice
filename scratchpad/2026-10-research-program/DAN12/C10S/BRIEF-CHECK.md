# Brief: independent check of a written proof (a local limit theorem for a digit sum)

You are an independent checker (analytic number theory; careful, adversarial). You did not write the proof and
you owe it nothing. Work alone on this host: spawn no subagents; write only inside
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10S/check2/` (create it; scripts and their
outputs only; no scratch files anywhere else); `python3 -I`, `nice -n 19`, at most 2 processes, a few
CPU-minutes. Record times with `date -u`. **Do not write a report file** (the harness declines it): your report
is your hand-back message. If the harness declines any other tool call, do not work around it: say so.

## What to check

`../PROOF.md` (that is `/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10S/PROOF.md`) claims
Theorem S: for b = 2ᵏ, k ≥ 36369, 4 ∤ k, the proportion of n ∈ A_b whose base-b digits of n² and n³ sum to exactly
b(b − 1)/2 is (b − 1)·U_b(b(b − 1)/2)·(1 + error) with |error| ≤ 1.2·10⁷/b, U_b being the law of the sum of b
independent uniform digits; an explicit estimate of the main term against √(6/(πb)); and an off-centre version.
It builds on an earlier proof,
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10/PROOF.md`, which has been checked: take
that file's lemmas as proved **as stated**, and check that every use made of them is covered by their statements
and hypotheses. Read only those two files. Do **not** read anything else in either directory (`SKETCH.md`,
`NOTES.md`, `check.py`, outputs, briefs, probes): your reading and your tests must not be shaped by the author's.

## Your job

Assume there is an error and look for it. Two parts, both required.

**Part A: line-by-line reading.** For every numbered item of the new proof: re-derive it yourself; "holds" with a
one-line reason of your own, or the first line that fails and why, classed FATAL (the theorem is not proved by
this route), REPAIRABLE (say exactly how, and whether the statement changes) or COSMETIC. **Check every
inequality in the form written, at its extreme points** (signs for negative arguments; constants rounded in the
wrong direction). Points that deserve suspicion:
- The lattice: Σ(n) ≡ 0 (mod b − 1) on A_b; the reduction of the inversion to the window |θ| ≤ 1/(2(b − 1)),
  including the factor b − 1 and the window's endpoints.
- The envelope for f(d) = e(θd), θ in the window: one envelope for the true factor φ₁(t − θ) and the model factor
  μφ₁(t), in every cell including those next to 0; its sum; where it is applied.
- The non-dyadic lemma with the threshold τ: every non-dyadic rational (try r = J/(b − 1), 1/(b + 1), 1/3, and
  rationals with large odd denominators); the passage to ‖bⁱα − θ‖ ≥ 1/(3b); both middle products small.
- That the constants of the earlier proof (threshold b³, D = 705, K₁, K₂, κ, (B2), k₀ = 36369) can stay with the
  new envelope sum; the size of E_tot.
- The explicit local limit theorem for sums of uniform digits (every bound on D(θ) = sin(πbθ)/(b·sin πθ) and its
  logarithm, the ranges, the tails, the error constant), the lower bound at the centre, the control under shifts
  of at most E(b − 1), the evenness of the number of middle digits, and the comparison of the two averages over
  the edge.
- The final arithmetic: 1.2·10⁷/b, the two-sided estimate against √(6/(πb)), the off-centre bound and its
  condition on C.

**Part B: experiments that could falsify a step** (Python; scripts and outputs in `check2/`). At least:
1. The envelope by brute force over a fine grid of t and of θ in the window, b ∈ {64, 256, 1024, 4096}.
2. The non-dyadic lemma: exhaustively for small (b, K) and by sampling for larger, with the stated τ and with a
   slightly larger τ (to see whether the statement is sharp or wrong), and the derived bound ‖bⁱα − θ‖ ≥ 1/(3b)
   over the window, including b = 64 and b = 128 if the proof states a condition on b there.
3. Every bound on D(θ) and log D(θ) on fine grids over the stated ranges for b from 64 to 2²⁰.
4. The explicit local limit theorem and the shift bound against exact convolutions for b ∈ {8, 16, 32, 64} and
   several N (exact rational arithmetic or big integers), including the extreme shifts allowed.
5. The exact value of (b − 1)·U_b(b(b − 1)/2) for b ∈ {64, 128, 256} against the two-sided estimate.
6. The statement against sampling: for b = 64, 128, 512 sample at least 2×10⁵ roots of A_b uniformly and compare
   the frequency of Σ = b(b − 1)/2 with (b − 1)·U_b(centre) (a sanity check of the statement, far below the
   theorem's range; also confirm that every sampled Σ is ≡ 0 mod b − 1).
7. The final arithmetic of the error terms at k = 36369.
A test must be able to fail; say for each what outcome would have contradicted the proof.

## Hand back (your only report; at most 500 words)

A table (item, verdict, your reason or the failing line); the experiments with their numbers and the outcome
that would have falsified; everything you could not verify; and one overall verdict in these words: "no error
found", "repairable errors" or "fatal error". Do not soften a finding and do not inflate one.
