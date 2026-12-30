# Check A of pull request 268 (`contrib/lumen/initial-potential/`, claim 267), referee A

Written 2026-12-30, verdicts finished 06:11 UTC (`date -u`). Method A: the notes and the ten Lean modules read line by
line, every named statement set beside the recorded text, constants recomputed in exact arithmetic. **Lean not
compiled by me.** Own files: `pr268/A/` (`FIRST.md`, `constants.py`/`.out`, `paths.py`/`.out`, `repro.py`/`.out`).
Conjecture 4 is OPEN; nothing here decides it. C4.55 is on paper, conditional, asymptotic, read here only.

## Verdict

**PROVED AS STATED** (as Lean statements read; given a clean compile, and given that pull requests 264 and 266
stand for `fixed`, `growing` and `obstruction`). No error, no gap, no counterexample, no hypothesis that nothing
satisfies. Every named step re-derived by hand below; every inequality between explicit quantities recomputed.
First the differences from the record that matter (none an error):
1. The thresholds: every statement that uses K = `coeff n M` with K <= log p/100 needs **log p >= 100·coeff(n, M)**:
   at least 1,956,000 (n = 1, `initial` alone), 8.21·10^20 (growing, a = 0, n = 13), 1.827·10^777 (fixed, n = 800),
   4.53·10^1091 (growing, a = 9, n = 1129). The end statements have content at no reachable size.
2. The end statements compare ν_s1 with ν_(d0)1; they allow ν_(d0)1 = 0; the record's §7 conclusion ν_s1 >= 1 − o(1)
   needs the lower bound on ν_(d0)1 (C4.36 §2, issue 269), which is not here.
3. `initial` is for C4.63's family under the new hypothesis `Compatible`; `obstruction` shows that without it the
   statement is false (an extra that is `Ready` but has deviation −1 on every path).

## (a) Statement audit (38 theorems, 5 definitions; counted: 5+4+3+4+3+4+2+6+3+4)

Notation: b = pR; X = log p; ν_i f = average over 0 <= k < p^(i−1) of mass(d, 2i)·f(d), d = `rootPath p R i 0 (v i)
(a0 + pk)` (C4.65 `nu`); dev = `Moving.value` − `Family.center`; A_i = `Delayed.A` = ν_iV_i(t_i) for i >= 1 (0 at
i = 0), t_i = e^(X/4)(1 + K/b)^(s−i); N_* = card `Slot` = 2(R(s+1) + R^n + R^(n+1) + b^40) (`Family.count`).
- `deficit z` = `amp z` − Σw: 0 for a weighted centre (`weighted`), 1 − Σw for an ordinary one; >= 0 (`deficit_nn`).
- `zero_loss`: 0 <= Σw − value(z, 0, x) <= `charge z 0` (weight on atoms with some coordinate equal to letter 0).
  `at_zero`: |dev(z,0,x)| <= deficit + arity·M/p under `ChargeBound z M`. `later`: for 2i <= b,
  |dev(z,i,x)| <= deficit + arity·M/p + i·2·arity(M+1)/p, every path x.
- `Compatible extra n M`: deficit(extra a) <= n²M/p for all a. `compatible_weighted`, `vacant`: weighted extras meet it.
  `word_deficit`: a nonempty class X with `Narrow.Tests p b n c X` and c <= M has deficit <= n²M/p.
  `indexed_deficit`: every member of `family n s extra` has deficit <= n²M/p (M >= 4, Windows, coprime, Compatible).
- `step_le` (n >= 1, M >= 0): 2n(M+1) <= coeff n M. `collect`: n²M/p + jM/p + i·2j(M+1)/p <= 2dK/p when
  n + 1 <= d, i <= d, j <= n, 2n(M+1) <= K. `uniform_dev`: |dev(family a, i, x)| <= 2dK/p for every slot a, every
  path x, i <= d, under Compatible, coprime, Windows, n >= 1, `Data extra (s−1) n s M`, coeff n M <= K, n+1 <= d <= s.
- `factor_upper`/`odds_upper`/`weight_growth`/`early_mass`: for 4d <= p and i <= d, mass(x, 2i) <= exp(8d²/p),
  every path x.
