# Notes of builder G, round 9 (newest leg first)

## Leg L3 (`R9C1Fej`: C1 `fej_alias`): DONE (2026-12-23 21:19 UTC, `date -u`)

**No change to the frozen statement.** The header of `fej_alias` is the sketch's, verbatim (compared by script,
whitespace-normalised).

**Checked against the text first** (two-lifts §3, "Distance bound", (8)):
- The text assumes `d ≥ 1`, the numerator coprime to `d`, `η` by parity, `δ > 0`, any centre and any `T`. These are
  exactly the Lean hypotheses `1 ≤ T`, `1 ≤ d`, `Int.gcd A d = 1`, `hδ`.
- The design's tests (§2.3) agree with the written argument:
  - `d = 1`: the plain Fejér kernel, bound `1/(4T²‖β‖²)`.
  - `T = 1`: left side `1 ≤ d^{3/2}`, since `δ ≤ 1/2`.
- `A = 0` with `d > 1` is excluded by the coprimality hypothesis.
- For even `d`, `A` is odd (coprimality), and that is what makes `g` below periodic (`l3_N_shift`).

**Proof** (namespace `F12S.R9`, helpers `l3_*`):
- `g(u) = e((2A·C(u,2) − εu)/(2d))` is `d`-periodic (`l3_h_per`, `l3_h_mod`), with `ε = 1` for even `d`, else `0`.
- Its discrete Fourier coefficients `ĝ_j` have `|ĝ_j| = 1/√d` (`l3_gauss`). The proof reindexes the
  complete sum over one period, as in the package's Lemma C `corr_bound`, using `F12.sum_ee_full_period` and
  coprimality.
- Inversion: `g(v) = Σ_{j<d} ĝ_j e(jv/d)` (`l3_invert`). Hence `e((A/d)C(v,2) + βv) = Σ_j ĝ_j e((β + (j + η)/d)v)`
  (`l3_expand`).
- The Fejér mean of `e(θv)` is `|G(θ)|²/T²` (`l3_kernel`, from `Lumen.Fejer.tent_identity`).
- Orthogonality in `j` turns `Σ_j |G(φ + j/d)|²` into `d·Σ_c |class sum_c|²` (`l3_classes`).
- Each class sum is a geometric sum of ratio `e(dφ)`, so it is at most `2/(4‖dφ‖) = 1/(2δ)`
  (`four_distInt_le_norm_ee_sub_one`, `l3_class_img`, `l3_class_le`).
- No sine bound is needed.

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R9C1Fej.lean` (imports `R9Defs`) | 455 | `dee23f265d9b52331e75957ed3955e57452a79f3d85678c33742f713c0258e4e` | 0 | 15.1 s (21:18:16) | 6,621 MB |
| `src/R9CheckL3.lean` | 6 | `f7cb40005c9e28df9b8b5d185967db5d8fa841a2cc9ae899cb12801a4f1301ac` | 0 | 5.4 s (21:19:37) | 6,516 MB |

Axioms of `fej_alias`: `[propext, Classical.choice, Quot.sound]`. Eight compiles of `R9C1Fej` (seven with errors,
fixed); none of the eight took more than 16 s.

Exported helpers (no sketch names): `l3_eps l3_tri l3_two_tri l3_tri_cast l3_tri_add l3_N l3_h l3_odd_A l3_N_shift
l3_h_shift l3_h_per l3_h_mod l3_window l3_gauss l3_c l3_c_norm l3_invert l3_Ioo l3_kernel l3_class_img l3_class_le
l3_classes l3_exp l3_expand`.

FOR THE ASSEMBLY: C1 has no hypothesis left. Consumers (C5 `tent_shift`, C6 `phase_main`) use `fej_alias` as it is.

`R7M3`: at 21:19:42 UTC `build/R6M3.olean` did not exist; not compiled.
