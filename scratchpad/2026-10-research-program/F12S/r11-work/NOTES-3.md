# Notes of builder 3 (round 11, four builders): legs L5, L6, L7, L3, L4, L21, L22

## State and next step

(written 06:59 UTC) L5 DONE. Next: L6 (M1b `mid_quad`, `R11M1Quad`), importing `R11M1Seg7` for `l5_expand`.
Nothing of mine runs on eventeo.

## L5 (M1 `mid7_digit`, `R11M1Seg7`, 330 lines; check `R11CheckL5`): DONE

- Route: ten monomials of the cube polynomial (`l5_cube_expand`), sum of `cubeCoef·g` above any cut (`l5_expand`,
  reused by L6/L7), above `cut7` only `a³z^(3L)`, `3a²(c−a)z^(2L+v)` (`l5_expand7`); `m³n³ = b^K·H + PL` directly
  from `mn = Y + Z`; `|PL| ≤ 4m³b^cut7 < b^kn` (`l5_low_bound`); round 8's `mid_floor`, `mid_pow_cube`;
  `l5_real` = round 8's `mid_real` for any cut. Imports `R11Defs`, `R8SMiddle`.
- Compile 06:57:22 UTC, exit 0, 25.1 s, 6,696 MB (first attempt). Check file 06:58 UTC, exit 0; axioms
  `'F12S.R11.mid7_digit' depends on axioms: [propext, Classical.choice, Quot.sound]`.
- Helpers: `l5_mono_sum`, `l5_cube_expand`, `l5_expand`, `l5_expand7`, `l5_real`, `l5_low_bound`.
