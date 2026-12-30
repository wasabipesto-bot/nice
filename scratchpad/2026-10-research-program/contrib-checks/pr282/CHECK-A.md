# Pull request 282 (`near-vertex`, claim 281): check A

Referee A (method A: the notes and every Lean statement read line by line, each step re-derived by hand, every
constant recomputed in exact arithmetic). Lean not compiled by me. Written 2026-12-30 (see the end for the times).
`FIRST.md` (from the record alone, before the proofs) and my own program with its output are in `pr282/A/`.

## Verdicts

**No error, no gap, no counterexample, no hypothesis that nothing satisfies, and no Lean statement that differs
from the recorded sentence it replaces beyond the differences listed in section 7 (none an error).**

- `off_resonance` (NVOff): **PROVED AS STATED.** Derivative identity with its sign, one strip on the whole real
  span of each side, both sides, the vertex sample: all sound (section 1).
- `cubic` (NVCubic, with NVCentral and NVOuter): **PROVED AS STATED.** Central band, outer pieces through
  `Second.grid_sum` of C4.73, constant 28, radii shorter than a mesh: all sound (section 1).
- The window count (`mem_window`, `window_card`, `normalize` in NVWindow): **PROVED AS STATED.**
- `near_off`, `near_cubic` (NVNear): **PROVED AS STATED.**
- The record's own parameters meet every hypothesis for large b, including 24βKw² ≤ δ and 96βKw² ≤ 1
  (section 3; in writing, not in Lean).
- The compile logs of this batch (`compile-2026-12-30c/logs/Check282.log`, NV*.log; the REPORT.md was not yet
  written when I wrote this) print the statements exactly as I read them; all eight modules exit 0 and the
  sha256 of each compiled source equals that of the working copy.

## 1. Each end statement (question 1)

Notation: t_j = (j + ξ)/N, β = R/N, c = −u/(3v), X = βu²/(3v), Z_j = e(R(ut_j² + vt_j³)), e(x) = exp(2πix).

**Derivative identity (NVGeometry `speed_eq`, `bend_eq`).** The index derivative of j ↦ R(ut_j² + vt_j³) is
(R/N)(2ut + 3vt²) = KL `speed (R/N)`. Mine: at t = c, 2uc + 3vc² = −2u²/(3v) + u²/(3v) = −u²/(3v), so the value is −X;
and β(2ut + 3vt²) − β(2uc + 3vc²) = β(t − c)(2u + 3v(t + c)); as 2u = −6vc, 2u + 3v(t + c) = 3v(t − c), so the
difference is +3βv(t − c)², of the sign of v, for either sign. Also 2u + 6vt = 6v(t − c).
Both are the Lean identities (`field_simp; ring`, v ≠ 0). `speed_error`: 3β|v|(t − c)² ≤ 3β·2K·(2w)² = 24βKw².
Exact rational check of both identities at every sample of my families (output: no failure).

**Strip (`strip`).** If no integer z has |X − z| ≤ 2δ, then with b = ⌊−X⌋ the tests z = −b and z = −(b + 1) give
b + 2δ < −X < b + 1 − 2δ, hence 4δ < 1 (the off case is empty when δ ≥ 1/4, and δ ≤ 1/2 for C4.72 holds). Mine
agrees line by line. Then |speed − (−X)| ≤ 24βKw² ≤ δ gives speed ∈ (b + δ, b + 1 − δ), the SAME b on both sides.

