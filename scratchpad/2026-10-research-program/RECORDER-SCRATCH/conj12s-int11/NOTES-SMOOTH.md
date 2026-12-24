# NOTES-SMOOTH: blueprint B1 (DESIGN-ROUND5.md §3.2), the smooth rows 2^i·3^j from i = 11

**Done — 2026-12-20 16:35 UTC (`date -u` on ivory).** No `sorry`; nothing left open.

## Files (source of record here; compiled on eventeo `~/research/f12s-smooth/`)

- `F12S/Smooth/Leaves.lean` (172 lines): the 14 leaves S1–S9, statements token-identical to
  `F12S/sketch/SmoothBig.lean` (checked by script). Helpers added, all prefixed `sm_`: `sm_nine_dvd_smooth`,
  `sm_three_not_dvd_two_pow`, `sm_not_isGP_of_nine`, `sm_not_isGPow2_of_nine`, `sm_not_isPow2_of_nine`,
  `sm_pow_i2` (512 ≤ 2^(i−2) for i ≥ 11), `sm_pow_j2` (3 ≤ 3^(j−2) for j ≥ 3).
- `F12S/Smooth/Big.lean` (130 lines): sketch lines 66–176 verbatim (`diff`: only the `end` line), with
  `import F12S.Smooth.Leaves`.
- `CheckSmooth.lean`: `#print axioms` of `F12S.Smooth.smooth_big`, `F12S.Smooth.c12_45_holds'`,
  `F12S.Smooth.c12_46_holds'`: each exactly `[propext, Classical.choice, Quot.sound]`.
- sha256 (first 16): Leaves, Big = 0dec0546b9af5c44 6b21ea3034fa8aec 

## Build

eventeo `~/research/f12s-smooth/`: lakefile/manifest/toolchain/leanpath copied from `~/research/f12s-design5/`,
`build/` = the contents of `~/research/f12s-audit7/build/` (status-0 build of 15:20 UTC). Each file compiled with
`LEAN_PATH=$(cat leanpath.txt):$PWD/build` and
`flock ~/research/pr-lean.lock nice -n 10 timeout 900 lean -o build/F12S/Smooth/<F>.olean F12S/Smooth/<F>.lean`
(plain `lean` with LEAN_PATH, as `build-all.sh` does). Leaves exit 0 (~6 s, no warnings), Big exit 0, CheckSmooth
exit 0. Logs in `~/research/f12s-smooth/logs/`. For `build-all.sh` the module order is
`… F12S.Remaining7 F12S.Smooth.Leaves F12S.Smooth.Big … CheckSmooth`.

## Deviations

- Namespace `F12S.Smooth` instead of the sketch's `F12S.Round5B` (full names: `F12S.Smooth.smooth_big`,
  `F12S.Smooth.c12_45_holds'`, `F12S.Smooth.c12_46_holds'`). Statements unchanged.
- No leaf statement changed; every leaf held as stated.

## How the numeric leaves close

- windows: rewrite m by `split9`/`split94`, generalise a = 2^i (≥ 256) or 2^(i−2) (≥ 512) and c = 3^(j−2) (≥ 3),
  `nlinarith` with hints (a − 256)(c − 3) ≥ 0 / a·c ≥ a₀·c₀ and, for `winIVo`, Q·c ≤ 2c.
- `not_exc57_smooth`: 9 ∣ m; G·P with G ∈ {3,4,8} forces 3 ∣ P, so P = 3 and m ≤ 24; G·2^k, 2^k force 3 ∣ 2^k (`omega`
  with 2^k generalised).
- `cls_2_27`: τ = 2(x³ − 9kA), τ = ±27, `omega`.
