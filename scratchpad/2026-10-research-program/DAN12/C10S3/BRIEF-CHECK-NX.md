# Brief: independent check of a written proof (the digit sum of n³ over all n ≤ x)

You are an independent checker (analytic number theory; careful, adversarial). You did not write the proof and
you owe it nothing. Work alone on this host: spawn no subagents; write only scripts and their outputs inside
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10S3/check4/` (create it; nothing anywhere
else); `python3 -I`, `nice -n 19`, at most 2 processes, **every run under `timeout 300`**, a few CPU-minutes in
total; exact integer roots by Newton iteration. Do not touch any process you did not start. Record times with
`date -u`. **Do not write a report file**: your report is your hand-back message. If the harness declines a tool
call, do not work around it: say so.

## What to check

`../PROOF-NX.md` (`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C10S3/PROOF-NX.md`) claims
Theorem S₃ˣ and Corollary Fˣ: for a prime-power base b = pʲ ≥ B₀ ≈ 2^15598.65 and n uniform on {1, …, m} (or a
sub-interval), with w the number of base-b digits of m³: #{n ≤ m : s₃(n) = s} = m·(b − 1)·ν_m(s)·U_w(s)·(1 + ϑ) for s a
cube residue modulo b − 1 within C·b·√w of w(b − 1)/2, with an explicit ϑ that tends to 0 as m → ∞ in a fixed
base; s₃ is the sum of the base-b digits of n³. It modifies two earlier proofs in the same directory, `PROOF.md`
("S3": n over the integers whose cube has exactly w digits, b = 2ᵏ) and `PROOF-PRIMES.md` (prime-power bases and
the fixed-base corollary), which build on `DAN12/C10/PROOF.md` and `DAN12/C10S/PROOF.md`. Those four files have
been checked: take their lemmas as proved **as stated**, and check every use. Read only those five files.

## Your job

Assume there is an error and look for it.

**Part A: reading.** Re-derive every step of the new proof; verdict per item ("holds" with your own reason, or the
first failing line: FATAL, REPAIRABLE or COSMETIC). Check every inequality as written at its extreme points,
every derivative quoted, and the direction of every rounding. Points that deserve suspicion:
- Padding cubes with leading zeros to w digits: is the product formula applied to the right strings; does the
  model and its exact inversion (S3 §2) survive when the top digits may be zero and when the interval is [1, m]
  or a sub-interval (is anything used about the leading digit, or about the interval being a full length class)?
- The transfer lemma for the new interval: the lower bound on its length against b^(w/3) (the parameter κ₀), the
  new width constant, and the claim that the denominator bound is unchanged.
- The claim that D, W_low and every constant of the conclusion are unchanged: the growth of K₂ and of the suffix
  length by κ₀, the condition D ≥ K₁ + K₂ + κ₀ + 2 (said to hold with equality at A = 1, κ₀ = 10: check it for every
  A ≥ 1 and κ₀ ≤ 10), the telescoping bound, (τ), the arc-mass exponents in E_small and E_big (the extra factors
  of G), the final bound 2b^(−1.2A−3/2).
- The residue count on [1, m] and on a sub-interval; the bound |η| < b^((4−w)/3); the lower bound on the main term.
- The edge average: the top D digits now have a law that includes zeros; is "any law on [0, 2D(b − 1)]" enough,
  and is the centre w(b − 1)/2 the right one?
- Corollary Fˣ: the cases (α), (β), the least w covered, the limit for a fixed base.

**Part B: experiments that could falsify** (scripts and outputs in `check4/`). At least:
1. The padded product formula, the model identity and the inversion identity exactly at toy size on [1, m] and
   on sub-intervals, for m not at a length boundary (for example b = 5, 7, 8, 9 with w = 4 … 6 and several m).
2. The length bound M³ ≥ b^(w−κ₀) in exact integers for [1, m] (κ₀ = 1) and for sub-intervals with M ≥ m₂/b (κ₀ = 4),
   over many (b, m), including m just above a length boundary.
3. The parameter inequalities with exact or high-precision arithmetic for A from 1 to 10⁶ and κ₀ from 0 to 10,
   log₂ b ∈ {15598.65, 15599, 10⁵}: every condition the proof states, including the one said to hold with equality.
4. The residue count and |η| < b^((4−w)/3) in exact integers at small b and several m.
5. The statement at toy size in a fixed small base with m growing and not at length boundaries (for example
   b = 7 or 8, m from 10³ to as far as a minute allows; and b = 67 by sampling): the total-variation distance
   between the exact law of s₃ on [1, m] and (b − 1)·ν_m(s)·U_w(s): does it decrease as m grows (about like 1/√w)?
   Far below the theorem's range; a sanity check of the statement.
A test must be able to fail; say for each what outcome would have contradicted the proof.

## Hand back (your only report; at most 500 words)

A table (item, verdict, reason or failing line); the experiments with numbers and what would have falsified;
what you could not verify; and one overall verdict in these words: "no error found", "repairable errors" or
"fatal error". Do not soften a finding and do not inflate one.
