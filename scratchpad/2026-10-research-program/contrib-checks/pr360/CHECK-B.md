# Check B of pull request 360 (`contrib/lumen/first-clean/`, claim 359, namespace `Lumen.FirstClean`)

Referee B. Lean not compiled by me: the six modules (366 lines) were read in full as text. Derivation first
(`B/FIRST.md`, written before the notes' proofs and the modules were read), then my own code on the M4
(`B/units.py`, `B/controls.py`, outputs `B/*.out`). Referee A's files were not read.

## Verdict

**PROVED AS STATED** (the Lean text read line by line, the exact tests, and the compile logs, below): `digits`, `unique_labels`, `loss`, `clean_count`, `allowed`, `split_order`, `slow_width` and the
fourteen auxiliary statements say what the notes and the assignments file say, with the hypotheses they carry.
No error, no gap, no slip; the notes, the Lean text and the assignments file's reading agree (Q7).

The statement that may be recorded: for real b ≥ 10000, on the tagged pool `first b ⊔ second b` of 358 (the fast
grid units with a long portion, one chosen portion each), the floor labels D₂ (of b t²) and D₃ (of b t³) at
the start of the portion satisfy D₃ < D₂ < b, are constant on both half-open spans (each of width > 1/2), and
each is injective on the whole pool across the split; for every finite set D of naturals, at most 2#D units
have a label in D; and for real b ≥ (700·10³²)² = 4.9·10⁶⁹ and #D ≤ 3b/10 at least 0.015b units have both
labels outside D (given `before_exclusions` of 358).

## Sources, hypotheses, scan

Imported and used, as their Lean states them (taken as given): from 358 `Band`, `squares`, `cubes`,
`square_cube`, `cube_square`, `slow` (Band, 0 < b, bu ≤ x, y ≤ bv, x ≤ y ⇒ height y − height x ≤ y − x),
`start`, `units`, `rounded` (Band, 20 ≤ b ⇒ `Inward`), `full_piece` (Band, 0 < b, Inward ⇒ `Piece`),
`height_at`, `successful`, `first`, `second`, `threshold`, `before_exclusions` (threshold ≤ b ⇒
615/1000·b ≤ #first + #second); from 356 `Cell`, `subunit` (Piece, 0 < b, i < n ⇒ Cell at A + i), `model`
(Cell ⇒ Model Y F (F 0) (16/b)), `floors`, `width`, `depth_mem`, `variation`, `Long`, `graph`, `speed`,
`height`, `slope`, `power`, `unit`; from 354 `depth` (d(a) = 3/10(1 + 1/a) + 1/100). Every hypothesis is
discharged in the text: 20 ≤ b and 0 < b from 10000 ≤ b; Band by `squares`/`cubes`; `floors`' r < v from
d ≥ 61/100 (`width`), v ≤ 1 from the witness; `slow` with x = bu (left) or y = bv (right). None is left open.
Scan of the six modules for `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`,
`elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`: no hit. `reproduce.sh`
(read, not run) builds the chain from the pinned commits of 354/356/358, fetches them from the public
repository if absent, writes only to a `mktemp -d` folder, prints statements and axioms and runs `check.py`:
nothing beyond computing. Nothing suspicious found.

## The end statements in ordinary mathematics (from the Lean text)

Pieces: `first b` = `successful (3/2) b (1/4) (4/9)`, `second b` = `successful (2/3) b (8/27) ((199/200)³)`
(358 writes (1/2)², (2/3)² etc.). Unit i of a piece is the fast interval [x, x + 1], x = ⌈bu⌉₊ + i,
i < ⌊bv⌋₊ − ⌈bu⌉₊ (natural subtraction); Y(w) = b(w/b)^q; i is successful iff 356's `Long` holds: some
r ∈ [0, 1] with r = 0 or Y(x + r) ∈ ℤ, r + d(a_r) ≤ 1 (a_r = q((x + r)/b)^(q−1)), and ⌊Y⌋ constant on the
half-open [x + r, x + r + d(a_r)). `offset` = the chosen r (Classical.choose; 0 if not Long), `portion` =
the fast span [x + r, x + r + d(a_r)], `rise` = its image under Y. `sq`, `cb` pick the span of b t², b t³
(fast span on the piece where that power is fast, risen span on the other). `Span` = a pair of reals;
`digit w` = ⌊w.lo⌋₊; `Fits w`: 0 ≤ lo, **lo + 1/2 < hi** (strict), hi ≤ ⌊lo⌋₊ + 1.

- `digits` (10000 ≤ b real, e ∈ pool b): ⌊cb.lo⌋₊ < ⌊sq.lo⌋₊ and (⌊sq.lo⌋₊ : ℝ) < b.
- `unique_labels` (10000 ≤ b): `squareDigit b` and `cubeDigit b` are each injective on `pool b`
  (a label may still occur in the other column at another unit: stated, and true in my data).
- `split_order` (10000 ≤ b, i ∈ first, j ∈ second): both labels of i strictly below those of j.
- `loss` (10000 ≤ b, any D : Finset ℕ): #first + #second ≤ #clean b D + 2#D, in ℕ.
- `allowed` (10000 ≤ b, e ∈ clean b D, x ∈ [sq.lo, sq.hi), y ∈ [cb.lo, cb.hi)): ⌊y⌋₊ < ⌊x⌋₊, ⌊x⌋₊ < b,
  ⌊x⌋₊ ∉ D, ⌊y⌋₊ ∉ D (x, y independent: stronger than "at one point t").
- `clean_count` (threshold ≤ b, (#D : ℝ) ≤ 3b/10): 15/1000·b ≤ #clean b D.
- `slow_width` (Model Y F a (16/b), 10000 ≤ b, r ∈ [0, 1], r + d(F r) ≤ 1): Y r + 1/2 < Y(r + d(F r)).
- Auxiliary: `constant_digit`, `ordered` (Fits s, Fits t, s.hi ≤ t.lo ⇒ digit s < digit t), `gap`
  (Fits s, s.lo + 1 ≤ t.lo ⇒ digit s < digit t; t need not fit), `at_start`, `contained` (Cell, 10000 ≤ b,
  x natural, Long ⇒ `Inside`), `height_mono`, `bounds`, `before`, `left_good`, `right_good`, `good`,
  `separate`, `banned`, `large`. 21 theorems, as the assignments table says.

## Q1. Proved as stated?

Yes for every end statement, by reading each line and by exact tests. Key steps recomputed: (i) `slow_width`:
Y(r + D) − Y(r) ≥ aD − 2ε ≥ a(d(a) − ε) − 2ε ≥ a·d(a) − 3ε with a·d(a) = 31a/100 + 3/10 ≥ 38/75 at a = 2/3, and
3ε = 48/b ≤ 48/10000: 38/75 − 48/10000 = 941/1875 > 1/2 (true from b > 7200 by this route). (ii) `ordered`:
digit s ≤ s.lo < s.hi − 1/2 ≤ t.lo − 1/2 < t.hi − 1 ≤ digit t: the strict width on both spans is what handles
a shared endpoint. (iii) `left_good`: x − height x increasing (slope ≤ 1 on the band, `slow`), so
sq.lo − cb.lo ≥ b/4 − b/8 = b/8; `right_good`: height x − x decreasing, so ≥ b(199/200)²(1 − 199/200) =
39601b/8000000, ≥ 1 iff b ≥ 8000000/39601 = 202.0151. (iv) split: block.hi ≤ 4b/9 = b((8/27))^(2/3) ≤
other.lo (square), other.hi ≤ b(4/9)^(3/2) = 8b/27 ≤ block.lo (cube): real endpoints, no floor or ceiling
enters. (v) `loss`: pool ⊆ clean ∪ X ∪ Y, #X, #Y ≤ #D by injectivity; a plain union bound. (vi) `clean_count`:
615/1000 − 2·3/10 = 3/200 exactly; no slack at #D = 3b/10, none needed (weak signs throughout).
Exact tests (B/large.out, B/mutants.out; decisions at 90 digits, ties below 10⁻⁷⁰ counted: **0 ties**):
b = 10000, 10001, 10017 (27 | b), 10800 (27 | b, 9 | b), 27000, 100000, 216000: every successful unit rebuilt
with every witness; Fits of both spans, D₃ < D₂ < b, labels = ⌊bt²⌋, ⌊bt³⌋ at two interior points of the
portion, strict order of both labels between consecutive successful units over the split, injectivity,
random masks: **no failure**. Pool sizes 6216, 6212, 6290, 6804, 16942, 62573, 135253 (pool/b → 0.626,
358's weight 337879303/540000000 = 0.62570). Smallest slow width − 1/2: 0.00771 (all b); smallest fast
width − 1/2: 0.11 (a = 1); smallest within-pair gap sq.lo − cb.lo − 1 = 0.00495b − 1.

## Q2. The record's object?

Yes. 356's `Long` at a fast unit is the record's long cell (§2.1: the cell of fixed floors, long iff its fast
span ≥ d(a(t_J)), t_J its left endpoint): a cell's left endpoint is a fast or a slow grid point, and its fast
span ≥ d iff [r, r + d) stays in the fast unit and in one slow unit; the slope is read at t_J in both. A unit
holds at most one long cell (a second genuine start r′ > r cannot lie in [r, r + d), so r′ ≥ 0.61 and
r′ + d ≥ 1.22): the "selected portion" is unique, and counting units counts long cells. Measured: no unit
with two witnesses at any tested b. The labels are the actual floors of b t², b t³ at every point t of the
portion (sq.lo = b t₀², cb.lo = b t₀³ on piece 1 by `square_cube`, the reverse on piece 2; Y increasing);
Lean states it through `allowed`, not as a pullback to t (the notes say so). Alphabet: any Finset ℕ (wider).
b is real: for non-integral b the labels are floors, not base-b digits (the notes say "for integral b").

## Q3. Hypotheses, jointly satisfiable, met by the record's parameters?

`digits`, `unique_labels`, `split_order`, `loss`, `allowed`: 10000 ≤ b (real), e in the pool. Satisfiable
(pools of 6216 units at b = 10000). `clean_count`: threshold ≤ b, i.e. b ≥ 4.9·10⁶⁹ exactly
((700·10³²)² = 49·10⁶⁸), and #D ≤ 3b/10: the record's "any alphabet omitting at most 3b/10 letters"
(§2, first paragraph) for large b. `slow_width`: a Model with ε = 16/b and 10000 ≤ b, met by every Cell
(`model`). Nothing else.

## Q4. Constants tested with mutants (at least five; each fails exactly, holds with room, or undecided)

- M1 `Fits.wide` made weak (lo + 1/2 ≤ hi): `ordered` **fails exactly**: [k, k + 1/2], [k + 1/2, k + 1]
  share the floor k (30 instances, k < 30; `B/controls.out`). On the real portions it cannot bite (margins
  0.11 fast, 0.0077 slow): the strict sign is needed by the proof, not by the data.
- M2 `Fits.top` dropped: `constant_digit` **fails exactly**: span [1/5, 13/10], x = 11/10.
- M3 `loss` with 2#D − 1: **fails exactly**: at b = 10000 the digit 2503 is D₂ of one unit and D₃ of another;
  D = {2503} loses 2 units (4303 such digits at b = 10000; also at 27000 and 100000). 2#D is attained.
- M4 `slow_width` with 5000 ≤ b in place of 10000: **fails exactly**. Model: a = 2/3, ε = 16/5000,
  F ≡ a + ε, r = 1/10, Y piecewise linear through (0, 0), (r, ar + ε), (r + D, a(r + D) − ε), (1, a − ε),
  D = d(a + ε): all seven Model fields hold (checked in exact rationals), r + D ≤ 1, and the slow span is
  0.49883 < 1/2. The construction is extremal (aD − 2ε with D ≥ d(a + ε) and a·d(a + ε) increasing in a), so
  the abstract `slow_width` holds exactly for b > b* = 5875.6065 (root of 2ε² + (122/75)ε − 1/225 = 0,
  b* = 16/ε) and fails for 48 ≤ b ≤ b* (this construction needs a + ε ≤ 1; fails at 5000, holds at 5876, 5877). The proof's route needs b > 7200; the statement's 10000 has room.
- M5 labels read at the unit's left end (⌊Y(x)⌋) instead of the portion's start: `unique_labels`
  **fails exactly**: differs on every slow-boundary unit (2290 at b = 10000) and gives 225 (piece 1, D₃)
  and 1141 (piece 2, D₂) collisions at b = 10000 (614/3069 at 27000, 2285/11280 at 100000).
- M6 all local statements with 20 ≤ b in place of 10000 (`digits`, `unique_labels`, Fits of both spans,
  `loss` on masks), on the actual units: **holds with room** on every b from 20 to 1200 (`B/small.out`,
  0 ties). Not decided as a theorem (the proof's estimates need 7200 resp. 202.0151). Whether
  `Good.separated` (sq.lo − cb.lo ≥ 1, stronger than D₃ < D₂) fails below 202 on actual units is not
  decided: `B/gapscan.py` was started and stopped by me unfinished (no waiting for runs); by the bound it
  can only fail for b < 202.0151.
- M7 `clean_count` with 16/1000 (or 20/1000): **not decided** at 4.9·10⁶⁹ (no content in reach). On the
  actual label graph (every vertex of degree ≤ 2), the exact minimum of #clean over #D = ⌊3b/10⌋ is 672,
  1791, 6641, 14298 at b = 10000, 27000, 100000, 216000 (≈ 0.066b): the true count has room at the sizes
  tested, but 358's bound is not in force there.

## Q5. Rules of the claim (quoted in the assignments file), one by one

- "a span without a strict half-unit bound": **met** (not triggered). Both spans carry `Fits.wide`
  lo + 1/2 < hi, the fast one from d ≥ 61/100, the slow one from `slow_width`; measured margins 0.11 and
  0.0077 at every tested b; the weak form fails (M1).
- "endpoint ties": **met**. Spans are half-open in `constant_digit`, `allowed` and in `Long`; `ordered`
  is proved for s.hi ≤ t.lo (shared endpoint allowed) with strict widths; `floors` lets the slow end equal
  the next integer (Fits.top is weak, correct for a half-open span). Tested at b divisible by 9 and 27 and at
  units with Y(x) an integer (2, 1, 5, 10 such units at b = 10000, 10800, 27000, 216000): no failure.
- "order across the split or within-pair gap": **met**. `split_order` through the real endpoints 4b/9 and
  8b/27; `gap`/`Good.separated` from b/8 and 39601b/8000000 ≥ 1. Tested: no failure from b = 10000.
- "loss above 2#D": **met**: `loss` is exactly 2#D; it is attained (M3), so it cannot be tightened.

## Q6. The controls of `check.py` (read, not run), with my own code (`B/controls.py`, `B/controls.out`)

All reproduced number by number: 30 shared endpoint cases pass and 30 weak-width controls fail; the
rational sample at (b, m) = (10800, 180), (14400, 120), (27000, 300), (43200, 360), (64000, 400),
(108000, 600), (216000, 600), (10⁶, 1000) has 11, 15, 15, 23, 27, 15, 40, 209 portions: **355 in all, 95
fast-only, 119 slow-only, 5 at t = 2/3** (141 with both boundaries); labels injective per b; 8 letters
per b (my own random choice, not theirs), 256 masks each: **2048 masks**, loss ≤ 2#D in every one. The
sample is rational t = j/m only; it does not exhaust the units (my full enumeration does, at seven b).

## Q7. Differences from the recorded text (C4.38 §2.1–2.2) and between notes, Lean and assignments

- explicit constant: 0.015b from b ≥ 4.9·10⁶⁹ (record: 0.007b "for large b", from > 0.608b). The Lean
  route is 358's 0.615b (exact integral 0.62570 minus 100/K at K = 10000), not the record's 19/50 bound.
- explicit constant: the half-unit spans and the split order from b ≥ 10000 (record: "for large b").
- narrower: first level only (record §2.1 states uniqueness per power for all levels j ≥ 1).
- wider: any finite set of naturals as D; any real b (labels are digits only for natural b).
- **Notes vs Lean:** no difference found. Every number of the notes checked: a₀d(a₀) = 0.30 + 0.31a₀,
  − 48/b; fast length ≥ 0.61; b/8 (lower band end, x − height x increasing) and b(199/200)²/200 (upper
  band end, height x − x decreasing); G(w)^p = b^p(w/b)^(5−p) for both pieces; (700·10000⁸)² = 4.9·10⁶⁹;
  the control counts (Q6). The notes say
  "each index in pool b selects a portion ... beginning at a genuine grid boundary in at least one
  coordinate"; the Lean `Inside.boundary` says w.lo = x or Y(w.lo) ∈ ℤ: the same. "Strictly above 1/2":
  Lean `Fits.wide` strict: the same.
- **Assignments file vs Lean:** its reading of 360 (labels D₃ < D₂ < b by `digits`; injective across the
  split by `unique_labels`; loss ≤ 2#D by `loss`; #clean ≥ 0.015b for b ≥ 4.9·10⁶⁹, #D ≤ 3b/10 by
  `clean_count`; `Span`, `Fits`, `slow_width`, `split_order`, `gap`) is correct in every item. Namespace
  `Lumen.FirstClean`, six modules, 366 lines, 21 theorems: confirmed (58 + 79 + 58 + 66 + 49 + 56 = 366).

## Q8. What the record may state, and must not state

May state: the sentence under "Verdict" (given a clean compile and given `before_exclusions` of 358 and the
statements of 356 and 354 it uses). Must not state: a count of clean cells below b = 4.9·10⁶⁹; anything at
depth j ≥ 2; the pullback of the portions to intervals of t or their Lebesgue measure; §2.3, §2.4; a
positive start; anything about conjecture 4, which is open.

## Q9. Anything that should stop the recording

Nothing in 360. It stands or falls with 358's `before_exclusions` (checked by other referees now): if that
were withdrawn, `clean_count` alone falls; `digits`, `unique_labels`, `split_order`, `loss`, `allowed`
need from 358 only `successful`, `first`, `second`, `Band`, `squares`, `cubes`, `slow`, `rounded`,
`full_piece`, `height_at`, and from 356 `model`, `subunit`, `floors`, `variation`, `width`.

## Points 1 to 9 of the assignments file

1. **Derive first** (`B/FIRST.md`). My derivation gave the same four statements. Differences: I expected the
   split order through ⌊4b/9⌋ and ⌈8b/27⌉ (ceil/floor bookkeeping); the Lean uses the real endpoints of the
   spans and `ordered`, which is simpler and needs no integrality. I expected the within-pair gap from
   b ≥ 203; Lean's bound gives b ≥ 202.0151 (from 10000 in the statement). I had not expected that the
   witness is unique; it is (Q2), so the choice in `offset` is harmless.
2. **Ordinary mathematics from the Lean text**: section above. Casts: labels are ⌊·⌋₊ (natural floor; all
   arguments are ≥ 0 by `Fits.nonneg`); `units` uses natural subtraction (positive here: ⌊bv⌋₊ > ⌈bu⌉₊
   by 358's `rounded`); `loss` in ℕ, `clean_count` in ℝ with (#D : ℝ) ≤ 3/10·b; `Set.Ico` half-open.
3. **Constants**: threshold = 49·10⁶⁸ = 4.9·10⁶⁹ exactly; 3/200; 941/1875 > 1/2; 38/75; 1/8;
   39601/8000000; 202.0151; 7200; 0.62570 (358). `clean_count` has content only from 4.9·10⁶⁹ (beyond reach);
   the local statements have content from b = 10000 and were tested there.
4. **Tests**: q = 3/2 and q = 2/3 on both pieces; both ends of each piece (first and last units, the split
   at t = 2/3, the last units below t = 199/200 where the within-pair gap is smallest); ties: Y(x) ∈ ℤ,
   27 | b, 9 | b; see Q1, Q4.
5. **Mutants**: Q4 (seven).
6. **check.py**: Q6.
7. **Against C4.38 §2**: formalised: §2.1 "its span in each power, in grid units, exceeds 1/2 ... two long
   cells cannot use the same whole grid index of either power, even across the split" (level 1 only);
   §2.2 "At most 2(3b/10) are lost to the forbidden set by uniqueness per power. A same-pair repeat is
   impossible for large b because t² − t³ is bounded below by a positive constant on I. This leaves at least
   0.007b long clean cells" (as 0.015b from 4.9·10⁶⁹, on 358's count). Objects: d(a), the slope at the
   portion's start, the split at 2/3, fast = t² on the left and t³ on the right, the alphabet as a Finset:
   as the record. Not delivered: levels j ≥ 2, the lengths b^(−j)/6 of the cells in t, §2.3, §2.4, the
   exceptional parents, the induction; the count before exclusions is 358's.
8. **Claim rules**: Q5 (all met).
9. **Record**: Q8.

## Specific points of the paragraph on 360

- Strict half-unit bounds of the spans (`Span`, `Fits`, `slow_width`): strict, proved; sharp threshold of
  the abstract `slow_width` is b* = 5875.606... (Q4, M4); 10000 has room.
- Containment at endpoint ties: half-open throughout; `Fits.top` weak as it must be; tested.
- Order across the split (`split_order`): both labels, proved through 4b/9 and 8b/27; tested.
- Within-pair gap (`gap`): from b/8 (left) and 39601b/8000000 (right); tested from b = 10000; D₃ < D₂ itself holds on actual units from b = 20 to 1200 (M6).
- The labels are the actual floors ⌊bt²⌋, ⌊bt³⌋ of points t of the unit: yes, at every point of the
  portion (Q2), tested at two interior points of every portion.
- The real scale of the local statements: b real ≥ 10000; b ≥ 4.9·10⁶⁹ for the count only.

## The compile

`contrib-checks/compile-2027-01-02/REPORT.md` did not exist when my verdicts were written (06:09 UTC) nor at
06:12 UTC (`date -u`), but its logs did at 06:12: the six FC modules compiled with warnings as errors, rc 0
each; `logs/Check360.log` rc 0 prints all 21 theorems and every definition above, each exactly as I read it
(hypotheses, strict and weak signs, ⌊·⌋₊, `Set.Ico`, (#D : ℝ) ≤ 3/10·b, 15/1000·b), and 21 axiom lines, all
[propext, Classical.choice, Quot.sound]. No difference from my reading. The report itself not compared.

## What I could not check, and rule breaches

Not checked: the compile (not mine); the statements of 358, 356, 354 beyond their Lean text (taken as given);
`clean_count` at a size where it has content (4.9·10⁶⁹). Rule breaches: on the shared reading machine I twice started `python3`
for an empty or one-line command without reading the load first (both ended at once; no computation). On the M4 the busy count was read before each start
(1, 3, 3, 4), but for the first four starts in the same call as the start, not in a call of its own; at the
fourth (06:08 UTC) it was 5: that run was
stopped at once by its recorded PIDs, its output deleted, and started again only after a count of 4 in a
call of its own.
