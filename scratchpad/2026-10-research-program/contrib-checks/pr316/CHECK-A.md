# Check A of pull request 316 (`sample-shift`, claim 315), referee A, written 06:10 UTC 2027-01-01

**Verdict: PROVED AS STATED** (all 21 theorems, by reading every line of the seven modules and re-deriving each
step; Lean not compiled by me). No error, no gap, no hypothesis that nothing satisfies. The end statement
`compare` is the chain of sentences of the third paragraph of C4.37 §3 from "Average the grid expression" to
"it remains to bound E_t G(t)A(t, z(t))", for the finite construction and with explicit constants; `translation`
is the same at the record's parameters. Differences from the record are "explicit constant" or "wider" (listed in
Q7); one is "weaker but sufficient" (the Taylor term is coarsened to 40π·b^(−γi) in `translation`).
Conjecture 4 is OPEN; nothing here decides it.

Files: `A/FIRST.md` (written before the proofs were read); `A/exact_checks.py` + `.out` (Fractions);
`A/controls_counts.py` + `.out` (exact); `A/sample_search.py`, `A/sample_search_large.py` + `.out` (exact sample,
floors and strips; exponentials in double precision; run on the M4, about 11 s each, outputs copied here).
Scan of the seven `.lean` files for the brief's rule-5 words: no hit. `reproduce.sh` and `check.py` read, not
run: they compute and build only (a temporary folder, `lake exe cache get` under `GET_CACHE`, `check.py`).

## Q1. The 21 theorems (namespace `Lumen.Shift`; 21 theorems and 10 definitions by my count: confirmed)

| Theorem | Verdict | Re-derived |
|---|---|---|
| `enumerate` | proved as stated | Ico l r ↔ range (r−l).toNat by j ↦ l + j; both empty for r ≤ l |
| `end_loss` | proved as stated | g(i) = Σ_{j<n} f(l+j+i); g(i+1) − g(i) = f(l+n+i) − f(l+i), norm ≤ 4; telescoping ≤ 4h, any h, also h > n, n = 0, 1 |
| `end_avg` | proved as stated | division by #W; at #W = 0 both sides are 0 (Lean's x/0 = 0) |
| `advance` | proved as stated | R(t+s)² − Rt² = Rs(2t+s), R(t+s)³ − Rt³ = Rs((t+s)² + (t+s)t + t²); factors ≤ 4 from t+s ≤ 1 |
| `taylor` | proved as stated | remainders Rs² and Rs²(3t+s) exactly (identities checked at 48 rational points); 1 + 3t + s ≤ 5 |
| `poly_move` | proved as stated | `periodic` (C4.81) with the integer shift (−⌊z₁⌋, −⌊z₂⌋) |
| `cap_unit` | proved as stated | by cases |
| `stable` | proved as stated | fract x > δ and 1 − fract x > δ, |y − x| ≤ δ ⟹ ⌊x⌋ < y < ⌊x⌋ + 1 |
| `keep` | proved as stated | `advance` + `stable` per coordinate at δ = 4ε |
| `control` | proved as stated | |cap U| ≤ 1, |F| ≤ 2 |
| `pointwise` | proved as stated | bad point: 2 + 2 ≤ cost + 4; good point: floors equal, `poly_torus`, `poly_move`, Lipschitz on the unwrapped points, 8πD·5R(h/N)² ≤ 40πDR(H/N)² |
| `at_index` | proved as stated | `mem_window` gives 1/2 ≤ t < 3/4; sample ξ N (j+h) = t_j + h/N; `risk` = the event of `points` |
| `one_shift` | proved as stated | triangle through av_W f(j+h): end part 4h/#W ≤ 4H/#W; pointwise part (#W·cost + 4·#strip set)/#W |
| `average_linear` | proved as stated | interchange of the two finite sums; at H = 0 both sides are 0 |
| `uncap` | proved as stated | cap U = U at realized pairs of window points (`bounded`) |
| `compare` | proved as stated | `mean_bound` over h < H of `one_shift`, `average_linear`, `uncap` twice |
| `small_cost` | proved as stated | 40πDR(H/N)² ≤ 40π(R·H/N)² ≤ 40πε² using D ≤ R |
| `end_cost` | proved as stated | #W > N/4 − 1 ≥ N/8 iff N ≥ 8 (equality at N = 8); 4H/#W ≤ 32H/N ≤ 32ε |
| `control_loss` | proved as stated | H/N ≤ RH/N ≤ ε (R ≥ 1); ε² ≤ ε; 32ε + 40πε + 4·9π²ε |
| `scale_bounds` | proved as stated | M ≥ 1 and 8M ≤ R (`size`); 48D/(4M) ≤ 1 (`short`) gives D ≤ M/12 ≤ R/96; G ≥ 16 gives G⁻¹ ≤ 1/16 |
| `translation` | proved as stated | `record_scale` (36γ ≤ 1 − 4c, 4 ≤ γi), `sample_size`, `coarse`, `control_loss`, `compare` |

