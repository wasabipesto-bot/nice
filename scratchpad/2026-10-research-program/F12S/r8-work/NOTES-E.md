# NOTES-E (round 8, builder E), newest leg first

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
