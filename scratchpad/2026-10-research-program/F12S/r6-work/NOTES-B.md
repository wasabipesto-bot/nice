# NOTES-B (builder B, round 6)

**`R6LayerDefs`: DONE** (2026-12-23 16:18:29 UTC, exit 0, 4.5 s, 6,518 MB): `src/R6LayerDefs.lean`, 71 lines, sha256
`34bebd951e4b5769112c4fe02a30e6b9f5fb274a046aa85122bc4bd97658b07c`, imports `R6Base` only. Contents, verbatim from
`sketch/round6/R6Layer.lean` (checked by script: every block occurs in the sketch): `Par`, `SideOK`, `wt`, `alpha`,
`clip`, `axisEx`, `boxEx`, `outEx`, `lineEx`, `fP`, `boxDirs`, `blockMaxSum`. No theorem.

**Proposed change (leg 7), E3 `joint` and E4 `box_le`:** both false when `θ < 0` at `I = 0` (then `boxDirs 0`
is empty and, with `Qmax = 0`, every hypothesis is vacuous: the left sides are 0, the right sides `θ·log₂Z₀ < 0`).
Proved as `joint'`, `box_le'` with the one added hypothesis `(hθ : 0 ≤ θ)` after `H` (script check: identical to the
frozen statements otherwise). For `I ≥ 1` it follows from `hC` (the direction (1, 1) is in the box); the checker can
also test `0 ≤ θ` directly.

**Proposed change (leg 6), D4 `axis_le`:** false as stated when `P.p < 0` or `P.w < 0` (the axis weights are
`|coef p c 0| = |p|`, `|coef w h 0| = |w|`, but the right side multiplies by `P.p`, `P.w`; with p = w = −1/2 and
s = −1 the left side is positive, the right side negative). Proved as `axis_le'` with two added hypotheses
`(hw0 : (0 : ℝ) ≤ P.w) (hp0 : (0 : ℝ) ≤ P.p)` (both follow from `SideOK`: 0 < h ≤ w, 0 < c ≤ p).


## Leg 7: `R6Joint` (E1–E4) — DONE

| file | lines | sha256 | exit | wall | peak RSS |
|---|---:|---|---:|---:|---:|
| `src/R6Joint.lean` (imports `R6Costs`) | 616 | `1ba51591ec779bbc3c994e7bb3cc27fb58991a046a5bc179d4d4c58f75c957ec` | 0 | 14.1 s (16:34:33–16:34:47 UTC) | 6,660 MB |
| `src/R6CheckJoint.lean` | 8 | `9e0da7b02ff9f6cd77ed4beebb46d04245e48e6939879ca4316b1ae1b973df4c` | 0 | 4.4 s (16:35:01 UTC) | 6,513 MB |

- `chord`, `clipped_dir`: verbatim (script check). E3, E4 as `joint'`, `box_le'` (+ `0 ≤ θ`, see top). Axioms: the
  standard three. No `sorry`.
- Exported helpers: `conv_term` (convexity of max(0, b·2^{t/2} − s) along a chord), `coef_abs_natAbs`,
  `rpow_quarter_pow4`, `rpow_negquarter_pow4`, `box_class_unique` (two box directions with q ∣ L + nR, q > 2I², are
  equal), `boxF` (the summand of `boxEx`), `boxF_neg`, `boxEx_half` (boxEx = 2·Σ over i > 0, j ≠ 0),
  `half_eq_dirs` (that half = Σ over `boxDirs I` and k ≤ min(I/L, I/|n|) of the multiples k·(L, n)).
- Proof notes: E1 by the weighted AM–GM on 2^{λU/2}; E2: α ≤ √(k·G/Z) (from `den_multiple`) ≤ √(k/Z₀)·2^{t_P/2}
  ⇔ (z − a)(z − z₀) ≥ 0 in log₂, and clip = √(k/Z₀)·2^{U_P/2} (fourth powers equal); E3 by the von Mangoldt identity
  Σ_{q ∣ G} Λ(q) = log G (`ArithmeticFunction.vonMangoldt_sum`), the swap Σ_P Σ_{q ∣ Z} = Σ_{q ∣ Z} Σ_P, H_q for
  q ≤ Qmax and at most one direction per class above Qmax (determinant, |Ln′ − L′n| ≤ 2I²); E4 by the reindexing
  above, then `clipped_dir`, `chord` (with `Ulo ≤ U_P`) and `joint'`.