**`off_side`, `off_resonance`.** s is any finite set of consecutive integers with |t_j − c| ≤ 2w on s. Cut: left =
{t_j ≤ c} (a sample at the vertex goes left), right = {t_j > c}; both consecutive (`cut`, using the monotone
sample map), disjoint, union s (`sum_filter_add_sum_filter_not`). On each nonempty side `translate` reindexes
l..r to 0..n−1 with spanGrid l ξ N n = (t_l, t_r) exactly; `close_span` gives |t − c| ≤ 2w on the whole OPEN real
interval (t_l, t_r) by convexity, so the strip holds on the whole real span used, not only at samples. The bend
6v(t − c) has one sign on each side (`bend_sign`: left t < t_r ≤ c, right t > t_l ≥ c; both signs of v), so
KL `shifted_grid` applies (integer a := b; 0 < δ; δ ≤ 1/2 from δ < 1/4; 0 ≤ R; 0 < N): 2/(πδ) per side, 4/(πδ) in
all. Empty side: the sum is 0 (handled first). One sample: n = 1, spanGrid empty, hypotheses vacuous, the bound
2/(πδ) ≥ 4/π > 1 is C4.72's. Vertex outside the span of s: one side empty. Monotonicity in both directions: the
Or in `shifted_grid`.

**`cardinality`, `central`.** Any set s (not even consecutive) with |t_j − c′| ≤ a lies in Icc l r with
(r − l)/N ≤ 2a, so #s ≤ r − l + 1 ≤ 1 + 2Na. For Na < 1/2 this forces at most one sample: the "+1" is the rounding
of a radius shorter than a mesh. `central`: |Σ| ≤ #s (|e| = 1, KL `unit_wave`).

**`short_radius`.** From 96(R/N)Kw² ≤ 1: 96RKw² ≤ N; times a³ with RKa³ = 1: 96w² ≤ Na³; if Na ≤ 2: 96w² ≤ 2a²,
w² ≤ a²/48, so 2w ≤ a/√12 ≤ a (room √12). In general 96βKw² ≤ 1 and RKa³ = 1 give (Na)³ ≥ 96(Nw)², i.e.
Na ≥ 96^(1/3)(Nw)^(2/3) ≈ 4.579(Nw)^(2/3).

**`outer`.** For a consecutive s within 2w of c lying wholly in t ≤ c − a or in t ≥ c + a, with Na ≥ 2: on the
open span |bend| = 6|v||t − c| ≥ 6|v|a ≥ Ka (K ≤ 3|v| gives 6|v| ≥ 2K ≥ K) and ≤ 6·2K·2w = 24Kw; the span is
(r − l)/N ≤ 4w (both ends within 2w of c). C4.73 `grid_sum` with B = Ka, U = 24Kw, window 4w, k := l:
RB/N² = RKa/N² = (RKa³)/(Na)² = 1/(Na)² ≤ 1/4 ⇔ Na ≥ 2; (R/N)(4w)(24Kw) = 96βKw² ≤ 1; (n − 1)/N ≤ 4w; bounds on
the open span. Conclusion 13N/√(RKa) = 13N/√((1/a)²) = 13Na.

**`cubic`.** Case Na ≤ 2: 2w ≤ a, all of s is in the band, |Σ| ≤ 1 + 2Na ≤ 1 + 28Na. Case Na ≥ 2: three pieces by
filter and complement: L = {t_j < c − a}, U = {t_j > c + a} (from the rest), M = {c − a ≤ t_j ≤ c + a} (both cut
points in the band, closed). Each consecutive; disjoint; union s. |Σ| ≤ 13Na + 13Na + (1 + 2Na) = 1 + 28Na. Holds
on and off (3), any c (c need not be in [1/4, 1] or in the span; empty L or U give 0). No lower bound on Na is
assumed: the case split replaces it. Sound.

**NVWindow.** `mem_window`: j ∈ [⌈Nx − ξ⌉, ⌈N(x + w) − ξ⌉) ⇔ x ≤ t_j < x + w (exactly J = [x, x + w), half-open).
`window_card`: #W = ⌈y + Nw⌉ − ⌈y⌉ with y = Nx − ξ, strictly within one of Nw. `normalize`: #W > Nw − 1 ≥ Nw/2
when Nw ≥ 2, so |S_J| = |Σ|/#W ≤ 2B/(Nw); the mean is divided by the actual count (the record's mean over the grid
points of J). `window_close`: x ≤ t < x + w and x − w ≤ c ≤ x + 2w give −2w ≤ t − c < 2w.
`shell_bounds`: |u| = 3c|v| ≤ 3|v| for 0 ≤ c ≤ 1, so K ≤ max(|u|, |v|) ≤ 3|v|; |v| ≤ max < 2K.

