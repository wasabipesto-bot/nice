# PR 312 (`contrib/lumen/high-lags/`, claim 311), referee A

Written 2026-12-31 (started 17:52 UTC, report at 17:58 UTC by `date -u`). Method A: notes and the seven Lean sources
read line by line (357 lines), each step re-derived by hand; the notes' large example and alias control recomputed
with my own program (`A/example.py`, output `A/example.out`, exact integer phase reduction on the M4). **Lean not
compiled by me.** `FIRST.md` was written before the proofs were read.

## Verdict

**PROVED AS STATED**, all sixteen theorems, reading the sources (no error, no gap, no counterexample found). No
statement is the sixth paragraph of C4.37 §3: they bound a mean over the SAMPLE, by a different method, under a step
condition 16HβK ≤ N that the record lacks. That condition and the conditions on a hold at the record's parameters,
checked on paper below and outside the verdicts.

**Compile report.** I listed `compile-2026-12-31c/` once, when my reading of the Lean was done (17:54 UTC folder
stamp). It held only empty `eventeo/` and `logs/` folders: no `REPORT.md`, no `Check312.log`. My reading is not
compared with the printout. I did not wait for it.

**Scan (brief, rule 5)** over the seven modules and the notes' Lean block: no `#eval`, `run_cmd`, `IO`, `unsafe`,
`initialize`, `implemented_by`, `extern`, `elab`, `macro`, `syntax`, `native_decide`, `sorry`, `admit`, `axiom` or
`opaque`, and no `set_option`, `instance` or `attribute`. Imports: `NVWindow`, `SDGrid` (`HLShape`), `FJSums`
(`HLSingle`), and the chain inside the folder. Nothing of C4.77–C4.89 is imported, and nothing of 310. My count of
the sources is 16 theorems (4 + 3 + 1 + 2 + 2 + 2 + 2) and 4 definitions (`rate`, `signal`, `W` (an `abbrev`),
`response`), as the assignment says. `check.py` and `reproduce.sh` were read, not run. They only compute or compile
(the cache fetch sits under `GET_CACHE`), and nothing in them is out of place.

## 1. Each statement (question 1): what it says, and the check

Notation, from the sources: t = `grid ξ N x` = (x+ξ)/N (`Lumen.Second.grid`); `bend u v t` = 2u+6vt and
`speed T u v t` = T(2ut+3vt²) (`Lumen.KL`); `signal` = speed T u v (grid ξ N x), the phase T·P(t) as a function of
the index x; `rate` = (T/N)·bend(grid x) = g(x); `W N ξ` = `window ξ N (1/2) (1/4)` = Ico ⌈N/2−ξ⌉ ⌈3N/4−ξ⌉
(`Lumen.NearVertex`); `sample ξ N j` = (j+ξ)/N; `wave x` = exp(2πix); `block H x` = Σ_{a<H} wave(a·x);
`moment s f h` = Σ_{i∈s} wave(h·f i); `Lumen.HighLag.response H N ξ β u v` =
(Σ_{j∈W} ‖block H (speed β u v t_j)/H‖²)/#W, with real division.

- `derivative`: HasDerivAt signal (rate x) x. Chain rule: speed_deriv gives T·bend(t), times d(grid)/dx = 1/N, so
  g(x) = T(2u+6vt)/N. Sound.
- `curvature`: HasDerivAt rate (T·6v/N²) x. Sound (g′ = 6Tv/N², constant in x).
- `ordered` (T > 0, N > 0, any set s): rate is MonotoneOn s if v ≥ 0 and AntitoneOn s if v ≤ 0. Sound.
- `limits` (max(|u|,|v|) = K, t ∈ [0,1]): |2u+6vt| ≤ 2K+6K = 8K, and |6vt| ≤ 6|v|. Sound.
- `rate_bound` (T, N > 0, 16TK ≤ N, grid x ∈ [0,1]): |g| ≤ (T/N)·8K ≤ 1/2. Sound, with equality possible.
- `strip` (also 10|v| < K, grid ∈ [0,1] on `between l 1 n` = the open (l, l+n−1)): there is an integer z with
  z + TK/N ≤ g ≤ z + 1 − TK/N on the open span. Check: |v| < K/10 < K forces |u| = K. If u ≥ 0, u = K and
  2u+6vt ≥ 2K − 6|v| > 1.4K ≥ K, so g ≥ TK/N; also g ≤ 1/2 ≤ 1 − TK/N because TK/N ≤ 1/16. Take z = 0. If u ≤ 0,
  u = −K, g ≤ −TK/N and g ≥ −1/2 ≥ −1 + TK/N. Take z = −1. Room: 1.4K against K at the low end, and TK/N ≤ 1/16
  against 1/2 at the high end. Sound.