## Leg 6: `R6Costs` (D1, D2, D4, F1, G2, G3) — DONE

| file | lines | sha256 | exit | wall | peak RSS |
|---|---:|---|---:|---:|---:|
| `src/R6Costs.lean` (imports `R6Trap`, `R6Arith`, `R6LayerDefs`) | 510 | `67980a065b77143822f2067ae0558d5676f4b1cd1d325320383d2ac60d1a3d44` | 0 | 25.1 s (16:23:10–16:23:35 UTC) | 6,660 MB |
| `src/R6CheckCosts.lean` | 11 | `7755253eca0f44ef56d6ea617ed96a90a7ba789f8b6226581cab9103d17a3d30` | 0 | 4.3 s (16:24:14 UTC) | 6,511 MB |

- `rho_split`, `S_mono`, `rank_three`, `far_line`, `line_tail`: statements verbatim (script check). D4 as
  `axis_le'` = the frozen `axis_le` plus `(hw0 : (0 : ℝ) ≤ P.w) (hp0 : (0 : ℝ) ≤ P.p)` (script check: identical
  otherwise); the false `axis_le` itself is not in the file. Axioms: the standard three for all six. No `sorry`.
- Exported helpers (names not in any sketch): `alpha_le_of` (Z₀ ≤ a·r ⇒ 1/√r ≤ √(a/Z₀)), `sqrt_coef_summable`
  (√|j|·|coef w h j| summable), `axis_series_summable`, `coef_abs_le_inv` (|coef w h n| ≤ 1/(π|n|)),
  `sqrt_le_self'`, `hasSum_inv_succ_sq` (Σ 1/(k+1)² = π²/6).
- Proof notes: G2 uses |coef| ≤ 1/(π|m|) on one factor and the inverse-square bound on the other, √K ≤ K and
  Σ 1/K² = π²/6 ≤ 5/3; G3 bounds the terms K ≥ 65 by the telescoping 1/((K−1)K) − 1/(K(K+1)) (tail ≤ D₀/66,560 ≤
  D₀/40,960), via `Real.tsum_le_of_sum_range_le` (no summability needed); F1 via
  g₁g₂g₃ ≤ G₁₂G₁₃G₂₃·lcm(g₁, lcm(g₂, g₃)) and 4d₁d₂ ≤ (d₁ + d₂)²; D1 by the two branches of `rho`; D2 by
  √m(fM − 1) ≤ √M(fm − 1) ⇔ (√m − √M)(1 + f√m√M) ≥ 0.

## Leg 4: `R6Enc`, `R6EncSound` (numeric enclosures) — DONE

Compiled on eventeo `~/research/f12s-r6/` with `compile.sh` (no `ulimit`, so no `-j1` needed), times from inside the lock:

| file | lines | sha256 | exit | wall | peak RSS |
|---|---:|---|---:|---:|---:|
| `src/R6Enc.lean` (no imports, Mathlib-free) | 121 | `a57b239e4734965f63e88b0ef02b26b976b901b3a453e888620e6f25955c712b` | 0 | 0.4 s (16:07:55 UTC) | 468 MB |
| `src/R6EncSound.lean` (imports `R6Enc`, `R6Base`) | 556 | `36d3f7f7ecef189f46097bdf7460da5fe8c0e3727b280afa58662ab61dd3fcfd` | 0 | 8.3 s (16:08:35–16:08:43 UTC) | 6,615 MB |
| `src/R6CheckEnc.lean` | 44 | `180cd3a308c89fd8fcd37974200f0a36f6b673bf6d34ecb4999cf1086ce40342` | 0 | 6.3 s (16:08:47–16:08:54 UTC) | 6,656 MB |

