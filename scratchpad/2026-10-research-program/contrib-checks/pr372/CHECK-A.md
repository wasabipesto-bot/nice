# Check A of pull request 372 (`contrib/lumen/long-portions/`, claim 371, namespace `Lumen.LongPortions`)

Referee A. Lean not compiled by me. I read the five modules (264 lines) in full, and the imported statements as
their sources give them. The compile report `contrib-checks/compile-2027-01-02/REPORT.md` existed when my verdicts
were written. Its printout of the 372 statements matches my reading word for word, and so does its printout of
`Lumen.ChildMatch.Cover`. It reports rc 0 and the axioms propext, Classical.choice, Quot.sound. My files are in
`contrib-checks/pr372/A/`: `FIRST.md` (written before I read any proof), `geom.py`, `test_a.py`, `ctrl.py` and
`thresholds.py`, with their outputs `*.out`. The M4 runs were in `~/claude/contrib-check-pr372-a/`.

**Verdict: PROVED AS STATED** (given the imported statements of 370 and 368 exactly as their sources state them).
`from_inside`, `trim`, `cover`, `reference`, `descendant`, `nested` and `branching` follow line by line from
their hypotheses and the imported lemmas. I found no error and no gap. There is one slip in the notes (the
outward-rounding control, §6 below). Conjecture 4 is open, and nothing here decides it.

