# Pull request 266 (`exceptional-sum`), check A (2026-12-30)

Method A: the notes and the nine Lean sources read line by line, every statement set beside the recorded text and
the imported statements (C4.49 `adjacent-draws`, C4.63 `indexed-tests`, C4.65 `signed-average`, `signed-sums`,
and pull request 264 `delayed-budget`, read for its statements only, not refereed); constants recomputed exactly.
**Lean not compiled by me.** The compile report `compile-2026-12-30a/REPORT.md` did not exist when these verdicts
were written (its folder held only `eventeo/` and `logs/`); no comparison with it is made. Conjecture 4 is OPEN;
nothing here decides it; C4.55 is on paper, conditional, asymptotic, read here only.

## Verdict

**PROVED AS STATED** (by reading; given a clean compile, and given that pull request 264's `Delayed.fixed` and
`Delayed.growing` stand). No error, no gap, no counterexample; every hypothesis of the four end statements except
the starting hypothesis holds together in a witness (below), from log p ≥ 1.827·10^777 (fixed row). First, the one
qualification: the starting hypothesis of `fixed_remaining` and `growing_remaining`, A_i ≤ p·N_* for 1 ≤ i ≤ d, is
**not shown satisfiable anywhere recorded** (it is the starting estimate of C4.36 §6.2, written; claimed in pull
request 268, not refereed by me). `fixed_mass` and `growing_mass` carry no such risk: they hold for any U ≥ 0
bounding A_1..A_d, e.g. U = max A_i.

**Recordable statement.** For p prime, R > 0 prime to p, b = pR, a₀ < p prime to p, inverses R^i v_i ≡ 1 (mod p^i)
at every i, e^(2 log p/5) ≤ d ≤ s, `Average.Data extra (s−1) n s M` (so s > 0, 8s ≤ b, M ≥ 4, ((n+1)·2n(M+1))² ≤ p,
every extra `Ready` at s − 1), 1 ≤ K, `Taylor.coeff n M` ≤ K ≤ log p/100, 10000·H·L ≤ log p with L = (a+1)(n+46), and
either (R² ≤ p^15, n = 800, H = 1, a = 8) or (R ≤ p^a, n = block a, H = a + 1): for every U ≥ 0 with A_i ≤ U
(1 ≤ i ≤ d), ν_d1 − ν_s1 ≤ (s − d)·[((n+1)U + 1)·e^(sc)/e^(p^(1/4)/10) + 1/(pb)], c = (K/b)(log N_* + 2)
(`fixed_mass`, `growing_mass`); and if A_i ≤ p·N_* for 1 ≤ i ≤ d then ν_s1 ≥ ν_d1 − 1/(4p) (`fixed_remaining`,
`growing_remaining`). ν_j f is the unnormalised average over the p^(j−1) roots a₀ + pk of mass·f (C4.65's `nu`),
A_i = ν_iV_i(t_i) for the indexed family of C4.63 with t_i = p^(1/4)(1 + K/b)^(s−i), N_* = 2(R(s+1) + R^n + R^(n+1) + b^40).
No lower bound on ν_d1; vacuous at every computable size.

## (a) Statement audit (24 theorems, 4 definitions; scan: no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`,
`implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`)

