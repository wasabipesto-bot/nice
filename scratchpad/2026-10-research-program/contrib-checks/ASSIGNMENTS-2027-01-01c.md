# Assignments, 2027-01-01, third batch (pull requests 335, 336, 338, 340 and 342; merged 17:43 to 17:44 UTC on 2027-01-01, public repository at `7e057388`; written 17:55 UTC on 2027-01-01)

Brief: `contrib-checks/BRIEF-CHECK.md`. **The opening paragraph of `contrib-checks/ASSIGNMENTS-2026-12-31c.md`
(its lines 3 to 8, with the parts of the earlier files it names: machines and rules, formalisations, the two
referees' methods, `FIRST.md`, the compile report, "What is recorded", "Verdicts") is in force word for word**,
with three changes: up to nine other referees share the M4 in this batch (the busy count decides, not this
sentence); the compile report of this batch is `contrib-checks/compile-2027-01-01c/REPORT.md` (the statements as
Lean prints them are in its `logs/Check336.log`, `Check338.log`, `Check340.log`, `Check342.log` and, for 335,
`logs/JointTransferCheck.log`); if it exists when your verdicts are written, compare it with your reading and say
so; do not wait for it; and, new: **before any Python on ivory, read the load in a call of its own
(`cat /proc/loadavg`); if the first number is above 2.5, start nothing there, go on reading, and look once more
later** (in the last batch ten referees started at once and the load reached 4).

| Pull request | Claim | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|---|
| 335 | 334 | `joint-imports` | `NOTES.md` (56), `JointTransferCheck.lean` (24), `stage.py` (80), `reproduce.sh` (46) | `contrib-checks/pr335/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr335-a/`, `-b/` |
| 336 | 333 | `parent-integral` | `NOTES.md` (90), five Lean modules (237: `ParentAreaTile` 52, `ParentAreaPartition` 55, `ParentAreaIntegral` 58, `ParentAreaCenter` 42, `ParentAreaRecord` 30), `check.py` (80), `reproduce.sh` (90) | `contrib-checks/pr336/…` | `~/claude/contrib-check-pr336-a/`, `-b/` |
| 338 | 337 | `grid-rows` | `NOTES.md` (111), six Lean modules (323: `GRTranslate` 49, `GRSample` 60, `GRPlaces` 61, `GRLetters` 51, `GRRows` 43, `GRRecord` 59), `check.py` (98), `reproduce.sh` (100) | `contrib-checks/pr338/…` | `~/claude/contrib-check-pr338-a/`, `-b/` |
| 340 | 339 | `wide-count` | `NOTES.md` (114), four Lean modules (207: `WCReserve` 59, `WCSum` 53, `WCCount` 49, `WCRecord` 46), `check.py` (88), `reproduce.sh` (114) | `contrib-checks/pr340/…` | `~/claude/contrib-check-pr340-a/`, `-b/` |
| 342 | 341 | `grid-size` | `NOTES.md` (115), five Lean modules (194: `GSChoice` 48, `GSScale` 40, `GSFloor` 43, `GSRecord` 34, `GSLink` 29), `check.py` (72), `reproduce.sh` (121) | `contrib-checks/pr342/…` | `~/claude/contrib-check-pr342-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written. **Treat
every claim as wrong until you have checked it.** Where this file names a case as "failing" or "holding", or gives
a number or a namespace, that is the coordinator's expectation and may be wrong: find out and say which it is.

## What is recorded, in addition

The first part of the section of this name in `contrib-checks/ASSIGNMENTS-2026-12-31c.md` (its lines 19 to 47) and
the section of this name in `contrib-checks/ASSIGNMENTS-2027-01-01.md` (its lines 24 to 72, with "before this
batch" read as "before the batch of 05:48 UTC") are in force: the nine questions are answered by both referees
for each pull request, each in a section of its own (for 335, which offers no mathematics, answer those that
apply and name in one line each those that do not). Recorded since (read the entries C4.97 to C4.101 of
`EXPERIMENTS.md`, each with its limits, and the statements printed in
`contrib-checks/compile-2027-01-01b/REPORT.md` before the Lean of this batch): C4.97 (324, `uniform-transfer`,
`Lumen.UniformTransfer`: display (1) of C4.37, ordinary and stable, on the window [1/2, 3/4) for alphabets with
4#Z ≥ 3b, with K = 2C₀ + 9π² and the threshold B₀ = ⌈16^(4/γ)⌉ > 2^8000), C4.98 (326, `integral-mean`), C4.99
(328, `continuous-time`), C4.100 (330, `continuous-response`), C4.101 (332, `integral-six`). Earlier entries this
batch stands on: **C4.41** (`cube-lifts`: in Lean, `Product.lean`, the statement `from_counts`, from the prefix
count `prefixCount p Q b s L S` to a rectangle of join inputs; its `NOTES.md` §5, lines 265 to 326, is WRITTEN
ONLY: the count of rows on the shifted grid on the wide band I = [1/2, 199/200) for alphabets with at least 7s
digits: (1) a uniform start in continuous measure and its discretisation, (2) the transfer "with the enlarged
band and alphabet modifications", (3) the choice of sizes, ending in L = ⌊c_δ N 4^(−s)⌋ > 0), **C4.94** (318,
`paired-replacement`: display (5) of C4.37 in a corner-mean form; the identification of the corner mean with the
area average was NOT in Lean: claim 333), C4.95 (320, `clean-redraw`), C4.96 (322, `clean-step`: the one-step
recursion with an explicit constant), C4.88 (`split_gap`, the prepared test), C4.83 (`stable-endpoint`: the
normaliser and its lower bound).

**State of the record before this batch.** On C4.37, in Lean and for a finite smoother that is not the record's
convolution: displays (1) (above B₀, on [1/2, 3/4), 4#Z ≥ 3b), (4), (5) in a corner-mean form, (6). NOT in Lean:
the identification in C4.94; the application of (1), that is the count of heads of C4.41 §5: the one-step
estimate on the WIDER window [1/2, 199/200) for alphabets with only 7s of 10s digits, the uniform positive start
and its discretisation, the passage from good sample points to rows of the prefix count, the choice of sizes.
Also recorded: the module name `CRRecord` is used by two topics (`clean-redraw`, 320, and
`continuous-response`, 330), so that C4.97's closure and C4.100/C4.101's closure could not be imported into one
file; they were compiled in two folders. **Conjecture 4 is OPEN and nothing here decides it. No referee writes
that conjecture 4 is proved, disproved, refuted or false, or that anything here bears on whether it is true.**

**What this batch offers.** 335: no mathematics; a build recipe (a staged copy of the sources in which one
module file is renamed and one import line changed) under which the recorded statements of C4.95, C4.97, C4.100
and C4.101 are checked in one file. 336: the identification left open in C4.94, for flat tests: the corner mean
over a parent equals the Lebesgue area average, and display (5) restated with the area mean. 338: from a lower
count of good sample points on the shifted grid over the wide window to C4.41's `prefixCount`, and with
`from_counts` to the rectangle; the lower count is a HYPOTHESIS. 340: from a positive start at depth T and
one-step increments on the wide window (both HYPOTHESES) to that lower count with L = ⌊δN/(8·4^s)⌋; besides,
C4.97's ordinary transfer on the original window for every alphabet with `room`. 342: the choice of sizes
(ε, c, γ, T from δ; N against b^((3/4+ε)s); the floor positive) and a link `prefix_rows` from the two hypotheses
of 340 to `prefixCount`. **The chain:** 336 imports `PRRecord` (C4.94) and one Mathlib module; 338 imports
`Product` (C4.41), `UTRecord` (C4.97) and one Mathlib module; 340 imports `UTRecord` and `GRRecord` (338); of
342, four modules import Mathlib only and `GSLink` imports `GSRecord` and `WCRecord` (340); 335 imports
`UTRecord` and `ISRecord` (C4.101). **All five are merged and NOT refereed and NOT recorded.** Each referee has
ONE pull request and takes the end statements of the earlier links AS GIVEN, exactly as their Lean sources state
them (read those statements, not their proofs; do not referee them; a doubt about an earlier link is one line of
your hand-back). The referees of 340 take `wide`, `good`, `density`, `lowerCount` of 338 as given in this way;
the referees of 342 take `wide_lower` of 340 and `input_two` of 338 as given. Every referee says exactly which
recorded statements and which statements of earlier links their pull request uses, with which hypotheses, and
which of its statements would stand if each were withdrawn.

**What stays outside Lean, by the notes' own account (check each on paper and say so plainly):** (i) 338, 340
and 342 are CONDITIONAL. Nothing in this batch proves the one-step estimate on [1/2, 199/200) for alphabets with
7s digits, nor the positive uniform start (claim 343, open, is about the start). For each end statement say
whether its hypotheses can hold together (exact numbers, or an argument), whether a hypothesis is vacuous or
cannot hold at all (then the theorem is true and worth nothing: say so), and whether the hypotheses are what
C4.41 §5 (1) and (2) would deliver, or more, or less: in particular whether `increments` of 340 has the shape in
which C4.96 and C4.97 deliver the one-step recursion (the same factor, the same cost, a constant M), so that a
later proof on the wide window would have exactly this type. (ii) 336 is about FLAT tests (constant on the cells
of side 1/(Pb)) and the finite smoother: nothing identifies the finite smoother with the record's convolution.
(iii) 335 proves nothing new: the question is only whether the recipe is faithful. (iv) Nothing in this batch is
the full count of heads, (b), (Q) or conjecture 4.

**The range.** `wide_lower` and `original` of 340 and `prefix_rows` of 342 carry `startBase γ ≤ b` (C4.97's
B₀ > 2^8000), b = 10s and a threshold in δ; 342 fixes γ = ε/100 with ε < 1/8. Say plainly from which sizes each
end statement says anything, what it is worth below (the coordinator expects: nothing), and give the sizes at one
admissible point (for 342 at δ = 1 and δ = 1/64). The generic lemmas name no record parameter: say for each from
which sizes it holds.

## Pull request 335, `joint-imports` (claim 334: the two sets of recorded declarations in one file)

No theorem is offered. `JointTransferCheck.lean` imports `UTRecord` and `ISRecord` and prints (`#check`,
`#print axioms`) nine recorded statements: `Lumen.Redraw.redraw`, `Redraw.paired`, `ContinuousResponse.radius_gap`,
`ContinuousResponse.high`, `UniformTransfer.bound`, `UniformTransfer.uniform`, `IntegralSix.six`,
`IntegralSix.prepared`, `IntegralSix.test`. **As the notes read:** `stage.py` copies every Lean file of 31 topics
into a fresh folder, checks that the only duplicated module name among them is `CRRecord`, stages
`continuous-response/CRRecord.lean` byte for byte as `LumenContinuousResponseRecord.lean`, changes exactly the
line `import CRRecord` of the staged `ISSpace.lean`, verifies that the change is reversible, and prints a build
order of the 173 modules of the closure; `reproduce.sh` builds them, a negative control (`import CRRecord`
alone: `Lumen.Redraw.paired` is found, `Lumen.ContinuousResponse.high` is not) and a second root with the two
imports in the other order. **Neither script is run by anyone here; both are read.**

