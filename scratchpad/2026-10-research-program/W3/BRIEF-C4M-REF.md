# Brief for the referee of `W3/C4-M.md` (conjecture 4: rectangles with a carry; Lemma LY, Theorems G0, S0, S0+ and the statement (M0-cc))

Written by the director, 2026-12-25. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on
ivory. You are the second referee of this line (your reports `W3/C4-QT-REFEREE.md`, `W3/C4-QW-REFEREE.md`,
`W3/C4-QX-REFEREE.md`). `W3/C4-M.md` is by a NEW author, who had no part in the earlier reports; you did not
write it and have no stake in its being right. You work alone; no subagents. **Your report:
`W3/C4-M-REFEREE.md`; your files: `W3/c4m-ref/`** (names fixed). You edit nothing else.

## What is claimed (the author's hand-back; the report is the authority, read it whole, first line to last)

- **[C] the loose end:** the pinned b = 26 rectangle 326 × 2, Y = {0, 338}, contains NO carry: each column has
  one cube class mod b^(L+s); it is a (C\*) rectangle that is not a (C) rectangle, so Theorem T\* covers it and
  the constant 4.1 of (J2) is not affected. The largest rectangle with a carry at pinned b = 26: 26 × 3.
- **[P], for every (W\*) rectangle, with lifts H_y of the length-U windows:**
  - Lemma LY (any e): for any three prefixes, βH₁ − PH₂ + αH₃ = B·z′ with |z′| < P·b^e and z′ ≡ BQS + 3Qy
    (mod U), Q = h²αβ(α+β).
  - Corollary LY0 (e = 0): |Y| ≤ g·(2⌊(P−1)/g⌋ + 1), g = gcd(3Q, b^s). Lemma AF: if g ≥ P the three lifts are
    collinear in every column.
  - Theorem G0 (e = 0): |X||Y| < 12·b^s + |X|·g, g belonging to a consecutive triple of span below
    2b^s/(|X|−2); so (M) holds at e = 0 with constant 12 + μ whenever g ≤ μ·b^s/|X|.
  - Theorem S0 (e = 0): prefixes closer than |Y|/6 form blocks on which every lift is affine; fewer than
    1 + 6b^s/|Y| blocks. Lemma AB: on an affine set the slope Λ ≡ 3My² (mod b^s) and |Λ|·R < U.
  - Corollary C0 (e = 0): a carry exists iff b^s ∤ 3(x−x′)y².
  - Proposition LT (e = 0): a carry-free rectangle with |X| ≥ 2 has |Y| ≤ 3^(2/3)·M(X) + 1.
  - Theorem S0+ (e = 0): |X||Y| < 17.1·b^s + Σ(|X_j|−1)·|Y_j^c| over the blocks with at least 3 prefixes,
    Y_j^c their carry columns.
- **Where it stops:** (M0-cc): Σ over blocks with |X_j| ≥ 3 of (|X_j|−1)·|Y_j^c| ≤ C·b^s; it would follow from
  |Y_j^c| ≤ C·M_j per block. At e = 1 only Lemmas LY and AB.
- **The author's own cautions:** the mutant for G0 failed only once (a weak test); the test of S0's block
  hypothesis was VACUOUS (no block occurs in the exact ranges). [C]: own exact carry search `cm.c`, 119
  parameter sets; carry rectangles never above 4.03·b^((s+e)/2).

## What you do (the slow reading: take the time each proof needs; there is no deadline)

1. **Every [P] statement, step by step,** with your own verdict: "proved as stated", "proved after the repair
   I give", or "not proved" with the exact line and the smallest counterexample. Attend to:
   - the definition of the lifts H_y: are they well defined for every (W\*) rectangle (the arc of length below
     U, its choice, columns with and without a carry, y = 0)? Every later statement rests on this.
   - Lemma LY: the meaning of every letter (h, α, β, P, Q, S), the signs, the strict bound |z′| < P·b^e at its
     extreme cases, the congruence mod U, e = 0 and e = 1, three prefixes not in progression.
   - Theorem G0: the quantifiers (which triple, which g; "a consecutive triple of span below 2b^s/(|X|−2)"
     exists by which pigeonhole; |X| = 2 and 3); every constant in 12; what exactly follows for (M).
   - Theorem S0 and Lemma AB: since the author's test was vacuous, either construct (W\*) rectangles in which
     blocks with at least 3 prefixes occur (virtual parameters of your choice, any size) and test S0, AB and
     S0+ on them, or show that such blocks cannot occur in a range, which would change what the theorems say.
   - Corollary C0 in both directions, including y with gcd(3y, b) > 1 and y = 0.
   - Proposition LT and Theorem S0+: where 3^(2/3) and 17.1 come from; the step from blocks to the sum.
   - The implication "(M0-cc) with constant C gives (M) at e = 0 with constant 17.1 + C": is it exact?
2. **Your own programs, from the pinned definitions and not from the author's code** (your `wstar.c` may be
   reused as yours): (a) the loose end: recompute the 326 × 2 rectangle at pinned b = 26 and whether any
   column has two cube classes; the largest carry rectangle there; (b) each [P] statement exhaustively at
   parameters you choose, including e = 1 for LY and AB, and bases with p ∈ {2, 3} and p ≡ 1 (mod 3) to high
   powers; (c) one mutation test per statement that must fail, and for G0 a stronger one than the author's
   (the bound with a smaller constant, or with g of a non-consecutive triple); (d) spot-check `cm.c`'s carry
   maxima at parameter sets the author did not compare with earlier tables.
3. **The sentences the public record may state:** for each statement, the sentence you would sign.
4. Not your task: proving (M) or (M0-cc); the [J] parts beyond their labelling.

## Rules (binding)

As in `W3/BRIEF-C4QT-REF.md`, section "Rules", word for word, with your M4 folder `~/claude/w3-c4m-ref/` and at
most TWO processes of yours there (read the busy count in a call of its own before every start and do not start
at five or more). In short: `TOOLS/IVORY-RULES.md`; ivory for reading and writing only; nothing under `/tmp` or
`/dev/shm`, drafts included; every tool call under ten minutes with an explicit timeout; no sleep, wait loop
or polling; long jobs detached with a marker; kill only PIDs you recorded, never `pkill` or `pgrep -f`; clock
times only from `date -u` in the same call; no AI model name in any file; "the M4" in files, never its login
or a home path; nothing pushed, posted or sent; Python on ivory with `-I -B`.

**On coverage:** the director compares what a referee's report says was read and run with the session's log.
Your last two jobs on this line took about eight and about two minutes, and the record says so. Say "read
whole", "read in part" or "not read" for each section of the author's report, exactly; a verdict "proved as
stated" means you followed every step of that proof yourself.

## Hand back

One message, full sentences, under 400 words: the verdict table first (statement, verdict, one line), then
defects by number with the repair or the smallest counterexample, your tests (what, exhaustive or not, ranges,
the mutation tests), the sentences the record may state, what you did not cover, your slips, what still runs.
