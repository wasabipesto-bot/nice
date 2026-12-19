# PR 92 (`contrib/lumen/unit-list/`, issue 91): check by referee A

Working copy at `973a8c0`. Files read in full: `PROOF.md`, `NOTES.md`, `Spacing.lean`, `check.py`, `phase.py`,
`fourier.py`, `test.py`, `reproduce.sh`; cited texts read at the steps used: `two-lifts/PROOF.md` (TL) §§1–3,
`spaced-lifts/PROOF.md` (13), `PUSH24/XII15/PROOF.md` Lemmas A–D. No contributed program was run or copied.
My files: `contrib-checks/pr92/A/` (`FIRST.md`, `ledger.py`, `rowdp.c`, `testdp.py`, run outputs `*.out`).

## Verdict

**PROVED AS STATED.** Every step of §§1–7 checks; my own interval recomputation of the whole ledger reproduces
every table of the text (same caps, same D sequence, same pair counts, same resultant bounds, 865 phase cases) with
every decisive inequality holding with the safe endpoint. Worst ratio of §6: **[0.975012, 0.975013]**
(line (1,6), r = 1, u₀ = 0), claimed upper bound .975107.

## Recordable statement

For every m = b − 1 ≥ 16,000,000 (no condition on the factors of m) and every unit x (1 ≤ x < m, gcd(x, m) = 1)
with J(x) ≥ ⌈m/10⌉ or K(x) ≥ ⌈m/10⌉, with t₀ = m‖x³/m‖ and H_Z = m/gcd(m, x − Z):
if t₀ ≤ 20, then t₀ ∈ {1, 8}, x³ ≡ Z³ (mod m) for Z = ±t₀^{1/3}, and H_Z ≤ 231 (|Z| = 1), H_Z ≤ 159 (|Z| = 2),
with gcd(H_Z, 10) = 1; if t₀ ≥ 21, then x² ≡ ±N (mod m) for some 1 ≤ N ≤ 5, or H_Z ≤ 100 for some Z = ±1, or
H_Z ≤ 64 for some Z = ±2. (A necessary condition only; written proof with a computed ledger, not in Lean.)

Remark for planning (not part of the verdict): the thresholds 100 and 64 are not the true caps of the argument.
Rerunning §6 with the threshold lowered (my `LIMSCAN`), every phase ratio stays below one down to **36** for
Z = ±1 (worst ratio .997980 at 36, 1.2696 at 35) and **15** for Z = ±2 (.945999 at 15, 1.0278 at 14). So the same
ledger proves the t₀ ≥ 21 branch with caps 36 and 15; the margin at 36 is thin (two parts in a thousand), so
"≤ 40 and ≤ 16" would be the comfortable form. This matters for PR 94, whose certificate runs to 100 and 64. The
caps 231 and 159 are the true caps of the §4 argument at M (both ends of my intervals give 231 and 159).

## The steps

**§1 (setup).** (1) is TL (1) with w + h = .099999 < .1 − 5/M (= .0999996875) ≤ .1 − 5/m, inside the arc of
XII15 Lemma B(d); B(z) > 0 forces z ∈ (1/M, 1 − 1/M) and 1/M > 1/b since b > M. Weights x_j, Y_i, Y = 1/(2π²a²),
ΣY_i = 1, Y_i ≤ Y/i² (|sin 2πai| = |sin(2πi/M)| ≤ πi(1 − 2a)): as in TL §1, no threshold used. Cost of a
character of denominator s′: XII15 Lemma C gives √s′/T ≤ √m/T ≤ S for s′ ≥ T (√m/(m/20 − 3) decreasing,
T ≥ m/20 − 3, equality T = T₀ = 799,997 at m = M) and 1/√s′ + s′^{3/2}/(4T²) < 1/√s′ + 1/(4√T₀) for s′ < T; so the
cost is ≤ S + [α + b₀ − S]₊, which is what the baseline-plus-excess bookkeeping pays. Axes: r(l,0) = m/gcd(m,l)
(x unit), 18/4000 + b₀ = .0047795 ≤ S = .0050000; the two axis tails by Σ_{j>324} j^{−3/2} ≤ 2/18: the displayed
[4Yw + 4Y₀/(π²h)]/(18√M) is right. Line selection by XII15 Lemma D(iii) (d = 1 for a unit; an axis is never small,
so l ≠ 0 ≠ n). (2) and (3) are Lemma D(i), (iv). (4): line multiples have denominator r/gcd(k, r); the baseline
covers b₀ there. Correct.

