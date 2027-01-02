# Check A of pull request 360 (`contrib/lumen/first-clean/`, claim 359, namespace `Lumen.FirstClean`)

Referee A; report written 06:10 UTC on 2027-01-02 (`date -u`). Lean not compiled by me: the six modules
(`FCSpan` 58, `FCUnit` 79, `FCBand` 58, `FCPair` 66, `FCLabels` 49, `FCClean` 56 lines: 366 lines, 21
theorems, as the table says) were read line by line as text. The compile report
`contrib-checks/compile-2027-01-02/REPORT.md` did not exist when these verdicts were written (its `logs/` was
empty): no comparison made. Files: `pr360/A/FIRST.md` (written before the FC proofs), `units.py` + `units.out`
(exact enumeration of all successful units, b = 100 to 100000), `small.py` + `small.out` (300 bases from 2 to
9997), `controls.py` + `controls.out` (the controls of `check.py` and every constant), `big.out` (a first run,
identical to the tail of `units.out`). Runs on the M4, each under two minutes.

## Verdict

**PROVED AS STATED** (by reading; given the imported statements of 358 and 356 exactly as their Lean sources
state them). No error, no gap. Every end statement is the notes' statement; the assignments' reading is correct
on every point, with the precisions in point 2. Scan of the six files for `#eval`, `run_cmd`, `IO`, `unsafe`,
`initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`,
`axiom`, `opaque` (and `set_option`, `decide`): no hit. `check.py` computes only; `reproduce.sh` fetches the
pinned commits of 354/356/358 from the public repository, runs `lake exe cache get` when asked, compiles and
prints statements and axioms: nothing out of place.

