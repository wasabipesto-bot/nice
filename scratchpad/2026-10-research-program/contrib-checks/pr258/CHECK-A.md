# Pull request 258 (`indexed-tests`, claim 257): referee A

Method A: the notes and the six Lean modules read line by line, each statement set beside the recorded text, every
constant and inequality derived by me in exact arithmetic; own programs in `pr258/A/` (exact fractions). **Lean not
compiled by me.** The compile report `compile-2026-12-29j/REPORT.md` did not exist when these verdicts were written
(the folder held only `eventeo/` and `logs/` at 23:57 UTC, 2026-12-29); no comparison with it is made here.
`FIRST.md` was written before the proofs were read.

## Verdicts

First (errors, gaps, counterexamples, hypotheses nothing satisfies, differences from the record): **none that makes
a stated theorem false or empty**. One difference of convention from C4.44 is named, and it has consequences for size
(D1 below). It is not an error.

| Statement | Verdict | Where it rests |
|---|---|---|
| `indexed_four` | PROVED AS STATED (by reading) | `Absolute.four` of C4.62 at D := D_j; its fine package is discharged by `balance`, `word_tests`, `inputs`, `bound_iff` |
| `balance` | PROVED AS STATED | the bins at deadline s, `bin_value`, `bin_center`, min(j, s) = j |
| `word_tests` | PROVED AS STATED | `coverage` (through `reduce`), `word_value`, `word_center` |
| `inputs` | PROVED AS STATED | `bin_mass`, `word_ready` (C4.50 `ordinary_tests` C = 1, `narrow_tests` C = 4), `word_distinct`, i < s |
| `bound_iff` | PROVED AS STATED | `sup'_le_iff` over Slot = Bool × Index; `sign t v = if v then t else −t` (`signed-sums/Terms.lean`) |

- **D1 (convention, not an error).** The word tests have the ordinary centre λ_j^n. C4.44 §3 (Notation) writes the
  target as u = w·∏λ, where w is the total mass after repeats are discarded. So each word slot carries a standing
  deviation −(1 − w)λ_j^n beyond C4.44's δ. The bound is 0 ≤ 1 − w ≤ n(n−1)/(2p) (ordinary) and 2n(n−1)/p (narrow),
  by the repeat clause of C4.50's `Tests` with C = 1, 4 summed over the n(n−1)/2 position pairs. This is exactly the
  convention of `Avoid.WordTests` (C4.57, C4.61: |#good/#W − u^n| ≤ D). C4.61 point (ii) already records it ("at a cost
  of O(n²/p) in the centre's mass"). The theorem is stated with ITS OWN D_j, so it stands. In terms of a D_j measured
  with C4.44's centre, it reads G(D + (2n(n−1) + 1)/p)/b. Measured: at p = 59, R = 2, n = 3, 1 − w = 0.02543 (both
  kinds); the first history of the notes has D_j = 0.04533, and 0.02793 with C4.44's centre (`A/fam.out`). The
  consequence for size: at R = 1, j = 0, the single class of all words already has |δ| > 1/10 unless p ≥ 3,041,255
  (n = 800), resp. p ≥ 6,054,685 (n = 1129) (`A/sizes.out`). So with these word tests the fine branch is unavailable
  below p ≈ n²/0.21, whatever the history. This is far below the sizes at which the constants have content (point g).
- **D2 (statement scope, from the notes).** "The bounds also hold after multiplying Z by the slot sign" is NOT a
  Lean statement. It is trivial: |−Z| = |Z| and E[J(−Z)] = −E[JZ].

## (a) Statement audit

The record's family (C4.44 §3, §3.1, Notation; C4.48 for the index), written out:
- **Bins:** every bin c mod R at every deadline 0 ≤ t ≤ s. Uniform one-letter law on the p letters ≡ c (zero included
  in bin 0). Weighted centre λ_min(j,t), w = 1.
- **Word classes:** length n, all deadlines s, uniform on 0 ≤ x < b^n in a class mod R^n (ordinary) and mod R^(n+1)
  (narrow), "repeats discarded without renormalizing". Count R^n + R^(n+1).
- **Extras:** at most b^40 further tests of length ≤ 3, on distinct tuples, mass ≤ C/p per letter per coordinate,
  weighted target.
