# Pull request 264 (`contrib/lumen/delayed-budget/`, claim 263): check B

Referee B (own programs from the recorded text; exact rationals and rigorous interval bounds). Lean not compiled by
me. Conjecture 4 is OPEN; nothing here decides it. C4.55 is on paper, conditional, asymptotic, read here only.
Files: `B/FIRST.md` (written before the argument was read), `B/ivl.py` (interval arithmetic), `B/check_b.py`,
outputs `B/out1.txt` (first run) and `B/out.txt` (second run, with the targeted part added). The contributed
`check.py` and `reproduce.sh` were read, not run.

## Verdicts first

**No error, no gap, no counterexample, no hypothesis that nothing satisfies; no difference from the recorded (7),
(8) and the delayed bound of C4.36 §§6.1 to 6.2 (with C4.44 §3.3) that changes their content.** The differences,
none an error, are listed in (a) and (e). Every named statement I could evaluate holds on every case reached; the two
records `fixed` and `growing` could only be read (their sizes are beyond any computation) and their hypotheses were
checked for joint satisfiability in formulas.

| Point | Verdict |
|---|---|
| (7) `seven` | holds on every case reached (1,400 lists, padding to 2^20, negative t included) |
| averaged charge `average` | holds on every case reached (3,600, zero-mass paths, γ ≤ 0 included) |
| error `error`, `enough` | holds; equality reached (2E = 1/b exactly); no violation on 14,892 grid points |
| (8) `pay`, `eight` | holds on every step reached (159 random + 72 designed, at the extreme of (6)) |
| iteration `start`, `iterate`, `delayed` | holds on every case reached (10,449 (case, m) pairs); max ratio 5000/5001 |
| records `fixed`, `growing` | read only; every hypothesis jointly satisfiable (witness in (c)); sizes exact in (g) |

## (a) Statement audit (the record's text beside the Lean)

Record, C4.36 §6.1 (record index: i the LONGER depth, h = n + 1): with q = K/b, K ≥ max(1, C),
t_i = p^(1/4)(1 + q)^(s−i), A_i = ν_iV_i(t_i), B_i = ν_i[V_i(t_i) − V_i(t_(i+1))] ≥ 0,
(7) for a list u_α of length ≤ e^(L_*) with maximum x: q·x·V ≤ q(L_* + 1)V + V' − V, V' = Σe^((1+q)u_α);
(8) A_i ≤ A_(i−1) − B_(i−1) + B_(i−h) + c(A_(i−h) + 1), c = O((1 + log p)/b), for i > d; §6.2: A_0 = B_0 = 0,
W_i = A_i + Σ_(max(0,i+1−h) ≤ k < i) B_k, initial W_i + 1 ≤ M = O(hN_*), A_i ≤ M·exp(ci) (`Offset.delayed`).

Lean (shorter depth i, j = i − n; I checked every index):
- `logSlots` = log |Slot p R n s| = log N_*, N_* = 2(R(s+1) + R^n + R^(n+1) + b^40) (`Family.count`): all signed
  slots, padding included. `log_nonneg`; `log_bound`: L_* ≤ (A+1)(n+46)·log p for p ≥ 5, R ≤ p^A, s ≤ b.
- `pair_mono`, `monotone`: the PAIRED sum V_j(t) is nondecreasing on 0 ≤ t ≤ u (pairing before monotonicity).
  `pos`, `nonneg` (D_j ≥ 0), `witness`: e^(tD_j) ≤ V_j(t) for every real t (`Indexed.attained`).
- `seven`: for q ≥ 0 and EVERY real t, q(tD_j)V_j(t) ≤ q(L_*+1)V_j(t) + V_j((1+q)t) − V_j(t). This is the record's
  (7) with x = tD_j, list = the signed slots, L = L_*. It is not restricted to t ≥ 0: `Offset.charge` needs only
  e^x ≤ V and card ≤ e^L, both true for any t (for t < 0 the left side is ≤ 0). t ≥ 0 is used in `point` only.
