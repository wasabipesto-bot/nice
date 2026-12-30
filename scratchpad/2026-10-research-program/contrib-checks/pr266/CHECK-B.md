# Check B of pull request 266 (`contrib/lumen/exceptional-sum/`, claim 265), referee B

Written 2026-12-30 (begun after 05:47 UTC; `date -u` 06:04 UTC before writing). Method B: the objects rebuilt from
the recorded definitions (C4.36 §2, C4.49, C4.63) in programs of my own (`B/enum.py`, `B/arith.py`, `B/offsets.py`,
exact integers and fractions, run on the M4), both sides of the named statements evaluated where they have small
instances; the Lean read as statements. **Lean not compiled by me.** The compile report of this batch
(`compile-2026-12-30a/REPORT.md`) did not exist when these verdicts were written; it appeared afterwards (recorded
06:06 UTC by its note) and I read its section on 266 then: exit code 0, no warning, all 24 theorems on the three
standard axioms; its printed statements of the named items agree with my reading term by term (depths, inverse
v_j, the unnormalised ν, `Drop`, `loss`, U = p·N_*), including its remarks that `detect` needs only j ≤ s and that
C ≤ K is used only through 264's `fixed` / `growing`. No verdict below changed. `B/FIRST.md` was written before the contributed argument was read beyond its statement.
Conjecture 4 is OPEN; nothing here decides it. C4.55 is on paper, conditional, asymptotic, read here only.

## Verdict first

**No error, no gap in what is claimed, no counterexample, no hypothesis that nothing satisfies.** Every named
statement I could evaluate holds on every case reached; the two remaining-mass statements and the arithmetic
module could only be read (their hypotheses need log p ≥ 100·`coeff n M`, at least 1.827·10^777 at n = 800), and
their arithmetic was redone by hand and in exact integer form. **Differences from the recorded text (none an
error; each must be stated with the record):**

1. The conclusion is a **comparison**, ν_s1 ≥ ν_d1 − 1/(4p), not the record's ν_s1 ≥ 1 − o(1) of C4.36 §7: no lower
   bound on ν_d1 (ν_d1 = 0 is allowed; at s = d the statement is empty).
2. The starting hypothesis is **A_i ≤ p·N_* for 1 ≤ i ≤ d**, assumed (the record's §6.2 has A_i = O(N_*), argued in
   writing). It is a property of the actual object, not a free parameter: nothing here proves it.
3. The exceptional term bounded is C4.49's E_j (single-bin lower tail at deadline s), not the record's
   ν_j{D_j ≥ 1/10}; the event is contained in the record's (point (b)), which is all §7 needs. Its bound is
   ((n + 1)U + 1)·exp(sc)·exp(−p^(1/4)/10), where exp(sc) ≤ exp((log p)³) is NOT p^(O(1)) as the record writes: K ≥
   C forces K, hence sc, to grow with log p. It is still beaten by exp(p^(1/4)/10) (point (f)).
4. Steps d ≤ i < s (C4.49's short depth i; the record's long depth i + 1 runs over d < i + 1 ≤ s: the same range),
   at most b/8 steps (the record: "at most p^8"), loss per step at most 2/(pb) (record: p^(O(1))e^(−p^(1/4)/10) +
   2ε_(i−1)).
5. Hypotheses the record does not carry: max(1, C) ≤ K ≤ log p/100 (only through pull request 264's delayed
   bound), `Average.Data extra (s−1) n s M` (M ≥ 4, the square condition, extras `Ready`), inverses at every index,
   a₀ any unit below p (record: a₀ = 2), the thresholds 10000·H·L ≤ log p. The family is C4.63's (word centre of
   C4.63 (i)), the potential C4.65's at the schedule temperatures.

## (a) Statement audit (read; the record's §7 written out)

Record (C4.36 §7): for d < i ≤ s, ν_i1 ≥ ν_(i−1)1 − p^(O(1))e^(−p^(1/4)/10) − 2ε_(i−1), with ν_j{D ≥ 1/10} ≤
p^(O(1))e^(−p^(1/4)/10) "since the potential contains the exponential of the maximum"; summed over the depths with
ν_d1 = 1 + O(d²/p) from §2 to give ν_s1 ≥ 1 − o(1). Which Lean statement carries which part:

