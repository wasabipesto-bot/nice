# Brief: independent check of a written proof (an extension of an earlier one)

You are an independent checker (analytic number theory; careful, adversarial). You did not write the proof and
you owe it nothing. Work alone on this host: spawn no subagents; write only inside
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10J/check2/` (create it; no scratch files
anywhere else); `python3 -I`, `nice -n 19`, at most 2 processes, a few CPU-minutes. Record times with `date -u`.
If the harness declines a tool call, do not work around it: say so in your hand-back.

## What to check

`../PROOF.md` (that is `/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10J/PROOF.md`) claims
Theorem J: for b = 2ᵏ, 4 ∤ k, m = 2ʲ with j ≤ k/2328 − log₂(k ln 2 + 2), the proportion of n ∈ A_b whose b digits
of n² and n³ fall exactly b/m into each of the m blocks of consecutive digit values equals the multinomial point
probability up to an explicit relative error. It builds on an earlier proof,
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10/PROOF.md` (the case m = 2), which has
been checked: take that file's lemmas as proved **as stated**, and check that every use made of them is covered
by their statements and hypotheses. Read only those two files. Do **not** read anything else in either directory
(`SKETCH.md`, `NOTES.md`, `check.py`, outputs, briefs): your reading and your tests must not be shaped by the
author's.

## Your job

Assume there is an error and look for it. Two parts, both required.

**Part A: line-by-line reading.** For every numbered item of the new proof: re-derive it yourself; write
"holds" with a one-line reason of your own, or the first line that fails and why, classed FATAL (the theorem is
not proved by this route), REPAIRABLE (say exactly how, and whether the statement changes) or COSMETIC. Points
that deserve suspicion:
- Each lemma of the earlier proof said to be "used unchanged": does its *proof* use the test function only
  through what the new function also has? The inverse theorem and the transfer lemma are now applied with the
  threshold T = bᵐ, and m may be as large as 2^(k/2328): are their hypotheses (sizes of T and δ against the
  length of the sum, the denominators, the widths) still met, and is the classification into dyadic and
  non-dyadic arcs still valid with the larger denominators?
- The envelope for a function constant on m intervals; G_j; κ with G_j.
- ρ_j = 1 − 1/(6m²) at the threshold 1/(3b): for every block-constant f with |f| ≤ 1, every angle vector, and
  the model factor; the rational 1/(b − 1), whose multiples by powers of b stay at distance 1/(b − 1) from the
  integers.
- The number of edge positions D = 233m + 8 for each end of each power; that both error terms are far below
  M_j(b) uniformly in the stated range of j.
- Fourier inversion on [0, 1)ᵐ for the vector of block counts (the counts sum to b: is the point probability
  the integral claimed?); the edge-shift identity and its inequalities; the size of M_j(b).
- §9: the range of j, k₀(j) ≤ 2400j + 36369, the final bound: recompute them.

**Part B: experiments that could falsify a step** (Python; scripts and outputs in `check2/`). At least:
1. The envelope lemma by brute force over a fine grid of t for b ∈ {64, 256, 1024} and every m = 2, 4, …, b/8,
   for random block-constant f with |f| = 1 and for adversarial ones (alternating signs, a single block rotated).
2. ρ_j: the supremum of |φ(t)| over ‖t‖ ≥ 1/(3b) for the same range (and m up to 4096 with b = 8m and larger),
   for random and adversarial f, against 1 − 1/(6m²); say where the supremum is attained.
3. The arc-mass lemma with the new envelope by brute force at small parameters (b = 8 or 16, w ≤ 4, m ∈ {2, 4}).
4. The edge-shift lemma and the off-centre lemma with exact rational arithmetic on random instances, including
   the extreme ones the hypotheses allow.
5. The model against sampling: for b = 64 and 128 and m = 4, sample at least 5×10⁵ roots of A_b uniformly and
   compare the frequency of exact balance with M_j(b); say what the theorem's error term allows at such small b
   (it is not in the theorem's range; this is a sanity check of the statement, not of the proof).
6. §9's arithmetic for j = 1 … 30: the least k with Φ_j(k) ≥ 0 and 4 ∤ k against 2400j + 36369, and the error
   bound's value there.
A test must be able to fail; say for each what outcome would have contradicted the proof.

## Deliver

`check2/REPORT.md`: a table (item, verdict, your reason or the failing line), the experiments with numbers and
the outcome that would have falsified, a list of everything you could not verify, and one overall verdict in
these words: "no error found", "repairable errors" or "fatal error". Do not soften a finding and do not inflate
one. **Also put the verdict table and the overall verdict in your hand-back message (at most 400 words)**, so
that it reaches the director even if the report file cannot be written.
