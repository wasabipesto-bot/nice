# Pull request 358 (`contrib/lumen/first-mass/`, claim 357), referee B

**Verdict: PROVED AS STATED** (`first_mass`, `before_exclusions`, and every inner statement), given pull request
356's `Lumen.CurvedUnits.count` exactly as its Lean source states it (not recorded; taken as given). No error, no
gap. Lean not compiled by me. One reading of the assignments file is wrong: at the split t = 2/3 the slope is
exactly 1 on BOTH pieces, not "1 on one side and 2/3 on the other" (below, point 3 and specific points).

**Statement that may be recorded.** For every natural K ≥ 1 and real b ≥ (700K⁸)², the number of fast units
carrying a long first-level cell (356's `Long`, cutoff d(a) = 0.31 + 0.30/a at the cell's left end), summed over
the whole fast units [k, k+1] with ⌈b/4⌉ ≤ k < ⌊4b/9⌋ (square fast, q = 3/2) and ⌈8b/27⌉ ≤ k < ⌊(199/200)³b⌋
(cube fast, q = 2/3), is at least (337879303/540000000)b − 100b/K − 146; with K = 10⁴ it is at least 0.615b for
b ≥ 4.9·10⁶⁹. No content below b ≈ 9.0·10⁴⁰ (see point 3).

Files (all in `B/`): `FIRST.md` (written before any proof was read), `coef.py`/`.out`, `controls.py`/`.out`,
`count.py`/`.out`, `verify.py`/`.out`, `mutants.py`/`.out`. Computation on the M4 (`nice -n 19`, each run under
a minute); the coefficient on the shared reading machine (under a second, load 0.07).

## Q1. Proved as stated?

Yes, on every case computed and by reading each line. Chain: `rounded` (FMRound) gives `Inward`; `full_piece`
(FMLower) turns `Band` + `Inward` into 356's `Piece`; `count` (imported) gives Σ indicator ≥ Σ rate − 50b/K − 64;
`telescope` (FMSum, from 356's `model`.affine at t = 1) bounds G(A+n) − G(A) ≤ Σ slopes + 16; `ends` (FMLower,
from `slow` = mean value theorem with slope ≤ 1) gives 2n/5 + 19(G(A+n) − G(A))/50 ≥ b·w − 2; `lower`:
b·w − (50b/K + 73) ≤ mass; `as_card` identifies mass with #successful (`sum_boole`); `first_mass` adds the two
pieces; `coefficient` is the exact sum of the weights; `before_exclusions` is arithmetic. Each inequality was
recomputed exactly (Q4, point 3) and each inner statement tested on exact data (point 4). End statements have no
content at sizes within reach; the inner statements (`rounded`, `ends`, `telescope`, `increment`, `slow`,
`band_slope`) hold from b ≥ 20 and were tested there.

## Q2. Is the object the record's object?

Yes. `graph q b x t` = b((x+t)/b)^q is the slow coordinate b·S as a function of the fast coordinate x + t = b·F;
`speed` = q((x+t)/b)^(q−1) is its t-derivative = a = S′/F′ (`sq_slope`: 3t/2; `cb_slope`: 2/(3t)); fast floor =
k = ⌊bF⌋, slow floor = ⌊Y⌋ = ⌊bS⌋ (the first digits of t², t³, floors at boundaries, half-open cells). `Long`:
some r ∈ [0, 1] with r = 0 or Y(r) ∈ ℤ (the two kinds of left end: the unit's own, a slow crossing),
r + d(F(r)) ≤ 1, ⌊Y⌋ constant on [r, r + d(F(r))): exactly "a cell whose fast span is at least d(a(t_J)), t_J its
left end" of §2.1, a tie at the open right end allowed. Checked by a second, independent construction (cells =
intervals between consecutive crossings; `verify.py`): 0 disagreements unit by unit at b = 10³, 10⁴, 10⁵; no unit
holds two long cells (d ≥ 0.61 > 1/2). Wider than the record: b is any real (the record takes integer b).

## Q3. Hypotheses, as the Lean text states them; can they hold; does the record meet them?

