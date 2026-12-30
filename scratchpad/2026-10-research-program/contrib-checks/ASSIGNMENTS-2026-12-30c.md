# Assignments, 2026-12-30, third batch (pull requests 278, 280, 282, 284; merged 17:42 UTC, public repository at `17037db3`; written 17:46 UTC on 2026-12-30)

Brief: `contrib-checks/BRIEF-CHECK.md`. **These parts of `contrib-checks/ASSIGNMENTS-2026-12-29b.md` are in force
word for word: its opening paragraph (lines 3 to 18: machines and rules, through the section of
`ASSIGNMENTS-2026-12-26.md` it names), its paragraphs on formalisations, on the two referees' methods, on `FIRST.md`
and on the compile report (lines 23 to 47), its section "What is recorded" (lines 49 to 78) and its section
"Verdicts".** Read them first. Up to five other referees share the M4 in this batch: the busy count decides, not
this sentence. The compile report of this batch is `contrib-checks/compile-2026-12-30c/REPORT.md`; if it exists when
your verdicts are written, compare it with your reading and say so; do not wait for it.

| Pull request | Topic folder | Files (lines) | Reports | M4 folders |
|---|---|---|---|---|
| 278 | `fejer` | `NOTES.md` (139), seven Lean modules (403 lines: `FJWave` 56, `FJLower` 39, `FJExpansion` 56, `FJCount` 67, `FJSums` 63, `FJQuadratic` 62, `FJVertex` 60), `check.py` (116), `reproduce.sh` (45) | `contrib-checks/pr278/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr278-a/`, `-b/` |
| 280 | `vertex-shell` | `NOTES.md` (136), six Lean modules (357 lines: `VSGeometry` 67, `VSCover` 51, `VSSmall` 57, `VSScale` 53, `VSFourier` 54, `VSCount` 75), `check.py` (108), `reproduce.sh` (51) | `contrib-checks/pr280/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr280-a/`, `-b/` |
| 282 | `near-vertex` | `NOTES.md` (137), eight Lean modules (518 lines: `NVGrid` 74, `NVGeometry` 98, `NVOff` 56, `NVCentral` 55, `NVOuter` 53, `NVCubic` 50, `NVWindow` 67, `NVNear` 65), `check.py` (131), `reproduce.sh` (47) | `contrib-checks/pr282/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr282-a/`, `-b/` |
| 284 | `far-intervals` | `NOTES.md` (137), five Lean modules (449 lines: `FIPartition` 91, `FICurvature` 101, `FISplit` 75, `FIRanks` 120, `FIMode` 62), `check.py` (99), `reproduce.sh` (59) | `contrib-checks/pr284/CHECK-A.md`, `CHECK-B.md`; files `A/`, `B/` | `~/claude/contrib-check-pr284-a/`, `-b/` |

At most 250 lines a report. Do not read the other referee's files before your own verdicts are written. **Treat
every claim as wrong until you have checked it.**

## What is recorded, in addition

The section "What is recorded, in addition" of `contrib-checks/ASSIGNMENTS-2026-12-30b.md` (its lines 21 to 42) is
in force (C4.50 to C4.68 through the sections it names). Recorded since (entries in `EXPERIMENTS.md`, each refereed
twice and compiled here; every referee of this batch reads the entries C4.72 and C4.73 and the sections on 274 and
276 of `contrib-checks/compile-2026-12-30b/REPORT.md`, which print the statements, before the Lean of this batch):

- **C4.70, C4.71** (pull requests 270, 272): the starting mass and the count of classes with (Y0). Nothing in this
  batch uses them.
- **C4.72** (pull request 274, `contrib/lumen/first-derivative/`, namespace `Lumen.KL`): the first estimate of
  C4.37 §2.1. `wave x` = e(x) = exp(2πix); `first_difference`: if every difference f(j+1) − f(j) (j + 1 < n) lies in
  one strip [a + δ, a + 1 − δ], 0 < δ ≤ 1/2, and the differences are monotone in either direction, then
  |Σ_(j<n) e(f_j)| ≤ cot(πδ/2) ≤ 2/(πδ); `first_derivative` (samples F(r + jh)); `shifted_grid` (t_j = (k + j + ξ)/N,
  phase R(ut² + vt³), `speed` (R/N)(2ut + 3vt²) in the strip on the open span and `bend` 2u + 6vt of one sign there:
  |Σ| ≤ 2/(πδ)). Sums unnormalised.