- `shallow` (also TK ≥ 1): |Σ_{j<n} e(signal(l+j))| ≤ 26N/√(TK). This is `first_derivative` of C4.72 with
  δ = TK/N, h = 1, r = l, a = z, F = signal, g = rate. Its hypotheses are all discharged: 0 < δ; δ ≤ 1/2 (in fact
  ≤ 1/16); 0 < h; ContinuousOn on the closed [l, point l 1 (n−1)], since signal is differentiable everywhere;
  HasDerivAt on the open span (`derivative`); the strip (`strip`, with h·g = 1·g); monotone or antitone on the open
  span (`ordered`). Then 2/(πδ) = 2N/(πTK) ≤ 2N/(π√(TK)) ≤ 26N/√(TK) for TK ≥ 1, using √(TK) ≤ TK and π ≥ 2. The
  room is a factor 26π/2 ≈ 41. Sound.
- `curved` (8 ≤ N, 16TK ≤ N, K > 0, K ≤ 10|v|, equality included): the same sum is ≤ 26N/√(TK). This is
  `small_span` of C4.73 with μ = TK/(4N²), r = l, F = signal, g = rate, h = const 6Tv/N². Its hypotheses: 0 < μ;
  μ ≤ 1/4 ⇔ TK ≤ N², which holds because TK ≤ N/16 ≤ N²; continuity; F′ = g and g′ = h on the open span;
  μ ≤ |h| ⇔ K/4 ≤ 6|v|, true since K ≤ 10|v| gives K/4 ≤ 2.5|v| (room 2.4); the range condition g(x) − g(y) ≤ 1
  holds because both lie in [−1/2, 1/2] (`rate_bound`). Then 13/√μ = 13·2N/√(TK) = 26N/√(TK) exactly. v may have
  either sign (only |v| enters). A stationary point inside the span is allowed, since `small_span` makes no sign
  assumption on g. Sound.
- `length` (N ≥ 8, any ξ): N ≤ 8·#W and 0 < #W. From `window_card` (|#W − N/4| < 1): #W > N/4 − 1 ≥ N/8 ⇔ N ≥ 8.
  At N = 8 we get #W > 1, so #W ≥ 2. Non-integral N is fine. Sound.
