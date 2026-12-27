# Brief C4AP: conjecture 4: all-pass rectangles on valid lists: a construction, or a bound that excludes them

From the research coordinator. This brief is not public. One leg, one author; a referee reads the report afterwards
and is asked to break it. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on the machine
ivory. Your report: `W3/C4-AP.md` (at most 300 lines); your files: `W3/c4ap/`. You edit nothing else.

## Background

Conjecture 4 (a subquadratic join through the middle of the cube) is the only one of the twelve conjectures still
open. Two named statements about ACTUAL lists stand open at the edge of what the record knows:

- **(Q)** (`W3/C4-REFUTE.md`, entry C4.4 of `EXPERIMENTS.md`): are there c > 0 and infinitely many bases b with valid
  lists X, Y of at least 2^(b^c) entries each such that every pair of X × Y passes `JoinPasses`?
- **Statement (b)** of C4.32 (`W3/C4-WQR.md`, Lemma T′): a single-mask all-pass rectangle with both sides at least
  2^(c·b) at infinitely many b. It is necessary for any pointwise Orthogonal Vectors reduction to the single-mask
  statement SMK.

What the record has on them:

- A model (`W3/C4-Q.md` §5 and line 81, `W3/C4-QE.md`; marked [J] there) predicts all-pass rectangles inside
  separated families from about b ≈ 3,000 on, with sides 2^(Θ(b log b)): so (Q) is expected to be YES. Inside one
  separated family (Q) is equivalent to (Q_S): single-entry conditions plus one disjointness (`W3/C4-Q.md`,
  `W3/C4-QD.md` with its referee, entry C4.22). C4.22 closed (Q_S) as a route to conjecture 4 (a yes contradicts
  nothing: the pinned bound pays for the output). It did NOT settle (Q_S) as a statement.
- Upper bounds: every all-pass rectangle on valid lists has |X|·|Y| ≤ b^(e+2)·B·τ(B)·(122·b⁵)^(1+⌈log₂ s⌉) (C4.34,
  contributed: `~/projects/niceness-conjectures/contrib/lumen/missing-digit/NOTES.md`, read only; checks
  `contrib-checks/pr196/CHECK-A.md`, `CHECK-B.md`), which says something only from b = 437 at pinned lengths and allows
  sides up to about B^(1/2), far above 2^(c·b); rectangles on which the window is a function of the suffix alone
  have |X|·|Y| ≤ 1000·b^(1/3)·B (10000 at s = 1; C4.23 to C4.33), and an explicit family reaches 0.46·b^(1/3)·B on two
  columns (C4.13, `W3/C4-M*.md`).
- Data on real lists at small bases (the referees of C4.34, their own programs in `contrib-checks/pr196/A/`, `B/`):
  the largest all-pass rectangles found are tiny (2 × 2 at b = 10, 3 × 6 at b = 20, 642 × 1 at b = 25).
- New since C4.22, and not yet tried on (Q_S): counting methods for digit conditions on squares and cubes at fixed
  relative accuracy. The outside Lean proof of conjecture 1 and our generalisation count nice numbers in large
  prime-power bases within a constant factor of the model (entries Z12.2, Z12.4, Z12.7, Z12.8; readings
  `Z12/READING-MATH.md`, `Z12/CONSEQUENCES.md`, `Z12/N4-EXTERIOR.md`); the contributed lemmas EX.18 to EX.21
  (`contrib/lumen/` in the public working copy; entries in `EXPERIMENTS.md`) give joint laws of cube and square digit
  words in total variation. (Q_S) asks for MANY entries of one progression with a duplicate-free digit set inside a
  prescribed set: a count of the kind those methods give, at densities e^(−Θ(b)) inside families of size e^(Θ(b ln b)).

The pinned definitions (valid lists, `JoinPasses`, the masks): `Z12/src-df752ab/conjectures/lean/NicenessConjectures/Statements.lean`
(read only) and `W3/C4-PROVE.md` §1.

## Kill criterion (written before the leg)

