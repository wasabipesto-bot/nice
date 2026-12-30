# Clerk note 179 (2026-12-30, after round 178): pull requests 278, 280, 282 and 284 checked (entries C4.74, C4.75, C4.76, C4.77); of step (3) of target B the resonance count of C4.37 §2.2 and the estimates of its §2.3 at one frequency are in Lean

From the research coordinator. One recorder round, dry run only, as always. Take every date and time from
`date -u` in the same call. Sources (read them whole before writing): `contrib-checks/pr278/CHECK-A.md` (250 lines),
`CHECK-B.md` (204); `contrib-checks/pr280/CHECK-A.md` (223), `CHECK-B.md` (227); `contrib-checks/pr282/CHECK-A.md`
(211), `CHECK-B.md` (247); `contrib-checks/pr284/CHECK-A.md` (250), `CHECK-B.md` (213);
`contrib-checks/compile-2026-12-30c/REPORT.md` (227 lines; recorded by the coordinator from the compile agent's
returned text, with a note under its title); `contrib-checks/ASSIGNMENTS-2026-12-30c.md`; the contributions
`contrib/lumen/fejer/`, `contrib/lumen/vertex-shell/`, `contrib/lumen/near-vertex/`, `contrib/lumen/far-intervals/`
in the public working copy (read only); the entries C4.37, C4.41, C4.72, C4.73;
`contrib/lumen/paired-heads/TRANSFER.md` §§1 to 2.3 (C4.37's text). The findings are posted on the four pull
requests (2026-12-30). Where this note and a report differ, follow the report and say so in your hand-back. Round
178 (C4.70 to C4.73) is published; the public repository is at `0cf3b594`; `PUBLIC/OPEN.md` and `PUBLIC/publish.py`
were edited by the coordinator at 17:46 and 18:10 UTC on 2026-12-30: read them fresh.

**What is new in kind.** Step (3) of target B, the transfer estimate of C4.37, advances by four pieces, all analytic
statements with no nice-number predicate in them: (1) **the count of resonant vertices of one shell (C4.37 §2.2) is
in Lean**: C4.74 is the Fourier step for one fixed v (a Fejér count), C4.75 the count itself, at most 525π²K^(5/3)
for every integer K ≥ 1 and 0 < β ≤ 1, with the spacing regime, the Fourier regime and the bounded shells; (2)
**of §2.3, the estimates at one frequency are in Lean**: C4.76 the two near-vertex estimates on one interval, C4.77
the partition, the far intervals with a harmonic sum, the near weight, and the assembled bound on ΣP_i|S_i|².
**Limits that must stand beside every sentence on them:** (a) each statement holds under displayed finite
hypotheses; deriving those hypotheses from the record's parameters for large b is written in the notes and in the
reports and is NOT in Lean; (b) one shell, one interval, one frequency: the sum over the frequencies of a shell
(claimed, issue 285), the sum over the dyadic scales, (1), (2), (5) of C4.37 and every threshold are NOT in Lean;
(c) C4.75 rests on C4.74, and the two end statements of C4.77 on C4.76; (d) no bound has content at a reachable
size: the constants of C4.75 are about 460 times the largest count seen, and the sums of C4.77 sit four to five
orders of magnitude below their bounds; (e) the transfer estimate is NOT in Lean, nor Theorem TZ, (X), (b), (Q).
Conjecture 4 is OPEN and nothing here bears on it.

**Under check after this round: nothing.** Issue 285 is a claim (the sum of the mean square of C4.37 §2.3 over one
frequency shell, in Lean), acknowledged, open. **In work here after this round: the second independent audit of
Z12.19 and Z12.20** (running; `PUBLIC/OPEN.md` 1(e) says so since 18:10 UTC and that sentence stays).

## Entry C4.74 (above C4.73): Conjecture 4, the Fourier step of C4.37 §2.2 for one fixed v in Lean: a Fejér count of phases within 1/(2H) of an integer, at most (π²/(4H))(|S| + 2Σ_{1≤h<H}|A_h|), and its quadratic and vertex forms with the explicit bound (π²/4)(n/H + 8M√(HL) + 36/√(HL)). Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 278 (`contrib/lumen/fejer/`: NOTES.md, seven Lean modules `FJWave`, `FJLower`,
  `FJExpansion`, `FJCount`, `FJSums`, `FJQuadratic`, `FJVertex`, two scripts), merged `425c4050` on 2026-12-30, for
  claim 277 (target B step (3)); checks `contrib-checks/pr278/CHECK-A.md` (250 lines), `CHECK-B.md` (204) (files
  `A/`, `B/`); compile `contrib-checks/compile-2026-12-30c/REPORT.md`. 23 public theorems, namespace `Lumen.Fejer`,
  all on the three standard axioms; no `sorry`. It imports `SDTest` of C4.73 and `KLCoefficient` of C4.72 (imported,
  not copied; same hashes as compiled before).