- "the weighted mass where D ≥ 1/10 is small": `detect` (bad ⇒ D_j ≥ 1/10) and `exceptional_le`
  (E_j ≤ A_j / exp(p^(1/4)/10), 1 ≤ j ≤ s, K ≥ 0); `floorTemp p` = exp(log p/4) = p^(1/4).
- "p^(O(1))": pull request 264's `Delayed.fixed` / `growing` (A_m ≤ ((n+1)U + 1)·exp(m·c)) inside `sum_loss`.
- the one-depth step: C4.49's `fixed_step` / `variable_step`, rewritten by `identify` with `total_eq` into `Drop`
  (ν_i1 − E_(i−n) − 2E ≤ ν_(i+1)1, E ≥ 0, E^N ≤ p^(−i)); supplied by `fixed_drop`, `growing_drop`.
- "2ε_(i−1)" made summable: `small` (2E ≤ 1/(pb) for (a + 3)N ≤ i).
- the sum: `telescope`, `sum_loss`, `projection_cost`; the records `fixed_mass`, `growing_mass` (any U ≥ 0).
- the final arithmetic: `cubic`, `three`, `room`, `rate_cost`, `size_cost`, `startup`, `cost`; the end statements
  `fixed_remaining`, `growing_remaining` (U = p·N_*, N_* = `Fintype.card (Slot p R n s)`).
- not carried: ν_d1 = 1 + O(d²/p) of §2, A_i = O(N_*) of §6.2, the root count, the transfer.
24 public theorems (2 + 3 + 3 + 3 + 2 + 2 + 5 + 2 + 2) and 4 definitions (`floorTemp`, `total`, `Drop`, `loss`), as
the notes say. Rule-5 scan of the nine files (my grep): no hits.

## (b) The exceptional event (re-derived; evaluated)

- `Adjacent.bad x j`: ∃ c, 1/10 ≤ (1 − 2j/(pR)) − #spare(x, 2j, c)/p; spare = nonzero letters of bin c not among the
  first 2j letters; denominator p for every bin, the zero bin included. `Indexed.bin_value` reads
  #spare(x, 2·min(j, t), c)/p, `bin_center` gives `Family.density (p·R) (min j t)`; at t = s ≥ j these are the same
  two numbers (`Nat.cast_mul` turns the base p·R into p·R). So bad ⇒ δ ≤ −1/10 ⇒ |δ| ≥ 1/10 ⇒ D_j ≥ 1/10 through
  `bound_iff`, equality included. Only an implication. Sound.