| Lean | What it states (my reading) | Record it carries |
|---|---|---|
| `detect` | any path x, j ≤ s, `Adjacent.bad x j` ⇒ 1/10 ≤ D_j(x) for `family n s extra` | C4.49 (iii) "one written line": bad ⊂ {D_j ≥ 1/10} |
| `floorTemp`, `exceptional_le` | 0 ≤ K, 1 ≤ j ≤ s ⇒ `exceptional p R j (v j) a₀` ≤ A_j / exp(p^(1/4)/10) | §7 first sentence |
| `total_eq` | coprime, m ≤ j, two inverses c, c′ at depth j ⇒ `originalMass p R (j−m) m c a₀` = ν_j1 (inverse c′) | identification for §7's ν |
| `small` | p ≥ 2, 0 < R ≤ p^a, N > 0, (a+3)N ≤ i, E^N ≤ p^(−i) ⇒ 2E ≤ 1/(p·pR) | new; record has bare 2ε_(i−1) |
| `total`, `Drop`, `identify` | Drop n i N: ∃E ≥ 0, E^N ≤ p^(−i), ν_i1 − E_(i−n) − 2E ≤ ν_(i+1)1; `identify` converts C4.49's form | §7 display |
| `loss`, `telescope`, `sum_loss` | per-step loss ((n+1)U+1)e^(s·c)/e^(p^(1/4)/10) + 1/(p·pR); f_d − (s−d)L ≤ f_s; the sum given a bound on A_j for all j ≤ s | §7 summation |
| `projection_cost` | 8s ≤ pR ⇒ (s−d)/(p·pR) ≤ 1/(8p) | new |
| `density_ok`, `inputs`, `ample` | 3/4 ≤ 1 − 2j/b; 5 ≤ p, 20(n+1) ≤ p, 100^(2000H) ≤ p³; (a+3)·1000(a+1) ≤ d, block a + 1 ≤ d | C4.49 step hypotheses |
| `fixed_drop`, `growing_drop` | Drop at every d ≤ i < s with N = 1000, 1000(a+1) | C4.49 `fixed_step`, `variable_step` |
| `fixed_mass`, `growing_mass` | displayed in the recordable statement | §7 with §6.2's bound |
| `cubic`, `three`, `room`, `rate_cost`, `size_cost`, `startup`, `cost` | arithmetic of (f) | "p^(O(1)) e^(−p^(1/4)/10)" |
| `fixed_remaining`, `growing_remaining` | displayed above | §7 conclusion, without §2 |