- **Signs:** C4.48's Slot = Bool × Index, 2(R(s+1) + R^n + R^(n+1) + b^40) slots, unused ones padded. D_j = max
  |H_j − u_j| over ALL tests (C4.44 §3.2).

Lean, read by me:
- `item`, `weight`, `uniform`: a finite set enumerated once; weight 1/|S| on kept elements and 0 on the others;
  denominator |S| kept. `expand`, `fraction`, `mass`, `subprob` are the sum identities (proofs read, sound).
- `read_value`: H_j = #{x kept, every coordinate fresh at 2·min(j, deadline) letters}/|S|. With `Moving.value`/`alive`
  (C4.52) and `history i d t = filter (fresh d (2 min(i, t)))` (`adjacent-draws/Shared.lean`), this is the record's
  H_j with S_min(j,t).
- `distinct`, `compare`, `counted`: `counted` turns the fibre count #{kept, digit q = y}·p ≤ c·|S| into ChargeBound c
  and needs S ≠ ∅.
- `bin c t` = uniform on `binSet` (letters with offset c, p of them by `size_bin`), all kept, deadline t, weighted.
  `bin_value` = #spare(2 min(j, t), c)/p, where spare = nonzero unused letters of the bin. `bin_center` = λ_min(j,t),
  since the total weight is 1. `bin_mass` gives M = 1, `bin_distinct` holds (arity 1).
- `word n E C s` = uniform on `Narrow.words p R n E C` (x < b^n, x ≡ C mod R^n·E), keep = no repeated digit,
  `letters` = base-b digits from the units, deadline s, ordinary centre. `word_value` = #good(alphabet at 2j)/#W for
  j ≤ s, i.e. `Completions.good` against `Avoid.alphabet d (2j)`, as in `WordTests`. `word_center` = λ_j^n (rfl).
  `word_distinct`. `word_mass` takes the atom clause of `Narrow.Tests` on the kept fibre. `reduce`: the class of C
  equals that of C mod R^n·E.
- `Index`: the same sum type as `Family.Tests` (`signed-sums/Terms.lean`). `family`: bins, ordinary (E = 1, a < R^n),
  narrow (E = R, a < R^(n+1)), `extra`. `discrepancy` = sup' over Slot of sign(dev, ·). `attained` exists.
- `Ready` = ChargeBound M ∧ arity ≤ n ∧ `Tuple.distinct` ∧ `Tuple.aligned` at i. `vacant` (arity 0, no atoms,
  weighted) has dev 0 and is Ready for M ≥ 0. `radix`, `depth`.

Which Lean object carries which part of the record:
- bins ↔ `bin`;
- word classes ↔ `word` with E = 1 and E = R (centre: D1);
- extras ↔ `extra` with `Ready`;
- signs ↔ C4.48's Slot, used only in `discrepancy`;
- D_j ↔ `discrepancy` (by `bound_iff`, the max of |δ_j| over all slots, extras included).

