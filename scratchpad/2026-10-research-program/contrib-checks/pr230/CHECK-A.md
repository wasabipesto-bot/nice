# Check A of pull request 230 (`signed-sums`, claim 229; target B step (2))

Referee A. Lean not compiled by me. The compile agent's report `contrib-checks/compile-2026-12-28d/REPORT.md` did
not exist when these verdicts were written (its folder held only `eventeo/` and `logs/`); no comparison made.
My files: `pr230/A/FIRST.md` (written before the proofs were read), `pr230/A/arith.py` and `arith.out` (exact
arithmetic, run once on the second machine in `~/claude/contrib-check-pr230-a/`, nice 19, exit 0, every assertion
passed). sha256 of the seven modules read: SignedSize 14b8b053…, Slack 4990a786…, Centers e66202b7…, Terms 51d6a264…,
Records 1f6da2c5…, Growth 0457461c…, ViaDraw bedb8094….

## Verdict

**None**: no error, no gap, no counterexample, no hypothesis that nothing satisfies, and no difference between a
named Lean statement and the recorded text it is to replace, on any of the three ranges. Read as statements (not
compiled by me), `original` and `growing` are exactly the bound Σ_{H,σ}|Δ_{H,σ}| ≤ p^(−i/(1000N)) that C4.36 §3.3
(last paragraph), C4.37 §2.1 and C4.44 §3.1 ("for the sum over e^L signed tests") use, for every assignment of tests
to the slots, with the recorded exponent, the recorded family sizes, both recorded centres and the recorded depth
cutoff. Five points for the wording (W1–W5 below), none a defect: the passage from the record's lists to `Test`s and
from O-notation to constants is written; the log p thresholds are far coarser than R4's (asymptotically harmless);
"summation" here is over tests, not O §6.2; `signed_*` inherit pull request 228's reading of `drawn`.

## The named statements in ordinary mathematics (read line by line; hypotheses as in the sources)

- `Slot p R n s` = Bool × [(Fin R × Fin (s+1)) ⊕ Fin R^n ⊕ Fin R^(n+1) ⊕ Fin (pR)^40]. `count`: its cardinality is
  2·(R(s+1) + R^n + R^(n+1) + (pR)^40) (no hypothesis). `slots`: if 5 ≤ p, 0 < R, s ≤ pR, R ≤ p^A then
  card ≤ p^((A+1)(n+46)).
- `Ready p N D` :⟺ 10000·N·D ≤ ln p (reals). `Depth p i` :⟺ exp(2 ln p/5) ≤ i, i.e. i ≥ p^(2/5).
  `room`: D ≥ 46, Ready, Depth ⟹ 204000·N ≤ ln p and 2000·N·D ≤ i (naturals). `pays`: 1 ≤ p, D ≥ 46, Ready, Depth,
  L ≤ p^D, |t| ≤ i ⟹ (L·100^i·e^(2|t|))^(2000N) ≤ (p^i)^3. `total`: J finite nonempty, z : J → ℂ, card J ≤ p^D,
  every ‖z_x‖^(400N) ≤ (100^i e^(2|t_x|))^(400N)/p^i for some |t_x| ≤ i ⟹ (Σ_x ‖z_x‖)^(1000N) ≤ 1/p^i.
- `density b j` = 1 − 2j/b (= λ_j). `density_ok`: 2i ≤ b ⟹ λ_i ∈ [0,1]; `ordinary`: |λ_i^n| ≤ 1; `centered`:
  2i ≤ b, 0 ≤ w ≤ 1 ⟹ |w·∏_q λ_min(i, d_q)| ≤ 1 for any deadlines. `temperature p b s j K` = p^(1/4)·(1+K/b)^(s∸j)
  (natural subtraction). `control`: Depth, 1 ≤ p, |t| ≤ p^(26/100) ⟹ |t| ≤ i. `schedule_ok`: 0 < b, s ≤ b,
  0 ≤ K ≤ (ln p)/100 ⟹ |t_j| ≤ p^(26/100) for EVERY natural j.
