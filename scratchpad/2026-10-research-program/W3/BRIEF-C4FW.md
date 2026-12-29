# Brief C4FW: conjecture 4: the full window of Proposition E: a construction, or a proved obstruction

From the research coordinator. This brief is not public. One leg, one author; referees read the report afterwards
and are asked to break it. Program directory P = `~/projects/nice/scratchpad/2026-10-research-program` on the machine
ivory. Your report: `W3/C4-FW.md` (at most 300 lines); your files: `W3/c4fw/`. You edit nothing else.

## Background

Conjecture 4 (a subquadratic join through the middle of the cube) is the only one of the twelve conjectures still
open. `W3/C4-QS.md` states Proposition E (line 54: an encoding of Orthogonal Vectors into a separated family by two
randomized procedures PRE and SUF with success probability 2^(−ε(d)·d), fixed public data, a guarantee for every
vector) and proves Theorem I (line 82): Proposition E and conjecture 4 together contradict the Orthogonal Vectors
conjecture. Proposition E is NOT proved. What the record has toward it (all contributed, written, read twice here,
conditional; nothing of it in Lean beyond finite steps):

- **C4.41** (`EXPERIMENTS.md`; `~/projects/niceness-conjectures/contrib/lumen/cube-lifts/`, read only): on a
  TRANSLATED prefix progression (not a separated family) the window of a pair (x, y) depends on y and one shared
  shift H only: with b = pQ, s = b/10, B = b^s, y = Q^s·η, x = p^s·H + p^(2s)·t, the whole low-first window is the
  low s-digit word of ⌊y³/B²⌋ + 3·Q^s·η²·H (`window`, `step` in `LiftsGrid.lean`).
- **C4.43** (`contrib/lumen/prefix-sampler/NOTES.md`, 577 lines; checks `contrib-checks/pr218/CHECK-A.md`,
  `CHECK-B.md`): a prefix sampler with fixed public data on a separated family, success 2^(−o(b)).
- **C4.44** (`contrib/lumen/low-sampler/NOTES.md`, 833 lines; checks `contrib-checks/pr220/CHECK-A.md`, `CHECK-B.md`,
  and a third reading if one is in that folder): a suffix sampler for the two low words (random public data, success
  averaged over them, 2^(−o(b)) for every fixed vector), compatible with the prefix sampler on the translate (§7),
  and the window at any o(b) prescribed positions through an INDEPENDENT uniform shared shift H (§8). §8 also says
  why that scheme fails at full width: for a suffix obtained independently of H each tested position passes with
  probability at most 0.4 (a public check on the partition makes this an upper bound), so all s positions cost
  exp(−Θ(b)); and it says the bound "does not rule out making the suffix choices depend on H".
- The open-items file states the target: `PUBLIC/OPEN.md`, section 2, target A ("the full window"), and item 1.
- The pinned definitions (valid lists, `JoinPasses`, the masks, the window):
  `Z12/src-df752ab/conjectures/lean/NicenessConjectures/Statements.lean` (read only) and `W3/C4-PROVE.md` §1;
  the family vocabulary: `W3/C4-Q.md`, `W3/C4-QS.md` §1 and §2.

## The question of this leg