**The record's §7 written out:** (i) for j ≥ 1, ν_j{D_j ≥ 1/10} ≤ p^(O(1))·e^(−p^(1/4)/10) "since the potential
contains the exponential of the maximum absolute discrepancy" → `detect` + `exceptional_le` (with C4.49's single-bin
event in place of {D_j ≥ 1/10}); (ii) ν_i1 ≥ ν_(i−1)1 − (exceptional) − 2ε_(i−1) for d < i ≤ s → C4.49 steps through
`identify`, `fixed_drop`, `growing_drop` (the Lean short depth i is the record's i − 1); (iii) at most p^8 steps and
the sum → `telescope`, `sum_loss`, `projection_cost`, `cost`; (iv) "from §2, ν_s1 ≥ 1 − o(1)" → NOT here: Lean
stops at ν_s1 ≥ ν_d1 − 1/(4p); (v) the bound max A_i ≤ p^(O(1)) of §6.2 → pull request 264 (`Delayed.fixed`,
`growing`) from the hypothesis A_i ≤ U; the record's A_i = O(N_*) at i ≤ d is replaced by the hypothesis A_i ≤ pN_*.

## (b) The exceptional event — sound

`detect`: `Adjacent.fraction d j c` = #spare(d, 2j, c)/p, spare = nonzero unused letters of bin c, over ALL p
(Discrepancy.lean 13–19); `Indexed.bin_value` gives value(bin c, deadline t) at depth j = #spare(d, 2·min(j,t), c)/p
and `bin_center` gives density(b, min(j,t)) = 1 − 2min(j,t)/b; at t = s ≥ j both are C4.49's fraction and
`Adjacent.density p R j` (after `Nat.cast_mul`). `bad` is 1/10 ≤ λ_j − fraction_c for some c, i.e. dev_c ≤ −1/10, so
|dev_c| ≥ 1/10 with equality included, and `bound_iff` at D := D_j gives |dev_c| ≤ D_j. The slot (bin c, deadline s)
exists in `family n s extra` for every c < R (Slot index Fin (s+1)). Only an implication: an upper deviation alone
gives D_j ≥ 1/10 without a bad bin (found on roots: 25 at p = 13, R = 2, j = 3; 10 at R = 1, p = 11).
`exceptional_le`: pointwise, bad ⇒ exp(t_j/10) ≤ exp(t_j·D_j) ≤ V_j(t_j) (`witness`: e^(tD) is one term of V because
D is attained by a slot with a sign), using t_j ≥ temp at s = e^(log p/4) (`cooling`, K ≥ 0, j ≤ s) and D_j ≥ 1/10;
not bad ⇒ 0 ≤ mass·V. The indicator is one `if` per root (counted once with several bad bins); the weight is
`mass (rootPath p R j 0 (v j) y) (2j)` on both sides, unnormalised, the same roots Fin(p^(j−1)) and the same inverse
v j as in `nu`. **The event is exactly C4.49's:** `Drop` contains `exceptional p R (i−n) (v (i−n)) a₀`, literally the
term of `Adjacent.fixed_step`/`variable_step` with b := v(q − n) (passed as `hv _`), defined at width 0, so no width
or root mismatch. Requires j ≥ 1: in `sum_loss` j = i − n ≥ d − n ≥ 1 from n + 1 ≤ d.

## (c) The original mass and the error — sound

`total_eq`: per root, `complete` (mass over 2r + 2m letters = `paired` of the split) and `mass_eq` on the 2j-prefix
agreement of `lower_agree` (C4.65) identify the split mass with mass of `rootPath j 0 c′`; the root index set is
Fin(p^((j−m)+m−1)) = Fin(p^(j−1)) after `Nat.sub_add_cancel`. It holds at every width m ≤ j and for any two
inverses at depth j. Used in `identify` at (i, m = ⌊i/(100H)⌋) and (i+1, l = ⌊(i+1)/(100H)⌋), inverses v i, v(i+1).
`small`: `Delayed.error` and `enough` are pure arithmetic in their parameter (only `NeZero` needed; ScheduleCost
15–36): E^N ≤ p^(−i) and (2pR′)^N ≤ p^i ⇒ 2E ≤ 1/(pR′); (2pR′)^N ≤ p^i from R′ ≤ p^A′, (A′+2)N ≤ i. With R′ := pR ≤
p^(a+1), A′ = a + 1: (a+3)N ≤ i ⇒ 2E ≤ 1/(p·pR) = 1/(pb). **The substitution is sound**: R′ is not tied to the family,
the paths or the projection; no path changes. The E is the ε of C4.49's step (`Drop` is `fixed_step`'s conclusion with
ε^(1000N) ≤ p^(−q), q = the short depth i; N here = 1000H). Thresholds: i ≥ d ≥ 2000HL; fixed (a+3)N = 11,000 ≤
15,228,000; growing (a+3)·1000(a+1) ≤ 2000(a+1)²(block a + 46). Exact check at p = 2, R = 1, N = 2 (a = 0, threshold
i ≥ 6): i = 4, E = 1/4: E² = 2^(−4), 2E = 1/2 meets 1/b, fails 1/(pb) = 1/4 (and (2pb)² = 64 > 16); i = 6, E = 1/8:
2E = 1/4 = 1/(pb), equality, (2pb)² = 64 = 2^6.

## (d) The steps of C4.49 — sound, every hypothesis checked

`fixed_step` as the source prints it needs: p prime, 5 ≤ p, a₀ coprime and < p, p coprime R, R² ≤ p^15,
20·801 ≤ p, 3/4 ≤ density(q − 800), 160,900 ≤ q, the three inverses at q + 1, q, q − 800, 100^2000 ≤ p³. Supplied:
5 ≤ p, 20(n+1) ≤ p, 100^(2000H) ≤ p³ by `inputs` (10000HL ≤ log p ≤ p − 1 with n + 1 ≤ L, H ≥ 1; and 100 ≤ e^100,
200000H ≤ 3 log p since log p ≥ 460000H); density by `density_ok` (8(q − n) ≤ 8s ≤ b); 160,900 ≤ q from q ≥ d ≥
2000·1·7614 = 15,228,000 (`Family.room`); inverses from `hv`. `variable_step` additionally needs 1 ≤ n (block a ≥ 13),
M = ⌊q/(100(a+1))⌋, L = ⌊(q+1)/(100(a+1))⌋ (by `rfl`), 2n + 7 ≤ M and 2(n+1) + 7 ≤ L: `Family.large` at depth q with
l = n and at depth q + 1 with l = n + 1 (each needs `Depth` at that depth: from d ≤ q). The common lower depth: inside
`depth_step`, (q − M) + (M − n) = q − n = (q + 1 − L) + (L − (n + 1)), valid since n ≤ M ≤ q, n + 1 ≤ L ≤ q + 1, so the
SAME j = q − n on both sides at the first short depth q = d, the last q = s − 1, and across a width jump (L = M + 1);
at s = d there are no steps. Checked on index sets (`ref_a.py`): fixed (n = 800, H = 1), growing a = 9 (n = 1129,
H = 10) and a = 0 (n = 13), d at and next to a width jump, s ∈ {d, d + 1, d + 2·width + 3}: lower depths exactly
d − n … s − 1 − n, all ≥ 1. 20(n+1) ≤ p is stronger than C4.63's 40(n+1) ≤ 3p (2p ≤ 3p).