**`near_off`.** `off_resonance` on the window, then `normalize` with B = 4/(πδ): 8/(πδNw); `off_factor`:
R/N ≤ Dδ (if δ = β: D ≥ 1; if δ = 1/D: β ≤ 1), so R ≤ DδN and 8/(πδNw) ≤ 8D/(πRw) ≤ 4D/(Rw) by π ≥ 2. Exact room:
the true factor is 8/π ≈ 2.546 against 4.

**`near_cubic`.** `cubic` on the window, `normalize`: 2(1 + 28Na)/(Nw) ≤ 57a/w ⇔ Na ≥ 2. Na ≥ 2 holds: otherwise
2w ≤ a by `short_radius`, so Na ≥ 2Nw ≥ 4, a contradiction (in fact Na ≥ 96^(1/3)·2^(2/3) ≈ 7.27).

## 2. The object (question 2)

Same 2π convention (KL `wave`); same phase R(ut² + vt³) with R = R_* (record §1: z(t) = R_*P(t) mod 1, k·z(t));
same grid (j + ξ)/N, j over all integers, ξ any real (record: 0 ≤ ξ < 1; wider); same (3): `Resonance β δ u v` =
∃ z ∈ ℤ, |βu²/(3v) − z| ≤ 2δ, with ≤ and radius 2δ; off (3) is its negation; record's δ = min(β, K^(−1/3)) is
`near_off`'s δ = min(R/N, 1/D) at D = K^(1/3). Shell K ≤ max(|u|, |v|) < 2K (closed below, open above), v ≠ 0,
vertex in the closed [1/4, 1]: as in the record. Normalisation: `average` divides by the number of grid points
in [x, x + w), as the record's E_(t∈J). `off_resonance` and `cubic` are unnormalised sums, as noted.

## 3. Hypotheses (question 3)

As Lean prints them (Check282.log), in order. `off_resonance`: 0 < R, 0 < N, v ≠ 0, |v| ≤ 2K, 0 < δ,
24(R/N)Kw² ≤ δ, ¬Resonance (R/N) δ u v, Consecutive s, Close s ξ N w u v. `cubic`: 0 < R, 0 < N, 0 < K, 0 < a,
v ≠ 0, K ≤ 3|v|, |v| ≤ 2K, RKa³ = 1, 96(R/N)Kw² ≤ 1, Consecutive s, Close s. `window_card`: 0 < N, 0 < w.
`near_off`: 0 < R, 0 < N, 0 < w, 2 ≤ Nw, R/N ≤ 1, 1 ≤ D, δ = min(R/N, 1/D), v ≠ 0, the shell, 1/4 ≤ c ≤ 1,
x − w ≤ c ≤ x + 2w, 24(R/N)Kw² ≤ δ, ¬Resonance (R/N) δ u v; for every ξ. `near_cubic`: 0 < R, 0 < N, 0 < w,
2 ≤ Nw, 0 < K, 0 < a, RKa³ = 1, v ≠ 0, the shell, 1/4 ≤ c ≤ 1, x − w ≤ c ≤ x + 2w, 96(R/N)Kw² ≤ 1; every ξ.
**They hold together**: my families contain off-resonance cases with Nw ≥ 2 satisfying every hypothesis of
`near_off` exactly (section 6).

