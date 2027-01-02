# Check B of pull request 368 (`contrib/lumen/child-match/`, claim 367, namespace `Lumen.ChildMatch`)

**Verdict: PROVED AS STATED** (all 17 theorems of `CMTurn`, `CMCover`, `CMLabel`, `CMCount`, `CMJoint`; read line
by line as text, Lean not compiled by me), taking as given the statements of 366, 364, 360 and 356/354 named below.
No error, no gap, no counterexample. Every inner statement holds on 1,830 exact instances with my own code; nine of
the eleven changes I made fail on data or on exact spans; the two that cannot fail are reported as room.

**Recordable statement.** For q ∈ {3/2, 2/3}, qp = 1, m = bB, on a cut [u, v) of fast child indices of the fast
parent P that satisfies `Cover q B b P Q u v` (Row q P B b, 10000 ≤ bB, v ≤ b, slope in [2/3, 1] on every closed
child unit, bQ ≤ G(bP + r) and G(bP + r + 1) ≤ bQ + b for r ∈ [u, v), G(x) = m(x/m)^q): the slow label
s_r = ⌊G(x_r)⌋ − bQ of each kept child (x_r the left end of 360's selected portion) lies in [0, b), is strictly
increasing in r, the floors are bP + r and bQ + s_r on the whole half-open portions, the slow unit bQ + s_r
satisfies 364's `Supports` on the full unit, and #both ≥ #kept − #bad(p, Q, B, b, D, 0, b) for every D
(`charge`, `count`). `matched`: for T ≥ 60000, (32T⁴)⁵ ≤ b, #D ≤ 3b/10, two rows as in 366's `joint`, there are
E ⊆ [0, n), F ⊆ [0, N) with 2T²(#E + #F) ≤ B such that for j ∉ E, k ∉ F, every covered cut u ≤ v of (P + j,
Q + k), every z ∈ [(P+j)/B, (P+j+1)/B] with z^q ∈ [(Q+k)/B, (Q+k+1)/B] and a = q z^(q−1) ∈ [2/3, 1], and
v − u ≥ b·d(a) − 2: #both ≥ 0.006b. **No content below b ≈ 1.2268·10^103.** Not the same-pair repeat, not the
reuse of earlier digits, not the construction of the cut, not §2.4's induction; conjecture 4 stays open.

**Gaps:** none. **Slips** (wording only, not errors): (i) the assignments file reads `Cover` as "the fast units stay
inside the slow parent cell": Lean says the slow heights of the child units stay inside the slow parent UNIT Q at
scale B (at scale bB: in [bQ, bQ + b]); (ii) `matched` has no Block or cut hypothesis of its own: both come from
`Cover` (`c.slopes`, `c.last`).

Files in `B/`: `FIRST.md` (written before any proof was read), `objects.py`/`.out` (the Lean objects rebuilt and
all inner statements tested), `mutants.py`/`.out`, `ctrl.py`/`.out` (the notes' controls), `gridcheck.py`/`.out`
(cross-check of my `Supports` decision), `reference.py`/`.out` (the per-cut hypotheses of `matched` together),
`consts.py`/`.out` (constants, exact). Runs on the M4, nice 19, standard library, each under ten minutes.

## Imported statements relied on (taken as given, as their Lean sources state them)

- 366: `joint` (FAPair), `kept` (FAAllowed), `Block`, `InBand` (FAFreeze). `matched` discharges every hypothesis of
  `joint`: D; `Row q P B b`, P + n ≤ B, `Row p Q B b`, Q + N ≤ B, T ≥ 60000, (32T⁴)⁵ ≤ b, #D ≤ 3b/10 (its own);
  per cut: u ≤ v (own), v ≤ b (`Cover.last`), `Block q (P+j) B b u v` (`Cover.slopes`), l = 0 ≤ r = b ≤ b,
  z ∈ segment(P + j), y := z^q ∈ segment(Q + k) (own), a ∈ [2/3, 1], slope q z = a (own), slope p (z^q) = 1/a
  (derived by `reciprocal` with z > 0 from C4.107's `pos` via 364's `within`), b·depth a − 2 ≤ v − u (own).
- 364: `Supports` (SCFit), `bad` (SCMask), `Row`, `segment`, `origin`, `within`, `sample_mem` (SCSlope).
- 360: `Span`, `Fits`, `digit`, `portion`, `rise`, `Inside`, `contained` (hypotheses: `Cell q (bB) x`, 10000 ≤ bB,
  x = ↑n, Long: met by `cell`, `Cover.size`, `index_cast`, membership in `kept`), `constant_digit`, `ordered`,
  `height_mono` (power q, 0 < bB, 0 ≤ x ≤ y: met).
- 356/354: `Cell`, `Long`, `graph`, `speed`, `height`, `slope`, `power`, `unit`, `start_mem`, `end_mem`; `depth`.
- Section "imported statement false or empty": none found. `joint`'s hypotheses are jointly satisfiable (only at
  b ≥ 1.2·10^103); the non-size hypotheses of `matched` hold together on 107 cuts (`reference.out`).

## Q1. Is each end statement proved as stated?

Yes, all 17. By reading: `turn` (m(x/m)^q then p: ((x/m)^q)^p = x/m needs x ≥ 0, m > 0, qp = 1: all assumed);
`reciprocal` (1/(p·x^(q(p−1))) = x^(q−1)/p = q·x^(q−1): needs x > 0 and p ≠ 0, which qp = 1 gives); `supports`
(s = slow.lo − k ∈ [0, 1], t = slow.hi − k ≤ 1 by slow `Fits.top`, Y s = w.lo and Y t = w.hi by `turn`,
Y t ≤ ⌊Y s⌋ + 1 is fast `Fits.top`, Y t − Y s = depth(slope q (w.lo/m)) = depth(1/H s) by `Inside.size` and
`reciprocal`); `label_spec` (bQ ≤ slow.lo gives bQ ≤ digit; slow.lo < slow.hi − 1/2 ≤ bQ + b − 1/2 gives digit <
bQ + b: the natural subtraction is exact); `ordered_labels` (fast_i.hi ≤ bP + i + 1 ≤ bP + j ≤ fast_j.lo, then
`height_mono` and `ordered`); `charge` (image in Ico 0 b ∩ D ∩ Supports by `label_spec`, `witness`; injective);
`count` (partition of kept, then cast); `floors` (`constant_digit` on both Fits spans); `matched` (`joint` then
`count`). By test: 1,830 instances, 41,525 kept-child occurrences, 10,074 rejected, 0 failures (`objects.out`);
all decisions at integer thresholds exact, the others at 90 digits, smallest margin 3.4·10⁻⁵ (no tie within 10⁻⁶⁰).

## Q2. Is the object the record's object?

The record (C4.38 §2.4) counts long children of a long parent with both digits allowed. Lean's child = fast unit
bP + r with 356's `Long` (witness at a cell's left end: r0 = 0 or a slow crossing, fast length d(slope at r0)):
the record's long cell (fast span ≥ d(a(t_J)), t_J its left endpoint). Fast digit = r (the last base-b digit of
bP + r, r < b), slow digit = label (last digit of bQ + label, label < b). The witness is `Classical.choose`, but I
found at most one witness per unit in every case (no multi-witness unit; two would need 2d ≤ 1, false since
d ≥ 0.61): the choice is immaterial. Same object, with the slope reference at a point z instead of the parent's
left end (narrower only in wording: z at the portion start is admissible).