- `Test p R`: arity a; a finite number of atoms; weights w ≥ 0 with Σw ≤ 1; for each atom an a-tuple of digits in
  [0, pR); one deadline per coordinate, shared by all atoms; a Boolean flag. `center i z` = (Σw)·∏_q λ_min(i, d_q)
  if the flag is set, λ_i^a otherwise. `center_ok`: 2i ≤ pR ⟹ |center| ≤ 1. `sign t v` = ±t. `Tests` = a `Test`
  for each UNSIGNED index (both signs share it). `term i m l c a₀ t Z x` = C4.46's `timed p R (i−m) m l c a₀ ∅ univ
  w tuple (due) (σt) (center i z)`: the expectation over the p^(i−1) roots y = a₀ + p·h < p^i of
  K_∅(lower, upper)·exp(σt(H − u)) minus the same with the two m-digit top words refreshed independently in their
  top l digits (classes mod R^l), where K_∅ is the cutoff weight of O §2 and H = Σ_atoms w·1[every coordinate is
  nonzero and absent from the pairs with index < d_q] (`respects` on both strings, upper pair index r + ⌊j/2⌋).
  `add_errors`: 5 ≤ p, s ≤ pR, R ≤ p^A, Depth, Ready p N ((A+1)(n+46)), |t| ≤ p^(26/100), per-slot bound
  ‖term‖^(400N) ≤ (100^i e^(2|t|))^(400N)/p^i ⟹ (Σ_slots ‖term‖)^(1000N) ≤ 1/p^i.
- `block A` = (A+1)((A+1)^2 + A + 2) + A + 10; `atNine`: block 9 = 1129. `large`: Depth, Ready p (A+1) ((A+1)(n+46)),
  l ≤ n+1 ⟹ 2l+7 ≤ ⌊i/(100(A+1))⌋.
- **`original`**: p prime, p ≥ 5, a₀ prime to p, a₀ < p, p prime to R, R² ≤ p^15, s ≤ pR, 2i ≤ pR, i ≥ p^(2/5),
  ln p ≥ 76,140,000, 1 ≤ l ≤ 801, R^i c ≡ 1 mod p^i, |t| ≤ p^(26/100), any Z : Tests p R 800 s ⟹
  (Σ_slots |term i ⌊i/100⌋ l …|)^1000 ≤ p^(−i).
- **`growing`**: the same with R ≤ p^A (A any natural), n any natural, ln p ≥ 10000(A+1)^2(n+46), 1 ≤ l ≤ n+1,
  m = ⌊i/(100(A+1))⌋ ⟹ (Σ_slots |term|)^(1000(A+1)) ≤ p^(−i).
- **`sufficient`**: C ≥ 0, ln p > 0, X := ln ln p > 0, (A+1)^10 ≤ M·X, (640100 + 4096C)^5·M^3 ≤ X²,
  K ≤ exp(C·(block A)²) ⟹ Ready p (A+1) ((A+1)(block A + 46)) and K ≤ (ln p)/100. (`sixth`, `block_size` as
  their notes say.)
- `pairedGap` = 228's `gap p R (i−m) m (m−l) c a₀ (exponentialTest ∅ … (σt) (center i z))` (observed − drawn).
  **`replace`**: p prime to R, CRT, m ≤ i, l < m ⟹ pairedGap = term (slot by slot, from 228's `timed_gap` at U = ∅).
  **`signed_original`** / **`signed_variable`**: the hypotheses of `original` / `growing` (n = block A in the second)
  with t replaced by t_j = `temperature p (pR) s j K`, any j, 0 ≤ K ≤ (ln p)/100 ⟹ the same bound for Σ|pairedGap|.

Scan of the seven modules (brief rule 5): no `#eval`, `run_cmd`, `IO`, `unsafe`, `initialize`, `implemented_by`,
`extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom`, `opaque`; kernel `decide` (not
`native_decide`) only on closed natural-number facts (10 ≤ 5^6, block 9 = 1129, 15 ≤ 8·2, 2 ≠ 0, 46 ≤ 7614,
160900 ≤ 15,228,000, 2 ≤ 3, 5 ≤ 6, 5 ≠ 0).