**The record's parameters, for large b (in writing).** Record §1: T ≤ i ≤ d, m = ⌊ci⌋, R_* = b^(i−m), N ≥
b^((1−c+6γ)d), D_rec = ⌈b^(m+γi)⌉, ⌈b^(m+3γi)/4⌉ intervals of length w (§1 line 45), shells 1 ≤ K ≤ 2D_rec (§2.2
line 89), T = ⌈100/γ⌉ (line 37), 100γ < min(c, 1 − 4c) (line 21), δ = min(β, K^(−1/3)) (line 93). Then:
w ≤ b^(−m−3γi); β ≤ b^((1−c)i+1−(1−c+6γ)d) ≤ b^(1−6γi) ≤ b^(−5γi) as γi ≥ 100 (the record's "β ≤ b^(−5γi)", line 46);
K ≤ 2(b^(m+γi) + 1) ≤ 4b^(m+γi). Hence 24βKw² ≤ β·96b^(−m−5γi) ≤ β (b^(5γi) ≥ 2^500); 24βK^(4/3)w² ≤
24·4^(4/3)·b^(−2m/3−29γi/3) ≤ 1, i.e. 24βKw² ≤ K^(−1/3); together **24βKw² ≤ δ**. **96βKw² ≤ 384·b^(−m−10γi) ≤ 1.**
Nw ≥ 2: w ≥ (1/8)b^(−m−3γi) once b^(m+3γi) ≥ 4, so Nw ≥ (1/8)b^((1−2c+3γ)d) ≥ (1/8)b^(d/2) ≥ 2 (c < 1/4, d ≥ T).
β ≤ 1; D = K^(1/3) ≥ 1 as K ≥ 1; RKa³ = 1 is a = Λ^(−1/3) (line 149); the shell and 1/4 ≤ c ≤ 1 are §2.2's
setting (line 89); x − w ≤ c ≤ x + 2w contains the record's near intervals dist(J, t0) < w (lines 136, 144). These
derivations are mine and written; nothing of them is in Lean.

## 4. Constants re-derived (question 4)

4/(πδ) = 2 × 2/(πδ) (two sides, C4.72). 28 = 13 + 13 + 2 with the "+1" of the band. 13Na = 13N/√(R·Ka) with RKa³ = 1.
1/4 ≥ 1/(Na)² ⇔ Na ≥ 2. 96 = 4 × 24 (window 4w, U = 24Kw). 24 = 3 × 2 × 2² (3β|v|(t − c)², |v| ≤ 2K, |t − c| ≤ 2w).
4d/(Rw) ≥ 8d/(πRw) (π ≥ 2; exact factor 8/π). 57: 2(1 + 28Na) ≤ 57Na ⇔ Na ≥ 2. Window: |#W − Nw| < 1, #W ≥ Nw/2
for Nw ≥ 2. Short radius: Na ≤ 2 ⇒ 2w ≤ a/√12. All by hand in exact arithmetic; none grows with a parameter.

## 5. The rules of claim 281 (question 5)

1. 2π convention, index derivatives, arbitrary shift, both signs of v ≠ 0: **met** (KL `wave`; `speed (R/N)`; ξ ∈ ℝ
   and j ∈ ℤ; `bend_sign` and `strip` sign-free).
2. Identity for the derivative difference, with its sign: **met** (`speed_eq`: +3βv(t − c)²; exact checks).
3. Strip separated on the entire real span used: **met** (spanGrid = (t_l, t_r) of each side, `close_span`).
4. Equality in (3): **met** (`Resonance` has ≤; equality is on (3) and only `cubic` applies; 4 equality cases in
   the controls, my count below). Large-δ empty case: **met** (`strip`: δ < 1/4). Both directions of monotonicity:
   **met** (Or of `shifted_grid`, chosen by sign of v and side).
5. Disjoint coverage of the actual samples at all cuts, vertex sample, either central boundary: **met** (filters
   and complements; vertex → left; c ± a → band).
6. Zero and one sample, empty sides, vertex outside the grid span, rounding at a radius shorter than a mesh: **met**.
7. Direct sums against pieces for rational phases: **met** by the contribution's `check.py` (float, tolerance
   10^(−8); read, not run) and by my own program at 70 digits (section 6).
8. Stop or narrow (strip or curvature inputs unjustified, a cut needing a sample beyond the endpoints, a constant
   growing with the parameters): **none occurs** (`translate` uses only indices l..r of s; constants absolute).