**Compile printout.** `compile-2027-01-01/REPORT.md` did not exist at my one listing; `logs/Check316.log` did
(exit 0, warnings as errors): every definition and all 21 statements as printed agree with my reading, each on
`propext`, `Classical.choice`, `Quot.sound` only; `coarse`, `window_card`, `mem_window`, `mean_bound`,
`poly_torus`, `periodic`, `sample_size` as printed agree with the sources I read. (`let` in `taylor` and
`translation` prints as `have`; beta-equal, same meaning.)

## Point (a): the third paragraph of §3, sentence by sentence

- "Average the grid expression after translating j by h = 0, …, H − 1, with end loss O(H/N)": `end_avg` inside
  `one_shift` (the whole product U·F is translated, as the record translates G·F), 4h/#W ≤ 4H/#W per shift,
  ≤ 32ε by `end_cost`. Explicit constant.
- "The test G is unchanged except at a set of probability O(b^(−γi)), because the change in R_*P(t) has each
  coordinate bounded by 4b^(−γi) and §2.4 applies": `advance` (each coordinate ≤ 4ε for t ≤ 3/4, s ≤ 1/4,
  Rs ≤ ε), `stable`/`keep` (both floors fixed off the closed strips), the charge 4 in `pointwise`, the count
  `probability R N ξ 1 (4ε)` in `one_shift`, bounded by `coarse` (C4.82) by 9π²ε. Same sentence, constant 36π².
- "At endpoints one can extend the digit tests by their definitions over the slightly larger interval": the
  device `cap` (no hypothesis on U off the window; see point (b)).
- "Taylor's formula … O(R_*(H/N)²) … effect on F O(D b^(−2γi)/R_*)": `taylor` (5Rs² in ℓ¹, unwrapped) +
  `poly_move`; cost 40πDR(H/N)² = 40πD(RH/N)²/R ≤ 40πDε²/R: the record's order exactly. `translation` then uses
  D ≤ R and ε² ≤ ε: 40πε, weaker than the record's D b^(−2γi)/R_* but enough for (5).
- "Consequently it remains to bound E_t G(t)A(t, z(t)), A(t, z) = H^(−1)Σ_{h<H} F(z + hβP′(t))": `average_linear`
  with `meanShift H (R/N)`, `move β t h` = (hβ·2t, hβ·3t²) = hβP′(t), β = R/N, normalised by H.

**Where Lean differs.** In the END statements the multiplier reads the ORIGINAL pair of floors in both terms: that
is exactly the record's start (E_t G(t)F(z(t))) and target (E_t G(t)A(t, z(t))), G at the untranslated t. On the
route, the intermediate term `original … (sample ξ N (j+h))` reads the TRANSLATED floors and `linear` the
original ones; their comparison at a good point is the record's "G unchanged", and a bad point is charged
|cap U·F| + |cap U·F| ≤ 2 + 2 = 4 (the record leaves this constant implicit). So the Lean route is the record's
route, with the bookkeeping made explicit; it is not a different reduction.

## Point (b): `digits`, `bounded`, `cap`, `uncap`