- **C4.73** (pull request 276, `contrib/lumen/second-derivative/`, namespace `Lumen.Second`): the second estimate of
  C4.37 §2.1 and the single-piece bound of §2.3. `second_derivative`: for samples F(r + j), 0 ≤ j < n, with F″ = h,
  μ ≤ |h| ≤ Cμ on the open span, any μ > 0, C ≥ 1, M ≥ max(1, n − 1): |Σ| ≤ 4CM√μ + 9/√μ; `discrete`, `variation`,
  `small_span`; `grid_sum`: for R, N, B > 0, B ≤ |2u + 6vt| ≤ U on the open span, RB/N² ≤ 1/4, (n − 1)/N ≤ w,
  (R/N)wU ≤ 1: |Σ e(R(ut_j² + vt_j³))| ≤ 13N/√(RB).

**Neither estimate is the transfer estimate.** After C4.73 the record says of C4.37: its §2.2 (the resonance count),
the partition into pieces, the near-vertex argument, the sum over pieces, (1), (2), (5) and every threshold in the
base are written and not in Lean. This batch is offered for the first four of these.

**The four pull requests of this batch are merged and NOT refereed and NOT recorded.** 278 imports `SDTest` of
C4.73 and `KLCoefficient` of C4.72. 280 imports `FJVertex` of 278 (and through it all of 278). 282 imports `SDGrid`
of C4.73 and `KLGrid` of C4.72, and nothing of 278 or 280. 284 imports `NVNear` of 282 (and through it all of 282).
Each referee has ONE pull request. A referee of 280 or 284 does not referee the earlier one: they say exactly which
statements of it their pull request uses, with which hypotheses, and which of its statements would stand if the
earlier one were withdrawn. Every referee says the same for C4.72 and C4.73.

**The recorded text** for all four is `contrib/lumen/paired-heads/TRANSFER.md` in the public working copy (C4.37):
§1 (notation: R_*, N, β = R_*/N, the grid t = (j + ξ)/N on I = [1/2, 3/4), the partition into intervals J of length
w, S_J(k), the displays (1) and (2)), §2.1 (the two estimates), §2.2 (the resonant vertices: display (3) and the
count ≪ K^(5/3)), §2.3 (the pieces: far from the vertex, near the vertex off (3), near the vertex on (3), and the
sum over J and over the shell). Read §§1 to 2.3 whole, and the entry C4.37 of `EXPERIMENTS.md` with its dated
pointers. A referee writes in `FIRST.md`, from that text alone and before reading a contributed proof, what the
step their pull request is offered for says, with its quantifiers, and what a finite statement must contain to
replace it.

**For every pull request, both referees answer these, each in a section of its own:**
1. Is each end statement PROVED AS STATED (A: by reading every line of the Lean statements and following the
   notes' proof; B: holding on every case computed with own programs, hypotheses in exact rationals, sums at 50
   digits or more with the error stated)? Error, gap or counterexample: the exact place.
2. Is the object the record's object: the same phase and 2π convention, the same grid and shift, the same set of
   frequencies (shell closed below and open above, v ≠ 0, the vertex −u/(3v) in the closed [1/4, 1]), the same
   condition (3) with ≤ and the same radius, the same normalisation of each average?
3. Every hypothesis of each end statement, listed as Lean prints it; can they hold together; and does the record's
   own choice of parameters meet them for large b (in writing: say which sentence of the record gives each)?
4. Every constant re-derived (A) or tested with a mutant that must fail (B). A mutant that cannot fail is reported
   as room, not as a pass.
5. The rules of the claim (quoted under each pull request below), one by one: met or not.
6. The contributed controls (`check.py`: read, not run): reproduced with own code or not, number by number.
7. Differences from the recorded text, each marked "error", "narrower", "wider" or "explicit constant".
8. What the record may state if this is recorded, in one sentence, and what it must not state.
9. Anything that should stop the recording.

## Pull request 278, `fejer` (claim 277; target B step (3): the Fourier step of C4.37 §2.2 through one fixed v)

End statements (namespace `Lumen.Fejer`): `weighted`, `count_subset`, `count` (FJCount); `quadratic_count`
(FJQuadratic); `vertex_count` (FJVertex). The notes state them with A_h = Σ_(i∈S) e(h·x_i), `Near ρ x` (an integer
within ρ of x), and B(n, H, M, L) = (π²/4)(n/H + 8M√(HL) + 36/√(HL)).