- `Short p d`: d <= 2e^(2X/5); `firstDepth p` = ⌈e^(2X/5)⌉; `first`: `Depth` and `Short` at firstDepth;
  `scale` (X >= 160, Short): 4d <= p and 8d²/p <= 1; `scale_dev` (Short, 0 <= K <= X/100, |t| <= e^(26X/100)):
  |t|·2dK/p <= 1.
- `initial_weight`: mass(x, 2i) <= e. `signed`: mass·V_i(t)(x) <= e²·N_* if |t|·|dev| <= 1 for every slot.
  **`initial`**: for p, R > 0 coprime, n >= 1, `Narrow.Windows p R n l r`, `Data extra (s−1) n s M`,
  `Compatible extra n M`, 0 <= K <= X/100, coeff n M <= K, X >= 160, Short p d, n+1 <= d <= s, 1 <= i <= d, any v,
  any a0: A_i <= e²N_*. **`for_tail`**: the same, A_i <= pN_* (e² <= p from X >= 2).
- `fixed_bridge`, `growing_bridge`: 266's `fixed_remaining`/`growing_remaining` with their hypothesis `init`
  replaced by `for_tail` (hypotheses `Short p d` and `Compatible` added, everything else passed through).
- `geometric` 16n² <= 9^(n+1); `coeff_lower` 640n³ <= coeff n 4; `ready` (n >= 10, HL <= n²(n+46),
  coeff n 4 <= X/100) gives `Family.Ready p H L`; `coeff_one` 1 <= coeff n 4; `scale_input` ((n+1)·10n)² <= p;
  `plain_data`: `Data (vacant) (s−1) n s 4` from n >= 1, coeff n 4 <= X/100, 8s <= b, s > 0.
- `first_pos`; **`fixed`**, **`growing`** (below, (g)).
- `emptyTest` (vacant with ordinary centre), `empty_ready` (Ready for M >= 0), `empty_dev` (dev = −1),
  `empty_exp` (e^t <= V_i(t)(x) when some extra is emptyTest), **`obstruction`** (below, (h)).