Points (the nine as far as they apply, and):
- (a) **`stage.py` as written**: does it do what the notes say and nothing else (where does it write; does it
  read or write outside the folder given as its argument and the contributed tree; any network, subprocess or
  removal)? Is the list of 31 topics the import closure of `JointTransferCheck` (B: by your own program over the
  import lines of the working copy: the closure, its size against 173, its topics against the 31)? Is `CRRecord`
  the only module name that occurs twice INSIDE that closure (across the whole contributed tree there are, by
  the coordinator's count, 36 duplicated names, none other of them expected inside)?
- (b) **Does the renaming change anything but the file name?** In Lean 4 a declaration's name comes from its
  `namespace`, not from its file; but private declarations, automatically generated auxiliary names and
  instance names can carry the module name. Read `continuous-response/CRRecord.lean` and the three modules of
  `integral-six`: is there any private or auxiliary declaration whose name would differ, and could any of the
  nine printed statements or their axioms depend on it? The compile here stages by its own commands and compares
  the printed statements with those of the last batch: compare with its report if it exists.
- (c) **The one changed line**: is `ISSpace.lean` the only file of the closure that imports the
  `continuous-response` module `CRRecord` (B: by your own search)? Which files import the `clean-redraw` one?
  What would happen with the other choice (renaming the `clean-redraw` module): how many import lines change?
- (d) **The negative control and the second root**: what exactly do they show, and is it what the notes say
  (which `CRRecord` is found depends on the search path in the unstaged tree; in the staged one on nothing)?
  Does the check depend on the order of imports or of the search path (claim 334's kill rule)?
- (e) **The pins** (Lean 4.36.0, the Mathlib commit the notes name, the source inventory at the repository
  commit they name): against the compile reports of the last batches (do not run anything; compare the text).
- (f) **What the record may say**: a recipe that puts the recorded statements into one environment with no
  statement or proof edited; nothing new proved. Say whether anything in the notes claims more. One line, as a
  remark and not a demand: would a renamed module in the tree be the simpler repair, and what would it change
  in the recorded files?
- (g) The rules of claim 334 (read the issue), one by one.
Changes to think through on paper or with your own program over file names and import lines (B all, A at least
two; nothing contributed is run): the import line changed in a second file; the `clean-redraw` copy staged under
the new name in place of the other; a third duplicated name present in the closure (does `stage.py` stop, by
its text?); a staged file that differs by one byte (does its verification see it, by its text?).

## Pull request 336, `parent-integral` (claim 333: the corner mean of C4.94 as an area average)

Public declarations (namespace `Lumen.ParentArea`; 20 theorems and 3 definitions by a count): `side`, `tile`,
`measurable_tile`, `area`, `mem_side`, `inside`, `in_square`, `addressed`, `corner` (`ParentAreaTile`);
`refine_side`, `partition`, `separate` (`ParentAreaPartition`); `mean`, `real_area`, `flat_cell`,
`flat_integrable`, `parent_integrable`, `integral_parent`, `identification` (`ParentAreaIntegral`); `contains`,
`centered`, `at_torus` (`ParentAreaCenter`); `five` (`ParentAreaRecord`). **As the notes read:**
`side P j = [j/P, (j+1)/P)`, `tile P u` the product of two sides, `mean P φ u = (∫ over tile P u of φ)/area`;
`identification`: for 0 < P, 0 < b, u a node of the P-grid and φ flat at level P·b, `mean P φ u` equals C4.94's
`average P b φ u` (the mean over the b² child corners); `at_torus`: the difference test at a torus point equals
φ there minus the area mean over its parent at level b^(m−1); `five`: C4.94's `paired` with the area mean in
place of the corner mean, same hypotheses, same constant
((64+36π²)+(32+40π+36π²)+√(16π²+1024π+837))·b^(−γi/2). No boundedness, continuity or global measurability is
assumed in the identity.

Points beyond the nine:
- (a) **The tiles**: half-open on both sides; `mem_side` (x in `side P j` exactly when ⌊P·x⌋ = j: which floor,
  for which x and P; negative x); `area` (the product measure 1/P²); `inside`, `in_square`, `addressed`,
  `corner` against C4.94's `address`, `nodes` and the corner of a parent. Is the parent of a point on an internal
  boundary the same as in C4.94 (claim 333's kill rule)?
- (b) **`refine_side`, `partition`, `separate`**: a parent is the disjoint union of exactly b² children of side
  1/(Pb), indexed how; the top and right edges.
- (c) **`mean` as Lean defines it**: a Bochner set integral divided by `volume.real` of the tile, cast to ℂ. A
  non-integrable function has integral 0 by convention: is integrability on the parent PROVED from flatness
  alone (`flat_integrable`, `parent_integrable`), with no measurability hypothesis on φ, and do values on the
  excluded edges or outside the unit square enter anywhere? Find the recorded definitions of `Flat` and
  `average` (take them as given): is `average` the equal-weight mean over the b² child corners?
- (d) **`identification`**: B derives it in `FIRST.md` before reading the proof (∫ over the parent = Σ over the
  children of value × 1/(Pb)²; divided by 1/P²). Is the hypothesis that u is a node used, and what does it
  exclude? Is anything a limit of finite samples (kill rule: it must not be)?
- (e) **`centered`, `contains`, `at_torus`**: which residual integrates to zero over a parent and under which
  hypotheses; `at_torus` needs m > 0 (natural subtraction in m − 1): m = 1 and deeper; zero and final addresses.
- (f) **`five` against C4.94's `paired`, word for word** (read both statements as Lean states them): the same
  hypotheses, the same weights and error, the same constant (recompute its value), only the mean replaced; where
  m > 0 comes from (`split_gap` of C4.88) and whether that hypothesis is there.
- (g) **What it closes and what not**: the identification named open in the entry of C4.94, for flat tests, as
  an identity with no error term. Nothing about the record's convolution, the original correlation or the
  iteration.
- (h) The rules of claim 333 (read the issue), one by one; the notes' controls (1,036 parents, 21,546 corners,
  the two negative controls) with your own code.
Mutants (B all, A at least two): closed tiles in place of half-open (does `partition` fail, does the identity
survive?); the normalisation 1/P in place of 1/P²; a neighbouring parent; φ flat only at a level that P·b does
not divide into; b = 1; m = 0 in `at_torus`; a φ that is not integrable away from the tile.

## Pull request 338, `grid-rows` (claim 337: from good points of the shifted grid to the prefix count of C4.41)

Public declarations (namespace `Lumen.GridRows`; 19 theorems and 7 definitions by a count): `stride`,
`stride_pos`, `opposite`, `origin` (`GRTranslate`); `density`, `wide`, `good`, `lowerCount`, `mem_wide`,
`nonneg`, `liftRow`, `lift_inj`, `lift_eq`, `bounds` (`GRSample`); `headBlock`, `length_power`, `head_size`,
`scale_power`, `leading` (`GRPlaces`); `word_size`, `word_mem`, `clean_word` (`GRLetters`); `rows` (`GRRows`);
`alphabet`, `input_two`, `rectangle` (`GRRecord`). **As the notes read:** `stride b p s = (b−1)·p^(2s)`,
`density b p s = b^s/stride` (the record's N), `wide N ξ` the integers j with (j+ξ)/N in [1/2, 199/200),
`good b s Z N ξ` those of them at which C4.97's `event b s Z` holds, `lowerCount b s L N`: for every alphabet Z
with at least 7s digits and every ξ in [0, 1) there are at least L good j; `origin`: the start x₀ of the
progression by the Chinese remainder theorem; `liftRow`: j to x₀ + stride·j; `rows`: a good j gives a row of
C4.41; `alphabet`: with b = 10s, at most 2s and s digits removed leave at least 7s; `input_two`: b = pQ = 10s,
s > 0 and `lowerCount b s L (density b p s)` give `prefixCount p Q b s L S`; `rectangle`: `from_counts` of C4.41
applied to it.

Points beyond the nine:
- (a) **The grid against C4.41 §5** (`contrib/lumen/cube-lifts/NOTES.md` lines 265 to 326): M = p^(2s), the step
  (b−1)M (natural subtraction in b − 1), N, x₀, ξ = x₀/((b−1)M) in [0, 1): which congruences does `origin` solve,
  and is the coprimality it needs (p^(2s) and b − 1, from p dividing b) proved? `opposite`: the residue r.
- (b) **`wide`, `mem_wide`**: two ceilings; the endpoint conventions (kill rule); negative j; is C4.97's `sample`
  the point (j+ξ)/N and its `event` the record's event (initial fractional digits of t² and t³, 2s pairwise
  distinct digits of Z, leading zeros kept)? `density` is a real number, in general not an integer: does
  anything need N whole?
- (c) **`liftRow a D i = a + D·i.toNat`**: `toNat` of a negative integer is 0. Is every j of `wide` nonnegative
  (`nonneg`: under which hypothesis), is the lift injective on `wide` (`lift_inj`: no lost rows, kill rule), does
  the lifted x equal b^s times the sample point (`lift_eq`), and is b^s ≤ 2x, x < b^s (`bounds`)?
- (d) **`headBlock b x s k`, the top s digits of (x·b^s)^k** against the record's head words and C4.41's `row`,
  `key`, `word`: the number of digits (`length_power`: where do 2^k ≤ b and b ≥ 8 enter; t² ≥ 1/4, t³ ≥ 1/8),
  `head_size`, `scale_power`, `leading`: leading and repeated digits (kill rule); the digit order (`Nat.digits`
  is least significant first, reversed here).
- (e) **`word_size`, `word_mem`, `clean_word`, `rows`**: the event at depth s for t = x/b^s gives
  `row p b s h r E W x` for E = `low b (Q^s·η) s` and W = `win b Q s η h` (as lists made finite sets); where the
  alphabet Z = all digits minus E and W enters, and where #E ≤ 2s and #W ≤ s come from (proved in C4.41, or
  proved here, or assumed?); no disjointness of masks assumed before the selection (kill rule).
- (f) **`input_two` against `prefixCount` word for word** (`cube-lifts/Product.lean`: for every h < p^s and every
  η in S there are r and X with r + Q^s·η ≡ 0 mod (b−1), L ≤ #X and every x of X a row): X is the image of the
  good set; L ≤ #X by injectivity; every h, not h = 0 only (kill rule).
- (g) **`rectangle`**: are its hypotheses exactly those of `from_counts` with `prefixCount` replaced by the lower
  count, and its conclusion that of `from_counts` unchanged (no replacement join predicate, kill rule)?
- (h) **Can the hypothesis hold?** `lowerCount b s L (density b p s)` with L ≥ 1 asks for a good point for EVERY
  alphabet with 7s digits and EVERY ξ. By exact enumeration at the smallest sizes where `wide` is not empty
  (b = 10s = pQ: b = 20, 30, 40, … with p = 2 or 5 or …): does it hold anywhere within reach, and what is the
  largest L? If it holds nowhere within reach, say so as a limit, not as an error.
- (i) **What of C4.97 is used**: definitions only, or theorems? C4.97's window is [1/2, 3/4), this one
  [1/2, 199/200): does any imported statement bring the narrower window or 4#Z ≥ 3b in?
- (j) The rules of claim 337 (read the issue), one by one; the notes' controls (2,227 grid points) with your own
  code.
Mutants (B all, A at least two): the right endpoint 199/200 included; `toNat` replaced by the absolute value;
6s in place of 7s in `lowerCount` (does `alphabet` still deliver it?); b = 9s; p^s in place of p^(2s) in the
step; the residue condition dropped; b = 7 in `length_power`.

## Pull request 340, `wide-count` (claim 339: from the start and the one-step increments on the wide window to the lower count)

Public declarations (namespace `Lumen.WideCount`; 15 theorems and 5 definitions by a count): `room`,
`sufficient`, `shrink`, `reserve`, `mass`, `positive`, `normalize_step` (`WCReserve`); `increments`, `transfer`,
`original` (`WCSum`); `share`, `rounding`, `samples`, `propagate`, `count` (`WCCount`); `threshold`,
`threshold_ok`, `rowsNeeded`, `enough`, `wide_lower` (`WCRecord`). **As the notes read:**
`room b n d: b + 4d ≤ 2n + 2`; `sufficient`: 7b ≤ 10n and d ≤ b/10 give room; `reserve`: b^k ≤ 2^k·n(n−1)…(n−k+1)
for k ≤ 2d; `mass`: the normaliser p_d ≥ 4^(−d); `increments b n T d γ M f`: |f(i) − factor(i−1)·f(i−1)| ≤
M·4^i·cost(b, i, γ) for T < i ≤ d; `transfer`: under room, `startBase γ ≤ b` and ⌈100/γ⌉ ≤ T ≤ d,
|f(d)/p_d − f(T)/p_T| ≤ 2MC/b^25; `original`: C4.97's ordinary transfer on [1/2, 3/4) for every alphabet with
room, with 2C/b^25; `share b Z N ξ i = #good/#wide`; `rounding`: |#wide − 99N/200| < 1; `samples`: N ≥ 5 gives
#wide ≥ N/4; `threshold M δ = ⌈(4MC/δ)^(1/25)⌉`, `rowsNeeded δ N s = ⌊δN/(8·4^s)⌋`; `wide_lower`: b = 10s, s > 0,
N ≥ 5, `startBase γ ≤ b`, `threshold M δ ≤ b`, ⌈100/γ⌉ ≤ T ≤ s, and for every alphabet Z with at least 7s digits
and every ξ in [0, 1) both δ ≤ share(T)/p_T and the increments: then `lowerCount b s (rowsNeeded δ N s) N`.

Points beyond the nine:
- (a) **`room`, `sufficient`, `shrink`, `reserve`**: the arithmetic by hand (each factor n − j ≥ b/2 for j < 2d);
  the last step at d = b/10 (kill rule); the notes say even one digit fewer than 7b/10 passes at b = 10d: check.
- (b) **`mass`, `positive`, `normalize_step`**: the normaliser is C4.83's (read its recorded definition: the
  falling factorial over b^(2d), unchanged, kill rule); p_d ≥ 4^(−d) under room in place of 4#Z ≥ 3b; the step
  p_i = factor(i−1)·p_(i−1) against `next_mass` and `ratio_identity` of C4.97.
- (c) **`increments` against C4.96's `step`** (read both as Lean states them): the same factor, the same cost
  function (`Redraw.cost` of C4.95), the weight 4^i, a free constant M where C4.96 has its own: is the
  hypothesis the statement of C4.96 with the window widened and the alphabet condition weakened, so that a later
  proof on the wide window would have this type exactly?
- (d) **`transfer`**: the telescoping sum of normalised increments, each at most M·16^i·cost(i); the geometric
  ratio from `startBase`; the constant C (which recorded constant) and the factor 2: recompute; the rate b^(−25)
  (kill rule).
- (e) **`original`**: which recorded statement delivers the increments on [1/2, 3/4) for an alphabet with room
  but without 4#Z ≥ 3b: is C4.96's `step` stated for such alphabets, or does `original` carry a hypothesis, or
  does it use 4#Z ≥ 3b after all (kill rule: no 75 %)? Ordinary only; compare with C4.97's K.
- (f) **`share`, `rounding`, `samples`, `propagate`, `count`**: the two roundings (kill rule); from
  share(s)/p_s ≥ δ/2 to #good ≥ (δ/2)·4^(−s)·N/4: recompute `rowsNeeded`; a share with an empty `wide` (division
  by zero is zero in Lean: is N ≥ 5 enough everywhere it is needed?).
