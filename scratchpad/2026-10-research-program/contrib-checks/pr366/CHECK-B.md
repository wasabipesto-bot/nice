# Check B of pull request 366 (`contrib/lumen/fast-children/`, claim 365), referee B

Written 2027-01-02, about 06:18 UTC (from `date -u` at 06:17:46). Lean not compiled by me. I read the six modules
(273 lines; 14 theorems, 8 definitions) in full, and the statements they use from 364, 356, 354 and C4.109. Before
reading any proof I wrote my derivation from C4.38 §2.4 (`B/FIRST.md`). My code and outputs are in `B/`
(`arith.py`, `curves.py`, `controls.py`, `controls_exact.py`, each with its `.out`). The curve runs and the
control recomputations ran on the M4 at nice 19, at most two processes of mine, each under two minutes;
`arith.py` (exact fractions, under a second) ran on this machine under `timeout 20`. Referee A's files not read.

## Verdict

**PROVED AS STATED** (on my reading of the Lean text, given the imported statements as their sources state them)
for the three end statements `allowed_lower`, `lower`, `joint`, and for every intermediate statement (`freeze`,
`in_gap`, `arc_bounds`, `arc_length`, `accept_eq`, `minorant`, `weighted_lower`, `as_kept`, `permit_weight`,
`cancellation`, `surplus`). No error, no gap, no counterexample. The derivation in `B/FIRST.md` agrees with the
contribution's route step for step. Its constants agree too: the same 12b/T on each side, the worst slope
a = 2/3, the slack b/7500, and T > 45000 as the real limit of the numerical step. One slip in my own first control
run (mine, corrected, see Q6). No slip found in the notes. The compile agent's `REPORT.md` did not exist when my
verdicts were written. Its log `contrib-checks/compile-2027-01-02/logs/Check366.log` appeared later, and I compared
it after the verdicts. It prints all 8 definitions and 14 theorems exactly as I read them, axioms propext,
Classical.choice and Quot.sound only. The six module logs `FA*.log` end with exit 0.

