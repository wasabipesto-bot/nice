# Notes of builder 1 (layer and grid), round 12

## State

(09:33 UTC) Started 09:20 UTC. L1, L2, L3 DONE. Working on L8 (C1 `seg_cert`). Remaining after it: L9, L10, L11,
L25, L15. Nothing of mine runs on ivory or eventeo.

## L3 (C0 `cube_bounds`, `R12C0Cube`): DONE (09:32 UTC)

- File `src/R12C0Cube.lean`, 208 lines, sha256 `5cce2711…66ca9` (same on eventeo); imports `R12G3Quad`.
- Check `src/R12CheckL3.lean` (statement generated from the sketch's text), sha256 `9e939ac1…a7136`.
- Compile: exit 0, 6.9 s (module), 5.0 s (check); peak 6,596 MB.
- `#print axioms cube_bounds`: `[propext, Classical.choice, Quot.sound]`.
- Route: G3 with `ψ(κ) = h·F(k₀ + κ)/m`, `h·c₁·r = m·s`, `β = (A·k₀ + s)/r + η·A/(r·m)` (exact, no integer
  correction). (ii): `r·β + η_r = ±(A/m + η_r) + integer` (cases η = ±1, r even/odd), `sin²` agrees.
  Expansion: the integer `A·k₀ + s` shifts the kernel index modulo r; `D_T` has period 1.
- Helpers: `c0_sin_sq_add_nat`, `c0_DT_add_one`, `c0_DT_add_int`, `c0_window`, `c0_sum_shift`, `c0_sin_sq_int`,
  `c0_sin_sq_of`, `c0_trans`. No `set_option`.
- First compile (09:29) failed: a dependent `rw` under `if`, an unknown name (`Int.emod_add_ediv` →
  `Int.emod_add_mul_ediv`), and a heartbeat timeout of `congr 1`; repaired, second compile exit 0.

## L2 (G3 `quad_bounds`, `R12G3Quad`): DONE (09:25 UTC)

- File `src/R12G3Quad.lean`, 134 lines, sha256 `48394f98…6b6301` (same on eventeo); imports `R10X3Gauss`.
- Check `src/R12CheckL2.lean`, sha256 `8939a219…21c1a`.
- Compile: exit 0, 7.6 s (module), 5.0 s (check); peak 6,580 MB. Axioms: `[propext, Classical.choice,
  Quot.sound]`.
- Route: round 10's `lemma8` at the centre 0 with the phase given modulo integers: `g3_tent` (Q is Lemma C's
  `tent`), (i), (i′) by `Lumen.Fejer.lemmaC` and `x3_rho_le`; `g3_eq` (Lemma 7 inside Q, `x3_expand`,
  `x3_kernel`), `g3_le` (`x3_c_norm`); (ii) by `x3_classes`, (iv) by `x3_DT`. Helpers `g3_tent`, `g3_eq`, `g3_le`.
  No `set_option`.

## L1 (G0 `phase_Fq`, G1 `seg_high`, G2 `seg_low`, `R12G1Seg`): DONE (09:22 UTC)

- File `src/R12G1Seg.lean`, 60 lines, sha256 `3fa752fd…d0af42` (same on eventeo); imports `R12Defs`, `Windows`,
  `F12S.C70.Bridge`.
- Check `src/R12CheckL1.lean`, sha256 `5f18b1b0…5898f2`.
- Compile: exit 0, 5.1 s (module), 4.9 s (check); peak 6,552 MB. Axioms of all three: `[propext,
  Classical.choice, Quot.sound]`.
- Route: `Window.high`/`Window.low` for `disjoint` and `win`; `cinj` from `C70.highOK_inj` (with `lead0 ≤ 2`) and
  `C70.lowOK_inj` through `cube_eq`. Helper `g1_cinj_of`. No `set_option`.

## Statement identity

The frozen statements are compared with a whitespace-normalised text comparison against
`F12S/sketch/round12/R12Layer.lean` (theorem name to `:= by`), and every check file's `example` is generated from
the sketch's text: `phase_Fq`, `seg_high`, `seg_low`, `quad_bounds`, `cube_bounds` identical.