**Recordable statement.** Let b be real, pool(b) the tagged disjoint union of the successful index sets
`first b` (q = 3/2, whole fast units of b t² in [b/4, 4b/9]) and `second b` (q = 2/3, whole units of b t³ in
[8b/27, b(199/200)³]) of 358; for each pool element the chosen long portion (356's `Long` witness r) has the
fast span [x + r, x + r + d(G′(x + r))) and its image under G as slow span; D₂, D₃ are the natural floors of
the left ends of the square and cube spans. For b ≥ 10000: D₃ < D₂ and D₂ < b; each of D₂, D₃ is injective on
the whole pool (both pieces); both floors are constant on the half-open spans; for every finite set D of
naturals, #first + #second ≤ #clean(b, D) + 2#D. For b ≥ (700·10000⁸)² = 4.9·10⁶⁹ and #D ≤ 3b/10:
#clean(b, D) ≥ 0.015b.

## Q1. Is each end statement proved as stated?

Yes, each step followed:
- `Fits` (lo ≥ 0, lo + 1/2 < hi strict, hi ≤ ⌊lo⌋₊ + 1). `constant_digit`: floor constant on [lo, hi). `ordered`:
  ⌊s.lo⌋ ≤ s.lo, s.lo + 1/2 < s.hi ≤ t.lo, t.lo + 1/2 < t.hi ≤ ⌊t.lo⌋ + 1 give ⌊s.lo⌋ + 1/2 < t.lo < ⌊t.lo⌋ + 1/2:
  correct, and it needs both strict widths (shared endpoint allowed). `gap`: s.lo + 1 ≤ t.lo gives
  ⌊s⌋ ≤ s.lo ≤ t.lo − 1 < ⌊t⌋: correct.
- `slow_width` (any `Model Y F a (16/b)`, b ≥ 10000): Y(r+d) − Y(r) ≥ a·d(F r) − 2ε (two affine errors),
  d(F r) ≥ d(a) − ε (356's `variation`), a ≤ 1, so ≥ a d(a) − 3ε = 0.31a + 0.30 − 48/b ≥ 38/75 − 48/10000
  = 1/2 + 7/3750. Recomputed exactly (`controls.out`); the proof needs b > 7200 exactly.
- `at_start`/`contained`: from 356's `Cell` → `model` (ε = 16/b), the witness of `Long` (via `Classical.choose`)
  gives `Inside`: fast `Fits` (width d ≥ 61/100 > 1/2; ⌊x + r⌋₊ = n since r ≤ 1 − d < 1), slow `Fits`
  (356's `floors` turns floor constancy on [r, r + d) into Y(r + d) ≤ ⌊Y r⌋ + 1; the Int/Nat floor change uses
  Y r ≥ 0), the boundary disjunction, the size `hi = lo + depth(slope q (lo/b))` (= speed at r: same slope).
- `bounds`, `before` (one piece): i < j gives block_i.hi ≤ x_i + 1 ≤ x_j ≤ block_j.lo, height monotone, then
  `ordered` in both columns. `left_good`, `right_good`: 358's `slow` (height 1-Lipschitz on the band) gives
  cube.lo ≤ square.lo − b/8 on S and square.lo ≥ cube.lo + b(199/200)²/200 on C (exact: 39601/8000000·b ≥ 1
  from b ≥ 202.01); `below`: square.hi ≤ 4b/9 resp. b(199/200)² ≤ b. `split_order`: square: block_i.hi ≤ 4b/9
  ≤ other_j.lo (b·((2/3)³)^(2/3) = 4b/9); cube: other_i.hi ≤ b((2/3)²)^(3/2) = 8b/27 ≤ block_j.lo; `ordered`.
- `digits` (gap + below), `separate` (four tag cases), `unique_labels` (InjOn), `banned`, `loss`
  (pool ⊆ clean ∪ X ∪ Y, #X, #Y ≤ #D by injectivity; `card_disjSum`; omega on naturals), `large`,
  `clean_count` (0.615b − 0.6b = 3/200·b, exact). All correct.

## Q2. Is the object the record's object?

Yes, at level j = 1, with one narrowing. The portion starts at a left end of a cell of C4.38 §2.1 (a fast grid
point r = 0 or a slow crossing), has fast length exactly d(a(t_J)) with a the slow slope at that left end, and
lies in one slow unit: so the cell containing it is long in the record's sense; conversely a whole fast unit
holds at most one long cell (fast spans ≥ 0.61). So the pool is the set of long cells inside whole fast units
of the two pieces (cells cut by the outer ends or by the split are dropped, as §2.2 allows). Observation (mine,
not needed by Lean): the `Long` witness is unique (if r = 0 works then Y(d) ≤ k + 1, so the crossing rc ≥ 0.61
and rc + d > 1): the labels do not depend on the choice; `units.out` finds no unit with two witnesses. Labels:
on S the square label is x itself, the cube label ⌊G(x + r)⌋ with G(w) = b(w/b)^(3/2) = b t³ at w = b t²; on C
the roles swap: the actual first-digit floors ⌊bt²⌋, ⌊bt³⌋ for every t of the portion (identification with t on
paper, through the definitions; `allowed` even quantifies the two points independently).

## Q3. Hypotheses as Lean states them; can they hold; the record's parameters

`digits`, `separate`, `unique_labels`, `allowed`, `loss`: `10000 ≤ b` (b real; D : Finset ℕ; e in `pool b`).
`clean_count`: `threshold ≤ b` with threshold = (700·(10000²)⁴)² = 49·10⁶⁸ exactly, and `(#D:ℝ) ≤ 3/10*b`.
`slow_width`: `Model Y F a (16/b)`, `10000 ≤ b`, r ∈ [0,1], r + depth(F r) ≤ 1. All jointly satisfiable (a
nonempty pool at every tested b). The record's "b large" and "at most 3b/10 letters omitted" meet them.
Imported and discharged: 358's `Band` via `squares`, `cubes`; `rounded` (needs 20 ≤ b: met); `full_piece`;
356's `subunit` (needs `Piece`: from `full_piece`), `model`, `floors` (r < r + d ≤ 1: met), `width`,
`variation`, `depth_mem`; 358's `slow` (b u ≤ x, y ≤ b v, x ≤ y: met in both `*_good`), `height_at`,
`square_cube`, `cube_square`, `before_exclusions`. None of their hypotheses is left open.

## Q4. Constants re-derived

48/b = 3·16/b; 38/75 = (2/3)d(2/3); margin 1/150; b > 7200 needed (10000 used: room 7/3750); on the pieces the
smallest slope is 400/597 (C at t = 199/200), margin 23/2985, and the enumerated slow length never goes below
0.507705 (b from 2 to 100000); 61/100 = d(1) (attained exactly at t = 2/3 on C: `units.out`, b = 10800); b/8;
b(199/200)²/200; 4b/9 and 8b/27 at the split; 3/200 = 615/1000 − 2·3/10; threshold 4.9·10⁶⁹. All exact.

## Q5. Rules of the claim (issue 359)

1. "either span lacks a strict half-unit bound": met (`Fits.wide` strict; fast 61/100, slow by `slow_width`).
2. "endpoint ties invalidate containment": met (`floors` allows the slow end on the next integer, `Fits.top` is
   weak, `ordered` allows s.hi = t.lo; at b = 10800 and 27000 the first unit of C starts on the split with
   G(x) = 4b/9 an integer and S's last labels are 4b/9 − 1, 8b/27 − 1: distinct, `units.out`).
3. "order across the split or the within-pair gap": met (`split_order`; `gap` with b/8 and b(199/200)²/200).
4. "loss exceeds twice the forbidden cardinal": met (`loss`).
5. The checks the issue asks for (shared endpoints, non-strict control, small exclusion tests): present and
   reproduced (Q6). Not narrowed.

## Q6. Controls of `check.py` (read, not run), reproduced with `controls.py`

30 shared endpoints with distinct digits, 30 non-strict halves with one digit: reproduced. Sampled portions at
the same eight (b, m): 355 total, 95 fast-only, 119 slow-only, 5 at the split: reproduced exactly. 2,048 masks
(8 bases × 2⁸, own choice of letters), loss ≤ 2#D on all: reproduced. These samples are rational left ends, not
all units: my `units.py` enumerates EVERY successful unit (Long decided exactly through 356's `cases_long`
cases, floors at integers by integer comparisons of powers, irrational points at 60 digits with margin > 10⁻³⁰,
0 undecided) at b = 100, 1000, 10000, 10800, 10000.5, 27000, 10800.25, 100000: digits, injectivity of both
columns for every witness choice, and the worst loss (= 2#D at #D = ⌊3b/10⌋) all as stated.

## Q7. Differences from the recorded text

- Long cell = long portion of a whole fast unit (narrower: cells cut by the split or the outer ends dropped).
- "span in each power exceeds 1/2 for large b": explicit constant, from b ≥ 10000 (needed: > 7200).
- "At most 2(3b/10) are lost": explicit (`loss`), for any finite D, not only ≤ 3b/10.
- "A same-pair repeat is impossible": `digits` (D₃ < D₂), explicit from b ≥ 10000 (the proof needs b ≥ 202
  for C and b ≥ 8 for S).
- "at least 0.007b long clean cells": wider constant, 0.015b, but only from b ≥ 4.9·10⁶⁹ and resting on 358.
- Counts tagged units (cells), not measure: narrower than what §2 finally needs (that is 362).

## Q8. What the record may state, and must not

May: the statement above, in Lean given 358 and 356. Must not: any measure or probability statement, any level
j > 1, any count below 4.9·10⁶⁹, any statement on conjecture 4 (open; nothing here decides it).

## Q9. Anything that should stop the recording

Nothing in 360. It stands only if 358's `before_exclusions` and `successful` and 356's `Long`, `Cell`,
`model`, `floors` stand as stated (checked by other referees now).

## Points for every pull request

1. **Derive first** (`A/FIRST.md`, before the proofs): same four statements; I expected the slow length bound
   a d(a) − O(1/b) with margin 1/150 at a = 2/3 and a rounding tie at the split; the proof has the bound
   48/b and avoids the tie by `ordered` with shared endpoints. No difference in substance.
2. **In ordinary mathematics from the Lean text.** `digits`: ∀ b ≥ 10000 (real), ∀ e ∈ pool b:
   cubeDigit b e < squareDigit b e (naturals, ⌊·⌋₊ of the span's left end) ∧ (squareDigit b e : ℝ) < b ("0 ≤" is
   the type ℕ). `unique_labels`: InjOn of each digit map on ↑(pool b). `loss`: ∀ D : Finset ℕ,
   #first b + #second b ≤ #clean b D + 2·#D (naturals; no subtraction). `allowed`: x ∈ [sq.lo, sq.hi),
   y ∈ [cb.lo, cb.hi) half-open ⇒ ⌊y⌋₊ < ⌊x⌋₊, ⌊x⌋₊ < b, both ∉ D. `clean_count`: threshold ≤ b ∧ #D ≤ (3/10)b
   (real comparison) ⇒ (15/1000)b ≤ #clean. Fast units: x = ⌈bu⌉₊ + i, i < ⌊bv⌋₊ − ⌈bu⌉₊ (natural
   subtraction, positive for b ≥ 20 by 358's `rounded`). For non-integral b, "D₂ < b" means D₂ ≤ ⌈b⌉ − 1; the
   digit range {0, …, b − 1} only for integral b, as the notes say. Notes, assignments and Lean agree.
3. **Thresholds.** `digits`, `unique_labels`, `loss`, `allowed`: from b ≥ 10000, with content at every such
   size (tested to 100000). `clean_count`: from 4.9·10⁶⁹ only. Its conclusion is not a consequence of anything
   at reachable sizes: the 0.615b of 358 is false at b = 3595 (pool 2206 = 0.6136b; worst clean 50 < 53.9), while
   at b = 100, 1000, 10000, 100000 the worst clean count (3, 38, 216, 2573) is above 0.015b (`small.out`,
   `units.out`). Above the threshold it says more than the trivial bound (≥ 0).
4. **Tests.** Both q, both ends of both pieces, the split tie (b = 10800, 27000), a non-integral b (10000.5,
   10800.25), d(a) = 0.61 exactly at a = 1: all pass (`units.out`).
5. **Changes that must fail.** (a) `Fits.wide` weak: `ordered` fails exactly: [0, 1/2] and [1/2, 1] both fit,
   digit 0 twice. (b) `10000 ≤ b` → `1000 ≤ b` in `slow_width`: fails exactly for the Model a = F ≡ 2/3,
   Y(t) = (2/3 − 16/1000)t: Y(0.76) − Y(0) = 4636/9375 < 1/2 (for actual units it holds with room at every tested b from 2 up).
   (c) `loss` with #D instead of 2#D: fails exactly at b = 10000 (D = {d} with d a square label of one unit and a
   cube label of another; ≥ 3000 such d). (d) `digits` without a lower bound on b: fails exactly at b = 3 (the
   unit x = 1 of C: D₂ = D₃ = 1; `small.out`). (e) 0.015 → 0.016 in `clean_count`: does not follow from 0.615b;
   not decided.
6. **`check.py` controls**: Q6.
7. **Against C4.38 §2.** Formalised: §2.1 sentences "Its span in each power, in grid units, exceeds 1/2 for large
   b … Consequently two long cells cannot use the same whole grid index of either power, even across the split"
   (level 1 only); §2.2 "At most 2(3b/10) are lost … by uniqueness per power", "A same-pair repeat is
   impossible …", "This leaves at least 0.007b long clean cells" (as 0.015b from 358's 0.615b). Objects: d(a),
   p(a) as in the record; slope range [2/3, 1] through 358's `Band`; fast is t² on S, t³ on C. Not delivered:
   the pullback to t-intervals and measure (362), levels j ≥ 2 (§2.3, §2.4), any count below 4.9·10⁶⁹; one
   selected portion per fast unit, no statement on cells cut by the split or the ends.
8. **Rules of the claim**: Q5, all met, none narrowed.
9. **What the record may state** (≤ 10 lines): in Lean, given 358 and 356 as stated: on the long portions of
   whole fast units of both pieces at level 1, the actual floor labels ⌊bt²⌋, ⌊bt³⌋ are distinct within each
   unit and each injective over both pieces (b ≥ 10000), any finite forbidden set D loses at most 2#D units, and
   at least 0.015b units have both labels outside D when #D ≤ 3b/10 and b ≥ 4.9·10⁶⁹. Counts, not measure; level
   one only; conjecture 4 open.

## Specific points of the paragraph of 360

- Strict half-unit bounds: `Fits.wide` strict in both spans; `slow_width` margin 7/3750 at b = 10000.
- Containment at endpoint ties: `constant_digit` on half-open spans; `Fits.top` weak; tested at split ties.
- `split_order`: bounds meet at 4b/9 and 8b/27, shared endpoints handled by `ordered`.
- Within-pair gap `gap`: b/8 on S, b(199/200)²/200 on C.
- Labels are the actual floors (Q2). Real scale: local statements at real b ≥ 10000, not only integral b.

## Rule breaches of my own

None. Nothing written under /tmp on this machine; nothing of mine left running on the M4 or here.
