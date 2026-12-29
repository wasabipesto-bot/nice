# Pull request 230 (`signed-sums`), referee B

Written 2026-12-29 00:06 UTC (`date -u`). Lean not compiled by me. `FIRST.md` written 2026-12-28 23:56 UTC, before
I read the contribution's notes or Lean sources. Files: `contrib-checks/pr230/B/` (`FIRST.md`, `arith.py` and
`arith.out`, `terms.py` and `terms-a.out`, `terms-b.out`, `terms-c.out`); computed on the M4 in
`~/claude/contrib-check-pr230-b/`, one niced process at a time, busy count 0 before every start. The compile report
`contrib-checks/compile-2026-12-28d/REPORT.md` did not exist when these verdicts were written (00:06 UTC): no
comparison with Lean's printed statements; my reading is of the sources.

## Verdict

**None**: no error, no gap, no counterexample, no hypothesis that nothing satisfies, and no difference between a
named Lean statement and the recorded text it is to replace, on any of the three ranges. Points for the record
(none a defect): (1) the thresholds log p ≥ 10000·N·D are very coarse: from the same C4.46 lemmas the per-test
budget holds from log p ≈ 3070.113·N (factor about 24,800 below the first row's 76,140,000); (2) the assignment
of the recorded tests to Lean `Test`s ("Application to the written lists") is a written step, which I checked
at definition level by exhaustion on small cases, not a Lean statement; (3) C4.44's growing regime reaches the
hypotheses only through `sufficient`, whose three hypotheses are consequences of C4.44 (1) and §3.3 for suitable
FIXED M, C (written, not formal), and whose route needs log log p ≳ 3.3·10^14; (4) everything below the O-notation
(C_n, K, C_*) stays written.

## (a) The statement audit: is the sum the one the record needs [read, set beside the record]

The record. O §6 applies (2) at (i, h) and (i−1, n) to V_i(t) = Σ_{H,σ} exp(σ t δ_{H,i}) and charges 2ε_{i−1}
in (6); O §3.3 says the error stays ≤ ε_i = p^(−i/1000) "even summed over polynomially many choices"; C4.37 §2.1:
ε_i = p^(−i/(1000(A+1))); C4.44 §3.1: absolute error ≤ e_i = p^(−i/(1000(A+1))) "to mass and to the signed
potential", (2) at (i, l′ = h) and (i−1, n). So the record needs Σ_{H,σ}|Δ_{H,σ}| ≤ ε_i at every depth used.

Lean (`Records.lean`). `original`: p prime ≥ 5, a₀ prime to p with a₀ < p, gcd(p, R) = 1, R² ≤ p^15,
s ≤ pR, 2i ≤ pR, exp(2 log p/5) ≤ i (`Depth`), 10000·1·(9·846) ≤ log p (`Ready`), 1 ≤ l ≤ 801,
R^i c ≡ 1 mod p^i, |t| ≤ exp(26 log p/100), ANY assignment Z of a `Test` to each of the
R(s+1) + R^800 + R^801 + (pR)^40 unsigned indices: (Σ_{x ∈ Slot} ‖term i ⌊i/100⌋ l c a₀ t Z x‖)^1000 ≤ p^(−i).
`growing`: the same with R ≤ p^A, any n, `Ready p (A+1) ((A+1)(n+46))`, 1 ≤ l ≤ n+1, m = ⌊i/(100(A+1))⌋,
exponent 1000(A+1). `term` (`Terms.lean`) = C4.46's `timed p R (i−m) m l c a₀ ∅ univ w digits due (±t) (center i z)`:
the expectation over the p^(i−1) roots y = a₀ + p·h of [K_∅(path)·exp(σt(H − u))] minus the same with the top l
pairs of both words refreshed independently (W_e + b^(m−l)R^l j_e mod b^m, j_e < p^l), H = Σ_a w_a·1[every
coordinate nonzero and absent from the pairs of index < due_q on both strings]. With N = 1 resp. A+1,
"(Σ)^(1000N) ≤ p^(−i)" is exactly Σ ≤ p^(−i/(1000N)) = ε_i of O resp. e_i of C4.37/C4.44: **the same exponent**.
The two measures: the weighted law on the original roots against the refreshed one (C4.46 level); through
`signed_original`/`signed_variable` (`ViaDraw.lean`) against #228's `drawn` (shorter root, killed draw): the
record's (2). Hypotheses not in the record's text: a₀ < p, p ≥ 5 prime, 2i ≤ b, s ≤ b: all met by the record
(a₀ = 2; i ≤ s ≤ b/10, point (c)). Mass (f = 1, O §7, C4.44 §3.1) is not a separate theorem here: it is any slot
at t = 0 (allowed), or #228's `fixed400`/`fixedA`. **Sound.**

## (b) The family [counted myself from the record; tests built and evaluated]

Recorded families. O §4: R bins, R^n ordinary classes, R^(n+1) narrow classes (n = 800), |𝓗| ≤ R + R^n + R^(n+1),
N_* = 2|𝓗|. C4.37 §2.1: "precisely O§4's bin, ordinary and narrow classes at this n", n = block(A) (1129 at
A = 9). C4.44 §3, §3.1: every bin at every deadline 0..s (R(s+1)), the two class families with deadlines all s
(R^n + R^(n+1)), at most b^40 additional tests of length ≤ 3; both signs. The Lean type has exactly
2[R(s+1) + R^n + R^(n+1) + b^40] elements (`count`; my explicit construction, 270 cases with p ∈ {5, 7},
R ∈ {1,2,3,4,6}, n ≤ 2, s ∈ {0,1,3}, 40 replaced by e ≤ 2: set size = formula, recorded family ≤ it in all,
equal in the 189 cases where every residue class is realised by an n-digit word). **(i) holds** in all three.

(ii) Each recorded test is a `Test` (any arity, any finite number of atoms, weights ≥ 0 of total ≤ 1, one
deadline per coordinate shared by the atoms, a centre flag): bins: p atoms of weight 1/p, arity 1 (the letter
zero of bin 0 is an atom that `respects` always rejects, = "S omits zero"); classes: one atom per word of the
class at weight 1/#class, internal repeats at weight zero (C4.44: "discarded without renormalizing"; O: H(S) =
probability of DISTINCT letters in S), deadlines s; extra tests: any. In `terms.py` I evaluated O's own statistic
H(S) (the law with all words, repeats rejected inside H) against the assignment (repeats at weight zero, first
centre): equal as formal sums on 504 (test, sign) pairs; the mutant that keeps repeated words with their weight
differs on 62 of the 160 pairs at n = 2 (never at n = 1, where no repeat exists). H_i of Lean (`respects` at offset 0 on the lower
string, r on the upper, pair index < due) against my H_i from the remaining sets S_min(i,d_q) built from the
path: equal on every test of every case (below). δ_{H,i} of O = H_i − λ_i^a is the first centre (no factor w).
**Sound.** Not in Lean: that these assignments are the recorded tests (a written specialization, as the notes say).

