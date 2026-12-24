# Notes of builder F, round 10 (newest leg first)

## L11 `R10E4Last` (E4 `even_last`, F §§2.3–2.4 with FB §1, XII7 Lemma R): DONE (02:35 UTC)

Started 01:31 UTC, compiled 02:33 UTC (about 1 h of work). The frozen statement is proved as frozen (no prime), with
no hypothesis from another leg (it uses only X6 `lemmaR`, my L6; X0 is not needed: the exact square digits are
derived from the package's `square_eq`). Split into five files (each compile under 1 min):

| file | lines | sha256 | imports | compile (UTC) | exit | wall |
|---|---:|---|---|---|---:|---:|
| `src/R10E4Dig.lean` | 216 | `496c61aaac92e7c2…` | `R10Defs` | 02:09:01–02:09:26 | 0 | 24.8 s |
| `src/R10E4Count.lean` | 246 | `72a5e8f7d055d913…` | `R10X6LemR` | 01:53:51–01:54:00 | 0 | 8.5 s |
| `src/R10E4Mass.lean` | 290 | `de3c78a89b50880c…` | `R10E4Count` | 01:58:18–01:58:27 | 0 | 9.1 s |
| `src/R10E4Choice.lean` | 243 | `1cca933e12505b21…` | `Mathlib` | 02:04:15–02:04:36 | 0 | 20.8 s |
| `src/R10E4Last.lean` | 488 | `c8e391d289204f11…` | the four above | 02:32:53–02:33:45 | 0 | 52.3 s |
| `src/R10CheckL11.lean` | 4 | `2976b8e6b015115c…` | `R10E4Last` | 02:35:07–02:35:11 | 0 | 4.2 s |

Full sha256 in `sha256sum` of `src/` (identical on eventeo). Build order from empty: `R10Defs`, `R10X6LemR`,
`R10E4Count`, `R10E4Mass`, `R10E4Dig`, `R10E4Choice`, `R10E4Last`, `R10CheckL11`.
Axioms (`R10CheckL11`): `'F12S.R10.even_last' depends on axioms: [propext, Classical.choice, Quot.sound]`.
`set_option maxHeartbeats` is raised for `e4_core` (400000) and `e4_main` (1600000); nothing forbidden is used.

Proof map (the text's steps, with my integer forms):
- square digits `y_a = 4[c + a s]_P + ρ + [σ ≤ ·]`, `s = h² mod P`, `σ ∈ {s, P − s}` (`e4_sq`);
- cube digit `D(k₀+2n) = 4z + ρ + [σ ≤ z]` from `G = 8P²Q(n) + 2P²(ρ+1) − 2Pσ + δₙ`, `δₙ = 2P²dₙ` (`e4_cubeG`,
  `e4_cube`, `e4_round`); the arc is `e4_inArc` (integer form of `[σ − Pd⁻ + 4, σ + P − Pd⁺ − 4]`);
- choice of k₀, C₀: general `5|δ₀| ≤ 6P² + 60P` (`|d₀| ≤ .6 + 6/P`), special `|δ₀| ≤ 8PH + 14P` (`e4_choice`,
  `e4_choice_sp`); H = ⌊P/40⌋;
- general class (`s ≢ 1`): S = ⌊P/4⌋, R = ⌊P/7⌋ (the text has .249P, .14P), `M` by Fourier with the cube-root step
  (`e4_mass`: `Σ ≥ R²S²/P − P²S/6724 − P²R/14884`); special class (`s ≡ 1`, so h = P + ε): S = ⌊P/20⌋, T₃ = P
  (`e4_w3_full`), square centre aligned with the arc (`e4_arc_sp`);
- Lemma R ⇒ a good pair, the four bad residues carry ≤ 8 pairs (`e4_pair`); collision with `Window.disjoint`.
Scalar inequalities in exact rationals with √P ≥ 2000 (`e4_num_gen`, `e4_num_sp`): margins ×1.7 and ×2.5.

Housekeeping: at 01:57 I copied a grep script by mistake into `~/research/f12s-r6/a-scratch/grepF.sh` on eventeo and
removed it at once (nothing else there touched). Nothing of mine is running on eventeo.

## L6 `R10X6LemR` (X6 `lemmaR`, XII7 §6 Lemma R): DONE (01:30 UTC)

- File `src/R10X6LemR.lean`, 499 lines, sha256 `362fc4d388185e8af16a9ea325164fcc4e5bc74eea5e52bee04ce0f8bac724b5`
  (same on eventeo). Imports `R10Defs` only.
- Compile on eventeo (`compile.sh`): exit 0, 01:26:58–01:27:08 UTC, 9.7 s, no `sorry`, no warning of substance
  (deprecation and linter hints only). Two earlier compiles (01:24, exit 1) fixed.
- Check file `src/R10CheckL6.lean` (sha256 `5d80d108…c04`): exit 0, 4.6 s;
  `'F12S.R10.lemmaR' depends on axioms: [propext, Classical.choice, Quot.sound]`.
- The frozen statement is proved as frozen (no prime). Its hypotheses `1 ≤ Tᵢ` are not used (true without them).
- Proof as the text: characters of `ZMod M` (`ZMod.stdAddChar`); zero frequency = main term; nonzero frequency:
  Fourier inversion on `ZMod M` + Gauss sum `|G|² = M` by differencing (`x6_gauss`) gives `√M·T₁`; the p-sum's
  ℓ¹ mass `≤ M·T₂·T₃` from `x6_l1` (triangle = convolution of two intervals, transform `|D|²`, mass `M·T`).
- Helpers (prefix `x6_`): defs `x6_tri`, `x6_K`, `x6_W`, `x6_D`, `x6_q`; lemmas `x6_card`, `x6_conv`,
  `x6_cardIco`, `x6_sum_tri`, `x6_orth`, `x6_ind`, `x6_norm`, `x6_inv`, `x6_gauss`, `x6_l1`, `x6_two`,
  `x6_cast_half`, `x6_swap`, `x6_S1`, `x6_Wexp`, `x6_S2form`, `x6_reidx`, `x6_S2`, `x6_expand`, `x6_split`,
  `x6_core`, `x6_main`, `x6_cond`.
- Nothing of mine running on eventeo.
