# Notes of builder 3 (round 11, four builders): legs L5, L6, L7, L3, L4, L21, L22

## State and next step

(written 07:33 UTC) L5, L6, L7, L3, L4 DONE. Next: L21 (M3 `mid_ineq`, `R11M3Mid`), then L22 (A1). Nothing of
mine runs on eventeo. Compile helper: `b3tools/c.sh <Module>` (scp + shared `compile.sh`).

## L4 (Y2 `gauss_gen`, `R11Y2Gauss`, 128 lines; check `R11CheckL4`): DONE

- `g = gcd(m, |hX|)`, `A = hX/g`, `r = m/g`, `gcd(A, r) = 1` by `Nat.coprime_div_gcd_div_gcd`; `T ≤ r`: package
  `Lumen.Fejer.lemmaC` after `l4_U_tent`; `r = 1`: `l4_U_eq`, `l4_U_one` (round 10's `x3_U_eq`, `x3_U_one` with the
  quadratic phase as a hypothesis), `x3_DT`. Imports `R11Defs`, `R10X3Gauss`.
- Compile 07:31:07 UTC, exit 0, 5.1 s, 6,572 MB (fourth attempt: lemma names). Check 07:32:25 UTC, exit 0;
  `'F12S.R11.gauss_gen' depends on axioms: [propext, Classical.choice, Quot.sound]`.
- Helpers: `l4_U_tent`, `l4_U_eq`, `l4_U_one`.

## L3 (Y1 `cert_cross`, `R11Y1Cert`, 181 lines; check `R11CheckL3`): DONE

- The body is round 10's `cert1` proof verbatim with two substitutions (`CrossWin` for `Window.disjoint`,
  `Ugen m F` for `Ucube m x`); uses `x1_*` of `R10X1Cert`/`R10X1Ft`. Imports `R11Defs`, `R10X1Cert` (deviation from
  the leg table's `R10X1Ft`: `x1_norm_eX`, `x1_wsum` etc. live in `R10X1Cert`).
- Compile 07:23:59 UTC, exit 0, 18.2 s, 6,600 MB. Check 07:27:42 UTC, exit 0;
  `'F12S.R11.cert_cross' depends on axioms: [propext, Classical.choice, Quot.sound]`.
- Helper: `l3_norm_U`.

## L7 (M2 `cross_windows`, `R11M2Cross`, 234 lines; check `R11CheckL7`): DONE

- Each label is a digit of `n²`/`n³` at a position inside the power; `word_inj` closes (`l7_close`). High squares
  of `a`: `sq_key` + `square_high`; low squares of `c`: `square_low` with `y = n² mod b^v`; low cubes of `c`:
  `F12S.C70.dig_low_eq_lab`; high cubes of `a`: `cu_key` + `F12S.C70.fracDig_eq_lab`; segment `X₁`: round 8's
  `mid_cube_digit` (sum = `X1` by `l6_sums1`); segment `X₇`: L5's `mid7_digit`. `l7_lowdiv` copies the body of
  `Next.C0.low_end`. Imports `R11M1Quad`.
- Compile 07:16:58 UTC, exit 0, 7.1 s, 6,589 MB (second attempt: a wrong witness and two unqualified names).
  Check 07:19:54 UTC, exit 0; `'F12S.R11.cross_windows' depends on axioms: [propext, Classical.choice, Quot.sound]`.
- Helpers: `l7_len`, `l7_close`, `l7_lowdiv`, `l7_sqhi`, `l7_sqlo`, `l7_culo`, `l7_cuhi`, `l7_mid1`, `l7_mid7`.

## L6 (M1b `mid_quad`, `R11M1Quad`, 137 lines; check `R11CheckL6`): DONE

- `l6_gen`: `Fcut k = X·C(k,2) + (−X/m + (2X − W))k + Fcut 0` (pure algebra); `l6_sums1`, `l6_sums7`: `X = X₁`,
  `X₇` and `2X − W = 8c₁` (`a = 2A`, `c = 2C`) from `l5_expand`; `l6_form` assembles. Imports `R11M1Seg7`.
- Compile 07:04:13 UTC, exit 0, 5.7 s, 6,580 MB. Check 07:07:24 UTC, exit 0;
  `'F12S.R11.mid_quad' depends on axioms: [propext, Classical.choice, Quot.sound]`.
- Helpers: `l6_gen`, `l6_quad`, `l6_sums1`, `l6_sums7`, `l6_form`.

## L5 (M1 `mid7_digit`, `R11M1Seg7`, 286 lines; check `R11CheckL5`): DONE

- Route: ten monomials of the cube polynomial (`l5_cube_expand`), sum of `cubeCoef·g` above any cut (`l5_expand`,
  reused by L6/L7), above `cut7` only `a³z^(3L)`, `3a²(c−a)z^(2L+v)` (`l5_expand7`); `m³n³ = b^K·H + PL` directly
  from `mn = Y + Z`; `|PL| ≤ 4m³b^cut7 < b^kn` (`l5_low_bound`); round 8's `mid_floor`, `mid_pow_cube`;
  `l5_real` = round 8's `mid_real` for any cut. Imports `R11Defs`, `R8SMiddle`.
- Compile 06:57:22 UTC, exit 0, 25.1 s, 6,696 MB (first attempt). Check file 06:58 UTC, exit 0; axioms
  `'F12S.R11.mid7_digit' depends on axioms: [propext, Classical.choice, Quot.sound]`.
- Helpers: `l5_mono_sum`, `l5_cube_expand`, `l5_expand`, `l5_expand7`, `l5_real`, `l5_low_bound`.