Points beyond the nine:
- (a) **The kernel.** Its normalisation; the lower bound 4H/π² at every x within 1/(2H) of an integer, both closed
  endpoints included; H = 1; x an integer (no division by zero); negative x.
- (b) **The expansion.** The diagonal H·|S| and the multiplicities H − h, the two orientations of each off-diagonal
  pair, the real part; then |T| ≤ (π²/(4H))(|S| + 2Σ_(1≤h<H)|A_h|). Repeated phases at distinct indices; an index
  with two nearest integers; the empty family; T a proper subset of the hits.
- (c) **`quadratic_count`.** Which statement of C4.73 it applies to the samples h·a(r + j)², with which μ, C and M;
  the sum over 1 ≤ h < H of the two terms, step by step, up to 8M√(HL) + 36/√(HL) with L = 2|a|; n = 0, 1, 2;
  a < 0; what happens when √(HL) is tiny or huge (the bound must still hold).
- (d) **`vertex_count`.** The samples βu²/(3v), |u| ≤ J, as a(r + j)²: a, r, n = 2J + 1, M = 2J; either sign of v;
  an arbitrary subset of the u.
- (e) **The intended use** (the notes' last paragraph of "End statements": J = 2K, H = ⌊K^(1/3)/10⌋ ≥ 2 for
  K ≥ 8000, radius 2·min(β, K^(−1/3)) ≤ 1/(2H)): is each substitution right, and is it written only, not Lean? What
  bound on the count of one v does it give, in powers of K, and is that what §2.2 needs?
- **The claim's rules** (issue 277): "Use the 2π convention and check the kernel normalisation at integers, both
  closed endpoints ±1/(2H), H = 1, negative translates, repeated samples and the empty family. Check the diagonal
  separately and verify the two off-diagonal orientations, multiplicities H−h and the 1/H scale after normalisation.
  Test direct complex sums, including cancellation on a complete progression and strongly resonant quadratic
  samples. Stop or narrow if the endpoint constant fails, a zero denominator is needed at an integer, or the bound
  loses a factor growing with H. No claim here of the full shell estimate, transfer or a conjecture result."
- **Mutants for B** (each must fail or be reported as room): the constant 4/π² raised; the radius just beyond
  1/(2H); multiplicity H in place of H − h; the diagonal left out; 2Σ|A_h| replaced by Σ|A_h|; in
  `quadratic_count` the term n/H left out, and M = n − 2.

## Pull request 280, `vertex-shell` (claim 279; target B step (3): the count of resonant vertices of one shell, C4.37 §2.2)

