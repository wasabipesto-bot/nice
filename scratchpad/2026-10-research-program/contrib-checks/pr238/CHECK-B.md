# Pull request 238 (`moving-centres`), referee B

Lean not compiled by me. Working copy `contrib/lumen/moving-centres/` read only; `check.py` and `reproduce.sh` read,
not run. My files: `contrib-checks/pr238/B/` (`FIRST.md`, `centres.py`, `loss.py`, outputs `*.out`). Notes' index
throughout unless marked: i = SHORTER depth, step i -> i+1, j = i - n; the record's (C4.36, C4.44) i is our i+1.

## Verdict

**None**: no error, no counterexample, no hypothesis that nothing satisfies, and no difference between a named Lean
statement and the recorded sentence it is to replace, for the sentences in (j). Every named deterministic statement
was evaluated exactly on both sides against my own rebuild from the recorded definitions (2,243,636 centre (case, j)
evaluations, the loss on every path of length <= 4 over 6 letters and of length 6 for arity <= 1), with no failure;
every mutant of (h) fails, except where it is equal to the original (said there, with the smallest failing case).
Limits the record must carry (not defects of the Lean statements):

- **(R1) The ordinary centre with early deadlines.** `moves` makes every coordinate of an ordinary-centred test move
  (a = k), while `hit`/`alive` use the deadlines. For a C4.48 `Test` with `weightedCenter = false` and some deadline
  d_q <= i, the centre falls by about 2k u/(b lambda) per step but the expected loss is about 2k' H/(b lambda),
  k' = #{d_q > i}: a drift of order (k - k')/b that no bound on T can absorb. The record has no such test (C4.36 §5
  has no deadlines; C4.44 §2 uses w prod lambda_min(i, j_q) for every test, O tests with deadlines s), and C4.48's
  `Test` does not exclude it. (1), the sandwich and (3) are true for it; the BOUND ON T will need the hypothesis
  "every flag-false test has all deadlines >= s" (or >= i+1 at every step used). Inherited from C4.48, not flagged
  in the reports on 230.
- **(R2) Density.** The only lower bound is lambda_j >= lambda_i >= 2/b (from 2(i+1) <= b). It suffices for (1) (the
  remainder contains no 1/lambda), but not where (4), (5) divide by b lambda_j with a relative error O(D + 1/p):
  there the record uses lambda_j >= 3/4 (C4.36 §5) or 0.8 (C4.44 §3.2). The Lean range i <= b/2 - 1 is wider than the
  record's pinned depth; the step that bounds T must add lambda_j >= 3/4.
- **(R3) T is not bounded.** (3) is C4.36 (6) with its middle term left as T (2); one-sided, as (6) needs.
  `as_paid` states 236's limit (L2) (the root average of the per-root comparison is the difference of the two
  `drawn` expectations) for the exponential test payoffs only, which is the case (3) uses; not for a general payoff.

## (a) Statement audit [read; each definition rebuilt in my programs]

Definitions. `Family.Test`, `Family.center` are C4.48's own (imported from `Terms`; no copy). `amp`, `age`, `coord`
are new, tied to `center` by `factored` (center i z = amp z * prod_q coord z i q; amp = sum w or 1; age = min(i, d_q)
or i). `history i d t` (C4.49) = nonzero letters not in d[0 .. 2 min(i, t) - 1], which is C4.44's S_min(i, j_q) with
C4.47's order (pairs listed square, cube; depth e uses path indices < 2e). `alive`, `value` = H_i; `hit` = some
coordinate with i < d_q equals d(2i) or d(2i+1); `lost` = L_i; `dev` = delta_i = H_i - u_i; `change` = Z =
(u_i - u_(i+1)) - L_i; `payoff z i t` = the exponentialTest inside C4.48's `pairedGap` (same arguments, centre at i).

Active coordinates: `moves z i q` = (flag false) or i < d_q. Record C4.44 §3.2 (its index): at the step i'-1 -> i'
"only the k' coordinates with deadline >= i' can be lost at the last pair"; with i' = i+1 this is d_q >= i+1, i.e.
i < d_q: the same cutoff, on the same side. The claim's wording ("deadline at least i at the step from i-1 to i") is
the record's index. The ordinary centre ignores deadlines (a = k) while membership uses them: see (R1); C4.36 §5 has
no deadlines at all, so there the two agree.

