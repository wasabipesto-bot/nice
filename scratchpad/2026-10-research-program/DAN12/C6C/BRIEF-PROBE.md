# Brief: how many distinct digits can explicit families of roots reach in bases 2ᵏ?

You are an engineer and experimental mathematician. Work alone: spawn no subagents. Write only inside
`/home/claude/projects/nice/scratchpad/2026-10-research-program/DAN12/C6C/` on this host (ivory: 4 cores, 7 GB,
shared; at most 3 processes, always `nice -n 19`, `python3 -I`; numpy is allowed if installed, install nothing).
If a run would take more than about 40 minutes here, you may run it on the Apple M4 instead
(`ssh justin@mayalaran`; write only inside `~/claude/c6c/`, no services, at most 6 processes at `nice -n 19`,
`nohup`, record PIDs and stop processes only by PID; check what Python has there before relying on it) and copy
the outputs back. Touch no git repository, push nothing, contact no website or API. Take times from `date -u`
at the moment you write them. If a tool call is declined by the harness, do not work around it: stop that step
and say so.

Read `SKETCH.md` in that directory first (the question and its kill criterion). `../C12/SKETCH.md` and
`../C12/NOTES.md` have the digit formulas for repdigit-type n if you want them.

## Definitions

b = 2ᵏ, m = b − 1, L = ⌊(b + 3)/5⌋. A root is an n with ℓ(n²) + ℓ(n³) = b (ℓ = number of base-b digits).
cov(n) = the number of distinct digit values among the b digits of n² and n³. Bases: k = 5, 6, 7, 9, 10, 11, 13,
14 (never a multiple of 4).

## Families (roots only; say the size of each after that filter)

- **A, repdigit type:** n = ⌊P·bᴸ/m⌋ + e, 1 ≤ P < m, e ∈ {−2, …, 2}.
- **B, two runs:** u copies of a then v copies of c, u + v = L. All of them for k ≤ 7; for k ≥ 9 the pairs (a, c)
  taken from the 60 best P of family A (as digits), every u.
- **C, denominator m²:** n = ⌊P·bᴸ/m²⌋, 1 ≤ P < m². All for k ≤ 7; for larger k a uniform random sample of
  200,000 P (seeded) plus every P within 3 of a multiple of m.
- **D, other denominators:** n = ⌊P·bᴸ/Q⌋ for Q ∈ {b + 1, b² + 1, b² + b + 1, b² − b + 1, m·(b + 1)}, every P
  for Q < 300,000, else a seeded sample of 200,000.
- **R, random roots:** 20,000 uniform roots (seeded): the baseline. Expect a mean near (1 − 1/e)·b.
- You may add at most two explicit polynomial-size families of your own if you see a reason; report them
  separately and say what the reason was.

## What to report, per k and family

Size; mean, standard deviation and maximum of cov/b; the parameters of the best member; and **the maximum
expected from selection alone**: the largest of that many independent normal draws with the family's own mean
and standard deviation. A family whose best is far above that has structure; one at that level is only
selection.

For the best member of each family at each k, and for the three best of family A: split the b digits into the
five windows (square: low L digits and the rest; cube: low L, next L, and the rest) and give the number of
distinct values inside each window and the ten pairwise intersection sizes.

Inside family A also report: how many P give a square with no repeated digit at all; among those, the best
total coverage and the distribution of the cube's own distinct count; and how many P have all three cube windows
pairwise disjoint.

## The two questions to answer in words

1. Does any family reach 0.75·b at every k, and what is its best fraction at k = 13 and 14? Give the table of
   best cov/b by k for every family, next to the selection-only expectation.
2. For the members that win: what is special about their parameters (P/m near a simple fraction? P², P³ modulo m
   small or near a simple fraction of m? window offsets?). State it as a conjecture precise enough to test, and
   test it on the bases you did not use to find it.

## Checks (required)

- cov() against a plain big-integer digit loop on 200 random n per base (your fast digit extraction for base 2ᵏ
  is where a mistake would hide).
- The root filter: for 50 random n per base compare ℓ(n²) + ℓ(n³) from your code with a direct count.
- Dan's page says witnesses with 3b/4 exist at b = 8 and b = 32: find one at each (any n), as a sanity check of
  the definition; say what you found.

## Deliver

`probe.py` (and any helpers), the raw outputs, and `NOTES.md` (at most 450 words plus tables): the two answers
first, then the tables, then the checks with their numbers, then what you could not verify. Hand back a summary
of at most 200 words. Do not soften a negative result: "no family holds 0.75 at k = 13, 14" is a result.