## (e) The sum — sound

`telescope`: induction from d; f_d − (s − d)L ≤ f_s for d ≤ s; empty at s = d. `sum_loss` for d ≤ i < s: `Drop`
gives ν_i1 − E_(i−n) − 2E ≤ ν_(i+1)1; `small` gives 2E ≤ 1/(pb) (i ≥ d ≥ (a+3)N); `exceptional_le` at j = i − n;
the hypothesis `bound` at j (A_j ≤ ((n+1)U+1)e^(jc)); e^(jc) ≤ e^(sc) since c ≥ 0 (from `covers`: 1/b ≤ c, K ≥ 1;
K ≥ 0 would do) and j ≤ s, multiplied by (n+1)U + 1 ≥ 0 (U ≥ 0). `bound` is supplied in `fixed_mass`/`growing_mass`
by `Delayed.fixed`/`growing` at m = j with m ≤ s; their hypotheses are passed unchanged (p prime, a₀, coprime, the
range, `Depth p d`, `Ready`, `hv`, 1 ≤ K ≤ log p/100, coeff ≤ K, `Data extra (s−1) n s M`, U ≥ 0, A_i ≤ U on
1 ≤ i ≤ d). `projection_cost`: 8(s − d) ≤ 8s ≤ pR ⇒ (s − d)/(p·pR) ≤ 1/(8p). With 1/b per step instead the total is
(s − d)/b ≤ 1/8, a constant loss: it cannot give ν_s1 ≥ ν_d1 − o(1), hence the record's §7 would need more than
"2ε_(i−1) ≤ 1/b eventually" (which is all §6.1 states); the record's §7 never states its error sum.

## (f) The final arithmetic — sound, redone by hand

X = log p. `room`: 10000HL ≤ X with L ≥ 46, H ≥ 1 ⇒ X ≥ 460,000 ≥ 10,000 and L ≤ X. `startup`: U ≤ pN_*, and
n + 1 ≤ L ≤ X ≤ p − 1 ⇒ (n+1)U + 1 ≤ (p − 1)pN_* + pN_* = p²N_* (uses pN_* ≥ 1); log N_* ≤ LX (`Delayed.log_bound`
from `Family.slots`: N_* ≤ 10b^(n+40) ≤ p^((a+1)(n+40)+2) ≤ p^L, needs s ≤ b, R ≤ p^a, p ≥ 5) ≤ X², so
log(p²N_*) ≤ 2X + X² ≤ X³. `rate_cost`: s·c ≤ (K/8)(LX + 2) (`Delayed.exponent`: s·K/b ≤ K/8 from 8s ≤ b);
K/8 ≤ X/800 ≤ X/2 and LX + 2 ≤ X² + 2 ≤ 2X² ⇒ s·c ≤ X³ (in fact ≤ X³/400). `size_cost`: p·pR ≤ p^(a+2),
(a + 2)X ≤ LX ≤ X³. `cubic`: e^(X/20) ≥ 1 + X/20 ⇒ e^(X/4) ≥ (X/20)^5; (X/20)^5 ≥ 30X³ ⇔ X² ≥ 96,000,000 ⇔ X ≥
9797.96; at X = 10,000 exactly 500^5 = 31,250,000,000,000 ≥ 30·10^12 (a margin of 4 %: the condition X ≥ 10,000 is
nearly tight for this chain, not for the truth). `three`: x·e^y·z ≤ e^(3X³) ≤ e^(e^(X/4)/10) ⇒
x·e^y/e^(p^(1/4)/10) ≤ 1/z with x = (n+1)U + 1, y = sc, z = p·pR; so the exceptional loss per step is ≤ 1/(pb).
`cost`: (s − d)·loss ≤ 2·(s − d)/(pb) ≤ 2/(8p) = 1/(4p). **Where K enters:** K ≤ log p/100 in this pull request's
own modules only in `rate_cost` (K ≤ 4X would suffice there); otherwise passed to pull request 264 (C4.65's records
need it). K ≥ 1: here only for c ≥ 0 (K ≥ 0 suffices); K ≥ C = `coeff n M`: only passed to 264 (`pay`, `eight`).