**The record's starting estimate** (C4.36 §6.2 with C4.44 §3.3): "for 1 <= i <= d any retained prefix has
D = O((2d+1)/p + d/b) [C4.44: <= C_n(d0+1)/p] by §4, the deletion of zero and at most 2d letters; thus t_iD = o(1),
and A_i = O(N_*) by §2 [ν_i1 = 1 + O(d²/p), weights <= (1 − (2d+1)/p)^(−2d)]". Lean in its place: D <= 2dK/p on
EVERY path (retained or not) at every depth 1 <= i <= d (`uniform_dev`), mass <= exp(8d²/p) <= e pathwise
(`early_mass`), |t_i|·D <= 1 from K <= X/100 (`scale_dev`), A_i <= e²N_* (`initial`). Only the UPPER half of §2's
ν_i1 = 1 + O(d²/p) is used, and in pathwise form; the lower half (needed for §7's conclusion) is not proved.

## (b) Depth zero — sound

`center 0 z` = Σw (weighted, density(0) = 1) or 1 (ordinary) = `amp z`. `alive z 0 x a` asks every coordinate in
`history 0 x due` = fresh(x, 0) = "nonzero", whatever the deadline (2·min(0, t) = 0): so at depth zero an atom fails
only through a coordinate equal to letter 0, frozen coordinates included, and Σw − value <= Σ_q marginal(q, 0) <=
arity·M/p. Then dev(0) = value − amp <= 0 and |dev(0)| = (amp − Σw) + (Σw − value) <= deficit + arity·M/p. The step
to i is `Absolute.earlier_block` of C4.62 with j = 0, n = i, d = e = x (agreement on 0 letters is trivial):
hypothesis 2(0 + i) <= b, constant i·2·arity(M+1)/p = i·stepSize/p — the recorded statement, same hypotheses. In
`uniform_dev` 2i <= b comes from i <= d <= s and 8s <= b (`Data.stop`). Depth zero is the actual deviation; the
convention A_0 = 0 of 264 is not used by `initial` (it is stated for 1 <= i). Exact: the identity |dev(0)| = deficit
+ zero loss and zero loss <= arity·M/p on every test and path of six cases (`paths.out`).

## (c) The deficits — sound

Bins: weighted, deficit 0. Word tests (`Indexed.word`, ordinary centre, weights 1/|X| on repeat-free words, ORIGINAL
denominator |X| via `UniformTest.mass`): deficit = 1 − #clean/|X| = #repeat/|X|, and `Narrow.internal` gives
#repeat·p <= n·n·c·|X| with c = 1 (`ordinary_tests`) or 4 (`narrow_tests`, needs Windows), so deficit <= n²c/p <=
n²M/p for M >= 4. C4.63 (i) states 1 − w <= n(n−1)/(2p) (ordinary) and 2n(n−1)/p (narrow): the Lean bound is weaker by
about 2, consistent. Extras: by hypothesis. The record's extras (C4.44 §3: length <= 3, target w·∏λ_min(i,j_q)) are
weighted-centre tests in C4.63's type (`center` = Σw·∏density(min(i, due))): deficit 0, so `Compatible` holds for
them at every M >= 0. Measured: largest word deficit 37/169 at p = 13, n = 3 (bound n²/p = 9/13; C4.63 (i) n(n−1)/(2p) =
3/13) and all others inside both bounds; the 390 class/history checks of the notes reproduced (all change under the
renormalised denominator).

## (d) The early deviation — sound

By hand: arity j <= n (`Ready.size` through `Indexed.inputs`: bins arity 1 <= n, words n, extras by `Data.more`);
ChargeBound M from `inputs` (bins M = 1, words c <= 4 <= M, extras by `Data`). n²M + jM <= n²M + nM <=
(n+1)·2n(M+1) <= d·2n(M+1), since (n+1)·2n(M+1) = 2n²M + 2n² + 2nM + 2n; and i·2j(M+1) <= d·2n(M+1). With
2n(M+1) <= coeff n M <= K (`step_le`: coeff >= (4n+1)·stepSize·coarse n n >= stepSize, coarse n n >= 1 for n >= 1):
total <= 2dK/p. `Indexed.inputs` enters only for `charge` and `size` (it needs Windows, n >= 1, s−1 < s, M >= 4,
the extras `Ready` at s − 1).

## (e) The early weight — sound

Before letter k (zero-based) at most k letters are used in any bin (`used x k c <= k`); a live factor is
p/(m − u) with m >= p − 1 (bin zero: m = p − 1), u <= k <= 2d − 1, so m − u >= p − 2d >= p/2 (4d <= p) and
p/(m − u) = 1 + (p − m + u)/(m − u) <= 1 + 2d/(p/2) = 1 + 4d/p <= e^(4d/p). A capped factor (u >= ⌊p/2⌋) and a
killed letter (`odds` = 0) are 0 <= e^(4d/p): the cap plays no part. `Law.next_mass` and induction:
mass(x, 2i) <= e^(4d/p)^(2i) <= e^(8d²/p). No 3^(2d). Exact: on every path of length 4 at p = 11, 13, 17 (R = 1) and
every path at p = 5, 7 (R = 2, length 2), 20,000 paths at p = 19, i = 3: no failure; largest mass 2.905 against
e^(8·4/11) >= 18.3. Mutant 1 + 2d/p: fails (12 paths at p = 5, R = 2); the notes' path classes reproduced
(48,705 = 17,640 + 2,784 + 28,281).

## (f) The scale — sound

X >= 160: e^(X/5) >= 1 + X/5 = 33 >= 32, so 8d² <= 32e^(4X/5) <= e^(X/5)e^(4X/5) = p, hence 4d <= p and
8d²/p <= 1, mass <= e. `schedule_ok`: t_i <= e^(X/4)·e^(K(s−i)/b) <= e^(X/4 + K) <= e^(26X/100) (s <= b,
K <= X/100). 4K <= 4X/100 <= 1 + 34X/100 <= e^(34X/100). With d <= 2e^(0.4X):
|t_i|·2dK <= e^(0.26X)·e^(0.4X)·4K <= e^((0.26 + 0.40 + 0.34)X) = p. So each
signed exponential is <= e, times the weight <= e: <= e² per slot; summed over N_* slots (both signs: card `Slot`
has the Bool factor), averaged: A_i <= e²N_* <= pN_* (X >= 2). The ν is unnormalised (no division by surviving mass);
zero mass on killed paths only lowers the sum.

## (g) The bridge and the two end statements — sound

`fixed_bridge` passes to `Tail.fixed_remaining` (266) exactly: hp, ha, ha', hc, hR (R² <= p^15), `Depth p d`,
d <= s, `Family.Ready p 1 7614`, the inverses, 1 <= K <= X/100, coeff 800 M <= K, `Data extra (s−1) 800 s M`, and
`init` := `for_tail` with Windows from `Narrow.fixed_windows` (R <= p^8 from R² <= p^15 < p^16), X >= 160 from
`Family.room` (204000 <= X), 801 <= d from `Family.room` (2000·7614 <= d). `growing_bridge`: the same with
`Tail.room` (X >= 10000), `Tail.ample` (block a + 1 <= d), `Narrow.growing_windows`. Same family `family n s extra`,
same v, a0, K, the same d as in `Depth` and the same range 1 <= i <= d as 266's `init`.

**`fixed` as I read it**: for p, R, a0, s, v (R > 0 by `[NeZero R]`): p prime; a0 coprime to p; a0 < p; p coprime
to R; R² <= p^15; R^i·v_i ≡ 1 mod p^i for all i; coeff 800 4 <= log p/100; 8s <= pR; ⌈e^(2 log p/5)⌉ <= s ⟹
ν_(d0)1 − 1/(4p) <= ν_s1 (ν_i1 = `Tail.total p R v a0 i` = `nu p R i (v i) a0 1`). **`growing`**: the same with
R <= p^a and n = block a = (a+1)((a+1)² + a + 2) + a + 10 in place of R² <= p^15 and 800. Nothing beyond the notes'
list. Internally K = coeff n 4 (1 <= K by `coeff_one`), M = 4, extras all vacant (`plain_data`, `vacant`);
`Ready p H L` by `ready` (10000HL <= 10000n²(n+46) <= 56000n³ <= 64000n³ <= 100·coeff <= X for n >= 10; true from
n = 9); d0 in [e^(2X/5), e^(2X/5) + 1) ⊂ [e^(2X/5), 2e^(2X/5)] (`first`), d0 >= n + 1 through `Family.room`/`ample`;
`Data.scale` by `scale_input` ((n+1)·10n <= (e^(X/4))², since n+1 <= 10n <= coeff <= X/100 <= e^(X/4)).
**Vacant extras may be chosen**: `Tail.total` takes no test family at all (its type has none), so the ν of the end
statement is one object for every choice of extras; the family enters only the hypothesis `init` of 266.

**Satisfiable together** (witness in formulas): R = 1, a = 0 (growing) or n = 800 (fixed), any prime p with
log p >= 100·coeff(n, 4), a0 = 2, v_i = 1, s = ⌊p/8⌋ (then 8s <= p and ⌈p^(2/5)⌉ <= ⌊p/8⌋ at such p). **Smallest
admissible log p** = 100·coeff(n, 4) up to the gap to the next prime: fixed 1.8272133…·10^777 (778 digits), growing
a = 0: 8.2117636…·10^20 (21 digits); a = 9: 4.5325567…·10^1091 (1092 digits) (`constants.out`). The 266 thresholds
(10000HL <= X: 76,140,000 fixed, 590,000 at a = 0) are below these by factors 10^769 and 10^15. The conclusion allows
ν_(d0)1 = 0 (then it is ν_s1 >= −1/(4p), empty); no lower bound on ν_(d0)1, no survival for any a0.

## (h) The obstruction — sound, conditional as stated

`emptyTest`: arity 0, no atoms, ordinary centre: value 0, centre density^0 = 1, dev = −1 on every path and depth;
`Ready` for every M >= 0 (all clauses vacuous); deficit 1. `obstruction`: under p >= 5, R <= p^a, 8s <= b,
X >= 10000, (a+1)(n+46) <= X, 1 <= i <= s, K >= 0, ν_i1 >= 1 and an extra equal to emptyTest: pN_* <=
(n+1)pN_* + 1 <= e^(X³) (`Tail.startup` with U = pN_*), X³ < e^(X/4)/30 (`Tail.cubic`), e^(X/4) <= t_i (`cooling`),
so pN_* < e^(t_i) <= e^(t_i)·ν_i1 <= ν_i[V_i(t_i)] = A_i. Re-derived. The hypothesis ν_i1 >= 1 is met at i = 1,
a0 = 2: one root, first pair R(4v_1 mod p), R(8v_1 mod p), distinct, nonzero, in bin 0, mass p²/((p−1)(p−2)) > 1
(exact at p = 5, 11, 13: 25/12, 121/90, 169/132). So the hypotheses hold together, and with those of `initial`
(R = 1): `initial` with `Compatible` dropped is false — the mutant fails, in Lean terms.
**For the record**: C4.63's `inputs`/`indexed_four` and C4.65's `bound_T`, `six` and records assume only `Ready` of
the extras; their statements stand (with D_j >= 1 they hold and are weak), but every recorded sentence that reads
them as giving small D_j, or that feeds them to (8) and §7 with arbitrary `Ready` extras, needs the qualification:
an ordinary-centred extra of total weight w < 1 has |dev| >= 1 − w − O(1/p) at every depth, so D_j >= 1 on every path
for the empty one, and the fine branch (D_j <= 1/10) never occurs. The record's own extras (C4.44 §3, weighted
centres) and the vacant padding are excluded (deficit 0). I see no recorded sentence of C4.63/C4.65 that is false.