- `exceptional_le`: t_j = `temp p R s K j` ≥ t_s = p^(1/4) by `cooling` (K ≥ 0, j ≤ s); on a bad root
  exp(p^(1/4)/10) ≤ exp(t_j·D_j) ≤ V_j(t_j) (`witness`); multiplied by the mass (≥ 0) and averaged with the SAME
  `expect` over Fin(p^(j−1)) as `nu`; on other roots 0 ≤ mass·V. The indicator is an `if` on the root: once per
  root whatever the number of bad bins; nothing is normalised. `A` at j ≥ 1 is `nu p R j (v j) a₀ (potential …)`
  (264's `level`, the zero convention not reached since 1 ≤ j). Sound.
- Same event, same object: `Drop` uses `exceptional p R (i−n) (v (i−n)) a₀`, which is what C4.49's steps produce
  (their inverse b at depth q − n is `hv (i−n)`); `exceptional_le` is applied at j = i − n with the same v, a₀ and
  width-0 root path `rootPath p R j 0 (v j)` as `nu`. Yes: the same depth, inverse, root and width.
- **Measured** (`enum.py`, 28 listed cases, 2,624 roots, p = 3, 5, 7, 10, 11, 13, 17, 23, R = 1 to 4, j = 1 to 3,
  s = j to j + 2, n = 1, 2 with all word tests computed; and a search over prime p ≤ 19, R ≤ 8, j ≤ 3, every a₀):
  bad ⇒ D_j ≥ 1/10 and the deadline-s bin at ≤ −1/10: **0 failures**. Exact equality λ_j − H_c = 1/10 on a prime
  case (p = 5, R = 4, j = 3: 16 bad bins at equality) and on R = 1, p = 10 (one bin, δ = −1/10 on every slot); two
  bad bins on one positive-mass root (p = 13, R = 4, j = 3: 10 roots; p = 5, R = 4, j = 3: 8); an upper deviation
  ≥ 1/10 with no bad bin on positive-mass roots (e.g. p = 11, R = 2, j = 2, a₀ = 6: 6 roots; 62 such (p, R, j, a₀) in
  `search.out`); R = 1 (one bin, δ = −1/p: bad iff p ≤ 10; p = 11: never bad).
- `exceptional_le` at the rational temperature t = T·ln 2 (T a multiple of 10 and of every deviation's
  denominator, so every exponential is a power of 2), V_j with all bins at every deadline, all word tests and the
  2·b^40 padding slots: holds in every evaluation (52 in `table.out` and `cases.out`, 30 with E_j > 0, and 24 more at p = 10 in
  `search.out`); it holds even with V_j restricted to the
  bins. Ratio of the bins-only side to E_j·e^(t/10): about 1 at p = 10 (tight), 10^1 to 10^69081 elsewhere.

## (c) The original mass and the error (evaluated; read)

- `total_eq`: `originalMass p R (j−m) m c a₀` = ν_j1 for every m ≤ j and any two inverses. The digits of
  R^j(c·y^e mod p^j) < b^j do not depend on the split, and the inverse is unique mod p^j. **Measured:** the split
  path (low j − m pairs from rep mod b^(j−m), high m pairs from rep div b^(j−m)) equals the unsplit path, with
  equal mass, at every width and for c, c + p^j, c + 5p^j: 31,236 comparisons, 0 failures; the falling-factorial
  weight equals the sequential product of p/(m_c − k) on every root. Sound.
- `small`: `Delayed.enough` with R := pR ≤ p^(a+1) (so A := a + 1, needing (a + 3)N ≤ i) gives
  (2·p·(pR))^N ≤ p^i; `Delayed.error` with that "R" gives 2E ≤ 1/(p·pR) from E^N ≤ p^(−i). Both are arithmetic
  lemmas over any positive integers, so the substitution is sound (it changes no path). The E is the E of `Drop`,
  i.e. C4.49's ε at short depth i, with N = 1000 (fixed) or 1000(a + 1) (growing). **Measured** (`arith.py`): the
  integer inequality on 7,552 grid points (p ≤ 13, R ≤ p^a, a ≤ 2, N ≤ 4), 0 failures; one step below (a + 3)N it
  already fails on 144 of the grid's families. p = 2, R = 1, N = 2: i = 4, E = 1/4 meets E^N ≤ p^(−i) and 2E ≤ 1/b
  but not 2E ≤ 1/(pb) (and i = 4 < 6 = (a + 3)N); i = 6, E = 1/8 meets it with equality. Reproduced.

## (d) The steps of C4.49 (read; hypotheses one by one)

`fixed_step` needs: p prime, 5 ≤ p, a₀ unit < p, coprime, R² ≤ p^15, 20·801 ≤ p, 3/4 ≤ density at q − 800,
160,900 ≤ q, the three inverses, 100^2000 ≤ p³. Supplied: `inputs` (from 10000·H·L ≤ log p ≤ p − 1: 20(n + 1) ≤ p;
100^(2000H) ≤ e^(200000H) ≤ p³ since log p ≥ 460,000H), `density_ok` (8(q − n) ≤ 8s ≤ b), `Family.room`
(d ≥ 2000HL = 15,228,000 ≥ 160,900 at n = 800), `hv`. `variable_step` additionally: n ≥ 1 (block a ≥ 10), widths
⌊q/(100(a+1))⌋ ≥ 2n + 7 and ⌊(q+1)/(100(a+1))⌋ ≥ 2n + 9 from `Family.large` at depths i and i + 1 (`Depth` passes
upward from d), 100^(2000(a+1)) ≤ p³. All met. The two widths are evaluated separately (a width jump between i and
i + 1 is allowed; `identify` takes both widths through `total_eq`). Common lower depth i − n: at the first short
depth d it is d − n ≥ 1 (n + 1 ≤ d from `room` / `ample`), at the last s − 1 − n ≤ s; at s = d no step.

## (e) The sum (re-derived; synthetic sums evaluated)

`telescope`: f(i) − L ≤ f(i+1) for d ≤ i < s gives f(d) − (s − d)L ≤ f(s) (induction from d; s = d empty).
`sum_loss`: per step, E_(i−n) ≤ A_(i−n)/e^(p^(1/4)/10) ≤ ((n+1)U + 1)e^((i−n)c)/e^(p^(1/4)/10) ≤ … e^(sc)/…
(c ≥ 0 from `covers`, K ≥ 1), and 2E ≤ 1/(pb); so L = `loss` = ((n+1)U+1)e^(sc)/e^(p^(1/4)/10) + 1/(pb).
`projection_cost`: (s − d)/(p·pR) ≤ 1/(8p) from 8(s − d) ≤ 8s ≤ pR; 1/b per step would give up to 1/8 (measured:
(7, 8, s = 7, d = 0) gives exactly 1/8). **Measured:** 3,000 synthetic exact sequences (s − d ∈ {0, 1, 2, 5, 9}),
0 failures, 1,573 at equality. Lower depths: (d, s, n) = (801, 802, 800) gives the single lower depth 1. Sound.

## (f) The final arithmetic (redone by hand, exact integer forms)

X = log p. `room`: 10000 ≤ X and L ≤ X from `Ready` (10000·H·L ≤ X, H, L ≥ 1). `startup`: U ≤ pN_*, n + 1 ≤ L ≤ X
≤ p − 1 give (n+1)U + 1 ≤ p(p − 1)N_* + pN_* = p²N_*; log N_* ≤ LX ≤ X² (`Delayed.log_bound`, needs s ≤ pR,
R ≤ p^a, p ≥ 5); log(p²N_*) ≤ 2X + X² ≤ X³. `rate_cost`: sc ≤ (K/8)(LX + 2) (`Delayed.exponent`) ≤ (X/800)(X² + 2)
≤ X³ (the notes use the looser K/8 ≤ X/2). `size_cost`: pb ≤ p^(a+2) = e^((a+2)X) ≤ e^(X³). `three` with `cubic`:
e^(X/4) ≥ (X/20)^5 ≥ 30X³ (at X = 10000: 500^5 = 3.125·10^13 against 3·10^13, ratio 25/24; the second inequality
holds from X ≥ 9,798) so x·e^y·z ≤ e^(3X³) ≤ e^(e^(X/4)/10): exceptional loss per step ≤ 1/(pb); total ≤
2(s − d)/(pb) ≤ 1/(4p). **K ≤ log p/100 enters** in `rate_cost` and inside 264's records; **K ≥ 1** in `covers`
(c ≥ 0) and 264's records; **K ≥ C** only in 264's records (the passage (6) to (8)); **K ≥ 0** in `cooling`.
Sound.

## (g) What the conclusion is (read)

ν_s1 ≥ ν_d1 − 1/(4p), d ≥ e^(2X/5), d ≤ s ≤ b/8, against the record's ν_s1 ≥ 1 − o(1) for d = ⌈p^(2/5)⌉: a
comparison with an explicit loss and no use of §2. The hypothesis A_i ≤ pN_* is weaker than the record's O(N_*) by
the factor p (no factor for the number of bins). **Witness in formulas** (all hypotheses except `init`): p prime
with log p ≥ 100·`coeff 800 4`, R = 1, v_i = 1, a₀ = 2, M = 4, K = `coeff 800 4`, all extras vacant, d =
⌈e^(2X/5)⌉, d ≤ s ≤ ⌊p/8⌋. `init` (A_i ≤ pN_*) is a property of the actual A_i, claimed by pull request 268, not a
free choice; without it the statements say nothing. **Smallest admissible log p:** fixed row 100·`coeff 800 M` with
M ≥ 4: at least 1.827·10^777 (my exact lower bound from the second term (4n + 1)·2n(M + 1)·(2 + 4·3^(2n+2))·n of
`coeff`, a 776-digit integer, matching the recorded 1.827·10^775; 76,140,000 from `Ready` is not binding); growing
row at a = 0 (n = 13): at least 8.19·10^20 (the same lower bound; 590,000 from `Ready` not binding); I did not
recompute `coeff` itself. Vacuous at every size a computation reaches. ν_d1 = 0 is allowed.

## (h) The claim's rules (issue 265), one by one

- the bin at a live deadline: met (deadline s ≥ j; measured: deadline 0 does not detect, mutant below).
- one-sided threshold with equality: met (`≤`, equality cases measured).
- killed weight at the lower root, no normalising, no bin counted twice: met (`if bad then mass`, one `if` per root,
  `expect` over all p^(j−1) roots, killed roots weight 0).
- original weights across split widths: met (`total_eq`, measured at every width and three representatives).
- j = i − n at the first and last short depths, s = d, a width jump: met ((d), (e)).
- both projection errors small after summation: met (2E ≤ 1/(pb) per step for the larger of the two errors, which
  C4.49's `depth_step` takes as ε; total ≤ 1/(8p)).
- no claim of initial estimates, transfer or a conjecture result: met (notes, "Left open").

## (i) Own programs: mutants

| Mutant | Result |
|---|---|
| bin read at deadline 0 instead of s | fails: (11, 3) 53 roots, (13, 4) 169, (17, 4) 100, (23, 3) 487, (13, 2) 144; cannot fail at p ≤ 10 (the zero bin has |δ| = 1/p ≥ 1/10 at deadline 0) |
| centre λ_t (= λ_s) for λ_min(j,t) | fails when s > j: (13, 4, j = 3, s = 5) 117 roots, (13, 2) 83, (5, 3) 12, (11, 2) 4, (5, 2) 3; cannot fail at s = j |
| strict threshold (conclusion D_j > 1/10) | fails at p = 10, R = 1 (D_j = 1/10 exactly; 1 to 8 roots per case); at prime p no bad positive-mass root with D_j = 1/10 found (search p ≤ 19, R ≤ 8, j ≤ 3): other slots exceed 1/10 there |
| bad bin counted once per bin, not per root | cannot fail against `exceptional_le`: each bad bin has its own deadline-s slot contributing e^(t|δ_c|) ≥ e^(t/10) to V_j; it only weakens the steps. Measured E′ > E (13, 4): 483587/348480 against 149929/116160 |
| division by the total mass | cannot fail against `exceptional_le` on any case reached: where ν_j1 > 1 it only shrinks the left side; where ν_j1 < 1 (p = 5, R = 4, j = 3: E_j = ν_j1 = 5/6) the normalised side is 1 and still has room about 10^2 at T = 10; to fail it needs ν_j1 < 1 with V_j near e^(t/10) on bad roots, excluded by the 2·b^40 padding slots and, at prime p, by D_j > 1/10 on bad roots. The notes' remark that dividing changes the value in rows 1 and 3 is reproduced (E < total there) |

## (j) The contributed `check.py` (read, not run) and its table

Its 4,432 comparisons = 4 × (121 + 169 + 289 + 529): split path against a CRT lift and sequential against
falling-factorial weight, ONE inverse representative (c + 3p^j), a₀ = 2, j = 3. Its "signed control" uses only the
R live bins at depth j (no deadlines, no words, no padding), and its pathwise assertion is implied by `bad` itself
(10pR·gap ≥ pR): near-vacuous for `exceptional_le`. `boundary()` uses p = 20 with R = 2 and R = 4, not coprime,
on hand-written rows, not root paths. `intervals()` checks the identity i − ⌊i/w⌋ + (⌊i/w⌋ − n) = i − n and a
synthetic charge with constants 1/12, 1/30 unrelated to the bounds. **The table, all four rows reproduced exactly**
by `enum.py` (`table.out`): (11, 3) 40 killed, 38 surviving bad, 35453/50400, 2960749/2268000; (13, 4) 31, 138,
149929/116160 = total; (17, 4) 44, 93, 353617/698880, 25411753/20966400; (23, 3) 187, 342, 5243977/4476780 =
total. **Why two rows have E = total** (`offsets.out`): the first letter pair is always in bin 0 (V ≡ 0 mod R).
At (13, 4), λ_3 − 1/10 = 51/65, so the zero bin is bad once it holds 2 letters: every root. At (23, 3) the first
TWO pairs lie in bin 0 on every root (offset pattern (0, 0, 0, 0, ·, ·)), and the zero bin is bad once it holds 4
letters (λ_3 − 1/10 = 187/230): every surviving root is bad (the 42 non-bad roots are all killed). The
p = 2 error control reproduced ((c)).

## (k) The record

**Uses.** From pull request 264 (merged, not refereed by me): `Delayed.fixed` and `Delayed.growing` with all their
hypotheses (p prime, a₀ a unit below p, p ⟂ R, R² ≤ p^15 resp. R ≤ p^a, `Depth p d`, `Ready`, inverses at every
index, 1 ≤ K ≤ log p/100, `coeff n M` ≤ K, `Data extra (s−1) n s M`, U ≥ 0, A_i ≤ U for 1 ≤ i ≤ d, m ≤ s; used at
m = i − n ≤ s); `error`, `enough` (with pR for R); `witness`, `pos`, `log_bound`; `cooling`, `covers`; `exponent`;
the definitions `A`, `level`, `temp`, `ratio`, `rate`, `logSlots`. From C4.49: `bad`, `density`, `fraction`,
`exceptional`, `originalMass`, `fixed_step`, `variable_step`, `nonneg`, `rootPath`. From C4.63: `family`,
`discrepancy`, `bound_iff`, `bin_value`, `bin_center`, `Extras`. From C4.65: `nu`, `potential`, `Data`,
`lower_agree`; `Family.room`, `large`, `Ready`, `Depth`, `block`, `temperature`; `Law.complete`, `mass_eq`.
**If 264 were withdrawn:** `detect`, `total_eq`, `identify`, `telescope`, `projection_cost`, `density_ok`,
`inputs`, `ample`, `fixed_drop`, `growing_drop`, `cubic`, `three`, `room`, `size_cost` stand; `exceptional_le`,
`small`, `sum_loss`, `rate_cost`, `startup`, `cost` use 264's definitions or lemmas (`A`, `temp`, `witness`,
`cooling`, `error`, `enough`, `covers`, `exponent`, `log_bound`; their content is elementary and not the delayed
bound); `fixed_mass`, `growing_mass`, `fixed_remaining`, `growing_remaining` need 264's `fixed` / `growing`.

**The sentence the record may state** (given a clean compile and that pull request 264 stands): for the indexed
family of C4.63 with the potential of C4.65 at the schedule temperatures, under p prime, R > 0 prime to p, a₀ a
unit below p, inverses at every index, e^(2·log p/5) ≤ d ≤ s, s > 0, 8s ≤ pR, `Average.Data extra (s−1) n s M`,
max(1, `coeff n M`) ≤ K ≤ log p/100, 10000·H·L ≤ log p, and either R² ≤ p^15, n = 800 (H = 1, a = 8) or R ≤ p^a,
n = block a (H = a + 1): (1) at 1 ≤ j ≤ s the single-bin lower-tail mass E_j of C4.49 is at most
A_j·exp(−p^(1/4)/10) (here only K ≥ 0, no size condition); (2) the original mass of C4.49 at any split width and
inverse is ν_j1; (3) if A_i ≤ U for 1 ≤ i ≤ d, then ν_d1 − ν_s1 ≤ (s − d)(((n+1)U + 1)e^(sc)e^(−p^(1/4)/10) +
1/(pb)); (4) if A_i ≤ p·N_* for 1 ≤ i ≤ d, then ν_s1 ≥ ν_d1 − 1/(4p). Proved in Lean, contributed; the hypotheses
hold only at log p ≥ 1.8·10^777 (n = 800) or about 10^21 and more (growing row): vacuous at every reachable size.
**Must not state:** a lower bound on ν_d1 or ν_s1; the starting potential A_i ≤ pN_* (assumed here); the record's
ν_s1 ≥ 1 − o(1); that E_j is the record's ν_j{D_j ≥ 1/10} (it is a sub-event); a p^(O(1)) factor; a root count;
the transfer; the chain as a whole; an effective threshold; content at a reachable size; anything on conjecture 4
beyond "open".

**What changes in target B (step (2)):** the exceptional mass of C4.49 and the sum of the losses of §7 are in Lean
as a comparison of masses, conditional on the starting potential A_i ≤ pN_* through depth d (claimed by pull request
268, not refereed here) and on pull request 264; left: the starting potential, the lower bound on the starting mass
ν_d1 of C4.36 §2 (issue 269), the root count, the transfer.

## What I could not check

The Lean proofs beyond their statements; the four record theorems (`fixed_mass`, `growing_mass`,
`fixed_remaining`, `growing_remaining`) and the C4.49 steps on any computed case (thresholds far beyond reach);
the identity of the Lean `coeff` with its recorded size beyond my lower bound; C4.49's `loss` under the mutants
(the killed draw was not rebuilt); the compile (no report when written).

## Rule slips of my own

- One run on the M4 failed (my module name `enum.py` shadows the standard library module of that name when the
  script is started without `-I`); the error was read with the home path masked and its file deleted; rerun with
  an explicit file import. Two earlier runs ended in an output-formatting error (a float overflow, then the
  integer-to-string limit); errors read masked, files deleted, fixed, rerun. No other slip known to me.
- Files: `B/FIRST.md`, `B/enum.py`, `B/arith.py`, `B/offsets.py`, outputs `B/table.out`, `cases.out`,
  `search.out`, `why.out`, `arith.out`, `offsets.out`.
