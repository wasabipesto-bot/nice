# Pull request 280 (`vertex-shell`, claim 279): check B

Referee B, 2026-12-30. Method B: the set and the bound rebuilt from the record (`paired-heads/TRANSFER.md` §§1 to 2.3,
C4.37), `B/FIRST.md` written before the contributed proof was read, then exact enumeration with programs of my own
(`B/shell.py`, `B/rows.py`, run on the M4 as one sequential niced job, `B/run.sh`; outputs `B/*.txt`). Lean not
compiled by me; the Lean sources were read as statements, and the compile report `compile-2026-12-30c/REPORT.md`
(present when these verdicts were written) prints the same statements as my reading (compared below).

## Verdict

**PROVED AS STATED, conditional on pull request 278** (its `vertex_count`, merged, not refereed and not recorded).
No error, no gap, no counterexample. `mem_pairs` is exactly display (3) of §2.2 with the record's set; `per_vertex`
(105π²R²), `count_pairs` and `shell_bound` (525π²R^5) hold on every case computed, and their proofs (read line by line
and re-derived on paper, below) have no step I could not re-derive. At every size my programs reach the stated
constants are far from tight (§1): the computations confirm the set, the case split and the intermediate bounds, they
cannot test the end constants, and the mutants of the constants are room, not passes.

## 1. The end statements on computed cases (question 1)

All counts are exact integers. β is rational, and R is never computed: δ = β iff p³K ≤ q³, and ‖X‖ ≤ 2/R iff
d³K ≤ 8·den³. The bounds were compared after cubing, with a lower enclosure 9.8696044 of π². No exponential sum
enters this statement, so none was evaluated.

| set of cases | cases | bound violated | largest count / its bound |
|---|---|---|---|
| every K = 1..300 × 14 to 16 β (both sides of 1/R, 1/(10K), twelve fixed β) | 4498 | none | total 11.2305·K^(5/3) (K = 216, β = 3/4): 0.00217 of 525π²; per v 5.4788·R² (K = 239, β = 1, v = 239): 0.00529 of 105π² |
| K = 7999, 8000, 8001, full shells, β just below and above 1/R, = 1/R (8000), = 1 | 10 | none | total 11.0902·R^5 (K = 8000, β = 1); per v 5.2704·R² |
| single rows, R = 20, 100, 250 (K up to 15,625,000), β = 1/R, 21/400, 1/2, 1, six v each | 54 | none | per v 5.0431·R² (R = 250, β = 1/2, v = K) |

The intermediate bounds were also tested, with no violation. The spacing bounds 9(8βK + 1) and 81R² held on all
1688 spacing-range cases and rows. The instance of 278's `vertex_count` that `fourier_bound` uses,
cost(4K + 1, ⌊R/10⌋, 4K, 2β/(3|v|)), checked as count ≤ a lower enclosure of cost, held on all 36 Fourier rows at
R = 20, 100 and 250. The count there is 1.5 % to 4 % of the cost, and the cost itself is 0.11 to 0.20 of 105π²R².

**The constants cannot be tested at these sizes.** The ratios are flat: count/K^(5/3) ≈ 11 and count_v/R² ≈ 2 to 5
from K = 65 to K = 1.6·10^7. That matches the expected 2.75K² pairs × 4/R. The stated bounds are about 460 times
(total) and 190 times (per v) the counts, so they hold with room at every reachable size. The computations confirm
the set, the case split and the intermediate bounds. They do not test 525 or 105 sharply.

## 2. The object (question 2; point (a))

