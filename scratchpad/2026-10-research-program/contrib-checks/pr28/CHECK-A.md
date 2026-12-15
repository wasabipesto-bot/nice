# PR 28 (`long-prefix`), referee A — written 2026-12-15, finished 05:05 UTC (`date -u`)

Contribution read from `~/.cache/nc-steward/pr28/contrib/lumen/long-prefix/` (read-only). Pre-reading notes:
`pr28/A/FIRST.md`. Own scripts and outputs: `pr28/A/check_a.py` (+ `.out`), `pr28/A/mc_prefix.py` (+ `.out`).
Lean on eventeo: `~/research/contrib-check-pr28-a/` (logs `logs-Prefix.out`, `logs-Lines.out`, `logs-RefA.out`).

## Verdicts

- **GREEDY.md (prefix lemma (G)): PROVED AS STATED.** No gap found; no slip that changes a line.
- **PROOF.md (theorem): PROVED AS STATED** (given (G) and C10U Theorem A (d = 2) / Lemma 1.2, which are cited
  in exactly the forms stated there: checked against `C10U/PROOF.md` §0.2 and Lemma 1.2).

## Recordable statements

(G) For fixed alpha in (0, 1/2) and s = s(b) with s/b -> alpha, the number of a < b^s, a = b-1 (mod b^2), whose
lowest s digits of a^2 and of a^3 (zero padded) are 2s distinct labels is at least
b^s exp(b(int_0^{2 alpha} log(1-x) dx - o(1))), every integer base b; o(1) ineffective as written (unspecified
absolute constants; no threshold).

Theorem. theta_* = 1 - (3/5)e^{-3/5} = 0.6707130..., c_* = 2/5 + (3/5)log(3/5) = 0.0935046... For every
theta < theta_*, c > c_*, there is b_0(theta, c) (not evaluated) such that for every b >= b_0 with b mod 5 != 1 and
every residue r mod b-1, at least exp(-cb) of the n in I_b with n = r (mod b-1) have D(n) >= theta b and the
lowest s digits of n^2 and of n^3 2s-distinct, L = floor((b+3)/5), m = L-1, T = ceil(b/sqrt(log b)), s = m - T.
Uniform in r; hence also for every nonempty union of classes. The decimals 0.670713 and 0.093505 are inside the
strict ranges (theta_* = 0.67071302 > 0.670713; c_* = 0.09350463 < 0.093505).

## Step-by-step (what was verified)

GREEDY
- §1 transitions: A = c2 - 2d, B = c3 + 3d; d <-> (A,B) bijection onto 3A + 2B = I; <= 5 d with A = B;
  c2+ = const + 2d + floor((c2-2d)/b), c3+ = const - 6d + floor((c3+3d)/b) (used a^2 = 1 - 2b mod b^2); I+ =
  const - 6d + 3f2 + 2f3 with 3 x 4 floor values and gcd(6,b) <= 6 -> multiplicity <= 72. Re-derived by hand;
  tested exactly on b in {5,...,10,12,18,30}, k = 2..4: 0 failures, observed max multiplicity 3. Lean `carries`
  proves the four congruences (Int floor division).
- B_z: average of chi_z(A)+chi_z(B) over d is [2z=0]chi_z(c2) + [3z=0]chi_z(c3); both cannot hold for z != 0;
  B_z^+ step function with <= 4 pieces, mean zero by translation b/2 (sign flip, wrap gives odd change) or b/3
  (floor +1 or -2 = +1 mod 3). Checked.
- (9): line transform = U^(v+3r)U^(w+2r) - u^2[..]; Parseval gives (2u + 3u^2) eps^2 <= 5 eps^2. Checked; Lean
  `centered` is exactly this scalar step. 14/b label-change bound: 2 labels x 5 pairs + 4/b. Checked. (10) checked.
- §3: atoms <= 2/(beta b); rejection-by-lookahead fraction O(eps^2) via Chebyshev on (9) and the 72 bound
  (needs u_{k+1} >= u_*, true for k <= s <= alpha_* b); (11) via point masses 144/(beta b) and Cauchy-Schwarz;
  (12) numerator u^2 B_z + R_{z,0} + R_{0,z} + O(1/b) over V_k >= beta. Checked.
- §4 (13)-(14): Fejér approximation of the 4-piece step function, coefficients O(1/|l|), L^1 error
  O(log K / K) (also for K near b); the valid-d average of chi_l(A+B) has zero constant-density part, error R_{l,l};
  K = floor(1/x) is F_{k-2}-measurable so conditioning back two steps with (11) gives O(x log(e/x)). Checked.
- §5: the k mod 3 classes are martingale differences w.r.t. F_{k+1}; Hoeffding e^{8t^2}, t = b^{-1/3}/16 gives
  2exp(-b^{1/3}/32) per sum, union over 6b^2 sums. ODE comparison: y' = D y(1 - log y) is solved by the stated y;
  omega increasing on [0,1]; y(1) ~ b^{-e^{-D}/3} = o(1). Path count: sum log N_k = s log b + b J(2 alpha) + o(b)
  (Riemann sum checked), paths injective into a, count >= P(good)/max path probability. Checked.
- No circularity: (14) holds on all histories; the martingale event is independent of eps being small.

