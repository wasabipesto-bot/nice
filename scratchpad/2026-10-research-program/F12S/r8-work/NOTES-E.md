# NOTES-E (round 8, builder E), newest leg first

R8SDefs2 DONE (2026-12-23 19:23:55 UTC, exit 0, 5.0 s, 6,516 MB): `src/R8SDefs2.lean`, sha256 f2ade2b6f160e7cf2f3ad720db21689ea2b9d06c4387bb6fb3739309f7924e3e. It imports `R8SDefs` and holds exactly `E85` and `E115`, verbatim from `sketch/round8/R8S.lean` (namespace `F12S.R8.S`), as the director decided. `build/R8SDefs2.olean` exists.

## Leg S8 (T2): statements written before proving (2026-12-23 19:50 UTC)

**Weighted core `ext_core` (`R8SExtractCore`, imports `R8STest`).** It is `sep_core` at `q = 1` with two changes,
for `g = 7`, `7 ∣ X` (heavy-seven §3, XII15 Proposition 1):
- the lift is the sawtooth `t(k) = 7·(f(k) − round f(k))`, `f(k) = (F(k) − εx²/m)/7`, instead of an affine lift;
- the tent weights are multiplied by `Λ(f(k))`.

Hypotheses on `Λ : ℝ → ℝ`:
- `Λ ≥ 0`;
- `Λ(y) > 0 → |y − round y| < a₀` (vanishing needs `7a₀ + 2/(m+1) ≤ p − c`);
- `∀ λ, ∃ c : ℤ → ℝ, c ≥ 0, HasSum c 1, ∀ y, HasSum (j ↦ c_j·e(j y)) (Λ(y)·e(λ(y − round y)))`
  (Lemma F (i) as a hypothesis).

Conclusion (same shape as `sep_core`): `∃ G I, (w − p)·Σ_v tent(v)·Λ(f(k₀+v)) ≤ I ∧ HasSum G I ∧ ∀ ij,
‖G ij‖ ≤ (on the line ? 0 : |Pt|·|coef|·ρ_T(red m (1²(l + nR)X)))`. The mode bound is unchanged because
`e(j·f(k))` adds `j·(X/7)·C(k, 2) ∈ ℤ·C(k, 2)` plus linear terms, and Lemma C is uniform in the linear coefficient.

**Degenerate values.**
- Weight `≡ 1` is NOT a special case of `sep_core`: `Λ ≡ 1` violates the support hypothesis for `a₀ ≤ 1/2`, and
  with `a₀ > 1/2` `hplat` (`7a₀ < 1`) fails. The lift is a sawtooth, not affine, so `sep_core` is not a corollary.
- `Λ ≡ 0` gives `0 ≤ I = 0`: true and trivial.
- `a₀ ≤ 0` forces `Λ ≡ 0`.
- `ε`, `A`, `T ≥ 1`, `l₀, n₀ ≠ 0` behave as in `sep_core`.

**T2 as `test_extract'`.** Rule 5: the frozen T2 is false as stated, for two reasons.
1. `Window m x (E85 m) ε A lo hi` puts no condition on `lo, hi` (with `lo > hi` the window is vacuous), so the
   Fejér window of half-width `T ≈ .0424m` need not fit. Added: `(hlohi : (E85 m : ℤ) − 7 ≤ hi − lo)`. Both windows
   the stages use satisfy it: high `[2, E − 5]` and low `[−E, −1]`.