- (g) **`threshold`, `threshold_ok`, `enough`**: b ≥ threshold gives 2MC/b^25 ≤ δ/2; the real 25th root and the
  ceiling.
- (h) **`wide_lower`, as printed**: are its hypotheses jointly satisfiable in principle (b = 10s with
  `startBase γ ≤ b`; T ≤ s; the start and the increments for ALL alphabets with 7s digits and ALL ξ)? For which
  δ would the record's uniform start deliver δ ≤ share(T)/p_T (C4.41 §5 (1); claim 343 is about this: do not
  referee the claim, say what the hypothesis asks, and whether N = `density b p s` is large enough against b^T
  at the record's sizes for a discretisation at cost O(b^T/N) to leave a positive δ)? Is the conclusion
  non-trivial (L ≥ 1) under hypotheses that can hold?
- (i) The rules of claim 339 (read the issue), one by one; the notes' controls with your own code.
Mutants (B all, A at least two): room with 2n + 1; d = b/10 + 1; 2b ≤ 3n in place of 7b ≤ 10n in `sufficient`;
2^i in place of 4^i in `increments`; the exponent 1/24 in `threshold`; `rowsNeeded` without the 8; N ≥ 4 in
`samples`.

## Pull request 342, `grid-size` (claim 341: the choice of sizes, and the link to the prefix count)