## Q3. Hypotheses as Lean prints them; can they hold together; does the record meet them?

As printed in `compile-2027-01-02/logs/Check368.log` (the compile report itself did not yet exist when my verdicts
were written; its log prints exactly the statements I read, exit 0, axioms `propext`, `Classical.choice`,
`Quot.sound` for all 17). `Cover`: six fields as in the recordable statement. `matched`: qp = 1, the two Rows, the
two length bounds, T ≥ 60000, (32T⁴)⁵ ≤ b, #D ≤ 3b/10, then per cut u ≤ v, Cover, z, z^q, a, slope q z = a, the
length. Together: yes (`reference.out`: with z at the portion start of a long parent and inward-rounded cuts,
all per-cut hypotheses held on 107 of 107 cuts at (b, B) = (100, 1000), (40, 2000), (216, 216)). The record's
parameters meet them for large b in writing: §2.4 "in a long parent take a at its left endpoint", §2.1 "a parent
can use the slope at any point of the parent", "the at most two partial units at the parent ends cost only O(1)"
(the −2). The cut's construction is not here (claim 371/372).

## Q4. Constants, mutants

Exact (`consts.out`): p_a = 2/5 + 19a/50 ≥ 49/75 at a = 2/3; the record's b·p_a/100 ≥ 49b/7500 = 0.006533b; after
the two 12b/T errors at T = 60000: 23b/3750 = 0.006133b; 366's constants lose 2·rate + 64 + 128/5 ≤ 458/5, so
0.006b follows from b ≥ 687,000 (far below the threshold). Slow half width a·d(a) − 1/2 = 1/150 at a = 2/3 (the
data minimum 6.6668·10⁻³ agrees); fast d(a) − 1/2 ≥ 11/100. Mutants: section "Changes that must fail".

