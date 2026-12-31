# Pull request 312 (`high-lags`, claim 311): referee B

Lean not compiled by me. Method B: `B/FIRST.md` (17:53 UTC by `date -u`) was written from C4.37 §§1 to 4, the entry
C4.37 and the statement section of the notes only, before the argument; then the notes, the seven modules (357 lines,
read in full), the cited sources, issue 311, and own programs (`B/hl.py`, outputs `B/out_*.txt`), run on the M4.
Contributed scripts were read, not run. The compile logs of this batch were read once after my own reading (below).

## Verdict

**PROVED AS STATED** (every end statement holds on every case computed; no error, no gap that the compile does not
close). The constants 208 and 832 are far from sharp; three hypotheses are stronger than needed (§ Hypotheses). The
statements are a SAMPLED replacement for the per-frequency bound of §3's sixth paragraph, not display (6), not an
integral, not the sum over frequencies, not (5). Conjecture 4 is open; nothing here decides it.

| Statement | Verdict (B) | Sizes reached in my runs; arithmetic |
|---|---|---|
| `rate_bound` | confirmed | g = T(2u+6vt)/N, |g| ≤ 1/2 on every point of every case (step equality included) |
| `strip` | confirmed | 10|v| < K: g of the sign of u, |g| ≥ TK/N (room: |2u+6vt| ≥ 1.4K on [0,1]) |
| `shallow` | confirmed | 2/(πδ) ≤ 26N/√(TK) for TK ≥ 1 (holds from TK ≥ (1/(13π))²) |
| `curved` | confirmed | 10|v| ≥ K incl. equality; stationary points t0 = 1/2, 5/9, 3/5, 5/8, 40/63, 2/3 |
| `length` | confirmed | #W against N/8 for N = 8 … 2^25, non-integral N, ten ξ |
| `reindex` | confirmed | W = [⌈N/2 − ξ⌉, ⌈3N/4 − ξ⌉) checked against 1/2 ≤ t_j < 3/4 exactly at both ends |
| `single` | confirmed | 6,952 cases, N = 8 … 2^16 (and 2^25 example); max ratio 2.896 vs 208 |
| `moment_bound` | confirmed | every lag 1 ≤ ℓ < H of 26,136 cases; max |M_ℓ|√(ℓβK)/#W = 3.001 vs 208 |
| `lag_sum` | confirmed | algebra re-derived (Σ_{ℓ<H} ℓ^(−1/2) ≤ 2√H) |
| `mean_square` | confirmed | direct ρ against the lag identity: max difference 4.4e−16 |
| `estimate` | confirmed | 26,136 cases, H = 1 … 16, step equality; max (ρ−1/H)√(HβK) = 4.141 vs 832 |
| `saving` | confirmed | algebra; mutant with aHβK ≥ 1 fails (below) |

The other four theorems (`derivative`, `curvature`, `ordered`, `limits`) are confirmed by hand: d/dx of
T·P((x+ξ)/N) is T(2u+6vt)/N, its derivative 6Tv/N² (constant sign, so monotone on any set); on [0,1],
|2u+6vt| ≤ 2K + 6K = 8K and |6vt| ≤ 6|v|. Count of the sources: 16 theorems, 4 definitions (`rate`, `signal`, `W`
(an abbrev), `response`), as the assignment says. Scan of the brief's rule 5 over the seven files: no hit.

## 1. Proved as stated (question 1)

