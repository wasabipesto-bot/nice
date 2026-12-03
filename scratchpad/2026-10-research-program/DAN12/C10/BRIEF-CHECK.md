# Brief: independent check of a written proof

You are an independent checker (analytic number theory; careful, adversarial). You did not write the proof and
you owe it nothing. Work alone on this host, write only inside
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10/check2/` (create it), spawn no subagents,
record times with `date -u` and write the time the clock shows.

## What to check

`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10/PROOF.md` claims: for b = 2ᵏ with
k ≥ 36369 and 4 ∤ k, among the n with ℓ_b(n²) + ℓ_b(n³) = b and (b − 1) | n² + n³, at least 0.79/√b have exactly
b/2 of those b digits below b/2. Read only that file. Do **not** read the other files of the directory (`NOTES.md`,
`SKETCH.md`, `check.py`, its outputs, the briefs, anything under `ADVISOR/`): your reading and your tests must not
be shaped by the author's. The proof says it cites only Wallis' product; hold it to that.

## Your job

Assume there is an error and look for it. Two parts, both required.

**Part A: line-by-line reading.** For every lemma, proposition and numbered subsection: re-derive the statement
yourself; write "holds" with a one-line reason of your own, or the first line that fails and why, classed FATAL
(the theorem is not proved by this route), REPAIRABLE (say exactly how and whether constants change), or COSMETIC.
Deserving most suspicion:
- §4, the inverse theorem with explicit constants (Lemma 4.1's count; where 4.1 is applied in 4.4 and 4.5, are all
  its hypotheses met; the small-M cases; the pigeonhole on q_h; the residue-class splitting and Abel summation;
  whether "for every δ ∈ (0, 1] and every M ≥ 1" is really proved; the arithmetic of 2²⁴⁰, 78, 2⁷¹¹, 232).
- §5, Lemma 5.1 (the count of rationals in a widened prefix arc; wrap-around; the fallback).
- §6, Lemma 6.1 (from the average over a union of residue classes to one class; the coefficients in m; recovering
  α₂ from γ₂ and γ₃) and Lemma 6.2.
- §7 (every frequency with Z ≠ 0 covered once; κ and the dyadic sum; which digits of the frequency belong to which
  positions; that the edge envelope satisfies the hypothesis of Lemma 5.1(a); dyadic and non-dyadic cases chosen
  per power independently).
- §8 (inversion; independence in the model; the binomial bounds) and §9 (the conditions and their monotonicity).

**Part B: experiments at toy scale that could falsify a step** (Python, `python3 -I`, a few CPU-minutes at
`nice -n 19`; scripts and outputs in `check2/`). At least:
1. Lemma 4.1 by brute force on many random and adversarial (β, H, η, ε), including β near rationals with small
   denominators and the boundary of each hypothesis.
2. Propositions 4.4 and 4.5 at reachable sizes: for many polynomials with a large exponential sum (planted
   major-arc coefficients, and random ones), find the smallest Q that satisfies the conclusion's inequalities and
   compare with the bound; search for a counterexample to the *structure* (a large sum with no small Q), using
   constants scaled down to what the proof's steps would give at that M if the stated ones are vacuous there, and
   say which you used.
3. Lemma 5.1 by brute force over all h for several (b, w, Q, V), including cases near p + s = w.
4. The comparison χ(θ) against χ_mod(θ) at small b where A_b can be enumerated or sampled (b = 32, 64 with small
   D): the size of |χ − χ_mod| over a grid of θ including θ = 1/2, and P(S = b/2) against the model.
5. The transfer of Lemma 6.1 on small cases: for frequencies with a large |Z|, are α₂ and α₃ near rationals with
   small denominators as claimed (exact rational arithmetic)?
A test must be able to fail; say for each what outcome would have contradicted the proof.

## Deliver

`check2/REPORT.md`: a table (item, verdict, your reason or the failing line), the experiments with numbers and the
outcome that would have falsified, everything you could not verify, and one overall verdict: "no error found",
"repairable errors" or "fatal error", in those words. Do not soften a finding and do not inflate one. If the
harness declines the write of the report file, do not work around it: hand back the report's text and say so.
Hand back a summary of at most 250 words.
