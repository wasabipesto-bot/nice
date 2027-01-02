# Assignments, 2027-01-02 (second batch: pull requests 374, 376 and 378; merged 11:43 UTC on 2027-01-02, public repository at `39288354`; written 11:46 UTC on 2027-01-02)

Brief: `contrib-checks/BRIEF-CHECK.md`. **The opening paragraph of `contrib-checks/ASSIGNMENTS-2027-01-01c.md`
(its lines 3 to 12, with the parts of the earlier files it names: machines and rules, formalisations, the two
referees' methods, `FIRST.md`, the compile report, "What is recorded", "Verdicts", and the rule to read the load
in a call of its own before any Python on ivory) is in force word for word**, with these changes: the compile
report of this batch is `contrib-checks/compile-2027-01-02b/REPORT.md` (the statements as Lean prints them are in
its `logs/Check374.log`, `Check376.log`, `Check378.log`); if it exists when your verdicts are written, compare
it with your reading and say so; do not wait for it; **a run on the M4 that would take more than ten minutes is
not started, or is cut to a size that fits, and the report says so; no referee pauses to wait for a run; a run
is not started while five or more other processes are busy there**; and five other referees work in this batch.

| Pull request | Claim | Topic folder | Namespace | Lean modules (lines; theorems by a count) | Imports from outside the topic |
|---|---|---|---|---|---|
| 374 | 373 | `split-gap` | `Lumen.SplitGap` | `SGStrip`, `SGCount`, `SGGuard`, `SGStart` (226; 13) | `LPRecord` (372, C4.120) |
| 376 | 375 | `parent-count` | `Lumen.ParentCount` | `PCLevel`, `PCRows`, `PCPullback`, `PCPairs`, `PCAdvance`, `PCSeeds` (375; 18) | `SGStart` (374) |
| 378 | 377 | `fixed-depth` | `Lumen.FixedDepth` | `FDScale`, `FDTree`, `FDQuota` (136; 13) | `PCSeeds` (376) |

Each topic folder `contrib/lumen/<topic>/` also holds `NOTES.md` (83 to 101 lines), `check.py` and
`reproduce.sh` (read, never run). Reports: `contrib-checks/pr<N>/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/`;
M4 folders `~/claude/contrib-check-pr<N>-a/`, `-b/`. At most 250 lines a report. Do not read the other
referee's files before your own verdicts are written. **Treat every claim as wrong until you have checked it.**
Where this file gives a statement, a number, a constant or a namespace, that is the coordinator's reading of the
notes and of the Lean headers and may be wrong (twelve such readings were wrong in the last batch): find out and
say which it is.

## The chain, and what each referee takes as given

The three are one chain on entries recorded today: C4.120 (372) and C4.114 (360) → 374 → 376 → 378. None of
the three is recorded yet and each is checked by its own two referees at the same time. **The referees of pull
request N check the modules of N only, and take the imported statements of the earlier pull requests as given,
exactly as their Lean source states them**: name each imported statement you rely on, with its module, and
write its hypotheses out where N's proof discharges them (a hypothesis of an imported statement that N's proof
cannot meet is an error of N). If you find on the way that an imported statement is false or empty as stated,
say so in a section of its own.

## What is recorded, in addition

