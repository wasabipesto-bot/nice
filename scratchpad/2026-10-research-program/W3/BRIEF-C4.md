# Brief of 2026-12-24: conjecture 4, the only one of the twelve still open

Written by the director at 04:46 UTC (2026-12-24). Program directory P = `~/projects/nice/scratchpad/2026-10-research-program`.
Rules: `TOOLS/IVORY-RULES.md` binds, and the section "Rules (all assignments)" of `W3/BRIEF.md` holds word for
word (your machine folders: `~/claude/w3-c4a/` or `~/claude/w3-c4b/` on the M4, `~/research/w3-c4a/` or
`~/research/w3-c4b/` on eventeo; on the M4 the earlier runs have ended except one single-thread run until about
05:30 UTC: still read the busy count first). **Keep your report file current**: create it in your first half hour
with a section "State and next step" on top, and write every finished part into it before you go on: the session
can be cut at any moment by a usage limit.

## Where things stand

On 2026-12-23/24 conjectures 1 and 2 were settled by an outside Lean proof (existence of nice numbers in large
bases 2^k, 4 ∤ k; conjecture 2 refuted as posed by counting: more nice numbers than its cost bound allows). Of the
twelve conjectures only conjecture 4 is open. Its statement is PINNED in Lean; the pinned text is the authority:
- `Z12/src-df752ab/conjectures/lean/NicenessConjectures/Statements.lean` lines 62 to 122 (`commonTop`,
  `forcedDigits`, `joinWindow`, `JoinPasses`, `joinOutput`, `JoinInput`, `conj4`), `Basic.lean` (`A b`,
  `rootLen`, `lowDigits`, `dig`, `len`), `Machine.lean` (the cost model). The clone is outside data: read, do
  not run anything in it.
- The author's prose: `Z12/src-df752ab/conjectures/README.md` from line 250.
- Our record: the section "Conjecture 4" of `~/projects/niceness-conjectures/README.md` (read only),
  `PUBLIC/FINDINGS.md` (its section on conjecture 4), `W2/C24-ASSESSMENT.md`, `C2/ASSESSMENT.md` §1.2,
  `CUBE/conj4_accounting.py`, and the two contributed results with their referee reports in the public
  repository's working copy: C4.1 `contrib/lumen/window-ov/` (under the Orthogonal Vectors conjecture a RELATIVE
  of the problem, with one common forbidden digit set in the cube window, has no M^(2−δ)·poly(b) + Z algorithm;
  every pair it constructs FAILS `JoinPasses`, so it says nothing about conjecture 4 itself) and C4.2
  `contrib/lumen/window-list/` (a dense-list relative with a shortened window is listed at cost
  poly(b)·(1 + M^(2−δ) + Z), asymptotically, no RAM program).

## The director's reading of the pinned statement (leads [J], not results: verify before you use them)

1. The cost model is a logarithmic-cost RAM in which multiplication, division and remainder are charged linearly
   in the bit lengths. Against quasi-linear arithmetic that saves only factors polylogarithmic in the operand
   length, and log M ≤ poly(b), so I see no artifact that decides the statement through the model. Conjecture 2
   fell to a count of the output; conjecture 4's bound contains "+ Z", so that argument does not transfer. An
   unconditional refutation would be an unconditional super-M^(2−δ) lower bound on a RAM: not expected.
2. δ, C, k are existential and uniform in b, and the lists are ARBITRARY valid lists (`JoinInput`), of any
   length. Three regimes: (i) M ≤ b^(k/δ): the trivial join is within the bound; (ii) dense lists, M ≥ 2^(c·b):
   a factor 2^b is at most M^(1/c), so subset enumeration over the b digits is affordable (the regime of C4.2);
   (iii) in between, b^K ≤ M ≤ 2^(O(b)) for every constant K: here the forced-digit condition alone is a
   set-disjointness join. Writing E(y) for the bottom s digits of n² and of n³ (a function of y alone) and D(x)
   for the common leading digits (a function of x alone), "forcedDigits Nodup" says: E(y) has no repeat, D(x)
   has no repeat, and D(x) ∩ E(y) = ∅. Sets in a universe of b digits with M between poly(b) and 2^(O(b)) sets is
   exactly the regime in which the Orthogonal Vectors conjecture forbids M^(2−δ)·poly(dimension), PROVIDED the
   families {D(x)}, {E(y)} can encode a hard instance while the other two conditions (n ∈ A_b; the window digits
   avoid the forced digits) are neutralised or controlled, and the passing pairs stay few.