`first_mass {K : ℕ} {b : ℝ} (hk : 0 < K) (hb : (700*((K:ℝ)^2)^4)^2 ≤ b)`;
`before_exclusions (hb : threshold ≤ b)`, `threshold = (700*((10000:ℝ)^2)^4)^2` = 4.9·10⁶⁹. Both satisfiable;
the record's "b sufficiently large" meets them. The imported `count` needs `Piece q b A n` (`power q`, b/8 ≤ A,
A + n ≤ b, 2/3 ≤ slope q (t/b) ≤ 1 for all real t ∈ [A, A+n]), 0 < K and the same hb. `full_piece` discharges
them: A ≥ bu ≥ b/8, A + n ≤ bv ≤ b, t/b ∈ [u, v] and `band_slope` (monotonicity of the slope, 356's `signed_gap`
on `domain` = [1/8, 1] of C4.107's `PPCurve`). My own ranges (`coef.out`): piece 1 slope on [3/4, 1], piece 2 on
[400/597, 1] (400/597 = 0.67002); 2/3 is never attained. Other imported items used: `subunit`, `model`
(field `affine`), `derivative`, `signed_gap`, `Long`, `indicator`, `slopes`, `rate`, `depth`.

## Q4. Constants, and changes that must fail

Constants: per piece 64 + (19/50)·16 = 70.08 ≤ 71; + 2 (rounding) = 73; two pieces 146. Actual costs
(`controls.out`): the telescoping excess is +0.1250 (q = 3/2) and −0.1650 (q = 2/3) against the 16 paid; the
largest endpoint loss over 20 ≤ b ≤ 20000 (integers) and b = N/7 ≤ 1000 is 1.4140 (1.4323 on the grid b = N/1000 of `mutants.py`), supremum by my derivation
2/5·2 + (19/50)(3/4 + 1) = 293/200 < 2. So 132 would do given `count`; 146 has room. Coefficient: own value
337879303/540000000 = 0.6257024 (`coef.out`), equal. Last step: 0.615b needs b ≥ 207854.9 only.
Changes (`mutants.out`), nine:
1. `increment` without +16/b: FAILS exactly (q = 3/2, b = 20, x = 5: excess 3.634·10⁻²); holds for q = 2/3 (room).
2. `telescope` with 0 for 16: FAILS (band 1, b = 1000: excess 0.1248); 1/4 holds there.
3. `ends` with 7/5 for 2: FAILS at b = 4021/200 (q = 3/2, loss 1.400313); 2 → 293/200 holds (room).
4. `Band` without `gap`: `rounded` FAILS (u = v = 4/9, b = 41/2: ⌈bu⌉ = 10 > ⌊bv⌋ = 9).
5. `rounded` with b ≥ 9 for b ≥ 20: FAILS (u = 61/180, v = 79/180, b = 9: 61/20 and 79/20 enclose no integer);
   b ≥ 10 holds on the tested grid: 20 has room.
6. Bands across the split: Band(3/2, 1/4, 1/2) fails `last` (slope 1.0607), Band(2/3, 1/4, v₂) fails `first`
   (1.0583). Band(2/3, 8/27, 1) holds: room at the right end.
7. Outward rounding: `Inward.high` FAILS (b = 1000, band 1: ⌈4000/9⌉ = 445); 1939 of the 1968 control spans.
8. `lo`, `hi` of `Band` dropped: cannot fail; they follow from `first`/`last` (u ≥ 16/81 resp. 8/27, v ≤ 4/9
   resp. 1). Room: redundant hypotheses.
9. `before_exclusions` with 0.616: not derivable (c − 1/100 = 0.6157024); the statement itself not decided.
   The record's coarser 0.608 would give only 0.598 < 0.615: the 2F′/5 term is needed.

## Q5. The rules of the claim

Taken from the assignments' paragraph ("an unchecked slope or coordinate range; a wrong crossing of the split; a
dropped endpoint cost; integer endpoints; room for 0.007b after a loss of 0.6b"):
- Slope/coordinate range: met. `Piece.bounds` on the whole real interval [A, A+n], from slopes at the band ends
  and monotonicity; u ≥ 1/8, v ≤ 1 keep (t/b) in `domain`.
- Crossing of the split: met. Piece 1 units lie in x ≤ ⌊4b/9⌋, i.e. t ≤ 2/3; piece 2 units in x ≥ ⌈8b/27⌉,
  t ≥ 2/3; the slope is 1 on both sides there and lies in [2/3, 1]. The end statement is a sum of two cardinals;
  disjointness across the split is not used here (it is 360's matter).
- Endpoint cost: met (2 per piece in `ends`, 16·19/50 in `telescope`; both tested, room).
- Integer endpoints: met. `Nat.ceil`/`Nat.floor` give zero loss at an integral end (`Inward` is weak at
  bu ≤ A and A + n ≤ bv, strict at the gaps); 29 spans integral at both ends and 790 ties over rational b tested
  without a failure.
- Room: met. 0.615 − 2·(3/10) = 0.015 ≥ 0.007.

## Q6. Controls of `check.py` (read, not run)

Reproduced with my own code, number by number: 1968 inward spans (b = 20..1000, 8·10⁶, 216·10⁶, 4.9·10⁶⁹; two
pieces), 29 integral at both ends, 1939 where outward rounding leaves the band; coefficient and threshold
assertions; the 18 float "slope-sum and endpoint" checks: largest loss 1.120427 (mine at 60 digits: 1.120427).
`check.py` tests rounding and sums only, never `Long`; my `count.py` adds the count itself: #successful/b =
0.6380, 0.6216, 0.62573, 0.62580, 0.62668, 0.62499 at b = 10³, 10⁴, 10⁵, 10⁶, 123457, 999983, against
c = 0.62570 (no decision within 10⁻⁹ of a tie; none redone at 60 digits was needed).

## Q7. Differences from the recorded text

- Explicit constant: lower bound c·b − 100b/K − 146 in place of "tends to ∫_I F′p_a dt".
- Narrower: lower bound only (the upper half of the limit is not given and not needed); level 1 only.
- Narrower: the coefficient is the exact integral 0.62570 (record: ≥ 0.608); the record's "> 0.608" is
  implied.
- Wider: real b.
- The equidistribution route (second-derivative estimate, mesh) of §2.2 is not redone here: it enters through
  356's `count` (and 354, 352).
- No error found.

## Q8. What the record may state, and what it must not

May state the sentence under the verdict, given 356's `count` (and through it 354, 352). Must not state: that the
level-1 count is complete (it is a lower bound), anything about forbidden digits, uniqueness per power,
same-pair repeats, the 0.007b clean count (360), deeper levels, or conjecture 4 (OPEN).

## Q9. Anything that should stop the recording

Nothing in 358. The recording depends on 356's `count` as stated, refereed separately in this batch.

## Point 1. Derive first

`FIRST.md` (before any proof): same coefficient, same hypotheses to discharge; my constant 132 against 146 (the
contribution pays 16 for the telescoping where 1/4 suffices); the slope at the split 1 on both sides.

## Point 2. End statements in ordinary mathematics from the Lean text

first(b) = {i ∈ ℕ : i < ⌊4b/9⌋₊ ∸ ⌈b/4⌉₊ and Long(Y_i, F_i)}, Y_i(t) = b((⌈b/4⌉₊ + i + t)/b)^(3/2),
F_i(t) = (3/2)((⌈b/4⌉₊ + i + t)/b)^(1/2) (real rpow; u, v written (1/2)², (2/3)²); second(b) the same with
q = 2/3, ⌈8b/27⌉₊, ⌊(199/200)³b⌋₊, exponent −1/3. Long(Y, F): ∃ r ∈ [0, 1], (r = 0 ∨ Y(r) = ⌊Y(r)⌋) ∧
r + depth(F r) ≤ 1 ∧ ∀ t ∈ [r, r + depth(F r)), ⌊Y t⌋ = ⌊Y r⌋; depth(a) = (3/10)(1 + 1/a) + 1/100 (closed
[0, 1], half-open right end, weak ≤). `first_mass`: K ∈ ℕ, K > 0, b ∈ ℝ, b ≥ (700(K²)⁴)² ⇒
b·337879303/540000000 − (100b/K + 146) ≤ #first(b) + #second(b). `before_exclusions`: b ≥ (700(10⁴)⁸)² ⇒
(615/1000)b ≤ #first(b) + #second(b). The natural subtraction ∸ is harmless: `rounded` proves ⌈bu⌉ ≤ ⌊bv⌋ for
b ≥ 20. Beside the notes: identical (the notes say "0 ≤ i < B − A", "a tie at the open right end is allowed").
Differences: none.

## Point 3. Constants and thresholds

All recomputed (Q4). `first_mass` says more than the trivial bound 0 only when 100/K < c, i.e. K ≥ 160
(c − 100/160 = 0.0007024), hence only from b ≥ 700²·160¹⁶ ≈ 9.04·10⁴⁰; `before_exclusions` from 4.9·10⁶⁹. Both
thresholds come from 356's `count`; the contribution's own steps need b ≥ 20 (my mutant: b ≥ 10 would do).
Nothing within reach; the inner statements were tested instead.

## Point 4. Tests with my own code

Both powers; every decision exact (rationals for rounding; heights at 60 digits, error < 10⁻⁵⁰): `Inward` on
27722 rational (b, band) pairs, 0 failures, 790 endpoint ties; `ends` on 53684 (b, band) pairs, max 1.4140
(≤ 2); `telescope` excess at 11 values of b on both bands (+0.125 / −0.165); the count of long units at six b
(Q6) with an independent second construction. Both ends of every range: b = 20 (smallest allowed in the inner
steps), the band ends (slopes 3/4, 1, 1, 400/597).

## Point 5. Changes that must fail

Nine (Q4): seven FAIL with an exact instance (1 to 7; 6 for the two split-crossing bands), room
reported for 1 (q = 2/3), 3 (at 293/200), 5 (at 10), 6 (v = 1), 8 (redundant `lo`, `hi`); 9 not decided.

## Point 6. Controls

Q6: all reproduced.

## Point 7. Against C4.38 §2, sentence by sentence

§2.1: "Split I at 2/3; F = t² left, t³ right" — formalised by the two bands (`squares`, `cubes`). "a = S′/F′ =
min(3t/2, 2/(3t))" — `sq_slope`, `cb_slope`. d(a), p_a — from 354 (`depth`, `rate`), used unchanged. "Long if
fast span ≥ d(a(t_J)), t_J the left end" — 356's `Long`, level j = 1 only. The half-unit spans, uniqueness per
grid index across the split, the curved-grid tolerance sentences: not here (356 for the tolerances, 360 for
uniqueness). §2.2: "phases asymptotically uniform …, second derivative estimate …, mesh to zero" — not here;
used through 356's `count`. "Dropping the O(1) cells at the outer ends and the split, #long/b tends to
∫ F′p_a ≥ … > 0.608" — formalised as the LOWER bound c·b − 100b/K − 146 (c the exact integral), ≥ 0.615b from
4.9·10⁶⁹. "At most 2(3b/10) lost …, same-pair repeat …, 0.007b" — not here. Objects: slope ranges [3/4, 1] and
[400/597, 1] ⊂ [2/3, 1]; order: square fast on [1/2, 2/3], cube fast on [2/3, 199/200); alphabet not involved.
Not delivered, as the notes say and as I find: uniqueness, exclusions, repeats, deeper levels.

## Point 8. The rules of the claim

Q5: all five met.

## Point 9. What the record may state (at most ten lines)

In Lean (given 356's `count`): for natural K ≥ 1 and real b ≥ (700K⁸)², the fast units of the two pieces
(⌈b/4⌉ ≤ k < ⌊4b/9⌋, square fast; ⌈8b/27⌉ ≤ k < ⌊(199/200)³b⌋, cube fast) carrying a long first-level cell
number at least (337879303/540000000)b − 100b/K − 146; ≥ 0.615b for b ≥ 4.9·10⁶⁹. Limits: a lower bound at level
one only; no content below about 9·10⁴⁰; the forbidden digits, uniqueness, repeats and the 0.007b clean count of
§2.2 are not included; nothing of §2.3, §2.4; conjecture 4 is open.

## Specific points of the paragraph on 358

- Coefficient from Σp(a) by telescoping (`telescope`, `increment`): correct; recomputed exactly (Q4); the 16
  paid is generous (actual ±0.17).
- Slope and coordinate ranges of 356 on both pieces: met (Q3). **At the split the slope is exactly 1 on both
  sides** (3/2·(4/9)^(1/2) = 1 and 2/3·(8/27)^(−1/3) = 1); 2/3 is not reached on either piece (minima 3/4 and
  400/597). The assignments' reading "1 on one side and 2/3 on the other" is wrong; the notes do not make it.
- Inward rounding and its cost: 2 per piece, tested (max 1.4140, supremum 293/200); 146 = 2·(64 + 7 + 2).
- Fast coordinate: square on piece 1 (q = 3/2: slow = cube), cube on piece 2 (q = 2/3: slow = square).

## Imported statements relied on (356, not recorded; taken as given)

`Lumen.CurvedUnits.count` (CUPiece): `Piece q b A n`, 0 < K, (700(K²)⁴)² ≤ b ⇒
|Σ_{i<n} indicator q b A i − Σ_{i<n} rate(slopes q b A i)| ≤ 50b/K + 64; `subunit` (CUPiece, needs 0 < b,
i < n), `model` (CUUnit, field `affine`: |Y t − (Y 0 + a t)| ≤ 16/b), `derivative`, `signed_gap` (CUPowers,
arguments in [1/8, 1]). Every hypothesis is discharged in 358. I found nothing false or empty in them; the
measured |#Long − Σ rate| per piece was at most 531 at b ≈ 10⁶ (informative only: `count` needs b ≥ 4.9·10⁵·K¹⁶).

## Lean files

Six modules read in full (282 lines). Scan of rule 5: no hit (`#eval`, `run_cmd`, `IO`, `unsafe`,
`initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`,
`opaque`). Lean not compiled by me. The compile report `contrib-checks/compile-2027-01-02/REPORT.md` did not exist
when these verdicts were written (06:04 UTC, `date -u`; its `logs/` empty): no comparison made.
`reproduce.sh` read: a build script (mktemp, git fetch of the public repository's pull heads, lake, lean, the
audit file, `check.py`); nothing beyond building and checking.

## What I could not check

The end statements at their sizes (no content below 9·10⁴⁰); 356's `count` (taken as given); the compile.

## Rule breaches of my own

None. Nothing of mine is left running on the reading machine or the M4.
