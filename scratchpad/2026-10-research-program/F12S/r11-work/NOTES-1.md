# NOTES-1: builder 1 of four, round 11 (legs L2, L18, L13, L15, L14, L15b)

## State and next step

(07:08 UTC) L2 DONE (06:48), L18 DONE (06:57), L13 DONE (07:07). Working on L15 (O3). Nothing of mine runs on eventeo.

## L13 (O1 `odd_class8`, module `R11O1Class`): DONE

- `R11O1Class.lean` (~560 lines), imports `R11W1Tab`, `R10O1Class`. Compiled 07:03:41–07:04:13 UTC, exit 0, 32.0 s,
  6,722 MB. `R11CheckL13`: exit 0 (07:07:19, 4.7 s); axioms `[propext, Classical.choice, Quot.sound]`. No `sorry`.
- Port of round 10's O1 to `m = 8P`; `cert1`, `median_mass` called directly (both DONE in round 10); W1 for the
  fifteen weights (`l13_Fsum`, the table sum by `decide +kernel` as in `R11Reuse`); `|U(jP)| ≥ .019`,
  `r^{3/2} ≤ 8·2.8285`, `T²sin² ≤ 1191`, `τ² ≤ 86,116 < 300²` (`l13_tau`); general odd-gcd reduction
  `l13_reduce` (`Int.exists_gcd_one'`). Reused from `R10O1Class`: `o1_F_*`, `o1_U_norm_neg`, `o1_V_le`, `o1_L3`.

## L18 (E3 `end_Qodd`, module `R11E3Refl`): DONE

- `R11E3Refl.lean` (~230 lines), imports `R11Defs`, `R10E2Odd`. Compiled 06:53:44–06:53:59 UTC, exit 0, 14.9 s,
  6,637 MB. `R11CheckL18`: exit 0 (06:57:17, 4.8 s); axioms `[propext, Classical.choice, Quot.sound]`. No `sorry`.
- Port of round 10's `even_oddq` to `m = 8P`: own congruences `l18_cong1` (needs `e·w` even: for `e = 1`, `S` odd
  and `P` odd give `w` even), `l18_cong2`, `l18_num` (`|t| ≤ 17`), `l18_facts` (`Q ≤ 9`); inset 162 = 9·18.
  Reused from `R10E2Odd`: `e2_cube_inj`, `e2_A`, `e2_lab`, `e2_shift`, `e2_diff`, `e2_tri`.

## L2 (W1 `wtab_bound`, module `R11W1Tab`): DONE

- `R11W1Tab.lean` (~150 lines), imports `R11Defs` only. Compiled 06:44:49–06:45:00 UTC, exit 0, 11.1 s, 6,600 MB.
- `R11CheckL2.lean`: `example` restating the frozen type, closed by `@wtab_bound`; exit 0 (06:48:45, 5.1 s);
  axioms `[propext, Classical.choice, Quot.sound]`. No `sorry`.
- Route: Lipschitz step from `t = jP/b` to `j/8` (`j/8 − t ≤ 10⁻⁶`), Mathlib's closed forms of `sin(π/8)`,
  `cos(π/8)`, `√2/2`, and `3.141592 < π < 3.141593`. Helpers `l2_*`.