## Q5. Rules of the claim — see "Claim rules" below.

## Q6. The controls of `check.py` (read, not run)

Rebuilt from the notes' description with my own exact method (integer roots for floors, rational powers for every
comparison; `ctrl.out`): square-fast 3,093 first + 1,845 later = **4,938**; cube-fast 12,638 + 6,143 = **18,781**;
integral slow starts 6 + 12 = **18**; rows 75 + 261, masks **1,680**; rejected 1,753 + 7,005 = **8,758**; no
duplicate charge; whole-slow-unit restriction misses **69** and **241**. Every number agrees. Note: this sample
uses a sufficient condition (19/25 room), not 356's `Long`; my `objects.py` tests the Lean predicate itself.

## Q7. Differences from the recorded text

- explicit constant: 0.006b for the record's b·p_a/100 + o(b); 12b/T for o(b); exceptional parents 2T²(#E + #F)
  ≤ B for o(b^j).
- narrower: only b ≥ (32T⁴)⁵, T ≥ 60000; only covered cuts (the cut inside one slow parent unit); D fixed before
  the exceptional sets (as the record allows: "exceptional parents allowed to depend on" the weights).
- wider: none found. error: none.

## Q8. What the record may state / must not

May: "in Lean (given 366, 364, 360 as stated), the slow-side charge of §2.4: on a covered fast cut every kept child
with forbidden slow digit is charged injectively to a supporting forbidden unit of the whole slow row, with labels
the actual floors, and #both ≥ 0.006b outside exceptional sets with 2T²(#E + #F) ≤ B, for b ≥ (32T⁴)⁵, T ≥ 60000".
Must not: that §2.4 or the uniform start is in Lean, that repeats are handled, or anything about conjecture 4.

## Q9. Anything that should stop the recording?

No. It rests on 366, 364, 360 (unrecorded, refereed in parallel): recording must wait for them.

## Point 1. Derive first

`FIRST.md`: my derivation gives #both ≥ #kept − #(slow forbidden, supporting) ≥ b·p_a(d(a) − 3/10(1 + 1/a))
− errors = b·p_a/100 − errors, p_a ≥ 49/75, margin ≈ 1.3·10⁻⁴·b over 0.006b. The Lean route is the same. My
expected weak points (inversion at scale bB, the depth of `Supports` at the inverted slope, natural subtraction in
the label, the common reference) are all handled correctly (Q1).

## Point 2. End statements in ordinary mathematics

`kept`: r ∈ [u, v) half-open, r ∉ D, Long. `bad … 0 b`: s ∈ [0, b) half-open. `Supports`: s ∈ [0, 1], t ∈ [s, 1]
closed, Y t ≤ ⌊Y s⌋ + 1 weak. `Fits`: lo + 1/2 < hi strict, hi ≤ digit + 1 weak. `floors`: x, y in half-open spans,
⌊·⌋₊ natural floor. `label`: natural subtraction, exact by `label_spec`. `count`: real casts, subtraction in ℝ.
`matched`: P + j and Q + k added in ℕ, then cast (the proof rewrites `Nat.cast_add`); segments closed; a in closed
[2/3, 1]. Same as the notes' wording (NOTES lines 13 to 55) except the "cell"/"unit" slip above.

## Point 3. Constants and thresholds

`matched` holds from b ≥ (32·60000⁴)⁵ = 12268031975831920390963200000…0 (104 digits, ≈ 1.2268·10^103) and there
says more than the trivial bound 0 (any b where its hypotheses hold). No content at reachable size; all inner
statements (`turn` … `floors`) have no size condition beyond bB ≥ 10000 and were tested at b ∈ {10, 40, 50, 100,
216}, B up to 2000.

## Point 4. Tests

Both q, six (b, B) pairs, maximal and clipped sub-cuts, six masks (empty, random, the labels, every third, low,
high, each of size ⌊3b/10⌋): `objects.out`. Ties: no realized tie (portion end at a slow integer, r + d = 1) in the
data; the abstract tie (hi = digit + 1) is allowed by the definitions and the proofs use only weak signs there.
`Supports` decision checked against a 400-point grid on 360 units: decisions agree, grid never better.