| Lean (notes' i) | Recorded sentence (record's i = ours + 1) | Match |
|---|---|---|
| `ratio`: 2i < b => u_(i+1) = u_i (lambda_(i+1)/lambda_i)^#active | C4.44 target w prod lambda_min; O lambda^a | yes; exact |
| `first_step`: 0 <= u_i - u_(i+1) <= amp * #active * 2/b | O §5.1 "deterministic change of lambda^a", O(n/b) | yes |
| `block_bound`: j <= i, 2i <= b => 0 <= u_j - u_i <= amp * k * (i-j) * 2/b | change over the block | yes |
| `correction`: 0 <= 2a u_j/(b lambda_j) - (u_i - u_(i+1)) <= 4 amp a (k-1)(i+1-j)/b^2 | C4.44 "target loss 2k'u_j/(b lambda_j) + O(n^2 h/b^2)"; O §5.2 "lambda_(i-1)^a - lambda_i^a = 2a lambda_j^(a-1)/b + O(b^-2)" | yes, sharper (signed, explicit) |
| `variation`, `remainder` | products in [0,1]; the insertion identity | general lemmas |
| `letter_step`, `alive_step`, `exact_loss`: H_i - H_(i+1) = L_i | C4.44 "only coordinates with deadline >= i can be lost at the last pair", "a tuple already lost at j cannot return" | yes, exact, every path |
| `actual_change`: delta_i + Z = delta_(i+1) | O §5 Z = delta_(H,i)(S_+) - delta_(H,i-1)(S_-) | yes |
| `sandwich`: linear - L_i - Z in [0, budget] | the target half of C4.44's "This proves (4)" | yes |
| `payoff_eq`: payoff at terminal depth r+m = exp(t delta_(r+m)) | O §6 exp(sigma t delta_(H,i)) | yes, centre of that depth |
| `dev_eq`: delta_i depends on d[0..2i-1] only | hypothesis `ha` of `Continue.exponential` | yes |
| `as_paid`, `one_root`, `draw_step` | O §6 "the resulting difference ... at most E[J e^(sigma t delta_(i-1)(S_-))(e^(sigma t Z) - 1)]" | yes, given 236 |
| `slot_step`, `signed_step` | (6) before the bound on T: nu_i V_i - nu_(i-1) V_(i-1) <= T + 2 eps | yes |
| `space`, `depth_succ`, `fixed_estimate`, `variable_estimate` | the eps of (6) at both depths, through C4.48 | yes, see (e) |

## (b) The deterministic estimate (1) [re-derived by hand; evaluated exactly]

Re-derived: E_new = hE + (h-f)(F-G) + (f-g)(H-G) (expand (c_a + C) h_a H - (f_a F - g_a G) with c_a h_a = f_a - g_a);
terms <= D(s-1)e, <= eD, <= (f-g) s e, summing to D' s e with D' = D + (f - g): the induction closes. With
c = (f - g)/lambda_j: c h = f - g holds because a moving coordinate has h = lambda_j (d_q > i >= j) and a frozen one
has f = g. Sum c = (2a/b)/lambda_j, so W(CH) = 2a u_j/(b lambda_j); D = 2a/b, e = 2(i+1-j)/b gives
4Wa(k-1)(i+1-j)/b^2. Division: only by lambda_j >= lambda_i = 1 - 2i/b >= 2/b > 0 (2(i+1) <= b); it is the claim's
"stated positive lower bound", see (R2) for (4).