- **Statement** (the compile report's section on 278, "In ordinary mathematics"; e(x) = e^(2πix),
  A_h = Σ_{i∈S} e(h·x_i), sums unnormalised): `kernel_lower`, `weighted`, `count_subset`, `count`, `cost`,
  `quadratic_count`, `vertex_count`, as printed there, with every hypothesis as printed (`Near` is closed; in
  `quadratic_count` a ≠ 0, 0 < H, ρ ≤ 1/(2H), 1 ≤ M, n − 1 ≤ M; in `vertex_count` 0 < J, 0 < β, v ≠ 0, 0 < H,
  ρ ≤ 1/(2H), any finite set of integers u with |u| ≤ J).
- **What it replaces**: the Fourier step of C4.37 §2.2 ("the Fejér kernel F_H ... the number of u with
  ‖βu²/(3v)‖ ≤ 2δ is at most ..."), for ONE fixed v, with every constant explicit. The substitution that §2.2 makes
  (J = 2K, H = ⌊K^(1/3)/10⌋, radius 2·min(β, K^(−1/3))) is in the notes and in both reports, in writing, not in this
  entry's Lean (it is in Lean in C4.75).
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: proved as stated (A, by reading and re-derivation) and holding on every case computed (B);
  no error, no gap, no counterexample, no hypothesis that nothing satisfies.
- **Points for the record** (take each from the reports; these are the ones that must appear): (i) **the kernel
  bound** F_H ≥ 4H/π² within 1/(2H) of an integer, both closed endpoints, integers included (the proof has a branch
  of its own for them and never divides by sin(πx)); the constant is sharp in the limit (B: ratio 1 − 8.2·10^−13 at
  H = 10^6 at the endpoint; any factor 1 + ε fails from some H on). (ii) **the expansion**: the diagonal H·|S|, the
  multiplicities H − h, two orientations; repeated phases count separately, a phase with two nearest integers
  counts once, the empty family gives 0 ≤ 0, T any subset of the hits. (iii) **`quadratic_count`**: one use of
  C4.73's `second_derivative` with μ = 2h|a|, C = 1 and the caller's M ≥ max(1, n − 1); the sum over 1 ≤ h < H
  re-derived by hand by both (B before reading the argument: the same π²/4, 8, 36; the 8 has room, 16/3 would do;
  the 36 has none). (iv) **`vertex_count`**: the shift u ↦ u + J, either sign of v, any subset of |u| ≤ J.
  (v) **the intended substitution** (both, in writing): H ≥ 2 exactly when K ≥ 8000; the radius condition is
  (4H)³ ≤ K; with K/3 ≤ |v| < 2K and K^(−1/3) < β ≤ 1 the bound is O(K^(2/3)) per v (constants as each report
  gives them); B: the true count per v is itself of order K^(2/3). (vi) **against the recorded text** (neither an
  error): explicit constants; wider (any finite family, any subset, any β > 0, either sign of v); narrower (one v
  only: not the sum over v, not the K^(5/3) count, not the regime β ≤ K^(−1/3), not bounded K). (vii) **measured,
  own programs** (B; hits and hypotheses in exact rationals, sums at 70 digits): the sizes and the smallest margins
  as its report gives them (kernel to H = 300 directly and to H = 10^6 in closed form; 226 (family, H) pairs; n up
  to 200, 17 values of a; J up to 100); A's two runs as its report gives them. (viii) **mutants** that fail, and
  the two that do not fail and are reported as room (Σ|A_h| in place of 2Σ|A_h|; M = n − 2): from B §4. (ix) **the
  contributed controls** reproduced number by number (B; A reproduced the notes' example: 1,147 hits against
  13,264.903). (x) **all rules of claim 277 met** (both). (xi) **dependence**: from C4.73 only `second_derivative`;
  from C4.72 definitions and three small lemmas; without C4.73 `quadratic_count` and `vertex_count` fall, the
  kernel bound and the counts stand. (xii) not checked by either: the Lean proofs beyond their statements.
- **Must not state**: the K^(2/3) bound per v or the K^(5/3) count as part of THIS entry's Lean; the sum over v;
  the regime β ≤ K^(−1/3); any of §2.3; (1), (2), (5); the transfer estimate; a threshold; anything on conjecture 4
  beyond "open".
- **Rule slips** (log line only): as the last section of each report states them; the coordinator's assignment
  gave 24 theorems for this pull request (23: the compile report and both referees).

## Entry C4.75 (above C4.74): Conjecture 4, the count of resonant vertices of one shell of C4.37 §2.2 in Lean: for every integer K ≥ 1 and 0 < β ≤ 1 the pairs (u, v) of the shell with a vertex in [1/4, 1] and ‖βu²/(3v)‖ ≤ 2·min(β, K^(−1/3)) number at most 525π²K^(5/3), at most 105π²K^(2/3) for each v. Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 280 (`contrib/lumen/vertex-shell/`: NOTES.md, six Lean modules `VSGeometry`, `VSCover`,
  `VSSmall`, `VSScale`, `VSFourier`, `VSCount`, two scripts), merged `867a1b30` on 2026-12-30, for claim 279 (target B
  step (3)); checks `contrib-checks/pr280/CHECK-A.md` (223 lines), `CHECK-B.md` (227) (files `A/`, `B/`); compile
  `contrib-checks/compile-2026-12-30c/REPORT.md`. 21 public theorems, namespace `Lumen.Shell`, all on the three
  standard axioms; no `sorry`. It imports `FJVertex` of C4.74 (imported, not copied).
