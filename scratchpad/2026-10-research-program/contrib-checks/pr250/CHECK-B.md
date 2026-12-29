# Check B of pull request 250 (`contrib/lumen/tuple-loss/`, claim 249; target B step (1), the tuple loss of C4.36 §5.2)

Referee B: from the foundations, with programs of my own (exact integers and fractions), written from the recorded
text (C4.36 §4 to §6, C4.44 §2 and §3.2, C4.51 to C4.53, C4.57) and not from the contributed `check.py`. Lean not
compiled by me; the seven modules were read in full as statements. `FIRST.md` (in `B/`) was written after the
statement section of the notes and before their proof account and the Lean sources. Reading log: `B/READING-LOG.md`.

## Verdicts

First: no error, no gap in what is claimed, no counterexample, no hypothesis that nothing satisfies, and no
difference between the Lean statements and the recorded sentences they replace, beyond the conditions the claim
itself names. Two points of form for the record, neither a defect: (1) with the record's D the hypotheses
`Balanced` and `WordTests` are the record's own bounds on the bin tests and on the ordinary and narrow word tests,
but no Lean statement derives them (as at C4.57); (2) the uniform coefficient is about 10^770.76 at n = 800 because
the double-hit term 4A²·9^(n+1)/b² is charged at the scale 1/b through 1/b ≤ D + 1/p; kept as a separate
4n²·9^(n+1)/b² term, the coefficient on (D + 1/p)/b would be about 10^489.6 (a constant, not an error).

- **`expected_loss`: holds on every case reached** (exact; R = 1 with every hypothesis holding, p from about 10^5 to
  10^12, n = 1, 2, 3, 240 evaluations; and, outside the size hypotheses, R = 2, 3, 4, 6 at p ≤ 13, 7,144 tests).
- **`restore`: holds on every case reached** (same cases; aligned tests only, as stated).
- **`uniform_drift`: holds on every case reached** (R = 1 with every hypothesis, including |δ_j| ≤ D with δ_j = 0
  made exact by a dead second atom; the mask is identically 1 there because at most 2(j+n+1)+1 ≤ ⌊p/2⌋ letters are
  used).