## Point 5. Changes that must fail (`mutants.out`; counts = cuts failing / cuts holding)

1. `Cover` without `low` (Q + 1): fails 71/0 (labels truncate to 0, injectivity and `label_spec` fail).
2. `Cover` without `high` (Q − 1): fails 71/0 (labels ≥ b; 30 rejected, 0 bad: `charge` fails).
3. `Supports` on graph q (power not inverted): fails 68/3 (e.g. 17 of 36 labels unsupported).
4. `Supports` at scale B instead of bB: fails 71/0.
5. `count` with all long children in place of `kept`: fails 59/12 (e.g. 36 long, 28 bad, 6 both).
6. `bad` only on slow units wholly inside the cut's image: `charge` fails 56/15 (the notes' control, reproduced).
7. `Supports` tested on the slow unit clipped to the cut's image: **room** 0/140 (cannot fail: the witness portion
   lies in the fast unit of the child, hence inside the cut).
8. weak half width in `Fits`: `ordered` fails exactly on [0, 1/2], [1/2, 1] (abstract spans).
9. closed floor containment: fails exactly on [3/10, 1] (abstract span, digit 0, ⌊1⌋ = 1).
10. required length depth(1/H) + 1/100: fails 46/25 (the charge is tight on some units).
11. depth(H) in place of depth(1/H): **room** 0/71 (a weaker requirement, since depth decreases).
Constant 0.006 raised: not decided (no reachable size).

## Point 6. Controls of `check.py`: all reproduced (Q6).

## Point 7. Against C4.38 §2

Formalises §2.4 first paragraph, the sentences "Counting instead from the slow side, at most (3b/10)p_a/a + o(b)
have a forbidden slow digit" (as an injection into 364's count) and "Subtraction leaves at least … ≥ b p_a/100 +
o(b)" (as 0.006b), and of §2.1 "two long cells cannot use the same whole grid index of either power" for children
of one cut in the slow coordinate, with "Use floors at boundaries". Objects: d(a) = 0.31 + 0.3/a and p_a as
recorded; slope range [2/3, 1] on both pieces; fast = t² (q = 3/2), t³ (q = 2/3); alphabet any D with #D ≤ 3b/10.
Not delivered (notes lines 57 to 61 and my reading): same-pair repeats, reuse of earlier digits (4j), the
construction of covered cuts from parents, the count of exceptional parents through the depth, the measure
statement, the strip near t = 2/3 (claim 373); the §2.2 first level is elsewhere (360).

## Point 8. Claim rules (issue 367)

- strict half widths: **met** (360's `Fits.wide` strict; used by `label_spec` and `ordered`; mutant 8 fails).
- inversion of a power or of the local slope: **met** (`turn`, `reciprocal`; mutants 3, 4 fail; 11 room).
- half-open floor containment or offset integrality: **met** (`floors` on Ico spans; `index_cast`; `label_spec`
  makes the natural subtraction exact; mutants 1, 2, 9 fail).
- multiplicity: **met** (`injective` via strict order; no duplicate in the data; ≤ 1 witness per unit).
- a clipped slow unit failing the support test: **met** (full slow row [0, b), full-unit test; clipped test is
  room, mutant 7; restricting to whole units fails, mutant 6).

## Point 9. What the record may state, and its limits

In Lean, given 366 (`joint`), 364 (`Supports`, `bad`) and 360 (`portion`, `Inside`, `contained`) as stated: on a
covered fast cut the rejected kept children inject into the forbidden supporting units of the whole slow row,
labels are the actual floors in [0, b), strictly increasing, and #both ≥ #kept − #bad; with `joint`, #both ≥ 0.006b
for all covered cuts with a common reference outside exceptional sets with 2T²(#E + #F) ≤ B, for T ≥ 60000 and
b ≥ (32T⁴)⁵ ≈ 1.2·10^103. Limits: no content below that size; cuts assumed, not built; no repeats, no induction,
no measure; stands on three unrecorded pull requests. Conjecture 4 is open.

## What I could not check

The Lean files are not compiled by me (the compile log agrees with my reading). `matched` itself cannot be tested
at its size; its inner chain was tested and its arithmetic recomputed. The proofs of 366, 364, 360 are not mine.

## Rule breaches of my own

One: a three-line file edit on the shared reading machine was done with `python3` without `-I`, `timeout 20` and a
preceding load reading in a call of its own (load 0.17 just before); every later Python run there followed the rule.
Nothing of mine is left running on that machine or on the M4.