- `nu_le`, `nu_nonneg`, `linear` (pathwise inequality times the nonnegative mass, averaged: no division by the
  surviving mass; killed paths contribute 0 to both sides); `point`, `average`: for 0 ≤ t ≤ u, q ≥ 0, γ ≤ q (γ any
  real): γν_j[(1+|t|D_j)V_j(t)] ≤ q(L_*+2)ν_jV_j((1+q)u) + ν_jV_j((1+q)u) − ν_jV_j(u).
- `error`: N > 0, (2b)^N ≤ p^i, E^N ≤ p^(−i) ⇒ 2E ≤ 1/b. `enough`: p ≥ 2, R ≤ p^A, (A+2)N ≤ i ⇒ (2b)^N ≤ p^i.
- `temp` i = e^((log p)/4)(1 + K/b)^(s−i) (natural subtraction: the clipping max(s−i, 0)); `ratio` = K/b = q;
  `rate` = q(L_*+2) = c; `ratio_nn`, `temp_nn`, `cooling` (t_j ≤ t_i for i ≤ j), `next` (t_j = (1+q)t_(j+1) for
  j < s), `covers` (1/b ≤ c for K ≥ 1).
- `level` i t = 0 at i = 0, else ν_i V_i(t) (with the inverse v i at depth i); `A` i = level at t_i; `B` i = A i −
  level i at t_(i+1); `level_nn`, `B_nonneg` (K ≥ 0), `B_le` (B ≤ A).
- `pay`: for K ≥ 0, C ≤ K, i < s, 0 < j ≤ i: (C/b)ν_j[(1+|t_(i+1)|D_j)V_j(t_(i+1))] ≤ c·A_j + B_j.
- `eight`: K ≥ 1, C ≤ K, N > 0, (2b)^N ≤ p^i, n + 1 ≤ i < s and C4.65's `Step` at i with temperature t_(i+1) and
  inverses v(i+1), v i, v(i−n) ⇒ A_(i+1) ≤ A_i − B_i + B_(i−n) + c(A_(i−n) + 1). This is the record's (8) with the
  record's i = Lean's i + 1 and i − h = (i+1) − (n+1) = i − n: same recurrence, same lag n + 1, same signs (payment
  −B at the depth just below the long one, refund +B at the charged lower depth).
- `start`: A_i + bank_i + 1 ≤ (n+1)U + 1 for i ≤ d from A_k ≤ U on 1 ≤ k ≤ d (A_0 = 0 by the convention).
  `iterate`: with (2b)^N ≤ p^d, n + 1 ≤ d, U ≥ 0, the initial bound, m ≤ s and `Step` at every d ≤ i < s:
  A_m ≤ ((n+1)U + 1)·exp(m·c). `earlier`: `Data` at s − 1 ⇒ `Data` at every i < s. `fixed`, `growing`: the
  records (hypotheses in (c)). `exponent`: m·c ≤ (K/8)((a+1)(n+46)log p + 2) for p ≥ 5, R ≤ p^a, 8s ≤ b, m ≤ s, K ≥ 0.
- 31 theorems (my count: 8 + 5 + 7 + 5 + 2 + 3 + 1), as the notes say; line counts as in the assignment.
- Scan of the seven files (brief rule 5): no hit except kernel `decide` on four small natural-number facts in
  `RecordsBound` (46 ≤ 7614, 15 ≤ 16, 0 < 2, 0 < 1000); no `native_decide`, `sorry`, `axiom`. `reproduce.sh` only
  compiles and prints (it offers `lake exe cache get` under `GET_CACHE=1`); nothing suspicious.