**What may be recorded.** `Lumen.FastChildren.allowed_lower`. Take a finite D ⊆ ℕ, q = 3/2 or 2/3, naturals b, n
and T ≥ 1, reals A, B with (32T⁴)⁵ ≤ b ≤ B, B/8 ≤ A, A + 1 ≤ B and A + n ≤ B. Then there is E ⊆ {0, …, n − 1}
with 4T²·#E ≤ B such that for every j ∉ E, every u ≤ v ≤ b for which the actual slope of every fast unit
r ∈ [u, v) lies in [2/3, 1], every z ∈ [(A+j)/B, (A+j+1)/B] and a = q z^(q−1) ∈ [2/3, 1]:
#{u ≤ r < v : r ∉ D, Long} ≥ p_a(v − u − #D) − 12b/T − 64. `lower` is the weighted form, with C4.109's
regularity of row j as a hypothesis. `joint`: take a second row (p, C, N) and require T ≥ 60000,
#D ≤ 3b/10 and v − u ≥ b·d(a) − 2, with 1/a the slope of the second row at some point of its parent. Then
there are exceptional sets with 2T²(#E + #F) ≤ B, and off them the kept count minus 364's `bad` count over any
slow cut [l, r) ⊆ [0, b] is at least 0.006b. No content below b ≈ 4.06·10^31 (`allowed_lower`) and
b ≈ 1.2268·10^103 (`joint`).

## Q1. Is each end statement proved as stated?

- Proof read line by line (Lean not compiled). `freeze` fills the seven fields of 356's `Model` with ε = 16/B.
  `cont` comes from `derivative`, `grows` from `increasing_graph`, and `span` (Y1 ≤ Y0 + 1) from `chord` at x = 1
  with speed ≤ 1. `slopes` is `InBand`, `ref` is ha'. `drift` comes from `drift_bound`. `affine` holds because
  Y t − Y 0 = speed(s)·t for some s, and |speed(s) − a|·t ≤ 16/B. `minorant` rewrites 1 − miss(lo, hi, ·)
  as `accept (−2ε) a` and applies 356's `comparison` (its hypothesis ε ≤ 1/20 follows from 16/B ≤ 1/100).
  `weighted_lower` applies `Regular` to the arc `miss_arc lo hi`, of length hi − lo ∈ [0, 1] by `arc_bounds`.
  With w ≥ 0 this gives Σw·success ≥ W − (hi − lo)W − 12b/T = (p_a − 4ε)W − 12b/T. `lower` pays
  4·(16/B)·W ≤ 64 from W ≤ b ≤ B. `allowed_lower` takes one `Grid` with the mask `permit D` and gets E from 364's
  `good_rows` (C4.109's `all_arcs`). `as_kept` turns the gains into #kept, and `permit_weight` gives
  W ≥ v − u − #D with p_a ≥ 0. `joint` uses `allowed_lower` on the fast row and 364's `forbidden` on the slow
  row, both with the same D, then adds the two bounds on E and F and applies `surplus`. I found no step that
  fails.
- My own programs (`B/curves.py`, 60 significant digits, error below 10^−45 on each compared quantity, every
  decision closer than 10^−40 to its tie counted). I ran three sizes: b = B = 1600 (the smallest B that
  16/B ≤ 1/100 allows), b = B = 10⁴, and b = 2000 < B = 6000. I used both powers and the extreme parents of the
  slope band at each end. Each unit was read against three references z (both ends and the middle of the
  parent segment). In all: 121,600 units (25,600 + 80,000 + 16,000), 364,800 unit-reference pairs, 85,440 long units; failures of `minorant` (accepted with shift −2ε but not `Long`): 0; of 356's converse (`Long` but not accepted with +2ε): 0; of the `Model` fields that `freeze` supplies (drift ≤ 16/B at t = 0, 1; affine error ≤ 16/B at t = 1/2, 1; Y1 ≤ Y0 + 1): 0. Largest drift 1.05·10^−3 at B = 1600 (16/B = 10^−2). The printed `Long` was evaluated exactly as 356 defines it.
  The depth is taken at the actual speed at the start point, the cell is half-open, and the start is 0 or an
  integral slow value.
- Nothing can test the end statements themselves at a size where they say anything (Q3). I tested the line of
  `weighted_lower` with the measured discrepancy in place of 12b/T, on every parent, four cuts and two masks
  fixed in advance. It held in every case.

## Q2. Is the object the record's object?

Yes, for what 366 states. The phases are those of C4.109 (`value` = m((b(A+j)+r)/m)^q, m = bB). `Long` is 356's
predicate, used unchanged through `hit`. The unit is closed [0, 1] and the cell is half-open [r, r + d(F r)),
with r + d ≤ 1 and the start at 0 or at an integral slow value. This is the record's "long" (§2.1: fast span at
least d(a(t_J)), with a taken at the cell's left end). d = `depth` = (3/10)(1 + 1/a) + 1/100 and p_a = `rate`
= 2/5 + (19/50)a, as in §2.1. The accepted phases are u ≤ 1 − a·d − 2ε or u ≥ 1 − a(1 − d) + 2ε, both ends
included. Their complement is the open arc (lo, hi), and 1 − (hi − lo) = p_a − 4ε exactly. The cut is the
half-open offset interval [u, v) ⊆ [0, b]. The reference a may be the slope at any point of the closed parent
segment; the record asks for the left endpoint and allows any point with an O(diam J) tolerance, so this is
wider. One mask D is fixed first and serves both sides (§2: "the same forbidden set throughout the band").

## Q3. Hypotheses, whether they can hold together, and the record's parameters

As the sources state them (identical to the printout in `Check366.log`, read after my verdicts). `allowed_lower`: `D : Finset ℕ`; `Row q A B b`
(q = 3/2 ∨ q = 2/3, 0 < b, b ≤ B, B/8 ≤ A, A + 1 ≤ B); A + n ≤ B; 0 < T; (32T⁴)⁵ ≤ b. After ∃E: j ∈ range n,
j ∉ E, u ≤ v, v ≤ b, `Block q (A+j) B b u v` (for every r ∈ [u, v) and every t ∈ [0, 1],
2/3 ≤ q((b(A+j)+r+t)/(bB))^(q−1) ≤ 1), z ∈ [(A+j)/B, (A+j+1)/B], a ∈ [2/3, 1], slope q z = a. `lower`: `Grid q A B
n b w` (as Row with A + n ≤ B and 0 ≤ w ≤ 1), 0 < T, the threshold, j ∈ range n, `Regular b T w (value q A B b j)`
(every cut [u, v) ⊆ [0, b] and every `Arc` of length l ∈ [0, 1]: weighted count within 12b/T of l·weight), u ≤ v ≤
b, Block, z, a as above. `joint`: fast `Row q A B b`, A + n ≤ B, slow `Row p C B b`, C + N ≤ B, 60000 ≤ T,
threshold, #D ≤ (3/10)b; after ∃E, ∃F: j ∉ E, k ∉ F, u ≤ v ≤ b, Block on the fast row only, l ≤ r ≤ b,
z ∈ segment (A+j) B, y ∈ segment (C+k) B, a ∈ [2/3, 1], slope q z = a, slope p y = 1/a, b·d(a) − 2 ≤ v − u.
**They hold together.** My runs exhibit rows where all of them hold except the threshold, which is a size
condition only. **The record's parameters**: B = b^j with j ≥ 1 gives b ≤ B. Fast parents on I = [1/2, 199/200)
have x = F(t) ∈ [1/4, 0.986], so B/8 ≤ A. The slope band [2/3, 1] contains a(t) on I: a = 3t/2 on [1/2, 2/3),
2/(3t) ≥ 0.670 on [2/3, 199/200) (§2.1). The slow row at t = 1/2 sits at y = 1/8 exactly. When 8 does not divide
b^j, the record's slow parent ⌊b^j/8⌋ lies below Row's range (C4.109's remark). My runs show the same below
t = 1/2 ("slow parent outside Row's range", lines in `B/curves-*.out`). The cut length b·d(a) − 2 ≤ v − u is a
**hypothesis**: it is the record's "bℓ + O(1) complete fast units" with ℓ ≥ d(a), and 366 does not prove it.
The letter T is C4.109's tolerance, not the record's depth T.

## Q4. Constants, and the changes that must fail (B: at least five)

Recomputed exactly (`B/arith.out`). There are 201 rational a ∈ [2/3, 1]. The identities d = 31/100 + 3/(10a),
p_a = 1 + a − 2ad, left = 7/10 − 31a/100, right = 13/10 − 69a/100, and 1/2 < ad ≤ d < 1 all hold. So do
p_a > 13/20, 2d > 1/a, `arc_length` and `arc_bounds` for ε ∈ {0, 1/1000, 1/200, 1/100}. `accept_eq` holds in
2268 cases, the ties fract = lo and fract = hi included (both accepted). `cancellation` holds in 804 cases.
`surplus`: the bound on f − s decreases in D and increases in U, so the worst case is D = 3b/10 and
U = b·d − 2. It then equals p_a(b/100 − 2) − 24b/T − 448/5 − 0.006b. This increases in a for b > 200, so
**the worst a is 2/3**. At T = 60000 it is exactly **b/7500 − 6818/75**. It is ≥ 0 from b = 681,800 (at 681,799
it is −1/7500). Lean uses b ≥ 10⁶ there, which is room. `arc_bounds` holds for every a up to ε = 2/25, against
the 1/100 asked (room). In `lower`, the drift cost 4·(16/B)·W = 64 is attained at W = b = B.

| Change | Result |
|---|---|
| M1: 0.006b → (46/7500)b in `surplus` | FAILS exactly: a = 2/3, D = 3b/10, U = bd − 2, b = (32·60000⁴)⁵: f − s − cb = −6818/75 |
| M2: T ≥ 60000 → T ≥ 45000 | FAILS exactly at T = 45000 (same instance, −6818/75); holds from T = 45001 (room) |
| M3: #D ≤ 3b/10 → #D ≤ 0.3001b | FAILS exactly (−3.68·10^98 at a = 2/3); 3/10 + 1/12251 still holds |
| M9: v − u ≥ bd − 2 → v − u ≥ b(d − 1/4000) | FAILS exactly (room is below b/4900) |
| M10: a ≥ 2/3 → a ≥ 3/5 in `surplus` | FAILS exactly (−1.47·10^99 at a = 3/5) |
| M5: ε ≤ 1/100 → ε ≤ 1/10 in `arc_bounds` | FAILS exactly: a = 2/3, ε = 81/1000, hi = 501/500 > 1 |
| M6: each forbidden slow digit charged in full | FAILS: p(d − 3/10) − 3/10 = 1/1875 < 6/1000 at a = 2/3 |
| M4: accept test with no shift (−2ε → 0) in `minorant` | FAILS exactly: 20 of 364,800 pairs; first: q = 3/2, b = B = 1600, P = 317, r = 455, a = slope at the far end = 0.668720…, fract Y0 = 0.838867… ≥ right(a) = 0.838582…, not `Long` |
| M4': shift −2ε → −ε/4 | no failure found in 364,800 unit-reference pairs: **room** (true drift ≤ 1.1·10^−3 ≪ 16/B) |
| M7: 64 → 63 in the step of `lower` | the STEP fails at W = b = B; the end statement with 63 NOT DECIDED |
| M8: 2T²(#E+#F) ≤ B → 3T²(#E+#F) ≤ B | not derivable (imported bounds allow #E = #F = B/(4T²)); truth NOT DECIDED |
| M11: mask D chosen after the parent | D = the first 3b/10 long offsets of the parent: p_a(b − #D) − F = 115 to 1117 on 31 of 32 parents (above the 64 of the statement); the exception is a resonant parent (a = 0.99922, almost every unit long). The order "mask first" is needed, and the statement has it |

## Q5. The rules of claim 365, one by one

- **A missed endpoint**: met. The cut Ico u v, the open gap `miss` with its endpoints accepted, the half-open
  cell of `Long`, r + d ≤ 1 closed, and `Arc` free at both endpoint classes all carry through. The wrap-around
  tie (an integral slow height, fract = 0) also meets both sides correctly (Q6).
- **The long predicate changed**: met. `kept` uses `Lumen.CurvedUnits.Long` itself, and `success` is 356's `hit`.
- **An exceptional set per slope or cut**: met. E is chosen after D only. The quantifiers ∀u v, ∀z, ∀a come after
  j ∉ E, and in `joint` also ∀l r, ∀y.
- **Independence needed**: met. Two separate counts with a linear bound; no joint law of the two digits is used.
- **0.006b not left**: met. It is left with b/7500 − 6818/75 at the worst point, positive from b = 681,800.

## Q6. The controls of `check.py` (read, not run), with my own code

`B/controls_exact.out` (exact integers and rationals) and `B/controls.out` (60 digits, with the actual `Long`).
909 margins = 101 a × 3 U × 3 D, as reported. I compared each case by the worst-case formula of Q4; all hold.
The full slow charge leaves exactly 1/1875 at a = 2/3. The 5301 offsets (9 references × 589) split into
**2314 first-branch, 1455 second-branch, 1532 unclassified**, as the notes say. The 144 mask and cut checks are
9 × 4 × 4, as reported. Every first-branch and second-branch offset is actually `Long` (3769 of 3769); 31 of the
1532 unclassified are `Long` too. **My own slip, corrected**: my first 60-digit run put the parent one index low
at the four references where B·t0^p is an integer (ln/exp rounding), and read seven integral slow heights (fract
= 0 exactly, at r = 0) as fract ≈ 1. After an exact parent and exact integral heights it agrees with the exact
count. In `curves.py` such heights are set exactly and counted; none occurred there. (The label in `controls.out` says "square parent"; the seven are the references where B·t0^p is an integer, four squares and three cubes.)

## Q7. Against C4.38 §2, sentence by sentence

- §2.1: the phase set "u ≤ 1 − ad or u ≥ 1 − a(1 − d)", of total length p_a, with the "vanishing enlargement or
  shrinkage" made explicit as 2ε = 32/B at each end. This is through 354's `accept` and 356's `comparison`; 366
  supplies the `Model` (`freeze`). The thresholds d(a), p_a and the slope range [2/3, 1] are the record's. The
  orders are: a fast row with power q, and a slow row with power p whose slope is 1/a.
- §2.3: applied with the weight w_r = 1[r ∉ D], fixed before the parents, in the finite form of C4.109 (error
  12b/T, exceptions B/(4T²) per side).
- §2.4, first paragraph: (R2) + (R3) are merged into one lower bound, F ≥ p_a(v − u − #D) − 12b/T − 64. This is
  the complement mask, not a difference of two counts. (R4) is 364's bound. (R6) becomes `surplus`, 0.006b
  against the record's p_a/100·b + o(b). **Not delivered** (notes and my reading agree): (R1)/(R5), the number of
  complete fast units in a long parent (a hypothesis); the matching of the fast and the slow lists to the
  children of one parent (the two rows in `joint` are unrelated, and p may even equal q); multiplicities; the 4j
  repeat losses and the within-pair repeat; the count of exceptional parents across depths; the induction; the
  positive start.
- Informational (`B/curves-*.out`): measured F − S on matched pairs of rows, D fixed first. At b = 1600, 2000 and
  10⁴ it is 93 to 872, against 0.006b = 9.6 to 60, in 26 of 28 pairs. The two exceptions have a > 0.9997. There the
  phases hardly rotate and every unit or none is long (F − S = −401 at b = 10⁴, −140 at b = 2000). Such parents
  must lie in E (their discrepancy is of order b, far above b/5000). This is consistent with the statement, and
  it shows that the exceptions near the split t = 2/3 are real.

## Q8. What the record may state, and what it must not

May state: the paragraph under "Verdict", given 364's `forbidden`, `good_rows` and the geometric lemmas named
below, 356's `Model`, `Long` and `comparison`, 354's definitions with `formulas` and `separated`, and C4.109's
`all_arcs` as their sources state them. **Must not state**: the count of surviving children, or any matching
between the two counts. It must not state the number of complete units in a long parent, the repeat losses, the
induction, or the positive start. It must not claim content at a reachable size. It must not present the
exceptional count B/(2T²) as o(B) at fixed T. It must not say anything about conjecture 4 beyond "open".

## Q9. Anything that should stop the recording

Nothing. The Lean scan of brief rule 5 (`#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`,
`extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`) finds no hit in the six
modules. `reproduce.sh` builds the chain in a `mktemp` directory and fetches the three earlier pull requests'
commits from the repository itself. It audits with `#print axioms` and runs `check.py`. Nothing else in it.

## Points for every pull request

1. **Derive first**: `B/FIRST.md` (written before the proofs). It gives the same two counts, the same 12b/T
   error on each side, a = 2/3 as the worst slope, and T > 45000 as the limit. It differs only in leaving the
   curvature constant open (366: 64 on the fast side, 364: 128/5 on the slow side).
2. **End statements in ordinary mathematics**: as under "Verdict" and Q3. All subtractions are real ((v:ℝ) − u
   − #D). #D counts all of D, inside the cut or not (weaker than D ∩ [u, v), harmless). A is real, so r is "the
   next digit" only for integral A + j (notes: "For integer P"). `a` is fixed by z, since "∀ a, slope q z = a →"
   means a = slope q z. T = 0 is excluded (0 < T); B > 0 follows from Row. Nothing differs from the notes. The
   notes' "same hypotheses at b, B" for the second row means Row and C + N ≤ B only: no Block is required there.
3. **Constants and thresholds**: Q4. (32·60000⁴)⁵ = 2^25·6^20·10^80 has 104 digits, ≈ 1.2268·10^103.
   `allowed_lower` says more than the trivial bound only if 39/50 > 12/T, i.e. T ≥ 16, so only from
   b ≥ (32·16⁴)⁵ = 2^105 ≈ 4.06·10^31. This is not C4.109's 6.4·10^29: the factor p_a ≤ 39/50 raises T from 13
   to 16. `joint` says something only from ≈ 1.2268·10^103.
4. **Tests**: Q1 and Q6. Both powers; both ends of the slope band (first and last admissible parent); B = 1600
   (the smallest allowed) and b < B; cuts at both ends and in the middle; the ties fract = lo, fract = hi and
   fract = 0 (integral heights). No decision fell within 10^−40 of a tie other than those set exactly.
5. **Changes that must fail**: eleven, in the table of Q4. Eight fail exactly, one has room, two are not decided.
6. **Controls of check.py**: Q6. Every number reproduced.
7. **Against C4.38 §2**: Q7.
8. **Rules of the claim**: Q5. All five met.
9. **Record and limits**: Q8.

## Specific points of the assignment paragraph

- The `Long` predicate is 356's, unchanged: yes (Q5).
- One exceptional set for all cuts and slopes of a parent: yes. In `joint` there is one E per fast row and one F
  per slow row, with 2T²(#E + #F) ≤ B, as the paragraph says (B/(2T²) together).
- `surplus`/`cancellation` exactly over 2/3 ≤ a ≤ 1: the worst a is 2/3, slack b/7500 − 6818/75 (Q4).
- No independence of the two digits is used: confirmed.
- The threshold in digits: 104 digits (Q3, point 3).
- The assignment's reading against the Lean text: all lines agree (F ≥ p_a(v − u − #D) − 12b/T − 64; `lower`
  weighted; `joint` with T ≥ 60000, #D ≤ 3b/10, v − u ≥ b·d(a) − 2; exceptions B/(2T²) in sum; threshold
  (32·60000⁴)⁵). Two differences. "C4.109's limit is inherited" holds only for the threshold, and the content
  begins later, at 4.06·10^31 (point 3). The notes' "C4.109's regularity" is 364's definition `Regular`, whose
  content is C4.109's `all_arcs` for one row.
- Imported statements used, with their modules. C4.109: `Grid`, `value` (PIParents), `Arc` (PIEndpoints),
  `all_arcs` (PIAll, through `good_rows`). 354 (MTTest): `depth`, `left`, `right`, `rate`, `accept`, `formulas`,
  `separated`; its hypotheses 2/3 ≤ a ≤ 1 and |−2ε| ≤ 1/10 are met with ε = 16/B ≤ 1/100. 356: `unit`, `Model`,
  `Long`, `hit`, `end_mem` (CUModel); `comparison` (CUCompare, needing `Model` and ε ≤ 1/20: met); `slope`,
  `graph`, `speed`, `derivative` (CUPowers, needing 0 < bB and the point in [1/8, 1]: met by `within` and
  `sample_mem`). 364: `Row`, `segment`, `origin`, `of_grid`, `scale_pos`, `within`, `sample_mem`, `drift_bound`
  (SCSlope); `increasing_graph`, `chord` (SCGraph, r < b, 0 < x ≤ 1: met); `miss`, `miss_arc`, `at_edge` (SCGap);
  `Regular`, `good_rows`, `weight`, `at_origin` (SCWeighted); `small_drift`, `weight_bound` (SCRecord); `mask`,
  `mask_weight`, `bad`, `forbidden` (SCMask). 366 uses `forbidden`, not `slow_units` directly. Without 364's
  `forbidden`, `joint` falls. Without 364 at all, everything falls except `cancellation` and `surplus`. Without
  356, everything from `freeze` on falls. Without C4.109, `allowed_lower` and `joint` fall, and `lower` stands with
  `Regular` as its hypothesis.
- Imported statements found false or empty: none. On my runs, 356's `comparison` holds in both directions with
  ε = 16/B, and 364's slope drift is far below 16/B (at most 1.1·10^−3 at B = 1600).

## What I could not check

The end statements at any size where they have content (above 10^31). The imported statements' proofs, which
are not mine to check. The compile itself, which I did not do (its per-module logs say exit 0; its REPORT.md was absent). Supports on the slow row
is evaluated only at the starts s = 0 and at the integral crossings: for a fixed floor, the length available
falls at rate H ≥ 1, much faster than depth(1/H) can change, so those starts are optimal. It is used only in
the informational F − S.

Rule breaches of my own: none. Nothing of mine is left running on either machine (see the hand-back).