**Statement that may be recorded.** Fix q ∈ {3/2, 2/3} with q·p = 1, and natural numbers T ≥ 60000 and
b ≥ (32T⁴)⁵ (≈ 1.2268·10¹⁰³). Take rows P, Q with b ≤ B, B/8 ≤ P, P + n ≤ B, B/8 ≤ Q, Q + N ≤ B, and D with
#D ≤ 3b/10. Then there are E ⊆ [0, n) and F ⊆ [0, N) with 2T²(#E + #F) ≤ B such that the following holds for
every j ∉ E, k ∉ F, every `Portion` w with labels P + j, Q + k, every K > 0 with K(slope_q(w.lo/B) + 16/B) ≤ K − 1,
and every H with 1000(K + 2#H) ≤ b. The inward cut [⌈b(lo−P−j)⌉, ⌊b(hi−P−j)⌋) has at least b/200 indices in
370's `fresh`. Each such index i gives a child span that is a `Portion` at scale bB with labels b(P+j) + i and
b(Q+k) + s_i, lies inside [b·lo, b·hi], and has i ≠ s_i, with i, s_i < b and outside D ∪ H.

## The Lean statements in ordinary mathematics (point 2; checked against the printout)

Notation: G_B(x) = height q B x = B(x/B)^q; slope_q(s) = q·s^(q−1) (Real.rpow); depth(a) = 3/10(1 + 1/a) + 1/100
(`Lumen.Moving.depth`); a Span w is a pair of reals (lo, hi); origin P b r = bP + r.
- `Portion q B P Q w` (P, Q natural): P ≤ lo; hi ≤ P + 1; Q ≤ G_B(lo); G_B(hi) ≤ Q + 1; lo ≤ hi; for every x in
  the CLOSED [lo, hi], slope_q(x/B) ∈ [2/3, 1]; lo + depth(slope_q(lo/B)) ≤ hi. No Row condition, no B > 0.
- `Trim q B b P u v w`: u ≤ v, v ≤ b, b·lo ≤ bP + u, bP + v ≤ b·hi, b·depth(localSlope) − 2 ≤ v − u (weak sign,
  with depth taken at the slope, not at the actual length hi − lo).
- `beginAt` = ⌈b(lo − P)⌉₊ and `endAt` = ⌊b(hi − P)⌋₊ (natural ceiling and floor; the arguments are ≥ 0 under
  `Portion`). `children` = `Lumen.ChildRepeats.fresh` on [beginAt, endAt), i.e. the indices r in
  Ico(beginAt, endAt) that are `Long`, with r ∉ D, label ∉ D, label ≠ r, r ∉ H, label ∉ H, where
  label = ⌊G_{bB}(X)⌋₊ − bQ (natural subtraction, safe by `label_spec`).
- `Descendant … i`: b·lo ≤ X, Y ≤ b·hi for (X, Y) = `Lumen.ChildMatch.fast` q B b P i; `Portion q (bB) (bP + i)
  (bQ + label) (X, Y)`; i < b; label < b; i ≠ label; i ∉ D ∪ H; label ∉ D ∪ H.
- `from_inside`: from Cell q B P, Inside q B P w and ⌊G_B(lo)⌋₊ = Q, it gives Portion q B P Q w.
- `trim`: for every b ≥ 4 and Portion w, (beginAt, endAt) is a Trim.
- `cover`: Portion + Row q P B b + 10000 ≤ bB + Trim ⇒ `Lumen.ChildMatch.Cover q B b P Q u v`.
- `reference` (needs power q and B > 0): lo/B ∈ [P/B, (P+1)/B], (lo/B)^q ∈ [Q/B, (Q+1)/B], localSlope ∈ [2/3, 1].
- `descendant`: Portion + Row q P B b + 10000 ≤ bB + b ≥ 4 + i ∈ children ⇒ Descendant.
- `nested`: Descendant, b > 0 and x ∈ [X, Y) (half-open) ⇒ x/b ∈ [lo, hi) (half-open).
- `branching`: the statement above, in the order printed: D is fixed first; E and F come before w, K and H.
  The conclusion is 5/1000·b ≤ #children, together with Descendant for every member of children.
- Auxiliary: `wide` (hi ≥ lo + 61/100), `bounds` (each unit r ∈ [u, v) has b·lo ≤ bP + r and bP + r + 1 ≤ b·hi),
  `normalize`, `scale_at` (G_{bB}(bx) = b·G_B(x) for b, B > 0), `at_offset` (Row at P + j for j < n).

Scan of the brief's rule 5 over the five files: no hit (also no `decide` and no `set_option`). `reproduce.sh`
and `check.py` were read and not run. The script fetches pinned pull-request heads and offers
`lake exe cache get` behind a variable. `check.py` uses only `fractions` and `math`. I found nothing suspicious.

## Question 1. Proved as stated?

Yes, by reading every line. `trim`: ⌈·⌉ < · + 1 and ⌊·⌋ > · − 1 give v − u > b(hi − lo) − 2 ≥ b·depth − 2. u ≤ v
follows because b(hi − lo) ≥ 4·0.61 > 2. v ≤ b follows from hi ≤ P + 1. `cover`: the slopes of each unit come
from `normalize` (speed at scale bB at bP + r + t equals slope_q(((bP+r+t)/b)/B)), with (bP+r+t)/b ∈ [lo, hi] by
`bounds`. Low: bQ ≤ b·G_B(lo) = G_{bB}(b·lo) ≤ G_{bB}(bP + r), by `scale_at` and monotonicity. High is
symmetric, using `top`. `descendant` unpacks the three filters of `fresh`/`both`/`kept`. It then applies
368's `chosen` and `label_spec` and `from_inside`, with Cell from 368's `cell`. `branching` feeds `survivors`
with z = lo/B, a = localSlope (by `rfl`), `tr.ordered`, `cover`, `reference` and `tr.length`. It derives
b ≥ 10000 from (32·1⁴)⁵ = 33554432, and 10000 ≤ bB from B ≥ b.

## Question 2. Is the object the record's object?

Partly; the differences are listed under Question 7. slope_q(x/B) is G_B′(x), and it equals the record's a = S′/F′
in fast units (g = S∘F⁻¹, g′(u) = q·u^(q−1): 3t/2 for q = 3/2 with u = t², and 2/(3t) for q = 2/3 with u = t³).
depth is the record's d(a), and the alphabet condition #D ≤ 3b/10 is the record's. The record's parent is a
maximal long cell. The parent here is any `Portion`: a subinterval of one fast and one slow unit, with slopes in
[2/3, 1] along it and length ≥ d(a(lo)). This is wider, and it is what the next step produces.

## Question 3. Every hypothesis; can they hold together?

They are listed above, as printed. They hold together at every b ≥ b₀ = (32·60000⁴)⁵. One example: q = 3/2,
B = b, P = ⌈0.3B⌉, w = [P, P + d(a)] with a = 1.5·√(P/B) ≈ 0.82, Q = ⌊G_B(P)⌋ ≈ 0.164B ≥ B/8, K = 6 and H = ∅.
Forced but unstated: **K ≥ 4**. With a ≥ 2/3, K(a + 16/B) ≤ K − 1 needs 1 − 1/K > 2/3, and K = 4 allows only
a < 3/4 (`thresholds.out`). This is not a defect: small K means a large slope gap. The record's choices are
b large and fixed depth j, where B stands for the scale b^j. The record only says "for sufficiently large b". The
explicit thresholds here (T ≥ 60000, b ≥ b₀, B ≥ b) are new, and they come from 364–370.

## Question 4. Constants re-derived

All are in exact rationals (`thresholds.out`). depth(2/3) = 19/25, depth(1) = 61/100. Hence
b·(hi − lo) ≥ 61b/100 > 2 for b ≥ 4. Each end loses strictly less than one unit, so the total is < 2; the
statement uses ≤ 2. I found the least room in the −2 on my sample to be 0.0019 (q = 2/3, B = 500, b = 37). So
the constant is essentially sharp (mutant M2). b₀ = 12268031975831920390963200…0 (104 digits). 5/1000 = 1/200.
The count is 1/122 of the 0.61b complete units at the least. 2T² = 7.2·10⁹.

## Question 5. Rules of the claim (see also the last section)

All four are met. Ties: each end loses less than one unit, and zero at an integral scaled end. The loss is never
two. I tested 1,286 left ties, 1,186 right ties, 564 double ties and 60 slow ties. Every unit stays in its parent
in both coordinates (`cover` and `Descendant.left/right`). Slope and reference are unchanged. Labels are contained
and children keep the inherited length.

## Question 6. The controls of `check.py` (own code, `ctrl.py`, `ctrl.out`)

I reproduced every count: 77 (t²) and 123 (t³) portions; 19 + 16 = 35 with an integral scaled endpoint; 2 + 6 = 8
with two; 75 + 117 = 192 where outward rounding differs; 85 + 167 = 252 sampled children of length 19/25. I also
ran the full `Cover` test on every unit of the 200 inward cuts (the script tests three units): all pass.
**Slip in the notes:** "Outward rounding fails containment on the remaining 192". The containment meant is only
[bx, by], which fails by construction whenever an endpoint is nonintegral; it is a tautology, not a test. The
slow containment of `Cover` fails on only **5 of the 192** (low 3, high 2). On my larger sample it fails on 70 of
2,096 (`test_a.out`). The control shows that the fast endpoint must be rounded inward. It does not show that
outward rounding would break the slow cover.

## Question 7. Differences from the recorded text (C4.38 §2.1, §2.4)

- Parent = any Portion, not the maximal long cell: **wider**.
- Complete units: the record has bℓ + O(1). Here v − u ≥ b·d(a) − 2 is stated with d(a) rather than ℓ, and the
  count is 0.005b flat; it does not grow with ℓ. **Narrower**, with an **explicit constant**; the record also ends
  at 0.005b.
- Exceptional parents: the record has o(b^j) long parents. Here whole rows are excluded, 2T²(#E + #F) ≤ B, chosen
  before portion, K and H, with D fixed first: **explicit constant**, in another form.
- Repeats: the record omits parents with |t − 2/3| ≤ b^(−1/2) and allows 4j old digits. Here a slope gap
  K(a + 16/B) ≤ K − 1 and 1000(K + 2#H) ≤ b, with one common history for both digits. This is **narrower** near
  the split: it excludes a ≥ 1 − 1/K − 16/B with K ≤ b/1000. The trade of history against gap is new.
- One step at any scale B ≥ b, with no fixed depth and no induction: **narrower** (see point 7).
No error.

## Question 8. What the record may state / must not

May state: the recordable statement above, as a local step (one parent, one level). Must not state any of the
following: the induction of §2.4; a count over the tree; a measure statement at depth T > 1; anything near the
split, where slopes are close to 1; anything below b ≈ 1.23·10¹⁰³; anything about conjecture 4.

## Question 9. Anything that should stop the recording

Nothing in 372. Its statements stand or fall with 370's `survivors` (hence `matched`, `local_count`,
`away_of_anchor`) and 368's `Cover`, `chosen`, `cell`, `label_spec`. Those are checked by other referees now.
If 370's `survivors` were withdrawn, `trim`, `cover`, `reference`, `descendant`, `nested` and `from_inside`
would still stand; only `branching` would fall. If 368 were withdrawn, only `from_inside`, `trim` and
`reference` would remain.

## Points for every pull request

**1. Derive first** (`FIRST.md`). My derivation: the total end loss is < 2 and v − u > b(y − x) − 2; b ≥ 2
already gives u ≤ v. Slow containment of each complete unit follows from monotonicity and G_{bB}(bt) = bG_B(t).
The count comes from 370. My derivation differs only in that b ≥ 4 leaves room (M3).

**2.** Covered in the section on the Lean statements above. The printout agrees with my reading. The Lean file
and the notes agree except for the items below.

**3. Thresholds.** `trim` holds for b ≥ 4 (and in fact b ≥ 2). `cover` and `descendant` hold for 4 ≤ b ≤ B,
B/8 ≤ P, P + 1 ≤ B and bB ≥ 10000, all within reach and tested. `nested` holds for b > 0. `branching` has content
only for b ≥ b₀ ≈ 1.2268·10¹⁰³ and B ≥ b; there it says more than the trivial bound (0.005b > 0). It cannot be
tested, so I tested the inner statements.

**4. Tests** (`test_a.py`, `test_a.out`; exact: heights compared as integer powers, slopes bracketed to 10⁻²⁰ in
rationals, no undecided case). I used both q and nine scale pairs, (100,100) to (10007,5), including b = 4,
b = B and (1000,1000). That gives 1,345 portions for q = 3/2 and 1,315 for q = 2/3. x is at P, P + 1/b,
P + 1/(7b) and P + ⌊b/5⌋/b + 1/(1000b). y is at the minimal length, at P + 1, at a right tie, and just past the
minimum. There are slow ties (G_B(x) an integer) at B = 1000.
- `Trim` held in every case, and `Cover` held on every unit of every cut. `reference` held in every case.
- Each end loses an amount in [0, 1), with zero exactly at ties.
- I checked 14,594 child units whose witness offset is 0. Each is a Portion at scale bB with labels
  (bP + r, ⌊G_{bB}(bP + r)⌋), inside [b·lo, b·hi], and with slow digit in [bQ, bQ + b).
- Children whose witness is a slow crossing (20,032) were not built; that is 360's `contained`, which is imported.

**5. Changes that must fail.**
- M1, outward rounding: `Trim.left/right` fails exactly at every nonintegral end (2,096 of 2,096). `Cover` fails
  on 70 of them.
- M2, −2 tightened to −1: fails exactly, on 711 portions. Instance: q = 2/3, B = b = 100, P = 30, x = 30.20001,
  y = x + d, so u = 21, v = 81, and 60 < b·d − 1 ≈ 60.19.
- M3, b ≥ 4 weakened to b ≥ 1: fails exactly at b = 1 (u = 1 > v = 0; same instance). b = 2 and b = 3 hold on
  every case (room, and provably, since b·0.61 > 1).
- M4, slopes only at the left end: `Cover.slopes` fails (q = 3/2, B = 1000, b = 10, P = x = 444, unit r = 4).
  The instance also breaks `top`.
- M5, no `top`: `Cover.high` fails (q = 2/3, B = 1000, b = 10, P = x = 400, Q = 542, units r = 1..4).
- The strict sign v − u > b·d − 2 holds (room, proved above).

**6.** Covered in Question 6 (the counts are reproduced and there is one slip).

**7. Against C4.38 §2.** The contribution formalises parts of §2.1 and §2.4:
- In §2.1, the long-portion geometry, from "For a straight line of slow slope a…" onward, in curved and exact
  form. It rounds inward to complete units.
- In §2.4, from "In a long parent take a at its left endpoint" to "at least 0.005b clean long children of each
  nonexceptional clean long parent". The forbidden-digit and repeat counts are imported from 368 and 370.
- The record's "Those with a forbidden slow digit …" is done through 368.
- The objects differ as in Question 7: thresholds d(a) and rate as the record has them; slope in [2/3, 1] in
  normalised coordinates; window = the inward cut; fast/slow via q·p = 1 in either order; the same alphabet
  D everywhere.
**It does not deliver** (the notes say so, lines 70–74, and I agree):
- the induction of §2.4: no count of exceptional rows over the tree, and no Row hypotheses for the children at
  scale bB;
- the measure statement at depth T > 1 ("≫_T b^T cells", length ≥ b^(−T)/6);
- the slope gap near the split (claim 373);
- the link from §2.2's first-level cells to `Portion`, beyond `from_inside`, which needs an integral origin and
  Cell at scale B;
- the disjointness of distinct cells across a level ("two long cells cannot use the same whole grid index").

**8. Rules of the claim.** See the last section.

**9. What the record may state** (at most ten lines): Given 368 and 370 as stated in Lean, pull request 372 proves
one local branching step of C4.38 §2.4 for an arbitrary long `Portion`. Take q ∈ {3/2, 2/3}, T ≥ 60000,
b ≥ (32T⁴)⁵ ≈ 1.23·10¹⁰³, rows inside [B/8, B] at scale B ≥ b, and #D ≤ 3b/10. Outside row sets E, F with
2T²(#E + #F) ≤ B (fixed before the portion), for slope gap K(a + 16/B) ≤ K − 1 and history 1000(K + 2#H) ≤ b,
at least b/200 complete child units of the inward cut survive. Each is again a `Portion` at scale bB, nested
half-open in its parent, with distinct new digits outside D ∪ H. Limits: one step only; no tree count, no
measure statement, nothing near the split (claim 373), nothing below the threshold; conjecture 4 stays open.

## Specific points of the paragraph for 372

- Loss at the endpoint ties: at most two units in total, each end strictly less than one and zero at an integral
  end. Tested at integral and nonintegral ends (Question 5).
- No selected unit lies outside its parent: fast by `bounds` and `Descendant.left/right`, slow by `Cover.low/high`.
  Both were tested on every unit.
- Scaled slope and reference unchanged. The speed at scale bB at bP + r + t is slope_q(((bP+r+t)/b)/B)
  (`normalize`). The reference z = lo/B and a = slope_q(z) are the parent's and are passed to `survivors`
  unchanged (`rfl`).
- The two updated labels are contained: b(P+j) + i, and b(Q+k) + label with label < b. The inherited length is
  hi = lo + depth(slope at the child's own left end) (Inside.size). Tested for witness-0 children.
- The control for outward rounding: reproduced; it is tautological (slip, Question 6).
- What `branching` is not: as in point 7. The notes, the Lean text and the assignments file agree on this.

## The claim's rules, one by one

1. Endpoint ties losing more than two units: **met** (never; each end loses < 1). No narrowing.
2. A unit outside its parent: **met** (none; proved in both coordinates, and tested).
3. A changed slope or reference: **met** (unchanged; checked by definition).
4. Labels failing containment or length: **met** (`Descendant.portion` with the actual labels and length).

## Differences between the notes, the Lean text and the assignments file's reading

- The notes' outward control overstates what it tests (Question 6).
- The assignments file groups `from_inside` with the cut statements. It gives Portions, not cuts.
- The forced K ≥ 4 is stated nowhere.
- `cover` needs `Row` (power q, 0 < b); the notes list its other fields.
Otherwise, all three agree, including the statement of `branching`.

## Imported statements used (taken as given, with the hypotheses this pull request discharges)

- 370 `Lumen.ChildRepeats.survivors`: q·p = 1, the two Rows, P + n ≤ B, Q + N ≤ B, T, b, #D are passed through.
  Cover is given by `cover`; z = lo/B is in segment(P+j) and z^q in segment(Q+k) by `reference`;
  a ∈ [2/3, 1] by `reference`; slope_q(z) = a by `rfl`; b·depth(a) − 2 ≤ v − u by `trim`; K > 0, the gap and
  the history are passed through. `fresh` is as defined.
- 368: `Cover`, `chosen`, `cell`, `label_spec`, `index_cast`, `fast`, `label`, `both`. 366: `kept`, `Block`.
- 364: `Row`, `segment`, `origin`, `scale_pos`. 360: `Span`, `digit`, `Inside`, `rise`, `height_mono`.
- 356: `Cell`, `height`, `slope`, `speed`, `width`. 354: `depth`.
I found no imported statement false or empty as stated. Their proofs were not read (not mine).

## Rule breaches of my own

- One `python3` call on the shared machine (an in-place text edit of my own script, well under a second) ran without a load
  reading before it and without `timeout 20 -I`. All later Python there followed the rules (load 0.13).
- Two M4 runs reached their 500 s and 520 s timeouts, because of a slow integer-root routine of mine. The routine
  was corrected; the final run took 8 s. No run exceeded ten minutes.
- Nothing of mine is left running on the shared machine or on the M4.