## (a) The statement audit: is the sum the one the record needs? — sound [re-derived]

O (6) applies (2) to V_i(t) = Σ_{H,σ} exp(σt δ_{H,i}) at (i, h) and (i−1, n) and charges 2ε_{i−1}; O §3.3 asks
the error "even summed over polynomially many choices" to be ≤ ε_i = p^(−i/1000); C4.37 §2.1 gives ε_i =
p^(−i/(1000(A+1))) at A = 9; C4.44 §3.1: absolute error ≤ e_i = p^(−i/(1000(A+1))) "to mass and to the signed
potential" for the sum over e^L signed tests. Since |ν_i V − (redrawn)V| ≤ Σ_{H,σ}|Δ_{H,σ}|, what is needed is
Σ|Δ| ≤ ε_i at each depth used. Lean gives (Σ|Δ|)^(1000N) ≤ p^(−i) with Σ|Δ| ≥ 0, i.e. Σ|Δ| ≤ p^(−i/(1000N)):
the record's exponent, N = 1 (O), N = 10 (C4.37 at A = 9), N = A+1 (C4.44). The two measures: left, the uniform root
mod p^i in the class a₀ (p^(i−1) roots), the cutoff weight K_∅ on all i pairs, the two CRT words (C4.45/C4.46's
objects, audited there and not re-audited by me); right, the same with the two top words refreshed independently
(Draw = product of two Fin p^l). The payoff of slot (σ, H) is exp(σt(H_i − u_i)) with u_i the slot's centre at the
SAME depth i (`center i z`), so at (i−1, n) the theorem applied with i−1 gives the centre λ_(i−1): as (6) needs.
The 2ε_{i−1} of (6) is ε_i + ε_{i−1} ≤ 2ε_{i−1} from two applications (one written line). With 228 (`signed_*`),
the right side is 228's `drawn`, the killed draw from the root at depth j = i − l (point (h)).
The Lean H is the record's: a coordinate counts iff it is nonzero and absent from pairs 0..min(i, d_q)−1 of the
path, i.e. lies in S_min(i, d_q) (C4.44's notation, "S_0 omits zero"); with d_q ≥ i, in O's S_i.

## (b) The family — sound [counted myself from the record; definitions read]

(i) Counts. O §4: R bins, R^n ordinary classes, R^(n+1) narrow classes, N_* = 2|H| ≤ 2(R + R^n + R^(n+1)) ≤ card
(n = 800). C4.37 §2.1: "precisely O§4's bin, ordinary and narrow classes at this n", n = 1129 = block 9. C4.44 §3,
§3.1 (and R4's B2): Q(s+1) bins-with-deadline + Q^n + Q^(n+1) classes + at most b^40 additional tests: exactly the
four summands of `Slot`; each with both signs. Unused slots are filled with any test (their |Δ| ≥ 0 only enlarge
the sum). (ii) Each recorded test is a `Test`: a bin = arity 1, p atoms of weight 1/p (letter 0 of
bin 0 is an atom that never counts, as in O where S excludes zero); a class test = arity n, one atom per word of
the class with its probability, internal repeats given weight 0 ("discarded without renormalising"; then
H_i = Σ over repeat-free words of prob·1[all letters in S], which is O §3.3's "probability that the tuple has
distinct letters all in S" and C4.44's H_i); deadlines all s; C4.44's additional tests: any subprobability on
tuples of length ≤ 3, one deadline per coordinate (shared by atoms, as C4.44's notation defines a test); tuples
containing zero: atoms that never count (C4.44: "a tuple containing zero is always rejected"); the number of
atoms is any natural (p^n atoms for a class test: allowed). O's δ_{H,i} = H − λ_i^(a_H) is the unweighted centre;
C4.44's u_i = w∏λ_min(i, j_q) the weighted one. The mass ν_i(1) is also a slot if wanted (zero atoms, flag set:
H = u = 0, payoff 1; the notes say so), or a separate application; C4.44 uses it separately anyway.
**W1 (wording):** that the recorded lists are such assignments is a written specialisation (by inspection, above),
not a Lean statement; the Lean content is the universal bound plus `count`.

## (c) The centres, |u| ≤ 1 and 2i ≤ b — sound [re-derived; 19,656 exact grid cases in `arith.out`]

Both conventions are those of the record (λ_j = 1 − 2j/b, the weight w = Σ atoms' weights, min(i, d_q)). Empty
tuple: λ^0 = 1, weighted w; deadline zero: λ_0 = 1; w = 0: centre 0: all in [0,1] when 2i ≤ b (2·min(i,d) ≤ 2i).
2i ≤ b is needed (λ_6 < 0 at b = 10) and is met wherever the record uses (2): O and C4.37 (C4-AP's s = ⌊L/2⌋,
L = ⌊(b+3)/5⌋, so 2i ≤ 2s ≤ (b+3)/5 ≤ b) and C4.44 (s = b/10); the record never uses (2) beyond depth s. The
hypothesis s ≤ pR (count, schedule) holds there too.

## (d) Thresholds — sound, coarse [recomputed exactly]

10000·1·9·(800+46) = 76,140,000 and 10000·10·10·(1129+46) = 1,175,000,000: confirmed. Depth: for integer i,
exp(2 ln p/5) ≤ i ⟺ i ≥ ⌈p^(2/5)⌉ = d = d₀ (the record's lower depth in O, C4.37, C4.44): the same range, first depth
included; (6) at i = d+1 uses depth i−1 = d, admitted. Lengths: (6) uses l = n+1 at depth i (m = ⌊i/100⌋) and l = n
at depth i−1 (m = ⌊(i−1)/100⌋): both in 1 ≤ l ≤ n+1, and the theorems hold for every i, so both depths are covered
(checked in `arith.py` §9). From Ready and Depth: i ≥ 1 + 2·ln p/5 ≥ 1 + 4000·N·D, so i ≥ 30,456,001 (row 1) and
≥ 470,000,001 (A = 9), far above C4.45's 160,900 and 2,267,000; 2l+7 ≤ m with m ≥ 304,560 resp. 470,000.
Ranges: `original` is R² ≤ p^15 (R1's range, O's p^6 ≤ R ≤ p^7 inside), n = 800; C4.37 at A = 9 is `growing` at
A = 9, R ≤ p^9, n = 1129, l ≤ 1130, N = 10 (R2's constants; `original` does not and should not cover it).
C4.44: `growing`/`signed_variable` with n = block A. **What "large" means now:** ln p ≥ 76,140,000 (O),
ln p ≥ 1.175·10^9 (C4.37), ln p ≥ 10^4(A+1)^2(block A + 46) ≤ 640000(A+1)^5 (C4.44; 414,080,000 at A = 7), plus
|t| ≤ p^.26 and K ≤ ln p/100. **W2:** this is 128 to 2.3·10^8 times R4's 4621(A+1) for A = 0..100 (`arith.out`):
coarse but harmless, since every recorded statement is for p sufficiently large (no recorded threshold is
effective; R1's is about exp(0.4·e^1800)). `sufficient` line by line [re-derived]: `sixth` ((PY^6)^5 = P^5(Y^10)^3
≤ P^5M^3X^3 ≤ X^5); `block_size` (block A + 46 = Y^3 + Y^2 + 2Y + 55 ≤ 64Y^3, slack 5 at A = 0; block = C4.44's n
for A = 0..100); 10000Y·Y(n+46) ≤ 640000Y^5 ≤ 640000Y^6 ≤ X ≤ ln p − 1; block² ≤ 4096Y^6 so C·block² + 100 ≤
(4096C + 100)Y^6 ≤ X, hence 100K ≤ e^100·e^(C block²) ≤ e^X = ln p. Its hypotheses are what C4.44 (1) and §3.3
give: A ≤ c·X^(1/10) gives Y^10 ≤ (c+1)^10·X for X ≥ 1 (M = (c+1)^10); K = max(1, C_n) with C_n = exp(O(n)) ≤
exp(C n²) (n ≥ 13); then the middle inequality holds for all large X. At C = 0, M = 1 it already needs
ln ln p ≥ 327,808,015,000,391: `sufficient` is one sufficient condition, Ready itself is the hypothesis.

## (e) The temperature — sound [re-derived; 812 exact cases]

`temperature` = O §6.1's t_j = p^(1/4)(1+q)^(s−j), q = K/b. `schedule_ok` gives t_j ≤ p^(1/4)e^(K(s∸j)/b) ≤
p^(1/4)e^K ≤ p^(26/100) for 0 ≤ K ≤ ln p/100 and s ≤ b, for every j: O's p^(1/4) ≤ t_i ≤ e^K p^(1/4) (i ≤ s) and
C4.44's t ≤ p^.26. The natural subtraction only matters for j > s, which O never uses ((8) needs t up to t_s);
there it gives p^(1/4), still within the bound. O's (6) for 0 < t ≤ C_*p^(1/4), C_* fixed: inside |t| ≤ p^.26 once
C_* ≤ p^(1/100); K fixed (O, C4.37) or exp(O(n²)) (C4.44) is ≤ ln p/100 for large p (W3: one written line each).
The t-hypothesis does not depend on the depth, so one temperature serves both applications of (6) (as the notes
say); `original`/`growing` also allow t < 0 and both signs share t, as V_i requires.

## (f) The arithmetic of the proof — sound [every link re-derived; grid of 1,424 cases]

`count`: product/sum cardinalities. R ≤ p^8 from R² ≤ p^15 ≤ (p^8)^2 (checked at the largest admissible R).
b = pR ≤ p^(A+1). R(s+1) ≤ b·2b = 2b² ≤ 2b^(n+40) (s+1 ≤ 2b as s ≤ b, b ≥ 5); R^n, R^(n+1), b^40 ≤ b^(n+40); so
card ≤ 2(2+1+1+1)b^(n+40) = 10b^(n+40) ≤ 5^6·b^(n+40) ≤ b^(n+46) ≤ p^((A+1)(n+46)); n = 0 and s = 0 are not
delicate (every exponent bound is n + c ≤ n + 40 with c ∈ {0, 1, 2, 40}). `room`: 10000ND ≥ 460000N ≥ 204000N;
i ≥ exp(2 ln p/5) ≥ 1 + 2 ln p/5 ≥ 4000ND ≥ 2000ND. Row 1: 2000·7614 = 15,228,000 ≥ 160,900. `large`:
(2l+7)·100(A+1) ≤ (2n+9)·100(A+1) ≤ 20(A+1)(n+46)·100(A+1) = 2000(A+1)·(A+1)(n+46) ≤ i. `control`:
p^.26 ≤ p^.4 ≤ i. `pays`: L^(2000N) ≤ p^(2000ND) ≤ p^i; 100^i e^(2|t|) ≤ e^(100i+2|t|) ≤ e^(102i) (100 ≤ e^100 is
true, coarse: ln 100 = 4.61); e^(102i·2000N) = e^(204000N·i) ≤ p^i by 204000N ≤ ln p; product ≤ p^(2i) ≤ p^(3i).
`budget` (C4.46): ((L|Δ|)^(400N))^5 ≤ (LB)^(2000N)p^(−5i) ≤ p^(−2i), square root. `total`: Σ ≤ card·max, the
maximiser's own t, Slot nonempty (R ≥ 1). `add_errors`: |σt| = |t| for both signs; one size estimate (card
includes both signs, even at t = 0).

## (g) Issue 229's kill rules — all met [read]

Both signs (Bool in `Slot`), both class families (R^n, R^(n+1)), every bin at every deadline 0..s, the b^40 extra
tests; per-slot arity and atom count; the absolute error |·| retained per slot and per depth; centre (`center_ok`)
and temperature (`control`, `schedule_ok`) restrictions proved; C4.46's `budget` is discharged inside (`pays`):
the only size hypotheses of `original`, `growing`, `signed_original`, `signed_variable` are Ready, Depth, the range
of R, 1 ≤ l ≤ n+1 (801), 2i ≤ pR, s ≤ pR, and |t| ≤ p^.26 (resp. 0 ≤ K ≤ ln p/100); A is a variable in `growing`;
the remaining asymptotic step (O-notation to M, C, K) is spelled out in the notes and above (W3).

## (h) The use of pull request 228 — sound as a use [statements read; 228's proofs not judged]

`replace` uses exactly `timed_gap` with U = ∅ (`notMem_empty`), its k = m − l, its hypothesis 1 ≤ r + (m−l) from
(i−m)+(m−l) = i−l ≥ 1. l < m: row 1, l ≤ 801 < 1609 ≤ ⌊i/100⌋ (i ≥ 160,900); growing, 2l+7 ≤ m. So `signed_*` are
the summed form of (2) at one depth for 228's `drawn` (the root at depth j, its weight on 2j letters, then the killed
draw of l pairs, the payoff evaluated on the whole path including the kept k pairs: C4.44's "including any given
earlier prefix"); that `drawn` is the record's main term ν_j E_draw[…] is 228's point (a), for its referees.
228's point (d) carries over unchanged: Lean has the killed, unnormalised form. My two-line reading: when every
bin keeps a letter (l ≤ h, at least p−1−⌊p/2⌋−2h > 0 letters), each surviving path has the same probability
∏1/(m_c − k_c) in the killed recursion and in the draw continued without killing, and killed paths carry 0 in
both, so E_killed[F] = E_continued[1_survive·F] for every payoff F: a remark, not a step. The continued law WITHOUT
the indicator (used in the positive term of (6) and in the drift (4), R4 (c)/(d)) is not in Lean and stays written.

## (i) B's programs — not mine (referee B's task).

## (j) The contributed `check.py` (read, not run)

Three parts, all arithmetic, none touching `term`, the family or the rates. `thresholds`: at ln p = 10000ND with
i = ⌊2·ln p/5⌋ (only e^x ≥ x) checks 204000N ≤ ln p, 2000ND ≤ i, ⌊i/(100N)⌋ ≥ 2(n+1)+7 (N = A+1 is the right divisor
in both rows), i ≥ 160,900 (row 1) and i ≥ 2,267,000 at A = 9 (C4.45's `rate4000` cutoff, not used by `growing`:
harmless); not vacuous. `counts`: only the end of the chain, card ≤ p^((a+1)(n+46)), on R ∈ {1, p^a − 1, p^a}:
not vacuous but extremely slack (no intermediate link). `centers`: b = 10, i ≤ 5, 26,352 cases of the WEIGHTED
centre in [0,1] and its equality with w·λ_i^a when all deadlines ≥ i; the unweighted centre and the role of
2i ≤ b are not exercised. The 26,352 count matches 6·(1+11+121+1331)·3.

## (k) Level and wording

**The record may state** (given a clean compile, standard axioms): in Lean, for p ≥ 5 prime, R ≥ 1 prime to p,
b = pR, any unit class a₀ < p of the root (a₀ = 2 included), s ≤ b, every depth i with ⌈p^(2/5)⌉ ≤ i and 2i ≤ b,
and every assignment of a test (any arity, any finite support with weights of total ≤ 1, a deadline per coordinate,
either centre λ_i^a or w∏λ_min(i,d_q)) to each of the R(s+1) + R^n + R^(n+1) + b^40 indices, the sum over all indices
and both signs of the absolute differences between the weighted expectation of exp(±t(H_i − u_i)) on the original
roots and on the two independently refreshed words is at most p^(−i/(1000N)), when |t| ≤ p^(26/100) and either
(N = 1, R² ≤ p^15, n = 800, m = ⌊i/100⌋, 1 ≤ l ≤ 801, ln p ≥ 76,140,000) or (N = A+1, R ≤ p^A, any n,
m = ⌊i/(100(A+1))⌋, 1 ≤ l ≤ n+1, ln p ≥ 10^4(A+1)^2(n+46)); with pull request 228, the same for observed minus 228's
killed draw at the temperatures t_j = p^(1/4)(1+K/b)^(s∸j), 0 ≤ K ≤ ln p/100. Hence: the summation over tests and
signs in C4.36 §3.3 (its last paragraph, the error ε_i of (2) for the potential), the same at C4.37 §2.1 at A = 9
(n = 1129, ε_i = p^(−i/10000)), and the "sum over e^L signed tests" of C4.44 §3.1 with e_i =
p^(−i/(1000(A+1))), are in Lean at the record's family sizes, depths, lengths and temperatures, above thresholds
on ln p that the record's "p sufficiently large" meets (for C4.44 via `sufficient` and one written passage from
A = O((ln ln p)^(1/10)), K ≤ exp(O(n²)) to fixed M, C); together with 228 (if its audit holds), the error term of
(2) as used in (6) is formal at each single depth.
**Written, still:** that each recorded list is such an assignment (W1, checked here by inspection); the passage
from O-notation to M, C, K and the choice of K ≥ C_n (W3); 2ε_{i−1} as the sum of two applications; the identity
of 228's killed draw with the survival-indicator form (228 (d)); everything in (6) except its error term.
**Must not state:** that O §6.2's summation (the delayed recurrence, `delayed`), (6) itself, (7), (8), the drift
(4), the comparison of draws at adjacent depths, O §7 (mass), C4.44 §3.2–§3.3's potential argument, any effective
threshold, conjecture 4, or "(2) is proved in Lean" beyond one depth and 228's form (W4: "summation" in this pull
request means over tests and signs, not O §6.2); nor that the log p thresholds are the record's (W2: coarser by
factors 10^2 to 10^8 than R4's 4621(A+1)); nor that `signed_*` are more than the conjunction with 228 (W5).
**Target B after this:** the identification of 228 audited; then (6) at one step (the draw continued past the cap,
the coupling of the (i, h) and (i−1, n) draws, the drift (4) with §4's atom bounds), then (7)–(8) and the delayed
sum (Budget.lean's `delayed` exists), then mass (O §7) and the final count.

## Re-derived by me / only read

Re-derived (exact arithmetic or by hand): every constant and inequality of `count`, `slots`, `room`, `pays`,
`budget`, `total`, `add_errors`, `large`, `control`, `schedule_ok`, `centered`, `center_ok`, `block`, `atNine`,
`block_size`, `sixth`, `sufficient`; the family counts from O §4, C4.37 §2.1, C4.44 §3 and R4 B2; the depth,
length, centre and temperature comparisons with O, C4.37, C4.44. Only read: the definitions `timed`, `respects`,
`tilt`, `paired`, `words`, `low`, `step` of C4.45/C4.46 (cited from their audits: same objects, same hypotheses
as used here), 228's `observed`, `drawn`, `gap`, `timed_gap`, `exponentialTest`, `statistic` (statements only).
Not checked: any proof term's acceptance by Lean (not compiled by me); 228's proofs; B's points.

## Rule notes of my own

Lean not compiled by me; eventeo not reached; no contributed script run; nothing written under /tmp or /dev/shm;
no Python on ivory. One computing process on the second machine (busy count 0 read before, in its own call), nice
19, under 300 s, in `~/claude/contrib-check-pr230-a/` only; outputs copied here. My script attempted an in-script
address-space limit (`resource.setrlimit`), which the OS refused (printed, not fatal); the script's size bound is by
construction (largest integer below 2^1000). A directory listing of `contrib-checks/pr230/` showed that `B/`
exists; nothing of B was opened. No action was declined by the harness.

Report written by referee A; time of this line: 2026-12-29 00:05 UTC.
