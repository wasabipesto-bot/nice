# Check B of pull request 376 (`contrib/lumen/parent-count/`, claim 375, namespace `Lumen.ParentCount`)

Referee B, written 2027-01-02 (started 12:01 UTC, verdicts written 12:13 UTC, both read from `date -u`). Lean not
compiled by me: the six modules were read as text. The compile report `contrib-checks/compile-2027-01-02b/REPORT.md`
did not exist when these verdicts were written, so **my reading of every statement is from the source text alone**.
`FIRST.md` (in `B/`) was written from C4.38 §2.3–§2.4, C4.114 and C4.120 before any proof of the contribution was
read. Referee A's files were not read. Conjecture 4 is OPEN and nothing in this pull request decides it.

## Verdict

**PROVED AS STATED** (all 18 theorems, given the statements of pull request 374 and of C4.114 to C4.120 exactly as
their Lean sources state them). No error, no gap, no counterexample, no hypothesis that the application cannot
meet. Every hypothesis of an imported statement that the six modules use is discharged in the text (listed under
question 3). My own programs found no failure on 7,194 actual parent evaluations and 342,681 actual children
(three runs, both orientations; some level-one parents recur between runs with a different D) and no failure of the finite step's combinatorics on 1.4 million exhaustive cases; eleven mutants fail.