## (c) The centres and |u| ≤ 1; 2i ≤ b [computed]

`center`: flag true: (Σw)·∏_q (1 − 2·min(i, due_q)/b); flag false: (1 − 2i/b)^arity: O's λ_i^a and C4.44's
w·∏λ_min(i,j_q), both exactly. 27,144 exact cases (b ∈ {10,12,30}, arity 0..3, deadlines including 0, w ∈ {0, 1/3,
1}, both flags): 0 ≤ u ≤ 1 whenever 2i ≤ b; for b/2 < i ≤ b no case had |u| > 1 (so 2i ≤ b is more than |u| ≤ 1
needs; it also gives u ≥ 0). Empty tuple: u = w (flag true) or 1 (flag false), H = Σw; deadline zero: λ₀ = 1;
w = 0: u = 0. The hypothesis 2i ≤ b: O and C4.37 use depths i ≤ s = ⌊⌊(b+3)/5⌋/2⌋ ≤ b/10 + 1, C4.44 i ≤ s = b/10:
met at every depth where the record uses (2), with deadlines ≤ s. **Sound.**

## (d) The thresholds against the record [recomputed exactly; vacuous at every reachable size]

76,140,000 = 10000·1·9·(800+46) and 1,175,000,000 = 10000·10·10·(1129+46): recomputed. At A = 7 (C4.44's least
A): block 601, D = 5176, threshold 414,080,000. "Large" therefore now means: O: p ≥ e^76,140,000; C4.37 at A = 9:
p ≥ e^1,175,000,000; C4.37 at fixed A: log p ≥ 10^4(A+1)²(block(A)+46). The record (O, C4.37) asks only
"sufficiently large p": met. C4.44 (A growing, R4's log p ≥ 4621(A+1)): the Lean condition is stronger,
log p ≥ 10^4(A+1)²(n+46) ≤ 640000(A+1)^5 = O((log log p)^(1/2)): met for large p; see `sufficient` below.

The other hypotheses in the recorded range: i ≥ p^(2/5) ⇔ i ≥ d₀ = ⌈p^(2/5)⌉ (O's d, C4.44's d₀; `Depth` is the
real inequality, the same range); (6) uses (2) at (i, n+1) and (i−1, n) for i > d: both lengths in 1 ≤ l ≤ n+1,
both depths ≥ d₀, the first depth of the range (i − 1 = d₀) included; block sizes ⌊i/100⌋ and ⌊(i−1)/100⌋ are
`term`'s own m at each depth; |t| ≤ p^0.26: point (e); R² ≤ p^15 covers O's p⁶ ≤ R ≤ p⁷ and R1's R ≤ p^7.5.

`sufficient` line by line (re-derived): `sixth`: (P·Y⁶)⁵ = P⁵(Y^10)³ ≤ P⁵M³X³ ≤ X⁵, so P·Y⁶ ≤ X with
P = 640100 + 4096C; `block_size`: block(A) + 46 = Y³ + Y² + 2Y + 55 ≤ 64Y³ for Y ≥ 1 (checked A = 0..100 too);
cost 10000·Y·Y·(n+46) ≤ 640000Y⁵ ≤ 640000Y⁶ ≤ X ≤ log p − 1; n² ≤ 4096Y⁶ so C·n² + 100 ≤ X and
100K ≤ e^100·e^(Cn²) ≤ e^X = log p. Correct. Against C4.44: (1) gives A ≤ c·X^(1/10), hence (A+1)^10 ≤ (c+1)^10·X
for X ≥ 1 (M = (c+1)^10 fixed); §3.3 takes K ≥ max(1, C_n) "still exp(O(n²))" (R4: C_n = exp(O(n))): K ≤ exp(C·n²)
for a fixed C; then the middle hypothesis holds once X² ≥ (640100+4096C)^5·M³, i.e. log log p ≥ 3.28·10^14 at
least: an enormous but fixed threshold. **Sound**; the passage from O-notation to M, C is written (the notes say so).

## (e) The temperature [read; arithmetic re-derived]

`temperature p b s j K` = p^(1/4)(1+K/b)^(s−j), natural subtraction; `schedule_ok`: 0 ≤ K ≤ log p/100 and s ≤ b
give t_j ≤ p^(1/4)e^(K(s−j)/b) ≤ p^(1/4)e^K ≤ p^0.26 for every j. O §6.1: t_i for i ≤ s, K ≥ max(1, C) FIXED:
K ≤ log p/100 eventually; O §6's range t ≤ C_*·p^(1/4): inside p^0.26 once p^0.01 ≥ C_*; C4.44: t ≤ p^0.26 itself,
t_i ≤ e^(K/10)p^(1/4) with K = exp(O(n²)) handled by `sufficient`. j > s: the record never needs t_j beyond t_s
in (6)–(8) (B_k with k ≤ s − 1 only), and Lean's value there is p^(1/4), inside the bound anyway. The same
temperature at both depths of (6): `signed_*` hold for every depth i meeting the hypotheses and every j, so
t = t_i at depths i and i − 1. **Sound.**

## (f) The arithmetic [tested exactly; A recomputes]

`count`: explicit sets (b). Count ≤ 10·b^(n+40) ≤ b^(n+46) ≤ p^((A+1)(n+46)): 5376 exact cases (p ∈ {5,7,11,13},
A = 0..9, R ∈ {1, 2, p^A − 1, p^A} prime to p, n ∈ {0,1,2,5,13,39,40,41,100,601,800,1129}, s ∈ {0,1,b/10,b}): all
hold; n = 0 and s = 0, b are not delicate (R^n = 1, R(s+1) ≤ 2b²). R² ≤ p^15 ⇒ R ≤ p^8 at R = ⌊p^7.5⌋ for five p.
`room` at the thresholds, exact rationals: 204000N ≤ log p and 2000ND ≤ 1 + 2 log p/5 (the route via e^x ≥ 1+x),
hence i ≥ 15,228,000 ≥ 160,900 (first row; also ⌊i/100⌋ > 801 so l < m), and 2(n+1)+7 ≤ ⌊i/(100(A+1))⌋ for
A = 0..100; `pays`: B ≤ e^(102i) from |t| ≤ i and 100 ≤ e^100 (coarse, right), L^(2000N) ≤ p^(2000ND) ≤ p^i,
(LB)^(2000N) ≤ p^(2i) ≤ p^(3i); `total`: card × max, the type nonempty (index (true, bin 0 at deadline 0));
`add_errors`: one estimate for both signs. **Sound.** How coarse: in Lean's own route the constant 10000 could
be 5000 (the first step to fail when the constant is lowered is 2000ND ≤ 1 + 2 log p/5, at 5000; 204000N ≤ log p
would allow 204000/D ≤ 4435); the per-test budget itself, at the worst i = ⌈p^(2/5)⌉, |t| = p^0.26, card ≤ p^D,
holds iff log p ≳ 2000N·ln100/3 = 3070.113·N (rigorous bounds for ln 100), up to a term below e^(−0.1 log p).

## (g) Issue 229's kill rules [read]

Both signs (`Bool` factor; one sign only is too small, (b), and drops about half of Σ|Δ|, (i)); both class
families, every bin at every deadline 0..s, b^40 extra; arity free per test; absolute errors summed with no
cancellation (`total` bounds Σ‖·‖); centre and temperature checked ((c), (e)); C4.46's multiplicity budget is
discharged inside (`pays` into `budget`), and no size condition is left in `original`, `growing`,
`signed_original`, `signed_variable` other than `Ready`, `Depth`, |t| (resp. 0 ≤ K ≤ log p/100), 2i ≤ b,
s ≤ b and the l-range; A is a variable in `growing`/`signed_variable`; the remaining asymptotic step is
`sufficient` plus the written choice of M, C. **Sound.**

## (h) The use of pull request 228 [statements read, proofs of 228 not judged]

`replace` uses #228's `timed_gap` at U = ∅ (`notMem_empty`), needs gcd(p, R) = 1, the CRT condition, m ≤ i and
l < m; l < m follows from i ≥ 160,900 (⌊i/100⌋ ≥ 1609 > 801) resp. `large` (2l + 7 ≤ m). `pairedGap` =
`gap p R (i−m) m (m−l) …` = `observed` − `drawn` with k = m − l, j = i − l: (2) for the killed, unnormalised
draw, summed over all slots with t = t_j. My own code (`terms.py`) builds the record's draw (shorter root at depth
j = i − l with ITS OWN inverse R^(−j) mod p^j, weight on 2j letters, each next letter's bin from
P_e + b^L·d ≡ 0 mod R^(L+1), uniform among remaining nonzero letters, square first, killed at count ≥ ⌊p/2⌋) and
finds, on 8 cases, as exact formal sums Σ c_k e^(tk): refreshed law = killed draw (both sides of `identify_draw`
as measures on whole paths), and observed − drawn = my transcription of `term` for every test and sign.
#228's point (d) carries over unchanged: `signed_*` are for the killed draw; O §3.4 states (2) for the draw
continued without killing times the survival indicator. They are equal for every payoff (the two processes agree
letter by letter until the first cap violation; after it the killed path has no mass and the indicator is zero;
a bin can only run out after its cap was exceeded): equal exactly on all 8 cases. A step target B must still
list (one lemma), not a defect here.