- `reindex` (N ≥ 8): with l = ⌈N/2 − ξ⌉, grid x ∈ [0,1] for every x in the open (l, l+#W−1), and Σ_{j∈W} e(speed T
  u v (t_j)) = Σ_{j<#W} e(signal(l+j)). Check: l and l+#W−1 lie in W, so their times are in [1/2, 3/4) by
  `mem_window`, and every x between them has (x+ξ)/N ∈ (1/2, 3/4). The bijection j ↦ j − l and its inverse are
  exact, and grid(l+i) = sample(l+i). Sound. (There is no point beyond the last sample: the open span ends at the
  last index.)
- `single` (N ≥ 8, T > 0, K > 0, 16TK ≤ N, max = K, any ξ): ‖Σ_{j∈W} e(T·P(t_j))‖ ≤ 208·#W/√(TK). If TK ≥ 1,
  `reindex` and then `shallow` or `curved` give 26N/√(TK) ≤ 208#W/√(TK), since N ≤ 8#W. If TK ≤ 1, the trivial
  bound gives #W ≤ 208#W/√(TK). Sound.
- `moment_bound` (also β > 0 and 16HβK ≤ N; j ∈ [1, H)): ‖moment W (βP(t_·)) j‖ ≤ 208#W/√(j·βK). Check:
  j·speed β = speed (jβ), and 16jβK ≤ 16HβK ≤ N. Then `single` at T = jβ. Every lag 1 ≤ ℓ < H meets the step
  condition. Sound.
- `lag_sum` (generic: H > 0, L > 0, C ≥ 0, finite s, real f, ‖M_j‖ ≤ C#s/√(jL) for 1 ≤ j < H): Σ_{1≤j<H} ‖M_j‖ ≤
  2C#sH/√(HL). Check: Σ C#s/√(jL) = (C#s/√L)·Σ j^(−1/2) ≤ (C#s/√L)·2√H = 2C#sH/√(HL). Sound.
- `mean_square` (also #s > 0): (Σ_{i∈s} ‖block H (f i)/H‖²)/#s ≤ 1/H + 4C/√(HL). Check: `total` gives
  Σ‖block‖² = #sH + 2Σ_{1≤j<H}(H−j)Re M_j. Then (H−j)Re M_j ≤ (H−j)‖M_j‖ ≤ H‖M_j‖ (H − j ≥ 0), so the sum is at
  most #sH + 4C#sH²/√(HL); divide by #sH². At H = 1 the lag set is empty and the result is 1 ≤ 1 + …. Sound.
- `estimate` (N ≥ 8, β > 0, K > 0, H > 0, 16HβK ≤ N, max = K, any ξ): response ≤ 1/H + 832/√(HβK). This is
  `mean_square` with s = W, f = βP(t_·), L = βK and C = 208 (#W > 0 from `length`, the lag bounds from
  `moment_bound`), and 4·208 = 832. Sound.
- `saving` (also a > 0, aH ≥ 1, a²HβK ≥ 1): response ≤ 833a. Check: 1/H ≤ a; √(a²HβK) = a√(HβK) ≥ 1, so
  832/√(HβK) ≤ 832a. Sound.

**Constants re-derived (question 4).** 13 is recorded (C4.73: 1 + (V+2)·4/√μ at V = 1, with √μ ≤ 1/2). Then
26 = 2·13, because √μ = √(TK)/(2N). Then 208 = 8·26, from N ≤ 8#W. Then 832 = 4·208, with one factor 2 from the
lag identity and one from Σℓ^(−1/2) ≤ 2√H. Finally 833 = 832 + 1. The shallow case alone would give 2/π·8 < 6
instead of 208. My own `A/example.out` gives a measured ratio |M_ℓ|√(ℓβK)/#W ≈ 2.19 (ℓ = 1, 2, 3) against 208, and
(ρ − 1/H)√(HβK) = −1.56 against 832.

**Hypotheses stronger than needed (none false, none vacuous: all hold together, e.g. in the example).**
- The factor 16. The strip case needs only (2K + 6|v|)T/N ≤ 1 − TK/N, i.e. about 3.6TK ≤ N. The curved case needs
  μ ≤ 1/4 and a range diameter ≤ 1. Over [1/2, 3/4) the range of g has diameter 1.5T|v|/N, so a much smaller
  factor would do.
- `limits` works on [0, 1] (8K), while the sample lies in [1/2, 3/4) (6.5K would do).
- The threshold 10: any value between 3 and 24 works, since the strip case needs |v| < K/3 and the curved case
  needs |v| ≥ K/24.
- N ≥ 8 is used only to get #W ≥ N/8 (and N > 0 elsewhere).
- 16HβK ≤ N where 16(H−1)βK ≤ N would serve the lags; at H = 1 no step condition is needed.
- β > 0: by conjugation, ρ(−β) = ρ(β), so negative β is only unproved, with |β| in place of β. The Lean form
  must exclude it, because √ of a negative number is 0 in Lean and the bound would then read 1/H.

## 2. The object (question 2), and what it stands beside (point (a))

The same objects as the record: e(x) = exp(2πix); the same sample t_j = (j+ξ)/N on the half-open [1/2, 3/4)
(any real ξ: wider than the record's 0 ≤ ξ < 1); k·P′(t) = 2ut + 3vt² for P = (t², t³); the same Fejér average
H^(−1)Σ_{h<H} e(hβ k·P′(t)). **Different:** the average over t. The record's sixth paragraph bounds
(1/|I|)∫_I |p_k(t)|² dt, by removing a set of length O(a) where |2u+6vt| < aK′ and changing variables
y = βk·P′(t) on at most two intervals. `estimate` bounds the SAMPLE mean ρ = (1/#W)Σ_{j∈W}|p_k(t_j)|². It does so
by the exact lag identity (C4.74 `total`) and, at every lag ℓ, by a sum bound for the quadratic phase ℓβP(t) in
the index j (C4.72 in the strip case, C4.73 across the stationary point). No continuous average and no change of
variables appear.

**Is ρ the response of 310?** Yes, by the definitions as written. `Lumen.Sampled.response H N ξ β k` =
`realAvg N ξ (t ↦ ‖pulse H β t k‖²)`, with `realAvg` = (Σ over `window ξ N (1/2) (1/4)` of f(sample ξ N j))/#window
(real division), and `pulse H β t k` = `block H (β·slope k t)/H`, where slope k t = k₁·2t + k₂·3t². So
β·slope (u,v) t = speed β u v t by `ring`, and the two definitions agree term by term. The notes' optional example
shows exactly this: under the hypotheses of `saving`, `Lumen.Sampled.response H N ξ β (u,v) ≤ 833a`. That is all it
adds: one frequency at a time. It sums nothing over k and uses nothing of 310's other statements. Whether it compiles
is not known to me (no report).

**What the sampled statements replace, bypass, and create.** They replace, in a sampled route that starts at 310's
`swap` (Σ_k|a_k|²ρ_k), the per-mode estimate of the sixth paragraph: ρ_k ≤ 833·b^(−γi) in place of "each integral
average is O(b^(−γi))". They bypass the fourth paragraph's continuous unfreezing, the replacement of Pr(J) by w/|I|
(cost O(1/(Nw))), the integral in (6), the length-O(a) exceptional set and the change of variables. They create
obligations the record does not have: the step condition 16HβK ≤ N for every high K up to the degree, N ≥ 8, β > 0,
aH ≥ 1 and a²HβK ≥ 1. They are not (6), not the sum over frequencies with Σ|F̂|² ≤ 4, not the low modes (fifth
paragraph), not (5), not the translation of the sample. The assembly is claimed in issue 313 and not refereed here.

**Shape against the record.** The record's (1 + βK′)/(aβK′H) = 1/(aH) + 1/(aβK′H) needs a²H ≳ 1 and a²HβK′ ≳ 1.
`saving` needs aH ≥ 1 (weaker) and a²HβK ≥ 1 (the same).

## 3. Hypotheses at the record's parameters (question 3; paper check; outside the verdicts)

Record §1: 0 < c < 1/4, 100γ < min(c, 1−4c), T = ⌈100/γ⌉ ≤ i ≤ d ≤ b/10, N ≥ b^((1−c+6γ)d), m = ⌊ci⌋, R_* = b^(i−m),
β = R_*/N, D = ⌈b^(m+γi)⌉. §3: H = ⌊b^(−γi)/β⌋, a = b^(−γi), K′ > b^(m/3). Then γi ≥ 100 and γ < 1/500, so
i ≥ 50,001 and b ≥ 500,010.
- N ≥ 8: N ≥ b^((1−c)i) ≥ 2^(37500). Holds.
- β > 0: β = b^(i−m)/N. Holds.
- H ≥ 1: β ≤ b^(i−m−(1−c+6γ)i) = b^(ci−m−6γi) ≤ b^(1−6γi) ≤ b^(−5γi) (because ci − m < 1 and γi ≥ 1; this is
  §1's "β ≤ b^(−5γi)"). So b^(−γi)/β ≥ b^(4γi) ≥ 1. Holds.
- 16HβK ≤ N for every 1 ≤ K ≤ D: Hβ ≤ b^(−γi) and K ≤ D ≤ 2b^(m+γi), so 16HβK ≤ 32b^m ≤ 32b^(ci). And
  N/(32b^(ci)) ≥ b^((1−2c)i)/32 ≥ b^(i/2)/32 ≥ 1. Holds, with enormous room (also for K ≤ 2D: 64b^m).
- aH ≥ 1: H > b^(−γi)/β − 1 ≥ b^(4γi) − 1, so aH > b^(3γi) − b^(−γi) ≥ 1. Holds.
- a²HβK ≥ 1 for K > b^(m/3): Hβ > b^(−γi) − β ≥ b^(−γi)/2 (§3's "Hβ ≥ b^(−γi)/2"), so
  a²HβK > b^(m/3−3γi)/2. With m ≥ ci − 1 > 100γi − 1 (§3's "m ≥ 100γi − 1"), m/3 − 3γi > (91γi − 1)/3 ≥ 3033 >
  log_b 2. Holds.
So on paper, throughout §1's range, ρ_k ≤ 833·b^(−γi) ≤ 833·b^(−100) for every k with b^(m/3) < |k|∞ ≤ D. None of
this is in Lean, and it is claimed in issue 313.

## 4. Sizes (point (h)), and the notes' example

Each statement holds on its displayed hypotheses (N ≥ 8, and so on); none names a record parameter.
- `single` beats the trivial #W iff TK > 208² = 43,264, so only from N > 16·43,264 = 692,224 on. (Its inner
  26N/√(TK) beats #W ≈ N/4 from TK > 104².)
- `estimate` < 1 iff H > 1 and HβK > (832H/(H−1))² (the notes' condition; correct). With 16HβK ≤ N this needs
  N > 16·(832H/(H−1))² > 16·832² = 11,075,584 (at H = 2: N > 44,302,336; at N = 2^25: H ≥ 3).
- `saving` < 1 needs a < 1/833, hence H > 833, HβK ≥ 833² and N ≥ 16·833² = 11,102,224.
- At the record's sizes: 833·b^(−γi) ≤ 833·500,010^(−100).

**Example, re-derived.** N = 2²⁵, ξ = 0, H = 4, β = 2¹⁹/9, (u, v) = (−9, 5), so K = 9, HβK = 2²¹ and 16HβK = 2²⁵ = N
(equality). The stationary point is −u/(3v) = 3/5 ∈ [1/2, 3/4), and 10|v| = 50 ≥ 9, so every lag is in the curved
case. Bound: 1/4 + 832/√(2²¹) = 1/4 + 13√2/32 = 0.8245242597141 (by hand; it matches the notes). Measured by my own
code: #W = 2²³ = 8,388,608 (t from 1/2 to 3/4 − 2^(−25)); ρ = 0.2489231466226 directly, the same by the lag identity
(difference 2.8e−17); error per normalised mean ≤ 3e−15 (phases reduced exactly modulo 9·2³¹). These match the
notes' 0.2489231466. The lag bounds 208/√(ℓ·2¹⁹) are 0.2873, 0.2031, 0.1659, all below one, as the notes say.

## 5. Dependence (point (j)): exactly what is used

- C4.72, `Lumen.KL`. Definitions: `wave`, `speed`, `bend`, and also **`point` and `between`** (KLMean; they are
  C4.72's, not C4.73's as the assignment lists them; C4.73 uses them as `KL.point`, `KL.between`).
  `first_derivative` (in `shallow`: all seven hypotheses discharged, listed in §1). `unit_wave` (the trivial case
  of `single`).
- C4.73, `Lumen.Second`. **`grid`** (SDGrid; it is `Lumen.Second.grid`, not `Lumen.NearVertex.grid`).
  **`speed_deriv`** (SDGrid, C4.73, not C4.72; in `derivative`, no hypotheses). `small_span` (in `curved`: all six
  hypotheses discharged).
- C4.74, `Lumen.Fejer`. `block`, `moment`, `total` (0 < H), `reciprocal_sum` (no hypotheses).
- C4.76, `Lumen.NearVertex`. `window`, `sample`, `mem_window` (0 < N), `window_card` (0 < N, w = 1/4 > 0).
- Nothing of C4.77–C4.89, and nothing of 310 (only in the optional example).
- If a statement were withdrawn, what would stand:
  - Without C4.72's `first_derivative`: `shallow`, `single` and all later statements fall. `lag_sum` and
    `mean_square` stand, as do the four shape facts, `strip`, `curved`, `length` and `reindex`.
  - Without C4.73: every statement through `derivative` falls, i.e. `derivative`, `shallow`, `curved` and all
    later ones. `curvature`, `ordered`, `limits`, `rate_bound`, `strip`, `length`, `reindex`, `lag_sum` and
    `mean_square` stand.
  - Without C4.74: `lag_sum`, `mean_square`, `estimate` and `saving` fall. `single` and `moment_bound` stand.
  - Without C4.76: `length`, `reindex`, `single` and all later ones fall. `lag_sum` and `mean_square` stand.

## 6. The claim's rules (issue 311)

- Regime N ≥ 8, K > 0, β > 0, 16HβK ≤ N: met. This is exactly the hypothesis list.
- Absolute constant times (ℓβK)^(−1/2) at lag ℓ, using C4.72 and C4.73: met (208, `moment_bound`).
- O(a) when H ≥ 1/a and HβK ≥ a^(−3), 0 < a ≤ 1: met, and wider. a²HβK ≥ 1 follows from HβK ≥ a^(−3) when a ≤ 1.
- Record parameters kept separate: met (Scope paragraph; issue 313).
- Kill checks:
  - Read in `check.py`, not run: signed axes; |v| at and near K/10 ((10, ±1) at equality, (11, −1), (9, −1));
    stationary points at 3/5 and at both ends ((3, −2) at 1/2, (−9, 4) at 3/4); negative shifts; ℓ = 1 and H − 1
    (all lags); scale 1/100,000; exact left endpoints (3 of the 4 grids, so 432 of 576 cases, as stated); H = 1;
    equality in the step condition.
  - Reproduced by me: the alias control (`A/example.out`).
- Stop rules:
  - No logarithm, and no extra power of the frequency: met.
  - The mesh is not replaced by a continuous average: met.
  - Scale restrictions beyond the record: a new restriction (the step condition) is added, but it holds at the
    record's parameters on paper (§3). Met on paper only.
- No translation or assembly claimed: met.

## 7. Contributed controls (question 6)

- Reproduced with my own code, number by number:
  - The large example: #W, ρ, the bound, the lag bounds below one, the stationary point 3/5, equality in the step
    condition.
  - The alias control (N = 2²⁰, (1, 0), ξ = 0, β = N/2, H = 8): the phase equals j exactly at all 262,144 points,
    so ρ = 1. The bound without the step condition is 17/32 = 0.53125. It violates 16HβK ≤ N (2²⁶ > 2²⁰).
- Not reproduced: the 576 small cases and their maximum difference 4.44e−16 (method B's ground).

## 8. Differences from the recorded text (question 7)

- Mean over the sample in place of the normalised integral over I: **different object (narrower route).** It
  serves a sampled (6), not (6).
- Step condition 16HβK ≤ N, N ≥ 8, β > 0: **narrower** (absent from the record; met at its parameters on paper).
- Frequencies: any K = |k|∞ > 0, not only K′ > b^(m/3); any real ξ: **wider.**
- aH ≥ 1 in place of the a²H ≳ 1 implicit in the record's bound: **wider.**
- 833a, 832, 208: **explicit constants** for the record's O(·).
- No error found.

## 9. What the record may state (question 8), and what stops it (question 9)

**May state** (given a clean compile and given C4.72, C4.73, C4.74, C4.76):

> For real N ≥ 8, any real ξ, integers u, v with K = max(|u|, |v|) > 0, real β > 0 and an integer H ≥ 1 with
> 16HβK ≤ N, the mean over the sample points t_j = (j+ξ)/N of [1/2, 3/4) of |H^(−1)Σ_{h<H} e(hβ(2ut_j + 3vt_j²))|²
> is at most 1/H + 832/√(HβK), and at most 833a when a > 0, aH ≥ 1 and a²HβK ≥ 1. At one lag,
> |Σ_j e(T(2ut_j + 3vt_j²))| ≤ 208·#W/√(TK) for T > 0 and 16TK ≤ N.
>
> This is a sampled bound offered in place of the per-mode estimate of the sixth paragraph of C4.37 §3. It equals
> `Lumen.Sampled.response` of pull request 310 at k = (u, v) on paper. The hypotheses at the record's parameters
> are checked on paper only (claimed, issue 313).

**Must not state:**
that the sixth paragraph, the integral in (6), display (6), the high-mode sum, the unfreezing, (5) or (1) is in Lean;
that the record's parameters meet the hypotheses in Lean; anything about conjecture 4, which remains open.

**Anything that should stop the recording:** nothing in the mathematics. Before recording, the compile report
(not present when I looked) must show the sixteen statements as read here, with standard axioms only.

## Own conduct

Computed only on the M4 (one foreground run under four minutes, nice 19, busy count 0); wrote only in `pr312/A/` and
here. Nothing of mine is left running on ivory or the M4. No harness refusals. `pr312/B/`, `CHECK-B.md`, `pr310/` unread.