- Namespace `F12S.R6.Enc` (not `F12S.R6`, to keep `D`, `cdiv`, `S` apart from the package's `F12S.cdiv` and from
  later leg names). Source headers name each pilot file taken over and its sha256.
- **Checker (`R6Enc`)**: `D = 2^64`, `piLoN piHiN piDen`, `cdiv`, `redN`, `xLo`, `xHi`, `pe8 pe10 po sden`, `sinHiX`,
  `absSinHiN`, `absSinHi`, `sumS`, `sumB`, `coefU` (= the pilot's `coefHi`), `checkS`, `checkB`, `rootLoOK`,
  `rootHiOK`, `rootLoOKQ`, `rootHiOKQ`, `logUpOK`, `logLoOK`, `allS`. **Dropped** from the pilot: the lower sine
  (`sinLoX`, `absSinLoN`, `absSinLo`; design §3.2: no sine lower bound needed) and every in-kernel candidate
  function (`force`, `rootNewton`, `rootFloor`, `rootLo`, `rootHi`, `logLo`, `logUp`): roots and logs come from the
  generator as certificates.
- **Soundness (`R6EncSound`)**: `pi_lo`, `pi_hi`; `sin_le_taylor`; `sinHiX_sound`; `absSinHiN_sound`,
  `absSinHi_sound`, `absSinHi_rat` (|sin πq| ≤ absSinHi q.num q.den / D); `coefU_le` (j : ℕ, j > 0, `coefR`);
  `coefU_sound` (n : ℤ ≠ 0, the expression of `coef`); **`coef_abs_le_coefU`**: `|coef (wn/wd) (hn/hd) n| ≤
  coefU wn wd hn hd |n| / D²` against `F12S.R6.coef` (new); `checkS_sound`, `checkB_sound`, `sumS_eq`, `sumB_eq`;
  `rootLoOK_sound`, `rootHiOK_sound`, `rootLoOKQ_sound`, `rootHiOKQ_sound` (k-th roots as `rpow (k:ℝ)⁻¹`, k = 2, 4, 6
  by argument), `sqrtLo_sound`, `sqrtHi_sound`, `sqrtLoQ_sound`, `sqrtHiQ_sound` (new: rational certificates for √),
  `logUpOK_sound`, `logLoOK_sound` (log₂ with certificate a/m), `allS_sound`.
- Axioms (R6CheckEnc): all ⊆ {propext, Classical.choice, Quot.sound}; no `Lean.ofReduceBool`, no
  `Lean.trustCompiler`. No `sorry`/`native_decide`/forbidden keyword.
- **Measured row** (`row4096` in `R6CheckEnc`, through my files): Σ_{j=1}^{4096} |sin(πj/7)|·|sin(3πj/1024)| /
  (π²·(3/1024)·j²) ≤ 1206/1000, by `checkS_sound … (by decide +kernel)`: **kernel type checking 1.56 s**
  (profiler), i.e. 0.38 ms per coefficient term (pilot: 0.39–0.44 ms); whole file 6.3 s wall, peak 6,656 MB (of which
  ≈ 6.5 GB is the Mathlib import via `R6Base`).
- **Second reading of the pilot's proofs**: I read `EvalDefs.lean`, `EvalSin.lean`, `EvalAbs.lean`, `EvalSum.lean`,
  `EvalRoot.lean` in full. Statements checked against their meaning: the Taylor sandwich S₁₀ ≤ sin ≤ S₁₁ on [0, 2]
  (alternating series, terms antitone since x² ≤ 6 ≤ (2i+2)(2i+3)); the integer polynomials are tied to S₁₁ by
  `S11_eq` (proved, so the 21!/(2i+1)!·D^(20−2i) coefficients are checked by Lean, not trusted); the reduction
  a mod b and b − r keeps x = πm/b ∈ [0, π/2] ⊂ [0, 2]; π from Mathlib's 20 digits with strict bounds; `coefU`
  rounds every step upward (cdiv, upper sines, π lower in the denominator); the certificate checks are exact
  integer inequalities; `logLoOK_sound` needs no p > 0 (a false check otherwise). No defect found, no hidden
  hypothesis. Changes in the take-over: only the deletions above (upper halves kept), renames, and the new bridge.
- Leg 6 not started: at 16:08:59 UTC `NOTES-A.md` says leg 1 "in progress" (only `R6Base` recorded as done), although
  `build/R6Trap.olean` exists (11:08 local); per the coordinator's instruction I hand back after leg 4.

## Leg 2: `R6Arith` (A1–A9) — DONE

Compiled on eventeo `~/research/f12s-r6/` with `compile.sh` (times from inside the lock):

| file | lines | sha256 | exit | wall | peak RSS |
|---|---:|---|---:|---:|---:|
| `src/R6Arith.lean` | 421 | `7e05ce34753027e270ab75e061130b48e5c149ba74fb3f7a3e0d9a119ca08c4c` | 0 | 7.2 s (16:04:27–16:04:35 UTC) | 6,630 MB |
| `src/R6CheckArith.lean` | 14 | `70a97ecd86276913e3608cb590ec7f7c1118093f83d6e5bb0b2036a4fa4201fc` | 0 | 4.3 s (16:04:46–16:04:50 UTC) | 6,509 MB |

- Imports: `R6Base`, `Arc` (for `Lumen.Address.long`, the bound g ≤ 10 used in A9), `Denominator`
  (`Lumen.Projection.den`). The design's leg table names `F12S.Defs` and `Lumen/Denominator` only; `Arc` is added for
  A9 (the design's §2.2 cites XII15 Lemma B for A9, which is `long`). Module names are flat (`Arc`, `Denominator`).
- Statements A1 `step_dvd`, A2 `e_bounds`, A3 `den_eq`, A4 `R_unit`, `axis_den`, A5 `det_dvd'`, A6 `den_multiple`,
  A7 `elim5`, A8 `no_4_4_4_8`, A9 `gd_rows`: verbatim from `sketch/round6/R6Defs.lean` (checked by a script comparing
  the whitespace-normalised statement text: all ten identical). No `sorry`, no forbidden keyword.
- Axioms (R6CheckArith): all ten ⊆ {propext, Classical.choice, Quot.sound}; `den_eq`, `det_dvd'`, `den_multiple`
  use only propext, Quot.sound.
- Public helpers in the file (namespace `F12S.R6`), usable by later legs: `div_gcd_mul` (m/gcd(m,ab) =
  (m/gcd(m,a))/gcd(m/gcd(m,a), b)), `igcd` (Int.gcd ↑Z b = Nat.gcd Z |b|, rfl), `g_pos`, `g_dvd_e`, `Z_mul_e`,
  `Z_pos`, `x2_eq` (x² = g·y), `rel_cancel` (Q·(x·y) = mA + u), `Z_dvd_r_mul` (Z ∣ r(i,j)·(i + jR)),
  `le_abs_mul_div`.
- Proof notes: A4 by an explicit Bezout witness (y, f·c) with x² = g·y, e = g·f, g − Rx² = m·c; A7 shows
  m ∣ R³u² − gQ² first (explicit witness, `linear_combination`), then H₀ = gcd(Z, L + nR); A9 by `interval_cases`
  on g ≤ 10 and d ∣ g² with g ∣ d. Several hypotheses of the frozen statements are unused (linter silenced
  with `set_option linter.unusedVariables false`): superfluous, not wrong, so no change proposed.
- Deviations: none in statements. Private copies: none. Added hypotheses: none.
- Lemma names differing from older Mathlib, for later legs: `Nat.gcd_mul_dvd_mul_gcd` does not exist here (use the
  GCDMonoid `gcd_mul_dvd_mul_gcd`); `Int.natAbs_ofNat` does not exist (use `Int.natAbs_natCast`).

Leg 4 readiness: the pilot's `e0-work/NOTES-E0.md` has its "## Interface" section and a final compile (16:00–16:02
UTC); leg 4 can start from `e0-work/src/` as it stands.