## (i) My programs [computed; the rates are vacuous at every reachable size]

`arith.py` (`arith.out`): the index set built explicitly and counted (b); count against p^D (f); centres (c);
`block` = the recursion of C4.37 §2.1 / C4.44 §3.1 (k₀ = A+1, t₀ = (A+1)k₀ + A + 2, n = (A+1)t₀ + A + 10) and
R4's closed form for A = 0..100, block(9) = 1129; the chain at the thresholds (f).
`terms.py` (`terms-a/b/c.out`), exact rationals, every root of the class, every pair of offsets:

| (p, R, r, m, l), a₀ | k | tests (signs ×2) | REC = LEAN | gap = term | nonzero |
|---|---|---|---|---|---|
| (7, 3, 2, 2, 1), 2 | 1 | 45 | 90/90 | 90/90 | 90 |
| (5, 4, 2, 2, 1), 2, n = 2 | 1 | 186 | 372/372 | 372/372 | 372 |
| (5, 4, 2, 2, 2), 3 | 0 (l = m) | 70 | 140/140 | 140/140 | 140 |
| (7, 4, 2, 2, 1), 3 | 1 | 66 | 132/132 | 132/132 | 132 |
| (5, 6, 2, 2, 1), 2 | 1 | 108 | 216/216 | 216/216 | 28 |
| (5, 6, 2, 3, 1), 2 | 2 (0 < k < m) | 108 | 216/216 | 216/216 | 130 |
| (5, 6, 2, 2, 2), 4 | 0 (l = m) | 114 | 228/228 | 228/228 | 228 |
| (5, 3, 1, 2, 1), 2 | 1 | 42 | 84/84 | 84/84 | 0 (no surviving path: degenerate) |

