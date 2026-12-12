# Brief: "below exhaustive, round 4": one explorer, one lens

You are a researcher (algorithms and number theory). Work alone: do NOT spawn subagents. No Lean, no other
machines: you read, reason, and run exact experiments in Python on this host (ivory):
`nice -n 19 timeout 300 python3 -I script.py`, standard library only; several short runs rather than a long one.
Everything is under `/home/claude/projects/nice/scratchpad/2026-10-research-program/`. **The message that gives
you this brief names your lens** (X1 … X6 below) and your directory `PUSH24/X/<lens>/`.

## The problem

A *nice number* in base b is an n whose square and cube together use every base-b digit exactly once (so
ℓ(n²) + ℓ(n³) = b; n has L ≈ b/5 digits). 69 is nice in base 10; no other is known. The search
(github.com/wasabipesto/nice) enumerates. Every method known does work proportional to the number of candidates
that pass both ends: a digit of n fixed at the low end fixes one low digit of n² and one of n³, a digit fixed at
the high end fixes leading digits; the other 3L output digits are known only when n is complete. The best
join (two digit trees, low and high, whose lists overlap) costs about b^(L/2)-type work with large savings
from pruning on repeated digits; nothing below that exponent is known ("conjecture 2": list all nice numbers
in b^((1/2−ε)L)), and a join through middle digits of the cube ("conjecture 4") is open.

## Read first (it is short, and it is the point of the exercise not to repeat it)

`PUBLIC/DEAD-ENDS.md` in full (three closed rounds: prescribing middle digits and solving; exact cover, SAT,
inclusion–exclusion, the representation technique; the hunt for hidden structure; pairing as orthogonal
vectors; signature joins; a lower bound in a "view" model; counting identities; conjecture 4's accounting and
its hardness for arbitrary lists; constructions). For detail on what you touch: `BX/ROUND2.md`, `BX/ROUND3.md`,
`BX/a1-progressions/NOTES.md`, `BX/a2-digitsets/NOTES.md`, `BX/a3-adversary/NOTES.md`, `N5/REVIEW.md`, `CX/NOTES.md`,
and the entries BX.1, BX.2, BX.3, CX.0, CX.2, N5.1 of `EXPERIMENTS.md`. New tools since those rounds, which
none of them had: an exact finite Fourier expansion of a digit event on ℤ/b^(t+1) whose coefficients vanish at
non-zero multiples of b (`LEAN610/BLUEPRINT-6.md` §4, D3); an inverse theorem for cubic exponential sums with
explicit exponents and its consequence for sums with rational coefficients (D2 there); the exact description
of which low digits can be prescribed and at what cost (D4.10 there; `DAN12/C6/PROOF.md` §2).

## The lenses

- **X1. Lattices.** n with a prescribed *interior* block of digits of n² (or of n³, or of both) as a small-root
  or closest-vector problem: n = n₀ + x with x in a range, digits s…s+t of n² prescribed means
  frac(n²/b^(s+t+1)) in an interval: a quadratic (cubic) polynomial of x near a lattice. When is this solvable
  by lattice reduction faster than enumerating x (Coppersmith-type bounds: how long may the block be relative
  to the unknown part)? Does it give a way to *enumerate* the x passing a middle test in time proportional to
  the number passing, for blocks long enough to matter?
- **X2. The two ends together.** A root is known modulo b^s (low part) and to leading precision (high part).
  For a pair (low part, high part) the unknown middle of n is short. Is there a test on a middle output digit
  that is computable from the pair without completing n for all pairs at once: bilinear structure in
  (low, high) of the middle digits of n² = (high·b^t + mid·b^s + low)², sum-product or FFT-type batching over
  one side, and what it would have to beat (the overlap join's certified digits).
- **X3. Carries as a finite machine.** n³ = n·n² and n² = n·n: schoolbook multiplication with carries. Count or
  enumerate the n with all output digits distinct by dynamic programming over digit positions with a state
  that summarises the carries and the set of used digits: the used-digit set is the obstacle (2^b states);
  is there a compressed state (inclusion–exclusion over small forbidden patterns, a truncated moment state)
  that gives an exact or a provably pruning count for *subtrees*, so that most subtrees are discarded without
  listing their members?
- **X4. Counting without visiting, with the new expansion.** The number of nice n in a residue class and
  leading-digit range as an exact exponential-sum expression through the digit expansion above: which sums
  are cheap (the coefficients vanish at multiples of b; only frequencies with bounded structure matter?), and
  does any truncation give a certified bound "this subtree contains no nice number" cheaper than visiting it?
  The earlier verdict (Ryser and Fourier identities need about 2^64 cancelling counts) is the bar to beat.
- **X5. Where the odds are.** If a whole base cannot be finished, order matters: the conditional probability
  of niceness given the certified digits of a field (the low and leading digits that the search fixes) is
  not constant. Quantify from the exact edge laws how unevenly the expected number of nice numbers is spread
  over the search's work units at bases 64 and 65 (a Lorenz curve: what share of the odds lies in the best
  10 %, 30 % of the units by a statistic computable before searching), and whether an ordering by that
  statistic would raise the odds per unit of work.
- **X6. Your own.** Read the dead ends, then propose and test the one idea you judge most likely to give
  anything, provided it is not on the list.

## What you must deliver, whatever the outcome

1. `SKETCH.md` first, within your first ten minutes: the idea in half a page, what would count as success
   (a different exponent, a new necessary condition that prunes, a constant factor above 1.3 on the pairing
   term, a certified exclusion), and **your kill criterion**.
2. An **exact experiment** at small bases (say 10–24, where everything can be enumerated and nice or nearly
   nice numbers can be listed) that could show the idea working or failing, with the script and its output.
3. `NOTES.md`: what you tried, the numbers, and a verdict in one of three forms: **works** (how much, on what
   evidence, what to build next); **fails** (the precise reason, in two sentences fit for the dead-ends file);
   **open** (the one sub-question that decides it, and how to test it).
Be exact about what is proved, what is measured and what is a guess. A clear negative is a result.

Write files with the file-writing tool, only under your directory. Do not contact any network service. If the
harness declines a tool call, stop that step and say so. Times from `date -u`.

## Hand back (under 200 words)

Your lens; the idea in two sentences; the experiment and its numbers; the verdict (works / fails / open) with
its reason; the paragraph for the dead-ends file if it fails.
