# Check B of pull request 256 (`contrib/lumen/absolute-drift/`, claim 255), referee B

Written 2026-12-29 19:08 UTC. Method B: `B/FIRST.md` written from C4.36 §§3.4 to 6, C4.44 §3.2 and C4.51 to C4.53 before the
contributed argument was read (only its statement, NOTES lines 1 to 103); then exact enumeration with programs of
my own (`B/exact.py`, `run.py`, `brute.py`, `pathwise.py`, `extra.py`, `repro.py`, `classM.py`, `sizes.py`,
`implied.py`; outputs `B/*.out`), written
from the recorded text, not from the contributed `check.py` (read, not run). **Lean not compiled by me**; the three
modules read in full as statements. Index throughout: the notes' (Lean i = r + k + n is the SHORTER depth, j = r + k;
the record's i is Lean i + 1).

## Verdicts first

**No error, no gap in what is claimed, no counterexample, no hypothesis that nothing satisfies, no difference
between a Lean statement and the recorded sentence it replaces.** Every estimate held on every case reached; every
mutant that can fail did fail; the two that cannot are explained below.

| Statement | Verdict (my programs) |
|---|---|
| (4) first, `pointwise` \|Z\| ≤ 2a(M+1)/p | HOLDS on every case reached (attained: ratio 1 at M = 0, R = 1) |
| (4) second, `absolute_mean` E\|Z\| ≤ (2+4·9^(n+1))a/b | HOLDS on every case reached (measured at most 1/12 of C/b) |
| (4) third, `four` \|E[JZ]\| ≤ G(D+1/p)/b | HOLDS on every case reached: D ≥ 1/10 branch every coarse case; D < 1/10 branch 56 rows with its hypotheses checked exactly, all R = 1 |
| `range_change` −2aM/p ≤ Z ≤ 2a/b | HOLDS on every case reached (both ends exercised) |
| `earlier_block` \|δ_i − δ_j\| ≤ nP/p | HOLDS on every case reached (attained: ratio 1) |
| `second_moment` E[Z²] ≤ PC/(pb) | HOLDS on every case reached (at most 1/19 of the bound) |

| Mutant | Result (number of (case, test·centre) pairs where the mutant bound fails) |
|---|---|
| P without the +1 (2aM/p) | FAILS, 40 (M = 0 or zero weights, ordinary centre: \|Z\| = λ_i − λ_(i+1) > 0) |
| C with one slot (2 + 2·9^(n+1))a | CANNOT FAIL on any case reached: E\|Z\|·b is at most 0.159 of it (room ≥ 6.3) |
| upper end a/b in place of 2a/b | FAILS, 425 (no loss and a centre drop 2a·λ^(a−1)/b > a/b) |
| lower end −aM/p in place of −2aM/p | FAILS, 162 ("heavy": both last letters hit atoms of weight M/p) |
| `ChargeBound` per atom | FAILS, 34 (the "fan" test; per-coordinate M = p, per-atom p/T) |
| mask through the last pair | CANNOT FAIL as an inequality (\|E[J′Z]\| ≤ E\|Z\| ≤ C/b ≤ G(D+1/p)/b for any mask); it is a different value in 114 pairs, e.g. −1171/1646568 against −5011/388773 |
| `earlier_block` with (n − 1)P/p | FAILS, 330 (at n = 1 trivially; at n = 2 at M = 0, R = 1 where nP/p is attained) |

## (a) Statement audit (re-derived from the Lean sources and the record; FIRST.md before)

The record's (4) (C4.36 §5, C4.44 §3.2 as (4) with C_n), in the record's index:
**|Z| ≤ C/p, E|Z| ≤ C/b, |E[JZ]| ≤ C(D + 1/p)/b**, Z = δ_(H,i)(S_+) − δ_(H,i−1)(S_−), S_− after n pairs, S_+ after
n + 1 = h, J = survival through n, D = max_H |δ_(H,j)(S)| at the frozen depth, expectation given the retained prefix.

- First ← `pointwise` (C = 2a(M+1) =: P), carried as the first conjunct of `four`. Second ← `absolute_mean`
  (C = `coarse n a` = (2 + 4·9^(n+1))a), second conjunct. Third ← `four`'s third conjunct, constant
  `constant n a` = max(`Tuple.rateK n`, 10·`coarse n a`); `large_drift` for D ≥ 1/10, `Tuple.uniform_drift` below.