Exact evaluation (`centres.py`, my definitions; a from the record's rule d_q >= i+1, a = k for the ordinary centre):
grid = the contributor's ranges (b in {6,10,13}, i < b/2, k <= 3, deadlines in 0..i+2, w in {0, 2/3, 1}, ordinary)
and wide = every b <= 20, every i with 2(i+1) <= b, every j <= i, k <= 4, deadlines in {0, i/2, i, i+1, i+2, 10^6},
w in {0, 1/3, 1}, ordinary: `ratio`, `first_step`, `block_bound`, both sides of (1): **0 failures** in 46,464 resp.
2,197,172 (case, j) evaluations. Cases k = 0 (product 1, a = 0, both sides 0), k = 1 (budget 0: error exactly 0),
all factors frozen (a = 0), w = 0, lambda_(i+1) = 0 (b = 2(i+1), including b = 2, i = 0) are all inside.
Sharpness: for the ordinary centre, k = 2, j = 0, err/budget = (2i+1)/(2i+2) exactly (b = 100, 1000, 10000; e.g.
19/20 at b = 20, i = 9), tending to 1: **the constant 4 is sharp**; at j = i it is about 1/2. Scale: (1) is
O(k^2 (i+1-j)/b^2) = O(n^2 h/b^2) with k <= n, uniformly in k: what C4.44 §3.2's "O(n^2 h/b^2) by telescoping" needs.

## (c) The actual loss [evaluated exactly]

`loss.py` rebuilds H_d from C4.44 (S_min(d, d_q), zero excluded, path indices < 2 min(d, d_q)) on every path
(legal or not) and test families with every k-tuple over the alphabet (zeros, repeated letters) plus a repeated
atom. Checked H_i - H_(i+1) = L_i, H_i unchanged when d[2i], d[2i+1] are altered, delta_i + Z = delta_(i+1) for
both centres, and the sandwich for every j <= i. Runs (`loss_contrib.out`, `loss_full.out`): the
contributor's signed ranges (3,348 loss cases); every path of length 2(i+1) over 6 letters for i <= 1, k <= 3
(111,600 loss cases, 443,520 sandwich cases, 352,100 double-hit atoms); i <= 2, k <= 1 (286,560; 1,705,824);
4 letters, i <= 1, k <= 3 (22,400): **0 failures** of the loss identity, the shared-letter check, the change identity
and the sandwich. Deadlines 0, i, i+1 and beyond, double hits,
tuples dead at i, repeated tuples, illegal paths: all inside, no failure. Z is the record's last change with the
square at 2i and the cube at 2i+1 (the order is immaterial to L_i: both letters leave together). `payoff_eq`: the
exponential at the terminal depth r+m uses `leftAt x v (d_q)` = fresh(path, 2 min(r+m, d_q)), i.e. `history (r+m)`,
and `center (r+m)`: exactly exp(t delta_(r+m)) with the centre of that depth [read]. The exponential identity
e^(s delta_(i+1)) - e^(s delta_i) = e^(s delta_i)(e^(sZ) - 1) reduces to delta_i + Z = delta_(i+1) (evaluated) and
additivity of exp (not evaluated).

## (d) The comparison (2), (3) [read; rests on 236 and 232]

`as_paid`: for r+m = i, m-k = n, r+k = j, `drawn` of `payoff z i t` = E over a < p^(j-1) of `paid` at root
a0 + p a: definitional (`drawn` and `paid` use the same p^(r+k-1) roots and `rootPath` = path(low, words)). It is
(L2) of the report on 236 for these payoffs. At j = 0, Fin(p^(0-1)) = Fin 1 (root a0 alone), which is `drawn`'s own
convention at r+k = 0; never used: in both estimates j = i - n >= 15,227,200. `draw_step`: long side `drawn` with
(r, m, k), k + n + 1 = m, payoff at depth r+k+n+1 = i+1; short side (r', m', k'), k' + n = m', payoff at r+k+n = i;
frozen depth r+k = r'+k' = j on both; widths m, m' independent. `contribution`: M * run(mask at k+n (survival after
the first n of the n+1 pairs: the record's J), exp(t delta_i) (exp(t Z) - 1)) on the long continued draw, delta_i
evaluated on the long path (only shared letters matter by `dev_eq`): the record's E[J e^(sigma t delta_(i-1)(S_-))
(e^(sigma t Z) - 1)]. `originalSum` = sum over C4.48 slots (both signs, bins / ordinary / narrow / extra tests) of
Re `observed` of the slot's exponential: nu_d V_d(t); the two `pairedGap` sums are C4.48's verbatim
(gap with k = m - (n+1) resp. m' - n). Temperature: the same t at both depths, which is (6) (V_i(t), V_(i-1)(t), then
t = t_i in §6.1): `fixed_estimate` takes `temperature p b s u K` at one free index u (u = i+1 is the record's).
Direction: upper bound only, as (6).

## (e) The two estimates [read; arithmetic recomputed, `arith.out`]

Hypotheses (both): p prime, p >= 5, gcd(a0, p) = 1, a0 < p, gcd(p, R) = 1, s <= pR, 2(i+1) <= pR, i >=
exp(2 ln p/5), R^(i+1) c = 1 mod p^(i+1), R^i c' = 1 mod p^i, 0 <= K <= ln p/100, any u; fixed: R^2 <= p^15,
Ready p 1 (9*846) i.e. ln p >= 76,140,000, n = 800, widths (i+1)/100, i/100, N = 1000; variable: R <= p^A,
ln p >= 10^4 (A+1)^2 (block A + 46) (1,175,000,000 at A = 9, block 9 = 1129), widths d/(100(A+1)), N = 1000(A+1).
These are C4.48's at each depth plus 2(i+1) <= b and the inverse at i+1. `room` gives i >= 2000 N D (15,228,000;
235,000,000 at A = 9), so n+1 <= (i+1)/100 and the widths are legal. Non-empty: any prime p > e^76,140,000, R = 1,
a0 = 1, c = c' = 1, s = 0, i = ceil(p^(2/5)) (then 2(i+1) <= p). Same range as C4.48 (R^2 <= p^15 for C4.36 with
n = 800; R <= p^A with `Family.block A` for C4.37/C4.44); the depth range i <= b/2 - 1 exceeds the record's. `space`:
Ready gives 4D <= ln p <= p - 1, so p >= 4D + 1 and p - floor(p/2) >= 2D + 1 >= 2(n+1) + 1 (checked exhaustively at
the boundary p in {4D+1, 4D+2, 4D+3}, D < 3000); D = 7614 >= 801, D = (A+1)(block A + 46) >= block A + 1.
`depth_succ`: Depth is monotone in i. E = max of the two error sums, E^N <= 1/p^(i+1) <= 1/p^i resp. 1/p^i.

