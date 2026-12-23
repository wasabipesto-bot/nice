# Notes of builder D, round 8 (newest leg first)

## S12 update (2026-12-23 19:42 UTC): `hS7` now has the primed type `stage_cross'`

`src/R8SFinal.lean` (144 lines, sha256 `5520ee70b81ead3d3af3bbd3374a955d2dc912126267e0abbf0093b1d5a05ff4`, exit 0,
6.0 s, 6.6 GB; `R8SCheckFinal` exit 0, axioms `[propext, Classical.choice, Quot.sound]`). Forms of the three stage
hypotheses now:

| hypothesis | form | who discharges it |
|---|---|---|
| `hS6` | frozen `stage_pass2` | S9 (`R8SPass`) |
| `hS7` | **primed `stage_cross'`** = frozen + `(hu1 : 1 ≤ u) (hv1 : 1 ≤ v)` after `hcm` (builder E's order) | S10: `stage_cross_H test_sep' stage_pass2 …` |
| `hS8` | frozen `stage_pair` | S11: `stage_pair_H test_sep' stage_pass2 …` |

`Field55s` supplies `1 ≤ u`, `1 ≤ v` (its `hu`, `hv`), so the conclusion is unchanged.

## Leg S12 (`R8SFinal`: S9 `c12_55s_of_ledger`): DONE against explicit hypotheses (2026-12-23 19:32 UTC)

| file | lines | sha256 | exit | wall | peak |
|---|---:|---|---:|---:|---:|
| `src/R8SFinal.lean` (imports `R8SDefs2`, `F12S.Endpoints`, `F12S.Next.C0`) | 143 | `ea4a130050ac8f3b48db71d43e20170a1636ab4aa5e2def5e88e8ede5586f4d8` | 0 | 6.1 s | 6554 MB |
| `src/R8SCheckFinal.lean` | 3 | `c82f8ca5f11f97605e600d11dded646d10f980a6d507175deabfbee6c4100964` | 0 | 5.0 s | — |

Axioms of `c12_55s_of_ledger`: `[propext, Classical.choice, Quot.sound]`. No `sorry`. The frozen statement
`c12_55s_of_ledger {rows} (hL : Ledger55 rows) : Field55s` is kept; it gets three explicit hypotheses (rule 3), each
the frozen type of a stage theorem, quantified over `rows` as in the sketch, so that the final form is
`c12_55s_of_ledger hL stage_pass2 stage_cross stage_pair`:

| hypothesis | type (frozen, `R8S.lean`) | who discharges it |
|---|---|---|
| `hS6` | `stage_pass2` (S6) | leg S9 (`R8SPass`, builder A per the director) |
| `hS7` | `stage_cross` (S7) | leg S10 (`R8SCrossStage`, builder E) |
| `hS8` | `stage_pair` (S8) | leg S11 (`R8SPair`, builder E; its `stage_pair_H` with `hT1`, `hS6` must first lose them) |

Not used: S5 `stage_extract` (inside S6, S8), W1, W2 (inside S7, S8). If a stage is proved only in a primed form,
the hypothesis here changes to that form; none of S6–S8 has been announced primed so far (T1's `test_sep'` is inside
them). Used from the package: `Next.c12_0_holds` (C12.0: `u + v = ⌈b/5⌉`, `J(c) ≥ v`, `K(a) ≥ u`), `lowOK_zero`,
`lowOK_top`, `not_highOK` (`F12S.Endpoints`).

Exported (names in no sketch): `not_KGe_top`, `not_JGe_zero`, `not_JGe_top`, `KGe_mono`, `JGe_mono`, `gN_zero`,
`gN_self`, `other_run` (`u + v = ⌈(m+1)/5⌉`, `u < ⌈.115m⌉ ⇒ ⌈.085m⌉ ≤ v`), `tenth_run`, `m_big`, `E85_ge`.

Degenerate values tested (header of the file): `c = 0` (the field allows it): excluded by `lowOK_zero` once `v ≥
⌈.085m⌉` (branch a) or by `g(0) = m ≠ 7` (branch c); `c = m`: `lowOK_top` resp. `g(m) = m`; `a = m`: `g(m) = m`
(branch a) or `not_highOK` with `u ≥ ⌈.085m⌉ ≥ 8` (branch c); small runs cannot occur (the long run is `≥ m/10`, the
other `≥ ⌈.085m⌉` by `other_run`, exact with the ceilings, checked by `omega`); `Ledger55 []` is false (vacuous).
No change to any frozen statement.
