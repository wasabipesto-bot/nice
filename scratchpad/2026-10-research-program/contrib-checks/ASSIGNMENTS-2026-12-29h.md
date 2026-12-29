# Assignments, 2026-12-29, eighth batch (pull requests 250, 252 and 254; merged 17:43 UTC, public repository at `352068ec`; written 17:45 UTC on 2026-12-29)

Brief: `contrib-checks/BRIEF-CHECK.md`. **These parts of `contrib-checks/ASSIGNMENTS-2026-12-29b.md` are in force
word for word: its opening paragraph (lines 3 to 18: machines and rules, through the section of
`ASSIGNMENTS-2026-12-26.md` it names), its paragraphs on formalisations, on the two referees' methods, on `FIRST.md`
and on the compile report (lines 23 to 47), its section "What is recorded" (lines 49 to 78) and its section
"Verdicts".** Read them first. Up to five other referees share the M4 today: the busy count decides, not this
sentence. The compile report of this batch is `contrib-checks/compile-2026-12-29h/REPORT.md`; if it exists when
your verdicts are written, compare it with your reading and say so; do not wait for it.

| Pull request | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|
| 250 | `tuple-loss` | `NOTES.md` (192), seven Lean modules (651 lines: `TupleMean` 72, `TupleEvents` 106, `TupleOverlap` 76, `TupleHits` 108, `TupleLoss` 105, `TupleDrift` 78, `TupleRate` 106), `check.py` (182), `reproduce.sh` (77) | `contrib-checks/pr250/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr250-a/`, `-b/` |
| 252 | `every-suffix` | `NOTES.md` (127), two Lean modules (136 lines: `EverySuffix` 73, `AllChoices` 63), `check.py` (90), `reproduce.sh` (46) | `contrib-checks/pr252/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr252-a/`, `-b/` |
| 254 | `matched-bins` | `NOTES.md` (332), six Lean modules (407 lines: `Exposure` 75, `Counting` 68, `Bins` 89, `Sizes` 33, `Grid` 76, `Joint` 66), `check.py` (96), `reproduce.sh` (55) | `contrib-checks/pr254/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr254-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written, and do not
read another pull request's check folder of this batch at all. **Treat every claim as wrong until you have checked
it.**

## What is recorded, in addition

The section "What is recorded, in addition" of `contrib-checks/ASSIGNMENTS-2026-12-29g.md` (its lines 21 to 45) is
in force (C4.50 to C4.56 and what each gives). Recorded since (entries in `EXPERIMENTS.md`; read the entries, they
carry the limits):

- **C4.57** (pull request 246, `contrib/lumen/avoidance-law/`, namespace `Lumen.Avoid`; checks
  `contrib-checks/pr246/`): (5) of C4.36 §5.1 for each slot, |b·u·P − 1| ≤ K_n·(D + 1/p), under `Balanced`,
  `WordTests` and `Windows` as hypotheses that Lean does not derive; K_800 ≈ 10^486.
- **C4.58** (pull request 248, `contrib/lumen/deep-window/`, namespace `Lumen.Deep`; checks
  `contrib-checks/pr248/`): the finite part of Theorem D of our report `W3/C4-FW.md` (C4.55) under the hypothesis
  `Bins`. Both referees named one gap of form: `deep_trial` gives a set E of suffix values built by choice, not
  every zone-L-passing value; the per-value form follows from the stated lemmas and is not a stated theorem.
- **C4.55** (ours): on paper, conditional, asymptotic, read here only. Its third referee report
  (`W3/C4-FW-REFEREE-C.md`) names the two inputs of D6: **Input S** (the per-bin bound of C4.44 §5 on the seeds
  counted in its §6: holds as used; the concentration estimate itself is a sketch in C4.44's notes) and **Input P**
  (C4.43 with C4.44 §7's changes at the modulus p^(2s)·Q^(2δ): holds with the exact threshold log_p Q ≥ 22.063, the
  transfer needing N ≥ b^(0.7606·s)). Conjecture 4 is OPEN.

The open-items file (`OPEN.md`) asks under target A for the per-value form of the trial statement (left of item
A1; claim 251) and for the per-bin concentration of C4.44 §5 written out in full with D6 as one written statement
with explicit o(b) (item A2; claim 253), and under target B step (1) for §5.2 (claim 249). The contributor has since
claimed the two absolute bounds and both discrepancy regimes of (4) (issue 255): not part of this batch. Conjecture
4 is decided by nothing in this batch, and the contributions say so.

## Pull request 250, `tuple-loss` (claim 249; target B step (1): the tuple loss of C4.36 §5.2)

The notes claim, proved in Lean (38 theorems, namespace `Lumen.Tuple`, on `LastHits` of C4.52 and `Avoidance` of
C4.57): under C4.57's hypotheses, with arity at most n and distinct coordinates within each positive-weight atom,
at the step i → i + 1 with j = i − n and A the number of coordinates with deadline > i, the expected loss of the
last pair is within 2·A·K_n·(D + 1/p)/(b·u) + 4·A²·9^(n+1)/b² of the leading term 2·A·H_j/(b·u)
(`expected_loss`; expired letters need not be fresh); `restore` keeps the signed contribution of the centre;
`uniform_drift` gives the third inequality of (4) with the actual mask through the shorter depth, assuming also
u = λ_j, 2(i + 1) ≤ b, initial test discrepancy at most D and every ordinary-centred deadline beyond i, with a
uniform coefficient between 10^770 and 10^771 at n = 800. Left by its own account: the indexed test family, the
large-discrepancy regime, the other two inequalities of (4), the Taylor step, the bound on T. Points (A by
derivation from the sources, B by exact evaluation with programs of its own written from the recorded text):

- **(a) Statement audit.** Every definition and theorem of the seven modules (`av`, `expand` … `const_av`; `live`,
  `allDigits`, `touched`, `live_iff`, `size_all`, `size_live`, `earlier`, `fresh_live`, `frozen`, `survives`,
  `one_letter`, `bounds`; `firstLoss`, `slot`, `two`, `pair`, `overlap`, `meets`, `slot_eq`, `pair_pos`, `caught`,
  `once`; `singleErr`, `pairErr`, `positive`, `pair_nonneg`, `squeeze`, `single_hit`, `slot_hit`, `double_hit`,
  `double_sum`; `leading`, `tolerance`, `tol_pos`, `distinct`, `living`, `atom`, `expected_loss`; `aligned`,
  `active_eq`, `linear_eq`, `restore`, `drift`; `rateK`, `coefficient`, `rate_bound`, `uniform_drift`) beside
  the recorded sentence it is to replace: C4.36 §5.2 (`contrib/lumen/offset-words/NOTES.md`) and C4.44 §3.2
  (`contrib/lumen/low-sampler/NOTES.md`), and the `alive`, `hit`, `lost` of C4.52. Which loss is "the loss of the
  last pair": of which test, at which step, under which draw (C4.51's continued square-first draw from an arbitrary
  frozen legal history?), with which mask; what H_j is; is the leading term the record's.
- **(b) Events and deadlines.** A counts the coordinates with deadline > i (not ≥ i): against C4.44 §3.2; a
  coordinate past its deadline is not required fresh; a tuple already lost; A = 0; a deadline strictly inside the
  block; the lower event avoids the whole tuple and the upper avoids only the named active letter until the final
  pair: is that what `slot`, `pair`, `firstLoss` say and what §5.2 needs?
- **(c) Hits.** `single_hit`, `slot_hit`: C4.57's `estimate_five` applied with which F, z (z ∈ S ∩ F, |F| ≤ n: where
  arity ≤ n and distinctness enter); the factor 2 (two slots); `double_hit`, `double_sum`: C4.53's coarse bound
  4·9^(n+1)/b² summed over which pairs (the term 4·A²·9^(n+1)/b²: count the pairs); `squeeze`: the two-sided
  inclusion and exclusion; the overlap with C4.53 named in the claim.
- **(d) The centred corollary.** `aligned`, `restore`, `drift`, `uniform_drift`: which inequality of (4) of C4.36 is
  "the third", written out; the extra hypotheses one by one (u = λ_j; 2(i + 1) ≤ b; initial test discrepancy ≤ D;
  every ordinary-centred deadline beyond i: the caveat recorded at C4.52); "the actual mask through the shorter
  depth": which mask, which depth. `rateK`, `coefficient`, `rate_bound`: recompute the uniform coefficient at
  n = 800 in exact arithmetic (claimed between 10^770 and 10^771) and set it beside K_800 ≈ 10^486 and 9^801.
- **(e) Sizes.** Relative to the leading term: for which b, p, D at n = 800 does `expected_loss` have content, and
  `uniform_drift`? Consistent with the record's O(·) at fixed n with constants exp(O(n))?
- **(f) Delivered and left** of target B step (1), in the order a formalisation would proceed; what this rests on.
- **(g) The claim's rules** (issue 249): already lost tuples, no active coordinates, a deadline strictly inside the
  block, both slots hitting different active letters, checked by exact enumeration; the lower event avoids the
  whole tuple and the upper only the specified active letter until the final pair; no freshness requirement on a
  coordinate past its deadline; the overlap with C4.53 accounted for and the stated order of error kept
  (leading term 2·A·H_j/(b·λ_j), error at most exp(O(n))·(D + 1/p)/b); any centred corollary requires all
  ordinary-centred deadlines beyond the step; the indexed family, the Taylor estimate and the bound on T separate.
  Met or not, one by one.
- **(h) Your own programs** (exact fractions, small cases): the continued draw by full enumeration with tuples and
  deadlines; the loss probability against the leading term and the stated error; the cases of (b) and (g); equal
  final offsets; composite R. Mutants that must fail: the factor 2 replaced by 1; the A² term dropped; A counting
  every coordinate; deadline ≥ i in place of > i; u dropped from the leading term; freshness demanded of expired
  letters (does the count change); `uniform_drift` without the deadline hypothesis. If a mutant cannot fail on any
  case you can reach, say why and how much room the bound has.
- **(i) The contributed `check.py`** (read, not run): what it tests, what is vacuous; its numbers (14,928 and
  21,088 positive paths on two histories outside the size conditions; 529 branches in a single-bin grouped
  enumeration under the hypotheses) reproduced where your program covers the same cases.
- **(j) The record.** The sentence the record may state, with every hypothesis named and the sizes; what it must
  not state: the other inequalities of (4), the large-discrepancy regime, the bound on T, (6), the chain,
  conjecture 4.

## Pull request 252, `every-suffix` (claim 251; target A: the per-value form left of item A1)

The notes claim, proved in Lean (7 theorems, namespace `Lumen.Every`, on `DeepTrial` of C4.58): for ANY e below the
depth bound, in the right class modulo p^(2s), whose zone-L window letters at h₀ lie in A (`lowerOK`), there is
exactly one u < b − 1 such that `passes` holds for every public shift h ≡ h₀ (`representative`, `unique`,
`per_value`), with all Q coordinates, at least L^(3δ) good shifts per fibre, every translated prefix; the full set
of accepted candidates has at least L^(s−3δ) members for a normalised unit a (`choices`, `mem_choices`, `count`);
and the converse when L > 0 (`necessary`, `exact_choices`), with an empty alphabet showing why L = 0 is excluded.
Points for both referees:

- **(a) Statement audit** of the seven theorems and three definitions against the gap both referees of 248 named
  (`contrib-checks/pr248/CHECK-A.md`, `CHECK-B.md`) and against what D3 and D6 of `W3/C4-FW.md` need: is
  `per_value` exactly "for every e < p^(3s−3δ) with e ≡ a (mod p^(2s)) and zone-L digits in A at h₀ there is one u
  with `passes` for every h ≡ h₀"; its hypotheses beside those of `deep_trial` (anything added, anything dropped);
  the same `passes`, `joinWindow`, `lowDigits`.
- **(b) Uniqueness and the converse.** `unique`: unique in which sense (u < b − 1 with the residue condition), and
  does the report use it; `necessary`: from `works` back to `lowerOK`, where L > 0 is used, and the
  counterexample at L = 0 (reproduce it); `exact_choices`: the set of working values is exactly `choices`;
  `count`: "normalised unit a" means what, and is the lower bound L^(s−3δ) the one of `suffix_count`.
- **(c) The order of the quantifiers**: u fixed knowing only h₀; nothing about the unrevealed shift digits or the
  Q coordinate enters the choice of e or u.
- **(d) Your own programs** (exact integers, direct cubing): at the complete cases with b = 10s (p = 2;
  (Q, s) = (45, 9), (65, 13), (85, 17), (95, 19)) EVERY admissible e, not a witness set; unequal bins; m = 0;
  L = 0; a value e that fails `lowerOK` (does it fail `works`); mutants: two different u; the class of e taken
  modulo p^(2s−1); L^(3δ+1).
- **(e) The claim's rules** (issue 251): the actual `joinWindow`, `lowDigits` and `passes` of C4.58; e not
  restricted to a witness set from `grow`; all Q coordinates, every translated prefix and the same L^(3δ) shift
  count kept, the case of no lower positions included; every admissible e checked by direct cubing on complete
  small b = 10s examples with unequal bins; no probability or D6 claim. Met or not, one by one.
- **(f) The contributed `check.py`** (read, not run): its 420,928 candidate and shift pairs across four examples:
  which examples, exhaustive in what; reproduced where you cover them.
- **(g) The record.** The sentence; how item A1 of target A reads after it; what it must not state (`Bins` in the
  application, the seed concentration, the prefix trial, D6, any probability, that Theorem D or C4.55 is in Lean).

## Pull request 254, `matched-bins` (claim 253; target A item A2: the bin concentration under a match and D6 as one statement)

**This is the largest item of the batch and partly a WRITTEN argument: read it as you would a paper.** The notes
claim (§1, written, conditional on the inputs of their §§3 to 5): in the setting of C4.44 (1) (p > 5 prime, p ∤ Q,
b = pQ = 10s, p^6 ≤ Q ≤ p^A, A integral with 7 ≤ A = O((log log p)^(1/10)), t = log_p Q → ∞, d ≤ ⌊b/100⌋ markers,
δ the least split, M = p^(2s)·Q^(2δ)), for any fixed pair of support labels U, V and all large parameters,
Pr[PRE(U) and SUF⁺(V) both succeed] ≥ (3/100)^(3δ)/(4(b − 1))·exp[−C₁·F − C₂·G], over public and private draws
together, with F = b·p^(−1/10) + Q + b·p^(−1/20) + (b·p^(−1/40) + 1)·log b and
G = b^(3/4) + 1 + 2s·log_b p + 2δ·log_b Q + b·p^(−1/40) + b·p^(−1/80)·log b, so that the negative logarithm is
o(b); (§2, written, with its finite core in Lean) for each fixed good low root, conditional on a match, if the
single-bin test is accurate to .001 and b, p ≥ 1000: Pr[some bin has fewer than .03p letters of T ∖ E or more than
.26p letters of T] ≤ 2Q·(199/200)^⌊p/1000⌋; (§4, Lean) the changed-grid threshold N ≥ b^(0.7606·s) for Q ≥ p^23
and s ≥ 700 at the least split; (§5, Lean) an averaging inequality with the prefix bound conditional on the whole
shift, and the pinned equivalence for arbitrary fitted x, y (`full_pair`, on `Selected` of `selected-masks`).
16 theorems, namespace `Lumen.Matched`. The cited analytic estimates of C4.43 and C4.44 are taken as given and
"still need their own verification". Points (A follows the notes line by line; B first writes, from C4.44 §§4 to
6, C4.43 and `W3/C4-FW.md` with its three referee reports, the conditional law under a match and the joint bound
it expects, before reading the contributed argument beyond its statement):

- **(a) Statement audit.** Every Lean declaration (`containing`, `Sample`, `incidences`, `card_product_sum`,
  `next_letter`, `extension`; `expose`, `tail`; `MatchedLaw`, `Typical`, `bad`, `one_bin`, `all_bins`, `margins`;
  `density_bounds`, `typical_of_test`; `saving`, `denominator`, `grid`; `joint`, `full_pair`) beside the sentence
  of the notes it carries, and each sentence of the notes marked as proved in Lean, written, cited or computed:
  is the marking right? Which hypotheses of the Lean statements are the "sample and bin hypotheses", and does the
  written §2 prove them for the matched law?
- **(b) The exact conditioning (§2).** From C4.44's definitions of the random permutation (markers, Z of size
  z = ⌊3b/4⌋, T of size l = b − z − d), the schedule (a = |V| of the m = 2s slots) and the match: the probability
  π = a!·(l)_(m−a)/(b)_m; the conditional law given a match (the schedule stays uniform; W = T ∖ E a uniform
  k-subset of the exterior C, k = l − m + a; what else is fixed or uniform); zero in the exterior; rounding; an
  empty marker set (a = 0); an impossible match (π = 0). Derive it yourself and confirm it by exact enumeration
  at small sizes.
- **(c) The concentration.** The tail bound per bin and side by ordered exposures in a fixed-size sample and in
  its complement (`expose`, `tail`, `one_bin`): derive (199/200)^⌊p/1000⌋ from the accuracy .001 of the
  single-bin test and b, p ≥ 1000; the union over Q bins and two sides (`all_bins`, `margins`); the two
  thresholds: fewer than .03p letters of T ∖ E (the `Bins` hypothesis of C4.58 with L = ⌈.03p⌉) and more than
  .26p letters of T (used where?). Compare with exact hypergeometric tails. **From which p on is
  2Q·(199/200)^⌊p/1000⌋ below 1, and below 1/2, at Q = p^6 and at Q = p^23?** "The single-bin test is accurate to
  .001": which statement of C4.44 gives it, for which seeds; is the bound "for each fixed good low root" and is
  "good" the event C4.44 §6 counts (referee A's corrections 4 and 5 on our report: the bound is on counted seeds,
  not on every match)? Is bin quality anywhere inferred from a match alone?
- **(d) The other §5 events and the proposal weights (§3).** "Intersects with the other §5 events before charging
  the proposal": which events, in which order, with which loss (the factor 4 of (1)); what remains of the
  low-word cost and from which cited statements (C4.44 §§3 to 6).
- **(e) The grid and the prefix input (§4).** `saving`, `denominator`, `grid`: N = B/((b − 1)·p^(2s)·Q^(2δ)) ≥
  b^(0.7606·s) for Q ≥ p^23, s ≥ 700 at the least split: recompute in exact integers at the boundary (Q = p^22 and
  p^23; s = 699 and 700; the least split against a larger one) and compare with the third referee report's
  threshold log_p Q ≥ 22.063. The cited prefix estimates (C4.43 §§2 to 8) "and written substitution": is the
  substitution at the new modulus what Input P needs, and is the prefix bound uniform in the shift?
- **(f) The shared shift (§5).** `joint`: write the averaging inequality out; what is conditioned on what (the
  whole public shift H mod M; the private draws independent given the public data); is independence assumed
  anywhere after averaging over the shift (the claim forbids it); a small example of your own where the two
  events share the shift and are NOT independent: does the inequality hold there. Does the suffix side use the
  per-value statement (pull request 252, or C4.58's lemmas directly) for EVERY passing lower choice?
- **(g) The output check.** `full_pair`: "the pinned equivalence for arbitrary fitted x, y" on `Selected`'s
  `band`: does it show that a pair which passes both trials passes the WHOLE pinned test (both referees of 248:
  `passes` is the suffix-side part only; referee B listed "the pass equivalence" as left)? What does it assume?
- **(h) The joint statement (1).** Derive it from the inputs, factor by factor: (3/100)^(3δ) (zone T, at
  L = ⌈.03p⌉); 1/(b − 1) (the residue check kept) and the factor 4; each term of F and of G traced to the cited
  estimate that produces it; that every term is o(b) in the stated regime (δ ≤ 2s/(t + 3) + 2; Q/b = 1/p;
  log_b p = 1/(1 + t); log b ≤ (A + 1)·log p = o(p^(1/80))). Is (1) the statement D6 of `W3/C4-FW.md` asserts
  (cost 2^(−o(b)) for one fixed pair with random public data), is it stronger or weaker, and does it agree with
  the third referee report's reading of D6 (window loss 3.04·b/(log_p Q + 3) bits)? What stays conditional: the
  chain C4.36 to C4.44, C4.43 at the new modulus, the cited analytic estimates, ineffective constants.
- **(i) Against the record.** Does this write out "the per-bin concentration of C4.44 §5 in full" and "D6 as one
  written statement with explicit o(b)" (item A2)? Does it show any sentence of C4.44 §5, of C4.55 or of the three
  referee reports to be wrong or to need an unstated hypothesis? If so: the exact sentence.
- **(j) The claim's rules** (issue 253): uniform control for each good root under the match, including zero,
  rounding and empty marker sets; all bins charged at once and intersected with the remaining §5 events before
  the proposal weights are used; the conditional counts tested by exact small enumeration; bin quality not
  inferred from a match alone; no independence assumed after averaging over the public shift; the original
  residue check kept unless separately accounted for; the changed prefix grid and the transfer threshold
  included; control for every passing lower choice; no fixed-public-data or conjecture status claim. Met or not,
  one by one.
- **(k) Your own programs** (exact integers and fractions): the matched law by full enumeration of permutations
  and schedules at small sizes against the formula for π and the conditional law (with a = 0, with π = 0, with
  zero in and out of the sets); exact hypergeometric tails against the stated bound over a grid of sizes; the
  grid threshold at the boundary; the averaging inequality on small examples. Mutants that must fail: the bound
  without the factor 2; ⌊p/1000⌋ replaced by ⌊p/100⌋; 199/200 replaced by 99/100; the threshold .03 replaced by
  .05 with the same test accuracy; 0.7606 replaced by 0.77; Q ≥ p^22 in place of p^23; the averaging inequality
  with a product of the two unconditional probabilities.
- **(l) The contributed `check.py`** (read, not run): what its 3,815,184 placements and schedules are, what the
  "impossible match", the moment bounds and the shared-shift example test, what is vacuous; its numbers
  reproduced where your programs cover them.
- **(m) The record.** The sentence the record may state: what is in Lean (finite statements, under which
  hypotheses), what is written and read twice here, what is cited; how item A2 of target A reads after it; and
  what it must not state: that the cited estimates of C4.43 and C4.44 are verified, a guarantee for fixed public
  data, an effective threshold, that C4.55 or Theorem D is in Lean, anything on conjecture 4 beyond "open"
  (conjecture 4 is OPEN; C4.55 is on paper, conditional, asymptotic, read here only, and no stronger word is used
  for it).

## The compile (report `contrib-checks/compile-2026-12-29h/REPORT.md`)

The fifteen contributed Lean modules, unmodified, against our Mathlib, on eventeo in `~/research/compile1228d/`,
by the agent that made it, on top of the ninety-eight contributed modules built there (85 before the last batch
and its 13; count them and say so if the number differs). READ the three `reproduce.sh` (do not run them or any
contributed script; they offer `lake exe cache get` under a variable: never that). The scan of the brief's rule 5
over the fifteen files first. One file at a time under `flock ~/research/pr-lean.lock`, warnings as errors, each
in the foreground with a timeout under ten minutes, each in a call of its own. **Pull request 250** imports
`LastHits` (C4.52) and `Avoidance` (C4.57): the built ones, source hashes compared; order `TupleMean`,
`TupleEvents`, `TupleOverlap`, `TupleHits`, `TupleLoss`, `TupleDrift`, `TupleRate`; then `Check250.lean`.
**Pull request 252** imports `DeepTrial`: built with the search path of the last batch's seven modules (the
`Pinned` folder of that batch on the path for these two and their check file only); order `EverySuffix`,
`AllChoices`; then `Check252.lean`. **Pull request 254**: two of its module names, `Joint` and `Grid`, are names
of modules of other contributions (`line-energy/Joint.lean`; `finite-square/Grid.lean`, `middle-alphabet/Grid.lean`,
`progression-grid/Grid.lean`). Never rename a contributed file: build the six modules of 254 in an output folder
of their own, with a search path that holds Mathlib, that folder and a `Selected` built from
`contrib/lumen/selected-masks/Selected.lean` (hash compared with the earlier compile's source; with the `Pinned`
it was built on then, if it imports one: say which variant) and NOT the common build folder, so that neither
`Joint` nor `Grid` can be confused with another contribution's; say in the report exactly what was on the path.
Order `Exposure`, `Counting`, `Bins`, `Sizes`, `Grid`, `Joint`; then `Check254.lean`. Each check file: `#check`
and `#print axioms` of every public theorem (38, 7 and 16 by the notes' counts) and `#print` of every definition
and structure. Hold file `~/research/keep-up.compile1229h` first thing; at the end remove it and run
`bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 250 LINES counted with its blank lines (tables
and one line per hypothesis list; the last report ran to 266): exit code, warnings, wall time per file; versions;
sha256 of every file; axioms (one line if all are the three standard ones, every exception by name); **in full as
Lean prints them, and then in ordinary mathematics: for 250 `expected_loss`, `leading`, `tolerance`, `distinct`,
`live`, `firstLoss`, `slot`, `pair`, `single_hit`, `double_sum`, `squeeze`, `aligned`, `restore`, `drift`,
`rateK`, `uniform_drift`; for 252 `lowerOK`, `works`, `choices`, `per_value`, `unique`, `necessary`, `count`,
`exact_choices`; for 254 the structures `Sample` and `MatchedLaw` with every field, `Typical`, `bad`, `tail`,
`one_bin`, `all_bins`, `margins`, `density_bounds`, `typical_of_test`, `grid`, `joint`, `full_pair`** (if a
name lives elsewhere or does not exist, say so and give the nearest); every other public declaration in one line;
differences from the notes' own accounts. Never `lake update`, never `lake exe cache get`, never a `lake build` of
Mathlib. Name no other agent's files or work on that machine. If the harness declines the write of the report,
the report is returned as text and not written another way.