`digits R t` = (⌊Rt²⌋, ⌊Rt³⌋) (printed). For R = b^r and 0 ≤ t < 1 this is the integer formed by the first r
digits of t² and of t³ with floors at terminating expansions (t_j + h/N < 1 here, since t_j < 3/4 and
h/N < 1/4). `bounded` asks ‖U‖ ≤ 1 only at
digits(t_j), j in the window. `cap U k` = U k if ‖U k‖ ≤ 1, else 0. Indices outside the window are met only in
the intermediate mean av_W f(j+h) (f = `original` at sample ξ N (j+h)), where the capped value keeps |f| ≤ 2
for the end loss; at a good point the floors at t_j + h/N equal those at t_j, where cap U = U. `uncap` is exact
on the window in both end terms. Nothing outside the window is assumed.

## Point (c): `end_loss`, `end_avg`

Exhaustive exact check (values in {2, −2, 2i}, n ≤ 3, h ≤ 5, `exact_checks.out`): the maximum is 4·min(h, n),
attained in every case, so 4h is sharp for h ≤ n and loose for h > n; empty window: 0; singleton: 4 for h ≥ 1.
Division by #W as in `empirical` (same window, same count).

## Point (d): `advance`, `taylor`, `poly_move`

Exact maxima on the box t ≤ 3/4, s ≤ 1/4 (polynomials increasing in both, corner t = 3/4, s = 1/4): 2t + s ≤ 7/4,
(t+s)² + (t+s)t + t² ≤ 37/16, 1 + 3t + s ≤ 7/2. So each coordinate moves by at most (37/16)ε < 4ε and the
remainder sum is at most (7/2)Rs² ≤ 5Rs². Shift: sample ξ N (j+h) = t_j + h/N, s = h/N ≥ 0, linear part
h(R/N)(2t, 3t²), sign and order of h correct. Wrap: F = `poly` is 1-periodic in each coordinate (`periodic`), so
F(torus(x)) = F(x) and F(torus(x) + v) = F(x + v); the Lipschitz bound `Regular` holds for all z, v and is
applied to the unwrapped points RP(t+s) and RP(t) + hβP′(t). No discontinuity.

## Point (e): `stable`, `risk`, `keep`, `control`, and `hp` against `coarse`

`closeTo 1 δ x` = ∃ a ∈ ℤ, |x − a/1| ≤ δ: closed (equality included), two-sided. `risk R ε t` = closeTo 1 (4ε)
of fract(Rt²) or of fract(Rt³). `points R N ξ j` = torus(curve R (sample ξ N j)), so `risk` at t_j is membership in
`boundary (window) (points R N ξ) 1 (4ε)` (Lean accepts the rewriting in `at_index`). `hp` of `control_loss` is
`probability R N ξ 1 (4ε) ≤ 9π²ε`; `coarse` (printed) gives `probability (level b i c) N ξ 1 (4·b^(−(γi))) ≤
9π²·b^(−(γi))` under exactly the hypotheses of `translation`: same event (either coordinate of fract(R·P(t_j))
within 4ε of an integer, closed), same scale R = level b i c = b^(i−m), same width 4ε with ε = b^(−γi), same
window and normalisation. It is exactly what is needed; Lean unifies it with no rewriting beyond ε.

## Point (f): constants and `scale_bounds`

32: 4H/#W with #W ≥ N/8 (N ≥ 8) and H/N ≤ ε. 40π: 40πε² ≤ 40πε (ε ≤ 1/4). 36π² = 4·9π². Sum
32 + 40π + 36π² = 512.9694645828… `scale_bounds` from `Scale X G R D M` as printed (hx 1 ≤ X, hg 16 ≤ G,
hr X³G³⁶ ≤ R, hd D = ⌈XG⌉₊, hm M = ⌈XG³/4⌉₊) through its lemmas `count_pos`, `short`, `size`, `g_pos`: 8 ≤ R,
D ≤ R (indeed D ≤ R/96), G⁻¹ ≤ 1/4 (indeed ≤ 1/16); with G = b^(γi), ε = b^(−γi) ≤ 1/4.

## Point (g): what it is not

