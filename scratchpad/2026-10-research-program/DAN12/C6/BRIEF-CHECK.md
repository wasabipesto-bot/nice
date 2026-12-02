# Brief: independent check of a written proof

You are an independent checker (analytic number theory; careful, adversarial). You did not write the proof and
you owe it nothing. Work alone on this host, write only inside
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C6/check2/` (create it), spawn no subagents,
record times with `date -u`.

## What to check

`../PROOF.md` (same directory tree: `/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C6/PROOF.md`)
claims: for θ = 0.635 there is B such that every base b ≥ B with b mod 5 ≠ 1 has a natural number n with
ℓ_b(n²) + ℓ_b(n³) = b whose digits of n² and n³ together take at least θ·b distinct values. Read only that file.
Do **not** read the other files of the directory (`NOTES.md`, `SKETCH.md`, `check.py`, its outputs, the briefs):
your reading and your tests must not be shaped by the author's. The proof says nothing is cited; hold it to that.

## Your job

Assume there is an error and look for it. Two parts, both required.

**Part A: line-by-line reading.** For every lemma, corollary, proposition and each numbered subsection of §7:
re-derive the statement yourself; write "holds" with a one-line reason of your own, or the first line that fails
and why, classed FATAL (the theorem is not proved by this route), REPAIRABLE (say exactly how, and whether θ or the
structure changes), or COSMETIC. Points that deserve suspicion because they cannot be machine-checked at the real
parameters:
- Proposition 6.2: exhaustiveness of the three cases; every upper and lower bound on den(α₃), den(α₂), den(α₁)
  in every sub-case (N₃ = 0; N₂ = 0; μ₃ ≤ 3s; μ < 2s; μ = μ₂ versus μ = μ₃); the integrality after x = q·y + r and
  x = Q·z + ρ; whether the hypotheses of Corollary 3.7(a), (b) and Lemma 3.6 really hold where used (ranges of the
  denominators, the size of the y-intervals, X versus Y).
- Lemma 5.3 / Corollary 5.4: is the list 𝓛 independent of a; does it contain every pair that Proposition 6.2
  needs (both values of c, every configuration inside the good set, every frequency vector including those with
  zero components); the count of violating a (divisors of b^∞ in (G, Gb], residue classes via (∗), intervals);
  the comparison with the size of the tree 𝒯, including the units-digit restriction a ≡ −1 (mod b).
- Lemma 4.2 and the windows: the pigeonhole on levels; gaps between windows of the same power; what happens when
  windows of different powers interleave; the claim gcd(N_e, b^∞) = gcd(h_{W_e}, b^∞).
- Proposition 4.5: majorant and minorant, the Fourier coefficient bound, the count K of boxes, the choice of
  H_i, ρ, τ₀, and the relative error ε_b; that Ψ is needed for all non-zero h, including h supported on a proper
  subset of the windows.
- §7: the Bonferroni inequality, the binomial estimates, the count g of good positions, monotonicity of f, the
  final numbers (recompute them).
- Parameter consistency for all large b: λ ≤ s, s + λ ≤ (1 − 10δ)T₀, X ≥ b^{b/11}, growth of D_i and H_i, each of
  (B1)–(B6) eventually true, and that no condition silently needs b to be prime or coprime to 6.

**Part B: experiments at toy scale that could falsify a step** (Python, `python3 -I`, a few CPU-minutes at
`nice -n 19`; scripts and outputs in `check2/`). The real parameters are out of reach, so test the *statements*
with small b and with the roles of the parameters kept (s digits fixed below, x over an interval, positions
classed as in §6). At least:
1. For several small bases including composite ones with factors 2, 3, 5 (for example 6, 7, 10, 12, 15, 30) and
   several low parts a from the greedy tree: compute exact exponential sums Σ_x e(h·u(x)) for single positions and
   for pairs of positions (same power and different powers), over x-intervals of length b^T for a few T, and
   compare |sum|/X with what the three cases predict (small when the relevant denominator is in range; large only
   when a resonance of the kind §5 excludes is present). Try to **construct** a resonance the conditions of §5 do
   not exclude: a low part a, positions inside the good set and a frequency for which the sum is large.
2. Joint digit frequencies at pairs and triples of good positions (both powers) against b^(−j), exhaustively over
   x for small parameters; report the largest relative deviation and where it occurs (near the edges of the good
   set? at specific a?).
3. Lemma 5.2 and the violator count of Lemma 5.3 by brute force at small parameters (count the a < b^s violating a
   condition, compare with the bound).
4. The mean number of distinct values over x for greedy a at a few bases between 20 and 100, against the proof's
   lower bound formula evaluated at the same (s, g) (with the actual finite-b binomials, not the limit).
A test must be able to fail; say for each what outcome would have contradicted the proof.

## Deliver

`check2/REPORT.md`: a table (item, verdict, your reason or the failing line), the experiments with numbers and the
outcome that would have falsified, a list of everything you could not verify, and one overall verdict: "no error
found", "repairable errors" or "fatal error", in those words. Do not soften a finding and do not inflate one.
Hand back a summary of at most 250 words.