## (g) What the conclusion is

ν_s1 ≥ ν_d1 − 1/(4p): a comparison only. **Differences from the recorded §7**, none an error: (1) no "ν_s1 ≥
1 − o(1)": §2's ν_d1 = 1 + O(d²/p) is not used or proved (the statement allows ν_d1 = 0, then it is empty, since
ν_s1 ≥ 0); (2) the exceptional event is C4.49's single-bin lower tail (contained in {D_j ≥ 1/10}), not the record's
{D_j ≥ 1/10}; (3) the record's loss p^(O(1))e^(−p^(1/4)/10) per step becomes ((n+1)U+1)e^(sc)e^(−p^(1/4)/10) ≤
e^(3X³ − e^(X/4)/10), a super-polynomial multiplier absorbed explicitly (e^(sc) may be as large as e^(X³/400));
(4) the record's unspecified 2ε_(i−1) is bounded by 1/(pb) at depths i ≥ (a+3)N (always met: i ≥ d); (5) "at most p^8
steps" becomes s − d ≤ b/8 steps; (6) the record's starting estimate A_i = O(N_*) for i ≤ d is replaced by the
hypothesis A_i ≤ pN_* (weaker by a factor p); (7) d is any integer in [e^(2X/5), s], not ⌈p^(2/5)⌉; (8) ranges:
R² ≤ p^15 (covers the original p^6 ≤ R ≤ p^7 and reading R1's R ≤ p^(15/2)) or R ≤ p^a with n = block a (C4.44's
block length; a = 9 gives n = 1129, the C4.37 constant); (9) the tests are C4.63's indexed family (ordinary word
centre, padding, arbitrary `Ready` extras), but the conclusion concerns ν·1 only and does not depend on the tests;
they enter through `init` and `Data`; (10) s with 8s ≤ b and s > 0 (the record's s = ⌊⌊(b+3)/5⌋/2⌋ meets 8s ≤ b for
b ≥ 12); (11) K with max(1, C) ≤ K ≤ log p/100 (the record: a fixed K ≥ max(1, C)); thresholds explicit.
**Witness in formulas** (all hypotheses but `init`): fixed row, M = 4, K = C = `coeff 800 4`, p prime with log p ≥
100C, R = 1, a₀ = 1, v_i = 1 (R^i·1 ≡ 1), d = ⌈p^(2/5)⌉, s = ⌊p/8⌋ (so d ≤ s, s > 0, 8s ≤ b), every extra vacant
(`Ready`, as recorded at C4.65 (iii)); `Data.scale`: (801·8000)² = 41,062,464,000,000 ≤ p; 10000HL = 76,140,000 ≤
log p; `Depth`: d ≥ e^(2X/5). Growing rows the same with R = 1, a = 0 (n = 13) or a = 9 (n = 1129).
**Smallest admissible log p** (= 100·max(1, coeff n 4); coeff increases with M, the other conditions are weaker),
exact integer parts: fixed n = 800: 100·coeff = 1.82721…·10^777 (778 digits); growing a = 0, n = 13: 8.21176…·10^20
(21 digits; 10000HL = 590,000 is weaker); a = 9, n = 1129: 4.53255…·10^1091 (1092 digits; 10000HL = 1,175,000,000).
The Taylor term (4n + 1)·2n(M + 1)·coarse is 99.997 % of coeff at n = 800 (99.81 % at n = 13).

