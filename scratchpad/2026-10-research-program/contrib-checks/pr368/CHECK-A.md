# Pull request 368 (`contrib/lumen/child-match/`, claim 367): report of referee A

**Verdict: PROVED AS STATED**, taking as given the imported statements of 360, 364 and 366 named below, exactly
as their Lean sources state them. All seventeen statements of `Lumen.ChildMatch` (`CMTurn`, `CMCover`,
`CMLabel`, `CMCount`, `CMJoint`, 250 lines) follow, line by line, from the imported ones; no gap, no slip.
Lean not compiled by me. The compile agent's logs (`contrib-checks/compile-2027-01-02/logs/Check368.log`,
`CM*.log`; its REPORT.md did not exist yet at 06:11 UTC) print the statements exactly as I read them, exit 0
for all five modules, axioms `propext`, `Classical.choice`, `Quot.sound` only.

**What may be recorded.** For q in {3/2, 2/3}, qp = 1, m = bB >= 10000, natural P, Q, u, v with v <= b, the
fast cut [u, v) of the fast row P "covered" (Row q P B b; 2/3 <= G' <= 1 on every closed unit
[bP+r, bP+r+1], r in [u, v); bQ <= G(bP+r) and G(bP+r+1) <= bQ+b, G(x) = m(x/m)^q): the slow labels of the
kept fast indices (366's `kept`: r not in D and 356's `Long`) are the actual floors minus bQ, lie in [0, b),
strictly increase, and every rejected index (slow label in D) is charged injectively to a slow unit counted
by 364's `bad p Q B b D 0 b` over the **whole** slow row; so #both >= #kept - #bad (`count`). With 366's
`joint` (T >= 60000, (32T^4)^5 <= b, #D <= 3b/10, both rows in range): one pair of exceptional row-offset
sets E, F, 2T^2(#E + #F) <= B, fixed before the cut and the slope, outside which every covered cut with a
common reference point z (z in [P/B, (P+1)/B], z^q in [Q/B, (Q+1)/B], a = qz^(q-1) in [2/3, 1],
v - u >= b d(a) - 2) has #both >= 0.006b (`matched`). `matched` is a statement only for b >= 1.2268e103.

## Imported statements used (taken as given)

- 360 (`FCSpan`, `FCUnit`, `FCBand`): `Span`, `digit` (= Nat floor of lo), `Fits` (0 <= lo, lo + 1/2 < hi
  strictly, hi <= digit + 1), `constant_digit`, `ordered` (Fits s, Fits t, s.hi <= t.lo => digit s < digit t),
  `portion`, `rise`, `Inside` (fast, slow Fits; x <= lo; hi <= x + 1; size hi = lo + depth(slope q (lo/m))),
  `contained` (Cell q m x, 10000 <= m, x natural, Long => Inside q m x (portion q m x)), `height_mono`.
  Hypotheses discharged: Cell by `cell` (from Row q P and Block), 10000 <= m by Cover.size, x = bP + r by
  `index_cast`, Long from membership in `kept`; height_mono needs power q (Row), 0 < m, 0 <= x.
- 364 (`SCSlope`, `SCFit`, `SCMask`): `Row` (power q, 0 < b <= B, B/8 <= A, A + 1 <= B), `segment`, `origin`
  (bA + r), `within`, `sample_mem` (r < b), `Supports` (exists s in [0,1], t in [s,1]: Y t <= floor(Y s) + 1
  and depth(1/H s) <= Y t - Y s), `bad p Q B b D l r` (r' in [l, r), r' in D, Supports of the inverse graph on
  the full slow unit bQ + r').
- 366 (`FAFreeze`, `FAAllowed`, `FAPair`): `Block` (speed in [2/3, 1] on [0,1] for each unit of [u, v)),
  `kept`, `joint` (printed in `Check366.log`; in `matched` all of its hypotheses are supplied: both Rows, the
  two lengths, T, b, #D; then u <= v, v <= b (Cover.last), Block (Cover.slopes), l = 0, r = b, z, y = z^q,
  slope q z = a, slope p (z^q) = 1/a (derived by `reciprocal`, z > 0 by `within` and `ParentPhases.pos`),
  the length). Nothing of 366 is assumed beyond its statement.
- 356 (`CUModel`, `CUPowers`, `CUUnit`): `Long` (unchanged), `Cell`, `height`, `slope`, `graph`, `speed`;
  354: `Lumen.Moving.depth` d(a) = (3/10)(1 + 1/a) + 1/100 (= 0.31 + 0.30/a of the notes).
- No imported statement was found false or empty as stated (joint has content from b >= 1.2268e103).

## Question 1. Proved as stated?

Yes, each of the seventeen, by reading every line. Decisive steps, each checked:
`turn`: m((m(x/m)^q)/m)^p = m(x/m)^(qp) = x for x >= 0, m > 0 (rpow_mul needs the base >= 0: given).
`reciprocal`: slope p (x^q) = p x^(1-q), slope q x = q x^(q-1), product pq = 1, x > 0. `supports`: with
k = floor G(w.lo), s = G(w.lo) - k in [0, 1) (Nat.floor_le, 0 <= G(w.lo)), t = G(w.hi) - k <= 1 (slow Fits
top), s <= t (slow width); graph p m k s = w.lo, graph p m k t = w.hi (by `turn`, w.lo > 0, w.hi >= 0);
1/speed p m k s = slope q (w.lo/m) (`reciprocal`); the two Supports inequalities are fast Fits top and
Inside.size (equality). `cell`: (bP+r)/(bB) >= 1/8 and (bP+r+1)/(bB) <= 1 from `sample_mem` at t = 0, 1
with r < v <= b. `in_slow`: Cover.low/high at the unit ends and monotonicity with x <= w.lo, w.hi <= x + 1.
`label_spec`: bQ <= floor(slow.lo) (Nat.le_floor) and floor(slow.lo) < bQ + b since slow.lo < slow.hi - 1/2
< bQ + b; so the natural subtraction is exact (omega). `ordered_labels`: i < j gives w_i.hi <= bP+i+1 <=
bP+j <= w_j.lo, then height_mono and 360's `ordered` (strict because of the strict half width).
`charge`: card_le_card_of_injOn with the map `label`, into bad: label < b, label in D, `witness`.
`count`: partition of kept into rejected and both, then omega and the cast. `floors`: constant_digit on the
half-open fast and slow spans, digit_eq, label_spec, r < v <= b. `matched`: as listed above, then
`.trans (count c hp D)`.

## Question 2. Is the object the record's object?

Yes for what it treats. The selected portion is a long cell's initial segment of fast length exactly
d(G'(x_i)) starting at the fast unit's left end or at a slow integer crossing (356's `Long`); since d > 1/2
a fast unit holds at most one long cell, and the admissible offset is unique (my runs: `multi = 0` in every
one of 81,504 kept units), so the `Classical.choose` of 360 makes no difference. a = S'/F' is G' at the
portion start (the record's "a(t_J) at the left endpoint"). The slow count is over full slow units of the
row (record: over the parent's slow span; the full row contains it, so the charge is wider and costs
nothing on the paper side because 366's bound is stated for every [l, r) within [0, b)).

## Question 3. Hypotheses, as Lean prints them; can they hold; does the record's choice meet them?

`Cover q B b P Q u v`: Row q P B b; 10000 <= bB; v <= b; Block q P B b u v; for r in [u, v):
bQ <= G(bP + r) and G(bP + r + 1) <= bQ + b. `charge`, `count`: Cover and qp = 1 (no power hypothesis on p
is needed there). `matched`: qp = 1; Row q P B b; P + n <= B; Row p Q B b; Q + N <= B; 60000 <= T;
(32T^4)^5 <= b (in N); #D <= (3/10)b; then for j in range n \ E, k in range N \ F, u <= v, Cover for
(P + j, Q + k), z in segment(P + j), z^q in segment(Q + k), a in [2/3, 1], slope q z = a,
b d(a) - 2 <= v - u. They hold together: my exact runs find covered rows for both pieces at every (b, B)
tried (e.g. 96 and 268 rows at b = B = 216); for `matched` the reference point exists for
q = 3/2 with z in [1/4, 4/9] and q = 2/3 with z in [8/27, 1] (Row p Q needs z^q >= 1/8). The record meets
them in writing only through §2.4 "in a long parent": the covered cut of length b d(a) - 2 and the common
reference are what claim 371 (pull request 372) is to supply; here they are hypotheses.

## Question 4. Constants re-derived

10000 <= m: used only by 360 (`slow_width`): min a d(a) over [2/3, 1] = 38/75 = 1/2 + 1/150 (exact), drift
16/m <= 0.0016. Measured min (slow width - 1/2) over all kept units: 0.0066667 (q = 2/3) to 0.0067515
(q = 3/2), i.e. the slack 1/150 is what is used. d(2/3) = 19/25 (the notes' "upper bound on the required
fast length"), d(1) = 61/100. (32 * 60000^4)^5 = 12268031975831920390963200000...0 (104 digits,
1.2268e103); 2T^2 = 7.2e9 at T = 60000; 0.006b >= 7.36e100 at that b. 0.006 is 366's; record p_a/100 >=
(2/5 + 19/75)/100 = 49/7500 > 0.006 (consistent).

## Question 5. Rules of claim 367

1. Strict half widths: **met** (360's Fits.wide is strict and is what makes `ordered` strict; the weak
   version fails exactly: s = [0, 1/2], t = [1/2, 1] both fit weakly with s.hi <= t.lo, digit s = digit t).
2. Inversion of a power or of the local slope: **met** (`turn` at x >= 0, `reciprocal` at x > 0; applied at
   w.lo > 0 from Cell.low, w.hi >= 0; 400 random points at 90 digits: deviation <= 7e-86).
3. Half-open floor containment or offset integrality: **met** (`floors` on Ico spans; Fits.top allows the
   tie hi = digit + 1; origins P, Q natural, `index_cast` exact).
4. Multiplicity: **met** (labels injective on kept; `card_le_card_of_injOn`; my runs: no duplicate label).
5. A clipped slow unit failing the support test: **met** (Supports is a property of the full slow unit; the
   witness s, t lies in it whether or not the unit leaves the image of the cut; my independent Supports test
   passes on every label of every kept index, clipped ones included).

## Question 6. Controls of `check.py` (read, not run; own code `A/ctl368.py`, output `A/ctl.out`)

All reproduced exactly with the same sampling rule decided with integers: 4,938 witnesses on the
square-fast piece (3,093 first + 1,845 later of 9,072 units), 18,781 on the cube-fast piece (12,638 +
6,143 of 32,135 units), 18 integral slow starts (6 + 12), 1,680 row-mask combinations (375 + 1,305),
8,758 rejected occurrences (1,753 + 7,005), no duplicate charge, 69 and 241 missed by inward restriction.
The control samples a sufficient subset (room 19/25), not the exact `Long`; my `A/a368.py` decides `Long`
exactly instead (below).

## Question 7. Differences from the recorded text

- **Narrower**: only a covered cut of complete fast units whose image lies in one slow parent row; the cut's
  construction from a long parent, the common reference point, and the length b d(a) - 2 are hypotheses.
- **Explicit constant**: 0.006b in place of the record's b p_a/100 + o(b); threshold b >= 1.2268e103.
- **Wider** (harmless): the slow-side charge uses the whole slow row [0, b) instead of the parent's slow
  span; the record's "at most two partial units at the parent ends cost O(1)" is avoided on the slow side.
- **Narrower** in form: `floors` gives the fast floor on the fast span and the slow floor on the slow span
  separately (that G maps one into the other is monotonicity, not stated); stated for i in `both` only.
- Not an error anywhere.

## Question 8. What the record may state, and must not

May: the statement in the verdict section. Must not: that this rules out agreement of the two digits,
repeats of earlier digits (record's 4j), within-pair repeats (claim 369), the construction of covered cuts
(claim 371), the count of exceptional parents over the tree, §2.4's induction, or any measure statement;
nor any content below b = 1.2268e103 for `matched`. Conjecture 4 is open.

## Question 9. Anything that should stop the recording

Nothing in 368 itself. It stands only if 360, 364, 366 stand (its `matched` is `joint` of 366 plus `count`).

## Point 1. Derive first (`A/FIRST.md`)

My derivation (a) to (d) coincides with the Lean route: labels from floors, injectivity from strict slow
widths and disjoint fast units, the charge into the slow supporting count, subtraction via `joint`. Mine
expected the charge over the image of the cut; the contribution's full row is better (see point 5, M3).

## Point 2. End statements in ordinary mathematics (from the Lean text; notes' wording beside)

- `label_spec`: i in kept(P; D; [u, v)) => floor(G(x_i)) = bQ + s_i and s_i < b, s_i = floor(G(x_i)) - bQ
  in natural subtraction (exact); notes "0 <= s_i < b": same.
- `ordered_labels`: i < j both kept => s_i < s_j; `injective`: the same as InjOn on kept. Same.
- `floors`: i in both, x in [x_i, y_i), y in [G(x_i), G(y_i)) => floor x = bP + i, floor y = bQ + s_i,
  i < b, s_i < b, i, s_i not in D. Notes "throughout the selected spans": see Q7.
- `charge`: #rejected <= #bad(p, Q, B, b, D, 0, b) (natural numbers); `count`: #kept - #bad <= #both in the
  reals (no natural subtraction). Notes: same.
- `matched`: as in the verdict section; E subset of {0..n-1}, F of {0..N-1}; the segments closed;
  slope q z = a exact; d(a) = 0.31 + 0.3/a; the length inequality weak. Notes and the coordinator's reading:
  same, including "sum of cardinalities" and b <= B (inside Row).

## Point 3. Constants and thresholds

See Q4. Inner statements: from bB >= 10000, any b >= 1. `count` says more than the trivial bound whenever
#kept > #bad. `matched`: only for b >= 1.2268e103 (no content at a reachable size); its inner statements
are tested below at bB from 10000 to 46656.

## Point 4. Own tests (`A/a368.py`, outputs `A/grid.out`, `A/misc.out`)

Both pieces, (b, B) = (216, 216), (100, 100), (64, 256), (40, 1000), (25, 400) (m = 46656 down to the
boundary 10000), every fast parent with Row q P, every slow parent Q met, the maximal covered cut (so
every sub-cut too); `Long` decided with every candidate offset (r = 0, each slow crossing), comparisons of
G with rationals exact in integers, slope-dependent ones at 90 digits (smallest margin 2.7e-7, none
undecided); masks: empty, {0}, low quarter, multiples of 4, all, top 3/10, three random 3/10 sets.
Totals: 3,300 covered rows, 115,474 fast units, 81,504 kept. Zero failures of: label in [0, b), strict
order, Inside (strict slow width), independent Supports of every label, injective charge into bad,
#kept - #bad <= #both (29,700 row-mask checks). Ties G(k) integral are decided exactly (r = 0 start).

## Point 5. Changes that must fail

- M1 weak half width: fails exactly in the abstract (instance in Q5); holds with room 1/150 - 16/m on the
  real geometry (min measured 0.0066667 > 0).
- M2 drop Cover.low: fails exactly: q = 3/2, b = B = 216, P = 42, Q = 19, kept fast i = 146, 147 with slow
  digits 4097, 4098 < bQ = 4104: natural-subtraction labels 0, 0 collide (injectivity and `charge` lost).
- M3 charge only slow units wholly inside the image of the cut: fails exactly: #rejected > #inner in 70 of
  864 row-mask checks (q = 3/2) and 202 of 2,412 (q = 2/3) at b = B = 216; 145 and 441 rejected indices
  land on clipped units.
- M4 0.006 tightened in `matched`: not decided (no content at reachable sizes; it is 366's constant).

## Point 6. Controls: see Q6.

## Point 7. Against C4.38 §2, sentence by sentence

§2.1 "two long cells cannot use the same whole grid index of either power": the slow half of it, inside one
covered cut (`ordered_labels`; spans > 1/2 from 360). §2.4 "Counting instead from the slow side, at most
(3b/10)p_a/a + o(b) have a forbidden slow digit": the reduction of that count to the slow supporting count
(`charge`); the bound itself is 364/366's. "In both counts the at most two partial units ... O(1)": slow
side replaced by the full row. "Subtraction leaves at least b p_a/100 + o(b)": `matched` with 0.006b,
conditional on the cut and the reference point. Objects: d(a), a at the portion start, orders fast/slow
(q = 3/2 left, 2/3 right), alphabet any D with #D <= 3b/10: as the record. Not delivered: 4j reuse,
within-pair repeats, cut construction, exceptional counts over the tree, §2.4's induction, §2.2 to depth T,
the measure statement; the notes say the same (their lines 57 to 61).

## Point 8. Rules of the claim: see Q5 (all five met).

## Point 9. What the record may state (at most ten lines)

Pull request 368 (claim 367), Lean, refereed: on a covered fast cut (fast units inside one slow parent row,
slopes in [2/3, 1], bB >= 10000) the kept fast children's slow labels are the actual floors, lie in [0, b)
and strictly increase, and #both >= #kept - #bad over the full slow row (`count`); with 366's `joint`, for
T >= 60000, b >= (32T^4)^5 (about 1.2e103), #D <= 3b/10, one pair of exceptional row sets with
2T^2(#E + #F) <= B, every other covered cut with a common reference point and v - u >= b d(a) - 2 has
#both >= 0.006b (`matched`). Conditional on 360, 364, 366. Not: cut construction, repeats, induction,
measure. Conjecture 4 is open.

## What I could not check; rule breaches

Not checked: the proofs of 360, 364, 366 (taken as given); Lean not compiled by me. `FIRST.md` was written
after a first read of the notes and the Lean statements, not before (its header says so). Runs on the M4:
three, the longest 94 s, at nice 19 after a busy count of 3 or 4 (one start deferred at 5). Nothing of mine
is left running on the shared reading machine or on the M4.