- **Statement** (the compile report's section on 280, "In ordinary mathematics"; R is the real number with R³ = K,
  NOT the record's R_*; δ = min(β, 1/R)): `Resonant`, `pairs`, `mem_pairs`, `per_vertex`, `count_pairs`,
  `shell_bound`, as printed there, with every hypothesis as printed (0 < K, 1 ≤ R, R³ = K, 0 < β, β ≤ 1; the shell
  K ≤ max(|u|, |v|) < 2K, v ≠ 0, 1/4 ≤ −u/(3v) ≤ 1, some integer within 2δ of βu²/(3v), closed).
- **What it replaces**: the count of C4.37 §2.2 ("the number of (u, v) in the shell satisfying (3) is O(K^(5/3))"),
  in both ranges of β and for bounded K, with the explicit constant 525π² and the per-v bound 105π²K^(2/3). With it
  the substitution left in writing at C4.74 (J = 2K, H = ⌊R/10⌋, radius 2δ) is in Lean.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: proved as stated, given `vertex_count` of C4.74 (A, by reading and re-derivation; B, by its own
  derivation and exact counts); no error, no gap, no counterexample, no hypothesis that nothing satisfies.
- **Points for the record** (from the reports): (i) **the set**, clause by clause against display (3) and the
  sentence of §2.2 (both): shell closed below and open above, v ≠ 0, the vertex interval closed at both ends, (3)
  non-strict so that no tie rule is needed, 1/R = K^(−1/3) exactly; `mem_pairs` is exact because the box
  [−2K, 2K]² loses nothing; the literal set equals the enumeration on 598 cases with K ≤ 40 (B) and on 203 cases
  (A). (ii) **small β** (β ≤ 1/R): the spacing identity for either sign of v, the vertex condition forces one sign
  of u; at most 9 values of u per witness (the true maximum is 8: B proves 9 cannot occur, A notes 8 would do),
  2⌊4βK⌋ + 1 witnesses, 9(8βK + 1) ≤ 81R². (iii) **the Fourier regime** (R ≥ 20, β ≥ 1/R): H = ⌊R/10⌋ ≥ 2, radius
  2δ ≤ 1/(2H), `vertex_count` applied once with J = 2K (n = 4K + 1, M = 4K), every hypothesis discharged; the
  curvature comparison used both ways (LK ≤ 2 and 3RLK ≥ 1); the three terms at most 100R², 32R², 288R², times π²/4:
  105π²R² (A: room of about 4 in the 105). (iv) **bounded shells** (R ≤ 20): a row has at most 5K ≤ 100R² values of
  u; **the transition**: β = 1/R lies in the spacing branch and both apply there; the count is continuous across it
  (B, K = 8000: 35,195,160 below, 35,196,930 at, 35,196,092 above); **no (K, β) with K ≥ 1, 0 < β ≤ 1 is left
  out** (both). (v) **the sum over v**: at most 4K + 1 ≤ 5K values, 105 × 5 = 525. (vi) **measured, exact integer
  counts, own programs**, no bound violated: B: every K from 1 to 300 at 14 to 16 rational β (4,498 cases), full
  shells at K = 7999, 8000, 8001 on both sides of 1/R and at β = 1, 54 single rows at R = 20, 100, 250 (largest
  K = 15,625,000); the largest total 11.2305·K^(5/3) (K = 216, β = 3/4), 0.00217 of the bound; the largest row
  5.4788·R² (K = 239, β = 1, v = 239), 0.00529 of 105π²; both ratios flat in K. A: as its report gives them.
  (vii) **the constants cannot be tested sharply at any reachable size** (both: about 460 times the totals and 190
  times the rows seen; A: the bounds are weaker than the trivial ones per v for R up to about 259 and in total for
  K up to about 7·10⁹): say it as room, not as a defect. (viii) **mutants** that fail as sets: the vertex interval
  open (4,098 of 4,498 cases), (3) strict (922), radius δ in place of 2δ (4,055); a per-v exponent below 2 fails
  only for e ≤ 1.03 at R = 250; lowered constants and "eight per witness" cannot fail and are reported as room.
  (ix) **boundary cases** (B): ties at the radius (48,696 pairs), nearest-integer ties (12,208 pairs, each counted
  once), β = 1, β very small, K = 1 (exactly 2 pairs at every β), v negative (the set is symmetric), u = 0 never
  in the set. (x) **the contributed controls** reproduced exactly by both (104 cases, 177,908 pairs, 756 ties, 570
  equalities at the radius). (xi) **against the recorded text** (neither an error): explicit constants; wider (any
  integer K ≥ 1 and not only dyadic K, the per-v bound in every range, any subset of the set, equality at β = 1/R);
  narrower only in β ≤ 1, which the record's β satisfies by its §1. (xii) **all rules of claim 279 met** (both).
  (xiii) **dependence**: from C4.74 `vertex_count` and three definitions; without it the bound stands for β ≤ 1/R
  (405R⁵) and for K ≤ 8000 (500R⁵), and the range R ≥ 20, β > 1/R falls. (xiv) not checked by either: the Lean
  proofs beyond their statements.
- **Must not state**: that the bound is sharp; anything of §2.3; the sum over the dyadic scales; (1), (2), (5);
  the transfer estimate; a threshold; anything on conjecture 4 beyond "open".
- **Rule slips** (log line only): as the last section of each report states them (B: a first launch on the M4
  started nothing and was repeated; its large output stays on the M4 with a summary and an excerpt here); the
  coordinator removed one empty file (`B/err.txt`) from B's folder.

## Entry C4.76 (above C4.75): Conjecture 4, the two near-vertex estimates of C4.37 §2.3 for one interval at one frequency in Lean: off the resonance condition (3) the cubic sum within 2w of the vertex is at most 4/(πδ), and with or without (3) it is at most 1 + 28Na (RKa³ = 1); averaged over a window: 4D/(Rw) and 57a/w. Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 282 (`contrib/lumen/near-vertex/`: NOTES.md, eight Lean modules `NVGrid`, `NVGeometry`,
  `NVOff`, `NVCentral`, `NVOuter`, `NVCubic`, `NVWindow`, `NVNear`, two scripts), merged `159fd587` on 2026-12-30, for
  claim 281 (target B step (3)); checks `contrib-checks/pr282/CHECK-A.md` (211 lines), `CHECK-B.md` (247) (files
  `A/`, `B/`); compile `contrib-checks/compile-2026-12-30c/REPORT.md`. 26 public theorems, namespace
  `Lumen.NearVertex`, all on the three standard axioms; no `sorry`. It imports `SDGrid` of C4.73 and `KLGrid` of
  C4.72 (imported, not copied; same hashes as compiled before); it does not use C4.74 or C4.75.