Is there a suffix-side construction that passes the window test at ALL s positions with total success probability
2^(−o(b)) per entry, for one fixed pair of vectors over all draws (the strength of C4.44's joint result), on the
translated progression or on any family where Theorem I's reduction still goes through? Or is there a proved reason
why the constructions within reach cannot do it?

## Kill criterion (written before the leg)

The line closes when one of these holds:
(K1) a written construction for the full window at cost 2^(o(b)), with a fixed-pair guarantee at least as strong as
     C4.44's joint result: then two referees read it before anything is recorded;
(K2) a proved obstruction for a NAMED class of constructions that contains the scheme of C4.44 §8 and the families
     of your map (item 2 below): then one paragraph for the dead-ends file, and target A is restated with the class
     named;
(K3) neither after this leg and one repair round: then the report names the exact step that blocks, with what was
     tried, and the line closes.
Neither outcome decides conjecture 4. A construction would give a conditional refutation only through Theorem I and
the rest of Proposition E (fixed public data, a guarantee for every vector), which this leg does not attempt. Every
record of this line says so.

## What is asked

1. **State the gap exactly** (one page at most), in the vocabulary of C4.41 to C4.44: what Proposition E requires
   of SUF ((S1) to (S3) with the window), what C4.44 delivers, and the difference, item by item (public data fixed or
   random; per-vector or averaged; alphabet sizes; which window positions). Say which window condition `JoinPasses`
   really imposes (disjointness from which sets; must window digits be distinct among themselves?) and so what
   density the allowed window alphabet can have at best, given what the prefix sampler needs of its alphabet.
2. **A map of the families.** Take the general shape y = (a power of Q, possibly times a power of p)·η and x on a
   progression with a translate, and for each choice of the valuations say, with proof or exact computation:
   (i) the window as a function of (η, the translate): where the carry ⌊y³/B²⌋ enters, and which window positions are
   determined by η modulo a power of p (exposed from the units upwards, in step with the low words), which by the
   leading digits of η, and which by neither; (ii) how many fresh base-p digits each position of the two low words
   keeps; (iii) how many terms the prefix progression has, against what the prefix sampler of C4.43 needs; (iv)
   whether Theorem I's steps 3 and 4 still hold. The coordinator's rough count (UNCHECKED, possibly wrong, do not
   rely on it): forcing the carry to vanish needs y < B^(2/3), which seems to push the prefix progression down to
   at most about B^(1/3) terms or to take the fresh digit away from the low words. Establish what is true.
3. **The construction (first attack; try this in earnest before item 4).** Any of: a sampler whose suffix choices
   depend on H; a family from the map on which every window position is exposed while a constant fraction of
   children is still free; a two-ended sampler (low words from the units upwards, leading window positions from the
   top of η); a different way to spend the shared shift (several shifts, a shift with structure); public data that
   make the allowed window alphabet nearly a whole bin at most positions. For each idea give the exact cost, or the
   exact place where it stops.
4. **The obstruction (second attack).** If no construction is found: name a class of constructions (for example:
   η exposed from the units upwards, each choice a function of the exposed digits, the public data and H) and prove,
   for that class, a bound exp(−Ω(b)) on the full-window success, or say exactly which equidistribution statement
   about the carry such a proof needs and whether the methods of C4.36 (`contrib/lumen/offset-words/NOTES.md`) or the
   lemmas EX.18 to EX.21 give it. A counting remark to test, not to trust: per vector and shift the solutions seem
   to be numerous (about p^s·exp(−Θ(b)) of p^s), so an obstruction can only be about a class of samplers, never
   about existence.
5. **Small data** (only if it settles a point of 2 to 4): exact enumeration at toy sizes of the window digits given
   the exposed digits of η. Your own program; say what is exhaustive.
6. **Verdict** against (K1) to (K3), with what a referee should attack first.

If the leg cannot finish all of it, finish 1 and 2 and as much of 3 and 4 as is solid, and say exactly what is left.
A gap you cannot close is returned as a gap, named. A proof sketch is marked as a sketch.

## Rules

- Marks on every statement: [P] proved here in writing, [L] read elsewhere (name the place), [C] computed (name the
  file and say whether exhaustive), [J] judgement. Limits first. Sections "Kill criterion and verdict" and "What was
  read, what was not". Nothing here is a proof or a refutation of conjecture 4.
- A new theorem is not claimed: the report states what it proves and waits for the referees.
- Machines: `TOOLS/IVORY-RULES.md` in full (read it first). No Lean, cargo, lake or npm on ivory; eventeo is not
  yours in this leg. Python on ivory only under `timeout 20` and only if it ends in a few seconds (this includes
  edits made with Python); anything longer on the M4 (`ssh justin@mayalaran`) inside `~/claude/c4fw/` only (create
  it; nothing is written anywhere else on that machine, not even for a moment), nice 19, at most six processes in
  all, after the busy count (`ps -axo ni,pcpu,user,command | awk '$1>=19 && $2>50 && $3=="justin"' | wc -l` in a call
  of its own; not at five or more). `ulimit -v` and setrlimit are refused on that machine: do not try either; bound
  memory inside the program. `python3 -I` drops the script's folder from the import path there. A detached run is
  started once and looked at once, when it is due. Nothing under `/tmp` or `/dev/shm`, drafts included. Every tool
  call under ten minutes with an explicit timeout; no foreground sleep, no wait loops, no status polling. Never
  `pkill` or `pgrep -f`. An action the harness declines is not done by another route: say so in the hand-back (if
  it declines the write of your report, return the report as text).
- The public working copy `~/projects/niceness-conjectures` is read only: no git command that changes it, no fetch.
  Contributed scripts and the outside package's files are read, not run.
- No model names, no absolute home paths and no login names in the report or in `W3/c4fw/` (they may be published).
  Clock times only from `date -u` in the same call. You start no agents.
- Hand back in at most 25 lines: the gap in one sentence, the map in three, the verdict against (K1) to (K3), what
  is proved, what is open, what you did not read, any slip.
