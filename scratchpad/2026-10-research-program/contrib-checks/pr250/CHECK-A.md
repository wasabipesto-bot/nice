# Check A of pull request 250 (`contrib/lumen/tuple-loss/`, claim 249, target B step (1))

Referee A: derivation from the recorded sources, line by line, with exact arithmetic. Lean not compiled by me; the
Lean sources are read as statements. Files: `pr250/A/` (`FIRST.md`, `READING-LOG.md`, `own_check.py`, `own_check.out`).

## Verdict

**No error, no gap in what is claimed, no counterexample, no hypothesis that nothing satisfies, and no difference
between a Lean statement and the recorded text it is to replace** (beyond the index shift and the conventions named in
(a)). `expected_loss`: proved as stated. `restore`: proved as stated. `uniform_drift`: proved as stated. Each is a
finite estimate under hypotheses that Lean does not derive (`Balanced`, `WordTests`, `Windows`, plus the test
conditions), with constants exp(O(n)) that make the estimates vacuous at any size a computation reaches.

The compile report (`compile-2026-12-29h/REPORT.md`, lines 83–135) prints the same statements I read here: all 38
theorems on [propext, Classical.choice, Quot.sound], every name present, no hypothesis missing or added against the
notes. My reading agrees with it on every item.

## Statement read from the Lean (notes' index: final step i → i+1, j = r+k, i = j+n; record: i−1 → i)

For coprime p, R ≥ 1, b = pR, a frozen lower root x of r pairs and words w with k + n + 1 ≤ m, under
`Fine.Balanced (path x w) (2j) (2(n+1)) u D`, `Avoid.WordTests … (alphabet at 2j) u D`, `Narrow.Windows p R n ℓ t`,
for every `Family.Test` z with arity ≤ n and `distinct z` (each atom of positive weight has injective digits), with
A = #{q : i < due q} and av = the continued draw C4.51 of n+1 pairs from position k (real part of `Continue.run`):

- `expected_loss`: |av(lost z i) − (2A/(bu))·value z j (path x w)| ≤ 2A·K_n(D+1/p)/(bu) + A²·3^(2(n+1))·(2/b)².
- `restore`: adding `aligned z i` (ordinary centre ⇒ every due q > i), u = density b j = 1 − 2j/b and 2(i+1) ≤ b:
  av(change z i) + (2A/(bu))·dev z j ∈ [−E − budget z j i, E], budget = 4·amp·#active·(arity−1)·(n+1)/b².
- `uniform_drift`: adding |dev z j (path x w)| ≤ D: |Re run x (mask x (k+n) (change z i)) (n+1) k w| ≤
  C_n·(D+1/p)/b, C_n = 3n(K_n+1) + 4n²(9^(n+1) + n + 1) (`rateK`).

Here `lost z i d` = Σ_a [alive_i ∧ hit_i]·w_a; `value` = Σ_a w_a·[alive]; alive z l d a ⇔ every coordinate letter is
nonzero and absent from positions < 2·min(l, due q) (`history`); hit z i d a ⇔ some q with i < due q has its letter at
position 2i or 2i+1; `change` = (c_i − c_(i+1)) − lost_i = dev_(i+1) − dev_i (`actual_change`); `center` = w·Π λ_min(l,due)
(weighted) or λ_l^arity (ordinary), λ_l = 1 − 2l/b.

## Points

**(a) Statement audit.** Each definition and theorem of the seven modules was read beside its source.
- `av`/`expand`/`mono`/`add`/`sub`/`scale`/`sum_av`/`const_av`: av is the continued draw written through C4.53's
  `endpoint`/`unroll` as a likelihood-weighted average (likelihood ≥ 0, `positive_or_zero`); `mono` needs the
  inequality only on endpoints agreeing with the frozen path on 2(r+k) letters (`freeze`); `const_av` uses
  `Fine.ample` and `normalized` (mass 1 under `Balanced`). Sound as used.
- `live` = {q : i < due q} = the record's "coordinates with deadline ≥ i" of C4.44 §3.2 after the index shift (record's
  last step i−1 → i, a coordinate moves iff j_q ≥ i; here iff due q ≥ i+1, i.e. > i). `alive`/`hit`/`lost` are C4.52's
  (imported from `moving-centres/LastHits.lean`, read here); `alive` is exactly C4.44's "letter q in S_min(i,j_q)" with
  S_0 omitting zero, on the absolute depth scale used for `due` (j = r+k counts the lower and the frozen pairs).