## (f) What is delivered, what is left

Delivered as Lean statements (given a clean compile and 236 standing): C4.36 §5's deterministic change of the
centre and C4.44 §3.2's "target loss 2k'u_j/(b lambda_j) + O(n^2 h/b^2)" in the explicit signed form (1) for every
test of C4.48; §5.2's "other tuples contribute zero", the double-hit-once rule and "a tuple already lost cannot
return" as the identity H_i - H_(i+1) = L_i on every path; the definition of Z and delta_i + Z = delta_(i+1); §6's
reduction of nu_(i+1) V_(i+1)(t) - nu_i V_i(t) to the signed continued-draw term plus the two projection errors, the
latter bounded through C4.48 on its ranges. Rests on: 228 (`drawn`, `gap`), 230 (`Family`, `signed_original`,
`signed_variable`), 232 (`paid`, `history_eq`, `prefix_law`), 236 (`Continue.exponential`, not yet recorded).
Left, in order: the bound on T, i.e. (4)'s |E[J Z]| <= C(D + 1/p)/b via the hit probabilities (5) (the 3^(2n) and
lambda_j^(-2n)(1 + O(D + 1/p)) densities, (L1) of 236 with 234's reference words), the double hit O(1/(bp)), the
expected loss 2k'H_j/(b lambda_j), with lambda_j >= 3/4 (R2) and flag-false tests late (R1); the Taylor step of §6
(O(t^2/(pb))); then (6), (7), (8), §6.2, the summation of §7, and C4.37's transfer.

## (g) The claim's rules (issue 237)

Active exactly deadline >= i at i-1 -> i: met (`moves`, record's side). Ordinary centre independent of deadlines:
met (with (R1)). Subprobability weights incl. 0 and the empty product: met (amp in [0,1], k = 0). Deadlines at j,
inside the block, at either endpoint: met (universal; evaluated). Explicit uniform quadratic remainder on the scale
arity^2 * block/b^2: met, 4Wa(k-1)(i+1-j)/b^2, sharp. Stated positive density lower bound: met, 2/b (weak, (R2)).
Small rational examples with both signs: met in `check.py`, but the sign part is circular ((i)). Missing link
isolated: met (T stated as the remaining term).

## (h) My programs and the mutants

`centres.py` (modes grid, wide b <= 20, sharp) and `loss.py` (modes contrib, full), written from the record's
definitions (C4.44 S_min(d, d_q), u = w prod lambda_min; C4.36 lambda^a; C4.47 path order), not from the Lean files;
exact `Fraction` arithmetic; wide and full runs on the M4. Mutants (failures / cases; smallest failing case):
- **deadline = i counted active**: centre update 1,960/10,984 (grid), 110,188/477,104 (wide); loss 227/3,348,
  48,350/111,600, 30,345/286,560, 5,760/22,400. Smallest: b = 2, i = 0, k = 1, d = (0), w = 1/3; loss: b = 4, i = 0,
  path (0,1), d = (0). Cannot fail at w = 0 or with no coordinate due at i.
- **a = k for the weighted centre**: 4,408 (grid), 191,636 (wide); smallest b = 2, i = 0, k = 1, d = (0). Equal to the
  original when every deadline is > i or w = 0.
- **ordinary centre made to respect deadlines**: differs from C4.48's centre in 2,492 (grid) / 105,016 (wide) cases,
  and in **0** cases with all deadlines >= i+1. It cannot fail on any test of the record's kind (ordinary tests have
  no deadlines in C4.36, deadlines s in C4.44): there prod lambda_min(d, d_q) = lambda_d^k. Smallest failing case
  b = 2, i = 0, k = 1, d = (0): an ordinary test with an early deadline, which the record never has (R1).