My own derivation in `FIRST.md` §2, made before reading, is the contributed proof: lag expansion
|Σ_{h<H} e(hx)|² = H + 2Σ_{1≤ℓ<H}(H−ℓ)cos 2πℓx; at lag ℓ a quadratic sum over consecutive integers with T = ℓβ;
|φ′| ≤ 8TK/N ≤ 1/2; Kusmin–Landau with δ = TK/N when 10|v| < K; a second-derivative bound with derivative range of
diameter ≤ 1 (13/√μ, μ = TK/(4N²)) when 10|v| ≥ K; 26N ≤ 208·#W from #W > N/4 − 1 ≥ N/8; Σℓ^(−1/2) ≤ 2√H;
4·208 = 832. Every inequality between explicit quantities re-derived: 26N/√(TK) = 13/√μ exactly; μ ≤ 1/4 needs
TK ≤ N², implied by 16TK ≤ N and N ≥ 1; 2/(π·TK/N) ≤ 26N/√(TK) iff √(TK) ≥ 1/(13π); in `single` the case TK ≤ 1
uses |S| ≤ #W ≤ 208·#W/√(TK). In `mean_square` the weights H − ℓ ≤ H and Re M ≤ |M| are applied after the
identity, so no sign issue. `estimate` at H = 1 reads ρ = 1 ≤ 1 + 832/√(βK): true (my runs: ρ = 1 to 1e−15).

Numerical (own code, from the definitions; phases reduced modulo one exactly with integers before any evaluation;
50-digit series where stated, otherwise IEEE doubles on the exactly reduced fraction, per-term error < 1e−15, sums
by `math.fsum`). `B/out_grid.txt`: 14 values of N (8, 9, 10, 23/2, 16, 33, 64, 100, 257/2, 1000, 10007/3, 4096,
2^14, 2^16), six ξ (0, 1/3, −3/2, 7/2, 999/1000, −1/7; two for N > 1000), 22 pairs (u, v) (both axes and signs,
(±10, ±1), (±11, ±1), (±9, ±1), stationary points at t0 = 1/2, 5/9, 3/5, 5/8, 40/63, 2/3, (7, 7), (1, 1));
T = N/(16K)·{1, 1/2, 1/7, 1/1000} and T = 1/K; H ∈ {1, 2, 3, 4, 8, 16} (fewer at 2^14, 2^16), β = N/(16HK)·{1, 1/2,
1/10}. 6,952 `single` and 26,136 `estimate` cases, 5,104 of them also at 50 digits (largest difference from the
doubles 1.8e−15). No violation. H = 1 gives ρ = 1 to 1e−12 in every case. The window was checked against
1/2 ≤ t_j < 3/4 exactly at both ends in every case, and the reduced phase against T·P(t_j) in exact rationals at
the first and last three points of each case.

## 2. The object (question 2)