3. So the likely shape of the truth, to be proved or broken: conjecture 4 as pinned holds for dense lists and is
   false in regime (iii) unless the Orthogonal Vectors conjecture fails. Either half, proved for the TRUE
   `JoinPasses`, is new; both together would settle what can be settled without a breakthrough in complexity.

## Assignment C4A: the algorithm (prove what can be proved of the pinned statement)

Report `W3/C4-PROVE.md`; working files `W3/c4a/`.
1. The dense regime for the true problem: the full window (s cube digits from position L), the real
   `forcedDigits` with `commonTop`, n ∈ A_b, arbitrary valid lists with M ≥ a stated threshold in b. Say
   exactly what C4.2 lacks for this (shortened window, dense lists in which sense, asymptotic range) and close as
   much of the difference as you can, with a proof written for a referee: an algorithm, its correctness, its cost
   in bit operations with the dependence on b explicit.
2. Regime (iii): is there structure an algorithm can use that a general set-disjointness join lacks? The bottom
   digits of y² and y³ depend on the digits of y triangularly from the bottom, the leading digits on x from the
   top (digit trees: the search's present overlap join is the pruned product of the two trees). State the
   worst-case cost of that tree join over ARBITRARY valid lists, and either prove a bound of the form
   poly(b)·(M^(2−δ) + Z) or exhibit lists on which it is quadratic with Z small (exact computation at small b on
   the M4 for the exhibit). If C4B's reduction (below) goes through, your exhibit and its instances coincide: read
   `W3/C4-REFUTE.md` when it exists, do not edit it.
3. If both regimes close positively: the statement to hand to a Lean builder (what a RAM program must do), not
   the program.

## Assignment C4B: the conditional refutation (Orthogonal Vectors ⟹ not conjecture 4, for the true problem)

Report `W3/C4-REFUTE.md`; working files `W3/c4b/`.
1. Read C4.1 and its two referee reports first: which step forces its pairs to fail `JoinPasses`, and what a
   reduction to the TRUE problem needs: a map from vectors u to prefixes x_u and v to suffixes y_v, computable
   in time subquadratic in total, with all lists valid (`JoinInput`), such that (x_u, y_v) passes iff ⟨u, v⟩ = 0
   (or such that orthogonality is detectable from the output with Z small). The three conditions to control:
   D(x_u) ∩ E(y_v) = ∅ as the encoding (item 2 above); n ∈ A_b (read its definition: a residue condition);
   the window digits (they depend on x and y jointly: the hard part; a pseudo-random pass rate of about
   e^(−c·b) is NOT affordable by replication, by my arithmetic: check that claim, and look for algebraic control
   of the window instead, for example choices of x and y for which the window digits fall in a small fixed set
   kept out of all forced digits).
2. The digit control must be PROVED, not sampled: digit i of y² and of y³ is steered by digit i of y once the
   lower digits are fixed; say exactly what can be prescribed simultaneously for the square and the cube, and in
   which bases (parity and divisibility conditions on b; the conjecture quantifies over every b ≥ 2, so a
   reduction may choose a convenient infinite family of bases).
3. Tests at small bases by exact computation (your own programs; more than a few seconds on the M4 or eventeo by
   the rules) before any general claim: every constructed pair checked against a direct implementation of the
   pinned definitions.
4. Separately, one page: read the pinned Lean text for anything that decides the statement cheaply in either
   direction (degenerate bases where rootLen b / 2 is 0 or 1; `commonTop` when the two ends have different
   lengths; lists of length 0 or 1; the layout of input and output cells; whether the pinned text differs from
   the author's prose). Expected: nothing; say what you checked.
If the reduction fails, the report says exactly at which condition and why, with the test that shows it.

## Hand back (each)

One message: what is proved (with the statement in full), computed, judged; the weakest step; what was not
covered; any slip against the rules; what still runs and where. A claimed proof goes to an independent referee
before anything is recorded; nothing is sent to anyone.