Lean (`VSGeometry`, printed identically in the compile report): `Resonant K R β u v` := K ≤ max(|u|,|v|) ∧
max(|u|,|v|) < 2K ∧ v ≠ 0 ∧ 1/4 ≤ −u/(3v) ∧ −u/(3v) ≤ 1 ∧ ∃ z ∈ ℤ, |βu²/(3v) − z| ≤ 2·min(β, 1/R)
(`Near`, `vertex` of 278: `vertex β v u` = βu²/(3v)). `pairs` = that filter over [−2K, 2K]²; `mem_pairs` has no
hypothesis and is exact because the shell gives |u|, |v| ≤ 2K (`bounds`). Against display (3) and its sentence:
shell in the sup norm, closed below and open above (record "K ≤ |k|_∞ < 2K"); v ≠ 0; t0 = −u/(3v) in the CLOSED
[1/4, 1]; ‖·‖ ≤ 2δ non-strict, as "some integer within 2δ" (no nearest-integer function, so a tie ‖X‖ = 1/2 needs no
convention); δ = min(β, 1/R) with R³ = K, i.e. K^(−1/3). Same set, clause by clause. Lean's x/0 = 0 is harmless:
v = 0 is excluded twice (v ≠ 0, and center = 0 < 1/4); u = 0 gives center 0 and is excluded, as in the record.
The record's phase sign (−βu²/(3v) at the inflection) does not matter: ‖x‖ = ‖−x‖. Computed: the literal record
condition in exact fractions over the box |u|, |v| ≤ 2K + 2 against my enumeration by magnitudes (u = −sign(v)·a,
3b ≤ 4a ≤ 12b, max(a, b) ≥ K, a < 2K): identical sets on all 598 cases K = 1..40 × the β list (`B/literal.txt`: 0 mismatches), symmetric under
(u, v) → (−u, −v).

## 3. Hypotheses (question 3)

