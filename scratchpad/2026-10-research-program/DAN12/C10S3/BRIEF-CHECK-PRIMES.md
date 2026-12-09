# Brief: independent check of two claims (prime-power bases; a fixed-base corollary)

You are an independent checker (analytic number theory; careful, adversarial). You did not write the proofs and
you owe them nothing. Work alone on this host: spawn no subagents; write only scripts and their outputs inside
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10S3/check3/` (create it; nothing anywhere
else); `python3 -I`, `nice -n 19`, at most 2 processes, **every run under `timeout 300`**, a few CPU-minutes in
total; exact integer roots by Newton iteration. Do not touch any process you did not start. Record times with
`date -u`. **Do not write a report file**: your report is your hand-back message. If the harness declines a tool
call, do not work around it: say so.

## What to check

`../PROOF-PRIMES.md` (`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10S3/PROOF-PRIMES.md`)
makes two claims on top of `../PROOF.md` (same directory; "S3": a local limit theorem for the sum s₃(n) of the
base-b digits of n³, n uniform on the integers whose cube has w digits, for b = 2ᵏ, k ≥ 15599, every real A ≥ 1 and
W_low(A, k) ≤ w ≤ b^A):

1. **Theorem S₃ᵖ:** the same theorem for every prime-power base b = pʲ ≥ B₀ ≈ 2^15598.65.
2. **Corollary F:** with A := max(1, log_b w) it gives a local limit theorem in a **fixed** base as w → ∞, with the
   explicit error 25(C + 1)D/√w + 0.43·w^(−1/3) + 1.48·b^(−1/2)·w^(−0.0465), D ≤ 563·log_b w + 1563 for w ≥ b.

S3 builds on `DAN12/C10/PROOF.md` and `DAN12/C10S/PROOF.md` (same tree). All three earlier files have been
checked: take their lemmas as proved **as stated**, and check every use. Read only those four files. Do **not**
read anything else in those directories (`FIXED-BASE.md`, `SKETCH.md`, notes, check scripts, outputs, briefs).

## Your job

Assume there is an error and look for it.

**Part A: reading.**
- *Claim 1.* Go through S3 and the lemmas of C10 and C10S that it cites and list **every** place where b being a
  power of 2, or b being even, is used; compare with the audit in `PROOF-PRIMES.md`. Re-derive every changed
  lemma (the dichotomy for rationals with "denominator a power of p", all four parts; the odd-b envelope and its
  sum; the direct bound for |φ₁| at distance ≥ 1/(3b); the uniform-digit-sum lemma for odd b; the threshold B₀;
  W_low and G with log₂ b real). Verdict per item: "holds" with your own one-line reason, or the first failing
  line, classed FATAL, REPAIRABLE or COSMETIC.
- *Claim 2 (the important one).* List every place in S3's proof where A or a parameter depending on A (m₀, K₁, K₂,
  D, c₁, W_low) enters, and decide for each whether it stays true when A depends on w and tends to infinity
  **with the base fixed**. Is the condition on the base independent of A? Is any constant of S3 secretly
  dependent on A being bounded (look at every "since b ≥ …", "2π ≤ b", "k ≥ 1197", at the telescoping over w
  factors, at the number of blocks N_ρ, at E_small's factor b, at Lemma 4.6)? Then the arithmetic of Corollary F:
  every bound, the case w < b, the final error. Is the result a genuine fixed-base statement, uniform for
  |s − c_w| ≤ C·b·√w?
- Check every inequality in the form written, at its extreme points, and the direction of every rounding.

**Part B: experiments that could falsify** (scripts and outputs in `check3/`). At least:
1. The dichotomy lemma exhaustively for small prime powers (for example b = 3, 5, 7, 9, 25, 27, 49 with K = 1, 2;
   every reduced r of denominator ≤ b^K and every J) and by sampling for b = 67, 125, 127, 343: every part,
   including "for all i ≥ 0" and the sharp threshold 1/(b + 1).
2. The odd-b envelope by brute force (b = 65, 67, 81, 125, 127, 243, 257, 1021; centres on cell boundaries) and its
   sum; the bound |φ₁(t)| ≤ 0.8287 for ‖t‖ ≥ 1/(3b) on fine grids for every integer b from 64 to 5000 and sampled
   larger b (odd and even), including the point ‖t‖ = 1/(3b) itself.
3. The uniform-digit-sum lemma against exact laws for odd b (65, 67, 127, 257) with N from 4 to 200, even and odd.
4. The arithmetic of Corollary F with exact or high-precision arithmetic (not floats near the margin): for
   log₂ b ∈ {15598.65, 15599, 2·10⁴, 10⁶} and A from 1 to 10⁶ on a fine grid: W_low(A, b) ≤ b^A, λ ≤ 10⁻³ for w = b^A,
   every hypothesis of S3's §7 and Proposition 7.3* (i)–(iii), the bounds on m₀, D, K₁, c₁, and the case w < b.
5. The statement at toy size in a **fixed** small base, w growing: the exact law of s₃ on the integers whose cube
   has w digits against (b − 1)·ν(s)·U_w(s), in total variation, for b = 7 and b = 8 with w from 9 to as far as a
   minute of computation allows, and for a prime base b = 67 or 127 by sampling at w = 30, 120, 480: does the
   distance decrease with w at a fixed base (about like 1/√w)? Far below the theorem's range; a sanity check of
   the fixed-base statement and of the lattice structure.
A test must be able to fail; say for each what outcome would have contradicted the claims.

## Hand back (your only report; at most 600 words)

A table (item, verdict, your reason or the failing line); the list of places where A enters with your verdict on
each; the experiments with numbers and the outcome that would have falsified; what you could not verify; and
one overall verdict for each claim in these words: "no error found", "repairable errors" or "fatal error". Do
not soften a finding and do not inflate one.
