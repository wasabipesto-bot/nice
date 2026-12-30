# Pull request 260 (`masked-taylor`, claim 259): check A

Referee A (method A: the notes and the Lean sources read line by line, each statement set beside the recorded text,
constants recomputed in exact arithmetic). Lean not compiled by me. The compile report of this batch
(`compile-2026-12-29j/REPORT.md`) did not exist when these verdicts were written (looked at 23:57 UTC, `date -u`);
no comparison with it is made. My files: `pr260/A/` (`FIRST.md`, three programs and their outputs).

## Verdict

**PROVED AS STATED** (as a reading of the Lean sources; the compile is elsewhere). No error, no gap, no hypothesis
that nothing satisfies, no difference between `slot_bound` and the per-slot statement that the record's passage to
(6) uses, beyond the six differences of form listed in (f), none of which weakens what (6) needs.

| statement | verdict | place checked |
|---|---|---|
| `masked_linear` (MaskedMean 37-68) | proved as stated | `scalar` pointwise on the support of `Tuple.mono`, zero off the mask |
| `from_means` (OneSlot 24-49) | proved as stated | `absorb` with `coeff_le`; |t| <= p and t^2 <= p from `Small` |
| `weighted` (OneSlot 59-88) | proved as stated | W = 0 by rewriting; W > 0 gives `legal`, `under`; `four` instantiated |
| `temperature` (RootBound 15-27) | proved as stated | re-derived below with constants |
| `slot_bound` (RootBound 29-45) | proved as stated | `weighted` at x = `Bins.low`, w = `Energy.words`, `small_sign` |

Conjecture 4 is OPEN; nothing in this pull request decides it, and the notes say so.

## (a) Statement audit

The record's per-slot estimate (C4.36 §6 with C4.44 §3.3, the record's i the longer depth): at one lower root with
frozen prefix S at depth j, for one test H and one sign, the increment E[J e^(sigma t delta_(i-1)(S_-))(e^(sigma t Z) - 1)]
is the signed linear term e^(sigma t delta_j(S)) sigma t E[JZ] plus an error O(t^2 E[Z^2] + (t^2/p) E|Z|) relative to
e^(sigma t delta_j(S)); with (4) and (t + t^2)/p <= 1 it is at most e^(sigma t delta_j(S)) (C/b)(1 + tD); weighted by
the root's mass and summed over tests and signs it is the middle term of (6).

`Moving.contribution z r m k n c y t` (C4.52, as compile 2026-12-29c prints it) is
Re(W * run x (mask x (k+n) (v -> e^(t dev_i(path x v)) (e^(t change_i(path x v)) - 1))) (n+1) k w) with x = low(r,m,c,y),
w = words(r,m,c,y), W = mass(path x w, 2r+2k), i = r+k+n (Lean's shorter depth; the record's i - 1), the continued
draw of n + 1 new pairs, the mask at k + n (survival through the first n new pairs, tested before the last), the long
inverse c and width m. Which Lean object carries what:

- `local_error`: |e^a(e^u - 1) - u| <= (4|a| + |u|)|u| for |a|, |u| <= 1. Pure real analysis.
- `remainder n t B` = (4n + 1) t^2 B. `scalar`: B >= 0, |a - b| <= nB, |u| <= B, (n + 1)|t|B <= 1 give
  |e^(ta)(e^(tu) - 1) - e^(tb) t u| <= e^(tb)(4n + 1) t^2 B |u|. The record's "replace the prefactor by its value at j".