- R > 1 and composite R (4, 6) were reached only outside `Balanced` (20T ≤ 3p fails at the p I can enumerate, and
  `Windows` with R > 1 first holds at n = 3 with R³ ≤ p, out of reach of full enumeration with Balanced's p ≥ 54).
  Equal final offsets were reached (at R = 1 always; at R > 1 with positive probability, near 1/2, in 90 of 92 cases).

## (a) Statement audit, beside the recorded sentences

Index: the notes and Lean write i for the SHORTER depth (step i → i+1, j = i − n = r + k); C4.36 §5 and C4.44 §3.2
write i for the longer (step i−1 → i, j = i − h, h = n+1). Same j, same n+1 new pairs.

- `TupleMean` (`av`, `expand`, `mono`, `add`, `sub`, `scale`, `sum_av`, `const_av`): av(f) = Re of C4.51's `run` over
  the n+1 new pairs after k frozen pairs on a fixed lower root, i.e. the expectation under the continued square-first
  draw (no cap kill) from the frozen history; a positive linear functional, av(c) = c under `Balanced`. This is the
  "E" of C4.36 §5.2 and C4.44 §3.2 ("take the draws without killing unless the indicator is inserted"). Read: sound.
- `TupleEvents` (`live`, `allDigits`, `touched`, `live_iff`, `size_all`, `size_live`, `earlier`, `fresh_live`,
  `frozen`, `survives`, `one_letter`, `bounds`): live = {q : i < due q}; touched = [alive at i and the chosen slot of
  the last pair is x_q]; `survives` = the lower event (first n new pairs avoid the whole tuple ⇒ alive at i, any
  deadlines); `one_letter` = the upper event (alive at i and q live ⇒ x_q avoided by the first n new pairs);
  `bounds` = the pointwise sandwich between C4.57's payoffs with F = whole tuple and F = {x_q}. This is C4.44 §3.2's
  "requiring early avoidance of the entire tuple gives a lower bound … just the letter gives an upper bound".
  `alive` is C4.52's (x ≠ 0 and absent from the first min(l, d_q) pairs) = C4.44 §2's H_i. Sound.
- `TupleOverlap` (`firstLoss`, `slot`, `two`, `pair`, `overlap`, `meets`, `slot_eq`, `pair_pos`, `caught`, `once`):
  firstLoss = [alive at i and hit by the last pair through a live coordinate]; with distinct letters, at most one
  coordinate per slot; firstLoss ≤ two ≤ firstLoss + overlap pathwise. The record's "subtract double hits". Sound.
- `TupleHits` (`singleErr`, `pairErr`, `positive`, `pair_nonneg`, `squeeze`, `single_hit`, `slot_hit`, `double_hit`,
  `double_sum`): C4.57's `estimate_five` with z = x_q, applied twice (F = allDigits, |F| ≤ arity ≤ n; F = {x_q});
  z ∈ S ∩ F comes from `fresh_live`. Each slot: A/(bu) within A·K_n(D+1/p)/(bu). `double_hit` is C4.53's joint
  bound 4·9^(n+1)/b², its start/cap/budget/width hypotheses supplied from `Balanced` and `Windows`; `double_sum`
  counts the A² ordered pairs of live coordinates (diagonal included). This replaces (5) as used in §5.2 and
  C4.44's "a specified double hit costs C_n/(bp)" (here 4·9^(n+1)/b², finer in b). Sound.
- `TupleLoss` (`leading`, `tolerance`, `tol_pos`, `distinct`, `living`, `atom`, `expected_loss`): per atom, then
  averaged with weights of sum ≤ 1; an atom dead at j contributes exactly 0. `expected_loss`:
  |E[H_i − H_(i+1)] − (2A/(bu))·H_j| ≤ 2A·K_n(D+1/p)/(bu) + 4A²·9^(n+1)/b², with C4.52's `lost` (= H_i − H_(i+1)
  by `exact_loss`) and `value` (= H_j). This is C4.44 §3.2's "expected loss at the last pair is
  2k′H_j/(bλ_j) + O(C_n(D_j+1/p)/b)" with k′ = A, λ_j replaced by u (equal under `hu` downstream), and C4.36 §5.2's
  display when every deadline is beyond i (A = a). The leading term is the record's. Sound.
- `TupleDrift` (`aligned`, `active_eq`, `linear_eq`, `restore`, `drift`): with aligned, C4.52's moving coordinates
  are exactly the live ones, so C4.52's linear term equals M·c_j at u = λ_j; `restore`:
  −E − B₀ ≤ E[Z] + M·δ_j ≤ E, Z = δ_(i+1) − δ_i (`Moving.change`); `drift`: the masked |E[JZ]| ≤ E + B₀ + M·D.
- `TupleRate` (`rateK`, `coefficient`, `rate_bound`, `uniform_drift`): E + B₀ + M·D ≤ C_n(D+1/p)/b using
  2A/u ≤ 3n (u ≥ 3/4, A ≤ n), w ≤ 1, a − 1 ≤ n, 1/b ≤ D + 1/p.
- The compile report (`compile-2026-12-29h/REPORT.md`, read after my reading) prints the same statements; 38
  theorems on the three standard axioms; my reading agrees with it line by line. My own scan of the seven files
  for the brief's rule-5 words: no hit.

## (b) Events and deadlines

- A counts deadline > i in the shorter index = "deadline ≥ i" of C4.44 §3.2 in the longer index: the same set (a
  coordinate with deadline ≤ i is frozen across the step: min(i, d) = min(i+1, d)). The mutant "≥ i" in the notes'
  index fails (below).