A bound for a difference, for ANY trigonometric polynomial of degree ≤ D with |F| ≤ 2 and the ASSUMED ℓ¹
Lipschitz bound 8πD (nothing about the record's convolution; the smoother of C4.85/C4.88 enters only through
these two hypotheses, discharged elsewhere); not the smoothing error (first two paragraphs), not the bound for
E G A (fourth to last paragraphs; C4.90, 314), not (5) (318), not (1). H is any positive integer with
H·R/N ≤ b^(−γi); that the record's H = ⌊b^(−γi)/β⌋ is ≥ 1 is not proved here (314's `steps`).

## The range

`translation` carries the record's hypotheses: 100γ < min(c, 1 − 4c) ≤ 1/5 forces γ < 1/500, so
i ≥ ⌈100/γ⌉ ≥ 50,001 and ⌊b/10⌋ ≥ d ≥ i gives b ≥ 500,010 (500,009/10 = 50,000). The smallest point is
attained: b = 500,010, i = d = 50,001, γ = 100/50,001, c = 1/5 (γi = 100 exactly). There the bound is
512.97·500,010^(−100) ≈ 6.5·10^(−568) (log₁₀ = −567.19); it is below the trivial bound 4 whenever
b^(−γi) < 4/512.97 = 0.0078, i.e. throughout the range; no content at a reachable size. The generic statements
name no record parameter: `end_loss`, `end_avg`, `enumerate` hold for all sizes; `advance`, `taylor`, `keep`,
`pointwise` for every R > 0; `compare` for every R, N > 0, H ≥ 1 with H/N ≤ 1/4, nonempty window, and is below
its trivial bound 4 when 4H/#W + 40πDR(H/N)² + 4p < 4.

## Q2. Same objects

Sample `window ξ N (1/2) (1/4)` = Ico ⌈N/2 − ξ⌉ ⌈3N/4 − ξ⌉, i.e. 1/2 ≤ t_j < 3/4 (half-open, `mem_window`), any
real ξ; translation by h grid steps = t_j + h/N; each mean divided by #W (`empirical`, `av`, `probability`); A
normalised by H; e(x) = exp(2πix) in `character`; `poly D a` has frequencies |k|∞ ≤ D (`box (D+1)`). Yes.

## Q3. Hypotheses (as printed) and the record's parameters

