# Assignments, 2027-01-02 (pull requests 354, 356, 358, 360, 362, 364, 366, 368, 370 and 372; merged 05:45 UTC on 2027-01-02, public repository at `254219c5`; written 05:52 UTC on 2027-01-02)

Brief: `contrib-checks/BRIEF-CHECK.md`. **The opening paragraph of `contrib-checks/ASSIGNMENTS-2027-01-01c.md`
(its lines 3 to 12, with the parts of the earlier files it names: machines and rules, formalisations, the two
referees' methods, `FIRST.md`, the compile report, "What is recorded", "Verdicts", and the rule to read the load
in a call of its own before any Python on ivory) is in force word for word**, with these changes: the compile
report of this batch is `contrib-checks/compile-2027-01-02/REPORT.md` (the statements as Lean prints them are in
its `logs/Check354.log` to `Check372.log`, one per pull request); if it exists when your verdicts are written,
compare it with your reading and say so; do not wait for it; **a run on the M4 that would take more than ten
minutes is not started, or is cut to a size that fits, and the report says so; no referee pauses to wait for a
run**; and up to nineteen other referees work in this batch, ten at a time (the busy count decides).

| Pull request | Claim | Topic folder | Namespace | Lean modules (lines; theorems by a count) | Imports from outside the topic |
|---|---|---|---|---|---|
| 354 | 353 | `moving-thresholds` | `Lumen.Moving` | `MTCuts`, `MTBands`, `MTTest`, `MTBound`, `MTCount`, `MTRobust` (321; 17) | `FLCount` (352, C4.110) |
| 356 | 355 | `curved-units` | `Lumen.CurvedUnits` | `CUModel`, `CUCells`, `CUCompare`, `CUPowers`, `CUUnit`, `CUPiece` (392; 23) | `MTRobust` (354) |
| 358 | 357 | `first-mass` | `Lumen.FirstMass` | `FMEnd`, `FMSum`, `FMBand`, `FMRound`, `FMLower`, `FMRecord` (282; 21) | `CUPiece` (356) |
| 360 | 359 | `first-clean` | `Lumen.FirstClean` | `FCSpan`, `FCUnit`, `FCBand`, `FCPair`, `FCLabels`, `FCClean` (366; 21) | `FMRecord` (358) |
| 362 | 361 | `first-volume` | `Lumen.FirstVolume` | `FVEnds`, `FVInterval`, `FVLength`, `FVEvent`, `FVMass`, `FVGrid` (286; 17) | `FCClean` (360), `GDStart` (344, C4.106) |
| 364 | 363 | `slow-children` | `Lumen.SlowChildren` | `SCGap`, `SCFit`, `SCSlope`, `SCGraph`, `SCWeighted`, `SCRecord`, `SCMask` (386; 26) | `CUPiece` (356); C4.109 through it |
| 366 | 365 | `fast-children` | `Lumen.FastChildren` | `FAFreeze`, `FAArc`, `FAWeight`, `FAAllowed`, `FAMargin`, `FAPair` (273; 14) | `SCMask` (364) |
| 368 | 367 | `child-match` | `Lumen.ChildMatch` | `CMTurn`, `CMCover`, `CMLabel`, `CMCount`, `CMJoint` (250; 17) | `FAPair` (366), `FCClean` (360) |
| 370 | 369 | `child-repeats` | `Lumen.ChildRepeats` | `CRPChord`, `CRPStarts`, `CRPLoss`, `CRPFresh`, `CRPRecord` (247; 11) | `CMJoint` (368) |
| 372 | 371 | `long-portions` | `Lumen.LongPortions` | `LPShape`, `LPRound`, `LPCover`, `LPChild`, `LPRecord` (264; 12) | `CRPRecord` (370) |

Each topic folder `contrib/lumen/<topic>/` also holds `NOTES.md` (91 to 117 lines), `check.py` and
`reproduce.sh` (read, never run). Reports: `contrib-checks/pr<N>/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/`;
M4 folders `~/claude/contrib-check-pr<N>-a/`, `-b/`. At most 250 lines a report. Do not read the other
referee's files before your own verdicts are written. **Treat every claim as wrong until you have checked it.**
Where this file gives a statement, a number, a constant or a namespace, that is the coordinator's reading of the
notes and may be wrong (several such readings were wrong in the last batch): find out and say which it is.

## The chain, and what each referee takes as given