- **upper constant of (1) halved**: 4,603 (grid), 114,961 (wide); smallest b = 4, i = 1, j = 0, k = 2, ordinary
  (error 3/4, budget 1).
- **lower side of (1) reversed** (error <= 0): fails in every positive-error case, 21,222 (grid), 1,450,216 (wide);
  smallest b = 2, i = 0, j = 0, k = 2, ordinary (error 1).
- **double hit counted twice**: 8/3,348, 38,820/111,600, 6,300/22,400; smallest b = 4, i = 0, path (0,1),
  d = (1,1), atom (1,1) (a repeated letter is a double hit too).
- **new centre on the old test** (delta_i := H_i - u_(i+1)): 10,368/13,392 signed cases, 404,568/446,400,
  669,096/1,146,240, 81,248/89,600. Equal to the original exactly when u_i = u_(i+1) (a = 0 or w = 0).
Not evaluated by me (read only): `as_paid`, `one_root`, `draw_step`, `slot_step`, `signed_step`, the two estimates
(they need 228/232/236's draw, run and mask, i.e. 236's theorem, which is under check), and exp-level identities.

## (i) The contributed `check.py` [read, not run]

`centres()`: b in {6,10,13}, i < b/2, k <= 3, deadlines 0..i+2, four weight variants, j <= i: ratio, both one-step
bounds and both sides of (1). My count with my definitions on the same ranges: 46,464 (case, j), 12,810 inactive,
21,222 positive error: **reproduced**. "7,680 wrong updates under the deadline mutant" is reproduced as a count of
(case, j) PAIRS: the mutant counter sits inside the j loop although the update does not depend on j; the distinct
wrong updates are **1,960** (of 10,984 cases). The mutant cannot fail at w = 0. `signed()`: b = 6, i = 2, three
fixed four-letter prefixes (one illegal), all 36 new pairs, two atoms (1..k) and (k..1) (identical for k <= 1),
deadlines 0..4: 13,392 = 3,348 loss cases x 2 centres x 2 signs and 16 double-hit atoms: **reproduced**. Its
exponential identity uses value(i+1) = value(i) - lost, the line it has just asserted: circular, it checks
additivity of the exponent only. No tuple there contains 0 or a repeated letter, and no atom repeats.

## (j) The record

May state (given a clean compile and 236 standing): for every C4.48 test (arity k, deadlines d_q, mass w <= 1, either
centre), with b = pR, 2(i+1) <= b, 0 <= j <= i, a = #{q : d_q > i} (weighted; a = k ordinary), W = w (weighted; 1
ordinary): u_(i+1) = u_i (lambda_(i+1)/lambda_i)^a and 0 <= 2a u_j/(b lambda_j) - (u_i - u_(i+1)) <= 4Wa(k-1)(i+1-j)/b^2
(sharp); on every path H_i - H_(i+1) = L_i and delta_(i+1) = delta_i + Z; and, on C4.48's ranges (fixed:
R^2 <= p^15, ln p >= 76,140,000, n = 800; variable: R <= p^A, ln p >= 10^4 (A+1)^2 (block A + 46)), with
2(i+1) <= pR, i >= p^(2/5), the same temperature at both depths: nu_(i+1) V_(i+1)(t) <= nu_i V_i(t) + T + 2E,
E >= 0, E^N <= p^(-i), T the root-averaged signed continued-draw term (2). Must not state: any bound on T, (4), (5),
(6), the chain (7), (8), §6.2, §7, conjecture 4; nor that the step holds for ordinary-centred tests with early
deadlines in the sense (6) needs (R1).

## Compile report

`contrib-checks/compile-2026-12-29c/REPORT.md` existed (06:17 UTC) and was read after my verdicts were written. It
prints every named definition and theorem as I read them (no difference), exit 0 on all six with warnings as errors,
axioms propext, Classical.choice, Quot.sound only; its sha256 values match the working-copy files I read. It adds
that `ratio` needs only 2i < b and `block_bound` only 2i <= b; my evaluations used 2(i+1) <= b throughout. Nothing in
it changes a verdict.

## Rule slips of my own

- One busy-count read on the M4 was bundled with a copy command in the same call; I read it again in a call of its own
  before the second start.
- I read NOTES.md §1's proof sketch of (1) before writing `FIRST.md` (stated there).
- Nothing else; no Lean compiled, eventeo not reached, nothing written under /tmp or /dev/shm, both M4 runs finished
  (markers present, no process of mine left), outputs copied into `B/`.