`compare`: 0 < R, 0 < N, H/N ≤ 1/4, R·(H/N) ≤ ε, `Small (poly D a)`, `Regular D (poly D a)`, `bounded R N ξ U`,
0 < #W, 0 < H. They hold together (every case of my searches). `translation`: 2 ≤ b, 0 < c, 0 < γ,
100γ < min c (1 − 4c), ⌈100/γ⌉₊ ≤ i, i ≤ d, d ≤ b/10 (natural division), b^((1−c+6γ)d) ≤ N, any ξ, 0 < H,
H·(level/N) ≤ b^(−(γi)), `Small`, `Regular` of `poly (cutoff b i c γ) a`, `bounded (level b i c) N ξ U`. Record:
H = ⌊b^(−γi)/β⌋ gives Hβ ≤ b^(−γi) (third paragraph; H ≥ 1 since β ≤ b^(−5γi), §1); ‖F‖∞ ≤ 2 and
‖∇F‖∞ ≪ D (second paragraph; explicit 8πD by C4.85/C4.88 for the finite smoother); |G| ≤ 1 (first paragraph).
**Stronger than needed:** H/N ≤ 1/4 (the inequalities hold at t = 3/4 up to s ≈ 0.7666 for `advance`, s ≤ 7/4
for `taylor`; only the proof's t + s ≤ 1 uses 1/4); t ≤ 3/4 (t ≤ 1 with s ≤ 1/4 also holds); width 4ε
((37/16)ε suffices, and one-sided strips above the integers would do since s ≥ 0); 5Rs² ((7/2)Rs²); 0 < R
(R ≥ 0 suffices in `advance`); ε ≤ 1/4 only for ε² ≤ ε and H/N ≤ 1/4; D ≤ R (Scale gives D ≤ R/96); `poly`
(any 1-periodic F with `Small` and `Regular` would do); 32 (16(1 + o(1)) from #W ≈ N/4).

## Q4. Constants, and mutants (A)

All constants re-derived above. Mutants (`exact_checks.out`, `sample_search*.out`):
1. **Strip term dropped — fails.** Pointwise, the notes' case verified exactly: R = 5, t = 63/100, s = 1/100:
   Rt² = 3969/2000 → 256/125, floor 1 → 2 (cube floor 1 → 1); ε = 1/20, distance 31/2000 ≤ 4ε (a bad point);
   (−1)^floor changes by 2 with F = 1, D = 0, cost 0 (40πRs² = 0.0628 < 2). At the level of `compare` itself
   (own search): N = 2000, ξ = 1/3, R = 40, H = 3, F = 2e(z₁ + z₂), D = 1, worst U: LHS 0.1328 > 4H/#W + cost
   = 0.0353 (ratio 3.76); with 4p = 2.77 the full bound holds. 636 of 2400 large-N cases fail the mutant.
2. **Open strips — fails for `stable`, not for the application.** x = 79/10, δ = 1/10, y = 8: distance exactly δ
   (outside the open strip), floor 7 → 8. In `keep` the move is ≤ (37/16)ε < 4ε, so open strips would survive
   there: room.
3. **Multiplier reading one finer digit — fails.** b = 10, R = 5, s = 1/1000, ε = Rs: t = 509/1000 is in no
   coarse strip, but ⌊bRt²⌋ changes 12 → 13.
4. **H/N above 1/4 — does not fail** (s ≤ 1/2: factors 2, 49/16, 15/4; s ≤ 3/4: 9/4, 63/16, 4): room.
5. **t up to 1 — does not fail** (9/4, 61/16 ≤ 4; 17/4 ≤ 5): room.
6. **`end_loss` with values bounded by one and constant 2** — the same inequality scaled by 1/2; cannot fail:
   room, not a pass. (Read as values bounded by two with bound 2h, it fails: n = 1, h = 1 gives 4.)
Full statement tested: 65,856 small cases (N ≤ 385/3) and 2,400 large cases (N ≤ 2000), F = 2e(k·z) with
|k|∞ ≤ 3, the worst U per case: max LHS/loss = 0.274 (small), 0.165 (large); least margin 0.222.

## Q5. Rules of claim 315, one by one

Target (comparison on the actual shifted half-open sample): met. Explicit end loss: met (4H/#W). Term from the
coarse strips of C4.82 for a test of the first r digits: met (4p, `coarse`). Taylor remainder for a periodic
polynomial with the bounds of C4.88: met (those bounds as hypotheses). O(b^(−γi)) under C4.37's hypotheses: met
(512.97·b^(−γi)). Assembly of (5) separate: met. Kill checks: negative shifts (ξ < 0 allowed; my cases ξ = −1/7):
met; exact endpoints and strip hits (half-open window, closed strips, `stable` at equality): met; a wrap in
either coordinate (`poly_move`): met; zero and last shifts (h ∈ range H): met; singleton and shift longer than
the sample (`end_loss` for all n, h): met; nonconstant complex prefix data (any U): met; both translated
correlations against the predicted costs: done by the notes (floats) and by me; failure controls for the ends
and for prefix changes: present, verified. Stop conditions: wrap discontinuity: none; fine digits: not needed;
extra power of H or D: none (linear in H for the ends, D·R(H/N)² for Taylor); uniform cell masses or an
extension hypothesis off the window: none (`cap`). All met.

## Q6. Contributed controls (read, not run)

Reproduced with own code (`controls_counts.out`, exact): 56 cases; 188 and 222 floor changes in the two
coordinates; 8 sample points with an integer coordinate; 32 cases whose strips miss a point; 0 violations of the
exact displacement, Taylor and floor facts. The 12 end cases: the value 4·min(h, n) reproduced by my exhaustive
check (which covers n ≤ 3, h ≤ 5; the notes' n = 8 case follows from the same count). The prefix-change control:
reproduced exactly (mutant 1). The notes' floating correlation comparisons were not re-run; mine replace them.

## Q7. Differences from the recorded text

End loss O(H/N) → 4H/#W ≤ 32ε: explicit constant. Strip set O(b^(−γi)) → 4·9π²ε: explicit constant (via C4.82).
Taylor effect O(Db^(−2γi)/R_*) → 40πDR(H/N)² (same order) in `compare`: explicit constant; → 40πb^(−γi) in
`translation`: weaker than the record, sufficient. G → U of the two floors, bounded only on the sample: wider.
F → any polynomial with |F| ≤ 2 and Lipschitz 8πD assumed: wider (and the Lipschitz bound is a hypothesis).
"Extend the digit tests" → `cap`: no hypothesis needed (wider). Range from b ≥ 500,010: as every end statement.

## Q8. The sentence the record may state

"In Lean (pull request 316, `Lumen.Shift`, compiled here), for R, N > 0, an integer H ≥ 1 with H/N ≤ 1/4 and
RH/N ≤ ε, any trigonometric polynomial F of degree ≤ D with |F| ≤ 2 and the ASSUMED bound
|F(z) − F(v)| ≤ 8πD‖z − v‖₁, and any U: ℤ² → ℂ with |U| ≤ 1 at the pairs d(t_j) = (⌊Rt_j²⌋, ⌊Rt_j³⌋) of the
nonempty sample: |E_j U(d(t_j))F(Z(t_j)) − E_j U(d(t_j))A(t_j, Z(t_j))| ≤ 4H/#W + 40πDR(H/N)² + 4p, p the
sample probability that a coordinate of Z(t_j) is within 4ε of an integer (closed); under the record's
hypotheses (range from b ≥ 500,010, i ≥ 50,001), for H ≥ 1 with H·b^(i−m)/N ≤ b^(−γi), at most
(32 + 40π + 36π²)·b^(−γi), given C4.82 (`coarse`), C4.80, C4.81, C4.76 and C4.89 (`mean_bound`). This is the
third paragraph of C4.37 §3 (translation, end loss, prefix stability, Taylor error) for the finite construction,
with the multiplier at the original floors in both terms." It must NOT state: the smoothing error, a bound for
E G A, (5), (1), anything about the record's convolution, or anything about conjecture 4 (OPEN).

## Dependence (which recorded statements are used, with which hypotheses)

C4.76: `window`, `sample` (definitions), `mem_window` (0 < N), `window_card` (0 < N, w = 1/4). C4.80: `level`,
`cutoff`, `width`, structure `Scale` with `count_pos`, `short`, `size`, `g_pos`, `r_pos`, field `hg`;
`record_scale` (2 ≤ b, 0 ≤ c ≤ 1, 36γ ≤ 1 − 4c, 4 ≤ γi), `sample_size` (same and i ≤ d, N ≥ b^((1−c+6γ)d)).
C4.81: `poly`, `torus`, `curve`, `character`, `periodic`, `poly_torus`. C4.82: `closeTo`, `boundary`, `points`,
`probability`, `coarse` (hypotheses of `translation`, word for word); not `fine`. C4.85: the definition `Small`
only. C4.89: `move`, `meanShift`, `mean_bound` (0 < H). C4.90: the definitions `empirical`, `Regular` only (no
theorem of C4.90; not `on_sample`). (Also `box` of the earlier record, inside `poly`.)
If withdrawn: C4.82 → only `translation` falls (`control_loss` keeps `hp` as hypothesis); C4.80 →
`scale_bounds`, `translation`; C4.76 → `at_index` and everything after it that counts the window; C4.81
(`periodic`) → `poly_move`, `pointwise` and after; C4.89 (`mean_bound`, a triangle inequality) → `compare` and
after. Independent of every recorded theorem: `enumerate`, `end_loss`, `end_avg`, `advance`, `taylor`,
`cap_unit`, `stable`, `keep`, `control`, `average_linear`, `uncap`, `small_cost`.

## Q9. Anything that should stop the recording

Nothing. Nothing suspicious in the contributed files (the scripts compute and build only).

## Not checked, and own conduct

Lean not compiled by me (the compile log was compared; the compile report was absent at my one look). The
notes' floating correlations not re-run (replaced by my own). No computation of mine left running: the M4 runs
were foreground, finished (exit 0), outputs copied; no rule breach that I know of.