- A coordinate past its deadline is not required fresh: `fresh_live` is asked only of live coordinates; the lower
  event avoids every letter of the tuple, which is automatic for an expired letter already used and a stricter (still
  lower) event for an unused one. Already lost tuple: `atom` gives exactly 0 (loss 0, leading term 0). A = 0: E = 0
  and the theorem says the loss is exactly 0. Deadline strictly inside the block: `survives` covers it. Lower event
  = whole tuple, upper = the named active letter, both until the final pair (the 2n letters of the first n new
  pairs, C4.57's P). This is what §5.2 and C4.44 §3.2 need. All of these were evaluated exactly (section (h)).

## (c) Hits

- `single_hit` applies `estimate_five` with F = allDigits (|F| ≤ arity ≤ n: where arity ≤ n enters) and F = {x_q};
  z = x_q ∈ S ∩ F by `fresh_live`. Distinctness enters in `slot_eq` (one coordinate per slot) and so in `once`.
- Factor 2: two slots, each A·(bu)^(-1)(1 ± K_n(D+1/p)). The A² term: ordered pairs (q, q′) ∈ live², A² of them
  (A(A−1) would suffice: the square and cube letters of a pair are distinct, so the diagonal has mass 0 — room, not a
  defect). `squeeze`: two-sided, from the two one-sided payoffs. Overlap with C4.53: only `final_hits`'s joint bound
  is used; its hypotheses are derived in `double_hit`.

## (d) The centred corollary

- "The third inequality of (4)" (C4.36 §5 and C4.44 §3.2): |E[J·Z]| ≤ C(D + 1/p)/b, Z = δ_(H,i)(S_+) − δ_(H,i−1)(S_−)
  in the longer index = `change` = δ_(i+1) − δ_i in the notes' (C4.52 `actual_change`).
- Hypotheses one by one: u = λ_j (`hu`, so the leading term is the record's 2A/(bλ_j)); 2(i+1) ≤ b (C4.52's
  `correction`); |δ_j| ≤ D (the record's D is a max over all tests, so it covers this test, the bins and the word
  tests at once); `aligned`: every coordinate of an ordinary-centred test has deadline > i (C4.52 point (iii); the
  record's ordinary and narrow tests have deadline s, so they meet it). Without `aligned` the statement fails
  (mutant below).
- The mask: `Continue.mask x (k+n)` is survival of the cap through depth i = j + n, the shorter depth, before the
  last pair: the record's J ("survival through n"); under `Balanced` C4.54's `unmask` removes it, as the record's
  "no cap can intervene" when D < 1/10.
- Constants, exact (`B/consts.py`, `B/consts.out`): 10^486 ≤ K_800 < 10^487 (log10 486.233), and
  10^770 ≤ C_800 < 10^771 (log10 770.757); the claim "between 10^770 and 10^771" holds. C_800 is the double-hit part
  4·800²·9^801 (log10 770.757 to four decimals); the single-hit part 3n(K_n + 1) is about 10^489.6; 9^801 has 765
  digits. At n = 1129: 10^1085 ≤ C < 10^1086. For small n (used below): K_1 ≈ 339.0, K_2 ≈ 2240.8, K_3 ≈ 12295.5;
  C_1 ≈ 1351.9, C_2 ≈ 25162.7, C_3 ≈ 347008.

## (e) Sizes at n = 800

- `expected_loss` has content (E below the leading term M·H_j) only when K_800·(D + 1/p) < 1, i.e. D + 1/p below
  10^(−486.23), and 4A²·9^801/b² < 2A·H_j/(bu), i.e. b > 2A·u·9^801/H_j, about 10^764.4·A/H_j.
- `uniform_drift` is an O((D + 1/p)/b) statement with coefficient 10^770.76; it improves on the first-moment scale
  1/b only for D + 1/p below about 10^(−770.8), so p above about 10^770.8.
- Both are the record's O(·) at fixed n with constants exp(O(n)) (here 9^(n+1) and (3/2)^(2n+2)(4/3)^(2n+1)); the
  record does not ask for more. No computation reaches a size where either has content at n = 800.

## (f) Delivered and left of target B step (1)

Delivered (given a clean compile and that C4.51 to C4.57 stand): §5.2's loss of a test tuple at the last pair with
deadlines anywhere (C4.44 §3.2's form), and the third inequality of (4) for one test in the small-discrepancy
regime, under `Balanced`, `WordTests`, `Windows`, u = λ_j, 2(i+1) ≤ b, |δ_j| ≤ D, arity ≤ n, distinct atoms and
`aligned`. Left, in the order a formalisation would proceed: (1) the indexed test family of C4.36 §4 / C4.44 §3.1
with one D for all tests, from which `Balanced` and `WordTests` follow (an instantiation; no Lean statement now);
(2) the large-discrepancy regime D ≥ 1/10 of (4); (3) the first two inequalities of (4) (|Z| ≤ C/p pathwise, E|Z| ≤
C/b: C4.53's single hit plus a union over a tuple's positions and the change of λ^a, not in Lean); (4) the Taylor
step of §6; (5) the bound on T (C4.52); (6) the recurrence (6); then §6.1, §6.2, §7. This rests on C4.52 (`alive`,
`lost`, `correction`), C4.53 (`final_hits`, `endpoint`), C4.54 (`Balanced`, `no_cap`, `unmask`), C4.57
(`estimate_five`, `WordTests`, `width`) and C4.51 (`run`, `mask`).

## (g) The claim's rules (issue 249), one by one

- Already lost tuples: met (`atom`; exact loss 0 in every case reached).
- No active coordinates (A = 0): met (E = 0; exact loss 0 in every case reached).
- Deadline strictly inside the block: met (`survives`; cases with j < d ≤ i reached at R = 1 and R > 1).
- Both slots hitting different active letters: met (`once`, `double_sum`; double-hit mass positive in cases reached).
- Lower event avoids the whole tuple, upper only the specified active letter until the final pair: met (`bounds`).
- No freshness requirement on a coordinate past its deadline: met (`fresh_live` asks only live coordinates; the
  mutant that demands it fails).
- Overlap with C4.53 accounted for, stated order of error kept: met; the leading term is 2A·H_j/(bλ_j) when u = λ_j;
  the error is K_n(D+1/p)·2A/(bu) + 4A²·9^(n+1)/b² ≤ exp(O(n))·(D + 1/p)/b.
- Any centred corollary requires all ordinary-centred deadlines beyond the step: met (`aligned` in `restore`,
  `drift`, `uniform_drift`).
- Indexed family, Taylor estimate, bound on T kept separate: met (the notes say so; nothing in Lean claims them).

## (h) My own programs (exact; `B/tl_enum.py`, `B/tl_r1.py`, `B/consts.py`; outputs `B/*.out`; run on the M4)

Model, from the record: words in a class modulo R^m, base-b digits from the units; digit k's residue mod R forced by
the class and the lower digits (e_(k+1) = (e_k − d_k·p^k)/R); each new letter uniform among the unused nonzero letters
of its bin, square before cube, no kill; presence and loss as in C4.44 §2. Not taken from `check.py`.

- **Reproduction of the notes' numbers** (`repro.out`): at (9, 2, 2) with lower letters (1, 2), frozen pair (3, 4),
  square offset even / odd: 14,928 / 21,088 positive paths (mass 1), actual − lower 2/105 / 4/175, upper − actual
  0 / 1/42, double-hit mass 79/6300 / 89/7560: all eight exact. The 529 branches (`c529.out`): reproduced.
- **R > 1, full enumeration** (`small.out`): 92 cases, (R, n) = (2,1) 19, (3,1) 17, (4,1) 24, (6,1) 24 and
  (2,2), (3,2), (4,2), (6,2) 2 each, p = 5 to 13 (16 further settings skipped: a bin runs out, mass < 1); 7,144
  tests (single letters with every deadline in {0, 1, j, j+1, i, i+1, i+5}, both centres; pairs and three-atom tests
  at n = 2). Every case has total mass 1; equal final offsets have positive probability in 90 of 92. Pathwise:
  `exact_loss`, the sandwich low ≤ event ≤ high and `once` hold on every path of every test (0 violations). Among
  the tests: 4,360 with A = 0, 2,208 with the tuple already lost at j, 552 with an expired letter used after its
  deadline yet alive, 1,656 with a deadline strictly inside the block, 88 with positive double-hit mass. `Balanced`
  fails in all (20T ≤ 3p, and D from 0.1 up): the theorem claims nothing there; evaluated anyway with the actual D,
  the inequalities of `expected_loss` (7,144) and `restore` (5,044 aligned) hold, the realised |b·u·P − 1| being 0.12
  to 3.3 (so the bound is far from tight there).
- **R = 1, every hypothesis holding** (`r1.out`): p = 100003, 10^7 + 19, 10^9 + 7, 10^12 + 39; n = 1, 2, 3;
  j = ⌊p/1000⌋ and ⌊p/10⌋ (u from 0.998 to 0.8); 240 test evaluations (single, frozen d = i, A = 0, already lost,
  pairs with a deadline inside the block or at i, an expired used letter, weighted and ordinary centred tests with
  δ_j = 0 exactly, a triple). `Balanced`, `WordTests` (D = max(1/p, |(N)_n/p^n − u^n|)), `Windows` (ℓ = t = 0),
  2(i+1) ≤ b and the room for J ≡ 1 checked in each. Results: `expected_loss` 240/240, `restore` 224/224 (aligned),
  `drift` and `uniform_drift` 128/128; largest |E loss − M·H_j|/E = 0.0015 (the bound has a factor about 650 of room).
- **Mutants**, each must fail somewhere:
  - factor 2 → 1 in the leading term: fails (146 of 240 R = 1 evaluations; pathwise "firstLoss ≤ one slot" fails in
    1,576 R > 1 tests).
  - A counting every coordinate: fails (124; pathwise `once` upper fails in 2,952 tests).
  - deadline ≥ i in place of > i (notes' index): fails (38, every case with a coordinate at deadline i; pathwise in
    792 tests).
  - u dropped from the leading term: fails (121, the cases j = ⌊p/10⌋).
  - freshness demanded of expired letters: the count changes (H_j drops by the atom's weight) and the bound fails
    (16 of 16 such cases).
  - `uniform_drift` without the deadline hypothesis (ordinary centre, one deadline j+1): fails in 14 of 16; the two
    that hold are p = 100003 with n = 3, where C_3(D+1/p) ≈ 24 and 17 exceed the true |b·E Z| ≈ 2.0 and 1.6.
  - the A² term dropped: CANNOT fail on any case reached. At R = 1 the actual double-hit mass is of order A²/b² while
    what remains of E is 2A·K_n(D+1/p)/(bu) ≥ 2A·K_n/(b·p) ≥ 678A/b² (K_1 ≈ 339); at R > 1 E is above the loss
    itself. It would need b·(D+1/p) below about A/K_n, i.e. R large with D ≈ 1/p, out of reach under `Windows`.
- Composite R with every hypothesis: not reached (R > 1 needs n ≥ 3 and p ≥ 54 together). Not checked: the Lean
  objects themselves (Lean not compiled by me); gcd(p, R) > 1.


## (i) The contributed `check.py` (read, not run)

- `direct`: full enumeration at (p, R, n) = (9, 2, 2) from two frozen histories, words moved by multiples of
  p^j·R^5 (the class modulo R^5 with digit 0 frozen): a real test of the events (`alive` step identity, the
  pathwise sandwich low ≤ event ≤ high, the masses of dead/frozen/expired cases), outside the size hypotheses. Its
  four printed quantities per history are reproduced exactly by my independent model (section (h)).
- `grouped`: R = 1 at p = 10^10 + 19, n = 3, three named letters: the bound checks with every hypothesis there
  (ℓ = t = 0). Its 529 branches are a pure count, Σ_k C(8,k)·3!/(3−k)! = 1 + 24 + 168 + 336; reproduced by my own
  sequence enumeration. The centred checks there are meaningful (they reject doubling the loss), but at j = 2 the
  value u = 1 − 4/p is 1 to ten digits, so they cannot see the factor u (my mutant "u dropped" needs j ≈ p/10).
- Partly vacuous: `mass("dead") == mass("frozen") == 0` is true by construction (an atom lost at j, resp. A = 0);
  the double-hit assertion `<= 4A²9^(n+1)/b²` cannot fail at those sizes. A slip without effect: its `budget` omits
  the factor (a − 1) of B₀ (all its centred examples have a = 2, so it is equal there).
- It never evaluates the Lean objects (stated in the notes) and has no mutant except "doubled loss".

## (j) The record

May state (given a clean compile, and that C4.51 to C4.57 stand): **proved in Lean, contributed** — for positive
coprime p, R, b = pR, any legal frozen history of r lower and k word pairs (j = r + k, i = j + n, k + n + 1 ≤ m), S
its unused nonzero letters, under C4.57's hypotheses `Balanced` (at 2j, budget T = 2(n+1): 3/4 ≤ u ≤ 1, D ≤ 1/10,
20T ≤ 3p, every bin within D of u), `WordTests` (every ordinary and narrow class of length n within D of u^n) and
`Windows`, for a test of arity ≤ n with distinct letters in each positive-weight atom, weights of sum ≤ 1 and
arbitrary deadlines, with A the number of coordinates with deadline > i: under C4.51's continued square-first draw,
|E[H_i − H_(i+1)] − 2A·H_j/(bu)| ≤ 2A·K_n(D+1/p)/(bu) + 4A²·9^(n+1)/b² (`expected_loss`); with also u = λ_j,
2(i+1) ≤ b and every deadline of an ordinary-centred test beyond i, −E − B₀ ≤ E[Z] + (2A/(bλ_j))·δ_j ≤ E
(`restore`, B₀ = 4wA(a−1)(n+1)/b²); with also |δ_j| ≤ D, |E[J·Z]| ≤ C_n(D + 1/p)/b with J the cap survival through
depth i (`uniform_drift`), 10^770 < C_800 < 10^771 and 10^1085 < C_1129 < 10^1086. This is the third inequality of
(4) of C4.36 §5 / C4.44 §3.2 in the regime D < 1/10 and C4.36 §5.2 with C4.44's deadlines, under hypotheses that Lean
does not derive from an indexed family; content only for D + 1/p below about 10^(−486) (loss) and 10^(−771) (drift)
at n = 800.

Must not state: that `Balanced` or `WordTests` are derived or that D is small anywhere; the first two inequalities of
(4); the large-discrepancy regime; the Taylor step; the bound on T; (6); §6.1 to §7; the chain; conjecture 4 (OPEN;
nothing here decides it).


## Rule slips of my own

- Two reads went slightly past their intended range: the EXPERIMENTS.md read for C4.51 ran on through C4.50
  (lines 994 to 1036), and the grep that located the entries printed the heading lines of C4.36, C4.37, C4.44,
  C4.47 to C4.49, C4.54 and C4.56. Both are logged. Nothing of the other referee's files or of pull request 256 was
  read. The brief's eventeo and PLAN-line instructions were not followed, per this run's instructions (M4, no plan
  file). Small edits of my scripts on ivory were done with `python3 -I -B` file handling; the scripts' test runs on
  ivory (`tiny` modes) were under `timeout 20` and `nice -n 19`, each a few seconds.