- "The loss of the last pair": of the actual test z (its own atoms and deadlines), at the step i → i+1 (record: i−1 → i,
  the last pair of the block of h = n+1 pairs started at j), under C4.51's continued square-first draw from the
  arbitrary frozen legal history x, w (conditioning on everything through j), UNMASKED in `expected_loss` and `restore`,
  with the mask `Continue.mask x (k+n)` (= `under` on the first 2r+2(k+n) letters: survival through the SHORTER depth i,
  the record's J "survival through n") in `drift`/`uniform_drift`, removed exactly by `Fine.unmask` under `Balanced`.
- H_j is `value z j (path x w)`: the actual weighted mass of the test on the frozen data at the lower depth (a number,
  not an expectation). The leading term 2A·H_j/(b·u) is the record's 2k'H_j/(bλ_j) of C4.44 §3.2 (= 2aH(S)/(bλ_j) of
  C4.36 §5.2 when all deadlines are beyond the step) once u = λ_j.
- Conventions to name in the record: `distinct` replaces the record's tests "with repeats discarded without
  renormalizing" (C4.44 §2); C4.36's original §4 tests, which keep repeated-digit words, are not of this form until
  repeats are discarded (cost O(n²/p) in the centre's mass, as C4.44 says). Arity ≤ n covers bins (1), the words (n)
  and C4.44's extra tests (≤ 3, n ≥ 3).

**(b) Events and deadlines.** Sound. A counts due q > i (see (a)); `bounds`: lower = `Avoid.payoff` with F = allDigits
(the first n new pairs avoid every letter of the atom, expired ones included, and the slot equals z_q), upper = F = {z_q}.
Lower ⇒ touched by `survives` (alive at j and avoidance of the whole tuple for n pairs ⇒ alive at i, for every
deadline); touched ⇒ upper by `one_letter` (alive at i and due q > i ⇒ z_q fresh at 2i, so not among the n new pairs).
An expired coordinate needs no freshness: `fresh_live` is invoked only for q ∈ live, and `estimate_five` needs only
z ∈ S ∩ F. A tuple dead at j: `atom` shows its loss is 0 on every endpoint (`earlier`, `frozen`). A = 0: tolerance 0
and loss 0. A deadline strictly inside the block: `alive` uses min(l, due) at every depth; `live` excludes it.
`firstLoss` = [alive_i ∧ hit_i] = [alive_i] − [alive_(i+1)] by C4.52's `alive_step`; `slot` sums `touched` over live q.

**(c) Hits.** Sound. `single_hit`: `estimate_five` with z = z_q (z ∈ S by `fresh_live`, since alive at j and due q > i ≥ j)
twice: F = allDigits (|F| ≤ arity ≤ n by `size_all`, the one place arity ≤ n enters) and F = {z_q}; `squeeze` turns
|buP_L − 1|, |buP_H − 1| ≤ K(D+1/p) and P_L ≤ y ≤ P_H into |y − 1/(bu)| ≤ K(D+1/p)/(bu) (checked by hand: the two
one-sided inequalities follow by monotonicity of x ↦ bx − 1). `slot_hit`: sum over live q, A terms. The factor 2 is
the two slots (`two` = slot false + slot true). Distinctness enters in `slot_eq` only (injectivity makes at most one q
match a slot letter). `double_hit`: C4.53's `final_hits` (fourth component) for the letters z_q, z_q' with
`Fine.no_cap`, the budget and `Avoid.width` supplying its hypotheses; pairErr = 3^(2(n+1))·(2/b)² = 4·9^(n+1)/b².
`double_sum`: over live × live, A² ordered pairs including q = q' (impossible in a legal pair; A(A−1) would do, the
extra A terms are slack). `once`: firstLoss ≤ two ≤ firstLoss + overlap, with `caught` (both slots meet live letters ⇒
overlap ≥ 1, no survival requirement: a valid upper bound). Inclusion–exclusion and its sign are right.

**(d) The centred corollary.** Sound. "The third inequality of (4)" is C4.36 (4) / C4.44 (4):
|E[J·Z]| ≤ C(D+1/p)/b with Z = δ_(H,i)(S_+) − δ_(H,i−1)(S_−) (record index), J = survival through n pairs; here
Z = `change z i` (= dev_(i+1) − dev_i by `actual_change`) and J = `mask x (k+n)`. `restore`: E[Z] = (c_i − c_(i+1)) −
E[lost]; C4.52's `correction` gives 0 ≤ linear − (c_i − c_(i+1)) ≤ budget with linear = 2·#active·c_j/(b·λ_j);
`linear_eq` (needs u = λ_j and `active_eq`, i.e. `aligned`) makes linear = M·c_j; with |E lost − M·H_j| ≤ E and
H_j = dev_j + c_j this gives −E − budget ≤ E[Z] + M·dev_j ≤ E. I re-derived both ends. Hypotheses one by one:
1. Coprime p, R > 0 — for `estimate_five`, `final_hits`, `normalized`.
2. k + n + 1 ≤ m — room in the words.
3. `Balanced` at 2j, budget T = 2(n+1): legal history, 3/4 ≤ u ≤ 1, D ≤ 1/10, 20T ≤ 3p, every bin within D of u
   (the small-discrepancy regime only; D ≥ 1/10 is the record's other case, left).
4. `WordTests` at S: every ordinary and narrow class of length n within D of u^n (as C4.57).
5. `Windows p R n ℓ t` for some ℓ, t (as C4.57).
6. arity ≤ n; 7. `distinct`.
8. `aligned z i`: every deadline of an ordinary-centred test > i — exactly the caveat recorded at C4.52 (iii);
   vacuous for a weighted centre. Without it the statement is false (my mutant, below).
9. u = λ_j = `Family.density (pR) j` = 1 − 2j/b (with 3 this forces j ≤ b/8).
10. 2(i+1) ≤ b — for `correction`.
11. |dev z j| ≤ D (initial test discrepancy, the same D as in 3 and 4; the record's D = max over all tests bounds it).
"The actual mask through the shorter depth": `Continue.mask x (k+n)` on the continued draw of n+1 pairs, survival
(`under`) through letter 2r+2(k+n), i.e. depth i, before the last pair. B0 = budget ≤ 4·w·A·(a−1)(n+1)/b² (W = w for a
weighted centre, 1 for ordinary; #active = A under `aligned`). `rate_bound`: 2A/u ≤ 8n/3 ≤ 3n (u ≥ 3/4, A ≤ n);
1/b ≤ 1/p ≤ D+1/p; D ≤ D+1/p; A² ≤ n²; amp·A ≤ n, arity − 1 ≤ n; sum = C_n(D+1/p)/b. Re-derived; correct (the
arity-0 case: A = 0 so budget = 0 although (arity − 1) = −1).
**Constants, exact** (`own_check.out`): K_800 = 1.70949…×10^486 (487 digits before the point), C_800 = 5.70807…×10^770
(771 digits): 10^770 < C_800 < 10^771 confirmed. 9^801 has 765 digits; the term 4n²·9^801 (771 digits) dominates;
3n(K_800 + 1) has 490 digits. So C_800 ≈ 4n²·9^801 ≈ 3.3×10^284·K_800; the A² overlap term of C4.53's coarse bound,
not K_n, sets the uniform constant, as the notes say.

**(e) Sizes.** Relative to the leading term M·H_j (H_j ≤ 1): `expected_loss` has content (E < M·H_j) only if
K_n(D+1/p) < 1 and 2A·9^(n+1)·u/(b·H_j) < 1, i.e. at n = 800 D + 1/p < 5.8×10^(−487) and b > about 10^764.5/H_j.
`uniform_drift` beats the leading term only if C_n(D+1/p) < 2A·H_j/u: D + 1/p below 3.5×10^(−771) (A = 1, u = 1,
H_j = 1) to 3.7×10^(−768) (A = 800, u = 3/4). Vacuous at every computable size, like C4.57. Consistent with the
record: O((D+1/p)/b) at fixed n with C_n = exp(O(n)) (C_n ≤ 5n²·9^(n+1) for n ≥ 1), within C4.44's allowance
exp(O(n²)).

**(f) Delivered and left** of target B step (1). Delivered (in Lean, under the hypotheses above): §5.2 of C4.36 as
corrected by C4.44 §3.2 — the expected last-pair loss of one test with arbitrary deadlines, sandwich and double hit
included, and the third bound of (4) for one test in the small-discrepancy regime. Left, in the order a formalisation
would proceed: (1) deriving `Balanced`, `WordTests` and |dev| ≤ D from an indexed test family on the record's ranges;
(2) the large-discrepancy regime D ≥ 1/10 (from the middle bound); (3) the first two bounds of (4) (pointwise |Z| and
E|Z|); (4) the Taylor step of §6; (5) the bound on T (C4.52) and (6). It rests on C4.52 (`alive`, `hit`, `lost`,
`correction`), C4.53 (`endpoint`, `unroll`, `final_hits`), C4.54 (`ample`, `no_cap`, `unmask`), C4.57
(`estimate_five`, `width`), C4.48's `Family.Test` and `center`.

**(g) The claim's rules** (as listed in the assignment): already lost tuples — met (`atom`); no active coordinates —
met (E = 0, loss 0); a deadline strictly inside the block — met (`alive` with min; my cases `mid_inside`, `three`);
both slots hitting different active letters — met (`once`, `double_sum`); lower avoids the whole tuple, upper only the
named letter until the final pair — met (`bounds`); no freshness on an expired coordinate — met (`fresh_live` only for
live q; my case `expired_used`, letter used after its deadline); overlap with C4.53 accounted for — met
(`final_hits`, A² pairs); order of error kept — met (leading 2A·H_j/(bλ_j) under u = λ_j; error
≤ (3nK_n + 4n²9^(n+1))(D+1/p)/b = exp(O(n))(D+1/p)/b); centred corollary requires every ordinary-centred deadline
beyond the step — met (`aligned`); indexed family, Taylor step, bound on T kept separate — met (notes lines 188–192).

**(h) My own program** (`own_check.py`, exact fractions, written from the recorded definitions; run on ivory under
nice 19, ulimit and timeout 20, under a second). Scope: R = 1 only (b = p = 10^7 + 19), where the continued draw is
uniform sampling without replacement from S (one bin, no cap: 20T ≤ 3p and u ≥ 3/4 checked); n = 1, 2, 3;
j = 2 and j = ⌊p/8⌋ − n − 2 (u ≈ 3/4); exact enumeration of the placements of an atom's fresh letters among the
2(n+1) new positions (529 placements for three letters at n = 3, matching `check.py`'s 529 branches: Σ_k C(8,k)·3!/(3−k)!).
Hypotheses checked in the program: u = λ_j, D = max(|s/p − u|, |(s)_n/p^n − u^n|) ≤ 1/10, Windows with ℓ = t = 0.
Results: on every endpoint `alive_step`, lower ≤ touched ≤ upper and firstLoss ≤ two ≤ firstLoss + overlap held;
`expected_loss` held in all 116 test/centre cases (dead tuples, A = 0, deadline = i, deadline inside the block,
expired letters fresh or used after their deadline, two atoms, arity 3); `restore` held in all 76 aligned cases;
`uniform_drift` held in all 53 aligned cases with |dev| ≤ 1/10 (29 of the main loop, 24 built with dev = 0: ordinary
centres with weight λ_j^a, weighted tests with a dead atom weighted to make dev = 0; in these 24, |E Z|/bound lies
between 4.1×10^(−7) and 4.4×10^(−3)).
Mutants (each on the 58 tests of the main loop, weighted centre):
- factor 2 → 1: fails in 46 (holds only where loss = 0).
- A counting every coordinate: fails in 40 (holds where a = A or loss = 0).
- deadline ≥ i for > i: fails in 16 (every case with a coordinate due exactly at i and positive loss).
- u dropped from the leading term: fails in 23, all at j ≈ p/8 (at j = 2 the change 2j/b ≈ 4×10^(−7) is inside the
  tolerance, relative K_n(D+1/p) ≈ 10^(−4)).
- freshness demanded of expired letters (atom with a letter used after its deadline counted dead): fails in 6.
- the A² term dropped: cannot fail on any case reached: at p ≈ 10^7 the true error is far inside 2A·K_n(D+1/p)/(bu)
  (room: K_n·(D+1/p) is 10^2–10^4 times the measured relative error).
- `restore`/`uniform_drift` without `aligned` (ordinary centre with a deadline ≤ i): `restore` fails in all 46 such
  cases; `uniform_drift` fails in all 6 built with dev = 0 (|E Z|/bound from 8.2 to 7.4×10^3); in the 40 main-loop
  cases dev is large (≥ λ-gaps of order 1/10 or more), so the bound has room or its hypothesis fails.
Not reached by my program: R > 1 (the word mechanics and equal or unequal final offsets, composite R); those are the
content of C4.57's `estimate_five` and C4.53's `final_hits`, checked in their own pull requests.

**(i) The contributed `check.py`** (read, not run). It tests (1) at (p, R, n) = (9, 2, 2), outside the size conditions,
the event sandwich and the identity loss = alive_i − alive_(i+1) on all branches, plus that dead/frozen tests lose 0
and that the gaps can be strict — not the bounds; (2) at R = 1, p = 10^10 + 19, n = 3 (529 grouped branches,
reproduced by count above) the loss bound and both centred bounds, with real but very loose margins (the A² term,
K_n and C_n cannot be probed there); (3) the digit counts of K_800 and C_800 (reproduced exactly: 487 and 771).
The statement "the uniform drift bound is below one percent of the true loss" (notes 181) is what lines 163–165
assert; its "rejects doubling" is a sanity line only. The leaf counts 14,928 and 21,088 and the masses 2/105, 4/175,
1/42, 79/6300, 89/7560 need the R = 2 word mechanics: not reproduced by me.

**(j) The record.** May state: Proved in Lean (contributed; compiled here unmodified, 38 theorems on the three
standard axioms; namespace `Lumen.Tuple`, on C4.52, C4.53, C4.54 and C4.57), under `Balanced` (at the lower depth j
with budget 2(n+1)), `WordTests` and `Windows` as hypotheses that Lean does not derive, for any finite weighted test of
arity ≤ n with distinct letters in each positive-weight atom and arbitrary deadlines, A = #{deadlines > i}: under the
continued draw from any frozen legal history, the expected loss at the step i → i+1 (notes' index; record's i−1 → i)
is 2A·H_j/(bu) within 2A·K_n(D+1/p)/(bu) + 4A²·9^(n+1)/b² (`expected_loss`); with u = λ_j, 2(i+1) ≤ b and every
ordinary-centred deadline > i, the centred change satisfies −E − B0 ≤ E[Z] + M·δ_j ≤ E (`restore`); adding |δ_j| ≤ D,
the masked change satisfies |E[J·Z]| ≤ C_n(D+1/p)/b with C_800 ≈ 5.7×10^770 (`uniform_drift`): this is the third
inequality of (4) of C4.36 §5 / C4.44 §3.2 for one test in the regime D ≤ 1/10, with tests whose repeats are discarded.
Must not state: that the hypotheses hold or are derived for the indexed family, or that D is small anywhere; content
at any reachable size; the first two inequalities of (4); the large-discrepancy regime; the Taylor step; the bound on
T; (6); the chain; conjecture 4, which stays OPEN and is decided by nothing here.

## What I re-derived and what I only read

Re-derived: every inequality of `squeeze`, `once`, `living`, `atom`, `expected_loss`, `restore`, `drift`, `rate_bound`
and the constants. Only read (taken from the recorded entries, not re-proved): `estimate_five` (C4.57), `final_hits`
(C4.53), `correction` (C4.52, its definitions read), `unmask`, `ample`, `no_cap`, `normalized` (C4.54, C4.51), and the
Lean proof terms (kernel checked by the compile agent, not by me).

## Reading log and rule slips of my own

Reading log: nothing concerning in any file read. Slips: (1) one step read two short excerpts of two files
(`continued-draw/Cap.lean` 8–20 and `fine-density/FineLaw.lean` 116–126) in one call, logged as one line; (2) the
compile report was read through line 145, nine lines into its pull-request-252 section, logged; (3) a first run of
my program stopped on a wrong assertion of mine and its traceback, with a home path, was written to
`A/own_check.out`; the file was overwritten by the next run within minutes and the outputs now carry no path
(checked); (4) parts of four imported Lean files were read with `sed`/`grep` instead of the file reader. No M4 or
eventeo use; nothing of mine is running.