`per_vertex`: 0 < K, 1 ≤ R, R³ = K, 0 < β, β ≤ 1, every u of s Resonant at the fixed v. `count_pairs`: the first five.
`shell_bound`: the first five and every pair of S Resonant. They hold together (K = R = β = 1). 1 ≤ R is implied by
R³ = K ≥ 1 (redundant, harmless). The record meets them: K is a dyadic shell index, 1 ≤ K ≤ 2D (§2.2, first
sentence), an integer; R = K^(1/3) exists; β = R_*/N > 0 (§1, R_* = b^r, N > 0) and β ≤ b^(−5γi) < 1 (§1, "Then
β ≤ b^(−5γi)"; I re-derived it: β ≤ b^(ci − ⌊ci⌋ − 6γi) ≤ b^(1 − 6γi) ≤ b^(−5γi) once γi ≥ 1, i.e. i ≥ T). No
arithmetic restriction (K a cube, a power of two, H ≥ 2) is assumed.

## 4. The proof, re-derived (points (b), (c); read line by line, every inequality redone on paper)

- **Geometry.** |u| = 3|v|·t0 ≤ 3|v|, so K ≤ max ≤ 3|v| (`denominator`); |X| = β|u|t0 ≤ 2βK (`phase_size`);
  X(u) − X(w) = β(w − u)(t0(u) + t0(w)) ≥ β(w − u)/2 for admissible u ≤ w at one v, any sign of v (`spacing`;
  identity checked: β(u² − w²)/(3v) = β(w − u)·(−(u + w)/(3v))). No sign of u is assumed: the identity uses only
  t0 ≥ 1/4 at both points, so the rule "one sign or absolute values" is met (the sign is in fact forced).
- **β ≤ 1/R (spacing).** Witness z from `Near` with |X − z| ≤ 2min ≤ 2β; |z| ≤ 2βK + 2β ≤ 4βK, so z ∈ [−m, m],
  m = ⌊4βK⌋, 2m + 1 ≤ 8βK + 1 witnesses (β kept in the range). Two hits of one z: β(w − u)/2 ≤ 4β, w − u ≤ 8, so at
  most 9 u (`short_interval`). Cover with overlaps (`cover`: card ≤ Σ over witnesses) so ties and multiple
  witnesses only over-count. 9(8βK + 1) ≤ 72R² + 9 ≤ 81R² using βR ≤ 1, K = R³, R ≥ 1. Sound.
- **R ≥ 20, β ≥ 1/R (Fejér).** H = ⌊R/10⌋ ≥ 2 > 0, 10H ≤ R < 10H + 10 ≤ 20H, 2δ ≤ 2/R ≤ 1/(2H) ⟸ 4H ≤ R
  (`cutoff`). `vertex_count` of 278 with J = 2K: hypotheses 0 < 2K, 0 < β, v ≠ 0, 0 < H, ρ = 2min(β, 1/R) ≤ 1/(2H),
  and |u| ≤ 2K with `Near ρ` for each u of s: all discharged; its interval is the full [−2K, 2K] (n = 4K + 1 samples,
  M = 4K), as the record says ("sum over the full interval |u| ≤ 2K"), a superset of the row. L = 2β/(3|v|);
  curvature both ways (`curvature`): LK ≤ 2β ≤ 2 (from K ≤ 3|v| and β ≤ 1) and 3RLK ≥ βR ≥ 1 (from |v| ≤ 2K and
  β ≥ 1/R); `roots`: HL ≥ RL/20 ≥ 1/(60R³) ≥ 1/(64R⁴), HL ≤ (R/10)(2/R³) = 1/(5R²) ≤ 1/R². `cost_bound`:
  (4K + 1)/H ≤ 20(4R³ + 1)/R ≤ 100R² (needs 5K ≥ 4K + 1); 32K√(HL) ≤ 32R²; 36/√(HL) ≤ 288R²; (π²/4)·420R² = 105π²R².
  All re-derived; sound.
- **R < 20, any β.** Row ⊆ [−2K, 2K]: 4K + 1 ≤ 5K = 5R³ ≤ 100R² ≤ 105π²R² (π² ≥ 4). Sound.
- **Case split** (`per_vertex`): R ≥ 20 split by `le_total β (1/R)` (β = 1/R goes to the spacing branch; both are
  valid there); R ≤ 20 by the box (R = 20 is in both). Every (K, β) with K ≥ 1, 0 < β ≤ 1 is covered; nothing left out.
- **Sum over v** (point (c)): rows indexed by v ∈ [−2K, 2K], 4K + 1 ≤ 5K, so 5 × 105 = 525. The rows that can be
  non-empty are K/3 ≤ |v| < 2K. At K = 8000 there are 26,666 of them (≈ 10K/3), and at K = 300 there are
1000. 105 × that would be ≈ 350: room of a factor 1.5 in the 5.

## 5. Boundary cases, the transition, and the bounded shells (computed; files `B/grid-summary.txt`, `B/edge8000.txt`)

- **The transition at β = 1/R, from both sides.** For every K ≤ 300 I took the two rationals with denominator 10^6
  that bracket 1/R. For the cubes K = 1, 8, 27, 64, 125, 216 I also took 1/R itself and 1/R·(1 ± 10^(−6)). The
  count is continuous across the transition, as it must be since δ is the same on both sides:
  - K = 8000: 35,195,160 just below, 35,196,930 exactly at 1/R, 35,196,092 just above;
  - K = 7999: 35,190,842 and 35,191,960;
  - K = 8001: 35,206,762 and 35,205,152.
  Every case is within its bound, with the spacing bound on the left and the per-v bound on the right.
- **Bounded shells and the floor of H.** K = 7999 (R < 20) falls in the box branch, and K = 8000 (R = 20, H = 2) in
  both branches. 5K ≤ 100R² is equivalent to R ≤ 20; it holds with equality at K = 8000.
- **K = 1.** Exactly 2 pairs, (−1, 1) and (1, −1), for all 14 values of β.
- **K < 8000.** Covered by every K ≤ 300 and by K = 7999.
- **β = 1.** Computed at every K. For K ≤ 64 and β ≥ 1/4, 2δ ≥ 1/2, so every cone pair counts. Those shells are
  trivial, and I report the ratios also for K ≥ 65 (the same maxima).
- **β very small.** β = 1/(10K) and 1/200 were computed. At K = 300, β = 1/3000 gives 0 pairs, as FIRST.md §4
  predicts (|X| ≥ βK/16 > 2β).
- **v negative.** Both signs were counted. The literal set over the full box is symmetric, and v < 0 forces u > 0.
- **u = 0.** Never in the set (t0 = 0), in the literal check as well.
- **Ties at the radius**, i.e. equality ‖X‖ = 2δ:
  - in the grid: 48,696 pairs in 922 cases, in both regimes;
  - Fourier-side equality d³K = 8·den³ occurs only at cubes, for example K = 8000 with β = 1 (3580 pairs);
  - spacing-side equality, for example K = 8000 with β = 1/20 (2642 pairs).
- **Nearest-integer ties** (‖X‖ = 1/2, two nearest integers): 12,208 pairs, all at K ≤ 64. Each is one pair; the
  Lean set uses "∃ z", so a tie needs no rule.
- **Vertex endpoints.** t0 = 1/4: 196,140 hits; t0 = 1: 285,056 hits.
- **Lower shell edge** max = K: 736,210 hits.

## 6. Mutants (question 4; each must fail, or it is reported as room)

| mutant | result |
|---|---|
| vertex interval open | FAILS: the set changes in 4098 of 4498 grid cases (481,196 pairs at t0 = 1/4 or 1) and in all 10 large shells, so `mem_pairs` would not be the record's set. The counts stay within the bounds (room). |
| (3) strict | FAILS: the set changes in 922 grid cases (48,696 pairs) and at K = 8000 for β = 1/20 and β = 1. Bounds: room. |
| radius δ in place of 2δ | FAILS as a set: it differs in 4055 cases, and drops about half the pairs (104,969,272 in the grid). Bounds: room. |
| "eight u per witness" | CANNOT FAIL: room. The largest number of u for one (v, z) is 8, at radius 2δ and at the contribution's cover radius 2β (K ≤ 400). It cannot be 9, because consecutive gaps are β(2a + 1)/(3|v|) > β/2 strictly, so 9 values would span more than 4β. The 9 of `short_interval` is safe and not sharp; with 8, the spacing bound would be 72R² + 8. |
| per-v bound 105π²R^e, e < 2 | FAILS for e ≤ 1.03 at R = 250 (β = 1/2, v = K: 315,194 > 105π²·250^1.03). Room for 1.04 ≤ e < 2 at the sizes reached. It must fail for every e < 2 at large R, because count_v/R² is ≈ 5 at R = 20, 100 and 250 (the row v = K, every β): e = 1.5 fails once R > 4.3·10^4, which is beyond reach. |
| the constants lowered | Room: 525π² ≈ 5182 could drop to 11.3, and 105π² ≈ 1036 to 5.5, with no failure at any size computed. |
| β > 1 (hypothesis dropped) | Not computed. In writing, β = 3·lcm(1..2K) makes every cone pair count (≈ 2.75K²), which passes 525π²K^(5/3) once K > ≈ 7·10^9. |
| shell open above → closed above | Not a mutant of the record: the record's set is open above, as Lean's is. |

## 7. Differences from the record's §2.2 (question 7; point (d))

1. Constant: "O(K^(5/3))" → 525π²K^(5/3) for every K ≥ 1 and 0 < β ≤ 1, one constant. **explicit constant.**
2. K: the record's shells are dyadic ("dyadic shells", 1 ≤ K ≤ 2D); Lean takes every positive integer K. **wider.**
3. β: the record's §2.2 states no upper bound on β; Lean assumes β ≤ 1. The record's β is < 1 (§1), and the record
   needs no β > 1 anywhere in §§2.2 to 2.3. **narrower**, harmless for the record (a bound is necessary: FIRST.md §3,
   β a multiple of 3·lcm(1..2K) makes every cone pair resonant, ≈ 2.75K² pairs).
4. Spacing range: the record's "O(1 + βK) per v" → 9(8βK + 1) ≤ 81R²; the record's "fix a sign of u" is replaced by
   a sign-free identity. **explicit constant.**
5. Bounded K: the record's "enlarge the constant" → the box bound for R ≤ 20 (K ≤ 8000). **explicit constant.**
6. Fejér range: the record's three terms K/H0 + √(KH0β) + √(K/(H0β)) (its middle term carries β, Lean's bound uses
   β ≤ 1 inside LK ≤ 2) → 100R² + 32R² + 288R² times π²/4. **explicit constant**; the β = 1/R boundary is assigned
   to the spacing branch (the record puts β = K^(−1/3) there too: "If β ≤ K^(−1/3)").