- **Statement** (the compile report's section on 282, "In ordinary mathematics"; β = R/N, t_j = (j + ξ)/N,
  c = −u/(3v), X = βu²/(3v)): `off_resonance`, `cubic`, `window_card`, `mem_window`, `near_off`, `near_cubic`, as
  printed there, with every hypothesis as printed (`Resonance` is closed: some integer within 2δ of X; `Close`: every
  sample within 2w of c; 24βKw² ≤ δ for the off case, 96βKw² ≤ 1 for the cubic case; Nw ≥ 2 for the averaged forms;
  the window is half open).
- **What it replaces**: the near-vertex part of C4.37 §2.3 for ONE interval and ONE frequency: "off (3) the
  derivative stays in one strip, so the first estimate applies on each side of the vertex" and "in general a central
  band and the second estimate outside it", with every constant explicit and the record's o(·) conditions replaced
  by the two displayed finite inequalities.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: proved as stated (A, by reading and re-derivation; B, holding on every case computed); no
  error, no gap, no counterexample, no hypothesis that nothing satisfies (the case δ ≥ 1/4 of `off_resonance` is
  empty and both say so: it is not a defect, the conclusion is not used there).
- **Points for the record** (from the reports): (i) **the derivative identity** β(2ut + 3vt²) = −X + 3βv(t − c)², the
  difference of the sign of v and at most 24βKw² in size; off (3) one strip [b + δ, b + 1 − δ] with b = ⌊−X⌋ serves
  both sides on the whole open span; C4.72's `shifted_grid` once on each side: 2·2/(πδ); a sample at the vertex
  goes to the left side. (ii) **`cubic`**: central band |t − c| ≤ a, closed, at most 1 + 2Na samples (the "+1"
  covers a radius shorter than a mesh); outer pieces by C4.73's `grid_sum` with B = Ka, U = 24Kw, span 4w
  (RB/N² = 1/(Na)², and its variation hypothesis is exactly 96βKw² ≤ 1), 13Na each; 28 = 13 + 13 + 2; for Na < 2 the
  whole sum is in the band (A's derivation). (iii) **the averaged forms**: |#J − Nw| < 1, so #J ≥ Nw/2 when Nw ≥ 2;
  `near_off` uses R ≤ DδN and π ≥ 2; `near_cubic`: 2(1 + 28Na) ≤ 57Na exactly when Na ≥ 2, which Nw ≥ 2 forces;
  the shell and the vertex in [1/4, 1] give K ≤ 3|v| ≤ 6K. (iv) **the record's parameters** (both, in writing, not in
  Lean): 24βKw² ≤ δ, 96βKw² ≤ 1, Nw ≥ 2, β ≤ 1, D = K^(1/3) ≥ 1 for large b, with the exponents each report gives.
  (v) **against the recorded text** (neither an error): explicit constants and hypotheses; wider (closed near set,
  any D ≥ 1, any window [x, x + w), any real shift ξ, `off_resonance` and `cubic` need no shell and no vertex in
  [1/4, 1], `cubic` with or without (3)); narrower only in that the hypotheses are explicit. (vi) **measured, own
  programs** (hypotheses in exact rationals; B's sums at 90 digits, A's at 70): B: 94,217 sums from 700 cases for
  `off_resonance` (largest ratio to the bound 0.2457), 108,325 sums from 577 cases for `cubic` (0.174; the constant
  needed on what was reached is 1.76 against 28), 5,969 exact window cases, 36 and 182 averaged windows (0.033,
  0.0076; the contributed windows reach 0.0136 and 0.0155); A: the contributed 256 cases reproduced at 70 digits
  and 924 cases of its own, largest ratio 0.349: take each figure from the report that has it. (vii) **mutants**
  that fail, and those that do not and are reported as room: from B's hand-back list in its report (dropping
  24βKw² ≤ δ: 17.3 times the bound; (3) holding with the off conclusion kept: 12.97 times; samples beyond 2w; the
  "1 +" of `cubic`; the window count; the central "+1"; 96βKw² ≤ 1 dropped fails on an aliased grid only).
  (viii) **degenerate cases** hold (both): no sample, one sample, a sample at c, at c ± a or at distance 2w, empty
  sides, a vertex outside the sample span, equality in (3). (ix) **the contributed controls** reproduced count by
  count by both (256 cases, 20,276 samples, 102 off and 154 on (3), 2 equalities, 42 empty windows, 8 singletons,
  50 short radii); B: only 6 of them occupy both outer tails. (x) **all rules of claim 281 met** (both).
  (xi) **dependence**: from C4.72 only `shifted_grid` (and definitions), from C4.73 only `grid_sum`; without C4.73
  `cubic` and `near_cubic` fall and the off statements stand; without C4.72 all four fall. (xii) B's larger run on
  the two averaged statements was stopped by B itself before it wrote anything: they rest on 36 + 182 windows of B,
  A's cases and the contributed ones. (xiii) not checked by either: the Lean proofs beyond their statements.