Public declarations (namespace `Lumen.GridSize`; 11 theorems and 7 definitions by a count): `gap`, `cut`, `rate`,
`depth`, `gap_bounds`, `params`, `depth_cost`, `factor` (`GSChoice`); `grid`, `density_bound`, `scales`
(`GSScale`); `large`, `payment`, `rows`, `floor_bound` (`GSFloor`); `minimum`, `sizes` (`GSRecord`);
`prefix_rows` (`GSLink`). **As the notes read:** `gap δ = 1/8 − 1/(8+δ)` (the record's ε), `cut δ = 1/4 − gap/2`
(c), `rate δ = gap/100` (γ), `depth δ = ⌈100/rate⌉` (T); `params`: the record's conditions on c and γ and
1 − c + 6γ < 3/4 + ε; `depth_cost`: 10000 ≤ gap·s and 64 ≤ s from the depth; `factor`: p ≤ b^(1/8 − gap) from the
cofactor condition; `grid b p s = b^s/((b−1)·p^(2s))`; `density_bound`, `scales`: N against b^((3/4+ε)s) and
b^((1−c+6γ)s), the loss of b − 1 kept; `rows α N s = ⌊αN/(8·4^s)⌋`, `floor_bound`: the floor is positive;
`minimum δ α = max(depth δ, ⌈8/α⌉)`; `sizes`: all of it from s ≥ minimum; `prefix_rows`: `wide_lower` of 340
and `input_two` of 338 composed, to `prefixCount`, under the two analytic hypotheses on the wide window. Ten
theorems import Mathlib only; the eleventh is the link.

Points beyond the nine:
- (a) **`gap`, `cut`, `rate`, `depth`, `gap_bounds`, `params`** in exact rational arithmetic: ε = δ/(8(8+δ));
  100γ = ε against min(c, 1 − 4c) = min(1/4 − ε/2, 2ε); 1 − c + 6γ = 3/4 + 0.56ε (the coordinator's arithmetic:
  check it); strict or not; for which δ (δ > 0 only? an upper limit?). Are these the record's conditions
  (C4.41 §5 (3), C4.37) and is any of them weakened?
- (b) **`depth_cost`, `factor`**: from which hypothesis on p, Q, b, δ does p ≤ b^(1/8 − gap) follow (the record:
  p^(8+δ) ≤ b, or Q ≥ p^(7+δ)); constants independent of p and of the shift (kill rule); no change to the
  exponent of Q (kill rule).
- (c) **`grid`, `density_bound`, `scales`**: is `grid` the `density` of 338 (the same natural subtraction in
  b − 1, the same casts: how does `GSLink` identify them)? N ≥ b^((3/4+ε)s) with the factor b − 1 paid for from
  ε·s ≥ 1 or more: recompute; the target N unchanged (kill rule); real powers with real exponents.
- (d) **`large`, `payment`, `rows`, `floor_bound`, `minimum`, `sizes`**: the floor ⌊αN/(8·4^s)⌋ ≥ 1 with no
  hidden asymptotic (kill rule): from which explicit inequality; is `rows` the `rowsNeeded` of 340 (how are the
  two definitions identified)? What exactly does `sizes` conclude, for which b, p, s, δ, α?
- (e) **`prefix_rows`, as printed**: its hypotheses are those of `wide_lower` and `input_two` and no more? Does
  it give L > 0 (needed by `from_counts`), or only the count with an L that may be 0? Is the composition with
  `rectangle` of 338 made anywhere (the coordinator expects: no; say so)? Which M and δ are free?
- (f) **Sizes**: at δ = 1: ε = 1/72, γ = 1/7200, T = 720,000, and `startBase γ` of C4.97 is then 16^28800; at
  δ = 1/64 accordingly (the coordinator's arithmetic: check it). Say what the link says below such sizes.
- (g) The notes' controls (1,326 rational gap parameters, 450 floor cases; the family p = 10^r, Q = 10^(7r+m);
  the two cases outside the hypotheses: p = 2, Q = 130, b = 260, s = 26, δ = 1/64, and δ = 0) with your own
  code, in exact arithmetic.
- (h) The rules of claim 341 (read the issue), one by one.
Mutants (B all, A at least two): δ/64 in place of `gap` (is `params` still true?); `cut` = 1/4 − gap;
`rate` = gap/50; `depth` = ⌈50/rate⌉; b in place of b − 1 in `grid`; `minimum` without ⌈8/α⌉; δ = 0.

## The compile (report `contrib-checks/compile-2027-01-01c/REPORT.md`)

The twenty contributed Lean modules of 336, 338, 340 and 342, unmodified, against our Mathlib, on eventeo in
`~/research/compile1228d/`, and the joint build of 335 in a new folder there. READ the five `reproduce.sh` and
`stage.py` (do not run them or any contributed script; the scripts offer `lake exe cache get` under a variable:
never that; the notes of 340 and 342 suggest a `git fetch` of pull-request heads: never that either; all five
topics are merged and in the working copy). The scan of the brief's rule 5 over the twenty-one Lean files first,
and a check that no new module name collides with one already built in a folder on the search path you use
(count the modules of `sep264/`, `sep330/` and the common folder before and after, and say so if a number
differs from your last report). Read the import lines first. **Three files import Mathlib modules by name**
(`ParentAreaTile`: `Mathlib.MeasureTheory.Integral.Prod`; `GRPlaces`: `Mathlib.Data.Nat.Digits.Lemmas`;
`GSChoice`: `Mathlib.Analysis.SpecialFunctions.Pow.Real`, `Mathlib.Tactic.Positivity`, `Mathlib.Tactic.FieldSimp`,
`Mathlib.Tactic.Linarith`, `Mathlib.Tactic.Ring`): their compiled files must already exist in our copy; if one
does not, stop and hand back: nothing of Mathlib is built or fetched.

**336, 340, 342** go into `sep264/` (their closures hold `PRRecord`, `UTRecord` and with them the `CRRecord` of
`clean-redraw`; none holds the one of `continuous-response`: check this from the import lines and say so).
**338 needs `Product` of the recorded contribution `contrib/lumen/cube-lifts/` (C4.41)** and its closure
(`Pick`, `LiftsGrid`, the modules of `full-heads` and the others, with `Pinned` as extracted when C4.41 was
compiled): find where they were compiled among the folders you may read, compare the source hashes with the
working copy, and check that the closure of `Product` and the closure of `UTRecord` hold no module name twice
(the contributed tree has many duplicated file names across topics). If the compiled closure of `Product` can
be put on the search path beside `sep264/build` with no collision, do that, read only. If it has to be compiled
again, compile it unmodified from the working copy in import order into a new folder `sep338/` (with the
`Pinned` file that already exists on that machine: it is never regenerated by a contributed script, never
copied into a report folder or off that machine, and the report does not quote it) and build 338, 340 and 342
there or on a path that sees it. If two different modules of one name would be needed on one path, stop and
hand back with the facts. Imported built modules (`PRRecord`, `UTRecord`, `Product` and whatever else the files
import): source hashes compared with the working copy. One file at a time under
`flock ~/research/pr-lean.lock`, warnings as errors, each in the foreground with a timeout under ten minutes,
each in a call of its own. Order: `ParentAreaTile`, `ParentAreaPartition`, `ParentAreaIntegral`,
`ParentAreaCenter`, `ParentAreaRecord` (336); `GRTranslate`, `GRSample`, `GRPlaces`, `GRLetters`, `GRRows`,
`GRRecord` (338); `WCReserve`, `WCSum`, `WCCount`, `WCRecord` (340); `GSChoice`, `GSScale`, `GSFloor`,
`GSRecord`, `GSLink` (342) (correct the order if the import lines require it; say so); then `Check336.lean`,
`Check338.lean`, `Check340.lean`, `Check342.lean`: `#check` and `#print axioms` of every public theorem (20, 19,
15 and 11 by a count: count them yourself and say so if a number differs) and `#print` of every definition, and
besides `#print` or `#check` of the cited declarations (the namespaces are the coordinator's guesses: give each
with the namespace Lean reports): for 336 C4.94's `paired`, `average`, `Flat`, `nodes`, `address`, `UnitTest`,
`differenceTest`, `Lumen.DigitCenter.residual`, `split_gap`, `splitIndex`, `level`, `torus`, `curve`; for 338
`prefixCount`, `from_counts`, `row`, `low`, `win`, `admissible`, `JoinInput`, `JoinPasses`,
`Lumen.UniformTransfer.event`, `sample`, `written`; for 340 `Lumen.UniformTransfer.C`, `K`, `startBase`, `bound`,
`next_mass`, `Lumen.CleanStep.factor`, `step`, `Lumen.Endpoint.normalizer`, `normalizer_lower`,
`Lumen.Redraw.cost`; for 342 nothing more.

**335, the joint build, by your own commands** (the contributed scripts are the description, not the tool), in a
new folder `~/research/compile1228d/joint335/`: (1) a byte copy of `continuous-response/CRRecord.lean` under the
name `LumenContinuousResponseRecord.lean` (the two sha256 equal); a copy of `integral-six/ISSpace.lean` in which
exactly the line `import CRRecord` reads `import LumenContinuousResponseRecord` (give the `diff`: one line) and
nothing else differs; `ISEnergy.lean`, `ISRecord.lean` and the four modules `CRGrid`, `CRAverage`, `CRBound`,
`CRRate` of `continuous-response` unmodified. (2) Compile into `joint335/build`, in import order: `CRGrid`,
`CRAverage`, `CRBound`, `CRRate`, `LumenContinuousResponseRecord`, `ISSpace`, `ISEnergy`, `ISRecord`; search
path: `joint335/build`, then `sep264/build`, then the common folder; **`sep330/build` is not on it** (so the
only `CRRecord` in sight is the one of `clean-redraw`; say which file each of the two records was resolved
from). (3) `JointTransferCheck.lean` of the pull request, unmodified: exit code, and its nine statements and
their axioms compared, text for text, with the printouts of the same declarations in your earlier logs
(`Check324.log`, `Check330.log`, `Check332.log` of the last batch and the log of 320 for `Lumen.Redraw.redraw`
and `paired`): identical or not, per declaration. (4) A second root of your own with the two imports in the
other order and the same nine lines: the same printouts? (5) A negative control of your own: a file that
imports `CRRecord` alone: `#check Lumen.Redraw.paired` succeeds and `#check Lumen.ContinuousResponse.high` fails
with an unknown identifier (an expected error: report the exit code and the message). (6) Does any private or
automatically generated declaration of the renamed module carry the module name (print the names of the
environment's declarations whose name contains `LumenContinuousResponseRecord`, if any)? (7) By your count of
import lines, how many modules the closure of `JointTransferCheck` holds (the notes: 173). Logs:
`logs/JointTransferCheck.log`, `logs/JointReverse.log`, `logs/JointControl.log`.

No example file in this batch (no NOTES ends with a Lean block: say so if you find one). Hold file
`~/research/keep-up.compile-2027-01-01c` first thing; at the end remove it and run
`bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 250 LINES counted with its blank lines, one
section per pull request: one line per file (exit code, warnings, seconds, first 16 hex digits of the sha256,
the full hashes going to the hash lists); versions; axioms (one line if all are subsets of the three standard
ones, every exception by name); **in full as Lean prints them: `mean`, `identification`, `at_torus`, `five`
(336); `density`, `wide`, `good`, `lowerCount`, `liftRow`, `headBlock`, `rows`, `input_two`, `rectangle` (338);
`room`, `increments`, `share`, `threshold`, `rowsNeeded`, `transfer`, `original`, `wide_lower` (340); `gap`,
`cut`, `rate`, `depth`, `grid`, `minimum`, `params`, `sizes`, `prefix_rows` (342)**; every other public
declaration in one line of ordinary mathematics (check every index range, floor, ceiling, natural subtraction,
cast, denominator and normalisation against the printout before writing it); differences from the notes' own
accounts. The full printouts of all are in the logs in any case: say in the report which are only there. Names
that occur in more than one namespace (`rows`, `mean`, `area`, `partition`, `bound`, `transfer`, `original`,
`count`, `threshold`, `density`, `grid`, `factor`, `alphabet`, `sizes`, `five`, `high`, `paired`): print the
namespace wherever you mention one. Never `lake update`, never `lake exe cache get`, never a `lake build` of
Mathlib. Name no other agent's files or work on that machine, and no other project's files there. If the
harness declines the write of the report, the report is returned as text and not written another way.

**Added by the research coordinator at 18:08 UTC on 2027-01-01, after the compile agent's question.** The compiled closure of
`Product` (seven modules: `Product`, `Pick`, `LiftsGrid`, `Selected`, `Join`, `Mass`, `Pinned`) is in the folder
where C4.41 was compiled on 2026-12-28, `~/research/compile1228/build`, with the same Lean and Mathlib; the six
contributed sources match the working copy, and none of the seven names occurs in the other folders on the path.
So nothing is compiled again: that folder goes on the search path, read only and last before Mathlib, and the
fifteen modules of 338, 340 and 342 with their check files are built in a new folder
`~/research/compile1228d/sep338/` (path: `sep338/build`, `sep264/build`, the common folder, the folder of
2026-12-28; `sep330/build` not on it), so that `sep264/` stays usable by itself. Pull request 336 was compiled
in `sep264/` and the joint build of 335 in `joint335/` before this note (exit 0). The referees read the sources
and are not affected.
