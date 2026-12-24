# Notes of builder 3 (round 11, four builders): legs L5, L6, L7, L3, L4, L21, L22

## State and next step

(written 08:08 UTC) ALL SEVEN LEGS DONE: L5, L6, L7, L3, L4, L21, L22 (each: frozen name and statement, compared
token for token with the sketch by script and checked by the `example` of its `R11Check<Leg>` file; exit 0;
axioms `propext, Classical.choice, Quot.sound`; no `sorry`). Sources on ivory and eventeo have equal sha256. Nothing
of mine runs on eventeo. Compile helper: `b3tools/c.sh <Module>`.

## L22 (A1 `pair_alg`, `R11A1Alg`, 381 lines; check `R11CheckL22`): DONE

- Route: end rows with `i = 3t/Q` (`l22_row`); in `ZMod P`: `i ≡ 3A³`, `j ≡ 3C³`, `u = 3t₇ + 2di ≡ 9dA²C`,
  `v ≡ 9fAC²`; the contributor's `lift_pair` (ported from `contrib/lumen/eight-bridge/Pair.lean` as
  `l22_lift_zero`, `l22_lift_pair`) gives `u³ = 27d³i²j`; `3d ∣ u` (`Int.pow_dvd_pow_iff`), `k³ = i²j`, and over
  the ten row values `|i| = |j|` (`l22_cubeN`, `decide +kernel`, organised by the cube identity as design risk 6
  asks); `k = j`, `A² ≡ C²`, `C ≡ ±A`. Parity: `i ≡ y (mod 2)` on every row, so `|i| = |j|` gives equal parity;
  both even is the hypothesis `hpar`. Equal multipliers `Q ∈ {2, 6}` are impossible (`l22_same`: the text's
  parity argument of §2.3's last paragraph, `σ = 1` by `A ≡ C (mod 4P)`, `σ = −1` by `C = 4P − A` and `h_C`
  even); this covers `|i| ∈ {1, 5, 7, 15, 21}` and both `Q = 2` (D-1). The rest (`l22_key`, by literal case
  split) is the conclusion. The text's `−5α` step for `σ = −1` is not needed: `l22_same` covers it.
- `set_option maxHeartbeats 1000000 in` on `pair_alg` (the default 200000 ran out on the whole proof).
- Compile 08:05:22 UTC, exit 0, 43.7 s, 7,211 MB (fifth attempt: omega over large disjunctions timed out; split
  into `l22_key` with literal substitution). Check 08:06:19 UTC, exit 0;
  `'F12S.R11.pair_alg' depends on axioms: [propext, Classical.choice, Quot.sound]`. Imports `R11Defs` only.
- Helpers: `l22_lift_zero`, `l22_lift_pair`, `l22_row`, `l22_cubeN`, `l22_cube`, `l22_ne`, `l22_cast`, `l22_y_ne`,
  `l22_mid`, `l22_hodd`, `l22_same`, `l22_key`.

## L21 (M3 `mid_ineq`, `R11M3Mid`, 316 lines; check `R11CheckL21`): DONE

- `l21_core`: leg L16's `l16_core` with `cert_cross` (Y1) on the longer end's window (`Window.high`/`low`, median
  weights of `median_mass` at `T₂ = (B − 3)/2`, `3999P ≤ 10000T₂`) against the cube window of half-width `T8 P` in
  the segment (M2 parts 3/4, D-4); `gauss_gen` (Y2) with `X = 8Z`: `r = P` at `P ∤ h` (`l21_nondiv`), `r = 1` at
  `jP` with `D_T(jc₁ − jZ/8P) = D_T(jZ/8P)` (`l21_div`, `l21_DT_shift`); `|U(−h)| = |U(h)|` (`l21_U_neg`); cost
  `(√P/T₁)(2b/T₂) ≤ .0949` (`l21_numeric`) `+ 8/b³ ≤ .0001`. `l21_X8`: `X₇ = 8Z₇`, `X₁ = 8Z₁`.
- Imports `R11E1Ineq` (leg L16, DONE: for `l16_fold`, `l16_Fmin_neg`, and round 10's `e1_*`, `median_mass`),
  `R11Y1Cert`, `R11Y2Gauss`, `R11M2Cross` (deviation from the leg table: `R11E1Ineq` added, `R10X2Median` comes
  through it).
- Compile 07:39:31 UTC, exit 0, 25.4 s, 7,194 MB (first attempt). Check 07:42:47 UTC, exit 0;
  `'F12S.R11.mid_ineq' depends on axioms: [propext, Classical.choice, Quot.sound]`.
- Helpers: `l21_sin_sq`, `l21_DT_shift`, `l21_U_neg`, `l21_nondiv`, `l21_div`, `l21_numeric`, `l21_core`, `l21_X8`.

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