The ten are one chain: 352 (recorded, C4.110) → 354 → 356 → 358 → 360 → 362 (which also stands on 344,
C4.106), and 356 → 364 → 366 → 368 (which also stands on 360) → 370 → 372. None of the ten is recorded yet and
each is checked by its own two referees at the same time. **The referees of pull request N check the modules of
N only, and take the imported statements of the earlier pull requests as given, exactly as their Lean source
states them**: name each imported statement you rely on, with its module, and write its hypotheses out where
N's proof discharges them (a hypothesis of an imported statement that N's proof cannot meet is an error of N).
If you find on the way that an imported statement is false or empty as stated, say so in a section of its own.

## What is recorded, in addition

The nine questions (`contrib-checks/ASSIGNMENTS-2026-12-31c.md`, lines 19 to 47, and the section "What is
recorded, in addition" of `contrib-checks/ASSIGNMENTS-2027-01-01.md`, lines 24 to 72) are answered by both
referees for each pull request, each in a section of its own. Recorded since (read the entries C4.106 to C4.110
of `EXPERIMENTS.md`, each with its limits, and the statements printed in
`contrib-checks/compile-2027-01-01d/REPORT.md`): **C4.106** (344, `grid-start`: the discretisation of a
continuous start on the shifted grid; conditional), **C4.107** (346, `parent-phases`: one pair of columns at
short separation), **C4.108** (348, `weighted-parents`) and **C4.109** (350, `phase-intervals`: for one mask
fixed before the parents, weighted counts in every circular interval for all parents but at most B/(4T²), error
12b/T; no content below b about 6.4·10^29), **C4.110** (352, `first-level`: `first_level`, the counts of the
phases b((A+j)/b)^q in an arc, error 12b/T from b ≥ (700T⁴)²; the first sentence of C4.38 §2.2 only).

The written argument all ten formalise parts of is **C4.38 §2** (`contrib/lumen/full-heads/NOTES.md`, lines 79
to 278; WRITTEN ONLY): the uniform positive start in continuous measure (for every fixed T and t uniform on
I = [1/2, 199/200), b large, any alphabet that omits at most 3b/10 letters: the probability that the first T
digits of t² and of t³ are jointly distinct and in the alphabet is at least a positive constant that depends
only on T). §2.1: the intersections of the two grids and the long cells, with a cutoff that depends on the
slope; §2.2: the first level; §2.3: the average over parents, with the forbidden mask; §2.4: the induction
through a fixed depth. **State of the record before this batch:** of §2, in Lean only the first sentence of
§2.2 (C4.110) and a finite form of the weighted sentence of §2.3 (C4.109, given C4.108 and C4.107); nothing of
§2.1, of the count of long cells, of the forbidden digits, of the same-pair repeat, of §2.4. Conjecture 4 is
open; nothing here decides it.

## Points for every pull request (both referees; a section each)

1. **Derive first.** Before you read a proof, derive the end statements from the notes' account on paper, with
   your own constants, and say where yours differ.
2. **Every end statement in ordinary mathematics from the Lean text**: every index range, floor, ceiling,
   natural subtraction, cast, strict or weak sign, half-open end; beside the notes' wording; every difference.
3. **Every constant recomputed** in exact arithmetic (rationals), and each threshold: from which b the statement
   holds, and from which b it says more than the trivial bound. Where an end statement has no content at a size
   within reach, say so with the size, and test the inner statements that do.
4. **Tests with your own code** where the hypotheses can hold (exact arithmetic for every decision at a tie):
   both powers q = 3/2 and q = 2/3, both ends of every range, the ties and endpoint cases that the claim's
   rules name, each one by one.
5. **Changes that must fail**: at least five of your own choosing for referee B, at least two for A (a
   hypothesis dropped or weakened, a constant tightened, a strict sign made weak); for each: fails exactly
   (an instance), holds with room, or not decided.
6. **The controls of `check.py`** (read, not run): each count the notes report, with your own code.
7. **Against C4.38 §2, sentence by sentence**: which sentences of which subsection the contribution
   formalises; where its objects differ from the record's (the thresholds d(a) and the rate p(a), the ranges of
   the slope, the windows, the orders fast and slow, the alphabet); and **what it does not deliver**, as the
   notes say and as you find.