- `clip x l f v` = f v if `survives x v l`, else 0; `read_mask`: Re run(mask l f) = av(clip l f) (the complex mask as a
  real indicator; `av` = Re run of a real payoff, C4.61's `Tuple.av`). `deltaPay` = the integrand of `contribution`.
- `masked_linear` (ChargeBound M, 2(i + 1) <= b, (n + 1)|t|P_a/p <= 1 with P_a = 2a(M + 1)):
  |av(clip_(k+n) deltaPay) - E t av(clip_(k+n) Z)| <= E (4n + 1) t^2 (P_a/p) av|Z|, E = exp(t delta_j(path x w)),
  j = r + k. The record's display with J the record's J and E|Z| unmasked.
- `absorb`: the means to the bound (real algebra). `stepSize a M` = 2a(M + 1) = P_a. `coeff n M` =
  `Absolute.constant n n` + (4n + 1) P_n C_n = G_n + (4n + 1)P_nC_n = K. `coarse_mono`, `constant_mono`, `coeff_le`:
  monotonicity in the arity a <= n (coeff_le needs M >= 0).
- `Small p n t M`: (n + 1)|t| P_n/p <= 1 and |t| + t^2 <= p. `small_sign`: invariant under t -> -t.
- `from_means`: given E|Z| <= C_a/b and |E[JZ]| <= G_a(D + 1/p)/b (exactly the second and third conclusions of
  `Absolute.four`), D >= 0, arity <= n, `Small`: |Re run(mask deltaPay)| <= E K(1 + |t|D)/b.
- `FineInputs z d j n D`: Windows for some l, u; `Fine.Balanced d (2j) (2(n+1))` at lambda_j = density(pR, j) and D;
  `Avoid.WordTests` for `alphabet d (2j)` at lambda_j, D; `Tuple.distinct z`; `Tuple.aligned z (j+n)`; |dev_j(d)| <= D.
  Field by field the fine package of `Absolute.four` (printed in compile 2026-12-29i) minus `arity <= n`, which
  `weighted` supplies from its own hypothesis; nothing added, nothing dropped.
- `weighted` (any x, w): |Re(W run(...))| <= W E K(1 + |t|D)/b under hk, coprime, 3(floor(p/2) + 2(n+1)) <= 2p,
  R <= p^n, ChargeBound, arity <= n, 2(i + 1) <= b, Small, and (W > 0 and D < 1/10 imply FineInputs at j).
- `temperature`: p >= 8, |t|^3 <= p, ((n + 1)P_n)^2 <= p give Small. `slot_bound`: `weighted` at the actual root
  data of `contribution`, for theta = Family.sign t b (t or -t).

The record's per-slot estimate is carried by `slot_bound`; its intermediate display by `masked_linear`. Indices: the
notes' i = r + k + n is the record's i - 1; the record's longer depth i is Lean's i + 1 (notes line 19, correct).
13 public theorems (counted: local_error, scalar, read_mask, masked_linear, absorb, coarse_mono, constant_mono,
coeff_le, small_sign, from_means, weighted, temperature, slot_bound), 7 definitions.

## (b) The Taylor split (re-derived)

With v = theta(delta_i - delta_j(d)), u = theta Z: e^(theta delta_i)(e^u - 1) - e^(theta delta_j) u =
e^(theta delta_j)[e^v(e^u - 1) - u] and e^v(e^u - 1) - u = (e^v - 1)(e^u - 1) + (e^u - 1 - u) (expanded by hand:
e^v e^u - e^v - u on both sides). Mathlib `Real.abs_exp_sub_one_le` (|x| <= 1 gives |e^x - 1| <= 2|x|) and
`Real.abs_exp_sub_one_sub_id_le` (|x| <= 1 gives |e^x - 1 - x| <= x^2): the error is at most 4|v||u| + u^2 =
(4|v| + |u|)|u|. `earlier_block` (C4.62: ChargeBound, 2(j + n) <= b, agreement through 2j letters) gives
|delta_i - delta_j(d)| <= n P_a/p, so |v| <= n|t|P_a/p; `pointwise` (2(i + 1) <= b) gives |Z| <= P_a/p, |u| <= |t|P_a/p.
Both at most (n + 1)|t|P_a/p <= 1. Then (4|v| + |u|)|u| <= (4n|t|P_a/p + |t|P_a/p)|t||Z| = (4n + 1)t^2(P_a/p)|Z|: one
factor |Z| kept, so the average gives E|Z| (of order 1/b), not P_a/p. The agreement: `masked_linear` proves the
pointwise bound only for v with agree(path x v, path x w, 2(r + k)), which is exactly the support condition of
`Tuple.mono` (C4.61, `TupleMean.lean` 29-39, read: it rests on `freeze`, which says every path of positive likelihood
agrees with the root path through 2(r + k)). Off the mask both sides are 0 <= bound. Sound.

## (c) The mask and the average

J = `survives x v (k+n)`: survival through k frozen + n new word pairs, tested before the last new pair, no
conditioning. It is the J of `Absolute.four`'s third estimate (same `mask x (k+n)` inside `run ... (n+1) k w`) and the
record's J (C4.36 §5: "J for survival through n"). `read_mask` is a definitional rewrite (mask = ofReal of clip).
`av` is linear (`Tuple.sub`, `Tuple.scale`) and monotone on the support (`Tuple.mono`); the proof takes the two sides
of |err| <= bound separately. No independence of J and Z, no lower bound on survival, no normalisation is used.

## (d) From the means to the bound (re-derived)

|A| <= E|t||S| + E(4n + 1)t^2(P_a/p)L <= (E/b)[G_a|t|(D + 1/p) + (4n + 1)P_aC_a t^2/p] with S = E[JZ], L = E|Z|.
`Small` second half: |t| <= |t| + t^2 <= p and t^2 <= p, so |t|/p <= 1 and t^2/p <= 1 <= 1 + |t|D (D >= 0). Hence
G_a(|t|/p + |t|D) <= G_a(1 + |t|D) and (4n + 1)P_aC_a t^2/p <= (4n + 1)P_aC_a(1 + |t|D). `Small` first half enters only
through `masked_linear` (P_a <= P_n since a <= n, M + 1 >= 0). Monotonicity: C_a = (2 + 4*9^(n+1))a <= C_n,
G_a = max(rateK n, 10C_a) <= G_n, P_aC_a <= P_nC_n; so G_a + (4n + 1)P_aC_a <= K = `coeff n M` (checked exactly for
n <= 12, a <= n, M in {0, 1/2, 4} by `constants.py`: true). Note the factor is (4n + 1) with the block length n, not
the arity, in both the slot term and K: consistent.

## (e) The cases

- W = 0: |Re(W z)| = W|z| = 0 = right side; no division anywhere (`absorb` divides only by p > 0 and b > 0).
- W > 0: `mass` is 0 on an illegal prefix by definition (`PathMass.lean` 22-23), and on a prefix over the cap by
  `Continue.mass_zero` (`Survive.lean` 85); so `legal` and `under` hold, as `absolute_mean`/`four` need.
- D >= 1/10: `four` needs nothing more; D >= 0. D < 1/10: `FineInputs` gives `four`'s package (with `ha`) and
  |delta_j| <= D gives D >= 0. W > 0 with D < 0 makes `FineInputs` unsatisfiable, so the statement is vacuous there
  (harmless; W = 0 with D < 0 gives 0 <= 0).
- t = 0: both sides 0 at the slot (deltaPay = 0), `Small` holds; no division by t.
- Both signs: `slot_bound` is stated for `Family.sign t b`; |sign t b| = |t|, and `Small` depends on |t| and t^2 only.

## (f) The record's passage to (6)

`slot_bound` is the per-slot statement that the record's summation uses: |contribution| <= W e^(theta delta_j(d))
K(1 + |t|D)/b, with the exponential at the frozen depth j at the same root, the root's starting mass as weight, and
K depending on n and M only. Summed over slots and the two signs it gives (K/b) W (1 + |t|D) V_j at that root, with no
count of slots or signs. Differences, every one:

1. Two-sided (absolute value) where (6) needs only an upper bound: stronger.
2. Real t with |t| in place of t > 0: the same for t > 0.
3. D is any real admitted by the hypotheses; the record's D is D_j, the maximum over ALL tests at the root. Using
   D = D_j for every slot requires the fine fields at D_j for every slot of the family (claim 257, not here).
4. The weight is mass(path x w, 2j) at the root of the LONG split (inverse c, width m) of `contribution`; the record's
   nu_j is the original lower-root measure. The transfer is outside this pull request (C4.52's comparison; claim 261).
5. K = coeff n M carries M (the `ChargeBound` constant); the record's C_n has M implicit. Independent of t, p, b.
6. The temperature condition is `Small`, not a range: |t| <= p^0.26 (C4.44 §3.3) gives |t|^3 <= p^0.78 <= p; t <= C_*
   p^(1/4) (C4.36 §6) gives |t|^3 <= C_*^3 p^(3/4) <= p for p >= C_*^12 (the notes' claim, correct); with p >= 8 and
   ((n + 1)P_n)^2 <= p, `temperature` gives `Small`. No Lean instantiation of either schedule is claimed or present.

The record's error term t^2 E[Z^2] is replaced by t^2(P_a/p)E|Z| (the pointwise bound absorbs one Z), of the same
order t^2/(pb); `second_moment` is not used. Still missing for the bound on T after this: the sum over the slots of
`Moving.changes` (its index r = i + 1 - m, k = m - (n + 1), so r + k = j and hk holds with equality) and the root
average; D_j common to all slots with the fine fields for each (the indexed family, claim 257); the passage from the
long-split root to the original nu_j with delta_j and V_j at the same root; the temperature schedule; then (6) itself.

`temperature` re-derived: if |t| <= 2 then 2t^2 <= 8 <= p; if |t| >= 2 then 2t^2 <= |t|^3 <= p. With X = (n + 1)P_n,
2X|t| <= X^2 + t^2 <= p + p/2, so X|t| <= 3p/4 <= p (if X < 0 the left side is <= 0). And 2|t| <= t^2 + 1 gives
|t| + t^2 <= (3t^2 + 1)/2 <= 3p/4 + 1/2 <= p for p >= 2. Sound; it is the notes' argument.

## (g) Sizes (exact, `A/constants.py`, output `A/constants.out`)

- n = 800, M = 4: P_n = 8000; ((n + 1)P_n)^2 = 41,062,464,000,000 (the notes' number, equal).
- C_800 has 768 digits; G_800 = rateK 800 (not 10C), 10^770 <= G_800 < 10^771 (as C4.62 records).
- K = coeff 800 4 = 1.82721 * 10^775: 10^775 <= K < 10^776 (the notes' claim, true); (4n + 1)P_nC_n is 0.99997 of K.
- Small n: coeff(1, 4) = 19,560 (= 3260 + 5*10*326, by hand), coeff(2, 4) = 1,108,840, coeff(3, 4) = 3.1495e7;
  G_n = 10C_n for n <= 9, rateK from n = 10.
- Content: on the mask the integrand is at most E e^|v|(e^|u| - 1) <= E e |t|P_n/p <= E e/(n + 1) under `Small`; the
  bound says more only if K(1 + |t|D)/b < e|t|P_n/p, so at n = 800, M = 4 only for b > K(n + 1)/e, about 5.4 * 10^777,
  and R > K(1 + |t|D)/(e|t|P_n), about 8.4 * 10^770/|t| for small D. p >= 4.1 * 10^13 for `temperature`. No content at
  any size a computation reaches.

## (h) The claim's rules (issue 259, read)

- Mask through k + n, average on the full continued draw of n + 1 pairs: met (`clip x (k+n)`, `av ... k n` = run (n+1)).
- Sign of the linear term: met (E theta E[JZ] with theta signed); my opposite-sign mutant fails (below).
- Prefactor movement and quadratic error relative to the frozen exponential: met (`scalar`; both terms multiplied by
  e^(theta delta_j)).
- t = 0 and zero starting mass without division: met (see (e)).
- Both signs: met (`small_sign`, `Family.sign`). Mixed deadlines and partial survival on finite examples: the
  contributed `check.py` has deadlines (j + 1, i + 1) and partial survival only in its R = 2 row (an arbitrary
  history, D = 1, the coarse branch); at p = 73 the mask is identically 1. Partial survival in MY tests: abstract
  laws only (below), not the actual draw.
- No independence of mask and last pair, no lower bound on surviving mass: met. No constant growing with p at fixed
  n, M: met (K depends on n, M only). No unrecorded restriction on t: met (`Small` is implied by both recorded ranges
  for p large, see (f)6). No claim of summation, transfer or conjecture: met (notes lines 136-139).

## (i) My programs (on the M4, exact fractions, outputs copied to `A/`)

- `taylor.py` (rational enclosures of exp at degree 40 with a proven tail): `scalar` on a grid of 3,600 points
  (n in {0, 1, 2, 3, 5, 8}, both signs, t = 0, |a - b| and |u| at their bounds): 0 violations. The smallest factor in
  place of 4n + 1 that holds on the grid is attained at |v| = n|t|B, |u| = |t|B, (n + 1)|t|B = 1, v, u > 0, value
  c(n) = (n + 1)^2(e - e^(n/(n+1))) - (n + 1): 0.718, 2.278, 3.935, 9.023, 34.75, 172.2 at n = 0, 1, 2, 5, 20, 100
  against 1, 5, 9, 21, 81, 401 (room about 4/(e - 1) = 2.3 for large n, 1.39 at n = 0). The averaged form on 300
  random finite laws (n <= 3, 0/1 masks with partial survival, both signs, t = 0): 0 violations.
- Mutants on those laws: linear term with the opposite sign fails on 77 of 300; the error bound with the worst case
  P_a/p replaced by the mean in both factors ((4n + 1)t^2(E|Z|)^2) fails on 4 of 300; the factor (e - 1)n + 1 in place
  of 4n + 1 fails on none (it is above c(n)). The mask through the last pair cannot fail as an inequality: the
  averaged estimate holds for every 0/1 mask; that mutant changes which quantity is bounded, not whether the bound
  holds (as C4.62 (vii) found for its third estimate).
- `p73.py`: an independent recomputation of the contributed p = 73, R = 1 row from my reading of the continued draw at
  R = 1 (six new letters uniform without replacement among the 70 spare nonzero letters; J = 1 since the cap 36 is
  never reached), the notes' test (atoms (72, 71), (72, 70), weight 2/73, deadlines (2, 4), weighted centre),
  delta_j(frozen) = 1152/389017: increments 116669961 (theta = -1) and -85860668 (theta = 1), linear terms 101218119
  and -101218120, all four equal to the notes' table (units 10^-12, lower endpoints, enclosure width 2.3e-152); t = 0
  gives 0. `masked_linear` holds there with room 444 (1.545e-5 against 6.862e-3).
- Not reproduced by me: the R = 2 row (497458875, -477373035, 487297128, -487297129, final mask 120232859,
  -115402599) and the survival 5/21 against 13/216 (C4.62's referee B reproduced the survival pair); the actual
  continued draw at R >= 2 by full enumeration; the identification of the p = 73 root with `Bins.low`/`Energy.words`.
- A witness for every hypothesis of `slot_bound` in the fine branch (by hand): p = 73, R = 1, n = 2, r = 0, k = 1,
  m = 5, M = 4, the notes' test, t = 1: 3(36 + 6) = 126 <= 146; R <= p^2; 2(i + 1) = 8 <= 73; Small: 60/73 <= 1, 2 <= 73;
  Windows at l = u = 0 holds at R = 1 (M = 1, T = 73^2: all four inequalities); Balanced: 120 <= 219, lambda_1 = 71/73
  >= 3/4, bin deviation 1/73; WordTests: |70*69/73^2 - (71/73)^2| = 211/5329 = D < 1/10; |delta_j| = 1152/389017 <= D;
  arity 2 <= n, atoms distinct, weighted centre (aligned vacuous). Read off the definitions as the notes describe
  them; the Lean predicates `Balanced`, `WordTests` were not evaluated by me.

## (j) The contributed `check.py` (read, not run)

It loads the enumerator `paths` of `absolute-drift/check.py` (C4.62's) and, for two rows and t in {-temp, 0, temp},
encloses the increment divided by e^(t d) (degree 16, tail twice term 17: valid for |x| <= 1 since the term ratios are
<= 1/18), the linear term t E[JZ], and the final-mask variant. Non-vacuous: the error inequality with factor 4n + 1
(it has room about 444 at p = 73), the sign assertions, t = 0 exactly zero, and the R = 2 difference between the two
masks. Vacuous at these sizes: E|Z| <= C/b (C_2/73 = 80), |E[JZ]| <= G(D + 1/p)/b and the final bound with
coeff(2, 4) = 1,108,840. Its `constants` agrees with the Lean definitions (cost n n = 6n^2 + 2n + 1). At p = 73 the
survival is 1, so the "final mask" column equals the correct one there by construction. Its R = 2 row uses an
arbitrary history, not a root, which checks `weighted`, not `slot_bound`.

## (k) The record

May be stated (given a clean compile): **for coprime positive p, R, b = pR, at one root of `Moving.contribution`
(C4.52) with j = r + k, i = j + n (the record's i - 1), k + n + 1 <= m, 3(floor(p/2) + 2(n + 1)) <= 2p, R <= p^n,
2(i + 1) <= b, a test of arity a <= n with `ChargeBound` M (C4.62), K = G_n + (4n + 1)P_nC_n (P_n = 2n(M + 1),
C_n = (2 + 4*9^(n+1))n, G_n = max(rateK n, 10C_n)), real t with (n + 1)|t|P_n/p <= 1 and |t| + t^2 <= p, any real D,
and, only when the root's mass W is positive and D < 1/10, the fine hypotheses of C4.62's `four` at depth j
(Windows, Balanced, WordTests at lambda_j and D, distinct, aligned, |delta_j| <= D): for theta = +-t,
|contribution| <= W exp(theta delta_j) K(1 + |t|D)/b** (`slot_bound`; the same for arbitrary lower letters and words,
`weighted`), with the intermediate masked Taylor estimate `masked_linear`; `Small` follows from p >= 8, |t|^3 <= p,
((n + 1)P_n)^2 <= p (`temperature`), which both recorded temperature ranges meet for large p. At n = 800, M = 4,
10^775 <= K < 10^776; content only for b above about 5.4 * 10^777. The fine hypotheses are hypotheses, not derived.

Must not state: the sum over slots, signs and lower roots; the transfer to the original lower-root measure; that D
can be taken as D_j for every slot (claim 257); the bound on T; (6); the transfer estimate; the chain; content at any
reachable size; anything on conjecture 4 beyond OPEN (C4.55 stays on paper, conditional, asymptotic, read here only).

## Lean files

Five modules read in full (ExpStep 53, MaskedMean 68, TaylorRate 63, OneSlot 91, RootBound 48 lines, as the
assignment counts). Rule-5 scan (and `set_option`, `notation`, `attribute`, `instance`, `partial`, `private`,
`decide`, `grind`): no hit. Imports `AbsoluteDrift` and `DrawStep` only (and each other). `reproduce.sh` read, not
run: it compiles 92 prerequisites and the five modules into a `mktemp` folder, has a `GET_CACHE=1` branch with
`lake exe cache get`, and runs `check.py`; nothing reaches outside the repository and the Mathlib path. Nothing
suspicious in any file. Lean not compiled by me; whether `exact h` in `slot_bound` closes by unfolding `contribution`
is for the compile.

## Rule slips of my own

- One busy count on the M4 (before the `p73.py` run) was read in the same call as the copy of that script, not in a
  call of its own. The count was 0; the run started in the next call.
- I read issue 259 with `gh issue view` (a read of the public issue, nothing written) to list its rules for (h).
- Nothing else: no computation on ivory, nothing under `/tmp`, three runs on the M4 one at a time with the busy count
  (0 each time), none detached, nothing of mine left running there or here; outputs hold no path or login.