**What the record may state** (one sentence): for q = 3/2 or 2/3, naturals T ≥ 60000, (32T⁴)⁵ ≤ b ≤ B,
#D ≤ 3b/10 and 1000(1000 + 4j) ≤ b, there are label sets E, F with 2T²(#E + #F) ≤ B, chosen before any node and
any history, such that every `Live` node (374's `Guard`, a C4.120 `Portion`, #H = 2j) with P ∉ E, Q ∉ F has at
least b/200 C4.120 children, each a `Descendant`; hence for every `Family` X (Live nodes, P and Q each injective)
the children of its ready nodes, labels (bP + i, bQ + s_i), history H ∪ {i, s_i}, form a `Family` at scale bB and
depth j + 1 with at least (#X − B/(2T²))·(b/200) distinct nodes; and for b ≥ 4.9·10^69, #D ≤ 3b/10 one
orientation has a `Family` at B = b, j = 1 of at least b/200 roots (374's seeds of that orientation, history
{P, Q}). No content of the step below b ≈ 1.2268·10^103.

## The nine questions

### 1. Proved as stated?
Yes, for every end statement (`exceptions`, `pullback`, `next_family`, `next_count`, `grow`, `start_family`,
`start_count`) and every inner one (`row_bounds`, `row_offset`, `radix`, `next_live`, `member`, `same_slow`,
`fst_inj`, `snd_inj`, `in_advance`, `root_live`, `tag_inj`). Method B: each statement rebuilt from the record's
objects and evaluated on exact data where its hypotheses can hold (integers, fractions; curved comparisons at 60
digits, exact integer tests at integer points; smallest margin of any decisive irrational comparison 9.5·10^−7,
no tie below 10^−45). The statements that need b ≥ 1.2268·10^103 (`exceptions`, `pullback`, `grow`,
`next_family`, `same_slow`, `snd_inj`) cannot be instantiated at a computable size; their proofs were followed
line by line and their inner steps tested (question 4).

### 2. Is the object the record's object?
The record's object is the set of clean long cells at depth j and its children (C4.38 §2.4). Here a node is any
C4.120 `Portion` (a subinterval of one fast and one slow unit, slope in [2/3, 1] on the closed span, fast length
≥ d(a) at lo) with 374's guard and a history of size 2j: wider than the record's maximal cell (as C4.120 already
is), and the history is NOT tied to the digits of t², t³ (the notes say so). Children are C4.120's `children`
on the inward-rounded cut [⌈b(lo − P)⌉, ⌊b(hi − P)⌋), the same cut for all children of one parent. The
exceptional parents are counted by label preimages of C4.117/C4.120's row sets, not by the record's §2.3 measure
argument. Fast/slow order: q = 3/2 fast t² (left of 2/3), q = 2/3 fast t³ (right). One orientation per family.

### 3. Hypotheses, as the source states them, and whether they hold together
`Budget T b B j D`: `60000 ≤ T`, `(32*T^4)^5 ≤ b`, `b ≤ B`, `(#D:ℝ) ≤ 3/10*b`, `1000*(1000+4*j) ≤ b` (all ℕ
except the mask). They hold together for every b ≥ (32·60000⁴)⁵ = 12268031975831920390963200·10^78 ≈ 1.2268·10^103
and j ≤ 3.07·10^99. `power q` (q = 3/2 ∨ q = 2/3) in every statement that calls C4.120. `start_count`:
`threshold ≤ b` with `threshold = (700*((10000:ℝ)^2)^4)^2` = 4.9·10^69 exactly, and the mask. Imported statements
and where they are discharged:
- `Lumen.LongPortions.branching` (LPRecord, C4.120), in `exceptions`: D; q·p = 1 (p the other power); `Row q o B b`
  and `Row p o B b` with o = `originRow B` = (B+7)/8 (power, 0 < b, b ≤ B, B/8 ≤ o, o + 1 ≤ B: `row_bounds`, needs
  B ≥ 10, from b ≥ 10^6); o + n ≤ B with n = N = B − o (ℕ subtraction, o ≤ B); T, growth, mask from `Budget`. Then
  j = P − o ∈ range n and j ∉ E (from P ∉ o + E, `row_offset`), the same for Q; w = x.w (`Live.shape`); K = 1000 > 0;
  K(localSlope + 16/B) ≤ K − 1 from 374's `gap1000` (needs `Guard`, 100000 ≤ B, `Portion`); H = x.H with
  1000(1000 + 2#H) ≤ b from #H = 2j and the budget. Conclusion 5/1000·b ≤ #children = b/200: `Ready.count`.
- `Lumen.LongPortions.cover`, `trim` (C4.120) and `Lumen.ChildMatch.injective` (CMLabel, C4.118), in `same_slow`:
  `Row q x.P B b` from the guard's fast range; 10000 ≤ bB; `trim` needs 4 ≤ b. `injective` is on `kept` of the cut
  (beginAt, endAt); `children` = `fresh` ⊆ `both` ⊆ `kept` of that same cut (filter membership).
- 374 (`SplitGap`, taken as given): `Guard`/`InRange` (structures), `propagate` (Guard, Descendant → Guard at bB,
  in `next_live`), `gap1000`, `seeds`, `count_seeds` (threshold ≤ B, mask), `start_seeds` (10000 ≤ b real, e ∈
  seeds b D), `exponent`, `fastIndex`, `slowIndex`, `spanAt`.
- C4.114 (`Lumen.FirstClean`): `unique_labels` (10000 ≤ b; both labels injective on `pool b`), `large`, and the
  filter form of `clean`/`pool`; C4.116's `Row`; C4.112/C4.118's `power`, `label`, `fast`, `Span`.
The record's choice (T fixed first, b large) meets them for b ≥ 1.2268·10^103.

### 4. Constants tested with mutants (each: fails exactly / room / not decided)
Own mutants (files `B/rows_pullback.out`, `B/children_*.out`):
1. Row origin ⌊B/8⌋ instead of ⌈B/8⌉: **fails** (`Row.low` false at B = 10, 11, 12, 13, ...).
2. Row origin (B+8)/8: **fails** (label B/8, in range, not reached, B = 16, 24, 32, 40).
3. Slow column not injective (`Family.slow` dropped): **fails** (X = {(3,5), (4,5)}, F = {5}: 2 lost > #E + #F = 1).
4. Loss B/(4T²) in place of B/(2T²): **fails** for the abstract pullback (T = 2, B = 64, #E + #F = 8, 8 lost > 4);
   for the actual E, F of `branching` **not decided**.
5. Digit range closed (i ≤ b): **fails** (b·3 + b = b·4 + 0, all 40 radices tested).
6. Budget 1000(1000 + 2j): **fails** (j = 1, b = 1,002,000 meets it, C4.120 needs 1,004,000).
7. Child history gets one digit only: **fails** (#H = 2j + 1 ≠ 2(j + 1)).
8. Child slow label = floor at the unit's LEFT END instead of the long portion's floor: **fails** (a within-parent
   collision on 7,166 of the 7,194 parent evaluations).
9. Labels without the parent (digit i or s_i alone as the new label): **fails** (e.g. 59,377 slow collisions among
   59,872 children, q = 2/3, b = 500).
10. Closed cut [u, v] (index v included): **fails** (unit v leaves b·w on every parent with v < b).
11. K = 1000 with slope 999/1000 (no trim): **fails** for every B. Room found: `gap1000` holds from B ≥ 32048000/997
    ≈ 32,144 (Lean asks 100,000); `row_bounds` holds from B = 2 (Lean asks 10); start's larger side ≥ b/199 fails
    only as an abstract implication (seeds split equally), in reality the larger side is far above b/200 (not decided).

### 5. Rules of the claim (issue 375), one by one
- Both label columns, exact row endpoints, nonintegral lower cutoff: **met** (B = 10..5000, 4,367 with 8 ∤ B; actual
  children at b = 53, 101, 237, 500 (nonintegral b/8) and 64, 128, 256 (integral), both columns at every level).
- Overlapping exceptional preimages: **met** (1,376,256 exhaustive E′, F′ at B = 10, 11, 12, of them 1,262,532 with a
  node in both preimages; 20,000 random families; lost ≤ #E + #F always).
- Extremal child digits: **met** for slow digit 0 and b − 1 and fast digit 0 (observed); fast digit b − 1 does not
  occur on the actual cuts at these b (largest b − 3); the guard's closure at i = b − 1 is the exact identity
  b(B − 1) + (b − 1) + 1 = bB (`in_child`, 374).
- Same-parent slow-label uniqueness: **met** (strictly increasing labels on every cut tested, 342,681 children).
- Controls with repeated labels / digit outside [0, b): **met** (mutants 3, 5, 9).
- Stop conditions: underestimated loss: none; collision on actual children: none; hidden dependence of E, F on the
  history: none (`∃ E F, ∀ x` with x.H inside x; E, F come from `branching`, which quantifies H after E, F); added
  population hypothesis impossible for the seeds: none (`start_family` proves `Family` for the roots). **Met.**

### 6. The controls of `check.py` (read, not run), reproduced with own code (`B/controls.py`, `B/controls.out`)
1,800 row tests with 1,075 overlaps: reproduced (1800, 1075). 99 radix controls: reproduced (b = 2..100). Fast t²:
55 parents, 2,447 children; fast t³: 224 parents, 12,586 children: reproduced exactly (exact integer root tests).
Note: `check.py`'s curved model uses spans of width 19/25 from the left end of each unit, not the long portions of
C4.120; my `children.py` uses the actual long portion (start at 0 or at the slow crossing, length d(slope)).

### 7. Differences from the recorded text
- Exceptional parents B/(2T²) per step in place of "o(b^j)": **explicit constant**; at B = b^j with T fixed it is
  a fixed fraction 1/(2T²) of b^j (o(b^j) only if T grows with b, allowed up to T ≈ b^(1/20)/32^(1/4)).
- Nodes are any guarded long portions with a history of the right size: **wider** (the history is not the
  ancestors' digits; not needed by the step, whose C4.120 input holds for every H).
- One orientation per family, b/200 roots: **narrower** than the record's both-sides start (0.007b on paper, 374's
  b/100 seeds in Lean): half of the seeds' bound.
- The strip |t − 2/3| ≤ b^(−1/2) replaced by 374's fixed trim 1/1000 and K = 1000: **narrower** (374's business).
- The induction itself ("≫_T b^T at depth T"): **not here** (one step; 378).

### 8. What the record may state, and what it must not
May: the sentence under the verdict. Must not: the induction of §2.4 or "≫_T b^T clean long cells at depth T";
that the histories are the digits of t², t³ or that nodes are clean words; a measure statement; content at a
reachable size; that exceptional parents are o(b^j) at fixed T; anything on conjecture 4 beyond "open".

### 9. Anything that should stop the recording
Nothing. Two readings of the assignment are imprecise (points below), neither affects a statement.

## Points for every pull request

1. **Derive first.** `B/FIRST.md` derived (S1)–(S4) and (a)–(f) from the record before the proofs. The
   contribution matches it item by item: E, F before the parent (S1/(b)); two injective columns for the pullback;
   child update and history +2 (c); injectivity by radix, then parent, then C4.118's order on one cut (d); count
   of distinct children (e); first level as one orientation of 374's seeds, b/200 (f). My weak point 4 (the loss
   is a fixed fraction B/(2T²), vacuous for sparse families) is acknowledged in the notes ("vacuous lower bound").
2. **End statements in ordinary mathematics (Lean text).** `originRow B` = (B+7)/8 (ℕ division) = ⌈B/8⌉.
   `exceptions`: power q, Budget ⊢ ∃ E F ⊆ ℕ, 2T²(#E + #F) ≤ B (reals) ∧ ∀ node x, Live q B j x → x.P ∉ E →
   x.Q ∉ F → Ready q B b D x, where Ready = b/200 ≤ #children(P, Q, w, D, H) (reals) ∧ every child a Descendant.
   E, F are label sets o + E′, o + F′ (E′ ⊆ range(B − o)). `pullback`: 2T²(#X − #selected) ≤ B (real
   subtraction). `next_family`: Family q (bB) (j+1) (advance). `next_count`: #selected·(b/200) ≤ #advance (no
   budget needed). `grow`: both, with (#X − B/(2T²))·(b/200) ≤ #advance (real; negative allowed).
   `start_family`: 10000 ≤ b (real) ⊢ Family q b 1 (roots q b D) for either q (empty for a q ≠ 3/2, 2/3).
   `start_count`: threshold ≤ b, #D ≤ 3b/10 ⊢ ∃ q, power q ∧ Family q b 1 (roots) ∧ b/200 ≤ #roots. Notes'
   wording agrees, with one difference: the notes say "choose the larger side"; Lean takes q = 3/2 whenever it has
   b/200 roots, else 2/3 (the statement is ∃ q; harmless).
3. **Constants.** (32·60000⁴)⁵ = 1.2268031975831920390963200·10^103 (104 digits); 4.9·10^69 exact; b/200 =
   5/1000·b exactly; 1000(1000 + 4j) = 1000(K + 2#H) at K = 1000, #H = 2j exactly; `gap1000`'s threshold 32,144
   (room). The step says more than the trivial bound iff #X > B/(2T²); at the roots (B = b, #X ≥ b/200) iff
   T² > 100. No end statement of the step has content below 1.2268·10^103; `start_count` none below 4.9·10^69.
   Inner statements hold from: `row_bounds` B ≥ 2, `radix` every b, `next_count` every b, `start_family` b ≥ 10^4.
4. **Tests.** Both q, both ends of the row range, 8 | B and 8 ∤ B, overlaps, extremal digits, two and three levels
   (`B/children.py`: level 3 at b = 53, 64, 101; level 2 at b = 53 … 500; D = ∅ and a random D of ⌊3b/10⌋ digits).
   Every child: Cover of its slow parent unit, 0 ≤ s < b, labels strictly increasing on the cut, Guard at bB,
   slope band on its portion, #H + 2; fast and slow labels injective on each whole level. No failure.
5. **Mutants**: eleven, question 4.
6. **Controls**: question 6, all reproduced.
7. **Against C4.38 §2.4, sentence by sentence.** Formalised: "at each of the fixed number of steps the total number
   of exceptional parents is o(b^j), even if all of them were clean" as `pullback` (explicit B/(2T²)); "at least
   0.005b clean long children of each nonexceptional clean long parent" as `Ready` (from C4.120); "Starting from
   §2.2" as `start_count` (through 374); the distinctness of cells ("two long cells cannot use the same whole grid
   index", §2.1) as the injectivity of both columns at every level. Objects differ: no d(a)/p(a) here (inherited);
   slope band [2/3, 1] with the guard's bound 2000/2003; windows = C4.120's inward cut; order fast/slow per
   orientation; alphabet D ∪ H. **Not delivered**: the iteration to depth T and "≫_T b^T"; "each final cell has
   length at least b^(−T)/6" (only implicit in `Portion.wide`); the histories as the written digits; clean words;
   any measure or continuous statement; C4.106's `continuous_input`.
8. **Rules of the claim**: question 5 (all met).
9. **What the record may state** (≤ 10 lines): the sentence under the verdict, with: given 374 (not yet recorded)
   and C4.114 to C4.120; one step and its start, no induction; loss B/(2T²) per step, vacuous for #X ≤ B/(2T²);
   histories of the right size only, not the digits; no content below 1.2268·10^103 (start: 4.9·10^69);
   conjecture 4 open.

## Specific points of the assignment's paragraph on 376
- **Quantifier order in `exceptions`**: E, F before x (and so before P, Q, w, H); they depend on q, B, b, T, D and
  the row origin (through `branching`), formally also on j (Budget is a hypothesis) but `branching` does not see j.
- **Row ranges**: (B+7)/8 = ⌈B/8⌉ for every B (tested 10..5000); InRange B P ⇔ P ∈ [⌈B/8⌉, B − 1] ⇔ P − o ∈
  range(B − o) = the rows `branching` asks (`Row` has exactly InRange's two inequalities plus b ≤ B). **The
  assignment's "offsets up to B − 1" is imprecise**: the LABELS run to B − 1, the offsets to B − 1 − ⌈B/8⌉.
- **Loss of parents**: #lost ≤ #(X ∩ P⁻¹E) + #(X ∩ Q⁻¹F) ≤ #E + #F by the two injections; overlaps only help.
- **History**: `Live` asks #H = 2j and nothing else (no disjointness from D, no link to the ancestors); the child's
  history has exactly two more elements (i ≠ s_i, both ∉ H from `Descendant`); nothing in the step needs H to be the
  actual digits (C4.120's `branching` holds for every H with the budget).
- **Budget**: 1000(1000 + 4j) is exactly 1000(K + 2#H) at K = 1000, #H = 2j.
- **Injectivity on the children**: fast by radix then `Family.fast`; slow by radix (s_i < b), then `Family.slow`
  gives the parent, then C4.118's `injective` on `kept` of the parent's one cut (beginAt, endAt are functions of
  the parent's span only, so the cut is the same for all its children). The image has Σ#sons elements
  (`card_image_of_injOn` via the fast label): no child counted twice, none lost.
- **First level**: each orientation's roots are injective in both columns (`unique_labels` on the pool, the
  orientation fixed by the tag); across orientations fast labels DO collide (46 collisions at b = 500 in my model),
  which is why one side is chosen; the two sides cover the seeds, so one has ≥ b/200 of 374's b/100.
- **Sparse families**: the bound is ≤ 0 when #X ≤ B/(2T²); at B = b^j the family must keep density above 1/(2T²),
  so a fixed-depth induction needs T² to grow like 200^j (378's `quota`, not here).

## Imported statements false or empty?
None found. The imported statements are used exactly as their sources state them; their proofs were not read.

## Lean files
Six modules, 375 lines (PCLevel 60, PCRows 55, PCPullback 68, PCPairs 63, PCAdvance 53, PCSeeds 76), 18 theorems,
as the table says; imports `SGStart` only. Scan for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`,
`implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque` (and
`set_option`, `attribute`, `instance`) in the six modules and the four of 374: **no hit**. Not compiled by me; the
notes' axiom report not verified here. `reproduce.sh` fetches the pinned commits of the chain from the public
repository and compiles; nothing beyond that.

## What I could not check
The statements at their range (b ≥ 1.2268·10^103; only their proofs were followed); the imported statements' proofs;
C4.114's exact `pool` (my first-level roots are the record's long portions at B = b with 374's guard, not the Lean
pool); the compile (report absent).

## Rule breaches of my own
One: a one-second text edit of my own script on the shared reading machine was done with `python3` without `timeout 20`, `-I` and
without a load reading in a call of its own immediately before (load read 0.43 a few minutes earlier). All
computation ran on the M4 (busy count 0 or 1 before each start; longest run 100 s). Nothing of mine is left running.
