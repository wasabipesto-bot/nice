# Pull request 284 (`contrib/lumen/far-intervals/`, claim 283): check A

Referee A, method A (the Lean statements and the notes read line by line, each claim derived again by hand, every
constant recomputed in exact arithmetic). Report written 2026-12-30 from 18:06 UTC (from `date -u`). **I did not
compile the Lean.** I read the five sources whole, and I set my reading beside the compile report
`contrib-checks/compile-2026-12-30c/REPORT.md` and its log `logs/Check284.log`. They agree on every statement (see §3).
`A/FIRST.md` was written from the record alone before I read any contributed proof.

## Verdict

**PROVED AS STATED, for all named end statements:** the partition facts (`cover`, `disjoint`, `full_count`,
`weight_sum`, `weight_bound`), `exterior`, `far`, `middle_weight`, `per_mode`, `mode_off` and `mode_cubic`.

No error, no gap, no counterexample, no hypothesis that nothing satisfies; each statement measures the record's
object with the record's normalisation. `mode_off` and `mode_cubic` are proved in Lean as stated, but their content
comes from `near_off` and `near_cubic` of pull request 282, merged and compiled but NOT refereed and NOT recorded
(§9). Conjecture 4 stays open: nothing here decides it, and nothing here sums over frequencies.

## 1. The end statements, proved as stated? (question 1)

**Objects** (Lean; my reading = the printout). t_j = (j + ξ)/N, ξ any real. `window ξ N x w` = Ico ⌈Nx − ξ⌉
⌈N(x+w) − ξ⌉, the j with x ≤ t_j < x + w (`mem_window`). x_i = `start w i` = 1/2 + iw, 0 ≤ i < m.
- P_i = `weight` = #window(x_i, w) / #window(1/2, 1/4): the denominator counts all samples of I = [1/2, 3/4).
- S_i = `average` = (Σ over window(x_i, w) of e(R(ut² + vt³))) / #window(x_i, w), the interval's own count. Lean's
  0/0 = 0 never arises (see below). E_i = `energy` = P_i|S_i|².

**Partition** (FIPartition, sound):
- *Coverage* (`cover`): the index ⌊(t − 1/2)/w⌋ is below (1/4)/w = m. *Disjointness* (`disjoint`): for i < j,
  x_i + w ≤ x_j (`step_le`), and the windows are half-open. *Σ P_i = 1* (`weight_sum`): the cardinality of a
  disjoint union equals the total, which is positive.
- *Total count* (`full_count`): the count of I is > N/4 − 1 (`window_card`). Nw ≥ 2 and w ≤ 1/4 (m ≥ 1) give
  N ≥ 8, and N/4 − 1 ≥ N/8 exactly when N ≥ 8.
- *P_i ≤ 12w* (`weight_bound`): #J_i < Nw + 1 ≤ (3/2)Nw = 12w·(N/8), using Nw ≥ 2. The ratio (Nw+1)/((3/2)Nw)
  is 1 at Nw = 2 (exact, `A/consts.out`).
- *No empty interval:* #J_i > Nw − 1 ≥ 1, and `normalize` uses #J_i ≥ Nw/2. `interval_square` also covers an
  empty window separately (sum 0), so the bound would hold even without this.
- *m = 1:* w = 1/4, N ≥ 8, P_0 = 1 ≤ 3, H_1 = 1. A vertex at 1/4 makes the interval right-far, one at 1 left-far,
  an interior one near (`A/consts.out`).

**`exterior`** (FICurvature, 2704):
- *Upper curvature bound* (`bend_upper`): |2u + 6vt| ≤ 2·2K + 6·2K·t ≤ 16K, using t ≤ 1. The exact maximum over
  all shells with K ≤ 60 is 1547/120·K < 13K.