2. It needs the mixed-mode estimates `hS3 : S3Est w h p c (7 * 1 ^ 2 / M55)`, exactly as A's `test_sep'` (rule 3,
   until S3 is DONE).
No positivity hypothesis is needed: `f = .0424` is fixed, so `2 < f·M55` holds numerically. Lemma F (i) and (ii)
enter as explicit hypotheses `hFi`, `hFii` (types below).

## FOR BUILDER B (Lemma F types that T2 consumes; `a₀ = 26/1000` instantiated, `Λ = cutL a₀`)

    hFi : ∀ lam : ℝ, ∃ cf : ℤ → ℝ, (∀ j, 0 ≤ cf j) ∧ HasSum cf 1 ∧ ∀ y : ℝ,
      HasSum (fun j : ℤ => ((cf j : ℝ) : ℂ) * WeylTop.ee ((j : ℝ) * y))
        (((max 0 (1 - WeylTop.distInt y / (26 / 1000)) : ℝ) : ℂ) * WeylTop.ee (lam * (y - round y)))

(a general-`a₀` form `∀ a₀, 0 < a₀ → a₀ < 1/2 → ∀ lam, ∃ cf …` with `cutL a₀ y` in place of the `max` also works:
`cutL` unfolds to it). The coefficients must not depend on `y` (they are `a₀·sinc²(a₀(j − lam))` in the text).
`hFii` is your `lemmaF_ii` as stated in `R8SFcut` at `a₀ = 26/1000`, `Q₁ = 80`: I use it unchanged.


## Leg S10 (`R8SCrossStage`: S7 `stage_cross`): DONE against explicit T1 and S6 (2026-12-23 19:36 UTC)

**Rule-5 change (first): `stage_cross` needs `1 ≤ u` and `1 ≤ v`.** With `u = 0` the word is `[c]^v` and `a` does not
occur in it. The second conjunct (`m ≤ 10v ∧ gN c = 7 → gN a = 7`) then asserts something about an arbitrary `a`.
That is false unless no one-run word is nice, which is not proved here. `v = 0` breaks the first conjunct the same
way. The field `Field55s` supplies both hypotheses, so S9 has them. The primed form is
`stage_cross' = frozen + (hu1 : 1 ≤ u) (hv1 : 1 ≤ v)`. It is built now as `stage_cross_H` with `hu1`, `hv1` and the
explicit T1 and S6.

