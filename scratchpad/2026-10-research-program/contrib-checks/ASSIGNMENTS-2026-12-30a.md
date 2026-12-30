# Assignments, 2026-12-30, first batch (pull requests 264, 266, 268; merged 05:44 UTC, public repository at `6ed01ebf`; written 05:47 UTC on 2026-12-30)

Brief: `contrib-checks/BRIEF-CHECK.md`. **These parts of `contrib-checks/ASSIGNMENTS-2026-12-29b.md` are in force
word for word: its opening paragraph (lines 3 to 18: machines and rules, through the section of
`ASSIGNMENTS-2026-12-26.md` it names), its paragraphs on formalisations, on the two referees' methods, on `FIRST.md`
and on the compile report (lines 23 to 47), its section "What is recorded" (lines 49 to 78) and its section
"Verdicts".** Read them first. Other referees share the M4 in this batch: the busy count decides, not this sentence.
The compile report of this batch is `contrib-checks/compile-2026-12-30a/REPORT.md`; if it exists when your verdicts
are written, compare it with your reading and say so; do not wait for it.

| Pull request | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|
| 264 | `delayed-budget` | `NOTES.md` (176), seven Lean modules (444 lines: `SignedCharge` 78, `AverageCharge` 63, `ScheduleCost` 74, `Recurrence` 69, `Iteration` 57, `RecordsBound` 72, `Growth` 31), `check.py` (99), `reproduce.sh` (96) | `contrib-checks/pr264/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr264-a/`, `-b/` |
| 266 | `exceptional-sum` | `NOTES.md` (165), nine Lean modules (521 lines: `BinTail` 58, `OriginalLoss` 63, `SumLoss` 61, `MassRoom` 59, `MassSteps` 44, `MassRecords` 49, `ExponentialCost` 74, `TotalCost` 62, `RemainingMass` 51), `check.py` (136), `reproduce.sh` (107) | `contrib-checks/pr266/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr266-a/`, `-b/` |
| 268 | `initial-potential` | `NOTES.md` (202), ten Lean modules (641 lines: `ZeroLetter` 73, `WordDeficit` 75, `EarlyDeviation` 67, `EarlyWeight` 67, `DepthScale` 60, `InitialAverage` 68, `MassBridge` 48, `ScaleInputs` 74, `InitialRecords` 46, `OrdinaryEmpty` 63), `check.py` (154), `reproduce.sh` (118) | `contrib-checks/pr268/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr268-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written. **Treat
every claim as wrong until you have checked it.**

## What is recorded, in addition

The section "What is recorded, in addition" of `contrib-checks/ASSIGNMENTS-2026-12-29j.md` (its lines 20 to 41) is in
force (C4.50 to C4.62 through the sections it names). Recorded since (entries in `EXPERIMENTS.md`, each refereed
twice and compiled here; read all three entries before the Lean of this batch):

- **C4.63** (pull request 258, `contrib/lumen/indexed-tests/`, namespace `Lumen.Indexed`): the indexed family
  `family n s extra` (bins at every deadline 0 to s with the weighted centre; both word ranges with the ORDINARY
  centre λ_j^n, repeats at weight zero, the denominator not renormalised; b^40 arbitrary extras, unused ones `vacant`;
  N_* = 2(R(s + 1) + R^n + R^(n+1) + b^40) signed slots), `discrepancy` D_j, `bound_iff`, `attained`, `Ready`,
  `inputs`, `indexed_four`. Point (i) of the entry: each word slot carries a standing deviation −(1 − w)λ_j^n.
- **C4.64** (pull request 260, `contrib/lumen/masked-taylor/`, namespace `Lumen.Taylor`): `slot_bound`, `Small`,
  `temperature`, the coefficient `coeff n M` = G_n + (4n + 1)P_nC_n (about 1.827·10^775 at n = 800, M = 4).
- **C4.65** (pull request 262, `contrib/lumen/signed-average/`, namespace `Lumen.Average`): `nu`, `potential`,
  `original`, `bound_T`, `Step`, `six`, `Data`, `fixed_record`, `growing_record`: one step of (6),
  ν_(i+1)V_(i+1)(t) ≤ ν_iV_i(t) + (C/b)ν_j[(1 + |t|D_j)V_j(t)] + 2E, E^N ≤ p^(−i), at t = p^(1/4)(1 + K/b)^(s−u) for
  0 ≤ K ≤ log p/100. Point (i) of the entry: the passage from (6) to (8) needs K ≥ max(1, C) with C = `coeff n M`,
  so log p of about 10^777 at n = 800; the thresholds of C4.65 are not thresholds for (8).

**The three pull requests of this batch are merged and NOT refereed and NOT recorded.** 264 stands on what is
recorded. 266 imports `Growth` of 264 (and through it all of 264). 268 imports `RemainingMass` of 266 (and through
it all of 266 and 264). Each referee has ONE pull request. A referee of 266 or 268 does not referee the earlier
ones: they say exactly which statements of them their pull request uses, with which hypotheses, and which of its
statements would stand if an earlier one were withdrawn. No referee reads `contrib-checks/pr264/`, `pr266/` or
`pr268/` of another pull request.

The open-items file (`OPEN.md`) lists under target B step (2): claimed (7) with the signed maximum and the passage
from (6) to (8) (issue 263: pull request 264), then §6.2 and the sum of the depth steps of §7 with the starting mass
of §2 (claims 265 and 267: pull requests 266 and 268); claimed since and not part of this batch: the lower bound on
the starting mass of C4.36 §2 (issue 269). Conjecture 4 is decided by nothing in this batch, and the contributions
say so. In every report: conjecture 4 is OPEN; C4.55 is on paper, conditional, asymptotic, read here only, and no
stronger word is used for it.

## Pull request 264, `delayed-budget` (claim 263; target B step (2): (7), (8) and the delayed bound)

The notes claim, proved in Lean (31 theorems, namespace `Lumen.Delayed`, on `Schedules` of C4.65 and `Budget` of
`contrib/lumen/offset-words/`): with b = pR, q = K/b, t_i = e^((log p)/4)·(1 + q)^max(s−i,0), A_i = ν_iV_i(t_i),
B_i = A_i − ν_iV_i(t_(i+1)) at positive depths and A_0 = B_0 = 0, L_* = log N_*, c = q(L_* + 2): (`seven`) for
q ≥ 0, q·(tD_j)·V_j(t) ≤ q(L_* + 1)V_j(t) + V_j((1 + q)t) − V_j(t); (`average`) for 0 ≤ t ≤ u, q ≥ 0, γ ≤ q:
γ·ν_j[(1 + |t|D_j)V_j(t)] ≤ q(L_* + 2)·ν_jV_j((1 + q)u) + ν_jV_j((1 + q)u) − ν_jV_j(u); (`error`, `enough`) for
N > 0 and (2b)^N ≤ p^i, E^N ≤ p^(−i) gives 2E ≤ 1/b, with sufficient conditions p ≥ 2, R ≤ p^a, (a + 2)N ≤ i;
(`eight`) for n + 1 ≤ i < s and j = i − n: A_(i+1) ≤ A_i − B_i + B_j + c(A_j + 1); (`iterate`, `fixed`, `growing`)
given A_i ≤ U for 1 ≤ i ≤ d and the conditions of the two records of C4.65 with **max(1, C) ≤ K ≤ log p/100**,
C = `Taylor.coeff n M`: A_m ≤ ((n + 1)U + 1)·exp(mc) for every 0 ≤ m ≤ s; (`exponent`) mc ≤ (K/8)((a + 1)(n +
46)·log p + 2) for R ≤ p^a, p ≥ 5, 8s ≤ b, K ≥ 0. Left by its own account: any estimate of U, the starting mass,
the tail, the sum of §7, the transfer. Points (A by derivation from the sources, B by exact evaluation with programs
of its own written from the recorded text):

- **(a) Statement audit.** Every definition and theorem of the seven modules (`logSlots`, `log_nonneg`, `log_bound`,
  `pair_mono`, `pos`, `monotone`, `nonneg`, `witness`, `seven`; `nu_le`, `nu_nonneg`, `linear`, `point`, `average`;
  `error`, `enough`, `temp`, `ratio`, `rate`, `ratio_nn`, `temp_nn`, `cooling`, `next`, `covers`; `level`, `A`, `B`,
  `level_nn`, `B_nonneg`, `B_le`, `pay`, `eight`; `start`, `iterate`; `earlier`, `fixed`, `growing`; `exponent`)
  beside the recorded sentences they are to replace: (7), (8) and the delayed bound of C4.36 §§6.1 to 6.2
  (`contrib/lumen/offset-words/NOTES.md`) with the temperatures of C4.44 §3.3. Write the record's (7) and (8) out
  and say which Lean statement carries which, term by term. The index convention (the SHORTER depth is i, as in
  C4.65; the record's i is the longer one): check every depth, every temperature index and the lag.
- **(b) (7).** The pairing of the two signs at every test before monotonicity (one sign alone can decrease);
  `witness` (e^(tD_j) ≤ V_j(t) through `Indexed.attained`); the logarithm of the FULL signed slot count N_*,
  padding included: is that the record's count, and what does the record's (7) have in its place; `Offset.charge`
  and `Offset.paired` as the Lean of `contrib/lumen/offset-words/Budget.lean` states them (hypotheses, the range of t
  and q). Is `seven` stated for t ≥ 0 only, and where is that used.
- **(c) The averaged charge.** `average` step by step: raise t to u, raise the coefficient γ to q, apply (7) at u,
  raise the term with q(L_* + 2) to (1 + q)u. Where each monotonicity is used and whether the mass (zero on killed
  paths, no division by the surviving mass) passes through. The roles in `eight`: t = t_(i+1), u = t_(j+1),
  (1 + q)u = t_j, γ = C/b ≤ q = K/b. **The condition max(1, C) ≤ K ≤ log p/100:** is it used exactly there and in
  1/b ≤ c; a witness in formulas that every hypothesis of `fixed` and of `growing` holds together (p, R, s, d, K,
  M, the extras, U, the inverses); what the smallest admissible log p is at n = 800, M = 4 and at the smallest
  growing case, in exact arithmetic.
- **(d) The error.** `error` and `enough`: 2E ≤ 1/b from E^N ≤ p^(−i) and (2b)^N ≤ p^i; the sufficient conditions;
  equality cases; that the E of C4.65's `Step` is the E used here and the N of each record is the record's.
- **(e) (8).** `pay` and `eight`: the first term ν_iV_i(t_(i+1)) is exactly A_i − B_i; the middle term is paid by
  cA_j + B_j; the "+ c" from 2E ≤ 1/b ≤ c. Compare with the record's (8): same recurrence or not, with every
  difference named (the sign and index of the two budget differences, the lag n + 1, the range of i, the clipping
  max(s − i, 0) of the schedule at the top).
- **(f) The iteration.** `Offset.delayed` as Lean states it; `start` ((n + 1)U + 1 from the initial sum of at most n
  terms of B_k plus A_i + 1); `iterate` from i = d to m − 1; first and last lower indices; the convention
  A_0 = B_0 = 0 (where it is used, whether it can make the conclusion false for the real depth-zero object: it is
  stated only for this iteration); m ≤ d; s ≤ d. `earlier`: `Ready` at s − 1 gives `Ready` at every i < s (check
  the direction on the deadline condition). `Family.room` (d ≥ 2000HL) covering n + 1 and (a + 2)N in both rows.
- **(g) Sizes**, exact: N_* and L_* at the smallest admissible sizes; c; the multiplier exp(mc) and the notes'
  bound e^(K/4)·p^(K(a+1)(n+46)/8) with K ≥ C: its logarithm at n = 800, a = 8. What the delayed bound says in
  words at such sizes (the multiplier is far above any power of p that the record's §6.2 names: say what the record
  needs from it in §7, and whether this multiplier can serve there; you do not referee pull request 266).
- **(h) The claim's rules** (issue 263): signs paired at every test; all slots counted in the logarithm, padding
  included; the longer-step temperature on both sides of (6) and the charge at the next temperature of the lower
  depth; the signs of the two budget differences; lag n + 1; first and final indices; zero mass; equal temperatures;
  the projected error not taken as ≤ 1/b without a condition; no claim of the starting estimates, tail, transfer or
  a conjecture result. Met or not, one by one.
- **(i) Your own programs** (exact rationals or rigorous intervals, small cases, on the M4): (7) on deviation
  vectors with both signs, ties, zero deviations and padding; `average` on small weighted families of paths with
  zero-mass paths; (8) from a synthetic step inequality; the delayed recurrence on synthetic sequences against the
  closed bound. Mutants that must fail: L_* without the padding or with the number of unsigned tests; one sign
  only in the monotonicity; the charge at t instead of u; the refund index shifted by one; lag n instead of n + 1;
  c without the "+ 2" or the "+ 1". If a mutant cannot fail on any case you can reach, say why and how much room.
- **(j) The contributed `check.py`** (read, not run): its 1,215 weighted cases and 112 synthetic steps; what is
  tested and what is vacuous; reproduce where your program covers the case: the failing replacement of L_* by
  log 2 (one deviation −10, 2^20 signed slots, t = log 2, q = 1); at p = 2, R = 1, N = 2: E = 1/3 allowed at i = 3
  and too large, equality at i = 4 with E = 1/4.
- **(k) The record.** The sentence the record may state, with every hypothesis named and the sizes; which
  statements of C4.63, C4.64, C4.65 and of `offset-words` it uses; what it must not state: a bound on U, the
  starting estimates, the mass sum of §7, the tail, the transfer, the chain as a whole, an effective threshold,
  content at a reachable size, anything on conjecture 4 beyond "open".

## Pull request 266, `exceptional-sum` (claim 265; target B step (2): the exceptional mass of C4.49 and the sum of the losses of §7)

The notes claim, proved in Lean (24 theorems, namespace `Lumen.Tail`, on `Growth` of pull request 264 and
`MassLoss` of C4.49): (`detect`, `exceptional_le`) at 1 ≤ j ≤ s, `Adjacent.bad` (some bin has spare fraction at
most 1 − 2j/b − 1/10) gives D_j ≥ 1/10 through the bin test at deadline s, so the exceptional mass of C4.49 times
exp(p^(1/4)/10) is at most A_j = ν_jV_j(t_j); (`total_eq`) `Adjacent.originalMass` at any width m ≤ j equals the
unsplit ν_j1; (`small`) 2E ≤ 1/(pb) for N = 1000H, i ≥ (a + 3)N, E^N ≤ p^(−i); (`fixed_drop`, `growing_drop`,
`telescope`, `sum_loss`, `projection_cost`, `fixed_mass`, `growing_mass`) for any U ≥ 0 with A_i ≤ U for
1 ≤ i ≤ d: ν_d1 − ν_s1 ≤ (s − d)·(((n + 1)U + 1)·exp(sc)/exp(p^(1/4)/10) + 1/(pb)); (`fixed_remaining`,
`growing_remaining`) if A_i ≤ pN_* for 1 ≤ i ≤ d then ν_s1 ≥ ν_d1 − 1/(4p), under: p prime, R > 0 coprime to p,
a₀ a unit below p, inverses at every index, e^(2·log p/5) ≤ d ≤ s, s > 0, 8s ≤ b, `Average.Data extra (s−1) n s M`,
max(1, C) ≤ K ≤ log p/100 with C = `Taylor.coeff n M`, 10000·H·L ≤ log p with L = (a + 1)(n + 46), and either
R² ≤ p^15, n = 800, H = 1, a = 8 or R ≤ p^a, H = a + 1, n = (a + 1)((a + 1)² + a + 2) + a + 10. Left by its own
account: the two starting estimates, the root count, the transfer. Points:

- **(a) Statement audit.** Every definition and theorem of the nine modules (`detect`, `floorTemp`,
  `exceptional_le`; `total_eq`, `small`, `total`, `Drop`, `identify`; `loss`, `telescope`, `sum_loss`,
  `projection_cost`; `density_ok`, `inputs`, `ample`; `fixed_drop`, `growing_drop`; `fixed_mass`, `growing_mass`;
  `cubic`, `three`, `room`, `rate_cost`, `size_cost`; `startup`, `cost`; `fixed_remaining`, `growing_remaining`)
  beside the recorded sentences: C4.36 §§2 and 7 (`contrib/lumen/offset-words/NOTES.md`), the exceptional term E_j,
  `Adjacent.bad`, `exceptional`, `originalMass`, `fixed_step`, `variable_step` of C4.49
  (`contrib/lumen/adjacent-draws/`, entry C4.49). Write the record's mass comparison of §7 out and say which Lean
  statement carries which part.
- **(b) The exceptional event.** `detect`: the spare fraction counts the nonzero unused letters of a bin out of ALL
  p; the bin test at deadline s has centre λ_j and that value (`Indexed.bin_center`, `bin_value`) for j ≤ s; hence
  a deviation of at least 1/10 in absolute value, equality included; only an implication (an upper deviation
  alone gives D_j ≥ 1/10 without a bad bin). `exceptional_le`: the temperature t_j ≥ p^(1/4) (`floorTemp`); the
  indicator counted once per root even with several bad bins; the weight kept at the lower root, not normalised.
  Is the event of C4.49's E_j exactly `Adjacent.bad` at the same depth, width and root as the one bounded here.
- **(c) The original mass and the error.** `total_eq` across split widths and inverse representatives
  (`Law.complete`, `Average.lower_agree`, `Law.mass_eq`). `small`: the notes apply `Delayed.enough` and
  `Delayed.error` "with the arithmetic parameter pR ≤ p^(a+1) in place of R": check that this substitution is sound
  (which object is R there, what is concluded: 2E ≤ 1/(pb)), and that the E is the one of C4.49's steps.
- **(d) The steps of C4.49.** `fixed_drop`, `growing_drop`: every hypothesis of `Adjacent.fixed_step` and
  `variable_step` as Lean prints them, one by one, against what is assumed here and what `inputs`, `ample`,
  `density_ok`, `Family.room`, `Family.large` supply (the widths ⌊i/(100H)⌋ and ⌊(i + 1)/(100H)⌋, d ≥ 2000HL,
  100^(2000H) ≤ p³, 20(n + 1) ≤ p, density at least 3/4 from 8s ≤ b). The common lower depth i − n at the first
  and last short depths, at s = d, and across a width jump.
- **(e) The sum.** `telescope`, `sum_loss`, `projection_cost`: the range d ≤ i < s, the lower depths d − n to
  s − 1 − n, the empty sum; the use of the delayed bound of pull request 264 at each j (which statement, with which
  hypotheses; exp(jc) ≤ exp(sc)); the projection total (s − d)/(pb) ≤ 1/(8p); why 1/b per step would not do.
- **(f) The final arithmetic.** `cubic`, `three`, `room`, `rate_cost`, `size_cost`, `startup`, `cost`: X = log p ≥
  10000, L ≤ X; (n + 1)U + 1 ≤ p²N_* for U ≤ pN_*; log N_* ≤ LX; each of (n + 1)U + 1, exp(sc), pb at most exp(X³);
  e^(X/4) ≥ (X/20)^5 ≥ 30X³; hence the exceptional loss per step at most 1/(pb) and the total 1/(4p). Redo it by
  hand with exact inequalities; where does K ≤ log p/100 enter and where K ≥ max(1, C).
- **(g) What the conclusion is.** ν_s1 ≥ ν_d1 − 1/(4p) against the record's conclusion of §7 (its form, its loss
  term, its range of d and s); the hypothesis A_i ≤ pN_* against the record's O(N_*); a witness in formulas that
  all hypotheses hold together; the smallest admissible log p; that the statement allows ν_d1 = 0.
- **(h) The claim's rules** (issue 265): the bin at a live deadline, the one-sided threshold with equality; the
  killed weight at the lower root, no normalising, no bin counted twice; the original weights across changes of
  split width; j = i − n at the first and last short depths, s = d, a width jump; the error of both projections
  small after summation; no claim of initial estimates, transfer or a conjecture result. Met or not, one by one.
- **(i) Your own programs** (exact rationals, small cases, on the M4): on enumerated roots at small (p, R, j):
  `bad` implies D_j ≥ 1/10 with the family's bin at deadline s (include a case at exact equality, a root with two
  bad bins, a bin with only an upper deviation, R = 1); the exceptional mass against ν_jV_j at a rational
  temperature; `total_eq` at every width and two inverse representatives; the telescoped sum on synthetic step
  inequalities. Mutants that must fail: division by the total mass; a bad bin counted once per bin instead of once
  per root; the bin read at deadline 0 instead of s; the strict threshold; the centre λ_min(j,t) replaced by λ_t.
  If a mutant cannot fail on any case you can reach, say why.
- **(j) The contributed `check.py`** (read, not run): its 4,432 comparisons; its table at j = 3, a₀ = 2:
  (11, 3): 40 killed, 38 surviving bad, exceptional mass 35453/50400, total 2960749/2268000; (13, 4): 31, 138,
  149929/116160, the same total; (17, 4): 44, 93, 353617/698880, 25411753/20966400; (23, 3): 187, 342,
  5243977/4476780, the same total; reproduce every row your program covers (two rows have exceptional mass equal
  to total mass: say why); the error control at p = 2, R = 1, N = 2 (i = 4, E = 1/4 fails the new target; i = 6,
  E = 1/8 meets it with equality).
- **(k) The record.** The sentence the record may state with every hypothesis and the sizes; which statements of
  pull request 264, of C4.49 and of C4.63 to C4.65 it uses; what it must not state: a lower bound on ν_d1, the
  starting potential, a root count, the transfer, the chain as a whole, an effective threshold, content at a
  reachable size, anything on conjecture 4 beyond "open".

## Pull request 268, `initial-potential` (claim 267; target B step (2): the starting potential through the first depth, and both mass records without it)

The notes claim, proved in Lean (38 theorems, namespace `Lumen.Initial`, on `RemainingMass` of pull request 266):
(`initial`, `for_tail`) A_i ≤ e²·N_* ≤ p·N_* for 1 ≤ i ≤ d, under p, R > 0 coprime, n ≥ 1, `Narrow.Windows p R n l r`
for some l, r, log p ≥ 160, n + 1 ≤ d ≤ s, d ≤ 2p^(2/5) (`Short`), 0 ≤ K ≤ log p/100, `coeff n M` ≤ K,
`Average.Data extra (s−1) n s M` and `Compatible extra n M` (the `deficit` of each extra, its depth-zero centre
minus its total weight before the freshness test, at most n²M/p; zero for a weighted centre), pathwise before the
average, with no assumption on the inverses or a₀; and the end statements (`fixed`, `growing` of `InitialRecords`)
ν_s1 ≥ ν_(d₀)1 − 1/(4p) with d₀ = ⌈exp(2·log p/5)⌉, under only: p prime, R > 0 coprime to p, a₀ a unit below p,
inverses at every index, d₀ ≤ s, 8s ≤ pR, 100·`coeff n 4` ≤ log p, and R² ≤ p^15 with n = 800 or R ≤ p^a with
n = (a + 1)((a + 1)² + a + 2) + a + 10; no hypothesis on a starting potential, on extras, on a temperature or on a
projection estimate. Also (`obstruction`): with one empty arity-zero extra of ordinary centre, which is `Ready` for
every M and has deviation −1 on every path, A_i > p·N_* under stated conditions. Left by its own account: the lower
bound on ν_(d₀)1, the root count, the transfer. Points:

- **(a) Statement audit.** Every definition and theorem of the ten modules (`deficit`, `weighted`, `deficit_nn`,
  `zero_loss`, `at_zero`, `later`; `Compatible`, `compatible_weighted`, `vacant`, `word_deficit`,
  `indexed_deficit`; `step_le`, `collect`, `uniform_dev`; `factor_upper`, `odds_upper`, `weight_growth`,
  `early_mass`; `Short`, `firstDepth`, `first`, `scale`, `scale_dev`; `initial_weight`, `signed`, `initial`,
  `for_tail`; `fixed_bridge`, `growing_bridge`; `geometric`, `coeff_lower`, `ready`, `coeff_one`, `scale_input`,
  `plain_data`; `first_pos`, `fixed`, `growing`; `emptyTest`, `empty_ready`, `empty_dev`, `empty_exp`,
  `obstruction`) beside the recorded sentences: the starting estimate of C4.36 §6.2 with C4.44 §3.3 (A_i ≤ O(N_*)
  for the first depths) and the starting mass of C4.36 §2 (`contrib/lumen/offset-words/NOTES.md`,
  `contrib/lumen/low-sampler/NOTES.md`). Write the record's starting estimate out and say what the Lean has in its
  place.
- **(b) Depth zero.** `zero_loss`, `at_zero`, `later`: at depth zero an atom fails the freshness test only through
  a coordinate equal to the digit zero; the loss at most jM/p for arity j (frozen coordinates included); then
  `Absolute.earlier_block` of C4.62 from 0 to i (its hypothesis 2i ≤ b, its constant): |dev_(z,i)| ≤ deficit(z) +
  jM/p + i·2j(M + 1)/p. The depth-zero deviation is the actual one although pull request 264 sets A_0 = 0.
- **(c) The deficits of the family.** `word_deficit`, `indexed_deficit`, `compatible_weighted`, `vacant`: bins
  (weighted centre: deficit zero); both word ranges (ordinary centre: the deficit is the fraction of words with a
  repeated digit at the ORIGINAL denominator, at most n²c/p with c = 1 ordinary, c = 4 narrow, through
  `Narrow.internal`); compare with point (i) of C4.63 (1 − w ≤ n(n − 1)/(2p) and 2n(n − 1)/p); extras by the
  hypothesis `Compatible`. Is `Compatible` a hypothesis the record's extras (C4.44's, of length at most three, with
  weighted centres) meet.
- **(d) The early deviation.** `step_le`, `collect`, `uniform_dev`: |dev_(z,i)| ≤ 2dK/p for i ≤ d from
  2n(M + 1) ≤ `coeff n M` ≤ K, j ≤ n, n + 1 ≤ d: redo each inequality by hand; where `Indexed.inputs` enters.
- **(e) The early weight.** `factor_upper`, `odds_upper`, `weight_growth`, `early_mass`: before letter number
  k < 2d at most k letters of its bin are used; a live factor at most 1 + 4d/p for 4d ≤ p, the zero bin included;
  killed factors zero; mass at most exp(8d²/p) through `Law.next_mass`. Check the cap plays no part.
- **(f) The scale.** `scale`, `scale_dev`, `initial_weight`, `signed`, `initial`: X = log p ≥ 160 and
  d ≤ 2e^(2X/5) give 8d² ≤ p; |t_i| ≤ e^(26X/100) (`Family.schedule_ok`); 4K ≤ e^(34X/100); |t_i|·2dK/p ≤ 1; each
  signed exponential times its path weight at most e²; both signs summed, N_* slots, averaged. Redo by hand.
- **(g) The bridge and the records.** `fixed_bridge`, `growing_bridge`: the two remaining-mass statements of pull
  request 266 with `Short` and `Compatible` in place of their starting hypothesis (which statements, which
  hypotheses pass through). `plain_data`, `scale_input`, `coeff_lower`, `coeff_one`, `ready`, `first`: the choice
  M = 4, K = `coeff n 4`, all extras vacant; "ν_j1 does not depend on the tests": is the ν of the end statement the
  same object for every choice of extras, so that vacant extras may be chosen; `coeff n 4` ≥ 640n³; 10000HL ≤
  100K ≤ X in both rows; d₀ inside [e^(2X/5), 2e^(2X/5)] and d₀ ≥ n + 1. **Read the end statements `fixed` and
  `growing` as Lean prints them and list every hypothesis; is anything still assumed beyond the notes' list.**
- **(h) The obstruction.** `emptyTest`, `empty_ready`, `empty_dev`, `empty_exp`, `obstruction`: an empty
  ordinary-centred extra is `Ready` and has deviation −1 on every path. What this says about the recorded entries
  C4.63 and C4.65 (their statements stand; do any of their recorded sentences need a qualification: an extra with
  an ordinary centre and total weight far below one makes D_j ≥ 1 on every path), and whether the record's own
  extras exclude it.
- **(i) Sizes and satisfiability**, exact: the integer part of 100·`coeff n 4` at n = 800, 13, 1129 (778, 21, 1092
  decimal digits by the notes); a witness in formulas for every hypothesis of `fixed` and of `growing` (p, R, s,
  a₀, the inverses); d₀ and 8s ≤ pR; that the conclusion allows ν_(d₀)1 = 0.
- **(j) The claim's rules** (issue 267): zero at depth zero; frozen and live deadlines; an ordinary extra with zero
  weight; the total mass of atoms against the mass left by the freshness test; the repeat deficit in both word
  families at the original denominator; R = 1 and a narrow class with R > 1; the zero-bin deletion and the cap on
  retained paths, zero on killed paths; no 3^(2d) at d near p^(2/5); the schedule temperature and both signs of
  every slot; the scalar conditions at the intended depth scale; no claim of the lower bound on the starting mass,
  counting, transfer or a conjecture result. Met or not, one by one.
- **(k) Your own programs and the contributed `check.py`** (yours on the M4, exact; theirs read, not run): the
  deviation bound of (b) and (d) and the weight bound of (e) on enumerated paths at small (p, R, n, d) with bins at
  several deadlines, both word ranges, a weighted extra, vacant slots and the empty ordinary extra; A_i against
  e²N_* where a case meets the scale conditions, and how far outside them the bound first fails. Mutants that must
  fail: the deficit left out for the word tests; the denominator after repeat deletion; the zero letter not
  charged; the factor bound 1 + 2d/p; `Compatible` dropped (the empty ordinary extra). Reproduce where covered:
  30 and 360 class and history checks at p = 17, n = 3, R = 1, 2 (all 390 change under the renormalised
  denominator); 9/34 and 5/17 for the two orders at deadlines (0, 1, 4); the signed pairs 2 and 5/2 at t = log 2;
  of 48,705 ordered paths 17,640 surviving, 2,784 legal over the cap, 28,281 illegal.
- **(l) The record.** The sentence the record may state with every hypothesis and the sizes; which statements of
  pull requests 264 and 266 and of C4.62 to C4.65 it uses; what it must not state: a lower bound on the starting
  mass, a root count, the transfer estimate, the chain as a whole, an effective threshold, content at a reachable
  size, anything on conjecture 4 beyond "open".

## The compile (report `contrib-checks/compile-2026-12-30a/REPORT.md`)

The twenty-six contributed Lean modules, unmodified, against our Mathlib, on eventeo in `~/research/compile1228d/`,
by the agent that made it, on top of the contributed modules built there (126 in the common folder after the last
batch; count them and say so if the number differs). READ the three `reproduce.sh` (do not run them or any
contributed script; each offers `lake exe cache get` under a variable: never that; those of pull requests 266 and
268 extract folders with `git archive`: not needed, the folders are merged). The scan of the brief's rule 5 over
the twenty-six files first, and a check that no new module name collides with one already in the common folder.
One file at a time under `flock ~/research/pr-lean.lock`, warnings as errors, each in the foreground with a timeout
under ten minutes, each in a call of its own. Imported built modules (`Schedules` of C4.65, `Budget` of
`offset-words`, `MassLoss` of C4.49 and whatever else the files import): source hashes compared with the working
copy; a module not yet in the common folder is built first, unmodified, and named in the report. Order:
`SignedCharge`, `AverageCharge`, `ScheduleCost`, `Recurrence`, `Iteration`, `RecordsBound`, `Growth`; then
`BinTail`, `OriginalLoss`, `SumLoss`, `MassRoom`, `MassSteps`, `MassRecords`, `ExponentialCost`, `TotalCost`,
`RemainingMass`; then `ZeroLetter`, `WordDeficit`, `EarlyDeviation`, `EarlyWeight`, `DepthScale`,
`InitialAverage`, `MassBridge`, `ScaleInputs`, `InitialRecords`, `OrdinaryEmpty`; then `Check264.lean`,
`Check266.lean`, `Check268.lean`: `#check` and `#print axioms` of every public theorem (31, 24 and 38 by the notes'
counts) and `#print` of every definition and structure. Hold file `~/research/keep-up.compile1230a` first thing; at
the end remove it and run `bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 330 LINES counted with
its blank lines, one section per pull request: exit code, warnings, wall time per file; versions; sha256 of every
file; axioms (one line if all are subsets of the three standard ones, every exception by name); **in full as Lean
prints them, and then in ordinary mathematics: for 264 `logSlots`, `seven`, `average`, `error`, `enough`, `temp`,
`ratio`, `rate`, `level`, `A`, `B`, `eight`, `iterate`, `fixed`, `growing`, `exponent`; for 266 `detect`,
`floorTemp`, `exceptional_le`, `total_eq`, `small`, `total`, `Drop`, `loss`, `sum_loss`, `fixed_mass`,
`growing_mass`, `fixed_remaining`, `growing_remaining`; for 268 `deficit`, `Compatible`, `Short`, `firstDepth`,
`uniform_dev`, `early_mass`, `initial`, `for_tail`, `fixed_bridge`, `growing_bridge`, `fixed`, `growing`,
`emptyTest`, `obstruction`**; every other public declaration in one line; differences from the notes' own accounts.
In the ordinary-mathematics lines check every depth index and every normalisation against the Lean printout before
writing it. Never `lake update`, never `lake exe cache get`, never a `lake build` of Mathlib. Name no other agent's
files or work on that machine. If the harness declines the write of the report, the report is returned as text and
not written another way.
