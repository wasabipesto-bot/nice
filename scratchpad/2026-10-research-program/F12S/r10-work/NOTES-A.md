# NOTES-A (builder A, round 10), newest leg first

## L8 — `R10E1Class`, E1 `even_class` — DONE (2026-12-24 01:44 UTC)

- `F12S/r10-work/src/R10E1Class.lean`, 617 lines, sha256 `1a2ed990a083bd4acd4e874652bb8b7ecf1da79ff0c2c48b71a1ac4a2dde0688`
  (same on eventeo). Imports `R10Defs`, `R10X3Gauss`, `R10X1Cert`, `R10X2Median`, Mathlib trig bounds.
  `./compile.sh R10E1Class`: EXIT 0, 01:44:13–01:44:36 UTC, 22.9 s, 6.7 GB. Warnings only (deprecations).
- `R10CheckE1.lean` (sha256 `de7464c2…`; checks the type of `even_class` against the frozen statement by an
  `example`, prints axioms): EXIT 0, 4.7 s. `even_class` and `even_class_of` depend on axioms:
  [propext, Classical.choice, Quot.sound].
- Statement verbatim as frozen (whitespace-normalised text comparison with the sketch: identical). No prime.
- Structure: `even_class_of (hX1 : e1_X1) (hX2 : e1_X2)` (abbrevs = frozen types of `cert1`, `median_mass`);
  `even_class := even_class_of cert1 median_mass …` (L2, L3 DONE, discharged). X3 `lemma8` used directly.
  Helpers (all `e1_`): `e1_Fmin_nonneg`, `e1_Fmin_le` (≤ 1/2), `e1_Fmin_zero`, `e1_norm_eX`, `e1_V_le` (‖V‖ ≤ Σv),
  `e1_U_neg` (‖U(−h)‖ = ‖U(h)‖), `e1_near` (D_T(z) ≥ 1/20, T ≥ 10⁶ ⇒ ‖z‖² ≤ 20/(3.14T)²), `e1_nondiv` (P ∤ k ⇒
  ‖U(k)‖ ≤ √m/T via P ∣ r ≤ m), `e1_div` (k = jP, x even ⇒ r = 1, ‖U‖ = D_T), `e1_numeric`, `e1_core`.
- Constant deviation (not a statement change): at P ∤ h the bound used is `√m/T` (r ≤ m), not the text's `√P/T`;
  cost `2b√m/T² ≤ .14`, `8/b³ ≤ .001`, the 14 multiples of P `≤ 14·(1/2)(1/20) = .35`: total `.491 < .5`.
  Then `|t₀|² < 169` from `t₀² ≤ 4P²·20/(3.14T)² < 130` (P < 4T), so `|t| ≤ 12` holds as frozen.

## L1 — `R10X0Prog`, X0 `sq_prog` — DONE (2026-12-24 01:15 UTC)

- `F12S/r10-work/src/R10X0Prog.lean`, 100 lines, sha256 `fa3f86ce5956b6c8ee76c4f7b623152be64a0f43475cda41f59622568d72832a`;
  imports `R10Defs` only. Statement verbatim as frozen (no prime). `./compile.sh R10X0Prog`: EXIT 0, 18.9 s, 6.6 GB.
- `R10CheckX0.lean` (sha256 `7015d14d…`): EXIT 0, 4.7 s; `sq_prog` depends on axioms: [propext, Classical.choice, Quot.sound].
- Witnesses: `y = x²ε/m = k₀ + δ`, `r* = max 0 ⌈m − δ(m+1)⌉`, `A₀ = r* + 1`, `ℓ = k₀ − r*`. `hx1`, `hxm`, `hε` unused
  (true for every m ≥ 1, x, ε). Both `build/R10X0Prog.olean` and `build/R10CheckX0.olean` on eventeo.

## L0 — `R10Defs` — DONE (2026-12-24 01:06 UTC)

- `F12S/r10-work/src/R10Defs.lean`: verbatim copy of `F12S/sketch/round10/R10Defs.lean`, 66 lines,
  sha256 `5cf5432d3aef0b09db2cafc44ae564b8ca03da0029e62698ddc953ec86cd431e` (identical to the sketch).
- eventeo `~/research/f12s-r6/src/R10Defs.lean` same sha256; `./compile.sh R10Defs`: EXIT 0, wall 5.2 s,
  peak RSS 6.5 GB; `build/R10Defs.olean` present (50,208 bytes). No theorems, so no axioms line.