`stage_cross_H` = `stage_cross'` plus `(hT1 : <A's test_sep'>)` and `(hS6 : <frozen S6, with E85/E115>)`, the same
forms as in `stage_pair_H`. FOR THE ASSEMBLY: `stage_cross' … := stage_cross_H test_sep' stage_pass2 …`.

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R8SCrossStage.lean` (imports `R8SPair`, `R8SCross`, `R8SDefs2`) | 401 | `380c695d5189e455ea71fd04fe00b7f735231628bf9320191c87a3e3c1fb1ecc` | 0 | 39.4 s (19:35 UTC) | — |
| `src/R8SCheckCrossStage.lean` | 5 | `408e61f5bf05e7e2c187e2994f3a887d963f1ce452628111a12fc37b7bf6d8f9` | 0 | 5.0 s (19:38:29) | 6,517 MB |

Axioms of `stage_cross_H` and `cross_contra`: `[propext, Classical.choice, Quot.sound]`; `E85_eq`: none. Three
failed compiles (wrong names of `Lumen.Address.low/high`, a missing import, and `E115 m` vs `E115 (7·2^i)` atoms).

Proof (heavy-seven §4 "Force the second seven"), for the long run `a` (the case `c` is symmetric):
1. S6 on `a` gives `u < ⌈.115m⌉`. With C12.0's `u + v = ⌈b/5⌉` this gives `v ≥ ⌈.085m⌉`.
2. `low` and `g_bound` give `gN c ≤ 11`. `cross_g_cases` gives `gN c ∈ {1, 4}` when `≠ 7`; it uses `m = 7·2^i`
   and `16 ∣ m`, which exclude 2 and 8.
3. `cross_contra`:
   - Take W1's window: the square of `c` over `⌈.085m⌉` against the cube of `a` on `[2, ⌈m/10⌉ − 5]`.
   - Use step `q = 8`. The lift `φ` moves by `±392/m` per step, and `F − εx²/m − φ ∈ 4ℤ ⊆ gℤ`.
   - The centre is `k₀ = lo + 8T + 8⌊r₀/δ⌋`, with `T = ⌈2·10⁻⁵m⌉` and `d₀ = δT`.
   - T1 with row 5 (`Qp = 8`) against `Err < w − p` gives the contradiction.

Exported (names in no sketch): `E85_eq`, `E115_eq` (the `rfl` lemmas for the assembly), `cross_gcd_cube`,
`cross_g_cases`, `cross_contra`, `stage_cross_H`. `R8SPair` keeps its literal `cdiv (85 * …) 1000`. It is `rfl`-equal
to `E85` (`E85_eq`), so `stage_pair_H … hu hv` accepts `E85`-typed hypotheses directly.

## FOR THE DIRECTOR (decided 19:22 UTC: `R8SDefs2`, done): `E85`, `E115` are defined nowhere shared

The sketch `R8S.lean` defines `E85 m := cdiv (85 * m) 1000` and `E115 m := cdiv (115 * m) 1000`, which S5, S6 and S8
use. `R8SDefs` (the shared file) does not contain them, and no leg may define a sketch declaration. My S8 is
therefore stated with the literal `cdiv (85 * (7 * 2 ^ i)) 1000`, which equals `E85` by `rfl`. Proposal: one shared
file (for example `R8SDefs2`, two defs, copied verbatim) created by whoever the director names. All legs then import
it, and the frozen `stage_pair` becomes a one-liner.

## Leg S11 (`R8SPair`: S8 `stage_pair`): DONE against explicit T1 and S6 (2026-12-23 19:17 UTC)

Proved as `stage_pair_H` = the frozen S8 with three differences. All three are rule 3, not rule 5: no correction to
the frozen statement was found.
1. `(hT1 : <test_sep' type>)`: builder A's announced `test_sep'`, i.e. the frozen T1 plus `(hfM : 2 < f * M55)`
   placed after `hfT`. It is the same as A's text minus A's temporary `hS3`.
2. `(hS6 : <frozen stage_pass2 type>)`.
3. `E85` written as `cdiv (85 * ·) 1000` (see the section above).

**FOR THE ASSEMBLY:**
- `hT1` is discharged by A's `test_sep'` once its `hS3` is dropped: pass `fun … => test_sep' …` with the same
  arguments.
- `hS6` is discharged by A's `stage_pass2` (leg S9, `R8SPass`).
- Then the frozen `stage_pair hL hi hd hN … hu hv := stage_pair_H test_sep' stage_pass2 hL hi …`, once `E85` exists
  in a shared file.

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R8SPair.lean` (imports `R8SMiddle`) | 467 | `665f8548e76de08be980a34f0df6e9dcaf8ded1eaaa306a15f7d459fdcba23fe` | 0 | 32.0 s (19:16:42 UTC start) | — |
| `src/R8SCheckPair.lean` | 5 | `62ec0df21a96dfe5656a137dde4e5a663faa366cf61d5e7e6823341f01a55ff7` | 0 | 5.1 s (19:20:16) | 6,516 MB |

Axioms of `stage_pair_H`, `pair_sum`, `pair_X_eq`: `[propext, Classical.choice, Quot.sound]`.
`set_option maxHeartbeats 1000000 in` on `stage_pair_H`. One failed compile (19:13).

Proof (heavy-seven §4, "Both gcds seven"):
1. C12.0 (`Next.c12_0_holds`) gives `KGe a u` and `JGe c v`. These are lowered to `⌈.085m⌉`, and S6 is applied to
   both digits. `pair_sum` then gives `a + c = m`: equal signs force `m ∣ a − c`, opposite signs `m ∣ a + c`. It uses
   `7 ∣ a, c`, that both are odd (`16 ∣ m`), and that `a² ± ac + c²` is odd.
2. `pair_X_eq`: `X = 3ac² − 2c³`. With `c = m − a` this gives `X = ±245 + 7mK`, hence `m ∤ X` and `gcd(X, m) = 7`.
   `pair_coeff_dvd`: `7 ∣ Y_f`.
3. `pair_Fmid_int`, `pair_Fmid_quad`:
   - `Fmid = X/m² + (W − (k+1)X)/m + Q(k)`, with `7 ∣ Q(k)`;
   - `Fmid` is quadratic in `k` with coefficient `X`.
4. Choose `k₀ = v + 4 + T + ⌊r₀/δ⌋` with `δ = 245/m`. There the residue of `Fmid − a²/m` modulo 7 lies in
   `[0, δ)`. The lift is `t(j) = κ₀ − sδj`, with `|t| ≤ δT`, `T = ⌈f m⌉`, `f = 2·10⁻⁵`. The progression stays
   inside W2's segment because `m/35 + 2T + 6 ≤ .085m`.
5. W2 `middle_runs`, restricted to the progression, then T1 with row 6 (`complete` + `rows_ok`). Row 6 gives
   `Err < w − p`, which contradicts T1.

Exported (names in no sketch): `pair_seven_dvd`, `pair_odd`, `pair_coprime_odd`, `pair_sum`, `pair_X_eq`,
`pair_coeff_dvd`, `pair_Fmid_int`, `pair_Fmid_quad`, `stage_pair_H`.

## Leg S1 (`R8SCross`: W1 `cross_runs`): DONE (2026-12-23 19:06 UTC)

The frozen statement is proved verbatim (checked by script). No primed version: `u + v = ⌈b/5⌉` is NOT needed.
Every window label is identified as an actual digit of `n²` or `n³` of the word itself:
- high square: `square_high` + `C0.sq_key`;
- low cube: `C70.dig_low_eq_lab` + `C0.dig_mod`;
- low square: `Labels.square_low` + `dig_mod`;
- high cube: `C70.fracDig_eq_lab` + `C0.cu_key`.
`C0.word_inj` then separates the two sets of digits. The low residues `n² mod b^v`, `n³ mod b^v` are those of
`C0.low_end` (its two divisibilities, re-derived inline because `low_end` only gives `LowOK` as an existential).

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R8SCross.lean` (imports `R8SDefs`, `F12S.Next.C0`) | 124 | `955707704047ab7492cd1ff1d5b4c3788e859a024cdf6fdcde750eefb7ee9cc9` | 0 | 9.1 s (19:06 UTC) | — |
| `src/R8SCheckCross.lean` | 3 | `4c72e10a4b6873fc12c260f91c374bbb882bc8ba168048abf429cd2252dc22b7` | 0 | 5.0 s (19:06:24) | 6,506 MB |

Axioms of `cross_runs`: `[propext, Classical.choice, Quot.sound]`. Four failed compiles before (omega on an
unassigned metavariable, named-argument typo, a `m + 1 − 1` form). Exported: nothing beyond `cross_runs`.

## Leg S5 (`R8SMiddle`: W2 `middle_runs`): DONE (2026-12-23 18:56 UTC)

The frozen statement is proved verbatim (checked by script against `sketch/round8/R8S.lean`). No primed version.

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R8SMiddle.lean` (imports `R8SDefs`, `F12S.Next.C0`) | 360 | `66a4df827e7dd647a27c0fede93c37d7fe786fd7724d49e5bc356e0cceab1702` | 0 | 29.1 s (18:53:39 UTC start) | — |
| `src/R8SCheckMiddle.lean` | 5 | `b806eff15917647ba5212b370c518511999b68f0978dc79b8ca1a0d1fa80ac9e` | 0 | 5.1 s (18:56:17) | 6,514 MB |

Axioms of `middle_runs` and `mid_cube_digit`: `[propext, Classical.choice, Quot.sound]`. Three compiles failed
before this one (18:45, 18:51: type errors, a parse error, and a heartbeat timeout of the single large lemma, fixed
by splitting it into five lemmas).

Proof outline:
- `mid_cube_digit`: the cube digit at `k` equals `digit m (Fmid k/m)`. It is assembled from:
  - `mid_poly_split`: `P = P_low + z^(v+w)·midG`, proved by `ring` after `v = w + p`, `u = w + q`.
  - The coefficients of `P` in `(v, v + w)` vanish.
  - `m³n³ = P(b) = b^(k+1)·H + P_low(b)`, with `H ≡ R (mod m³)` by `mid_pow_cube`.
  - `mid_real`: `Fmid k/m = R/m³`.
  - `mid_PL_bound`: `|P_low(b)| < b^k`.
  - `mid_floor`: `C0.floor_key` plus `m ∤ X`.
- The square side: `Labels.square_high` and `C0.sq_key`. Positions are bounded by `PropV.len_cu_ge`; the
  collision is excluded by `C0.word_inj`.

Exported (names in no sketch): `mid_pow_cube`, `midG` (a def), `mid_poly_split`, `mid_PL_bound`, `mid_floor`,
`mid_real`, `mid_cube_digit`. File option: `linter.unusedVariables false`.

### Before proving: check of the frozen W2 against XII8 Lemma 3

XII8 Lemma 3 read (`PUSH24/XII8/PROOF.md` §1, Lemmas 1 and 3). The frozen W2 was checked against its conditions
before proving anything:
- k at least four above the preceding exponent: `k ≥ v + 4`. Below `k` the only exponents are 0 and `v`, because
  `2v` and `L = u + v` are both `> k`.
- b ≥ 8: from `16·10⁶ ≤ m`.
- An empty middle segment: excluded by `8 ≤ E ≤ min(u, v)`.
- `m ∤ X`: the hypothesis `hX`.
No `u + v = ⌈b/5⌉` is needed. **No primed version is needed.**

Plan: an integer form of XII8 Lemma 1 (p = 3), reusing `C0.floor_key`, `C0.sq_key`, `C0.word_inj` and
`Labels.square_high`/`rat_digit`.