## (i)–(j) Sizes; the claim's rules (issue 267), one by one

Zero at depth zero: met (b). Frozen and live deadlines: met (`history` uses min(i, due) for membership; at depth 0
all coincide). Ordinary extra with zero weight: met (obstruction; excluded by Compatible). Total mass of atoms vs mass
left by the freshness test: met (`zero_loss`). Repeat deficit at the original denominator in both word families: met
(c). R = 1 and narrow classes with R > 1: met (Windows hypothesis; `nonempty_narrow`). Zero-bin deletion and cap,
zero on killed paths: met (e). No 3^(2d): met. Schedule temperature and both signs of every slot: met (f). Scalar
conditions at the intended depth scale: met (d0, `Short`, `Depth`). No claim of the lower bound on the starting mass,
counting, transfer or a conjecture result: met (notes "Open here").

## Differences from the recorded C4.36 §§2 and 6 (none an error)

1. §6.2's A_i = O(N_*) becomes A_i <= e²N_* with explicit constant, for 1 <= i <= d and any n+1 <= d <= min(s, 2p^(2/5))
   (the record: d = ⌈p^(2/5)⌉, 1 <= i <= d); d0 = ⌈e^(2X/5)⌉ is the record's ⌈p^(2/5)⌉.
2. Pathwise on every path (§6.2 says "any retained prefix"); the root dynamics of §2 (at most 4l+3 excluded choices,
   y ≡ 2, "the cap is automatic through depth d") is not used: any v, any a0, any path.