9. No claim of the partition average, the full transfer or any conjecture result: **met** (notes, last paragraph).

## 6. The contributed controls and my own (question 6)

My program `A/nv_check.py` (written from the mathematics, standard library; hypotheses, windows, cuts and both
identities in exact rationals; each e(·) by Taylor series at 70 digits after an exact reduction mod 1, error per
term < 10^(−60), per sum < n·10^(−60); run once on the M4, output `A/nv_check.out.txt`). Three families:
- **ctl**: the parameter list of `check.py` rebuilt (its 2 × (3 + 25 × 5) cases). Reproduced number by number:
  **256 cases, 20,276 samples, 102 off and 154 on (3), 2 equalities in (3), 42 empty windows, 8 singletons, 50 with
  Na < 1** (all as the notes say); also 34 samples exactly at the vertex, 12 exactly at a cut c ± a, 200 cases
  with an empty side, 150 with the vertex outside the sample span.
- **own** (NVNear setting, K = 27, d = 3, vertices at 1/4, 1/3, 1/2 and 1, both signs, β ∈ {1/7, 2/9, 1/30},
  a ∈ {1/20, 1/45}, w halved until 24βKw² ≤ δ and 96βKw² ≤ 1): 384 cases, 97,492 samples, 144 off, 240 on, **48
  equalities in (3)**; all hypotheses of `near_off` (off cases) and `near_cubic` verified exactly, Nw ≥ 2 in all.
  (Every J of this family has c outside J; the vertex-inside cases are in ctl.)
- **gen** (`cubic` on arbitrary consecutive sets within 2w of c, c anywhere, K ∈ {1, 5/2, 8, 64}, Na from 0.0875
  upward, w at the limit 96βKw² = 1): 540 sets, 226 empty, 174 singletons. At that w the largest admissible δ of
  `off_resonance` is 1/4, so the off case is empty there, as `strip` says.
Results (218,722 evaluated terms; **no failure**), largest ratio of a side to its bound: 1 + 28Na 0.0667 (ctl and
own), 0.0466 (gen); outer 13Na 0.0070; 4/(πδ) 0.1744; one side 2/(πδ) 0.3489; near_off 4d/(Rw) 0.0190;
near_cubic 57a/w 0.0155. At every sample: the exact identities β(2ut + 3vt²) = −X + 3βv(t − c)² and
2u + 6vt = 6v(t − c); |t − c| ≤ 2w; off (3), the speed in (b + δ, b + 1 − δ) at every sample of both sides; band
count ≤ 1 + 2Na; Na ≥ 2 whenever Nw ≥ 2, and 2w ≤ a whenever Na < 2; |#J − Nw| < 1.
The contributed `check.py` (read, not run) tests the strip only at three points of each side's span and in
floating point at tolerance 10^(−8); my run supersedes it at 70 digits; its counts are confirmed above.

## 7. Differences from the record's §2.3 (question 7)

1. Near set: the record's remaining intervals have dist(J, t0) < w; the Lean x − w ≤ c ≤ x + 2w is closed and
   contains them, also equality at distance w (**wider**).
2. δ: the record's min(β, K^(−1/3)); Lean any d ≥ 1 with δ = min(β, 1/d) (**wider**; d = K^(1/3)).
3. "The derivative differs from its vertex value by O(βKw²) = o(δ)" is the explicit hypothesis 24βKw² ≤ δ; "N ≫
   Λ^(1/3)" and the piece bound's "variation o(1)" are replaced by 96βKw² ≤ 1 with Nw ≥ 2, from which Na ≥ 2 is
   proved (**explicit constant**; the derivation from the record's parameters is section 3, written).
4. |S_J| ≪ 1/(Nwδ) ≤ K^(1/3)/(R_*w) becomes 4d/(Rw) under β ≤ 1; |S_J| ≪ Λ^(−1/3)/w becomes 57a/w; the
   unnormalised forms 4/(πδ) and 1 + 28Na (**explicit constant**).
5. Nw + O(1) points: |#J − Nw| < 1 (**explicit constant**).
6. J any [x, x + w) (not only a partition interval of I), ξ any real, c used in [0, 1] only through |u| ≤ 3|v|
   (**wider**). `cubic` and `off_resonance` need no location of c at all (**wider**).
7. Piece bound: the record's lower bound "≫ Λa/N²" on the second derivative is taken as B = Ka (the true lower
   bound is 6|v|a ≥ 2Ka; a factor √2 of room) (**explicit constant**).