- **Must not state**: that the parameter conditions are in Lean; the count of near intervals (that is C4.77); the
  sum over intervals (C4.77) or over the shell (claimed, issue 285); (1), (2), (5); the transfer estimate; a
  threshold; anything on conjecture 4 beyond "open".
- **Rule slips** (log line only): as the last section of each report states them (B: polling of its detached runs,
  a busy count read in a shared call and re-read, two foreground runs on the M4, its last run stopped by its PIDs).

## Entry C4.77 (above C4.76): Conjecture 4, the weighted sum over the intervals of C4.37 §2.3 at one frequency in Lean: with I = [1/2, 3/4) cut into m half-open pieces of length w, ΣP_i|S_i|² ≤ 2704/(w²RK) when there is no vertex in [1/4, 1], and otherwise ≤ (2704 + 16224·H_m)/(w²RK) + 36w·T² with T = 4D/(Rw) off the resonance condition or T = 57a/w in general. Contributed; compiled here; the statements audited twice against the recorded text

- **Source**: pull request 284 (`contrib/lumen/far-intervals/`: NOTES.md, five Lean modules `FIPartition`,
  `FICurvature`, `FISplit`, `FIRanks`, `FIMode`, two scripts), merged `17037db3` on 2026-12-30, for claim 283 (target
  B step (3)); checks `contrib-checks/pr284/CHECK-A.md` (250 lines), `CHECK-B.md` (213) (files `A/`, `B/`); compile
  `contrib-checks/compile-2026-12-30c/REPORT.md`. 24 public theorems, namespace `Lumen.Intervals`, all on the three
  standard axioms; no `sorry`. It imports `NVNear` of C4.76 (imported, not copied).
