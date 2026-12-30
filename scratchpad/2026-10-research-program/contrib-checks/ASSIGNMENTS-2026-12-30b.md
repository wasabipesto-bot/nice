# Assignments, 2026-12-30, second batch (pull requests 270, 272, 274, 276; merged 11:43 UTC, public repository at `a4fe4a59`; written 11:50 UTC on 2026-12-30)

Brief: `contrib-checks/BRIEF-CHECK.md`. **These parts of `contrib-checks/ASSIGNMENTS-2026-12-29b.md` are in force
word for word: its opening paragraph (lines 3 to 18: machines and rules, through the section of
`ASSIGNMENTS-2026-12-26.md` it names), its paragraphs on formalisations, on the two referees' methods, on `FIRST.md`
and on the compile report (lines 23 to 47), its section "What is recorded" (lines 49 to 78) and its section
"Verdicts".** Read them first. Up to five other referees share the M4 in this batch: the busy count decides, not
this sentence. The compile report of this batch is `contrib-checks/compile-2026-12-30b/REPORT.md`; if it exists when
your verdicts are written, compare it with your reading and say so; do not wait for it.

| Pull request | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|
| 270 | `initial-mass` | `NOTES.md` (158), eight Lean modules (542 lines: `ModLifts` 65, `LiftDigits` 66, `DigitTests` 69, `BadChildren` 67, `RootFailures` 78, `EarlyMass` 66, `MassRange` 85, `FirstEstimate` 46), `check.py` (143), `reproduce.sh` (116) | `contrib-checks/pr270/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr270-a/`, `-b/` |
| 272 | `unit-count` | `NOTES.md` (128), five Lean modules (321 lines: `UnitWeights` 71, `UnitResidues` 76, `UnitClasses` 63, `UnitDepth` 64, `UnitUnbounded` 47), `check.py` (84), `reproduce.sh` (111) | `contrib-checks/pr272/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr272-a/`, `-b/` |
| 274 | `first-derivative` | `NOTES.md` (137), seven Lean modules (540 lines: `KLStrip` 101, `KLCoefficient` 66, `KLTelescope` 70, `KLDiscrete` 56, `KLEquality` 98, `KLMean` 72, `KLGrid` 77), `check.py` (101), `reproduce.sh` (33) | `contrib-checks/pr274/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr274-a/`, `-b/` |
| 276 | `second-derivative` | `NOTES.md` (142), seven Lean modules (512 lines: `SDSpacing` 77, `SDBands` 86, `SDDiscrete` 56, `SDMean` 74, `SDVariation` 64, `SDTest` 76, `SDGrid` 79), `check.py` (109), `reproduce.sh` (54) | `contrib-checks/pr276/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr276-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written. **Treat
every claim as wrong until you have checked it.**

## What is recorded, in addition

The section "What is recorded, in addition" of `contrib-checks/ASSIGNMENTS-2026-12-30a.md` (its lines 20 to 37) is
in force (C4.50 to C4.65 through the sections it names). Recorded since (entries in `EXPERIMENTS.md`, each refereed
twice and compiled here; a referee of 270 or 272 reads all three entries before the Lean of this batch):

- **C4.66** (pull request 264, `contrib/lumen/delayed-budget/`, namespace `Lumen.Delayed`): the charge inequality
  (7), the recurrence (8) and the delayed bound A_m ≤ ((n + 1)U + 1)·exp(mc), given a starting bound U through depth
  d and max(1, C) ≤ K ≤ log p/100 with C = `Taylor.coeff n M`.
- **C4.67** (pull request 266, `contrib/lumen/exceptional-sum/`, namespace `Lumen.Tail`): `Tail.total p R v a₀ i`,
  the unnormalised mass ν_i1 (zero on killed paths, denominator p^(i−1)); the exceptional mass and the sum of the
  depth steps of C4.36 §7: ν_s1 ≥ ν_d1 − 1/(4p) given A_i ≤ p·N_* through depth d. A comparison of masses, with no
  lower bound on the starting mass.
- **C4.68** (pull request 268, `contrib/lumen/initial-potential/`, namespace `Lumen.Initial`): the starting
  potential through the first depth; `Short`, `firstDepth` (= ⌈exp(2·log p/5)⌉), `first`, `scale`, `early_mass`
  (mass at most exp(8d²/p)), `coeff_lower` (`coeff n 4` ≥ 640n³); the end statements `Initial.fixed` and
  `Initial.growing`: ν_s1 ≥ ν_(d₀)1 − 1/(4p) with d₀ = `firstDepth p`, under p prime, R > 0 coprime to p, a₀ a unit
  below p, inverses at every index, d₀ ≤ s, 8s ≤ pR, 100·`coeff n 4` ≤ log p, and R² ≤ p^15 with n = 800 or
  R ≤ p^a with n = (a + 1)((a + 1)² + a + 2) + a + 10. A comparison of masses, with no lower bound on the starting
  mass; log p of about 1.83·10^777 in the fixed row, beyond any computation.

(C4.69, recorded with them, is our own text on the events of C4.44 §5; nothing in this batch uses it.)

**The four pull requests of this batch are merged and NOT refereed and NOT recorded.** 270 stands on what is
recorded (it imports `InitialRecords` of C4.68 and `RootPair`). 272 imports `FirstEstimate` of 270 (and through it
all of 270). 274 imports Mathlib only. 276 imports `KLGrid` of 274 (and through it all of 274). Each referee has
ONE pull request. A referee of 272 or 276 does not referee the earlier one: they say exactly which statements of it
their pull request uses, with which hypotheses, and which of its statements would stand if the earlier one were
withdrawn. No referee reads `contrib-checks/pr270/`, `pr272/`, `pr274/` or `pr276/` of another pull request.

The open-items file (`OPEN.md`) lists under target B as left: the lower bound on the starting mass (claim 269: pull
request 270), then the count of classes from the mass (claim 271: pull request 272), the transfer estimate C4.37
(`contrib/lumen/paired-heads/TRANSFER.md`; claims 273 and 275: pull requests 274 and 276, its §§2.1 and 2.3;
claimed since and not part of this batch: the Fourier step of its §2.2, issue 277), effective thresholds, a reading
by a person. Conjecture 4 is decided by nothing in this batch, and the contributions say so. In every report:
conjecture 4 is OPEN; C4.55 is on paper, conditional, asymptotic, read here only, and no stronger word is used for
it.

## Pull request 270, `initial-mass` (claim 269; target B step (2): the starting mass of C4.36 §2 from below, and a lower bound on the mass at every depth)

The notes claim, proved in Lean (33 theorems, namespace `Lumen.Start`): for p > 3 prime, R > 0 coprime to p, b = pR,
any natural v_i with R^i·v_i ≡ 1 mod p^i for every i, a₀ = 2, and ν_i1 = `Tail.total p R v 2 i`: (`failures`) the
fraction of the p^(i−1) roots y = 2 + pa whose 2i digits contain a zero or a repeat is at most (i − 1)(2i + 3)/p
for i ≥ 1, before the cap; (`early`) 1 − (i − 1)(2i + 3)/p ≤ ν_i1 ≤ exp(8i²/p) for 1 ≤ i and 4i ≤ p;
(`first_estimate`) 1 − 3i²/p ≤ ν_i1 ≤ 1 + 8e·i²/p for log p ≥ 160 and 1 ≤ i ≤ d = `firstDepth p`, no upper bound
on R; (`fixed`, `growing`) at EVERY s ≥ 1 with 8s ≤ pR, under `Taylor.coeff n 4` ≤ log p/100 and R² ≤ p^15 with
n = 800, or R ≤ p^a with n = `Family.block a`: ν_s1 ≥ 5/8 and ν_s1 ≥ 1 − 12·exp(−log p/5). Left by its own
account: a count of distinct classes, the transfer, the conjecture. Points (A by derivation from the sources, B by
exact evaluation with programs of its own written from the recorded text):

- **(a) Statement audit.** Every definition and theorem of the eight modules (`liftRoot`, `reduces`, `residue`,
  `slopes`, `square`, `cube`, `cancel`, `cross`; `atDepth`, `child`, `lowPart`, `low_lift`, `prefix_lift`,
  `new_digit`; `first_pair`, `injective_digit`, `diagonal`; `forbidden`, `outside`, `extend`, `old_hit`,
  `rejected`; `bad`, `failure`, `conditional`, `split_root`, `increment`, `loss`, `failures`; `uncapped`,
  `unit_weight`, `early`; `threshold`, `room`, `uniform`, `bounds`, `fixed`, `growing`; `inverse`, `compatible`,
  `exp_upper`, `first_estimate`) beside the recorded sentences they are to replace: the paragraph "Initial depths,
  written proof" of C4.36 §2 and the sentence "From §2, ν_s1 ≥ 1 − o(1)" of its §7
  (`contrib/lumen/offset-words/NOTES.md`). Write the record's starting estimate out (its measure, its d, its slopes,
  its count of excluded choices, its weight bound) and say which Lean statement carries which part.
- **(b) The object.** `failure` is the average of `bad` over a : Fin (p^(i−1)) of `atDepth p R v i (2 + p·a)`: is
  that path the path of `Tail.total p R v 2 i` (same root, same inverse v_i at depth i, same order of letters:
  square first, units first, zeros read), and is `legal x (2i)` the retention test of the record without the cap.
  The denominator p^(i−1) at every depth, i = 1 included.
- **(c) The lifts.** `slopes`, `square`, `cube`, `cancel`, `cross`: at l ≥ 1, y ≡ 2 mod p, Y_t = y + p^l·t: the
  increments p^l·4t and p^l·12t modulo p^(l+1) and the cross equality forcing 8u ≡ 8t; the three coefficients 4, 12,
  8 are units for p > 3 (p = 5 included). The record's slopes are R^(−(l+1))·(2y, 3y²): say how the factor
  R^(−(l+1)) and the offset enter the actual NEW DIGIT of each word (`new_digit`, `lowPart`), and that the statement
  holds for every choice of inverse representatives. `prefix_lift`: all 2l old positions agree on every lift (CRT
  modulo p^l and R^l); check the direction of each congruence.
- **(d) The count 4l + 3.** `first_pair` (digits ≡ 4, 8 at depth one), `injective_digit`, `diagonal`, `old_hit`,
  `extend`, `rejected`: each new digit meets zero or one of the 2l old digits on at most 2l + 1 lifts, the two new
  digits coincide on at most one lift, hence at most 4l + 3 of the p lifts of a legal parent are illegal; no
  independence is assumed and the sets may overlap. Is "at most one lift per test" proved for a test against a
  digit in ANOTHER bin (no lift) and in the same bin (one lift); what happens when 4l + 3 > p.
- **(e) The sum.** `conditional`, `split_root`, `increment`, `failures`: the split a + p^(l−1)·t of the index
  (`Energy.radix`) giving exactly Y_t; an illegal parent charged one (legality is hereditary: say where that is
  proved); Σ_(l=1)^(i−1) (4l + 3) = (i − 1)(2i + 3); i = 1 (no failure).
- **(f) The mass.** `uncapped`, `unit_weight`: before letter number j < 2i every bin count is at most j ≤ 2i ≤ p/2
  when 4i ≤ p, so the cap ⌊p/2⌋ is not reached (redo with p odd), each factor p/(available) is at least one, the
  zero bin included. `early`: the lower side averages weight ≥ 1 on legal paths and ≥ 0 elsewhere; the upper side
  is `Initial.early_mass` of C4.68: its hypotheses as Lean states them against what is assumed here.
- **(g) The first estimate.** `threshold` (from `coeff_lower`), `room` ((i − 1)(2i + 3) + 1/4 ≤ 3d² for i ≤ d),
  `exp_upper` (e^x ≤ 1 + e·x on [0, 1]), `first_estimate`: redo by hand with d ≤ 2p^(2/5), 4d ≤ p, 8d²/p ≤ 1 at
  log p ≥ 160. Compare with the record's ν_i1 = 1 + O(d²/p).
- **(h) Every depth.** `uniform`, `bounds`, `fixed`, `growing`: for s ≥ d through `Initial.fixed` or
  `Initial.growing` of C4.68 (list every hypothesis of those two as Lean prints them and where each is supplied
  here: the inverses, a₀ = 2 a unit below p, d₀ ≤ s, 8s ≤ pR, the coefficient condition, the row); for s ≤ d
  through `early` (4s ≤ p from s ≤ d); 3d²/p ≤ 12·exp(−log p/5) ≤ 3/8. **Read `fixed` and `growing` as Lean
  prints them and list every hypothesis; is anything still assumed beyond the notes' list.** A witness in formulas
  that all hypotheses hold together (the notes: R = 1, v_i = 1, s = ⌊p/8⌋): check it.
- **(i) What it gives.** With C4.66 to C4.68: a lower bound on the weighted mass at the last depth with no
  hypothesis on a starting quantity. Say exactly which recorded sentence of C4.36 §7 this is ("ν_s1 ≥ 1 − o(1)"),
  with which range of R and s, and what is still between it and the count of §1 (the weight bound, the passage to
  classes: not this pull request). The smallest admissible log p (exact digits of 100·`coeff 800 4`).
- **(j) The claim's rules** (issue 269): p prime > 3, p coprime to R, the compatible inverse at each depth; the
  first pair separately, p = 5 included; no extension to arbitrary units without both first letters and all three
  slopes; agreement of the entire old prefix on each lift; for l ≥ 1 collisions with zero, each of the 2l old
  digits and the other new digit, overlaps allowed; at most 4l + 3 excluded choices among the p lifts, no
  independence; R = 1 and R > 1 with distinct offsets, changed inverse representatives, l = 1, the last step, an
  empty sum, the cap; direct enumeration against the split by the new root digit with the p^(i−1) denominator; no
  claim of transfer, final count or a conjecture result. Met or not, one by one.
- **(k) Your own programs** (exact rationals, small cases, on the M4): on enumerated roots at small (p, R, i), with
  two choices of inverse representatives: the illegal fraction against (i − 1)(2i + 3)/p; for every legal parent
  the number of illegal lifts against 4l + 3 (find a parent that attains it); ν_i1 exactly against both sides of
  `early`, and how far beyond 4i ≤ p each side first fails; the first pair at every p ≤ 29. Mutants that must fail:
  4l + 2 (the diagonal left out); the root class y ≡ 1 mod p; the cap ignored where it bites; the denominator p^i;
  the weight taken as one on capped paths. If a mutant cannot fail on any case you can reach, say why.
- **(l) The contributed `check.py`** (read, not run): its 50,819 root-depth pairs a row; reproduce where your
  program covers it: the three rows R = 1, 2, 3 (legal parents 995, 1,342, 1,681; parents attaining 4l + 3: 89, 5,
  1; legal paths killed by the cap 17, 10, 8); at p = 17, R = 1, l = 2, y = 138: old digits (4, 8, 15, 11) and
  exactly the eleven failing lifts t ∈ {0, 2, 3, 5, 6, 7, 9, 11, 12, 13, 15}; at p = 7, R = 1, i = 2, y = 23:
  digits (4, 1, 5, 2), legal and over the cap.
- **(m) The record.** The sentence the record may state, with every hypothesis named and the sizes; which
  statements of C4.66 to C4.68 it uses; what it must not state: a count of classes, (Y0), the transfer estimate,
  the chain as a whole, an effective threshold, content at a reachable size, anything on conjecture 4 beyond
  "open".

## Pull request 272, `unit-count` (claim 271; target B step (2): from the mass to distinct classes, and (Y0) on an unbounded family)

The notes claim, proved in Lean (20 theorems, namespace `Lumen.UnitCount`, on `FirstEstimate` of pull request
270): with b = pR and G_s = `classes p R s`, the set of 0 ≤ η < p^s prime to p such that the s low base-b digits of
(R^s·η)² and of (R^s·η)³ are jointly distinct and nonzero: (`fixed_count`, `growing_count`) 5·p^(s−1) ≤
8·4^s·|G_s| for p prime, R > 0 coprime to p, 1 ≤ s, 8s ≤ pR, `Taylor.coeff n 4` ≤ log p/100 and the row (R² ≤ p^15,
n = 800; or R ≤ p^a, n = `Family.block a`); (`y0`) in the fixed row at the exact depth s = ⌊⌊(b + 3)/5⌋/2⌋, with no
depth hypothesis: that count, |G_s| ≥ p^(s−1)/(2·9^s), and a witness; (`original_range`) the same for
p^6 ≤ R ≤ p^7, with p^6 < b; (`unbounded`) for every natural B there are p, R with p > B, b > B, p^6 ≤ R ≤ p^7,
p^6 < b, the count and a witness at that depth (R = p^6 + 1). Left by its own account: a construction, fixed small
p, (X), the transfer, the conjecture. Points:

- **(a) Statement audit.** Every definition and theorem of the five modules (`all_bins`, `bin_bound`, `path_bound`,
  `sample`, `clean`, `clean_count`; `letter`, `good`, `classes`, `eta`, `recover`, `unit`, `distinct`,
  `same_word`, `actual`; `valid`, `extract`, `large`, `fixed_count`, `growing_count`; `depth`, `floors`, `witness`,
  `written`, `y0`, `original_range`; `unbounded`) beside the recorded sentences: the statement of C4.36 §1 and the
  last paragraph of its §7 (`contrib/lumen/offset-words/NOTES.md`), and **(Y0) of `W3/C4-AP.md` §1.1, word for
  word**: write (Y0) out and set `good`, `depth` and the three end statements beside it (η prime to P; y = R^s·η;
  WHICH digits: the s lowest of y² and the s lowest of y³, 2s digits pairwise distinct and nonzero, zeros of padding
  read; L = ⌊(b + 3)/5⌋, s = ⌊L/2⌋; "wanted: infinitely many b with P < b^(1/6)").
- **(b) `letter` and `good`.** `letter b z j` = ⌊z^e/b^⌊j/2⌋⌋ mod b with e = 2 for even j and 3 for odd j, for
  j < 2s: every one of the 2s digits, the last cube digit included, tested against zero and against ALL earlier
  positions (cross-word repeats included). Natural-number division and powers: any truncation.
- **(c) The weight bound.** `all_bins`, `bin_bound`, `path_bound`: `Bins.falling` as Lean states it (p^k ≤
  2^k·(m)_k for m ≥ p − 1, k ≤ ⌊p/2⌋: redo by hand, the zero bin with m = p − 1 included); the bin counts sum to 2s;
  hence weight at most 4^s on every path, zero on illegal and on capped paths. The record has 3^(2s).
- **(d) From mass to roots.** `clean_count`: from ν_s1 ≥ 5/8 with the FULL denominator p^(s−1): at least
  5p^(s−1)/(8·4^s) legal root indices (a legal path over the cap is counted as legal: say why that is harmless for
  the conclusion). Which statement of pull request 270 supplies 5/8, with which hypotheses; that the v of
  `Tail.total` at depth s is the c = v_s of `sample`.
- **(e) From roots to classes.** `eta`, `recover`, `unit`, `distinct`, `same_word`, `actual`, `valid`, `extract`:
  η = v_s·(2 + pa) mod p^s; R^s·η ≡ 2 + pa mod p^s; η prime to p; injective on 0 ≤ a < p^(s−1), s = 1 included;
  the path's word against the digits of (R^s·η)^e: both ≡ 0 mod R^s and ≡ y^e mod p^s, so equal modulo b^s (the
  path representative is R^s·(v_s·y^e mod p^s): check both congruences and the range); every position j < 2s
  identified with `letter`. Independence of the inverse representative.
- **(f) The depth.** `depth`, `floors` (b ≥ 8: s ≥ 1 and 8s ≤ b), `large`, `witness`, `written` (5/(8·4^s) ≥
  1/(2·9^s)), `y0`, `original_range` (R² ≤ p^14 ≤ p^15; p^6 < b): redo each by hand; p > 3 from the coefficient
  condition. **Read `y0`, `original_range` and `unbounded` as Lean prints them and list every hypothesis.**
- **(g) (Y0).** Does `unbounded` answer (Y0) as C4-AP §1.1 poses it (existence of η at infinitely many b with
  P < b^(1/6), P = p ≥ 3, gcd(P, R) = 1)? What does the application of C4.36 §8 and Theorem TZ of C4-AP need
  beyond it (the three-part shape b = P₁P₂Q and its size conditions): does `y0` or `fixed_count`, which allow EVERY
  R coprime to p with R² ≤ p^15, cover the bases of §8 directly, and what would still be missing there. The notes
  say the family R = p^6 + 1 need not be three-part: say what follows and what does not.
- **(h) Sizes.** The smallest admissible log p (100·`coeff 800 4`, about 1.83·10^777); the size of b and of s
  there; that nothing here is a construction or reaches a base a computation can hold.
- **(i) The claim's rules** (issue 271): p prime > 3, R positive coprime to p, a₀ = 2, s ≥ 1; the full p^(s−1)
  denominator and the actual capped weight; 2^(2s) per path through `Bins.falling`; an injection on the retained
  roots into least residues modulo p^s, coprimality, every low digit of (R^s·η)² and (R^s·η)³ checked directly,
  zeros, cross-word repeats and the last position included; small primes with p = 5, R = 1 and nontrivial R,
  changed inverse representatives, depth one, the exact two floors and 8s ≤ pR; exhaustive unit counts against the
  restricted image and direct rational weights; no claim about (X), transfer or a conjecture. Met or not, one by
  one.
- **(j) Your own programs** (exact, small cases, on the M4): G_s by direct division of the two actual powers for
  every unit η at small (p, R, s); the image of the restricted roots (the units with R^s·η ≡ 2 mod p) and its legal
  part against G_s in that slice; two inverse representatives; the exact mass against the count inequality where
  the mass is at least 5/8; the two floors for every 8 ≤ b ≤ 10000. Mutants that must fail: the denominator p^s;
  weight bound 2^s; the last cube digit not read; zero allowed; repeats tested inside each word only; η not
  required prime to p; the square and cube positions swapped. If a mutant cannot fail on any case you can reach,
  say why.
- **(k) The contributed `check.py`** (read, not run): p = 5, 7, 11, 13, 17, R = 1 to 4, s = 1 to 4 (80 cases, 16
  at the exact depth); reproduce where covered: 171,721 good classes of 518,976 units; 38,480 restricted indices
  with 14,189 legal images; 6,484 paths with a zero, 15,102 with a cross-word repeat, 3,557 first failing on the
  final digit, 361 legal paths killed by the cap; mass at least 5/8 in 59 cases.
- **(l) The record.** The sentence the record may state for (Y0) and for the count of C4.36 §1, with every
  hypothesis and the sizes, and the level words (proved in Lean, for which bases); which statements of pull
  request 270 and of C4.66 to C4.68 it uses; what it must not state: (X), an all-pass rectangle, the transfer
  estimate, fixed P = 3, the chain as a whole, an effective threshold, content at a reachable size, anything on
  conjecture 4 beyond "open".

## Pull request 274, `first-derivative` (claim 273; target B step (3): the first estimate of C4.37 §2.1)

The notes claim, proved in Lean (37 theorems, namespace `Lumen.KL`, on Mathlib only), with e(t) = exp(2πit) (`wave`),
q(t) = cos(πt)/sin(πt), 0 < δ ≤ 1/2, a an integer, sums unnormalised: (`first_difference`) for real f_0, …, f_(n−1)
whose differences f_(j+1) − f_j (j + 1 < n) are monotone in either direction and all lie in the SAME
[a + δ, a + 1 − δ]: |Σ e(f_j)| ≤ q(δ/2) ≤ 2/(πδ); (`first_derivative`) the same for f_j = F(r + jh), h > 0, F
continuous on the closed span, with a monotone derivative g on the open span and h·g in the strip there;
(`shifted_grid`) for R ≥ 0, N > 0, real ξ, integers k, u, v, t_j = (k + j + ξ)/N, F(t) = R(ut² + vt³): if 2u + 6vt
has one sign on the open span of the samples and (R/N)(2ut + 3vt²) stays in the strip there, the sum of e(F(t_j))
is at most 2/(πδ) in modulus; (`admissible`, `sharp`) equality q(δ/2) in the discrete statement at δ = 1/(2m + 1)
with 2m + 1 terms. Left by its own account: the second estimate of §2.1, the resonance count, the sum over the
intervals, (5), any conjecture. Points:

- **(a) Statement audit.** Every definition and theorem of the seven modules (`Inside`, `q`, `edge`, `bound`,
  `angles`, `sine_pos`, `reflected`, `anti`, `q_range`, `sine_floor`, `endpoints`, `strip_self`, `at_least_one`,
  `bound_half`, `explicit`; `wave`, `coeff`, `unit_wave`, `wave_add`, `wave_int`, `half_turn`, `lengths`, `chord`,
  `distance`; `telescope`, `change_sum`, `estimate`; `step`, `pair`, `discrete`, `first_difference`; `turn`,
  `increments`, `admissible`, `wave_at_turn`, `combine`, `sharp`; `point`, `between`, `gap`, `sample_slope`,
  `first_derivative`; `phase`, `speed`, `bend`, `phase_deriv`, `speed_diff`, `speed_order`, `spanGrid`, `on_grid`,
  `shifted_grid`) beside the recorded sentences: the first paragraph of C4.37 §2.1
  (`contrib/lumen/paired-heads/TRANSFER.md`) and each place of its §§2.2 and 2.3 that applies it ("Apply the first
  estimate of §2.1 elsewhere"; "Off (3) the first estimate of §2.1, split at the vertex, gives |S_J(k)| ≪
  1/(Nwδ)"). Write the record's statement out with its phase, its variable of summation and its notation of §1
  (R_*, β = R_*/N, the grid t = (j + ξ)/N, the phase k·z(t) = R_*(ut² + vt³)).
- **(b) The discrete inequality.** By hand: w_j = (1 + i·q(x_j))/2 with x_j = f_(j+1) − f_j − a; w_j·z_(j+1) =
  (w_j − 1)·z_j; the summation by parts as `telescope` states it (its length parameter is n − 2; the last summand);
  both endpoint coefficients at most B = 1/(2·sin(πδ)); the variation at most q(δ) by monotonicity and the range
  of q on the strip; 2B + q(δ) = q(δ/2); q(δ/2) ≤ 2/(πδ) from x ≤ tan x. n = 0, 1, 2; equality at both strip
  boundaries; both directions; the index ranges of the two hypotheses (differences for j + 1 < n, monotonicity for
  j + 2 < n): is every consecutive pair of differences covered. Is the bound independent of n and of a.
- **(c) Equality.** `turn`, `admissible`, `sharp`: m increments δ then m increments 1 − δ, 2m + 1 terms, δ·(2m + 1)
  = 1: the modulus is exactly q(δ/2). Redo for m = 1 by hand and for m up to 50 in high precision.
- **(d) The derivative form.** `point`, `between`, `gap`, `sample_slope`, `first_derivative`: the mean value point
  of each increment lies strictly inside its own unit of the grid, so the points are ordered and monotonicity of g
  on the OPEN span passes to the increments; no derivative at an endpoint and no sample beyond the last is used;
  n ≤ 1 (the span is empty). The strip is on h·g, the increment scale.
- **(e) The grid.** `phase`, `speed`, `bend`, `phase_deriv`, `speed_diff`, `speed_order`, `spanGrid`, `on_grid`,
  `shifted_grid`: with x the index and t = (x + ξ)/N the derivative of F(t) in x is (R/N)(2ut + 3vt²): the strip is
  on the derivative in the INDEX variable, as the record's β(2ut + 3vt²); `spanGrid` is the open interval between
  the first and the last sample; the sign condition on 2u + 6vt gives monotonicity of the derivative. Is this the
  statement the record applies on each side of the vertex t₀ = −u/(3v), and does a partition interval J with its
  Nw + O(1) points fit the hypotheses (which δ, which a).
- **(f) Necessity of the hypotheses.** The notes' two families at δ = 1/4 (monotonicity dropped: increments
  alternating 1/4, 3/4; the common strip dropped: increasing increments (2j + 1)/4), each with squared modulus 2m²
  for 2m terms: check them.
- **(g) The claim's rules** (issue 273): 0 < δ ≤ 1/2, equality at both endpoints, both monotonicities; empty and
  singleton sums, constant increments, arbitrary starting phase, integer translates, the last unpaired term; the 2π
  convention; total variation controlled uniformly in the length; one common integer strip (tested by dropping it,
  and by dropping monotonicity); direct sums against the telescoping identity; for the derivative passage the exact
  interval of evaluation with both outer grid points; no branch choice of a phase; no claim of the second
  derivative estimate, (5) or a conjecture result. Met or not, one by one.
- **(h) Your own programs** (on the M4; exact rationals for the hypotheses, and for the sums interval arithmetic or
  decimal arithmetic of at least 50 digits written by you, with the error stated): direct sums against q(δ/2) for
  monotone sequences in one strip in both directions, with integer translates, starting phases, boundary equality
  and constant increments, lengths 0 to 200; the summation-by-parts identity term by term; the equality family; the
  two failing families of (f); shifted grids with negative k, non-integer N and ξ ≠ 0 on both sides of a vertex.
  Mutants that must fail: the bound q(δ) in place of q(δ/2); 1/(πδ); a strip that crosses an integer; monotonicity
  dropped; the last term dropped from the identity. If a mutant cannot fail on any case you can reach, say why.
- **(i) The contributed `check.py`** (read, not run): its 19,152 comparisons with tolerance 10^(−9) (17,280
  sequences, eight equality cases, 1,864 grids) and 54 empty or singleton tests; what is tested and what is vacuous.
- **(j) The record.** The sentence the record may state (the first estimate of C4.37 §2.1 in Lean with the constant
  2/(πδ), in the discrete form, the derivative form and on the shifted grid), with every hypothesis; what it must
  not state: the second estimate, the resonance count of §2.2, (2), (5) or (1) of C4.37, any threshold, the chain
  as a whole, anything on conjecture 4 beyond "open".

## Pull request 276, `second-derivative` (claim 275; target B step (3): the second estimate of C4.37 §2.1 and the piece bound of §2.3)

The notes claim, proved in Lean (24 theorems, namespace `Lumen.Second`, on `KLGrid` of pull request 274), with
S = Σ_(0≤j<n) e(f_j), m = max(n − 1, 0), d_j = f_(j+1) − f_j: (`discrete`) for 0 < μ ≤ 1/4, V ≥ 0, d_i − d_j ≤ V
for all i, j < m, and either all d_(j+1) − d_j ≥ μ or all d_j − d_(j+1) ≥ μ: |S| ≤ 1 + 4(V + 2)/√μ; (`simple`)
|S| ≤ n; (`variation`) the same bound for f_j = F(r + j), F continuous on [r, r + m], F′ = g and g′ = h on the open
span, μ ≤ |h| and g(x) − g(y) ≤ V there; (`small_span`) 13/√μ when V = 1; (`second_derivative`) for ANY μ > 0,
C ≥ 1, M ≥ max(1, m) and μ ≤ |h| ≤ Cμ on the open span: |S| ≤ 4CM√μ + 9/√μ; (`grid_sum`) for integers k, u, v,
real ξ, R, N, B > 0, t_j = (k + j + ξ)/N, f_j = R(ut_j² + vt_j³), if B ≤ |2u + 6vt| ≤ U on the open span of the
samples and RB/N² ≤ 1/4, m/N ≤ w, (R/N)·w·U ≤ 1: |S| ≤ 13N/√(RB). Left by its own account: the partition, the
resonance count of §2.2, the near-vertex argument, the sum over pieces, thresholds, the transfer. Points:

- **(a) Statement audit.** Every definition and theorem of the seven modules (`inc`, `Gaps`, `Span`, `Rising`,
  `across`, `ordered`, `separated`, `hull`, `narrow`, `simple`; `middle`, `fibre`, `band`; `floors`, `charged`,
  `discrete`; `fixed_sign`, `secant`, `step_value`; `derivative_gaps`, `derivative_span`, `variation`; `diameter`,
  `small_span`, `second_derivative`; `speed_deriv`, `grid`, `grid_mem`, `speed_range`, `grid_sum`) beside the
  recorded sentences: the second paragraph of C4.37 §2.1 ("if the absolute second derivative is between μ and Cμ
  throughout a length M interval, the sum is O_C(M√μ + 1/√μ) for M ≥ 1", with its sketch) and the first paragraph
  of its §2.3 (the piece bound O(N/√(Λa)) for 0 < a ≤ 1, Λ = R_*K, on a piece where the absolute second derivative
  in j is ≫ Λa/N² with constant sign and the variation of the derivative in j is O(βKw) = o(1))
  (`contrib/lumen/paired-heads/TRANSFER.md`). Write both out in the record's notation and say which Lean statement
  carries which, with the constants.
- **(b) The discrete bound.** `Gaps n μ d` (one fixed direction for all j + 1 < n) and `Span n V d` as Lean states
  them, applied to the increments with length n − 1. By hand with δ = √μ ≤ 1/2: each term with an increment is
  charged to a = ⌊d_j⌋ (negative increments included); inside a fibre the two outer pieces (strict inequalities:
  both boundary equalities go to the middle, δ = 1/2 included) have at most 1 + δ/μ terms each (`narrow`), the
  middle is a run of consecutive indices (possibly empty) and costs at most 2/(πδ) ≤ 1/δ through
  `KL.first_difference` (which differences does the middle sum use, and are they all in the strip: the last index
  of the run); 2(1 + 1/δ) + 1/δ ≤ 4/δ; at most V + 2 floors are attained (`floors`: across empty fibres); the last
  term costs one. Disjoint coverage of all n terms, each once. n = 0, 1, 2.
- **(c) The derivative form.** `fixed_sign` (Darboux: h has one sign because |h| ≥ μ > 0 on an interval),
  `secant`, `step_value`, `derivative_gaps`, `derivative_span`, `variation`: the second difference d_(j+1) − d_j
  equals g(z + 1) − g(z) at ONE interior z (the mean value theorem applied to F(z + 1) − F(z) on [x, x + 1]) and
  then h(t) for a t in (z, z + 1): the gap with constant one; where every point used lies (inside the open span for
  j + 2 < n; no sample beyond the last); the diameter of the increments through `KL.sample_slope`. The notes say
  separate mean value points for two increments would not do: say why.
- **(d) The test.** `diameter` (g(x) − g(y) ≤ MCμ), `small_span`, `second_derivative`: for μ ≤ 1/4: 1 + (MCμ +
  2)·4/√μ ≤ 4CM√μ + 9/√μ; for μ > 1/4: n ≤ M + 1 ≤ 2M ≤ 4CM√μ. M ≥ max(1, m) as Lean states it (`hn`, `hM`).
  Compare with the record's cutoff μ ≥ 1/16 and its O_C.
- **(e) The grid.** `speed_deriv`, `grid`, `grid_mem`, `speed_range`, `grid_sum`: in the index variable the first
  and second derivatives are (R/N)(2ut + 3vt²) and (R/N²)(2u + 6vt); μ = RB/N²; the difference of two speeds is
  (R/N)·(t₁ − t₂)·(2u + 6v·(t₁ + t₂)/2), at most (R/N)·w·U ≤ 1 in absolute value; 13/√μ = 13N/√(RB). Set the three
  finite hypotheses beside the record's §2.3 (R = R_*, B = cKa, U = C′K: RB/N² ≤ 1/4 against "√Λ/N = o(1)";
  (R/N)wU ≤ 1 against "O(βKw) = o(1)"; m/N ≤ w against a piece of a partition interval): does a piece of the record
  meet them for large b, and is the constant sign of the second derivative, which the record assumes, needed as a
  hypothesis in the Lean (it has B ≤ |2u + 6vt| on an interval).
- **(f) The use of pull request 274.** Exactly which statements (`first_difference`, `sample_slope`, `wave`,
  `point`, `between`, `phase`, `speed`, `bend`, `spanGrid`, others), with which hypotheses; which statements of 276
  would stand if 274 were withdrawn.
- **(g) The claim's rules** (issue 275): μ positive; the trivial estimate at large μ; the split at distance √μ from
  an integer with both boundary equalities, both directions, negative values, jumps over empty bands; disjoint
  coverage of the actual terms; a bound in terms of the range even across many integer crossings; the last unpaired
  term charged once; zero, one and two samples; constant curvature of either sign; changes of origin; the 2π
  convention; direct sums against the pieces on explicit phases, resonant ones included; for real derivative input
  the spacing proved with no extra interval beyond the extreme samples; no claim of the resonance count, full
  transfer or a conjecture result. Met or not, one by one.
- **(h) Your own programs** (on the M4; exact rationals for hypotheses and partitions, and for the sums interval
  or decimal arithmetic of at least 50 digits written by you, with the error stated): `discrete` on sequences with
  gaps exactly μ and larger, both directions, negative increments, increments on the split boundaries a + δ and
  a + 1 − δ, δ = 1/2, jumps over empty fibres, n = 0 to 300; the partition (fibres, three pieces, last term) term
  by term; quadratic phases αj²/2 + βj of both signs, with integer linear perturbations and changes of origin,
  against `second_derivative`, on both sides of μ = 1/4; grids at small parameters against 13N/√(RB). Mutants that
  must fail: 3/δ a band; V + 1 floors; the last term not charged; non-strict outer pieces (a boundary term counted
  twice); the bound without the condition μ ≤ 1/4; a gap that changes direction. If a mutant cannot fail on any
  case you can reach, say why and how much room the constant has.
- **(i) The contributed `check.py`** (read, not run): its 1,024 sums (504 in the large regime, four grids, 616
  exact integer differences, 22 boundary hits), tolerance 10^(−8); what is tested and what is vacuous.
- **(j) The record.** The sentence the record may state (the second estimate of C4.37 §2.1 with the constants
  4CM√μ + 9/√μ, and the piece bound of §2.3 with 13N/√(RB) under three finite inequalities), with every hypothesis;
  which statements of pull request 274 it uses; what it must not state: the partition, the resonance count, the
  near-vertex argument, the sum over pieces, (2), (5) or (1) of C4.37, any threshold, the chain as a whole,
  anything on conjecture 4 beyond "open".

## The compile (report `contrib-checks/compile-2026-12-30b/REPORT.md`)

The twenty-seven contributed Lean modules, unmodified, against our Mathlib, on eventeo in `~/research/compile1228d/`,
by the agent that made it, on top of the contributed modules built there (152 in the common folder after the last
batch; count them and say so if the number differs). READ the four `reproduce.sh` (do not run them or any
contributed script; each offers `lake exe cache get` under a variable: never that; those of pull requests 272 and
276 fetch or extract another pull request with git: not needed, the folders are merged). The scan of the brief's
rule 5 over the twenty-seven files first, and a check that no new module name collides with one already in the
common folder. One file at a time under `flock ~/research/pr-lean.lock`, warnings as errors, each in the foreground
with a timeout under ten minutes, each in a call of its own. Imported built modules (`InitialRecords` of C4.68,
`RootPair` and whatever else the files import): source hashes compared with the working copy; a module not yet in
the common folder is built first, unmodified, and named in the report. Order: `ModLifts`, `LiftDigits`,
`DigitTests`, `BadChildren`, `RootFailures`, `EarlyMass`, `MassRange`, `FirstEstimate`; then `UnitWeights`,
`UnitResidues`, `UnitClasses`, `UnitDepth`, `UnitUnbounded`; then `KLStrip`, `KLCoefficient`, `KLTelescope`,
`KLDiscrete`, `KLEquality`, `KLMean`, `KLGrid`; then `SDSpacing`, `SDBands`, `SDDiscrete`, `SDMean`, `SDVariation`,
`SDTest`, `SDGrid`; then `Check270.lean`, `Check272.lean`, `Check274.lean`, `Check276.lean`: `#check` and
`#print axioms` of every public theorem (33, 20, 37 and 24 by the notes' counts) and `#print` of every definition
and structure. Hold file `~/research/keep-up.compile1230b` first thing; at the end remove it and run
`bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 330 LINES counted with its blank lines, one section
per pull request: exit code, warnings, wall time per file; versions; sha256 of every file; axioms (one line if all
are subsets of the three standard ones, every exception by name); **in full as Lean prints them, and then in
ordinary mathematics: for 270 `failure`, `loss`, `failures`, `early`, `first_estimate`, `uniform`, `bounds`,
`fixed`, `growing`, `inverse`, `compatible`; for 272 `letter`, `good`, `classes`, `eta`, `sample`, `clean`,
`clean_count`, `actual`, `extract`, `fixed_count`, `growing_count`, `depth`, `y0`, `original_range`, `unbounded`;
for 274 `Inside`, `q`, `bound`, `wave`, `step`, `first_difference`, `between`, `first_derivative`, `spanGrid`,
`phase`, `shifted_grid`, `turn`, `sharp`; for 276 `Gaps`, `Span`, `discrete`, `variation`, `small_span`,
`second_derivative`, `grid_sum`**; every other public declaration in one line; differences from the notes' own
accounts. In the ordinary-mathematics lines check every index range, every denominator and every normalisation
against the Lean printout before writing it. Never `lake update`, never `lake exe cache get`, never a `lake build`
of Mathlib. Name no other agent's files or work on that machine. If the harness declines the write of the report,
the report is returned as text and not written another way.