The line closes, with one paragraph for the dead-ends file, when one of these holds:
(K1) a proved bound of b^O(1) or 2^(o(b)) on the smaller side of every single-mask all-pass rectangle on valid lists
     (then the pointwise Orthogonal Vectors route is closed by Lemma T′; say what it means for the model's prediction);
(K2) a proof of (Q), or of statement (b), at infinitely many bases (state the bases, the constant c, the lists);
(K3) neither after this leg and one repair round: then the report names the exact single-entry counting statement
     that a proof of (Q_S) needs, says for each available method (the existence proof's count; EX.18 to EX.21) the
     precise place where it stops serving that statement, and gives the data.
Neither outcome decides conjecture 4. Every record of this line says so.

## What is asked

1. **State the targets exactly**, in the pinned vocabulary: (Q); (Q_S) for one separated family (which family, which
   digit sets Z, which progression: choose the one where the counts are most favourable and say why); statement (b)
   (single mask, both sides 2^(c·b)); how they imply each other. One page at most.
2. **The construction (first attack).** Reduce (Q_S) for your family to single-entry counts: N_X = the number of
   prefixes x of the progression with D(x) duplicate-free inside Z, N_Y likewise for suffixes with the window
   conditions. Give the model's values. Then try to PROVE lower bounds N_X, N_Y ≥ 2^(b^c) (or 2^(c·b)) at infinitely
   many bases with the methods now in the record: say exactly which statement of the existence proof (by declaration
   name or by the reading's section) or of EX.18 to EX.21 is used, what it needs of the base (prime power? b mod 4,
   b mod 5? the size of the prescribed set?) and whether the condition "inside Z, duplicate-free" is of the kind it
   counts. A lower bound at relative accuracy 2^(−o(b)) on a set of density e^(−Θ(b)) is what is needed: check that
   the method's accuracy is that good, and if not, by how much it misses.
3. **The bound (second attack).** Independently of the model: is there an argument that the smaller side of a
   single-mask all-pass rectangle is at most b^O(1) or 2^(o(b))? Start from the missing-digit argument of C4.34 (the
   common offset after T rows; where its B^(1/2) comes from) and from the size bound's extremal family: say whether
   that family, or a modification, is all-pass on valid lists, and with which sides.
4. **Data.** Your own program (not the referees'): for every base it reaches, the largest all-pass rectangle on the
   real valid lists at the pinned lengths (exact where a complete search is possible; say where it is a lower bound
   only), and the largest single-mask one. Compare with the model. Long runs on the M4 only (rules below).
5. **Verdict** against (K1) to (K3), with what a referee should attack first.

If the leg cannot finish all of it, finish 1 and 2 and as much of 3 and 4 as is solid, and say exactly what is left.
A gap you cannot close is returned as a gap, named.

## Rules

- Marks on every statement: [P] proved here in writing, [L] read elsewhere (name the place), [C] computed (name the
  file and say whether exhaustive), [J] judgement. Limits first. Sections "Kill criterion and verdict" and "What was
  read, what was not". Nothing here is a proof or a refutation of conjecture 4.
- A new theorem is not claimed: the report states what it proves and waits for the referee.
- Machines: `TOOLS/IVORY-RULES.md` in full (read it first). No Lean, cargo, lake or npm on ivory; eventeo is not
  yours in this leg. Python on ivory only under `timeout 20` and only if it ends in a few seconds (this includes
  edits made with Python); anything longer on the M4 (`ssh justin@mayalaran`) inside `~/claude/c4ap/` only (create
  it; nothing is written anywhere else on that machine, not even for a moment), nice 19, at most six processes in
  all, after the busy count (`ps -axo ni,pcpu,user,command | awk '$1>=19 && $2>50 && $3=="justin"' | wc -l` in a call
  of its own; not at five or more). A detached run is started once and looked at once, when it is due. Nothing under
  `/tmp` or `/dev/shm`, drafts included. Every tool call under ten minutes with an explicit timeout; no foreground
  sleep, no wait loops, no status polling. Never `pkill` or `pgrep -f`. An action the harness declines is not done by
  another route: say so in the hand-back (if it declines the write of your report, return the report as text).
- The public working copy `~/projects/niceness-conjectures` is read only: no git command that changes it, no fetch.
  Contributed scripts and the outside package's files are read, not run.
- No model names, no absolute home paths and no login names in the report or in `W3/c4ap/` (they may be published).
  Clock times only from `date -u` in the same call. You start no agents.
- Hand back in at most 25 lines: the targets in one sentence each, the verdict against (K1) to (K3), what is proved,
  what is open, what you did not read, any slip.