8. **The rules of the claim** (the issue's "kill rules", quoted in the table below), one by one: met, not met,
   or narrowed, with the place.
9. **What the record may state, and its limits**, in at most ten lines.

## The ten, one by one (the coordinator's reading of the notes; check every line)

**354, `moving-thresholds` (claim 353).** For a positive integer K, b ≥ (700K⁸)², b/8 ≤ A,
A + max(n − 1, 0) ≤ b, q = 3/2 or 2/3, phases u_i = {b((A+i)/b)^q}, d(a) = (3/10)(1 + 1/a) + 1/100,
p(a) = 2/5 + (19/50)a, and ANY monotone sequence 2/3 ≤ a_i ≤ 1: the number of i < n with u_i ≤ 1 − a_i·d(a_i) or
u_i ≥ 1 − a_i(1 − d(a_i)) is within 50b/K of Σ p(a_i) (`unshifted`); with both cutoffs shifted by z, |z| ≤ 1/10,
against Σ(p(a_i) + 2z) (`first_count`); `stable`; the general lemma `moving` ((K+1)E + n/K from bands of
consecutive indices and `first_level` with T = K², E = 12b/K²). Specific: the level bands are consecutive
(`consecutive`, `sandwich`) in both monotone directions; the two tests are disjoint (`separated`) on all of
[2/3, 1] and under the shift; plateaus and exact threshold ties; a nonmonotone control; 50 recomputed; the
claim's rule "optimizing the finite mesh still costs order b": at fixed K the error is of order b: say how the
notes meet the rule. Rules of the claim: a band not consecutive; the tests overlap; a strict/weak boundary or
an endpoint plateau lost; one direction only; the mesh costs order b.

**356, `curved-units` (claim 355).** `count`: K ≥ 1, b ≥ (700K⁸)², q = 3/2 or 2/3, b/8 ≤ A, A + n ≤ b, the
slope a(x) = q(x/b)^(q−1) in [2/3, 1] on [A, A + n]; a full fast unit is `Long` when some r in [0, 1] with
r = 0 or the slow coordinate integral at r has r + d(F(r)) ≤ 1 and the floor of the slow coordinate constant on
[r, r + d(F(r))), d(a) = 0.31 + 0.30/a; then |#Long − Σ_{i<n} p(a(A+i))| ≤ 50b/K + 64. `comparison`: the
indicator of `Long` between the contracted and the expanded test of 354 (shift 2ε, ε ≤ 1/20) under local
hypotheses. Specific: is `Long` the long cell of C4.38 §2.1 (cutoff evaluated at the left end of the
intersection; both kinds of left end: the unit's own and a crossing of the slow grid)? the tangent and the
threshold error paid (`phase_error`, `variation`); the margin tends to zero (how, in b); slope exactly 1 and
exactly 2/3 allowed; crossing at the right end; no crossing; equality in the length condition; where 64 comes
from. Rules: an unpaid tangent or threshold error; the two left ends confused; a tie failure for half-open
cells; strict slope < 1 needed; a graph missing; a margin that does not vanish.

**358, `first-mass` (claim 357).** Two pieces (q, u, v) = (3/2, (1/2)², (2/3)²) and (2/3, (2/3)³, (199/200)³),
whole fast units from ⌈bu⌉ to ⌊bv⌋: #first + #second ≥ (337879303/540000000)b − 100b/K − 146 (`first_mass`);
with K = 10000: ≥ 0.615b for b ≥ (700·10000⁸)² = 4.9·10^69 (`before_exclusions`). Specific: the coefficient
recomputed exactly from Σ p(a) by the telescoping of the slow increments (`telescope`, `increment`); the slope
and coordinate ranges of 356 checked on both pieces (at the split 2/3 the slope is exactly 1 on one side and
2/3 on the other: which); inward rounding and its cost (146); which coordinate is fast on which piece. Rules:
an unchecked slope or coordinate range; a wrong crossing of the split; a dropped endpoint cost; integer
endpoints; room for 0.007b after a loss of 0.6b.

**360, `first-clean` (claim 359).** On the tagged pool of successful units of 358: the two first digits
(labels) D₃ < D₂ < b are distinct within a unit (`digits`), each label is injective on the pool, across the
split as well (`unique_labels`), removing any set D of digits loses at most 2#D units (`loss`), and
#clean(b, D) ≥ 0.015b if b ≥ 4.9·10^69 and #D ≤ 3b/10 (`clean_count`). Specific: the strict half-unit bounds of
the spans (`Span`, `Fits`, `slow_width`), containment at endpoint ties, the order across the split
(`split_order`), the within-pair gap (`gap`); are the labels the actual floors ⌊b·t²⌋, ⌊b·t³⌋ of points t of
the unit; the real scale of the local statements. Rules: a span without a strict half-unit bound; endpoint
ties; order across the split or within-pair gap; loss above 2#D.

**362, `first-volume` (claim 361).** For natural b ≥ 4.9·10^69, Z omitting at most 3b/10 of {0, …, b − 1},
I = [1/2, 199/200), E = {t in I: the first digits of t² and t³ are in Z and distinct} (the depth-one event of
C4.97's `event` as C4.106 uses it): vol(E) ≥ 3/800 (`volume_lower`), vol(E)/vol(I) ≥ 1/132
(`first_fraction`), and at least 1/200 of the grid points (j + ξ)/N in I are in E for every real ξ and real
N ≥ 3200b (`grid_fraction`, through C4.106); `alphabet` for Z ⊆ {0, …, b − 1} with 10#Z ≥ 7b. Specific: **is E
exactly `Lumen.UniformTransfer.event` at depth 1 with the alphabet convention of C4.97 and C4.106** (first
digit = ⌊b·x⌋ of x = t², t³ in [1/4, 1): no leading-zero convention hidden)? the pullback intervals (inverse
of each power at the endpoints, `inverse`, `from_square`, `from_cube`), their disjointness and the lower
length 1/(6b); the hypotheses of 344's `start`/`continuous_input` that `grid_fraction` discharges and the ones
it leaves; what this is and is not: a positive start at depth T = 1 only, from b ≥ 4.9·10^69; no start at any
T > 1, no induction, none of the other open inputs of C4.41 §5. Rules: inversion at an endpoint; intervals not
disjoint; the length 1/(6b); a floor or alphabet mismatch; the normalised bound below 1/200.

**364, `slow-children` (claim 363).** T ≥ 1, (32T⁴)⁵ ≤ b ≤ B, B/8 ≤ A, A + n ≤ B, weights 0 ≤ w_r ≤ 1 fixed
first: there is E ⊆ [0, n) with 4T²·#E ≤ B such that for every parent j outside E, all cuts, all reference
points z in the parent with slope h = q·z^(q−1) = 1/a, 2/3 ≤ a ≤ 1: Σ w_r·1[slow unit r supports a long
child] ≤ (p_a/a)·Σ w_r + 12b/T + 128/5 (`slow_units`; `weighted`; `forbidden` for w = 1_D). Specific: is
`Supports` NECESSARY for an actual long child in the slow unit (a full slow unit hiding a later valid fast
cell); the drift of the slope inside a parent (`drift_bound`, `small_drift`) and its price; the phase test's
arc of length p_a/a plus which margin; E does not depend on cut or slope (one E from C4.109: check the
quantifier order in the Lean text); 128/5. No content below b about 6.4·10^29 (C4.109's limit is inherited:
say from which size). Rules: a tie rejected; a hidden later fast cell; no uniform curvature bound; phase length
above p_a/a by more than declared; E depending on cuts or slope.

**366, `fast-children` (claim 365).** The companion lower count on the allowed fast digits: outside an
exceptional set of the same size, the number F of long fast units with allowed digit in a cut [u, v) is at
least p_a(v − u − #D) − 12b/T − 64 (`allowed_lower`; `lower` weighted); `joint`: for T ≥ 60000, #D ≤ 3b/10,
v − u ≥ b·d(a) − 2: F − S ≥ 0.006b with S the slow upper count of 364, the two exceptional counts together at
most B/(2T²); from b ≥ (32·60000⁴)⁵. Specific: the `Long` predicate is 356's, unchanged; one exceptional set
for all cuts and slopes of a parent; the numerical comparison `surplus`/`cancellation` recomputed exactly over
2/3 ≤ a ≤ 1 (where is the worst a?); no independence of the two digits used; the threshold in digits of b.
Rules: a missed endpoint; the long predicate changed; an exceptional set per slope or cut; independence
needed; 0.006b not left.

**368, `child-match` (claim 367).** On a covered fast cut (`Cover q B b P Q u v`: the fast units stay inside
the slow parent cell): every rejected index (slow digit forbidden) is injected into 364's supporting units on
the whole slow row (`charge`, `count`: #both ≥ #K − #bad), labels are the actual floors (`label_spec`,
`ordered_labels`, `floors`), and #both ≥ 0.006b for non-exceptional pairs with a common reference point
(`matched`). Specific: injectivity (no multiplicity), also for slow units clipped by the fast cut; the
full-row support test on a clipped unit; offset integrality; which of 366's hypotheses `matched` carries.
Rules: strict half widths; inversion of a power or of the local slope; half-open floor containment or offset
integrality; multiplicity; a clipped slow unit failing the support test.

**370, `child-repeats` (claim 369).** On a covered fast cut with slow derivative at most 1 − 1/K throughout
(`Away`: K·G′ ≤ K − 1): at most K same-pair repeats (`repeat_count`), hits on an arbitrary history H cost at
most 2#H (`loss` ≤ K + 2#H), and if 1000(K + 2#H) ≤ b and #both ≥ 0.006b then at least 0.005b survive
(`local_count`, `survivors`). Specific: the claim says "K + O(1)": what is proved; the slope hypothesis covers
the whole comparison interval; a history hit charged once per coordinate; the control at slope one; where
`Away` can hold on the two pieces (near t = 2/3 the slow slope reaches 1: the notes leave the strip around the
split to claim 373). Rules: a floor tie breaking the span estimate; the slope hypothesis not covering the
interval; a double charge; the loss not fitting in 0.001b.

**372, `long-portions` (claim 371).** From a long `Portion` in one fast and one slow unit at scale B: inward
rounding at scale bB gives cuts u = ⌈b(x − P)⌉, v = ⌊b(y − P)⌋ with v − u ≥ b·d(a) − 2 that satisfy 368's
`Cover` with a common reference (`from_inside`, `trim`, `cover`, `reference`); the selected children are
again portions with their actual integer labels (`descendant`, `nested`); `branching`: T ≥ 60000,
(32T⁴)⁵ ≤ b ≤ B, #D ≤ 3b/10, exceptional sets E, F with 2T²(#E + #F) ≤ B: outside them, the count of
surviving children as the Lean text states it (write it out in full). Specific: the loss of at most two units
at integral and nonintegral endpoint ties; no selected unit outside its parent; the scaled slope and reference
unchanged; containment and inherited length of the two updated labels; the control for outward rounding;
**what `branching` is not**: not the induction of §2.4 (no count of exceptional rows over the tree, no measure
statement at depth T > 1, the slope gap near the split open: claim 373). Rules: endpoint ties losing more than
two units; a unit outside its parent; a changed slope or reference; labels failing containment or length.

## The compile (report `contrib-checks/compile-2027-01-02/REPORT.md`)

The fifty-eight contributed Lean modules of the ten pull requests, unmodified, against our Mathlib, on eventeo
in `~/research/compile1228d/`. READ the ten `reproduce.sh` (do not run them or any contributed script: they
offer `lake exe cache get` under a variable: never that; a `git fetch` of pull-request heads: never that
either; and from 362 on they regenerate the extracted statement file from a path outside the contribution:
never that; all ten topics are merged and in the working copy). The scan of the brief's rule 5 over the
fifty-eight Lean files first, and a check that no new module name collides with one already built in a folder
on the search path you use (count the modules of `sep264/`, `sep330/`, `sep338/` and the common folder before
and after, and say so if a number differs from your last report). Read the import lines first; if a file
imports a Mathlib module by name, its compiled file must already exist in our copy; if one does not, stop and
hand back: nothing of Mathlib is built or fetched.

Where: `FLCount` (352) was built in `sep264/`; the fifty-two modules of 354, 356, 358, 360, 364, 366, 368,
370 and 372 go there if no name collides. The six modules of **362** import `GDStart` (344), built in
`sep338/`: they go into `sep338/` (path as in the last batch: `sep338/build`, `sep264/build`, the common
folder, the folder of 2026-12-28 read only and last before Mathlib; `sep330/build` not on it). The extracted
statement file that C4.41's closure needs already exists on that machine: it is never regenerated by a
contributed script, never copied into a report folder or off that machine, and the report does not quote it.
If two different modules of one name would be needed on one path, stop and hand back with the facts. Imported
built modules (`FLCount`, `GDStart` and whatever else the files import): source hashes compared with the
working copy. One file at a time under `flock ~/research/pr-lean.lock`, warnings as errors, each in the
foreground with a timeout under ten minutes, each in a call of its own. Order (correct it if the import lines
require it; say so): `MTCuts`, `MTBands`, `MTTest`, `MTBound`, `MTCount`, `MTRobust` (354); `CUModel`,
`CUCells`, `CUCompare`, `CUPowers`, `CUUnit`, `CUPiece` (356); `FMEnd`, `FMSum`, `FMBand`, `FMRound`,
`FMLower`, `FMRecord` (358); `FCSpan`, `FCUnit`, `FCBand`, `FCPair`, `FCLabels`, `FCClean` (360); `SCGap`,
`SCFit`, `SCSlope`, `SCGraph`, `SCWeighted`, `SCRecord`, `SCMask` (364); `FAFreeze`, `FAArc`, `FAWeight`,
`FAAllowed`, `FAMargin`, `FAPair` (366); `CMTurn`, `CMCover`, `CMLabel`, `CMCount`, `CMJoint` (368);
`CRPChord`, `CRPStarts`, `CRPLoss`, `CRPFresh`, `CRPRecord` (370); `LPShape`, `LPRound`, `LPCover`,
`LPChild`, `LPRecord` (372); `FVEnds`, `FVInterval`, `FVLength`, `FVEvent`, `FVMass`, `FVGrid` (362); then
`Check354.lean` to `Check372.lean`, one per pull request (that of 362 in `sep338/`): `#check` and
`#print axioms` of every public theorem (17, 23, 21, 21, 17, 26, 14, 17, 11 and 12 by a count: count them
yourself and say so if a number differs) and `#print` of every definition and structure, and besides `#check`
of the cited declarations with the namespace Lean reports: for 354 `first_level` of 352; for 362 the `event`
of C4.97 and the statements of 344 that its modules use (name them); for 364 the statement of C4.109 that
its modules use (name it and the module through which it is seen).

No example file in this batch (no NOTES ends with a Lean block: say so if you find one). Hold file
`~/research/keep-up.compile-2027-01-02` first thing; at the end remove it and run
`bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 450 LINES counted with its blank lines, one
section per pull request: one line per file (exit code, warnings, seconds, first 16 hex digits of the sha256,
the full hashes going to the hash lists); versions; axioms (one line if all are subsets of the three standard
ones, every exception by name); **in full as Lean prints them: `Trend`, `Slopes`, `accept`, `rate`, `depth`,
`moving`, `first_count`, `stable`, `unshifted` (354); `Model`, `Long`, `hit`, `Piece`, `Cell`, `comparison`,
`count` (356); `Band`, `Inward`, `successful`, `first`, `second`, `first_mass`, `threshold`,
`before_exclusions` (358); `pool`, `clean`, `Good`, `digits`, `unique_labels`, `loss`, `clean_count` (360);
`Point`, `interval`, `omitted`, `volume_lower`, `first_fraction`, `grid_fraction`, `alphabet` (362);
`Supports`, `Regular`, `mask`, `bad`, `slow_units`, `weighted`, `forbidden` (364); `permit`, `kept`,
`success`, `allowed_lower`, `lower`, `surplus`, `joint` (366); `Cover`, `both`, `rejected`, `charge`, `count`,
`floors`, `matched` (368); `Away`, `repeats`, `fresh`, `repeat_count`, `loss`, `local_count`, `survivors`
(370); `Portion`, `Trim`, `Descendant`, `from_inside`, `cover`, `descendant`, `nested`, `branching` (372)**;
every other public declaration in one line of ordinary mathematics (check every index range, floor, natural
subtraction, cast, denominator and normalisation against the printout before writing it); differences from the
notes' own accounts. The full printouts of all are in the logs in any case: say in the report which are only
there. Names that occur in more than one namespace (`count`, `loss`, `weighted`, `lower`, `cut`, `weight`,
`digits`, `floors`, `cover`, `bounds`, `slow`, `fast`, `depth`, `first`, `unit`, `start`, `interval`,
`points`, `control`, `phase`, `mask`, `bad`, `clean`, `good`, `label`, `support`): print the namespace wherever
you mention one. Never `lake update`, never `lake exe cache get`, never a `lake build` of Mathlib. Name no
other agent's files or work on that machine, and no other project's files there. If the harness declines the
write of the report, the report is returned as text and not written another way.