3. §2's weight bound (1 − (2d+1)/p)^(−2d) replaced by exp(8d²/p); §2's 3^(2i) not used.
4. Only the upper half of §2's ν_i1 = 1 + O(d²/p) (pathwise mass <= e); the lower half is not proved (issue 269).
5. The family is C4.63's (word centre ordinary, repeats at weight zero: the deficit term, C4.63 (i)), with padding
   b^40 in N_*, extras restricted by `Compatible`; the record (C4.36 §4) keeps repeats, C4.44 uses w·∏λ.
6. K is between coeff n M and log p/100 (so t_i <= p^0.26); the record has a fixed K >= max(1, C) and p → ∞.
7. §7: the record concludes ν_s1 >= 1 − o(1) from §2; Lean concludes ν_s1 >= ν_(d0)1 − 1/(4p) for every d0 <= s.
8. Explicit hypotheses the record does not carry: M >= 4, `Data` (8s <= b, the square condition), Windows, X >= 160,
   n + 1 <= d; and the thresholds of (g).

## Use of pull requests 264 and 266 (not refereed by me)

Used: 264 — the definitions `Delayed.A`, `level`, `temp` (in `initial`, `for_tail`, `obstruction`), `cooling`
(`obstruction`); 266 — `Tail.fixed_remaining`, `growing_remaining` (all their hypotheses, `init` supplied by
`for_tail`), `Tail.total`, `Tail.room`, `Tail.ample` (bridges), `Tail.startup`, `Tail.cubic` (obstruction); through
266 its own use of 264's `iterate`/`fixed`/`growing`/`exponent`. Recorded inputs: `Absolute.earlier_block`, `charge`,
`ChargeBound` (C4.62); `Indexed.family`, `inputs`, `Ready`, `vacant`, `word` (C4.63); `Taylor.coeff`, `stepSize`
(C4.64); `Average.nu`, `potential`, `Data` (C4.65); `Law.next_mass`, `Narrow.*`, `Family.schedule_ok`, `room`,
`Ready`, `Depth`, `count` (earlier entries). **Without 264 and 266**: `ZeroLetter`, `WordDeficit`,
`EarlyDeviation`, `EarlyWeight`, `DepthScale`, `ScaleInputs` stand (no 264/266 symbol); `initial`/`for_tail` stand
in content (they use only 264's definition A = ν_iV_i(t_i), restated in one line; as files they import 266);
`fixed_bridge`, `growing_bridge`, `fixed`, `growing` fall with 266 (and with 264 through it); `obstruction` falls
with 266's `startup`/`cubic` and 264's `cooling` (each a few lines of arithmetic, re-derived above).

## Recomputed and tested (own programs; exact rationals; M4 for `paths.py`, `repro.py`)

- floor(100·coeff(n,4)): 7, 9, 21, 778, 1092 digits at n = 1, 2, 13, 800, 1129; coeff(1,4) = 19,560, coeff(2,4) =
  1,108,840; 640n³ <= coeff; the Taylor term is 83 % (n = 1) to 99.998 % (n = 1129) of coeff; `ready` arithmetic in
  every row a = 0..9 and fixed; 16n² <= 9^(n+1) to n = 2000.
- Deviation bound of `later` with the least M per test, on 7,163 paths in six cases (p = 5..17, R = 1, 2, 3,
  n = 1..3; root paths and random paths with zeros and repeats), bins at every deadline, both word ranges, a weighted
  extra with frozen and live coordinates, an ordinary extra of weight 1 − 1/p, the empty ordinary extra: no failure,
  equality at depth zero. Mutants: deficit left out fails (word tests at R = 1, the empty extra); zero letter not
  charged fails (bins, words, weighted extra). Windows does not hold at my R > 1 cases (n = 1, 2): the narrow deficit
  bound held anyway.
- Weight bound and its mutant (e). Notes' controls reproduced: 30 and 360 checks (all 390 change); 5/17 and 9/34 at
  deadlines (0, 1, 4); signed pairs 2 and 5/2; 48,705 / 17,640 / 2,784 / 28,281.
- Not checked: the Lean proofs beyond their statements (not compiled by me); A_i itself at a case meeting the scale
  conditions (none is reachable: log p >= 1,956,000); 264 and 266 themselves.

## Lean scan

Ten files, 641 lines; no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`, `extern`, `elab`,
`macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`. 38 theorems, as the notes say.

## The compile report (`compile-2026-12-30a/REPORT.md`, read after the verdicts above were written)

It agrees with my reading on every 268 statement it prints: exit 0 for all ten modules and `Check268`, all 38 on the
three standard axioms; `fixed`, `growing` with exactly the hypotheses I list in (g) (plus the implicit {p R s a0},
{a} and the NeZero instances); `initial`, `for_tail`, `obstruction` as in (a), (h). No difference found.

## The sentence the record may state

Given a clean compile and pull requests 264 and 266 as merged: in Lean, for C4.63's family with `Compatible` extras
(all weighted-centre extras qualify), A_i = ν_iV_i(t_i) <= e²N_* <= pN_* for 1 <= i <= d whenever n+1 <= d <=
min(s, 2p^(2/5)), log p >= 160, coeff(n,M) <= K <= log p/100, Windows and `Data` — pathwise, any v, any a0; and for
p prime, R coprime, a0 a unit, all inverses, d0 = ⌈p^(2/5)⌉ <= s, 8s <= pR, log p >= 100·coeff(n,4) (>= 1.8·10^777
at n = 800; >= 8.2·10^20 at n = 13) with R² <= p^15, n = 800 or R <= p^a, n = block a: ν_s1 >= ν_(d0)1 − 1/(4p). Not
to be stated: a lower bound on ν_(d0)1, a root count, the transfer, the chain, an effective threshold, content at a
reachable size, anything on conjecture 4 beyond "open". Target B step (2) then leaves the lower bound on the starting
mass of C4.36 §2 (issue 269), the root count and the transfer.

## Rule slips of my own

- I started `constants.py` on ivory (under one second, niced, capped) when the load read 2.80, above the 2.5 of
  IVORY-RULES rule 3. Every later start read the load or the M4 busy count first (0 both times).