## (h) The claim's rules (issue 265)

Bin at a live deadline: met (deadline s ≥ j, centre λ_min(j,s) = λ_j). One-sided threshold with equality: met (≥ in
`bad`, conclusion 1/10 ≤ D_j). Killed weight at the lower root, no normalising, no bin counted twice: met (mass at the
depth-j root path, zero on killed paths, one indicator per root). Original weights across split widths: met
(`total_eq`, any width ≤ j, any inverse). j = i − n at the first and last short depths, s = d, a width jump: met (d).
Errors of both projections small after summation: met (2E ≤ 1/(pb), total ≤ 1/(8p)). No claim of initial estimates,
transfer or a conjecture result: met (notes, "Left open").

## (i) My programs (exact rationals; `A/ref_a.py`, `A/ref_a2.py`, outputs `A/out_ref_a.txt`, `A/out_ref_a2.txt`; run on the M4)

Written from the record's definitions (root path digits of R^j(v·y^e mod p^j), square first; product weight and
an independent sequential weight with the cap test k < ⌊p/2⌋). **detect** holds on every case: roots at
(p, R, j) = (11,3,3), (13,4,3), (17,4,3), (23,3,3), (13,2,3), (5,4,3), (3,20,7), (7,1,1), (11,1,3) with a second
inverse representative v + p^j, and on ALL sequences of 2j letters (zeros, repeats) at (5,4,1), (5,4,2), (20,2,1),
(3,20,1), (7,3,2), (2,5,2), (11,1,2) (389,035 paths, deadlines s = j and j + 4): 0 failures. Exact equality on legal
paths: 150 at (5,4,1), 342 at (20,2,1), 384 at (2,5,2); none on positive-mass root paths at p = 5, R ∈ {4,8,12},
j ≤ 5, all a₀ (for p prime ≠ 2, 5 equality needs 10(pR − 2j − Rf) = pR, so it is rare by denominators). Roots with
two bad bins and positive mass: 10 at (13,4,3), 8 at (5,4,3). **exceptional ≤ ν_jV_j·e^(−t/10)** with V over the bins
only (a lower bound of the family's V) at t = 10·b·log 3 (all terms powers of 3): holds in all 10 root rows.
`total_eq`-type checks: digit sequences identical for the two inverse representatives, product = sequential weight
on every root (only the digits of one number; the Lean split objects were not rebuilt). **Mutants:** bin read at
deadline 0 fails on every bad root when p > 10 (53, 169, 487, 144, 127 roots) and cannot fail at p ≤ 10 (bin 0 alone
then has |dev| = 1/p ≥ 1/10); strict threshold fails exactly at the equality cases (150, 342, 384); division by total
mass changes E in every row with E > 0 and total ≠ 1 (e.g. (11,3): 13185/24469 against 35453/50400); a bad bin
counted once per bin changes E at (13,4,3) (483587/348480 against 149929/116160) and (5,4,3) (5/3 against 5/6), but
cannot fail the inequality (V holds a separate exponential for each bin); centre λ_s for λ_j: as a statement about
D_j it did not fail on any case at s = j + 4 or s = j + ⌈b/20⌉, because then an untouched bin has deviation
1 − λ_s = 2s/b ≥ 1/10; at the level of the bad slot itself it fails (hand: (13,4,3), s = 6, gap 3/26 becomes
−3/26 + 6/52 = 0). Telescope: 200 synthetic step sequences, all hold (trivial).

## (j) The contributed `check.py` (read, not run)

Its 4,432 comparisons = 1,108 roots (121 + 169 + 289 + 529) × 4 widths m = 0..3: digits of one number split at m,
with a second inverse representative (+3P), and product against sequential weight; it does not touch the Lean
`originalMass` objects. Its signed control is the bins-only V at t = 10pR log 2, a real but weak test of the pointwise
step. `boundary()` is synthetic at composite p = 20 (equality, deadline 0 giving 1/20, an upper deviation −1/10 at
R = 4, two bad bins); `intervals()` checks the index identity of (d) with synthetic charges (its charge comparisons are
vacuous). **Table reproduced in every row** (a₀ = 2, j = 3): (11,3) 40 killed, 38 surviving bad, 35453/50400,
2960749/2268000; (13,4) 31, 138, 149929/116160 both; (17,4) 44, 93, 353617/698880, 25411753/20966400; (23,3) 187,
342, 5243977/4476780 both. **Why two rows have E = total:** every positive-mass root is bad there (the least, over
live roots, of the largest bin gap is 3/26 at (13,4) and 3/23 at (23,3), both ≥ 1/10). At (13,4) this is forced:
R^j divides the number, so both units digits lie in bin 0 (u₀ ≥ 2) and the bin-0 gap is (R(1 + u₀) − 2j)/b ≥
(12 − 6)/52 = 3/26. The error rows (p = 2, R = 1, N = 2, i = 4 and 6) reproduced in (c).

## (k) The record, and pull request 264

**Uses, from 264 (not refereed by me):** `Delayed.fixed`, `Delayed.growing` (the delayed bound, at m = j ≤ s, all
hypotheses passed through: see (e)); `exponent` (5 ≤ p, R ≤ p^a, 8s ≤ b, m = s, K ≥ 0); `log_bound` (5 ≤ p, R ≤ p^a,
s ≤ b); `error`, `enough` (arithmetic, with R′ = pR); `cooling`, `covers`, `witness`, `pos`; the definitions `A`,
`level`, `temp`, `rate`, `ratio`, `logSlots`. **From C4.49:** `fixed_step`, `variable_step`, `exceptional`, `bad`,
`fraction`, `density`, `originalMass`, `rootPath`, `nonneg`. **From C4.63:** `family`, `discrepancy`, `bound_iff`,
`bin_value`, `bin_center` (and `attained` through `witness`). **From C4.65:** `nu`, `potential`, `lower_agree`,
`Data` (and its records through 264). Also `Family.room`, `large`, `slots`, `Ready`, `Depth`, `block`.
**If 264 were withdrawn:** `fixed_mass`, `growing_mass`, `fixed_remaining`, `growing_remaining` fall (they need the
delayed bound). Everything else stands mathematically, since the other 264 lemmas it uses are elementary and I
re-derived each above: `detect`, `exceptional_le`, `total_eq`, `small`, `identify`, `telescope`, `sum_loss` (it
takes the bound on A_j for all j ≤ s as its hypothesis), `projection_cost`, the step lemmas, and the arithmetic. What
remains then is: ν_s1 ≥ ν_d1 − 1/(4p) under the hypothesis A_j ≤ ((n+1)U + 1)e^(jc) for all j ≤ s with 0 ≤ U ≤ pN_*.
(As Lean modules all of them import `Growth`, so a 264 that did not compile would take all 24 with it.)
**The record may state** the recordable statement above, with: proved in Lean, contributed, statements read here;
given 264's delayed bound; the starting hypothesis A_i ≤ pN_* not established here; thresholds log p ≥ 1.83·10^777
(fixed) or ≥ 8.2·10^20 (smallest growing), beyond any computation. **It must not state:** a lower bound on ν_d1 or
ν_s1 ≥ 1 − o(1); the starting potential or the starting mass; a root count; the transfer; the chain as a whole; an
effective threshold; content at a reachable size; anything on conjecture 4 beyond "open".

## Not checked, and rule slips of my own

Not checked: the Lean proofs beyond their statements (no compile by me; the compile report was absent); 264 itself;
the satisfiability of `init`; the Lean split objects of `total_eq` on data. Rule slips: (1) I edited my own script
once on ivory with an unniced, untimed `python3 -` (a string replacement of two lines, under a second); (2) the
first version of `A/FIRST.md` carried a clock time read in an earlier call (corrected in the file); (3) I read the
notes' proof map (NOTES.md lines 71 to 123) before writing `FIRST.md` (no Lean was read before it). No process of
mine is running on ivory or on the M4; the error files on the M4 were empty and are deleted.