The nine questions (`contrib-checks/ASSIGNMENTS-2026-12-31c.md`, lines 19 to 47, and the section "What is
recorded, in addition" of `contrib-checks/ASSIGNMENTS-2027-01-01.md`, lines 24 to 72) are answered by both
referees for each pull request, each in a section of its own; so are the nine "Points for every pull request"
of `contrib-checks/ASSIGNMENTS-2027-01-02.md` (its lines 67 to 89), word for word. Recorded since (read the
entries C4.111 to C4.120 of `EXPERIMENTS.md`, each with its limits, and the statements printed in
`contrib-checks/compile-2027-01-02/REPORT.md`): the first level of the start of C4.38 §2 (**C4.111** to
**C4.114**: at least 0.015b clean long cells for #D ≤ 3b/10 and b ≥ 4.9·10^69, both labels injective on the
pool), the start at depth one in continuous measure (**C4.115**), and the local step of §2.4 for the children
of one long portion (**C4.116** to **C4.120**; C4.120's `branching`: for T ≥ 60000, (32T⁴)⁵ ≤ b ≤ B,
#D ≤ 3b/10, exceptional row sets E, F with 2T²(#E + #F) ≤ B chosen before the portion, K and H; off them every
`Portion` with K(a + 16/B) ≤ K − 1 and 1000(K + 2#H) ≤ b has at least 0.005b children, each a `Descendant`).

The written argument all three formalise parts of is **C4.38 §2** (`contrib/lumen/full-heads/NOTES.md`, lines
79 to 278; WRITTEN ONLY beyond depth one), above all its §2.4: the induction through a fixed depth ("omit the
parents with |t − 2/3| ≤ b^(−1/2)", "o(b^j) exceptional long parents", "≫_T b^T clean long cells at depth T").
**State of the record before this batch:** not in Lean: the count of exceptional parents over the tree, the
strip near the split at t = 2/3, the join of the first level to the local step, the induction; hence the start
at depth T > 1 that C4.106's `continuous_input` assumes (at depth ⌈100/γ⌉, above 80,000). Conjecture 4 is
open; nothing here decides it.

## The three, one by one (the coordinator's reading of the notes; check every line)

**374 (`split-gap`, claim 373).** `leftEdge` = (2/3 − 1/1000)², `rightEdge` = (2/3 + 1/1000)³; `seeds B D`
= the elements of C4.114's `clean B D` with cube digit ≥ B/8 and, on the square-fast side, square digit + 1 ≤
B·leftEdge, on the cube-fast side, B·rightEdge ≤ cube digit. `cost`: for real B ≥ 10000 and every finite D,
#clean ≤ #seeds + B/200 (three integer strips of labels, each counted by its real width plus two, through the
injective labels of C4.114). `count_seeds`: B ≥ 4.9·10^69 and #D ≤ 3B/10 give #seeds ≥ B/100. `Guard q B P Q`:
both labels in range (B/8 ≤ P, P + 1 ≤ B; the same for Q) and the side condition at scale B. `start_seeds`: for
natural b ≥ 10000 every seed has a `Guard`, is a `Portion` of C4.120 with its two labels, and the labels are
distinct and outside D. `propagate`: a `Descendant` of a guarded node is guarded at scale bB. `guard_slope`:
on the closed fast unit of a guarded node the slope is at most 2000/2003. `gap1000`: for B ≥ 100000 a guarded
portion has 1000(a + 16/B) ≤ 999, the K-condition of C4.120 with K = 1000. Check in particular: that the
square-side cutoff bounds the slope by 1997/2000 and the cube-side cutoff by 2000/2003, at every point of the
closed unit and for the slope that `branching` uses (at lo of the portion); that the three strips cover every
discarded element (the split on both sides, the lower boundary b/8: why no strip is needed for the square
label's lower bound or for an upper boundary); the count of each strip with floors on both ends, at integral
and non-integral ends; that `Guard`'s range is the range of rows that C4.116 to C4.120 ask (B/8 ≤ A, A + 1 ≤
B) and is closed under the child update for every digit i < b and every slow label below b; whether `seeds`
keeps the pool's injectivity and what `start_seeds` needs b integral for; against the record: the record
omits |t − 2/3| ≤ b^(−1/2), a strip that shrinks; this trim has fixed width 1/1000 and is paid once: what that
changes for the count (b/200 of 0.015b) and for the later levels. Rules of the claim (issue 373): "Check both
orientations by exact endpoint comparisons and finite offset counts, including integral cutoffs, a nonintegral
b/8 and untrimmed split controls where the gap fails. Stop the uniform claim if either slope bound fails
anywhere on the retained spans, the label or normalized interval bounds do not propagate under the actual child
update, or the loss exceeds 0.005b at the stated threshold."

**376 (`parent-count`, claim 375).** A `Node` has two natural labels P, Q, a span w and a finite history H.
`Live q B j x`: the guard of 374, the portion of C4.120 and #H = 2j (read the structure: it may ask more).
`Family q B j X`: every node of X is `Live`, and each of P and Q is injective on X. `Budget T b B j D`:
T ≥ 60000, (32T⁴)⁵ ≤ b ≤ B, #D ≤ 3b/10, 1000(1000 + 4j) ≤ b. `exceptions`: under a budget there are E, F with
2T²(#E + #F) ≤ B such that every live node with P ∉ E and Q ∉ F is `Ready` (at least b/200 children in
C4.120's child set, each a `Descendant`). `selected` = the ready nodes of X; `pullback`: 2T²(#X − #selected)
≤ B. `advance` = the children of the selected nodes, each with the two digits appended to the labels and
inserted in the history; `next_family`, `next_count`, `grow`: `advance` is a family at scale bB and depth
j + 1 with #advance ≥ (#X − B/(2T²))·(b/200). `start_count`: for b ≥ 4.9·10^69 and #D ≤ 3b/10 one of the two
orientations has a family of at least b/200 roots at B = b, j = 1. Check in particular: the order of the
quantifiers in `exceptions` against C4.120's `branching` (E, F before the node and its history; on what they
may depend); the row ranges (`originRow B` = ⌈B/8⌉ as (B + 7)/8, offsets up to B − 1) against `Guard`'s range
and against the rows `branching` asks, at B with 8 ∤ B; the loss of parents (two preimages under two injective
columns, overlaps allowed); the history: what `Live` asks of H, that the child's history has exactly two more
elements, and whether anything in the step needs H to be the digits actually used by the ancestors (the notes
say no); the budget 1000(1000 + 4j) against C4.120's 1000(K + 2#H) at K = 1000, #H = 2j; the injectivity of
both columns on the children (the fast column by the radix; the slow column by the radix, then the parent, then
C4.118's strictly increasing labels on one covered cut: is the cut the same for all children of one parent?);
that the count is of distinct nodes (no child counted twice, none lost by the image); the first level: that
each orientation's roots are injective in both columns and that the larger side has b/200 (the two sides
together have the b/100 seeds of 374); that a sparse family gets a lower bound that is zero or negative, and
what that means for the induction. Rules of the claim (issue 375): "Test both label columns and the exact row
endpoints, including a nonintegral lower cutoff, overlapping exceptional preimages, extremal child digits and
same-parent slow-label uniqueness. Include controls with repeated labels or a digit outside the half-open radix
range. Stop or narrow the result on any underestimated loss, collision on the actual children, hidden
dependence of the exceptional sets on the history, or added population hypothesis that cannot hold for the
first-level seeds."

**378 (`fixed-depth`, claim 377).** `param n` = max(60000, 20^(n−1)); `minBase n` = the largest of 4.9·10^69,
(32·param(n)⁴)⁵ and 1000(1000 + 4n) (read the definition: a natural number; how the real threshold of C4.113
enters); `level q b D j`: empty at 0, the roots of 376 at 1, 376's `advance` at scale b^(j+1) of the level
before at j + 2; `quota b j` = b^j/(2·200^j) + b^j/400^j. `population`: for b ≥ minBase n and #D ≤ 3b/10 there
is ONE orientation q such that for every 1 ≤ j ≤ n the level j is a family at scale b^j and depth j with at
least quota b j nodes. `previous`, `original`: every node of a level above one comes from an actual edge of a
node of the level before; every node of level one from a seed; `all_nodes`: an induction principle over the
actual tree. Check in particular: that the orientation is chosen before j (∃ q ∀ j); the recurrence
(`balance`, `accounting`): (m − b^j/(2T²))·(b/200) ≥ quota(j + 1) for m ≥ quota(j) and T² ≥ 400^j, exactly,
and at the tight case T² = 400^j; that the budget of 376 holds at every transition 1 ≤ j < n (b ≤ b^j, the
history budget at j, T fixed by n and not by j); that `level` does not depend on T; the size of minBase: at
n = 1, 2, 5, 10 and at the depth ⌈100/γ⌉ that C4.106 needs (above 80,000), in digits; what `population` says
at j = n against the record's "≫_T b^T clean long cells at depth T" (the constant 1/(2·200^n)), and **what it
does not say**: that the histories are the digits written by t² and t³ at the points of the spans, that the
nodes are clean words of length 2j (the notes leave both to claim 379), a measure, the hypothesis of C4.106's
`continuous_input`; whether the count is of distinct cells (the injective fast label) so that a later sum over
disjoint intervals is possible; the case n = 1 against C4.114 and C4.115. Rules of the claim (issue 377):
"Check the recurrence exactly on the tight boundary and on adverse rounding, including depth one, and include
a small-T control where an exceptional budget can swallow the lower count. Stop or narrow the statement on an
inconsistent starting threshold, a history bound failure at any transition, dependence of the chosen root
orientation on the running level, insufficient lower count, or a level whose predecessor cannot be recovered on
the actual tree."

## The compile (report `contrib-checks/compile-2027-01-02b/REPORT.md`)

The thirteen contributed Lean modules of the three pull requests, unmodified, against our Mathlib, on eventeo
in `~/research/compile1228d/`. READ the three `reproduce.sh` (do not run them or any contributed script: they
offer `lake exe cache get` under a variable: never that; a `git fetch` of pull-request heads: never that
either; all three topics are merged and in the working copy). The scan of the brief's rule 5 over the thirteen
Lean files first, and a check that no new module name collides with one already built in a folder on the
search path you use (count the modules of `sep264/`, `sep330/`, `sep338/` and the common folder before and
after, and say so if a number differs from your last report). Read the import lines first; if a file imports a
Mathlib module by name, its compiled file must already exist in our copy; if one does not, stop and hand back:
nothing of Mathlib is built or fetched.

Where: `LPRecord` (372) was built in `sep264/`; the thirteen modules go there if no name collides (path as in
the last batch for that folder). If two different modules of one name would be needed on one path, stop and
hand back with the facts. Imported built modules (`LPRecord` and whatever else the files import): source
hashes compared with the working copy. One file at a time under `flock ~/research/pr-lean.lock`, warnings as
errors, each in the foreground with a timeout under ten minutes, each in a call of its own. Order (correct it
if the import lines require it; say so): `SGStrip`, `SGCount`, `SGGuard`, `SGStart` (374); `PCLevel`,
`PCRows`, `PCPullback`, `PCPairs`, `PCAdvance`, `PCSeeds` (376); `FDScale`, `FDTree`, `FDQuota` (378); then
`Check374.lean`, `Check376.lean`, `Check378.lean`: `#check` and `#print axioms` of every public theorem (13,
18 and 13 by a count: count them yourself and say so if a number differs) and `#print` of every definition and
structure, and besides `#check` of the cited declarations with the namespace Lean reports: for 374
`clean_count`, `unique_labels` and `digits` of 360, `from_inside` and `branching` of 372; for 376 `injective`
of 368 and `branching` of 372; for 378 nothing further.

No example file in this batch (no NOTES ends with a Lean block: say so if you find one). Hold file
`~/research/keep-up.compile-2027-01-02b` first thing; at the end remove it and run
`bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 300 LINES counted with its blank lines, one
section per pull request: one line per file (exit code, warnings, seconds, first 16 hex digits of the sha256,
the full hashes going to the hash lists); versions; axioms (one line if all are subsets of the three standard
ones, every exception by name); **in full as Lean prints them: `leftEdge`, `rightEdge`, `strip`, `seeds`,
`InRange`, `Guard`, `cost`, `count_seeds`, `start_seeds`, `propagate`, `guard_slope`, `gap1000` (374);
`Node`, `Live`, `Family`, `sons`, `nextNode`, `Edge`, `Ready`, `originRow`, `Budget`, `selected`, `pairs`,
`update`, `advance`, `tags`, `root`, `roots`, `exceptions`, `pullback`, `next_family`, `next_count`, `grow`,
`start_family`, `start_count` (376); `param`, `minBase`, `level`, `quota`, `accounting`, `population`,
`previous`, `original`, `all_nodes` (378)**; every other public declaration in one line of ordinary
mathematics (check every index range, floor, natural subtraction, cast, denominator and normalisation against
the printout before writing it); differences from the notes' own accounts. The full printouts of all are in the
logs in any case: say in the report which are only there. Names that occur in more than one namespace (`cost`,
`bounds`, `strip`, `seeds`, `start`, `level`, `root`, `roots`, `update`, `pairs`, `member`, `initial`,
`balance`): print the namespace wherever you mention one. Never `lake update`, never `lake exe cache get`,
never a `lake build` of Mathlib. Name no other agent's files or work on that machine, and no other project's
files there. If the harness declines the write of the report, the report is returned as text and not written
another way.