None is an error. The record's §2.3 "split at the vertex" is done with the vertex sample on the left; the record
says nothing on it.

## 8. What the record may state (question 8)

May state: "Given the compile of this batch: for R, N > 0, β = R/N, integers u and v ≠ 0, real ξ, t_j = (j + ξ)/N,
c = −u/(3v), X = βu²/(3v), and any finite set s of consecutive integers with |t_j − c| ≤ 2w on s and |v| ≤ 2K: if no
integer lies within 2δ of X, δ > 0 and 24βKw² ≤ δ, then |Σ_s e(R(ut_j² + vt_j³))| ≤ 4/(πδ); if K, a > 0,
K ≤ 3|v|, 96βKw² ≤ 1 and RKa³ = 1, then the sum is at most 1 + 28Na; and for the mean over the grid points of
J = [x, x + w) with Nw ≥ 2, the shell K ≤ max(|u|, |v|) < 2K, 1/4 ≤ c ≤ 1 and x − w ≤ c ≤ x + 2w, the mean is at most
4d/(Rw) off (3) when β ≤ 1, d ≥ 1, δ = min(β, 1/d), 24βKw² ≤ δ, and at most 57a/w when 96βKw² ≤ 1 and RKa³ = 1.
These are the two near-vertex estimates of C4.37 §2.3 for one interval and one frequency; that the record's
parameters meet the hypotheses for large b was checked in writing by referee A, not in Lean."
Must not state: that the near intervals are counted (O(1) per mode), the far intervals, the sum over intervals or
over the shell, (1), (2), (5), any threshold in the base, the transfer estimate, or anything on conjecture 4 beyond
"open"; nor that the parameter derivation of section 3 is in Lean.

## 9. Anything that should stop the recording (question 9)

Nothing. Dependencies (assignment): 282 uses from C4.72 only KL `shifted_grid` (in `off_side`, hypotheses 0 < δ,
δ ≤ 1/2, 0 ≤ R, 0 < N, the strip with integer a = ⌊−X⌋ on spanGrid l ξ N n, one bend sign there), the lemma
`unit_wave` (in `central`) and the definitions `wave`, `phase`, `speed`, `bend`, `spanGrid`; from C4.73 only
`Second.grid_sum` (in `outer`, with B = Ka, U = 24Kw, window 4w, k = l, n = r − l + 1). If C4.73 were withdrawn,
`outer`, `cubic`, `near_cubic` fall and `off_resonance`, `near_off` stand; if C4.72 were withdrawn, all four end
statements fall (`grid_sum` itself rests on C4.72's `first_difference`), while NVGrid, NVGeometry, `cardinality`,
`short_radius` and NVWindow stand (they use KL definitions only; `central` uses the elementary `unit_wave`).
The Lean scan (brief rule 5) over the eight modules: no hit. `reproduce.sh` (read, not run) offers
`lake exe cache get` under GET_CACHE=1 and writes under `mktemp -d`; `check.py` computes only. Nothing suspicious.

## Rule breaches of my own

None that I know of. FIRST.md written 17:51 UTC; the one M4 run started 17:54:39 UTC (busy count 0 before it),
looked at once at 17:57:16 UTC (finished, empty error file, deleted there); report completed 17:57:43 UTC, all
2026-12-30 (from `date -u`). Nothing of mine is left running on ivory or the M4. Lean not compiled by me.