Differences from the record, none an error: (1) the index shift above; (2) L_* is the log of the indexed family's
full count with b^40 padding slots, so L_* ≈ 40·log p at R = 1 and the record's "L_* = O(log p)" becomes the
explicit (a+1)(n+46)·log p; (3) c = K(L_*+2)/b explicitly; (4) the initial bound U is a hypothesis (the record has
A_i = O(N_*) from §2; not here, by the notes' own account), and M = (n+1)U + 1 where the record has O(hN_*);
(5) (8) is proved for n + 1 ≤ i < s and used for d ≤ i < m ≤ s; (6) the convention A_0 = B_0 = 0 (see (f)).

## (b) (7)

Re-derived: e^(qy) ≥ 1 + qy and (x − u − L)e^u ≤ e^(x−L) summed over ≤ e^L entries, with e^x ≤ V. The record
says "maximum x"; the proof uses only e^x ≤ V, which `witness` supplies at the attained slot.
`Offset.charge` (as Lean states it): any finset, q ≥ 0, card ≤ e^L, e^x ≤ Σe^(u_i); no range on t or q beyond
q ≥ 0. `Offset.paired`: 0 ≤ x ≤ y ⇒ e^x + e^(−x) ≤ e^y + e^(−y); `pair_mono` applies it to |x| on both signs.
Measured (`part_seven`): 7 deviation lists (ties, zeros, both signs), padding 0, 1, 5, 1000, 2^20 tests, t in
{0, 1/3, 1, 5/2, 7, 20, −3/2, −6}, q in {0, 1/50, 1/2, 1, 3}: 1,400 of 1,400 hold (q = 0 exact equality).
Mutants (980 cases with q, t ≠ 0): L without the padding fails 48 times; L = log 2 fails 55; one sign only (list
length counted honestly) fails 93; the one-sign sum decreases in t on 12 of 28 monotonicity tests (paired: 0 of 28).
L = log(unsigned count) and L + 1 → L did NOT fail on any case reached: (7) only needs card·e^(x−L) ≤ V, and the
signed list wastes the factor two (e^x + e^(−x) both sit in V); so log(N_*/2) is enough whenever e^(−x) plus the
remaining slots cover the second copy, which happened in every case reached. The contribution's rule "all slots
counted" is therefore met with room, not forced at this point.

## (c) The averaged charge and the condition max(1, C) ≤ K

`point` step by step, re-derived: γ·(1+|t|D)V(t) ≤ q(1+tD)V(t) (γ ≤ q, integrand ≥ 0) ≤ q(1+uD)V(u)
(`monotone`, D ≥ 0, t ≤ u) ≤ qV(u) + q(L_*+1)V(u) + V((1+q)u) − V(u) (`seven` at u) ≤ q(L_*+2)V((1+q)u) + ... (pairing
again). Then `linear` multiplies by the mass (zero on killed paths) and averages over the same p^(j−1) roots.
Measured: 3,600 of 3,600 hold (families of 1 to 5 paths, a quarter of weights zero, all-zero families, t = u,
γ in {q, q/2, 0, −1}). Mutant "+2 → +0" fails 18 times; "+2 → +1" did not fail on any case reached (same slack as
in (b)). "Charge at t instead of u": the inequality with u replaced by t is itself (7) at t, true; its refund
V((1+q)t) − V(t) is at most the refund at u (convexity of the paired sum, 900 of 900 measured), so the mutant cannot
fail; it simply does not produce B_j.

Roles in `eight` (checked in the source): t = t_(i+1), u = t_(j+1) (j + 1 ≤ i + 1, `cooling`), (1+q)u = t_j
(`next`, j < s), γ = C/b ≤ q = K/b. **Where max(1, C) ≤ K enters:** C ≤ K only in `pay` (γ ≤ q); 1 ≤ K only in
`covers` (1/b ≤ c, which absorbs 2E ≤ 1/b) and through it in `iterate` (c ≥ 0); K ≥ 0 for `B_nonneg`, `cooling`.
K ≤ log p/100 enters only through C4.65's records (their `schedule`). Nowhere else.

Witness, `fixed` (all hypotheses at once): M = 4, K = `coeff 800 4` (≥ 1), p any prime with log p ≥ 100K, R = 1
(R² ≤ p^15, coprime), a₀ = 1, v i = 1 (R^i·1 ≡ 1), s = ⌊p/8⌋, d = ⌈e^(2 log p/5)⌉ (`Depth`; d < s), every extra
`vacant` (Ready, as at C4.65 (iii)), `Data` at s − 1 (8s ≤ p, s − 1 < s, M = 4, ((801)·1600·5)² ≤ p, extras Ready),
`Ready p 1 7614` (log p ≥ 76,140,000, implied), U = max over 1 ≤ i ≤ d of A_i (finite, ≥ 0), any m ≤ s. `growing`:
the same with a = 0 (n = 13, R = 1, N = 1000, log p ≥ max(590,000, 100·`coeff 13 4`)). Note U is free: the
statement is satisfiable for every admissible p, and has content only with an independent bound on U.
Smallest admissible log p (exact, `part_sizes`; `coeff` increases with M, so M = 4 is the minimum): n = 800:
100·`coeff 800 4` has 778 digits, leading 18272133…, i.e. log p ≥ 1.8272·10^777 (log10 C = 775.2618); a = 0,
n = 13: 100·`coeff 13 4` has 21 digits, 82117636…, log p ≥ 8.21·10^20; n = 1129 (a = 9): 1,092 digits. In all
three 100·C exceeds 10000·H·L (76,140,000; 590,000; 1,175,000,000). In each, `coeff` = rateK + (4n+1)·2n(M+1)·coarse
with rateK the larger term of the max. These agree with C4.65 (i).

## (d) The error

`error` re-derived: E^N ≤ p^(−i) ≤ (2b)^(−N) ⇒ E ≤ 1/(2b) (N > 0). `enough`: 2pR ≤ p·p·p^a. Measured: no violation
of `enough` on 14,892 grid points; equality (2pR)^N = p^i at (p, R, N, i) = (2,1,1,2), (2,1,2,4), (2,1,3,6),
(2,2,1,3), …, where E = 1/(2b) meets E^N = p^(−i) and 2E = 1/b exactly. The contributed control reproduced: at
p = 2, R = 1, N = 2, E = 1/3 satisfies E^N ≤ p^(−3) while (2b)^N = 16 > 8 and 2E = 2/3 > 1/2; at i = 4, E = 1/4
with equality. The E is the one of C4.65's `Step` (the `obtain` in `eight`), N is the record's (1000 fixed,
1000(a+1) growing); `fixed` uses a = 8 from R² ≤ p^15 (R ≤ p^8), so (a+2)N = 10,000; `growing` (a+2)·1000(a+1).

## (e) (8)

`pay` and `eight` re-derived: the first term ν_iV_i(t_(i+1)) is exactly A_i − B_i (definition, i ≥ 1); the middle
term is paid by c·A_j + B_j (`pay`); the "+c" is 2E ≤ 1/b ≤ c. Measured at the EXTREME of (6) (left side equal to
its right side, 2E = 1/b): 159 random steps (n = 1, 2; s ≤ 8; b = 8, 16, 40; K = 1, 3/2, 4; C in {K, K/2, 0};
p^(1/4) replaced by a rational T0, which the algebra does not use) and 72 designed steps: all hold. Mutants: c
without the "+2" fails (7 random, designed below); lag n (charge and refund at i − n + 1) fails 33; payment −B_(i+1)
fails 13; refund B_(j±1) and c with "+1" did not fail on random families. Designed steps (one deviation 1 at
depth j on every path, none at j ± 1, so B_(j±1) = 0): (8) holds 72 of 72; refund B_(j+1) and B_(j−1) each fail 25;
c without "+2" fails 5; c with "+1" holds 72 of 72. Compared with the record: same recurrence; differences only
those of (a).

## (f) The iteration

`Offset.delayed` (Lean): 1 ≤ h ≤ d, B ≥ 0, c ≥ 0, M ≥ 0, A_i + bank_i + 1 ≤ M for i ≤ d, the step for d ≤ i < N
⇒ A_N ≤ M·exp(Nc); bank_i = Σ_(max(0, i+1−h) ≤ k < i) B_k (at most h − 1 = n terms). `iterate` uses h = n + 1,
N = m; the steps used are d ≤ i < m ≤ s, so the first and last lower indices are d − n ≥ 1 and m − 1 − n.
For m ≤ d the bound is the initial one. `start`: bank ≤ n·U since 0 ≤ B_k ≤ A_k ≤ U (B_0 = 0). The convention
A_0 = B_0 = 0 is used only in `start` (A_0 ≤ U and the bank at i ≤ n) and makes the conclusion at m = 0 a statement
about the convention, not about the real depth-zero potential; depth 0 never enters a step (j ≥ d − n ≥ 1).
Measured: a huge B_0 changes no A_m with m ≥ 1 (729 of 729). s ≤ d: no step, the bound is the hypothesis.
`earlier`: `Ready`'s deadline field is "ordinary centre ⇒ i < due"; s − 1 < due and i ≤ s − 1 give i < due:
correct direction; the other fields do not depend on i. `Family.room`: d ≥ 2000·H·L = 15,228,000 (fixed) and
2000(a+1)²(n+46) (growing), covering n + 1 and (a+2)N in both rows (checked in formulas: (a+2)·1000(a+1) ≤
2000(a+1)²(n+46) as n ≥ 13).
Measured (`part_iterate`, exact): 10,449 (case, m) pairs, n = 1, 2, 4, d = n+1 to n+4, up to 20 steps, U up to 1000,
c in {0, 1/1000, 1/10}, B chosen 0, A/2 or A: all hold; largest ratio A_m / (((n+1)U+1)(1+c)^m) = 5000/5001
(attained, c = 0). Mutants: the bound nU + 1 (bank of n − 1 terms, lag n) fails 1,146; refund B_(j−1) fails 444;
refund B_(j+1) did not fail (a shorter delay needs a smaller bank: that mutant is a stronger hypothesis).

## (g) Sizes

N_* at R = 1, s = ⌊p/8⌋: 2(s + 3 + p^40), so L_* = 40·log p + O(1); at R = p^8, n = 800, R^801 = p^6408 dominates
(L_* ≈ 6408·log p; `log_bound` uses 7614·log p). c = K(L_*+2)/b. With m ≤ s ≤ b/8, `exponent` gives
exp(mc) ≤ e^(K/4)·p^(K(a+1)(n+46)/8) (re-derived). At n = 800, a = 8, K = C, log p = 100C its natural logarithm is
about (C/8)·7614·100C ≈ 10^1555.50. In words: at the first admissible sizes the delayed bound is
A_m ≤ ((n+1)U+1)·exp(10^1555.5). This is p^(O(K)), not a fixed power of p: the record's "max A_i ≤ p^(O(1))" holds
only with an exponent proportional to K ≥ C ≈ 10^775. For §7 the record needs the multiplier times U below
e^(p^(1/4)/10) by a margin that survives summation over at most s steps; at log p = 100C, p^(1/4)/10 = e^(25C)/10,
whose logarithm is about 10^776.66 against 10^1555.5 for the multiplier's: so it can serve there, at those
thresholds only, given a polynomial U (I do not referee pull request 266).

## (h) The claim's rules (issue 263, as the assignment lists them)

Signs paired at every test before monotonicity: met (`pair_mono`, `monotone`). All slots counted, padding
included: met (`logSlots` = log |Slot|). Longer-step temperature t_(i+1) on both sides of (6): met (one `t` in
`Step`). Charge at the next temperature of the lower depth, u = t_(j+1): met. Signs of the two budget differences
(−B_i, +B_(i−n)): met. Lag n + 1: met (`delayed` with h = n + 1). First and final indices: met (d ≤ i < m ≤ s;
d − n ≥ 1). Zero mass: met (mass factor, no division). Equal temperatures: allowed (t = u in `average`; above s
the schedule is constant and B_s = 0). The projected error not taken ≤ 1/b without a condition: met (`error`
requires (2b)^N ≤ p^i). No claim of starting estimates, tail, transfer or a conjecture result: met (notes, "Left
open").

## (i) My programs (what each tests; outputs in `B/`)

`check_b.py` with `ivl.py`: every exp/log by outward-rounded Taylor and atanh series on fractions (200 bits); a
verdict only when the interval decides it; no case was undecided. Parts: `part_seven` (b), `part_average` (c),
`part_eight` and `part_targeted` (e), `part_iterate` (f), `part_error` (d), `part_sizes` (c, g).
Contributed numbers reproduced: the padding control (one deviation −10, 2^20 signed slots, t = log 2, q = 1):
with L_* = log 2^20 the difference LHS − RHS is −9.37·10^6 (holds), with L = log 2 it is +4.45·10^6 (fails); the
error control at p = 2, R = 1, N = 2 (E = 1/3 at i = 3; equality at i = 4, E = 1/4).
Mutants that failed: L without padding; L = log 2; one sign only (both in (7) and in monotonicity); c without "+2"
(averaged charge and (8)); lag n (in (8) and in the iteration bound); refund B_(j−1) and B_(j+1) in (8) (designed
steps) and B_(j−1) in the iteration; payment −B_(i+1).
Mutants that could not fail on any case reached, and why: L = log(unsigned count) and L + 1 → L in (7), "+2 → +1"
(slack: the signed list holds e^x and e^(−x), so half the count suffices whenever the rest covers it); charge at t
instead of u (true inequality, smaller refund by convexity); refund B_(j+1) in the iteration (stronger hypothesis);
c with "+1" in (8) (the same slack; also on the 72 designed steps).

## (j) The contributed `check.py` (read, not run)

1,215 weighted cases = 5 lists × 27 (r, k, q) × 9 (t, w); times are integer multiples of log 2, with log 2
bracketed by two atanh terms and a geometric tail: sound directions (upper bound on the left, lower on the right).
The point/averaged test is one path at a time with weight w: no family average, no zero-mass path in a mixed
family (w = 0 makes both sides 0). 112 synthetic steps = 4 n × 2 offsets × (0 + 1 + 13) steps; A is generated BY
the recurrence with equality and arbitrary B = k/100, so the bank identity is real, but the "mutant" assertions
(lines 66 to 70) compare sums of positive B's and distinct B values: they hold by construction (vacuous as
mutants). The bound line 76 uses (1+c)^i ≤ e^(ic) (sound). `projection` checks the integer inequalities of the
record rows for a < 20 (true). Nothing in it instantiates the records.

## (k) The record

May be stated: for the indexed family of C4.63 with the Taylor coefficient C = `coeff n M` of C4.64 and the steps
of (6) of C4.65, proved in Lean (31 theorems, namespace `Lumen.Delayed`, on `Schedules` of C4.65 and `Budget` of
C4.36; given a clean compile): (7) with the full signed slot count, padding included; the averaged charge;
2E ≤ 1/b from (2b)^N ≤ p^i; (8) A_(i+1) ≤ A_i − B_i + B_(i−n) + c(A_(i−n)+1), c = (K/b)(log N_* + 2), for
n + 1 ≤ i < s with t_i = p^(1/4)(1 + K/b)^max(s−i,0); and, in both records (p prime, R > 0 coprime, a₀ a unit
below p, inverses at every index, d ≥ e^(2 log p/5), `Data` at s − 1, max(1, C) ≤ K ≤ log p/100, 10000HL ≤ log p,
n = 800 with R² ≤ p^15 or R ≤ p^a with n = block a), for every U ≥ 0 with A_i ≤ U on 1 ≤ i ≤ d:
A_m ≤ ((n+1)U+1)·exp(mc) for 0 ≤ m ≤ s (A_0 = 0 by convention), and mc ≤ (K/8)((a+1)(n+46)log p + 2). It needs
log p ≥ 100·C (≈ 1.83·10^777 at n = 800, M = 4; ≈ 8.2·10^20 at n = 13); the multiplier is then about
exp(10^1555.5); vacuous at every size a computation reaches.
Uses: C4.63 (`family`, `discrepancy`, `bound_iff`, `attained`, `Ready`), C4.64 (`coeff`), C4.65 (`nu`,
`potential`, `integrand`, `Step`, `Data`, `fixed_record`, `growing_record`), C4.36's Lean (`Offset.charge`,
`paired`, `delayed`, `bank`), `Family.count`, `slots`, `temperature`, `Depth`, `Ready`, `room` (signed-sums).
Must not state: a bound on U; the starting estimates (C4.36 §2, §6.2 first lines); the mass sum of §7, its tail;
the transfer; the chain as a whole; an effective threshold; content at a reachable size; that the multiplier is a
fixed power of p; anything on conjecture 4 beyond "open".
What changes in target B: (7), (8) and the iteration of §6.2 are in Lean given U; left: the bound on U (the
starting potential), the exceptional mass and the sum of §7 (claims 265, 267), the transfer.

## Compile report and rule slips

Compile report `compile-2026-12-30a/REPORT.md`: not present when these verdicts were written; not compared.
Rule slips of my own: (1) my first M4 busy count was read in the same call as a local syntax check (the second
and third counts were in calls of their own, before each start); (2) on the second run I looked once too early
(10 s after the start, not done) and then once more when due: two looks instead of one. Nothing else.