7. Per-v count: the record says "≪ K^(2/3)" per v inside the Fejér branch only; Lean states 105π²R² per v in every
   range (`per_vertex`). **wider** (stronger).
No difference is an error.

## 8. Pull request 278, C4.72, C4.73: what is used (assignment, "A referee of 280 ... says exactly")

From 278 (not refereed by me): the definitions `Near`, `vertex`, `cost` (= (π²/4)(n/H + 8M√(HL) + 36/√(HL))) and the
one theorem `vertex_count` (FJVertex), used once, in `fourier_bound`, with J = 2K, ρ = 2min(β, 1/R), H = ⌊R/10⌋,
hypotheses as listed in §4; through it 278's `quadratic_count`, `count`, `sum_bound`, the kernel lower bound, and
C4.73's `second_derivative` (with C = 1, μ = 2h|a|, M = 2J ≥ 1, n − 1 = 2J ≤ M: the hypotheses of the recorded
statement, as I read FJQuadratic) and C4.72's `wave`, `point`, `between`. Nothing else of 278, C4.72 or C4.73.
**If 278 were withdrawn**: `bounds`, `denominator`, `phase_size`, `spacing`, `cover`, `box_size`, `box_bound`,
`short_interval`, `local_bound`, `spacing_bound`, `small_beta`, `cutoff`, `curvature`, `roots`, `cost_bound` and
`mem_pairs` stand (they use 278's definitions only, which restate in one line each). `fourier_bound`, `per_vertex`,
`row_bound`, `shell_bound`, `count_pairs` fall as stated; what remains proved is the per-v bound 81R² for β ≤ 1/R
(every K) and 100R² for K ≤ 8000 (every β), hence 405R^5 and 500R^5 totals there; the range R ≥ 20, β > 1/R is then
open. My computations of `vertex_count`'s instance (§5) support it numerically and are not a proof.

## 9. The rules of claim 279 (question 5)

- Both signs of v: met (Lean: any v ≠ 0; computed: the literal set over the full box, and the (u, v) → (−u, −v)
  symmetry). Closed vertex endpoints and equality in (3): met (Lean ≤ everywhere; computed hits at t0 = 1/4, t0 = 1
  and at ‖X‖ = 2δ, §5). β at and on both sides of K^(−1/3): met (Lean `le_total`; computed at every K ≤ 300 and at
  K = 7999, 8000, 8001). K = 1: met (2 pairs, every β). Floor transition for H and bounded shells: met (`cutoff`,
  box bound for R ≤ 20; K = 7999 bounded, 8000 has H = 2).
- Spacing argument with one sign or absolute values, and multiplicity: met (sign-free identity; injective rows;
  cover with overlaps). β in the range and in the spacing: met (m = ⌊4βK⌋; gap β(w − u)/2). Nearest-integer ties:
  met (∃ z, no rounding; computed ties ‖X‖ = 1/2, §5).
- Fourier regime: H ≥ 1 (indeed ≥ 2), radius ≤ 1/(2H), actual interval length (4K + 1 samples over |u| ≤ 2K) and
  both directions of the curvature comparison: met (§4).
- Direct enumeration against grouped counts on small shells, floors and inequalities at larger cutoffs: met by my
  own programs (§5); the contributed ones were not run.
- Stop or narrow: no branch loses a power of K (per v R², total R^5 in every branch); no unproved arithmetic
  restriction; the one input not recorded is 278's `vertex_count` (merged, not invalidated, not refereed): the
  recording must be conditional on it (§8). No claim beyond the count: met (notes' last paragraph).

## 10. The contributed controls (`check.py`, read, not run; question 6)

- `small_shells` covers 13 values of K × 8 values of β = 104 cases. My enumeration reproduces its numbers exactly
  (`B/grid-summary.txt`, last line): 104 cases, 177,908 pairs, 756 ties, 570 equalities at the radius.
  - Its "radius equality" (d = 2β or d³K = 8) equals equality at 2δ: d ≤ 2δ makes the non-binding one impossible
    except at β = 1/R, where the two coincide.
  - Its hits at both vertex endpoints and at the lower edge are present in my counts (716, 908 and 2816 there).
  - Its `direct` versus `grouped` comparison corresponds to my literal-versus-magnitude check, which is identical on
    598 cases.
- `scales` makes rational checks at K = (10m)³ − 1, (10m)³ and (10m)³ + 1 for m ∈ {1, 2, 3, 4, 10, 101, 100000}.
  I recounted its tallies from the code by hand:
  - 4 bounded values of K (m = 1 three times, and 7999);
  - 6 exact transitions (sign 0, m ≥ 2);
  - 46 Fourier values of β × 4 values of v = 184 Fourier scale tests.
  These match the notes. Its inequalities are those of `cutoff`, `curvature` and `roots`, which I re-derived in §4.
  It also tests v = 2K, which is outside the shell; that is harmless.
- Neither script was run. Mine share no code with them.

## 11. The record may state (question 8)

"Pull request 280 (contributed by Lumen; Lean, compiled here unmodified; statements audited twice) proves in Lean,
**given the statement `vertex_count` of pull request 278**, the count of resonant vertices of C4.37 §2.2 with an
explicit constant: for every integer K ≥ 1, R = K^(1/3) and 0 < β ≤ 1, the pairs (u, v) with K ≤ max(|u|, |v|) < 2K,
v ≠ 0, 1/4 ≤ −u/(3v) ≤ 1 and ‖βu²/(3v)‖ ≤ 2min(β, K^(−1/3)) number at most 525π²K^(5/3), with at most 105π²K^(2/3)
for each v." It must NOT state: that 278 is refereed or recorded by this (it is not); that the bound is sharp (it
is about 460 times the totals and 190 times the rows at the sizes computed); the rest of §2.3 (the partition, the near-vertex
estimates, the sum over pieces and shells), (1), (2), (5), the thresholds, the transfer, the chain, or anything on
conjecture 4, which stays OPEN.

## 12. Anything that should stop the recording (question 9)

Nothing in pull request 280 itself. The one condition: the recording must name its dependence on 278's
`vertex_count`, which is merged, not refereed and not recorded. If 278 is withdrawn or narrowed, §8 says what
stands. The compile report (all six modules exit 0, no warnings, three standard axioms, statements as I read them)
agrees with my reading clause by clause. No suspicious content was found: the Lean scan was clean, `check.py` only
computes, and `reproduce.sh` uses `mktemp` and `git archive` (not run).

## 13. What was not checked, and my own conduct

- Lean was not compiled by me.
- 278's proofs were not refereed: only the statements 280 uses were read.
- The end constants cannot be tested at reachable sizes (§1).
- The M4 run lasted 18:03:37 to 18:16 UTC. It was one sequential nice-19 process chain, with the busy count 1
  before the start.
- `grid.txt` (1.26 MB, 4498 lines) is NOT copied here. What is here: its summary `B/grid-summary.txt`, an excerpt
  `B/grid-excerpt.txt`, and all other outputs.
- A first launch started nothing, because scp dropped the executable bit; I relaunched through bash.
- I wrote two small `date -u` calls more than needed while drafting.
- Nothing of mine runs on ivory or on the M4.