- **Z.** `change z i d` = (centre_i − centre_(i+1)) − `lost z i d`, and `actual_change` gives δ_i + change = δ_(i+1):
  Z = δ_(i+1) − δ_i with Lean i = r+k+n, i.e. the record's δ_i(S_+) − δ_(i−1)(S_−). Depth indices agree.
- **Draw.** `run x · (n+1) k w`: C4.51's continued draw from word position k for n + 1 pairs, square (`turn`'s
  first argument) before cube, each letter uniform among the spare letters of its bin (rate p/(available − used),
  zero for zero and repeats), no kill. From the frozen history (2r lower letters, 2k word letters) of ONE lower root
  x and word pair w: per prefix, as the record's "given the lower prefix". Mass one from `Hits.total`.
- **Mask.** `mask x (k+n)` = `under (path x v) (2r + 2(k+n))`: every bin used at most ⌊p/2⌋ times among the first
  2i letters, the frozen history included, the last pair not tested. Legality is automatic under `run` (zero density
  otherwise). This is the record's J ("survival through n"). Checked on paths: my J counts the 2i letters.
- **Deadlines.** `hit` needs i < due q (Lean i): a coordinate can be lost at the last pair iff its deadline is ≥ the
  record's i (C4.44 §3.2: "only the k′ coordinates with deadline ≥ i"). `aligned z i`: an ordinary centre needs all
  deadlines > Lean i, the condition C4.52 (iii) said the bound on T must add. `history` uses min(l, t_q) pairs.