**§2 (item 1).** In row i the denominators satisfy m | r(i,j)(ix² + j), a translated row with shift u = ix².
α(i,j) > t means r(i,j)·t² < 1. Pair: m | r₁r₂(q − p) gives q − p > Mt⁴; triple: m² | r₁r₂r₃(q−p)(z−q)(z−p) and
(q−p)(z−q) ≤ (z−p)²/4 give (z−p)³ > 4M²t⁶. `two_gap`/`three_gap` state exactly this (divisibilities m | a(u+x),
heights t/s with a·t² < s², strict conclusions, M ≤ m; `three_gap` needs 0 < M). What is maximised per row and
height: Σ x_j over a set of |j| ∈ [jmin, J] (both signs) with consecutive gaps ≥ d = ⌊Mt⁴⌋ + 1 and spans of three
consecutive ≥ e = least integer with e³ > 4M²t⁶; any set {j : α(i,j) > t} in the row is such a set, after the
filters i² + j² > Mt⁴ (from (3)), D(|i| + |j|) > Mt² (from (2), D ≥ r·max(L,N), |lj − in| ≤ max(L,N)(|i|+|j|)),
and in §4 B²|i|³ + |j|³ > Mt²; each filter is monotone in |i| and |j|, so the survivors are a suffix in |j|. The
excess is Σ x_jY_i∫_{S−b₀}^∞ 1[α > t]dt; on [t_k, t_{k+1}) the set at t is inside the set at t_k (left endpoint).
The terminal cutoff Mt⁴ ≥ I² + J² is the right one: beyond it no box term has α > t, by (3) and i² + j² ≤ I² + J²
(the old loop stopping at √ of that would have dropped a range of heights). Outside the box nothing is integrated:
those terms are §3's. My DP (`rowdp.c`, own) agrees with exhaustive subsets on 11,340 cases (`testdp.py`).

**§3.** Blocks of 64 in |j| > J for every i ≠ 0, one block of diameter 2J for |i| > I: after two leaders per block
the triple bound gives α ≤ (B³/(4M²))^{1/6}, leaders cost ≤ A(√|i| + √|j|)·x_j; the sums over i give K and v
(and 4Y/√I, 2Y/I for |i| > I); envelope tails beyond 4096 by first term plus integral. `determinant(D)`: off-line
r(i,j) ≥ M/(D(|i|+|j|)), factor 4 for signs, the two tails as written. All correct.

**§4 (item 3).** (6): ix² ≡ −j mod m/r(i,j), cube, X² ≡ t₀². A zero of i³t₀² + j³ forces t₀ = c³ and j = −c²i, so
only the line (1, −c²) and only for t₀ ∈ {1, 8}. The surcharge: when the selected line is not (1, −c²), the
excluded points of that line (both signs of k, i = ±k) are off the selected line, so (3) applies to them:
α ≤ A√k(1 + c⁴)^{1/4}, weight x_{kc²}Y/k², which is the displayed series; my values .000979 (c = 1), .000990
(c = 2) < .001. When the selected line is (1, −c²) the zero line is the line of (4) and needs nothing. The line
(1, +c²) has no zero. "Both ends": nothing in §4 depends on ε. Then (l, n) = (1, −c²), r = H_Z (both
divisibilities checked), r | x² + Zx + Z² (prime by prime: p | r forces v_p(x − Z) < v_p(m)), gcd(r, 10) = 1
(for p = 5 cubing is a bijection mod 5; for p = 2, Z = ±2 makes x² + Zx + Z² odd, Z = ±1 as written). Sufficient.