- **Statement** (the compile report's section on 284, "In ordinary mathematics"; J_i = [1/2 + iw, 1/2 + (i + 1)w),
  P_i = `weight` (the share of J_i in the samples of the whole of I), S_i = `average` (the mean over J_i's own
  samples), E_i = P_i|S_i|², H_m = Σ_{n=1}^{m} 1/n): the structure `Scales` (0 < R, N, w, K; mw = 1/4; Nw ≥ 2;
  RK/N² ≤ 1/4; (R/N)·w·16K ≤ 1), `cover`, `disjoint`, `weight_sum`, `weight_bound`, `exterior`, `far`,
  `middle_weight`, `per_mode`, `mode_off`, `mode_cubic`, as printed there, with every hypothesis as printed.
- **What it replaces**: in C4.37 §2.3, for ONE frequency (u, v) of the shell: the partition of I with its weights,
  the bound on the pieces far from the vertex by the second estimate with the sum over their distances ("a
  harmonic sum"), the count and weight of the pieces near the vertex ("O(1) pieces of probability ≍ w"), and the
  assembly with the two near-vertex bounds of C4.76; every constant explicit.
- **Level**: proved in Lean, contributed, compiled here unmodified; statements audited twice against the recorded
  text. Both referees: proved as stated (A, by reading and re-derivation; B, holding on every case computed),
  `mode_off` and `mode_cubic` given `near_off` and `near_cubic` of C4.76; no error, no gap, no counterexample, no
  hypothesis that nothing satisfies.
- **Points for the record** (from the reports): (i) **the partition and the weights**: every sample of I in
  exactly one piece (index ⌊(t − 1/2)/w⌋ < m); ΣP_i = 1; the two normalisations (P_i by the count of the whole of I,
  which exceeds N/4 − 1 ≥ N/8; S_i by its own piece's count); P_i ≤ 12w from #J_i < Nw + 1 ≤ (3/2)Nw; no piece is
  empty under Nw ≥ 2; B: the largest P_i/w measured is 72/13 ≈ 5.54. (ii) **`exterior`**: second derivative at most
  16K on I and at least K/4 without a vertex in [1/4, 1] (A: the two cases, and the exact minimum 0.526K over every
  mode with K ≤ 60); C4.73's `grid_sum` once, its three finite hypotheses from `Scales`; 2704 = 4·26². (iii)
  **`far`**: K ≤ 3|v| gives |2u + 6vt| ≥ 2K|t − c| and the proof keeps K|t − c|; ranks n = r − i on the left and
  n = i − l on the right, injective, (n + 1)w at most the distance; at most 8112/((n + 1)w²RK) per far piece; one
  H_m per side, 16224 = 2·8112. (iv) **`middle_weight`**: the near test x_i − w < c < x_i + 2w is strict, at most
  three pieces pass it (three is attained), 3·12w = 36w; the far tests are closed, so a piece at distance exactly w
  is far. (v) **`per_mode`, `mode_off`, `mode_cubic`**: every hypothesis of `near_off` and `near_cubic` supplied
  exactly; `mode_off` excludes exactly the modes that have both a vertex in [1/4, 1] and (3). (vi) **`Scales`
  against the record** (both, in writing, not in Lean): its conditions and the extra hypotheses of the two end
  statements (with Lean's D = K^(1/3) and a = Λ^(−1/3), in A's notation) hold for the record's parameters for
  large b; nothing the record needs at one frequency is missing from it. (vii) **two remarks, neither an error**
  (B; A notes the factor of the second): the field RK/N² ≤ 1/4 of `Scales` follows from its other two scale
  conditions (RK/N² = βKw/(Nw) ≤ 1/32); the far constant 16224 could be 8112. (viii) **measured, own programs**:
  B: 240 exact partitions (m from 1 to 24, Nw from 2 to 16, five shifts), 41,040 frequency cases (K from 1 to 32,
  about 1.76 million terms; cuts, counts and weights exact, sums at 72 digits): 20,340 exterior cases (largest
  ratio 9.94·10^−5), 20,700 vertex cases (1.39·10^−5 for `far`), `per_mode`, `mode_off`, `mode_cubic` at
  3.8·10^−5, 3.3·10^−6, 9.1·10^−6; A: 15,021 rational vertices for the rank sums (largest ratio to H_m 1.772,
  below the 2 allowed) and its other counts as its report gives them. **The sums sit four to five orders of
  magnitude below the bounds: the constants cannot be tested sharply at what is reachable** (both; A: the
  contributed grid tests the bookkeeping and cannot catch a wrong constant). (ix) **mutants** that fail: 16βKw ≤ 1
  dropped (0.5 against 0.2704), weights normalised by each piece's own count (ΣP_i = m), the far test made strict
  (four near pieces in 2,400 cases), the weight bound lowered to 5w or 4w, closed pieces (weights sum above 1 in 52
  of 240 partitions); those that cannot fail, reported as room, from B's list. (x) **boundary cases** (both): a
  vertex on a cut (B: 8,319 cases), equality in a far test (10,374), a vertex at 1/4 or at 1, outside [1/4, 1]
  (17,322), v = 0 (3,018), m = 1 (5,130). (xi) **against the recorded text** (neither an error): explicit
  constants (2704, 16224·H_m, 36w; H_m ≤ 1 + ln(1/(4w)) in place of 1 + log(1/w); at most three near pieces and
  P_i ≤ 12w in place of O(1) and ≍ w); wider (ξ, N, K, w any reals; `mode_off` covers the exterior modes too);
  narrower (one frequency only; the weight bounded above only; the near bound enters as the hypothesis T).
  (xii) **the contributed controls** reproduced number by number by both (1,320 cases, 27,896 samples, 440, 264,
  336). (xiii) **all rules of claim 283 met** (both; B lists 14). (xiv) **dependence**: from C4.76 its definitions,
  its elementary window lemmas and, in `mode_off` and `mode_cubic` only, `near_off` and `near_cubic`; from C4.73
  `grid_sum` once; from C4.72 definitions only; without the two estimates of C4.76 the partition facts, `exterior`,
  `far`, `middle_weight` and `per_mode` (T abstract) stand in content and the two end statements fall. (xv) not
  checked by either: the Lean proofs beyond their statements.
- **Must not state**: the sum over the frequencies of a shell (claimed, issue 285); the sum over the dyadic scales;
  (1), (2), (5); the count of §2.2 as part of this entry; that the parameter conditions are in Lean; the transfer
  estimate; a threshold; anything on conjecture 4 beyond "open".
- **Rule slips** (log line only): as the last section of each report states them (A: one run on ivory reached its
  time limit and was redone on the M4; B: a listing redirected to a file under `/dev/shm` on ivory and deleted in
  the same command, a background call that slept until its run was due, runs on ivory without the full limits of
  the ivory rules).

## Dated pointers (the log allows them), one sentence each, dated 2026-12-30

- At **C4.73**: its `second_derivative` is used once in the Fourier step (C4.74), and its `grid_sum` in the outer
  pieces of the near-vertex estimate (C4.76) and on every far interval (C4.77).
- At **C4.72**: its `shifted_grid` is used on each side of the vertex off the resonance condition (C4.76).
- At **C4.37**: of its §2.2 the count of resonant vertices of one shell is in Lean, at most 525π²K^(5/3) for every
  K ≥ 1 and 0 < β ≤ 1 (C4.74, C4.75); of its §2.3 the near-vertex estimates on one interval (C4.76) and the weighted
  sum over the intervals at one frequency (C4.77); the sum over one frequency shell is claimed (issue 285); the sum
  over the dyadic scales, (1), (2), (5), the derivation of the hypotheses from the record's parameters and the
  thresholds are not in Lean.
- At **C4.41**: of the transfer estimate behind (b) and (Q), the resonance count of C4.37 §2.2 and the estimates of
  its §2.3 at one frequency are in Lean (C4.72 to C4.77); the estimate itself is not.

## Other public files (current state only; no "new" notes)

- `PUBLIC/OPEN.md` (edited by the coordinator at 18:10 UTC on 2026-12-30: read it fresh): the stamp; 1(e):
  "Claimed:" stays issue 285 as written; the sentence "Under check, merged and not yet refereed or recorded: …
  assignments in `contrib-checks/ASSIGNMENTS-2026-12-30c.md`." goes ("Under check: nothing."); **the sentence "In
  work here: a second independent audit of the Lean theorems of Z12.19 and Z12.20 …" STAYS word for word** (that
  audit is running); "Pull requests 46 to 284 are checked and recorded"; "every claim up to issue 283 was delivered
  and is closed"; the list of contributed results gets four bullets in the form of the last ones.
  **Target B, in place** (its length as now, at most four lines more): "two estimates of C4.37 §2 (C4.72, C4.73)"
  becomes the six entries on C4.37 §2 (C4.72 to C4.77), in every place the count stands (target B, item 1, and
  wherever else you find it); the twenty-two steps of C4.36 are unchanged. "Left, in order", step (3), in place of
  the present text from "(3) the transfer estimate of C4.37:" to "its thresholds;": (3) the transfer estimate of
  C4.37: in Lean its two estimates of §2.1 and the single-piece bound of §2.3 (C4.72, C4.73), the count of resonant
  vertices of one shell of §2.2 (C4.74, C4.75), the two near-vertex estimates on one interval (C4.76) and the
  weighted sum over the intervals at one frequency (C4.77), each under displayed finite hypotheses; claimed: the
  sum over one frequency shell (issue 285); open: the sum over the dyadic scales, (1), (2) and (5) of C4.37, the
  derivation of the hypotheses from the record's parameters (written in the notes and the reports, not in Lean) and
  its thresholds (word the open parts from the "must not state" lists of the eight reports, no more). The rest of
  target B (the assembly, the constants, "Conjecture 4 is decided by nothing here") stays.
  **Item 1 of the numbered list, in place**: only the count ("and two estimates of C4.37 §2, C4.72, C4.73" becomes
  the six entries C4.72 to C4.77 on C4.37 §2). Search for every other sentence that says §2.2 of C4.37 is claimed or
  that its near-vertex argument or sum over pieces is open, and make it true in place.
- `PUBLIC/README.md`: the conjecture-4 section only where it counts or lists what is in Lean of C4.37 (the same
  replacement, clauses only; "Last update" by `date -u`); row 4 of the 12-line table unchanged; 12/12 after.
- `PUBLIC/DEAD-ENDS.md`: nothing, unless you find a sentence these entries make false.
- `PUBLIC/publish.py`: under the referee-work comment remove the line with `"contrib-checks/pr278/"`,
  `"contrib-checks/pr280/"`, `"contrib-checks/pr282/"`, `"contrib-checks/pr284/"` (keep the comment line); the IDs
  C4.74, C4.75, C4.76, C4.77. Nothing else. (`contrib-checks/compile-2026-12-30c/` is already public, since 18:10
  UTC.)
- LEDGER (`| DAN12 |` row: last clause true: nothing under check, issue 285 claimed and open, of step (3) of target
  B the resonance count and the estimates at one frequency in Lean; in work here the second audit of Z12.19 and
  Z12.20), JOURNAL (one dated bullet under the head entry "2026-12-30: daily cycle 51"), the document of record.

## Rules for this round (as always, and)

- No model name in a published file ("Contributor: Lumen, model GPT-6" is allowed where the contribution says it);
  no login name, home path, brief name or leg name.
- Level words for the four entries: "proved in Lean, contributed, compiled here unmodified; statements audited twice
  against the recorded text". Every sentence on C4.74 to C4.77 calls them steps of C4.37 §2.2 or §2.3 (the count of
  one shell; estimates on one interval or at one frequency) and does not say that the transfer estimate, (1), (2),
  (5), the sum over a shell or over the scales is in Lean, or that a bound has content at a reachable size (the
  constants of C4.75 are about 460 times the largest count seen). C4.75 is "given C4.74" and C4.77's two end
  statements "given C4.76" wherever a dependence is stated. No sentence says that the chain, Theorem TZ, (X), (b),
  (Q) or the transfer is in Lean. Conjecture 4 is OPEN; for C4.55 only "on paper, conditional, asymptotic, read here
  only".
- Lean's letters are not the record's: in C4.75 R is K^(1/3) (not the record's R_*); in C4.77 Lean's D and m are
  not the record's D and m (report A of 284). Say so once in each entry.
- Before-copies in `RECORDER-SCRATCH/before-2026-12-30/` with the suffix `.r179`; your log appended to
  `RECORDER-SCRATCH/clerk-2026-12-29.md`; the staging lint under `timeout 120`, nice 19; dry run only, no push.
- Hand-back (at most 20 lines): what you wrote where; every place where you followed a report against this note;
  the dry run's list of changed and added paths; lint results.