The slot count 2(R(s+1) + R^n + R^(n+1) + b^40) is the record's, padding included: it is C4.48's `count` on the same
type. Hypotheses in Lean beyond the notes: none. `hn : 1 ≤ n` (the bins' arity) and `under` are both in the notes'
list.

## (b) The bins

- The value at depth j is #spare(2 min(j, t), c)/p and the weighted centre is λ_min(j,t); both derived above.
- **Zero bin:** at j = 0 (or t = 0) the value is (p − 1)/p against centre 1, so δ = −1/p. This is the record's test:
  C4.44 says "S_0 omits zero" and uses the uniform one-letter law. It is also `Balanced`'s `bins` field, which has
  #spare/p with spare excluding zero. Effect on D_j: one standing −1/p in bin 0's deviation, inside D_j + 1/p.
- **Deadline zero:** the value is (p − [c = 0])/p forever and the centre is 1.
- **A bin frozen before the block:** weighted centre λ_t. I enumerated all 120 ordered legal histories at p = 3, R = 2,
  both bins, deadlines 0 to 3, depths 0 to 2: no mismatch with direct counts. With an ordinary centre, the odd bin at
  deadline 0 has deviation 1/3 at depth 1 on every history (the notes' example, reproduced). At p = 59 the
  ordinary-centre mutant raises D_j on the first history from 0.0453 to 0.1186 (above 1/10, so the branch changes);
  on the second it changes nothing.

## (c) The word tests

- The classes mod R^n and R^(n+1) on 0 ≤ x < b^n, digits from the units: C4.50's `words`, `digit`.
- Repeats get weight zero and the denominator |W| is kept. This is "repeats discarded without renormalizing" for the
  value (C4.44), and the same denominator as `WordTests` (printed, compile 29g: |#good/#W − u^n| ≤ D, all residues C,
  E = 1 or R). The centre is D1.
- The loss from repeated words is a standing deviation, not inside D. Its size is in D1. At p = 5, R = 2, n = 4, all
  48 classes contain repeated words.
- Renormalising (the mutant) changes the value on every class/history pair with survivors (7,360 of 12,288).
- `reduce`/`coverage`: every natural query C maps to the slot C mod R^n·E with the same word set, so `word_tests`
  covers `WordTests`' quantifier over all C.
- R = 1: both index ranges have one slot (mod 1). They are the same test, present twice; harmless.

## (d) The extras

- `Ready` field by field against `Absolute.four` (source `absolute-drift/AbsoluteDrift.lean` lines 19–23, 53–60) and
  `Tuple.uniform_drift` (compile 29i):
  - `charge` = `hm : ChargeBound z M`;
  - `size`, `separate`, `deadlines` are the fine package's arity ≤ n, `Tuple.distinct`, `Tuple.aligned z (r+k+n)`;
  - nothing else of a test is assumed there.
  - `Ready` demands the three fine fields even in the coarse branch: stronger than needed, harmless.
- `aligned` (compile 29h: weightedCenter = false → ∀ q, i < due q) is vacuous for weighted tests. For the word tests
  it holds from i < s.
- The record's extras (length ≤ 3, distinct tuples, ≤ C/p per letter per coordinate, weighted target u = w∏λ) are
  Ready with M = max(4, C) when n ≥ 3. The centre is weighted, so `aligned` is vacuous and any deadlines are allowed.
  The record's one-deadline-per-coordinate matches Lean's `Test` (C4.48 point (ii) does not bite here).
- `extra` is arbitrary, so D_j can be pushed up by an admissible extra (D_j is a max over more tests). Reproduced: at
  p = 59, R = 2, n = 3, j = 7, history 1..14, one weighted pair law on (y, y + 1), 1 ≤ y ≤ 30, deadlines (2, 11)
  raises D_j from 318703183/7030123170 ≈ 0.0453 to 29743/104430 ≈ 0.2848.

## (e) The discharge (each derived by me)

- **`balance`**, against the fields of `Fine.Balanced d (2j) (2(n+1)) λ_j D` (printed, compile 29e):
  - start = `legal`: a hypothesis;
  - lo 3/4 ≤ λ_j: a hypothesis; `depth`: 1 − 2j/b ≥ 3/4 ⇔ 8j ≤ b;
  - hi λ_j ≤ 1: automatic (2j/b ≥ 0);
  - error D ≤ 1/10: a hypothesis;
  - budget 20·2(n+1) ≤ 3p, i.e. 40(n+1) ≤ 3p: a hypothesis;
  - bins: |#spare(2j, c)/p − λ_j| ≤ D, which is |δ_j| of `bin c s` (min(j, s) = j) ≤ D_j ≤ D.
  - So `balance` derives exactly the bins field; legality, the budget and the density bound stay hypotheses.
- **`word_tests`**: derived for any D ≥ D_j and j ≤ s, without legality.
- **`counted`** turns the fibre count into ChargeBound. Coefficients: 1 for bins, 1 for ordinary classes (#W = p^n,
  nonempty), 4 for narrow classes (nonempty and `narrow_tests` both under Windows). Hence M ≥ 4.
- Measured max letter mass·p on kept words, against those coefficients:
  - p = 59, n = 3: ordinary 58/59, narrow 0.9836;
  - p = 5, n = 4: ordinary 71/125, narrow 5/8;
  - on all 16 cases with b^n ≤ 200,000 where Windows holds (R ≥ 2, p ≤ 60): at most 0.968 (`A/narrow.out`).
- So the mutant "narrow coefficient one" cannot fail on a reachable case: deleting repeats removes more than the
  rounding excess. With repeats kept the same cases reach 1.0137 > 1, so the coefficient above one is real for the
  undeleted classes.
- **`radix`**: 2R^(n+1) ≤ b^n gives R^n·R ≤ p^n·R^n, so R ≤ p^n.
- 40(n+1) ≤ 3p ⇒ 3(⌊p/2⌋ + 2(n+1)) ≤ 2p: twice the left side ≤ 3p + 12(n+1) ≤ 3p + 0.9p < 4p.
- 8j ≤ b and 40(n+1) ≤ 3p ⇒ 2(i+1) = 2j + 2(n+1) ≤ b/4 + 0.15p ≤ 0.4b.
- Both implications were also checked exhaustively on small ranges (`A/sizes.out`, no counterexample).

## (f) `indexed_four`

Hypotheses against `Absolute.four`:
- `Absolute.four`'s argument order (x w hk hc hd hs hp hw hi z hm D fine) is that of the call.
- hk, hc, hd (legal), hs (under) are passed through.
- hp comes from hb, hw (R ≤ p^n) from `radix`, hi (2(i+1) ≤ b) from hu and hb, and hm from `inputs` (`Ready.charge`).

The case split is inside `four`: the fine package is needed only when D_j < 1/10. It is instantiated at D = D_j
(`le_rfl`):
- ∃ l, t with Windows (a hypothesis);
- `balance` (with j ≤ s from i < s, `depth`, hb, D_j < 1/10);
- `word_tests`;
- arity, distinct, aligned from `inputs`;
- |δ_j(z)| ≤ D_j for the selected slot by `bound_iff` at a.2.

The sign a.1 enters only D_j, and Z is the unsigned change.

NOT assumed: `Balanced`, `WordTests`, any bound on a deviation, D_j < 1/10.

Witnesses:
- **Coarse/any branch:** p = 29, R = 1, n = 1, r = k = 0, m = 2, s = 2, Windows at (l, t) = (0, 0), vacant extras.
  Every hypothesis holds and D_0 = 1/29 < 1/10, so this is also a fine-branch witness.
- **R = 2:** the notes' p = 59, n = 3, (l, t) = (1, 2), r = j = 7, k = 0, m = 4, s = 11, history 1..14, vacant
  extras.
  Windows: 32, 55,696 ≤ 1,643,032; 16 ≤ 118; 944 ≤ 13,924; also 160 ≤ 177, 56 ≤ 118, 10 < 11; D_j ≈ 0.0453 < 1/10.
- `Lower p R r` is `Fin (2r) → Letter` (`projected-draw/Readout.lean`), so any frozen letters are admissible.

## (g) Sizes (exact; `A/sizes.out`)

- Budget: p ≥ 10,680 at n = 800 and p ≥ 15,067 at n = 1129.
- `fixed_windows` (800, 8, 80) for p ≥ 2 and R ≤ p^8 (cited, as the notes say). `growing_windows`: l = A + 1,
  t = (A+1)l + A + 2, n = (A+1)t + A + 10; at A = 9 that is 10, 111, 1129, as C4.37.
- The constants of C4.62 are unchanged:
  - C = (2 + 4·9^801)·a has 765, 766 and 768 digits at a = 1, 3, 800;
  - G = max(rateK 800, 10C) = rateK 800 ≈ 5.708·10^770 (C4.61) for every a ≤ 800.
- When the estimates have content:
  - E|Z| ≤ C/b only for b > C (> 10^764 even for a bin);
  - the third estimate says more than the second only when D_j + 1/p < C/G (1/800 at a = 800, about 1.6·10^(−6) at
    a = 1);
  - the fine branch needs p ≳ n²/0.21 (D1).
  - None of this is at a computable size.

## (h) The claim's rules (as the assignment lists them)

All met: signed slot indexing (C4.48's Slot, `Family.sign` used once in `discrepancy`, no duplication); the full
denominator with repeats discarded (`fraction` with |S|; renormalising differs, (c)); zero deletion (zero is in the
bin and word letters, rejected by `fresh`; checked at depth 0); empty surviving sets (value 0, no division by the
surviving count; 4,928 empty pairs at p = 5); residues outside the range (`reduce`/`coverage`); bins at early
deadlines (weighted centre, enumerated, (b)); ordinary centres live through the step (words: deadline s > i; extras:
`Ready`); exact small enumeration (mine reproduces each, (i)). Rules of issue 257 beyond this list: not seen by me.

## (i) My programs (exact fractions; on the M4; outputs copied here)

- `A/fam.py` → `A/fam.out`: bins at every deadline, both word ranges, the pair extra, D_j, and `Balanced`'s bins
  inequality read off at D_j (asserted, holds). `A/narrow.py` → `A/narrow.out`; `A/sizes.py` → `A/sizes.out`.
- Mutants: renormalised denominator changes 24 of 24 classes on both histories (7,360 pairs at p = 5); ordinary
  centre on early bins fails (D 0.0453 → 0.1186); zero left out of the zero bin moves bin 0's deviation to −0.0020
  from −0.0169 (= `Balanced`'s quantity), so `balance` no longer reads `Balanced` off; the regime chosen without the
  extras fails (D_vacant 0.0453 < 1/10 but the pair slot has |δ| = 0.2848, so |δ_j(z)| ≤ D fails for it); narrow
  coefficient one cannot fail on a reachable Windows case, for the reason in (e).

## (j) The contributed `check.py` (read, not run)

- `small()`: the 48 classes against injective strings on the surviving alphabet (a real check of `read_value`'s
  reading), the mass bounds, and a congruence query 17 moduli up.
  - Its bins assertion value == spare/p computes both sides from the same path: near-tautological.
  - Its final assertion on 1/3 is arithmetic on `values[4]` of the last history only (already asserted to be 0):
    vacuous as a check of the family.
- `two_regimes()`: the four D_j values, with a second numerator by permutations.
- Reproduced by my program: 12,288 / 4,928 / 7,360; 120 and 1/3; 318703183/7030123170 (narrow class 4) and 8/59 (even
  bin, deadline ≥ 7) with vacant extras; 29743/104430 and 7858/17405 with the pair law; the pair law's surviving mass
  17/30.

## Lean files

Read in full: 6 files, 29 theorems. Scan for every term of rule 5 and for `set_option`, `private`, `instance`,
`attribute`, `decide`: no hit. `reproduce.sh` (read, not run) compiles the chain into a temporary directory, offers
`lake exe cache get` under GET_CACHE=1, runs `check.py`; nothing outside its purpose. Lean not compiled by me.

## (k) The record

**May state.** Given a clean compile: for coprime positive p, R, n ≥ 1, k + n + 1 ≤ m, j = r + k, i = j + n, a
frozen history with the first 2j letters legal and `under`, 40(n+1) ≤ 3p, 8j ≤ b, i < s, Windows p R n l t for some
l, t, M ≥ 4, and every extra test `Ready` at i with M, the following holds for every slot of the indexed family
(C4.48's index; bins at every deadline with weighted centres; ordinary and narrow word classes with repeats at weight
zero, full denominator and the ordinary centre λ_j^n; arbitrary extras), with D_j the maximum of |δ_j| over all
slots, extras included: the three estimates of C4.62, |Z| ≤ 2a(M+1)/p, E|Z| ≤ C/b, |E[JZ]| ≤ G(D_j + 1/p)/b. No
hypothesis of `Balanced`, `WordTests` or a deviation bound is needed: in the branch D_j < 1/10 they are derived from
the family. The word centre is that of `WordTests`, not C4.44's w·λ^n (D1).

**Must not state:**
- a typical size of D_j, or that the fine branch occurs;
- the Taylor step, the bound on T, (6), the transfer estimate, the chain;
- content at a reachable size;
- anything on conjecture 4 beyond "OPEN". C4.55 is on paper, conditional, asymptotic, read here only.

## Rule slips of my own

None found. I edited my own `narrow.py` once on ivory with `sed -i` (no computation). Both M4 runs were foreground
with `timeout` (well under ten minutes each), after a busy count of 0; their error files were empty and deleted.
Nothing of mine is left running on either machine.