- **Centres.** `Family.center`: weighted (Σw)·Π_q λ_min(l, t_q), ordinary λ_l^a, λ_l = 1 − 2l/b: the record's.
- **D.** One test z with |δ_j(z)| ≤ D plus `Balanced` (every bin's spare fraction within D of λ_j) and `WordTests`
  (ordinary and narrow class fractions within D of λ_j^n) at the same D: these are the record's bin and word tests,
  so the record's D (a maximum over a family containing them) satisfies all three, given D < 1/10 and the size
  conditions. For D ≥ 1/10 Lean asks nothing of D (any D ≥ 1/10; |δ_j| ≤ D not needed): stronger than the record.
- **Differences of form, none an error.** `four` carries `ChargeBound` and every coarse hypothesis for all three
  conclusions though only the first uses `ChargeBound` and the small branch uses none of legality, cap,
  3(⌊p/2⌋+2(n+1)) ≤ 2p, R ≤ p^n (`absolute_mean`, `large_drift` state the others without it). 2(i+1) ≤ b is implied
  by the coarse hypotheses (§(d)); `earlier_block`'s 2(j+n) ≤ b (unstated in the notes) by 2(i+1) ≤ b. The record's
  one C becomes three explicit constants P, C, G; its "follows immediately from §4" becomes the hypothesis M.
- **Tests.** The record's H counts a sampled tuple only if its letters are distinct and in S; Lean's `alive` does not
  ask distinctness, so a record test is the Lean test without its non-distinct tuples (weights ≤ 1, marginals smaller).
  The coarse bounds cover the larger class (repeats, letter 0, any deadlines, arity above n); the small branch asks
  `distinct`.

## (b) The mass hypothesis `ChargeBound`

Σ_(v: d_vq = y) w_v ≤ M/p for every coordinate q and letter y. This is **the record's own §4 estimate** ("any
particular letter in a given position has probability O(1/p)") for a test sampled as a tuple, made a hypothesis
with an explicit M: not an added assumption, a named one. For the record's tests: bins M = 1; ordinary word classes
M = 1 exactly (`classM.out`: every ordinary class, every position); narrow classes M ≤ 4 under `Windows` (C4.50,
`narrow_tests` with C = 4); measured: narrow M between 1.0015 and 1.25 on nine small (p, R, n), with or without
`Windows`.
A bound per atom is not enough: the "fan" test (arity 2, atoms (x, t) for T ≤ 10 letters t, each 1/T) has per-atom
M_atom = p/T but per-coordinate M = p; when the last square is x it loses all its live weight, and the per-atom
form 2a(M_atom + 1)/p = 4(p/T + 1)/p fails in 34 (case, test) pairs.
**Why P has +1:** with M = 0 (no atoms, or weight 0 on every atom) the ordinary centre still drops by
λ_i^a − λ_(i+1)^a; at arity 1 that is 2/b, = P/p at R = 1 (`run-small.out`: 2/9, 2/11, 2/13, 2/21, 2/29).

## (c) The pathwise bounds (re-derived; tested on every path)

`charge_loss`: a lost atom is alive at i and has a coordinate with deadline > i equal to the last square or cube
letter; its weight appears at least once in charge(X) + charge(Y) (all coordinates, expired ones too: extra terms are
non-negative weight), so no disjointness is needed. `center_step`: 0 ≤ c_i − c_(i+1) ≤ (amplitude ≤ 1)·#moving·2/b;
2(i+1) ≤ b keeps λ_(i+1) ≥ 0 so x^a − y^a ≤ a(x − y) on [0, 1]. Then −2aM/p ≤ Z ≤ 2a/b and |Z| ≤ 2a(M+1)/p since
2a/b ≤ 2a/p. `earlier_block`: telescopes `actual_change` over the n steps j → j + n, each with 2(l+1) ≤ 2(j+n) ≤ b,
on ANY path d, compared with δ_j of any path e agreeing with d on the first 2j letters (`dev_eq`); so it holds on
every continuation, killed or not, of the frozen history. Tested on EVERY path (zeros and repeats
allowed) at seven (p, R, i), two with 2(i+1) = b: 2,623,212 evaluations of 356 random tests, no failure.

## (d) The mean

`expected_lost` uses `Hits.final_hits` .2.1 and .2.2.1 (square, resp. cube, last letter equals y: ≤ 9^(n+1)·2/b),
`expected_charge` (total weight ≤ 1, a coordinates): E[lost] ≤ 2·a·2·9^(n+1)/b; plus the centre ≤ 2a/b:
C = (2 + 4·9^(n+1))a, as in my FIRST.md. No `ChargeBound`, no balance, no word test. Hypotheses beside C4.53's
`final_hits`: identical (coprime, frozen legal and under, 3(⌊p/2⌋ + 2(n+1)) ≤ 2p, R ≤ p^n, k + n + 1 ≤ m), plus
2(i+1) ≤ b, **which the others imply** (2j ≤ R⌊p/2⌋ by the cap, 2(n+1) ≤ (2p − 3⌊p/2⌋)/3, sum < pR): redundant,
harmless (exhaustive integer check, p ≤ 400, R ≤ 40: no violation, `B/implied.out`). Equal final offsets: `final_hits` bounds each slot's marginal, the cube's included when the offsets agree
(C4.53); my enumeration has both equal and unequal last offsets in every R ≥ 2 case.

## (e) The masked drift

`abs_mask`: |E[J f]| ≤ E|f| by monotonicity against ±|f|, whatever the correlation of J and Z (my cases: J and Z
correlated, e.g. j = 13 below). `large_drift`: D ≥ 1/10 gives 1 ≤ 10(D + 1/p), equality D = 1/10 included.
`four` for D < 1/10 passes to `Tuple.uniform_drift` (statement as the 2026-12-29h compile report prints it):
hc (coprime) ← outer; x, w, hk ← outer; Windows p R n l t ← `fine` (∃ l t); Fine.Balanced (path x w) (2r+2k)
(2(n+1)) u D ← `fine`; Avoid.WordTests p R n (alphabet (path x w) (2r+2k)) u D ← `fine`; z; arity ≤ n,
`distinct`, `aligned z (r+k+n)` ← `fine`; u = Family.density (pR) (r+k) by `rfl` (u = λ_j); 2(i+1) ≤ pR ← outer;
|dev z (r+k)| ≤ D ← `fine`. Nothing is dropped or weakened; the outer coarse hypotheses are carried but not used
there. The mask is `mask x (k+n)` in both branches. `constant n a` = max(rateK n, 10·coarse n a), so either branch's
bound is ≤ G(D+1/p)/b. Only the D < 1/10 branch rests on pull request 250.

## (f) What the Taylor step needs

C4.36 §6 uses, at the record's depths: (1) "the exponent before the last pair differs from σtδ_(H,j)(S) by O(t/p)"
= |δ_(i−1)(S_−) − δ_j(S)| pathwise: `earlier_block` (nP/p, Lean i vs j: the right depths, every continuation); (2)
|tZ| = O(t/p): `pointwise`; (3) the error O(t²E[Z²] + (t²/p)E|Z|) = O(t²/(pb)): `second_moment` (PC/(pb)) and
`absolute_mean`·P/p; (4) the signed first-order term: the third bound. C4.44 §3.3 says the same ("replacing the
prefactor ... costs O(C_n t²/(pb)) ... by (4) and at most 2h deletions": `earlier_block` times `absolute_mean`).
So these are the absolute inputs, in form, constant and depth. Still missing for T: `Balanced` and the two word tests derived from an indexed test family
(issue 257), the exponential Taylor estimate itself with these inputs, the sum over the family and both signs with
the family's D, the bound on T, and after it (6) to (8), §6.2 and §7.

## (g) Sizes (exact, `sizes.out`)

At n = a = 800: C = (2 + 4·9^801)·800 has **768 digits** (10^767 ≤ C < 10^768); K_800 = `Avoid.constant 800` has
487 digits (C4.57's 10^486); F_800 = `rateK 800` has 771 digits, **10^770 < F_800 < 10^771**; **10C < F_800**, so
G = F_800. C/G ≈ 1/800 (0.00125 printed); at n = 800, a = 1, C/G = 1/640000; at
n = a = 1129 (C4.37's constants) C has 1082 digits, F 1086, C/G ≈ 1/1129. At n ≤ 2, G = 10C (F_n < 10C).
Content: (1) |Z| ≤ P/p is below 1 only for p > 2a(M+1) (p > 8000 at a = 800, M = 4); (2) E|Z| ≤ C/b is below 1
only for b > C ≈ 10^767, and improves on the pathwise bound P/p only for R > C/P, about 10^763 (M = 4) to 10^764
(M = 1), so on the recorded range R ≤ p^7 only for p above about 10^109; (3) for D ≥ 1/10 the third bound is
10C(D + 1/p)/b ≥ C/b: **no content beyond the second**; for D < 1/10 it is below the second only when
D + 1/p < C/G (1/800 at n = a = 800) and below 1 only for b > G(D + 1/p). All three are exp(O(n)) constants; they
are vacuous at every size a computation reaches, as the notes say.

## (h) The claim's rules (issue 255), one by one

- Actual continued square-first draw: **met** (`run`, C4.51's tree, square then cube, no kill; my enumeration is
  that draw, built from §3.4, and reproduces the contributed survival numbers).
- Earlier survival mask: **met** (`mask x (k+n)`: frozen history plus the first n new pairs).
- Both centre conventions: **met** (`Test.weightedCenter`; every test of mine in both conventions).
- Deadlines in the block: **met** for the weighted centre in all three bounds and for the ordinary centre in the
  two coarse ones; the ordinary centre needs all deadlines > i in the small branch only (`aligned`), as C4.52 (iii)
  requires. My "mixed" test (deadline j + 1 inside the block) and "fixed" (deadlines i and j) in both conventions.
- Boundary cases, cap crossings, equal offsets by exact enumeration: **met** by the contributed `check.py` (read)
  and independently by mine (frozen bin at the cap at p = 9; crossings inside the block at (21,2,1,5),
  (33,2,2,13), (33,2,2,14); equal and unequal last offsets in every R ≥ 2 case; 2(i+1) = b on every path).
- No balance or word-test estimate imported into the coarse case: **met** (`absolute_mean` uses `Hits` only;
  `normalized` uses `Hits.total`, not a balanced normalisation).
- Test-family derivation and Taylor step kept separate: **met** (neither is claimed; NOTES lines 99 to 103).
- The combined statement depends on pull request 250: **met**, said in the notes' first paragraph and in `four`.

## (i) My programs and mutants

`B/exact.py` builds the draw from §3.4 and C4.51: lower letters, two words of length k + n + 1 in fixed classes mod
R^(k+n+1); at word position q the forced offset is t·p^(−q) mod R, t = ((C − low) mod R^(q+1))/R^q; each letter
uniform among the spare letters of its bin; no kill. The first n new pairs letter by letter (at R = 1 the letters no
test names merged by multiplicity, checked equal to letter by letter on three cases); the last pair exactly.
`B/brute.py` re-evaluates three cases by plain enumeration of every path, the words moved as Lean's `turn` moves
them, H from its definition (12, 46,872, 146,813 paths: E|Z|, E[JZ], E[Z²] equal for all 22 test-centre pairs).
Cases (`run-small.out`, `run-n2.out`), (p, R, j): n = 0: (9,1,2) frozen bin at the cap, (11,1,0), (13,1,1); n = 1:
(21,1,3), (21,2,5) near the cap, (21,2,4) in three word classes, (23,3,4), (21,4,3), (25,2,3), (27,2,1), (29,2,2),
(29,1,1); n = 2: (33,2,13), (33,2,14) (contributed data), (53,1,2), (73,1,2), (35,3,19), (33,2,12); `extra.py`:
R = 1, p = 10007 (n = 1, 2), 1000003, 10^9 + 7 (n = 2); `repro.py`: the contributed (21,2,1,8). Tests, each in
BOTH centres: "open" (deadlines i+1, i+2), "mixed" (deadline j+1 inside the block), "repeat" (atom (x, x), an atom
with letter 0), "stale" (deadline 0, frozen letter), "fixed" (deadlines i and j), "empty" (arity 0), "zero_mass",
"zero_w", "heavy" (M = p/2), "frozen_hit", "fan"; at n ≤ 1 every bin and, at n = 1, every narrow class mod R².
`B/pathwise.py`: every path of length 2(i+1) (zeros, repeats) at (p, R, i) = (3,2,2), (2,3,2), (5,1,1), (7,1,2),
(3,1,0), (2,2,1), (4,1,1), random tests of arity 0 to 3, deadlines 0, 1, i, i+1, i+2, ∞, both centres, every j.
**Results.** 20 cases, 5,449 inequality checks (each bound, each test, each centre), **no failure**; mass exactly 1
in every case; 532,752 direct recomputations of Z agree with the loss formula; the merged R = 1 enumeration equals
the letter-by-letter one on three cases. Crossings: Pr(J = 1) < 1 at (33,2,13), (33,2,14); final survival < 1 at
(21,2,5), (35,3,19), (33,2,12) and the two contributed rows. Sharpness: `pointwise` and `earlier_block` are attained
(ratio 1); E|Z| ≤ C/b/12 and E[Z²] ≤ PC/(pb)/19 everywhere. **Small branch:** hypotheses of `uniform_drift`
checked exactly (Windows by search, Balanced, WordTests over every class, |δ_j| ≤ D < 1/10, a ≤ n, distinct,
aligned) in 31 rows of `run.py` (R = 1, p = 29, 53, 73) and 25 of `extra.py`; there |E[JZ]|·b/(D + 1/p) ≤ 4.18
against G ≥ 1352 (n = 1), ≥ 2.5·10^4 (n = 2): never within a factor 300 of the bound.
At R ≥ 2 it is out of reach: `Windows` needs n ≥ 3 (R = 2 from p = 9, R = 3 from p = 28, R = 4 from p = 65,
`classM.out`), and then 40(n+1) ≤ 3p asks p ≥ 54, i.e. about 10^10 paths for the first n pairs.

## (j) The contributed `check.py` (read, not run)

Seven rows (p, R, n, j) = (9,1,0,2), (21,2,1,8), (33,2,2,13), (33,2,2,14), (53,1,2,2), (73,1,2,2),
(10^9+7,1,2,2), groups 12, 54, 476, 476, 229, 229, 229: R = 2 rows enumerate the first n pairs letter by letter
(k = 1, words b^m − (b − c)b + a, m = n + 3) and merge untracked letters at the last pair; R = 1 rows merge from
the start. It asserts mass one, the pathwise interval, `pointwise`, `earlier_block`, the mean, the second moment
and |E[JZ]| ≤ E|Z| on seven hand tests in both centres, M the tight per-coordinate value. **Real:** the pathwise and
mean checks; the mask index at (33,2,2,13), the only row with both masks strictly between 0 and 1; |Z| = 2/p at
M = 0. **Vacuous or redundant:** (21,2,1,8) has Pr(J = 1) = 0, so E[JZ] = 0; at n = 0 `earlier_block` is 0 ≤ 0 and
the small branch cannot apply (a ≤ n); |E[JZ]| ≤ 10C(1/10 + 1/p)/b follows from its own |E[JZ]| ≤ E|Z| ≤ C/b; the
small-branch inequality is vacuous at p = 73 (G ≥ 2.9·10^4 at n = 2 against b = 73) and has content only at
p = 10^9 + 7. No R ≥ 3, the small branch only at R = 1, no test of the record's word or bin kind, no mutant. Its
hand-coded K is `Avoid.constant` (compared with `Avoidance.lean` line 38).
**Reproduced by my program** (different code, letter-by-letter enumeration at R = 2): at (33,2,2,13) Pr(J = 1) = 5/21, survival after
the last pair 13/216, E[JZ] = −5011/388773 for the ordinary "open" test and −1171/1646568 with the later mask; at
(33,2,2,14) Pr(J = 1) = 9/38, final survival 0; at (53,1,2,2) the weighted "open" start discrepancy 1836/14045 > 1/10;
(21,2,1,8) (rebuilt from its stated data) Pr(J = 1) = 0 and final survival 0; at
(10^9+7,1,2,2) the mixed weighted example has F_n(D + 1/p)/b < E|Z|/100, as claimed (`extra.out`).

## (k) The record

**May state** (proved in Lean, contributed, compiled here unmodified, 15 theorems on the three standard axioms):
for b = pR, p and R positive and coprime, a lower root of r pairs and two words of length m ≥ k + n + 1, the 2j
frozen letters nonzero, distinct, at most ⌊p/2⌋ in each bin, 3(⌊p/2⌋ + 2(n+1)) ≤ 2p and R ≤ p^n (these imply
2(i+1) ≤ b), under C4.51's continued square-first draw for n + 1 pairs, for every test (arity a, weights ≥ 0 of
total ≤ 1, any letters and deadlines, either centre) with total weight ≤ M/p on any letter in any one coordinate,
Z the change of the centred test across the last pair and J the cap survival through the first n new pairs:
|Z| ≤ 2a(M+1)/p on every path; E|Z| ≤ (2 + 4·9^(n+1))a/b (no mass bound needed); |E[JZ]| ≤ max(F_n, 10C)(D + 1/p)/b
for every D ≥ 1/10 with nothing more, and for D < 1/10 under `Windows`, `Balanced`, `WordTests` at D (hypotheses
Lean does not derive), a ≤ n, distinct letters in each positive-weight atom, all deadlines of an ordinary-centred
test beyond i, |δ_j| ≤ D. Also −2aM/p ≤ Z ≤ 2a/b, |δ_i − δ_j| ≤ n·2a(M+1)/p on every continuation, E[Z²] ≤ PC/(pb).
Sizes: C has 768 digits at n = a = 800, 10^770 < F_800 < 10^771, the third bound beats the second only for
D + 1/p < C/G (1/800 there); all constants exp(O(n)); vacuous at computable sizes.
**Rests on the unrefereed pull request 250:** exactly the D < 1/10 branch of the third bound (`uniform_drift`, its
`rateK`, through it C4.57's `Avoid.constant` and three hypotheses). Without `uniform_drift`, the first and second
bounds, the third for D ≥ 1/10, `range_change`, `earlier_block`, `second_moment` stand; they use C4.52's `LastHits`,
C4.53's `final_hits` and `total`, and of 250 only `TupleMean`'s `av`, `mono`, `add`, `scale`, `sum_av` (order and
linearity of the expectation; `mono` from C4.53's `endpoint`, `unroll` and non-negative likelihoods; compiled, not
refereed; I read them: they state what their names say).
**Must not state:** that `Balanced` or the word tests are derived (issue 257), the Taylor step, the bound on T, (6)
to (8), §6.2, §7, the chain, or anything about conjecture 4, which is OPEN (C4.55 stays on paper, conditional,
asymptotic, read here only). **Target B step (1):** "the two absolute bounds and both discrepancy regimes of (4)"
are in Lean, the small regime conditional on pull request 250 and on its three hypotheses; next: `Balanced` and
the word tests from an indexed family, the Taylor step with these inputs, the bound on T.

## Compile report and rule slips

`contrib-checks/compile-2026-12-29i/REPORT.md` exists (read after my reading of the Lean sources and before my
numbers): all three modules and its check file exit 0, no warning, 15 theorems on the three standard
axioms. Its printed statements of `ChargeBound`, `charge_loss`, `range_change`, `pointwise`, `earlier_block`,
`absolute_mean`, `large_drift`, `second_moment`, `constant`, `four` and of `Tuple.uniform_drift` agree with my
reading in §(a) and §(e) hypothesis by hypothesis, including the mask at k + n, u = λ_j, and the implication form
of the fine package. Its one remark (`earlier_block` needs 2(j + n) ≤ b, unstated in the notes) is mine in §(a):
implied by 2(i + 1) ≤ b. My own rule-5 scan of the three files: no hit.

**Rule slips of my own.** (1) My first detached start on the M4 was not detached (zsh put the `cd` inside the
background job; no PID file); the ssh call outlived its limit and the harness moved it to the background, which
writes its (empty) task output under `/tmp` on ivory. (2) I looked at the second, detached run three times before
its due time and read the clock many times while waiting; I then stopped it by its recorded PIDs (no `pkill`) and
ran the rest in the foreground, one process at a time, each call under ten minutes, the busy count (0) before each.
(3) Some times in `B/FIRST.md` and `B/runlog.txt` were read with `date -u` in the call just before the write.
Otherwise: no compile, no eventeo, nothing written under `/tmp` by me, Python on ivory only for file edits and one
check of under a second (`timeout 20`, `nice -n 19`); no error file copied here; the M4 error files deleted.