**§5.** Origin for t₀ ≥ 21: ξ = ±1 linear phase with ‖X/m‖ ≥ 21/m, Fejér ≤ (m/(42T))² ≤ (M/(42T₀))²; ξ = ±2 by
the area difference 1/M (B̂ at half-width 1/2 vanishes at 2); |ξ| ≥ 3 by H ≤ 1/(π²at²) and ∫₂^∞t⁻⁴. Correct.
Iteration valid (each pass uses only caps already proved, same line). r = 1, L = 1, N ≤ 5 gives x² ≡ −n.

**§6–§7 (item 4).** (8)–(10) are TL's, threshold-free; (9) holds for every integer y, including k = 0, d = 1.
Zeros only on (1,1), (1,4), (1,9) with n < 0. Coherence: two signs with H ≤ 1500 would give
m | 2cH_cH_{−c} ≤ 4·1500² = 9·10⁶ < M (the text's 6·1500² is a harmless overestimate); exceptional terms need
H_Z | h = lcm(r,|y|), H_Z = rq with q | h/r, rq > 100 (resp. 64) by the assumed failure of the sharper
alternative, rq ≤ 1500; the max over q of the summed increases covers the true H_Z. Hat products: H_a vs H_{1/2}
differ by ≤ 1/M, shift kL/m moves H_{1/2} by ≤ (2πa²/3)kL/m < .53kL/M, and |H| ≤ 1/2 gives exactly
(1 + .53kL)/M with no product term. Tails k > 24 and |j| > 80 as written (80 − 24L − 1 ≥ 31). D menu covers every
r·max(L,N) ≤ 60. Exhaustiveness: t₀ ≤ 20 → §4; t₀ ≥ 21 → §5 caps; r = 1, L = 1, N ≤ 5 → (1); otherwise either the
sharper (2) holds or §6 contradicts (1). Complete.

**Item 5 (cited ingredients at M).** XII15 Lemmas A, B (E ≥ 8), C, D: no threshold. TL (1)–(3), (8)–(10) and the
§3 summation: only m ≥ M through 1/M < 1/b, m/T ≤ M/T₀, kL/m ≤ kL/M; nothing uses 10⁹ (TL §4, which used #84,
is not used here). Spaced-lifts (13) is Lemma C. Valid at 16,000,000.

## The ledger in interval arithmetic (item 2)

`ledger.py`: own code from the text; rationals with outward rounding to 2⁻²⁰⁰, π by Machin brackets
(width < 10⁻⁵⁰), |sin πp/q| by alternating Taylor partial sums with directed rounding, roots by integer roots,
row maxima by an exact integer DP on outward-rounded weights (2⁻⁵⁰), sums in the determinant and phase loops in
fixed point (2⁻⁶⁰, 2⁻⁶⁴) rounded outward. Each quantity is the interval of the expression the text writes
(the width is rounding only; all widths are below 10⁻⁶). The heights, mesh 10⁻¹² and step 1.03 are the text's.
Values in millionths, truncated (mine, claimed); the decisions themselves use the exact interval endpoints:

- C = baseline + axes: 6601 (≤ 6603); tails 842 (≤ 845); origins 11666 and 15937 (= claimed).
- §4: B = 1: W 2163 (2166), μ 2901 (2898), resultant bound 33,858 (=); B = 8: W 2787 (2790), μ 2277 (2274),
  101,400 (=); B = 20: W 3396 (3400), μ 1667 (1665), 360,900 (=); all < M. Cube caps 231, 159 (=).
- §5 passes: W 5644/3393/2194/1746/1573, μ 3691/5942/7141/7588/7761, D 288/108/72/60/60, pairs 18/14/12/12/12
  (claimed W 5648/3396/2198/1750/1577, μ 3688/…/7759, same D and pairs); final caps identical to the text.
- §6, worst ratio per line (cases; worst r, u₀): (1,1) .890172 (395; 34,15), (1,2) .672395 (211; 26,9 — the text
  names 26,1 at .673437: a near tie moved by rounding), (1,3) .593295 (127; 20,9), (1,4) .902177 (63; 11,6),
  (1,5) .523853 (31; 10,7), (1,6) .975012 (18; 1,0), (1,7) .899554, (1,8) .817100, (1,9) .831043, (1,10) .657835,
  (2,1) .402296 (2; 2,1), (2,3) .400684. Total 865 cases, all < 1. Worst: **[0.975012, 0.975013]** (both ends print as 0.9750128 at seven decimals).

My numbers are a few hundred ppm below the author's throughout, as expected from their coarser upward rounding
(sine mesh 10⁻⁴, scale 10¹²); nothing changes a cap or a decision.

**Where the ledger fails below 16,000,000** (my code with M lowered; caps allowed to move):
- Stated caps: they are specific to M. At 15,800,000 the §4 caps are already 243 and 163 (above 231, 159); 15,600,000:
  249/177; 15,400,000: 261/183; 15,200,000: 273/193; 15,000,000: 279/207. The rounded surcharge ".001" stops
  covering the c = 2 surcharge between 15,400,000 and 15,600,000 (.000990 at M, .001007 at 15,000,000); with the
  surcharge at its computed value, the §4 resultant bounds stay below M at every value tried (15.2·10⁶: 41,040,
  148,200, 505,260). So the statement with the numbers 231/159 is not valid by this argument below M.
- The argument itself (caps recomputed at each M, D menu extended past 60): closes at 15,000,000 (1,165 phase
  cases, worst .987961) and at **14,200,000 (1,414 cases, worst .999435)**; **fails at 14,100,000 (worst 1.000938)**
  and at 14,000,000 (1.002457), each time on line (1,6), r = 1, u₀ = 0, the same case that is worst at M.
  So the margin at M is about 1.9·10⁶ in m. (`s4_*.out`, `sweep_*.out`; `sweep_12000000.out` is a run I stopped.)

## Lean

`Spacing.lean` (75 lines): `pair`, `triple` (the divisibilities), `two_gap`, `three_gap` (the strict spacing bounds
of (5) for heights t/s). Scan for #eval, run_cmd, IO, unsafe, initialize, implemented_by, extern, elab, macro,
syntax, native_decide, sorry, admit, axiom, opaque: no hit (only `#print axioms`). Compiled on eventeo in `~/research/contrib-check-pr92-a/lean/` (manifest, toolchain v4.36.0 and package links as
`contrib-check-pr46-a/lean/`, Mathlib at fc4f59e, the revision the contributor names), in a systemd user scope
(MemoryMax 7500M, swap 0), with `lake env lean -o build/Spacing.olean src/Spacing.lean`: **exit 0, no warnings**.
`#print axioms` (in the file and in my `AxA.lean`): `two_gap`, `three_gap`, `pair` depend on propext,
Classical.choice, Quot.sound; `triple` on propext, Quot.sound. No sorry.
It proves only these two inequalities; the layer integration, the DP, the ledger and every other step are written.

## Not checked

The author's 605 brute-force row comparisons and 1,080 gcd-row tests (controls; I made my own DP control instead);
real-moduli controls of the statement (referee B's item 6); the ledger was recomputed once at the text's
discretisation (I did not try to show the 1.03 step or the box sizes are optimal).

## Rule breaches

None that I know of. All computation on eventeo, one process at a time (`nice -n 15`, `ulimit -v 3000000`); two of
my own sweep jobs were stopped early (by PIDs recorded to files, the child's taken from `ps --ppid`). The Lean step
used the systemd-scope pattern of the assignments rather than `flock ~/research/pr-lean.lock`. Nothing of mine is
left running on ivory or eventeo (checked with `ps` at the end).