PROOF
- §1: b - 5m - 2 = (b+3) mod 5 in {0,1,2,3} iff b mod 5 != 1; combined length 5m+2 + #{thresholds b^{1/3},
  b^{1/2}, b^{2/3} <= n/P}; roots of other lengths excluded (5l-3..5l). Block H tested exactly for b <= 40: exists
  for every b != 1 mod 5 except b = 8, 13 (only large b claimed). Fibres: one class of x mod Q, Y-1 <= |F_a| <= Y+1,
  SY = N; n = a mod S so the low s digits are those of a. g = 5m - 2s - 4T + 2, g/b -> 3/5. Checked.
- (12) gap argument: some consecutive gap >= T/j between the top active level and s; A = h_mu mod b != 0 (or
  A = h in the single-pair case); q A = 0 mod b^{mu-w} forces q >= b^{v-w}/(jR). Checked; > 3Q^3 D_0^{20} for large b.
- (13): fibre pairs <-> differences hSQ over the whole interval in the class, h <= floor(Y); count of large Z_h;
  Theorem A (d = 2: q <= 2^6 delta^-2, ||q gamma|| <= 2^16 delta^-6 M^-2) with delta = D^-2/2 gives q <= D^5,
  ||.|| <= 2^22 D^16/N^2 <= D^17/N^2; pigeonhole; Lemma 1.2 (eta = D^-7, hypotheses eps <= eta/16 and
  H' >= 64 eta^-2 hold) gives q' <= 8D^7 <= D^8, bound 128 D^31/(N^2 Y) <= D^32/(N^2 Y); N^2 Y = b^{3m-s}/Q^3 and
  Q^3 D^32 < b^T forces integrality of q'q 3Q^3 S alpha_3, multiplier <= 3Q^3 D^13, contradiction. Square-only
  case likewise (q' <= D^3, D^7/(NY), NY = b^{2m-s}/Q^2). Lean `shift` confirms the differenced polynomial
  (y^2 coefficient 3hSQ^3 C). Checked.
- §3: Markov (fraction D_0^{-1/2}), b^{O_j(1)} phases including single pairs with b | h, exceptional fraction
  b^{O(1)} b^{-T/(2000(j+1))} = exp(-omega(b)) since T log b / b -> infinity. Fejér tail tau = 1/(2R rho) from
  K_R <= 1/(4R||x||^2); endpoint charge via enlarged arcs (pointwise 1_N <= K*1_G/(1-tau)); telescoping
  |prod f - prod g| <= sum |f - g|; arc coefficients vanish at nonzero multiples of b, so surviving vectors meet §2's
  hypothesis; (16) = b^-k + O_j(b^-j-2). Checked.
- §4: even-j Bonferroni upper bound for absence; error sum_k C(g,k) O(b^-j-2) = O(b^-2); limit
  1 - (3/5) sum_{k<=j} (-3/5)^k/k! increases to theta_* from below for even j (j = 2,4,6,8,10: 0.652, 0.67036,
  0.6707099, 0.67071300, 0.6707130183); mean >= theta + delta and D/b <= 1 give a fraction >= delta of the fibre;
  count >= #a (Y-1) delta vs class size <= bN + 1. Checked.

## Gaps, slips

None that changes the statement. Remarks only: (i) "sufficiently large b" is not effective as written (GREEDY's
absolute constants D, beta-dependences and the o(1) are not evaluated; b_0 also depends on theta through j);
(ii) the proof does not give uniformity on arbitrary low parts (as NOTES.md itself says), only on all but
exp(-omega(b)) of them; (iii) it ignores the top T digits of each power and positions s..s+T-2 (lower bound only).

## Tests (own code; indicative only for an asymptotic statement)

- `A/check_a.out`: transition identities (0 failures); exhaustive prefix counts b <= 16, s <= 4, ratio count/model
  0.33-0.94 (all a) and 1.5-5.2 (class a = b-1 mod b^2); block-H table; constants.
- `A/mc_prefix.out` (60,000 samples each, s = b/5): b = 30, 40, 50: ratio to the independent model 0.77, 0.83,
  0.78 (all a) and 1.45, 1.21, 1.11 (class): consistent with equality of the exponential rate.

## Lean (compiled on eventeo, Lean v4.36.0, Mathlib v4.36.0 via the pr9-11-review links; contributor used another
Mathlib rev)

Scan: only hits are the three `#print axioms` lines; no `sorry`, `axiom` declaration, `native_decide`, `#eval`, IO,
macros etc. `Prefix.lean` exit 0 (05:04:35-05:04:43), `Lines.lean` exit 0 (05:04:47-05:04:51); own `RefA.lean`
exit 0: `carries`, `shift`, `centered` depend on [propext, Classical.choice, Quot.sound].
They state: `carries` — for a = b-1 mod b^2, b^2 | B: the current digits and next-carry residues of (a+dB)^2,
(a+dB)^3 (GREEDY §1); `shift` — the polynomial identity for the differenced phase in y (PROOF §2); `centered` —
the scalar Parseval bound 5t of (9). Auxiliary lemmas only: nothing about the process, (G), (13), (16) or the
theorem is formalised.

## Not checked

C10U Theorem A / Lemma 1.2 proofs themselves (cited from their checked document); the Fejér coefficient bound
for K in (b/2, b) only at the level of the stated argument; no explicit threshold computed. Contributed scripts not
run (rule).

## Rule breaches

None. Nothing left running on ivory or eventeo.