The phase is the record's: for P(t) = (t², t³), k·P′(t) = 2ut + 3vt² with k = (u, v), and 312's
`speed β u v t` = β(2ut + 3vt²) (printed). `wave` = exp(2πix) (printed). The sample is the record's: t_j = (j+ξ)/N,
W = `window ξ N (1/2) (1/4)` = Ico ⌈N/2 − ξ⌉ ⌈3N/4 − ξ⌉ = {j : 1/2 ≤ t_j < 3/4} (`mem_window`, printed), half-open,
any real ξ (the record: 0 ≤ ξ < 1). ρ = `response` = (1/#W)·Σ_W ‖block H (βP(t_j))/H‖², `block H x` =
Σ_{a<H} e(ax) (printed): the record's |H^(−1)Σ_{h<H} e(hβk·P′(t))|², averaged over the SAMPLE with Lean's division
(#W > 0 by `length`). The frequency is any integer pair with K = max(|u|, |v|) > 0 (K a real fixed by
`max |u| |v| = K`), not a shell; there is no b, m, D or vertex condition. It is not the record's average: the
record's is (1/|I|)∫_I dt.

## 3. Hypotheses (question 3), and which are stronger than needed

As printed for `estimate`: 8 ≤ N, 0 < β, 0 < K, 0 < H, 16(HβK) ≤ N, max |u| |v| = K, any ξ; `single`: 8 ≤ N,
0 < T, 0 < K, 16(TK) ≤ N, max |u| |v| = K; `saving` adds 0 < a, 1 ≤ aH, 1 ≤ a²(HβK). They hold together (the
notes' example). Stronger than needed:
- **N ≥ 8.** The three end statements hold for every N > 0: for N < 16 the step gives TK ≤ N/16 < 1 and the bound
  208·#W/√(TK) exceeds #W ≥ |S| (an empty window gives 0 ≤ 0; ρ = 0/0 = 0 in Lean). Used only for #W ≥ N/8 and
  μ ≤ 1/4. Mutant N < 8 (N = 7.99, 7, 11/2, 5, 4, 7/2, 2; windows of 0 to 2 points; step equality): holds,
  largest ratio to the bound 0.71 (room).
- **The factor 16.** It enters through |2u+6vt| ≤ 8K on [0,1] and |g| ≤ 1/2; on I = [1/2, 3/4) the true maximum is
  6.5K. Mutants: see §4 (factor 4 holds, factor 2 fails for `single`).
- **β > 0** in place of β ≠ 0: ρ(−β) = ρ(β) (conjugation); the bound with |β| holds; the literal Lean statement
  extended to β < 0 is false (√ of a negative is 0, 832/0 = 0, it would read ρ ≤ 1/H): ρ(β) = ρ(−β) exactly in 44 cases, and the
  literal reading fails in 16 of them. So negative β is
  only unproved in the mathematics, and excluded rightly in the Lean form.
- Not weaker: K > 0 is needed (u = v = 0 gives ρ = 1 > 1/H in Lean's reading); the step condition is needed (alias
  control); K = max is needed (K = min fails below).

The record's parameters (paper, outside the verdicts; claimed in issue 313, not refereed): see § Record.

## 4. Constants and mutants (question 4)

Largest measured ratios: |S|·√(TK)/#W = 2.896 against 208 (N = 1000, ξ = 0, (u, v) = (2, −1), T = N/(32K));
per lag |M_ℓ|·√(ℓβK)/#W = 3.001 (N = 4096, ξ = 1/3, (15, −8), H = 16); (ρ − 1/H)·√(HβK) = 4.141 against 832
(N = 4096, ξ = 1/3, (40, −21), H = 16, β at step equality, ρ = 0.881). The constants have room of about 70× and
200×. Mutants (`B/out_mutants.txt`; exact where marked):
- **Alias control** (the notes'): N = 2^20, ξ = 0, (1, 0), β = N/2, H = 8: the phase is an integer at every one
  of the 262,144 points (exact), ρ = 1; the bound without the step would be 0.53125. It violates 16HβK ≤ N
  (16HβK = 64N). Reproduced: **fails, as it must**.
- **Factor 16 → 8, 4**: largest `single` ratio 2.64 and 3.00, estimate ratio 2.54 and 2.78; no failure: **holds
  (room)**. **→ 2**: `single` FAILS exactly at N = 2^17, (±1, 0), T = N/2 (phase j + ξ times an integer, |S| = #W
  against the bound 0.8125·#W); `estimate` holds in my cases (3.27). **→ 1**: `single` fails (ratio 362);
  `estimate` FAILS exactly at N = 2^22, H = 2, β = N/2, (1, 0): ρ = 1 > 0.90625. So the factor needed lies in
  (2, 4] for `single` in these families; 16 is stronger than needed by up to a factor 4.
- **K → min(|u|, |v|)**: FAILS exactly: N = 2^21, (u, v) = (1, 12N), T = N/16, ξ = −1/36: e(TP(t_j)) =
  const·e(j²/4) at every point (exact), |S|/#W = 0.7071 > 208/√T = 0.5745.
- **Linear phase** P = (2u + 3v)t: FAILS exactly at (3, −2), N = 2^20, T = N/48: the phase is 0, |S| = #W >
  0.8125·#W. (The quadratic term is what keeps k·P′ from vanishing.)
- **Transition 10|v| = K** on both sides ((±10, ±1), (±11, ±1), (±9, ±1), (20, 2), (21, 2), (19, 2)), step
  equality: largest ratio 0.371: holds.
- **N just below 8**: holds (§3).
- **`saving` with aHβK ≥ 1 in place of a²HβK ≥ 1**: FAILS: N = 2^22, H = 2^17, a = 1/H, β = 5/27, (−9, 5)
  (stationary point 3/5, βP(3/5) = −1): ρ = 0.008839 > 833a = 0.006355 (closed form sin²(πHx)/(H sin πx)², checked
  against direct sums to 6e−17; doubles on exact reductions). My prediction from the stationary-phase integral
  (ρ ≈ 3.2/√H) was 0.0088.
- **1/H dropped**: FAILS exactly: H = 1 gives ρ = 1 > 832/√(βK) = 0.8125 at βK = 2^20, N = 2^24.
- **Negative β**: only unproved in the mathematics (ρ is even in β); the Lean form fails (§3).

## 5. The rules of claim 311 (question 5)

Read with `gh issue view 311` (closed as delivered by the coordinator). One by one:
1. Regime N ≥ 8, K > 0, β > 0, 16HβK ≤ N: met (exactly the hypotheses).
2. An absolute constant times (ℓβK)^(−1/2) at lag ℓ, from C4.72 and C4.73: met (`moment_bound`, 208, from
   `first_derivative` and `small_span`).
3. O(a) for the response when H ≥ 1/a and HβK ≥ a^(−3), 0 < a ≤ 1: met and wider (`saving` needs a²HβK ≥ 1, implied
   by HβK ≥ a^(−3) when a ≤ 1; constant 833).
4. Record parameters kept separate: met (notes' scope; issue 313).
5. Kill checks (signed axes, |v| near and at K/10, stationary point, negative shift, ℓ = 1 and H − 1, small
   oscillation, exact boundaries, aliased linear example): met in `check.py` as read, and re-done in my own runs.
6. Direct squared means against the lag expansion including H = 1, and the cutoff boundary: met (mine: H = 1 to 16,
   step equality).
7. Stop if the averaging costs a logarithm or a power, needs a continuous average, or needs scale restrictions
   beyond the record: none occurs (Σℓ^(−1/2) ≤ 2√H; sample only; the step condition holds at the record's sizes on
   paper, § Record).
8. No initial translation or final assembly: met.

## 6. Contributed controls (question 6)

`check.py` read, not run. Its 576 small cases = 4 (N, ξ) × 12 (u, v) × 4 H × 3 scales; its 432 left hits =
3 × 144 (exact t = 1/2 at (8, 0), (55, −3/2), (128, −2); not at (257/2, 1/7)): counts confirmed by hand. Its large
case: reproduced (below, § Sizes). Its alias control: reproduced exactly (§4). Its maximum difference 4.44e−16 is a floating detail of its own run, not
reproduced; mine is in §1.

## 7. Differences from the recorded text (question 7)

- Sample mean in place of (1/|I|)∫_I dt: **different object** (narrower in that it is the sampled one; it is the
  one 310 ends with).
- Per frequency bound 1/H + 832/√(HβK) in place of O(a + (1 + βK′)/(aβK′H)): **explicit constant**, different
  shape (square-root saving in HβK).
- New hypotheses 16HβK ≤ N (for every K used) and N ≥ 8: **narrower** (the record's integral needs none).
- `saving`'s a²HβK ≥ 1, aH ≥ 1 in place of "Hβ ≥ b^(−γi)/2 and m ≥ 100γi − 1": **explicit constant**, generic a.
- Any integer pair with K > 0 in place of K′ = |k|∞ > b^(m/3): **wider**.

## 8. What it stands beside in §3's sixth paragraph, and what it is not

The sixth paragraph bounds, for each k with K′ > b^(m/3) and a = b^(−γi), the INTEGRAL average
(1/|I|)∫_I |p_k(t)|² dt by removing the set where |2u+6vt| < aK′ (length O(a)), changing variables to βk·P′(t) and
using that the Fejér mean has integral 1/H per period: O(a + (1+βK′)/(aβK′H)) = O(b^(−γi)), using Hβ ≥ b^(−γi)/2
and m ≥ 100γi − 1. 312 bounds the SAMPLE mean ρ_k by exponential sums at each lag, bypassing the integral, the
removed set, the change of variables, and (with 310) the unfreezing and the weights w/|I| of the fourth paragraph.
It creates obligations the record does not have: 16HβK ≤ N for every frequency used, N ≥ 8, and aH ≥ 1,
a²HβK ≥ 1. It is not display (6), not the sum Σ_k |F̂(k)|²ρ_k, not the low modes (fifth paragraph), not (5), not
the translation of the sample (third paragraph).

ρ of `estimate` is the `Lumen.Sampled.response` of 310 at k = (u, v): 310's `response H N ξ β k` = `realAvg` over
the same `window ξ N (1/2) (1/4)` of ‖`pulse H β t k`‖², `pulse` = `block H (β·slope k t)`/H with
`slope k t` = k₁(2t) + k₂(3t²), so β·slope (u, v) t = `speed β u v t`. The optional example states exactly this
(310's response ≤ 833a under `saving`'s hypotheses) and proves it by unfolding; it adds only that identification,
no sum over k. Compile log: `Example312` exit 0, no warning.

## Record (paper check of the hypotheses at §1's parameters; outside the verdicts)

At step i: m = ⌊ci⌋, β = b^(i−m)/N, H = ⌊b^(−γi)/β⌋, D = ⌈b^(m+γi)⌉, a = b^(−γi), frequencies k with
b^(m/3) < |k|∞ ≤ D (the record's F has |k|∞ < D; C4.85's `poly D` has ≤ D). From §1: N ≥ b^((1−c+6γ)d), i ≤ d,
β ≤ b^(−5γi) (asserted in §1; it follows from N ≥ b^((1−c+6γ)d) when γi ≥ 1).
- N ≥ 8, β > 0, K > 0: immediate.
- 16HβK ≤ N for every K ≤ D: HβK ≤ b^(−γi)(b^(m+γi) + 1) ≤ b^m + 1, and 16(b^m + 1) ≤ 32b^(cd) ≤ b^((1−c+6γ)d)
  as (1 − 2c)d > d/2 ≥ 50 gives b^((1−2c)d) ≥ 32: holds.
- aH ≥ 1: H ≥ b^(−γi)/β − 1 ≥ b^(4γi) − 1, so aH ≥ b^(3γi) − b^(−γi) ≥ 1.
- a²HβK ≥ 1 for K > b^(m/3): Hβ ≥ b^(−γi) − β ≥ b^(−γi)/2 (§3's own "Hβ ≥ b^(−γi)/2"), so
  a²HβK ≥ b^(m/3 − 3γi)/2 ≥ b^((91γi − 1)/3)/2 ≥ 1, using m ≥ ci − 1 > 100γi − 1 (c > 100γ).
- Hence on paper ρ_k ≤ 833·b^(−γi) for every k of the high range; `estimate` itself gives the sharper
  ρ_k ≤ 2b^(−4γi) + 832√2·b^(γi/2 − m/6). All of this is on paper; it is claimed in issue 313.

## Sizes

`single` is below the trivial bound #W iff TK > 208² = 43,264, so N > 692,224. `estimate` is below one iff H ≥ 2
and HβK > (832/(1 − 1/H))² (H = 2: 2,768,896, so N > 44,302,336; H → ∞: 692,224, N > 11,075,584). `saving` is
below one iff a < 1/833, so H ≥ 834 and HβK ≥ 833² = 693,889, N ≥ 11,102,224. At the record's sizes (b ≥ 500,010,
i ≥ 50,001) all hold with enormous room. The notes' example, re-derived with my own code on the M4
(`B/out_example.txt`): N = 2^25, ξ = 0, H = 4, β = 2^19/9, (−9, 5), 16HβK = N exactly; #W = 8,388,608;
ρ = 0.248923146623 (direct; lag identity agrees to 2.8e−17; 4,000 points re-done at 50 digits, per-point
difference ≤ 2.2e−16); bound 0.824524259714. Normalised lags |M_ℓ|/#W = 3.02e−3, 2.14e−3, 1.75e−3 against
208/√(ℓβK) = 0.287, 0.203, 0.166 (all below one, as the notes say). Both notes' figures agree to all digits given.

## 9. Dependence (assignment (j))

Imports: `NVWindow` (C4.76), `SDGrid` (C4.73), `FJSums` (C4.74); nothing of C4.77 to C4.89, nothing of 310 (the
example only). Used, as printed in `Check312.log`:
- C4.72 (`Lumen.KL`): `wave`, `speed`, `bend`, `point`, `between` (definitions); `unit_wave` (in `single`, TK ≤ 1);
  `first_derivative` with h = 1, r = l, F = `signal`, g = `rate`, a = 0 or −1, δ = TK/N (0 < δ ≤ 1/2), continuity
  from differentiability, monotone `rate` (`ordered`) — in `shallow`.
- C4.73 (`Lumen.Second`): `grid` (definition), `speed_deriv` (in `derivative`), `small_span` with μ = TK/(4N²),
  |h| = 6T|v|/N² ≥ μ from 10|v| ≥ K, range difference ≤ 1 from `rate_bound` — in `curved`.
- C4.74 (`Lumen.Fejer`): `block`, `moment` (definitions), `total` (in `mean_square`, H > 0), `reciprocal_sum`
  (in `lag_sum`).
- C4.76 (`Lumen.NearVertex`): `window`, `sample` (definitions), `mem_window` (in `reindex`, N > 0), `window_card`
  (in `length`, N > 0, w = 1/4).
Attribution slips in the assignment (not in the PR): `grid` is `Lumen.Second.grid` (C4.73), `point` and `between`
are `Lumen.KL` (C4.72), `speed_deriv` is `Lumen.Second` (C4.73). If the theorems of C4.72 were withdrawn (definitions kept), `shallow`,
`single` and everything after it fall (`curved`, `length`, `lag_sum`, `mean_square` stand); without C4.73, `curved` and all after
`single` fall; without C4.74, `lag_sum`, `mean_square`, `estimate`, `saving` fall; without C4.76, `length`,
`reindex` and all after fall. `derivative` … `strip` need only the definitions.

## Compile

Report `compile-2026-12-31c/REPORT.md` not present at my one listing; its logs were
there: every 312 module, `Check312` and `Example312` exit 0, no warning, axioms propext, Classical.choice and
Quot.sound only. The report appeared later (coordinator's notice) and I read it once: its printed statements and
its "no differences from the notes" agree with my reading.

## 8'. What the record may state (question 8)

In Lean (contributed, pull request 312, compiled unmodified, checked twice): for real N ≥ 8, any real ξ, integers
u, v with K = max(|u|, |v|) > 0, the sample t_j = (j + ξ)/N in [1/2, 3/4) and P(t) = 2ut + 3vt²,
|Σ_j e(TP(t_j))| ≤ 208·#W/√(TK) when T > 0 and 16TK ≤ N; and for integers H ≥ 1 and β > 0 with 16HβK ≤ N the
SAMPLE mean ρ of |H^(−1)Σ_{h<H} e(hβP(t_j))|² is at most 1/H + 832/√(HβK), hence at most 833a when a > 0, aH ≥ 1
and a²HβK ≥ 1; ρ is the response of pull request 310 at k = (u, v). It must not say: that display (6), the
integral of the sixth paragraph, the sum over frequencies, the low modes, (5) or the transfer estimate is in Lean,
or that the record's parameters meet the hypotheses in Lean (paper only; issue 313); conjecture 4 is open.

## 9'. Anything that should stop the recording (question 9)

Nothing. Points for the record's wording: the statements are about the sample mean, not (6); the step condition
and the conditions on a are hypotheses here and verified for the record's parameters only on paper (issue 313).

## Rule breaches of my own

The grid mode first stopped on an error of my program (a comparison of a tuple with `None` when recording the
largest difference); corrected and run once more in the foreground (24 s, busy count 0 before). The error log was read with the
home path masked, overwritten by the rerun and deleted on the M4 with the empty logs; nothing of it copied here.
Nothing of mine runs on ivory or the M4.