- *Lower bound K/4 on [1/2, 3/4)* (`bend_exterior`). If |v| ≤ K/4, then |u| ≥ K and |2u + 6vt| ≥ 2K − 6K/4 = K/2.
  Otherwise v ≠ 0 and |2u + 6vt| = 6|v||t − c|; |t − c| < 1/4 would put c in (1/4, 1), a Vertex, so
  |2u + 6vt| ≥ 6(K/4)(1/4) = 3K/8. The exact minimum over every exterior mode with K ≤ 60 is 61/116·K at
  (K, u, v) = (58, −58, 19), so K/4 is room, and no exterior mode with K ≤ 60 has 2u + 6vt vanish on I. v = 0
  falls in the first branch. A vertex at 1/4 or at 1 is a Vertex (closed), so it belongs to the other case.
- *`grid_sum` of C4.73 on the samples of J_i* (`interval_square`, after 282's `translate`): 0 < B;
  RB/N² ≤ RK/N² ≤ 1/4 from B ≤ K; (n − 1)/N = t_r − t_l < w, both samples in [x_i, x_i + w);
  (R/N)·w·16K ≤ 1 is `Scales.hs` exactly (U = 16K); B ≤ |bend| ≤ 16K is required on all of J_i ⊇ the open span.
- *From the sum to E_i:* sum ≤ 13N/√(RB); mean ≤ 2·13N/(√(RB)·Nw) = 26/(w√(RB)); square ≤ 676/(w²RB). With
  B = K/4 this is 2704/(w²RK) (2704 = 4·26² = 16·13²); times P_i and Σ P_i = 1, the total is 2704/(w²RK).

**`far`** (FISplit, FIRanks, FIMode, 16224·H_m):
- *Vertex case:* K ≤ 3|v| (282's `shell_bounds`), so |bend| = 6|v||t − c| ≥ 2K|t − c|; Lean keeps only K|t − c|.
- *Ranks.* Left: with r the largest left index, interval i gets n = r − i, and for t ∈ J_i,
  c − t > c − x_i − w ≥ (n + 1)w. Right: with l the smallest right index, n = i − l and t − c ≥ x_i − c ≥ (n + 1)w.
  On each side the rank map is injective with values < m; (n + 1)w ≤ mw = 1/4, so B = K(n + 1)w ≤ K.
- *Each far interval:* E_i ≤ 12w·676/(w²R·K(n + 1)w) = 8112/((n + 1)w²RK).
- *Harmonic sum:* `sum_le_sum_of_injOn` gives one Σ_{n<m} 1/(n + 1) = H_m per side, no factor m. Two sides give
  16224 = 2·12·26² = 96·13².
- *Exact check* (`A/consts.out`): at 15,021 rational vertices (multiples of w/4 in [1/4, 1], the cuts and both
  ends, m ≤ 40, 64, 100, 257) the rank bound holds everywhere and the ranks are injective. The largest ratio of
  (Σ over both sides of w/dist) to H_m is 1.772 ≤ 2.

**`middle_weight`** (the near test, three pieces, 36w):
- *The split:* left = {x_i + 2w ≤ c}, right = {c + w ≤ x_i}, middle = {x_i − w < c < x_i + 2w} partition range m
  (`decompose`); left and right are disjoint because c + w ≤ x_i gives x_i + 2w > c.
- *Far is the record's far:* exactly "infimum distance from [x_i, x_i + w) to c is ≥ w", checked exactly at every
  vertex above. Equality at distance w counts as far, on both sides.
- *At most three near:* with l the smallest middle index, any i ≥ l + 3 has x_i − w ≥ x_l + 2w > c. 3 is attained
  (m = 3, c = 29/48: near {0, 1, 2}). Total weight 3·12w = 36w.
- *Vertex on a cut,* c = x_k: near {k − 1, k}; k − 2 is left and k + 1 is right, both with equality (example
  m = 8, c = 19/32: left {0, 1}, near {2, 3}, right {4,…,7}).
- *Vertex at an end of I or outside it:* c = 1/2: near {0}; c = 3/4: near {m − 1}, all others left; c outside I:
  one side or near.

**`per_mode`.** With a vertex: `far` on the two sides; on the middle E_i ≤ P_i T² by the premise on the closed set
x_i − w ≤ c ≤ x_i + 2w (⊇ the strict middle), Σ_middle P_i ≤ 36w, 2704/(w²RK) added as a nonnegative. Without a
vertex: `exterior`, the other two terms added as nonnegatives. Sound.

**`mode_off`, `mode_cubic`.** Their premises discharge `near_off` and `near_cubic` exactly, argument by argument
(point (d) of pull request 284):
- `hr`, `hn`, `hw`, `hnw` from Scales; R/N ≤ 1, D ≥ 1, δ = min(R/N, 1/D) and 24(R/N)Kw² ≤ δ passed through.
- v ≠ 0 and 1/4 ≤ c ≤ 1 from Vertex; the shell is the same predicate; x − w ≤ c ≤ x + 2w is the per_mode premise.
- ¬Resonance from ¬(Vertex ∧ Resonance) under Vertex. `near_cubic`: K > 0 from Scales; a > 0, RKa³ = 1 and
  96(R/N)Kw² ≤ 1 passed through.

`mode_off` excludes exactly the modes with v ≠ 0, 1/4 ≤ c ≤ 1 and an integer z with |βu²/(3v) − z| ≤ 2δ. A
resonant mode without a vertex is kept, which is right, because no T is used there. `mode_cubic` excludes nothing.

## 2. The record's object? (question 2)

- *Phase:* `wave` is e(x) = exp(2πix); R(ut² + vt³) at integer (u, v) gives e(k·z(t)) of §2. *Grid:* t = (j + ξ)/N
  on I = [1/2, 3/4), ξ any real (wider than 0 ≤ ξ < 1). *Shell:* K ≤ max(|u|, |v|) < 2K, closed below, open above.
  *Vertex:* v ≠ 0 and −u/(3v) ∈ [1/4, 1], closed.
- *(3):* `Resonance`, ∃ z, |βu²/(3v) − z| ≤ 2δ, non-strict, δ = min(β, 1/D); D = K^(1/3) gives the record's
  δ = min(β, K^(−1/3)). Lean's D is NOT the record's D = ⌈b^(m+γi)⌉, and Lean's m (the number of intervals) is
  not the record's m = ⌊ci⌋ (the notes say the latter).
- *Normalisations:* Pr(J) over the grid points of I and S_J the mean over J, as in §1 ("averages are over grid
  points"). Σ_i E_i is the one-frequency summand of (2).
- *Partition:* the record's ⌈|I|·b^(m+3γi)⌉ equal half-open intervals: mw = 1/4, last interval [3/4 − w, 3/4).

## 3. Hypotheses, as Lean prints them (question 3)

**Hypotheses** (compared with `Check284.log`, lines 4–197; identical to my reading of the sources):
- `Scales m R N w K`: 0 < R, 0 < N, 0 < w, 0 < K, ↑m·w = 1/4, 2 ≤ N·w, R·K/N² ≤ 1/4, R/N·w·(16·K) ≤ 1. The end
  statements of the vertex part also take `Shell K u v`.
- `exterior` adds ¬Vertex; `far` adds Vertex; `per_mode` adds the T-premise above.
- `mode_off` adds R/N ≤ 1, 1 ≤ D, δ = min(R/N)(1/D), 24·(R/N)·K·w² ≤ δ and ¬(Vertex ∧ Resonance (R/N) δ u v).
  `mode_cubic` adds 0 < a, R·K·a³ = 1 and 96·(R/N)·K·w² ≤ 1.
- The partition lemmas need only 0 < N, 0 < w, mw = 1/4 and Nw ≥ 2; `disjoint` only 0 < N and 0 < w.

**Can they hold together?** Yes: e.g. m = 1, w = 1/4, N = 8, K = 1, R = 1. All 1,320 control cases satisfy Scales
and the shell (asserted in `A/repro.py`); 432 of them meet the mode_off hypotheses with ¬(3), 648 those of
mode_cubic.

**The record's parameters for large b** (in writing; i ≥ T = ⌈100/γ⌉, so γi ≥ 100). From §1 lines 41–47:
m_r = ⌊ci⌋, R = b^(i−m_r), K ≤ 2D ≤ 4b^(m_r+γi), N ≥ b^((1−c+6γ)d) ≥ b^((1−c+6γ)i). The count is
⌈b^(m_r+3γi)/4⌉, so w = 1/(4·count) ∈ [b^(−m_r−3γi)/2, b^(−m_r−3γi)] (for b^(m_r+3γi) ≥ 4).
- β = R/N ≤ b^(ci−m_r−6γi) ≤ b^(1−6γi) ≤ b^(−5γi), the record's "β ≤ b^(−5γi)" (§1 line 46).
- 16βKw ≤ 64·b^(−7γi) ≤ 1: the record's "variation O(βKw) = o(1)" (§2.3 line 124).
- Nw ≥ b^((1−2c+3γ)i)/2 ≥ 2, since (1 − 2c)i ≥ i/2 ≥ 50/γ: the record's "Nw ≫ 1" (line 46).
- RK/N² = βKw/(Nw) ≤ 1/4: the record's "√Λ/N = o(1)" (§2.3 line 132). mw = 1/4 by the definition of w; K ≥ 1.
- *mode_off*, D = K^(1/3): β ≤ 1, D ≥ 1. 24βKw² ≤ δ: if δ = β, 24Kw² ≤ 96b^(−m_r−5γi); if δ = K^(−1/3),
  24βK^(4/3)w² ≤ 24·4^(4/3)·b^(−2m_r/3−29γi/3). This is the record's "O(βKw²) = o(δ)" (§2.3 lines 145–146).
- *mode_cubic*, a = Λ^(−1/3): 96βKw² ≤ 384·b^(−m_r−5γi) ≤ 1 and RKa³ = 1 (the record's a, §2.3 line 150).

All four Scales conditions and the extra hypotheses hold in the record's range, for every b ≥ 2 once γi ≥ 100.
**Nothing the record needs for one frequency is missing from Scales.** The near bounds come from 282 as premises
of `mode_off` and `mode_cubic`, not from Scales.

## 4. Constants re-derived (question 4)

676 = 26² (13N/√(RB) of `grid_sum` times 2/(Nw) of `normalize`); 2704 = 4·676 (B = K/4); 8112 = 12·676 (P_i ≤ 12w,
B = K(n + 1)w); 16224 = 2·8112 = 96·13² (two sides); 36w = 3·12w; U = 16K = 2·2K + 6·2K; K/4 ≤ min(K/2, 3K/8);
12w from N/8 and Nw ≥ 2; 3 from an open window of length 3w. All exact (`A/consts.py` → `A/consts.out`, on the
M4). Room, not tightness: exterior curvature ≥ 0.52K in fact, upper < 13K, and Lean keeps K|t − c| where 2K|t − c|
holds.

## 5. The rules of claim 283 (question 5)

| rule | met? |
|---|---|
| both signs; v = 0; vertex at 1/4 or 1 and outside | met (§1; signs and v = 0 in my repro) |
| equality at distance w | met: closed far tests, 336 occurrences in the grid |
| vertex on a partition boundary | met: 192 control cases plus my exact split |
| nonintegral mesh ratio; arbitrary shift | met: Lean takes real N, w, ξ; grid N = 13m + 4/7, ξ = −5/7, 1000 |
| curvature over the full span used | met: the bounds hold on all of J_i ⊇ the open sample span |
| the scale inequalities of C4.73 | met: `grid_sum`'s three, from Scales |
| exact half-open coverage and disjointness | met |
| normalisation by the whole grid interval | met |
| no extra factor m in the reciprocal sum | met: injective ranks, one H_m per side |
| exact counts and direct sums on explicit partitions incl. m = 1 | met: the contributor's grid and my rebuild (§6) |

Stop conditions: none met (no boundary escapes; scales compatible, §3; loss H_m only; no excluded claim).

## 6. The contributed `check.py` (question 6)

Read, not run. I rebuilt its grid with my own code, `A/repro.py` → `A/repro.out` (M4): m ∈ {1, 2, 5, 8, 24},
ξ ∈ {0, −5/7, 1000}, β ∈ {1/64, 1/32}, both signs, eleven modes at K = 8, N ∈ {8m, 13m + 4/7}.
- **Reproduced one by one:** 1,320 cases; 27,896 samples; 440 with unequal counts; 264 single-interval;
  336 occurrences of distance exactly w. Also (not in the notes): 720 vertex cases, 240 boundary vertices, 192 on a
  cut, 120 with v = 0, 440 with negative indices. Exact (rationals): every partition fact, P_i ≤ 12w (largest
  P_i/(12w) = 5/12), the split, ≤ 3 near and 36w.
- **Sums** (phase reduced mod 1 exactly, then double precision; each E_i within 2·10⁻¹⁵ absolute). Largest
  ratios of sum to bound: exterior 5.4·10⁻⁵, far 1.1·10⁻⁵, mode_off 7.6·10⁻⁷, mode_cubic 1.9·10⁻⁶.
- **This grid tests the bookkeeping, not the constants.** It sits five or more orders of magnitude below the bounds
  and uses float tolerance 10⁻⁸, so it cannot detect a wrong constant. Mutants are referee B's.

## 7. Differences from the recorded text (question 7)

1. 2704, 16224·H_m and 36w replace the O(·) of §2.3. **Explicit constant.**
2. H_m replaces 1 + log(1/w); H_m ≤ 1 + ln(1/(4w)). **Narrower.**
3. The far pieces are ranked, (n + 1)w ≤ dist, where the record has "a = dist(J, t₀)"; same sum.
   **Explicit constant.**
4. The record "includes the a = 1 case" in one term; Lean adds 2704/(w²RK) in both cases. **Explicit constant**
   (harmless).
5. "O(1) intervals at a vertex" becomes ≤ 3, and "Pr(J) ≍ w" the upper bound 12w (no lower bound needed or given).
   **Explicit constant.**
6. ξ any real; N, K, w any reals; m any positive integer, under the four Scales conditions in place of the record's
   o(1) statements. **Wider.**
7. The near premise of `per_mode` is required on the closed set x_i − w ≤ c ≤ x_i + 2w ⊇ the near intervals: a
   stronger premise, met by 282's statements. **Wider premise, no loss.**
8. The near bounds are premises (`per_mode`) or come from 282 (`mode_off`, `mode_cubic`); the record proves them
   in the same paragraph. **Narrower** in what 284 itself proves.
9. One frequency only. The per-shell combination (§2.3 lines 154–161: K(1 + log(1/w))/(w²R_*), K^(8/3)/(wR_*²),
   K/(wR_*^(2/3))) and the sum over shells are not here (claim 285, open). **Narrower.**

**No error.** Against the record's three terms for one frequency: 576·K^(2/3)/(R²w) for an off-(3) vertex mode
(36w·(4K^(1/3)/(Rw))²) and 116964·Λ^(−2/3)/w for a mode on (3) (36w·(57a/w)²) are the record's K^(2/3)/(wR_*²)
and Λ^(−2/3)/w with explicit constants; the far/exterior term is its (1 + log(1/w))/(w²Λ).

## 8. What the record may state, and what it must not (question 8)

**May state** (given that the compile stands, and that 282 stands for the last two items): in Lean
(`Lumen.Intervals`, pull request 284), for real R, N, w, K > 0, an integer m with mw = 1/4, Nw ≥ 2,
RK/N² ≤ 1/4, 16(R/N)Kw ≤ 1, integers u, v with K ≤ max(|u|, |v|) < 2K and any real ξ. Let P_i be the share of the
grid points of [1/2, 3/4) in J_i = [1/2 + iw, 1/2 + (i+1)w), S_i the mean of e(R(ut² + vt³)) over J_i, and
H_m = Σ_(n≤m) 1/n. Then:
- Σ P_i = 1 and P_i ≤ 12w;
- Σ P_i|S_i|² ≤ 2704/(w²RK) if v = 0 or −u/(3v) ∉ [1/4, 1];
- otherwise Σ P_i|S_i|² ≤ (2704 + 16224·H_m)/(w²RK) + 36w·T² whenever |S_i| ≤ T on the intervals with
  x_i − w ≤ c ≤ x_i + 2w;
- T = 4D/(Rw) under β ≤ 1, D ≥ 1, δ = min(β, 1/D), 24βKw² ≤ δ and not (vertex and (3)) (`mode_off`);
  T = 57a/w under a > 0, RKa³ = 1, 96βKw² ≤ 1 (`mode_cubic`).

It is the step of C4.37 §2.3 that sums over the intervals at one frequency, with explicit constants, and the
record's parameters meet its hypotheses for large b (in writing, §3).

**Must not state:** the sum over frequencies or shells, or (2); the transfer, (1) or (5); any threshold in the
base; that 282's near estimates are refereed; anything on conjecture 4 beyond "open".

## 9. Dependencies: 282, C4.72, C4.73 (assignment, pull request 284)

- **From pull request 282 (`Lumen.NearVertex`), with these hypotheses:** the definitions `sample`, `term`,
  `window`, `average`, `center`, `Resonance`; `mem_window` (0 < N); `window_card` (0 < N, 0 < w);
  `window_consecutive`; `normalize` (0 < N, 0 < w, Nw ≥ 2, a bound on the sum); `translate` (a consecutive nonempty
  set); `shell_bounds` (v ≠ 0, the shell, 1/4 ≤ c ≤ 1); `bend_abs` (v ≠ 0); and `near_off`, `near_cubic` with the
  hypotheses listed in §1 (only in `mode_off` and `mode_cubic`).
- **From C4.73:** `Second.grid_sum`, once, in `interval_square` (B = K/4 or K(n + 1)w, U = 16K, span < w).
- **From C4.72:** only the definitions `wave`, `phase`, `bend`, `spanGrid`; no C4.72 theorem is used directly.
  `first_difference` enters through `grid_sum` and through 282's `off_resonance`.

**Without 282.** Formally nothing compiles without its modules, because the definitions live there. Mathematically,
if 282's estimates were withdrawn, the partition facts, `exterior`, `far`, `middle_weight` and `per_mode` (with T
abstract) would stand. They use only 282's elementary lemmas above, which I re-derived by reading (each a few lines:
ceilings, a reindexing, |#J − Nw| < 1, #J ≥ Nw/2, K ≤ 3|v| ≤ 6K, 2u + 6vt = 6v(t − c)).
**`mode_off` and `mode_cubic` would fall.** Without C4.73's `grid_sum`, `exterior` and `far` fall.

**Should anything stop the recording?** (question 9) Nothing in 284 itself. One condition: `mode_off` and
`mode_cubic` should be recorded only with, or after, the referees' verdicts on 282's `near_off` and `near_cubic`.
The rest of 284 can be recorded now.

## 10. Lean (read, not compiled by me)

- **Files** FIPartition 91 lines, FICurvature 101, FISplit 75, FIRanks 120, FIMode 62. **Rule-5 scan** (the
  brief's list plus `set_option`, `decide`, attributes): no hit here, and none in the eight files of 282.
- **`reproduce.sh`** (read, not run): compiles C4.72, C4.73 and 282 from source; a `git archive` of a fixed commit
  for 282; a `GET_CACHE` branch with `lake exe cache get`. It computes only; nothing out of place.
- **Compile report:** 24 public theorems, the three standard axioms, exit 0, no warnings. My reading of every
  printed statement and definition agrees with it, including the implicit ξ in `per_mode`.

## 11. Not checked; own slips

**Not checked:** the proofs of 282's `near_off`, `near_cubic` and their supports (not mine to referee); the Lean
proof terms beyond following each step (the `field_simp`/`norm_num` closings redone by hand); high-precision sums
(referee B). **Own slip:** the first run of `A/consts.py` on ivory hit its `timeout 20` and was killed with no
output; it was not "a few seconds". Then two detached M4 runs, started 18:03:45 and 18:04:33 UTC after busy counts
of 1 and 2, both finished; outputs copied here, the empty error files deleted there. Nothing of mine is running.