Families per case: every bin at deadlines {0, 1, r, j+1, i, s} (s = i+1; deadlines on both sides of the split
and inside the refreshed block), every ordinary and narrow class (n = 1 or 2) with both centres, six extra tests
of arity 3, 2, 0 with weights k/12, one containing zero. R composite (4, 6) and prime (3); a₀ ∈ {2, 3, 4}.
Σ|term| at t = 0.7 and 2 is 0.199 to 30.1 (these sizes are far below every range: the rate theorems say nothing
there, and their hypotheses fail; untested by computation: `original`, `growing`, `signed_original`,
`signed_variable`, C4.46's `deadline400`/`deadlineA`/`budget`; for them my test is the exact arithmetic of (f)).
**Mutants that fail as they must:** one sign only (Σ|Δ| about half; index set too small); deadlines 1..s (index
set too small by R; the deadline-0 bins have Δ ≠ 0 in 5 of the 7 nondegenerate cases); the centre without w
(differs on 108 pairs, weighted tests with w < 1); λ_j = 1 − j/b (differs on 1,068 of the 1,120 nonzero pairs);
the deadline read as "pair index ≤ due" (differs on 110 pairs); repeated words kept (differs on 62 pairs at n = 2); D without the 46
(fails for n ≤ 40, e.g. A = 0, n = block(0) = 13: count ≥ 2·5^40 > 5^13; for n ≥ 41 the cruder bound still
holds — that mutant is caught only at small n); depth cutoff p^(1/5) (`room` still passes at the threshold, but
|t| ≤ i fails and the budget is violated: log ratio > 4.5·10^6 at log p = 76,140,000).

## (j) The contributed `check.py` [read, not run]

`thresholds()`: repeats Lean's route with i = ⌊2z/5⌋ at log p = z = 10000·N·D for the first row and A = 0..100;
its A = 9 check i ≥ 2,267,000 concerns `rate4000`, not used here (harmless). `counts()`: the closed formula
only (no index set), p ∈ {5,7,11}, a ≤ 3, so never the first row's exponent 8 (Lean proves it). `centers()`:
weighted centre only, b = 10, 0 ≤ u ≤ 1 and the equality with w·λ_i^a when all deadlines ≥ i; the unweighted flag
is never evaluated. No part evaluates `term`, H or any Δ: none is vacuous as arithmetic, none tests the
statement's objects.

## (k) Level and wording

**May state** (given a clean compile with standard axioms): proved in Lean, for p ≥ 5 prime, R prime to p, any
unit class a₀ < p, R^i c ≡ 1 mod p^i, s ≤ b, ⌈p^(2/5)⌉ ≤ i, 2i ≤ b, |t| ≤ p^0.26 and 1 ≤ l ≤ n+1: the sum over
both signs and over ANY assignment of finite subprobability tests with per-coordinate deadlines and either centre
(λ_i^a or w·∏λ_min(i,d_q)) to the 2[R(s+1) + R^n + R^(n+1) + b^40] slots, of the absolute differences between the
cutoff-weighted expectation of exp(σt(H_i − u_i)) on the original roots and on the refreshed path (equivalently,
with #228, the weighted shorter root followed by the killed draw), is at most p^(−i/(1000N)): N = 1, n = 800,
m = ⌊i/100⌋, R² ≤ p^15, log p ≥ 76,140,000; N = A+1, R ≤ p^A, m = ⌊i/(100(A+1))⌋, log p ≥ 10^4(A+1)²(n+46)
(1,175,000,000 at A = 9, n = 1129); t = t_j for any j when 0 ≤ K ≤ log p/100. Hence the summation step of O §3.3
as used in O §6 (6) (the charge 2ε_{i−1}), in C4.37 §2.1 and in C4.44 §3.1 ("absolute error ≤ e_i … to the signed
potential") is in Lean above these explicit thresholds, at the record's exponents; the recorded families fit the
slot type; C4.44's growing regime meets the size conditions by `sufficient` for fixed M, C chosen in writing.

**Remains written:** that the recorded tests are these `Test`s (checked here at definition level); the constants
behind the O-notation (C_n, K ≥ max(1, C_n), C_*, M, C); #228's point (d) (killed draw against draw to the end with
survival indicator); everything after (2): the drift (4), the comparison of draws at adjacent depths, (6) itself,
(7), (8), §6.2, mass §7, C4.44 (3), C4.37's lemma, the chain C4.36–C4.44.

**Must not state:** that (6), (8), the potential bound, mass, any theorem of C4.36, C4.37 or C4.44, the chain,
a pinned statement or conjecture 4 is in Lean or advanced; that the thresholds are effective for the whole
argument or sharp (the step itself needs only about log p ≥ 3070.1·N from C4.46's lemmas); that the bound holds
below them; that `check.py` tests `term`.

**Target B after this:** (1) #228's point (d) as one lemma; (2) the drift (4) and the comparison of the draws at
(i, h) and (i−1, n); (3) (6)–(8) with explicit C, K; (4) §6.2 and mass; (5) C4.44 (3).

## Rule notes

No Lean, lake, cargo or npm anywhere; eventeo not reached; no contributed script run; nothing under /tmp or /dev/shm;
no computation on ivory. Slips of mine: one busy-count read was combined in a call with a copy and a file removal
(a fresh count was then read in a call of its own before the run); two first runs failed on my own bugs (an
over-strict assertion, a Fraction-to-Decimal conversion), their outputs, which contained a traceback with a path,
were overwritten or deleted, and the fixed programs rerun. No run is pending; no detached run was used.
