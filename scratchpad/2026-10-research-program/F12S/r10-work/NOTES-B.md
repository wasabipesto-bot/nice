# Builder B, round 10: notes (newest leg first)

## L14 `R10O3CaseII` (O3 `odd_caseII`): DONE (02:59 UTC)

Statement: verbatim the frozen O3 (whitespace-normalised text comparison against `sketch/round10/R10Four.lean`:
identical). No primed statement. No hypothesis beyond the frozen ones: every input leg (X0, X1, X2, X3, X4/X4b,
X5b) was DONE when used and is imported, not assumed. Axioms (`R10CheckO3`, 02:59:33–02:59:37, exit 0):
`odd_caseII` depends on `[propext, Classical.choice, Quot.sound]`. No `sorry`/`admit`/`axiom`/`native_decide`/….
One `set_option maxHeartbeats 1600000 in` on `o3_final` (R10O3Fin); everything else default.

Modules (helpers prefixed `o3_`; each compiled through `~/research/f12s-r6/compile.sh`, all exit 0; sources on
ivory and eventeo identical; time = last compile, UTC, inside the lock):

| module | lines | sha256 (16) | last compile | wall | content |
|---|---:|---|---|---:|---|
| `R10O3Coef` | 237 | `ad356fa8e64a3b3c` | 01:54 | 7.5 s | `cSin` closed form, `|c|`, `c(±1/2)`, `c(0) = 2/π`, Lipschitz |
| `R10O3Sum` | 308 | `d98287ac53ed44a3` | 02:00 | 22.6 s | unscaled sums ≤ 4/π, dilated sums ≤ 1.29, `o3_hL` (X5b's hL, L = 1.29) |
| `R10O3Sep` | 164 | `4916f37cdb340e1c` | 02:02 | 8.8 s | FB §5 separation (|τ| ≤ 15, x ∉ {1, m−1} ⇒ |i·s|ₘ ≥ 181, 1 ≤ |i| ≤ 35) |
| `R10O3Fej` | 206 | `13ac866439e9b783` | 02:07 | 10.4 s | Fejér identity and bound, sine separation |
| `R10O3U` | 251 | `b52cf0a0ffdfc48b` | 02:23 | 16.0 s | U bounds from X3, frequency splitting |
| `R10O3V` | 172 | `2d2ee922110e2043` | 02:28 | 7.3 s | |c| tails, X4b inner sums, HasSum norm bounds |
| `R10O3Ends` | 174 | `ed4faad3104b8ae1` | 02:36 | 11.5 s | x = 1, m − 1 from `JGe`/`KGe` directly |
| `R10O3Num` | 115 | `1b7136a93a11cd2e` | 02:38 | 14.3 s | scalar inequalities (π via `pi_gt_d6`/`pi_lt_d6`) |
| `R10O3Main` | 248 | `b66dd44b67f5dce7` | 02:43 | 34.7 s | median step: |τ| ≤ 15 |
| `R10O3Fin` | 302 | `31ba83202dca40b9` | 02:54 | 24.2 s | sine weights: V(0) ≥ 2/π − 1.29D − (2/π)/69, |V(m)| ≤ .2124 + 1.29D + (2/π)/69, final comparison |
| `R10O3CaseII` | 50 | `f796ab4744f76edf` | 02:58 | 5.4 s | the frozen theorem |
| `R10CheckO3` | 5 | `a2f7f08984b99f89` | 02:59 | 4.4 s | axioms |

Constants actually proved (all exact, rationals + π bounds): median step `2b√m/T² ≤ .3565`, `T|sin(πτ/m)| ≥ 2` for
`|τ| ≥ 17`, so `.3565 + (½ + 1/b)·¼ + 240/T² + 8/b³ < ½`; final `V(0)/2 ≥ .3122` against
`.85356·1.29·.17825 + (½ + 1/b)·.2245 + ε ≈ .3086` (D ≤ .00221 from `T·sin(181π/m) ≥ 21.29`).
Deviation from the text (not from the statement): x = m − 1 is closed by the low digits 0, 1 of y (both 4) and by
the high digits (square digit 3 = cube digit 2 = 0), not by the text's D(3) = D(4) / g(j) route; x = 1 by digit 0
of y and z (both 1) and square digit 2 = cube digit 3 = 1. Unscaled/dilated |c| sums use cutoff 40 (L = 1.29 ≥ the
text's 1.282).

Background note: one earlier compile call of mine (02:15, R10O3U) hung in `scp` on ivory and was moved to the
background by the harness; it never reached eventeo (no lock taken, no log written) and was later stopped by the
harness's time limit. The module was recompiled normally at 02:23.

## L2 `R10X1Cert` (X1 `cert1`): DONE (01:38 UTC)

Statement: verbatim the frozen X1 (checked by a whitespace-normalised text comparison against
`sketch/round10/R10Layer.lean`: identical). No primed statement.

Split in two modules (both compiled through `~/research/f12s-r6/compile.sh`):

| file | lines | sha256 (16) | compile (UTC, inside the lock) | exit | wall | peak |
|---|---:|---|---|---:|---:|---:|
| `R10X1Ft.lean` (imports `R10Defs`) | 364 | `4f754c42fb5830e4` | 01:26:45–01:26:58 | 0 | 12.8 s | 6,632 MB |
| `R10X1Cert.lean` (imports `R10X1Ft`) | 300 | `50001bf1e3ee2760` | 01:34:51–01:35:09 | 0 | 18.1 s | 6,623 MB |
| `R10CheckX1.lean` | 6 | `fef81c2338d68b0c` | 01:37:46–01:37:51 | 0 | 4.8 s | 6,514 MB |

Axioms (`R10CheckX1`): `cert1` and `x1_kernel_nonpos` depend on `[propext, Classical.choice, Quot.sound]`.
No `sorry`/`admit`/`axiom`/`native_decide`/… in either file. Warnings only (one deprecated `if_pos`, one unused
`beta_reduce`).

Route (all helpers prefixed `x1_`):
- `R10X1Ft`: `x1_I z = ∫₀² Fmin(v)·2cos(2πvz) dv`; `x1_ft`: Mathlib's `𝓕 (Fmin : ℝ → ℂ) z = x1_I z` (support
  [−2, 2], fold at 0); closed form `(1 − cos 4πz)π²/(2ω²(π² − ω²))` for `|z| > 1/2` by an explicit antiderivative
  (`x1_I_closed`), `x1_I (1/2) = 0` by a second one, hence `x1_I_nonpos` (`|z| ≥ 1/2`) and `x1_I_bound`
  (`|x1_I z| ≤ 1/z²` for `|z| ≥ 1`). Poisson: Mathlib `Real.tsum_eq_tsum_fourier_of_rpow_decay_of_summable` applied
  to `u ↦ Fmin(u/B)·e(uθ)` (compact support; transform `B·x1_I(B(w − θ))`, summable by the `1/z²` bound), giving
  `x1_kernel_eq` and `x1_kernel_nonpos` (real part ≤ 0 when every `|b(n − θ)| ≥ 1/2`).
- `R10X1Cert`: `x1_theta` (digit ≠ label ⇒ the distance condition), `x1_wsum` (Σ w_T = 1), the averaged identity
  over `S × (−T, T)`, the term `h = 0` = `V(0)/2`, and the tail `2F(2 − 2/b) + 2F(2 − 1/b) ≤ 3π²/(4b³) ≤ 8/b³`
  (`Real.sin_gt_sub_cube`).

Nothing of mine is left on eventeo except the sources/oleans/logs above (the probe file `R10X1Probe` was removed).