End statements (namespace `Lumen.Shell`): `mem_pairs`, `count_pairs`, `shell_bound` (VSCount), `per_vertex`. For a
positive integer K, real R ≥ 1 with R³ = K, 0 < β ≤ 1, δ = min(β, 1/R): the pairs (u, v) with
K ≤ max(|u|, |v|) < 2K, v ≠ 0, 1/4 ≤ −u/(3v) ≤ 1 and an integer within 2δ of βu²/(3v) number at most
525π²·R^5; at most 105π²·R² values of u for each v. (This R is the cube root of K, not the record's R_*.)

Points beyond the nine:
- (a) **The set.** `mem_pairs` against display (3) and the sentence of §2.2 that defines the counted pairs: every
  inequality, strict or not; the radius 2δ and δ = min(β, K^(−1/3)); is the finite set in Lean exactly that set?
- (b) **The regimes**, each with its own derivation of the constant: β ≤ 1/R (the spacing argument: the two vertex
  locations, "at most nine u per integer witness", the bound 9(8βK + 1), both signs of v, u of both signs or one,
  multiplicity, nearest-integer ties); R ≥ 20 and β ≥ 1/R (H = ⌊R/10⌋ ≥ 2, the radius condition 2δ ≤ 1/(2H), the
  use of `Fejer.vertex_count` with J = 2K, the actual interval length, both directions of the curvature
  comparison, the three terms against 105π²R²); R < 20 with β ≥ 1/R (how it is covered). Is any range of (K, β)
  left out? The transition at β = 1/R from both sides; K = 1; K = 7999, 8000, 8001.
- (c) **The sum over v**: how many v a shell has under the vertex condition, and 105 × that against 525.
- (d) **Against the record**: §2.2 says ≪ K^(5/3). Does the Lean bound hold for every K ≥ 1 and every 0 < β ≤ 1
  with one constant? Does the record need β > 1 anywhere? Is K restricted to powers of two in the record and to any
  positive integer here?
- **The claim's rules** (issue 279): "Require both signs of v, the closed vertex endpoints and equality in (3), β
  at and on both sides of K^(−1/3), K = 1, and the floor transition for H including the bounded shells. Check that
  the spacing argument only compares u of one sign or works with their absolute values and accounts for
  multiplicity. Keep the β factor in the range as well as the spacing, and check the possible nearest-integer ties.
  In the Fourier regime check H ≥ 1, radius ≤ 1/(2H), the actual interval length and both directions of the
  curvature comparison. Compare direct enumeration with grouped counts on small shells, and test the floor and
  inequalities at larger cutoffs. Stop or narrow if any branch loses a power of K, assumes an unproved arithmetic
  restriction, or depends on an invalidated input. No claim of the rest of §2.3, the full transfer, or any
  conjecture status."
- **For B**: exact enumeration of the pairs for every K up to a size the M4 reaches in minutes (say K ≤ 300) at a
  grid of rational β on both sides of K^(−1/3) (R³ = K is used only through inequalities: say how you handle the
  irrational R exactly), the largest ratio count/K^(5/3) and count per v over R², and where; mutants: the vertex
  interval open, (3) strict, radius δ in place of 2δ, "eight u per witness", the per-v bound with exponent below 2.

## Pull request 282, `near-vertex` (claim 281; target B step (3): the two near-vertex estimates of C4.37 §2.3 on one interval)

End statements (namespace `Lumen.NearVertex`): `off_resonance` (NVOff), `cubic` (NVCubic), `near_off`,
`near_cubic` (NVNear), and the window count of NVWindow. With R = R_* > 0, N > 0, β = R/N, t_j = (j + ξ)/N,
c = −u/(3v), X = βu²/(3v), Z_j = e(R(ut_j² + vt_j³)), s a finite set of consecutive indices with |t_j − c| ≤ 2w,
|v| ≤ 2K: off (3) and 24βKw² ≤ δ give |Σ_s Z_j| ≤ 4/(πδ); with K ≤ 3|v|, 96βKw² ≤ 1 and RKa³ = 1 (a > 0),
|Σ_s Z_j| ≤ 1 + 28Na; for the mean S_J over J = [x, x + w) with Nw ≥ 2, the shell, 1/4 ≤ c ≤ 1 and
x − w ≤ c ≤ x + 2w: |S_J| ≤ 4d/(Rw) off (3) (δ = min(β, 1/d), d ≥ 1, β ≤ 1) and |S_J| ≤ 57a/w.

Points beyond the nine:
- (a) **The derivative at the vertex.** The index derivative of the phase at t, its value at the vertex in terms
  of X, and the identity for the difference from that value, with its sign, for both signs of v. Why failure of (3)
  puts the derivative in ONE strip [z + δ′, z + 1 − δ′] on the whole real span used on both sides of the vertex,
  with which δ′, and where 24βKw² ≤ δ is used. Monotonicity on each side separately. Which statement of C4.72 is
  applied, to which samples, how many times (two sides: 2 × 2/(πδ′)), and what happens to a sample exactly at the
  vertex.
- (b) **The cubic bound.** The central band (its radius in terms of a; how many samples it can hold, also when the
  radius is shorter than a mesh), the two outer pieces (which statement of C4.73, with which B, U, w, and why its
  three finite hypotheses hold there), the constant 28 and the "1 +". The two boundary samples. No lower bound on Na.
- (c) **The window.** The number of j with t_j in [x, x + w): strictly within one of Nw; so at least Nw/2 for
  Nw ≥ 2. The means 4d/(Rw) and 57a/w from the sums: the arithmetic, and the use of N = R/β.
- (d) **The implied hypotheses.** That the shell and 1/4 ≤ c ≤ 1 give |v| ≤ 2K and K ≤ 3|v|; that x − w ≤ c ≤ x + 2w
  puts every sample of J within 2w of c.
- (e) **Against the record's §2.3**: which of its sentences each statement replaces; the record's scales
  (Λ = R_*K, a = Λ^(−1/3), its δ and d = K^(1/3)); do the record's parameters meet 24βKw² ≤ δ and 96βKw² ≤ 1 for
  large b (in writing)?
- **The claim's rules** (issue 281): "Fix the 2π convention, index derivatives, arbitrary shift and both signs of
  v ≠ 0. Test the identity for the derivative difference from its vertex value, including its sign. Require the
  strip to be separated on the entire real span used, and check equality in (3), the large-δ empty case and both
  directions of monotonicity. Require disjoint coverage of the actual samples at all cuts, including a sample
  exactly at the vertex or at either central boundary. Check zero and one sample, empty sides, vertex outside the
  grid span and rounding when the central radius is shorter than a mesh. Compare direct sums with the pieces for
  rational test phases. Stop or narrow if the strip or curvature inputs cannot be justified, a cut needs a sample
  beyond the endpoints, or a required constant grows with the parameters. No claim of the partition average, full
  transfer or any conjecture result."
- **Mutants for B**: 24βKw² ≤ δ dropped (find a failure of 4/(πδ)); (3) holding with the off-resonance conclusion;
  the bound 2/(πδ) (one side only); 1 + 28Na with 28 lowered until it fails (report the room); 96βKw² ≤ 1 dropped;
  the window count "at least Nw"; samples farther than 2w from c.

## Pull request 284, `far-intervals` (claim 283; target B step (3): the weighted sum over the intervals of C4.37 §2.3 at one frequency)

End statements (namespace `Lumen.Intervals`): the partition facts of FIPartition; the bound of FICurvature;
`per_mode`, `mode_off`, `mode_cubic` (FIMode), with FISplit and FIRanks behind them. With R = R_*, N, w, K > 0,
an integer m with mw = 1/4, Nw ≥ 2, RK/N² ≤ 1/4, 16βKw ≤ 1 (β = R/N), the shell K ≤ max(|u|, |v|) < 2K, the grid
t = (j + ξ)/N on I = [1/2, 3/4), J_i = [1/2 + iw, 1/2 + (i + 1)w), P_i = Pr(t ∈ J_i), S_i the mean of e(R(ut² + vt³))
over J_i, E_i = P_i|S_i|²: ΣP_i = 1 and 0 ≤ P_i ≤ 12w; if v = 0 or c = −u/(3v) is outside [1/4, 1],
ΣE_i ≤ 2704/(w²RK); otherwise the intervals at distance at least w from c contribute at most 16224·H_m/(w²RK) and
those nearer have total probability at most 36w; `per_mode`: ΣE_i ≤ (2704 + 16224·H_m)/(w²RK) + 36w·T² when
|S_i| ≤ T on the near intervals; `mode_off` (T = 4D/(Rw) off (3)) and `mode_cubic` (T = 57a/w).

Points beyond the nine:
- (a) **The partition.** Coverage and disjointness of the half-open J_i in I; each conditional mean divides by the
  number of samples of its own interval, P_i by the number in I; slice counts within one of Nw; the total at least
  N/8 (from which hypotheses); P_i ≤ 12w. An empty interval cannot occur under Nw ≥ 2: where is that used? m = 1.
  Is this the record's partition and weight (§1: its number of intervals, its last interval), and is the record's
  mean square (2) the sum ΣE_i?
- (b) **No vertex in [1/4, 1].** The lower bound on the curvature |2u + 6vt| on I in terms of K when v = 0 and when
  the vertex is outside [1/4, 1] (both sides, both signs, the endpoints 1/4 and 1 belonging to the other case), the
  upper bound, the use of `grid_sum` of C4.73 on each J_i with which B, U and w, its three hypotheses from
  RK/N² ≤ 1/4 and 16βKw ≤ 1, and 2704 = 16·13² step by step (from the sum bound to the mean, squared, times P_i).
- (c) **A vertex in [1/4, 1].** The far tests in Lean (x_i + 2w ≤ c and c + w ≤ x_i) against "distance at least w";
  the curvature on a far interval in terms of its distance from c; the ranking of the far intervals on each side
  and the harmonic sum H_m with no extra factor m; 16224 = 96·13²; how many intervals are near (at most three) and
  36w = 3·12w; the vertex on a partition boundary; equality at distance w.
- (d) **`mode_off` and `mode_cubic`**: that the hypotheses of `near_off` and `near_cubic` of 282 are exactly
  discharged; which modes `mode_off` excludes.
- (e) **Against the record's §2.3**: the three terms it gets for one frequency and the Lean's three; what the sum
  over the shell still needs (claim 285, open) and that nothing here sums over frequencies.
- **The claim's rules** (issue 283): "Require both signs, v = 0, vertex at 1/4 or 1 and outside that range,
  equality at distance w, vertex on a partition boundary, nonintegral mesh ratio and arbitrary shift. Check
  curvature bounds over the full real span used and the scale inequalities of C4.73. Require exact half-open
  coverage and disjointness, correct normalization by the number of samples in the whole grid interval, and no
  extra factor of m in the reciprocal-distance sum. Test against exact counts and direct exponential sums on
  explicit partitions including m = 1. Stop or narrow if a boundary escapes the split, a scale assumption is
  incompatible with the paper, or the sum loses more than a harmonic factor. No claim of the sum over frequencies,
  the full transfer or a conjecture result."
- **Mutants for B**: P_i normalised by the interval's own count; the far test strict; H_m replaced by a constant
  (find m where it fails, or report the room); 12w lowered; RK/N² ≤ 1/4 or 16βKw ≤ 1 dropped; the closed intervals
  J_i (double counting on boundaries).

## The compile (report `contrib-checks/compile-2026-12-30c/REPORT.md`)

The twenty-six contributed Lean modules, unmodified, against our Mathlib, on eventeo in `~/research/compile1228d/`,
by the agent that made it, in its separate folder `sep264/` where the modules of C4.72 and C4.73 were built (55
modules there after the last batch, 126 in the common folder; count both and say so if a number differs). READ the
four `reproduce.sh` (do not run them or any contributed script; each offers `lake exe cache get` under a variable:
never that; those of pull requests 280 and 284 extract another pull request with git: not needed, the folders are
merged). The scan of the brief's rule 5 over the twenty-six files first, and a check that no new module name
collides with one already built in either folder. One file at a time under `flock ~/research/pr-lean.lock`,
warnings as errors, each in the foreground with a timeout under ten minutes, each in a call of its own. Imported
built modules (`KLCoefficient`, `KLGrid`, `SDTest`, `SDGrid` and whatever else the files import): source hashes
compared with the working copy. Order: `FJWave`, `FJLower`, `FJExpansion`, `FJCount`, `FJSums`, `FJQuadratic`,
`FJVertex`; then `VSGeometry`, `VSCover`, `VSSmall`, `VSScale`, `VSFourier`, `VSCount`; then `NVGrid`,
`NVGeometry`, `NVOff`, `NVCentral`, `NVOuter`, `NVCubic`, `NVWindow`, `NVNear`; then `FIPartition`,
`FICurvature`, `FISplit`, `FIRanks`, `FIMode`; then `Check278.lean`, `Check280.lean`, `Check282.lean`,
`Check284.lean`: `#check` and `#print axioms` of every public theorem (24, 21, 26 and 24 by a count of the
sources) and `#print` of every definition and structure. Hold file `~/research/keep-up.compile1230c` first thing;
at the end remove it and run `bash -l ~/research/scripts/off_if_idle.sh`. The report, AT MOST 330 LINES counted
with its blank lines, one section per pull request: exit code, warnings, wall time per file; versions; sha256 of
every file; axioms (one line if all are subsets of the three standard ones, every exception by name); **in full as
Lean prints them, and then in ordinary mathematics: for 278 `Near`, the kernel's definition, `weighted`,
`count_subset`, `count`, `quadratic_count`, `vertex_count` and the definition of the bound B; for 280 `pairs`,
`mem_pairs`, `per_vertex`, `count_pairs`, `shell_bound`; for 282 `Resonance`, `off_resonance`, `cubic`, the
window count, `near_off`, `near_cubic`; for 284 the definitions of the probabilities, means and far and near
tests, the partition statements (coverage, disjointness, total one, the bound 12w), the statement of FICurvature,
the far and near statements, `per_mode`, `mode_off`, `mode_cubic`**; every other public declaration in one line;
differences from the notes' own accounts. In the ordinary-mathematics lines check every index range, every
denominator and every normalisation against the Lean printout before writing it. Never `lake update`, never
`lake exe cache get`, never a `lake build` of Mathlib. Name no other agent's files or work on that machine. If the
harness declines the write of the report, the report is returned as text and not written another way.
