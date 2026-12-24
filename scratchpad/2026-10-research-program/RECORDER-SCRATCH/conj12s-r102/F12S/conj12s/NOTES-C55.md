# NOTES-C55 (DESIGN-C55.md)

## C55-A

**C55 skeleton compiled — 2026-12-20 04:02 UTC (`date -u`).** From this moment `F12S/C55/Table.lean` belongs to role C55-B and
`F12S/C55/Assembly.lean` to role C55-C.

Leg 0 (eventeo `~/research/f12s-c55a/`: lakefile/manifest/toolchain/leanpath/.lake copied from `~/research/f12s-na/`,
`build/` seeded by `build-c55.sh` with real copies of `~/research/f12s-na/build`):
- `F12S/sketch/C55.lean` split, statements unchanged: `C55/Defs.lean` (§1 defs, `In55`, `F62`, `F63i`, plus the
  proved `window_of_window20`, `seven_range`), `C55/Smooth.lean` (new `m6_eq` statement
  `m6 (2 ^ e * 3 ^ f * H) = H` under `Nat.Coprime H 6`; `m6_one`, `m6_ge7`, `smooth_rows`; also imports
  `F12S.Next.Shapes59`), `C55/Table.lean` (`gp_closed`, `tab_big`, `tab_small`), `C55/Assembly.lean`
  (`long_run`, `class_digit`, `c12_55_holds`). Import chain Defs → Smooth → Table → Assembly → Remaining4 → CheckC55.
- `F12S/Remaining4.lean` (skeleton, on `Remaining2`): 32 fields (Remaining2's 26 other than `c12_55`, then the six
  of `In55`, verbatim); `rows`, `in59`, `in55` by bare projection; `toRemaining2` with
  `c12_55 := c12_55_holds R.rows R.in59 R.c12_62 R.c12_63i R.in55`; `conj12_of_remaining4`.
- `build-c55.sh` (C55DIR selects the directory; others may run it with their own dir). All six modules exit 0;
  axioms still show `sorryAx`.

**m6_eq proved — 2026-12-20 04:03 UTC (`date -u`).** `F12S/C55/Smooth.lean`: `m6_eq` without `sorry` (statement as in leg 0),
via `Nat.ordCompl_pow_mul_of_not_dvd` twice; helpers added in Smooth: `m6_def` (`m6 m = ordCompl[3] (ordCompl[2] m)`,
`rfl`), `not_two_dvd_of_cop`, `not_three_dvd_of_cop`. Compiled exit 0 in `~/research/f12s-c55a/` (04:03 UTC).
`m6` kept on `Nat.factorization` (no fallback needed).

**Leg 1 done — 2026-12-20 04:05 UTC (`date -u`).** `F12S/C55/Smooth.lean` (no `sorry`; exit 0 at 04:05 UTC): `m6_eq`, `m6_one`,
`m6_ge7`, `smooth_rows` proved, statements as in leg 0 (one linter warning: `hm` unused in `m6_one`, part of the
frozen statement). Added helpers: `m6_decomp` (m = 2^v₂·3^v₃·m₆, any m), `m6_dvd`, `m6_ne_zero`, `m6_not_two`,
`m6_not_three`. `smooth_rows`: `m6_one` then i ∈ {0,1,2} (`shape_pow3`, `shape_2pow3`, `shape_4pow3`) / i ≥ 3 with
j ∈ {0,1,2} (`shape_pow2`, `shape_3pow2`, `c12_40` for 21 ≤ i ≤ 57 / `c12_39` for i ≥ 58) / j ≥ 3 (`c12_46` below
10¹⁶, `c12_45` from 10¹⁶); shape lemmas from `F12S/Next/Shapes59.lean`.

## C55-B

**Table.lean proved — 2026-12-20 04:05 UTC (`date -u`).** `F12S/C55/Table.lean` (227 lines, sha256 `3b8d0d69…`),
statements of `gp_closed`, `tab_big`, `tab_small` unchanged from the skeleton. Compiled exit 0, no warnings, on eventeo
in `~/research/f12s-c55b/` (Defs, Smooth as of 04:04, then Table; `lean -o build/F12S/C55/<F>.olean`, under the lock).
`#print axioms` (`~/research/f12s-c55b/CheckTable.lean`): all three `[propext, Classical.choice, Quot.sound]`.
No `sorry`, `axiom`, `native_decide` in the file.

- Does **not** use `m6_eq`. The only m₆ fact is the new `m6_dvd_cof` (m₆(2^a·3^b·K) ∣ K, via `Nat.ordCompl_mul`;
  named so as not to clash with Smooth's `m6_dvd`), with `m6_le_of` (≤ K for K > 0).
- Shape lemmas: `m6_3pow2` (≤ 1), `m6_7pow2` (≤ 7), `m6_9pow2` (≤ 1), `m6_pow2` (≤ 1), `m6_2eH` (≤ 2,177),
  `m6_pow3W` (≤ B), `m6_23H` (≤ 2,688); `gp_m6`: G·P with G = 2^a·3^b ≤ 9, m ≥ 9·10¹² and 2 ≤ m₆ ≤ 10,560 is
  impossible (m₆ ∣ P, so m₆ = P, then m ≤ 9·10,560).
- Rows: `big_r391`, `big_r418`, `big_r4216`, `big_r7149`, `big_r927`, `big_r9154`, `big_r9227`, `big_r9254`;
  `small_r391`, `small_r418`, `small_r4116` (+ `small_gp3/4/8`); G·P leaf `gp_3P` (C12.16 + `hypH_of_E` of C12.15 E,
  P ≥ 3·10¹²), `gp_4P` (C12.32), `gp_8P` (C12.34), `gp_9P` (C12.13). No row failed.
- **`TabL` against XII16 §6 (Theorem L table + Proposition L′):** every row matches, with L′'s 2,177 (4; 2; 16),
  2,688 (9; 2; 27) and 10,560 in both cases of (9; 1; 54), (9; 2; 54); (8; 1; 64) has no shape; 9·2^e only in
  (9; 1; 27)/(9; 3; 27). The only difference is the one the design names: "(and then A is even)" at (4; 1; 8), 2^e
  is omitted (a weakening, harmless here). No proposed statement change.
- Nothing of mine is running on eventeo or ivory.

## C55-C

**Leg 3 done — 2026-12-20 04:07 UTC (`date -u`).** `F12S/C55/Assembly.lean` (113 lines, sha256 `1f4dc2d1…`):
`long_run` and `class_digit` proved, statements unchanged from the skeleton; `c12_55_holds` untouched. No
`sorry`/`axiom`/`native_decide`. No proposed statement change; no uncovered case.
- `long_run`: `I.c12_0` at b = m + 1; u + v = ⌈(m+1)/5⌉ so the longer run (u ≥ v: digit a, KGe; else digit c,
  JGe) has 10·length > m and length ≥ bar; the range 1 ≤ x < m by `endpoints`, inlined as in `long_digit_range`
  (no import of `Assembly59`).
- `class_digit`: (4; 2; 16) → `c12_55f` (gcd(2, A) = 1 from `hg` by `Int.gcd_comm`); g = 9 ∧ 7 ≤ m₆ ≤ 10,560 →
  `c12_55n` → `window_of_window20` → `not_long_of_window`; else `c12_43L0` → `TabL`; m₆ > 10,560 → `tab_big` →
  `gp_closed`; else `m6_ge7`, `tab_small`: its three outcomes are the g = 9 case (contradicts the case split with
  7 ≤ m₆ ≤ 10,560), (4; 2; 16) (contradicts the first split), (7; 1; 49) ∧ 7·2^i (`hpair`). All covered.
- Compiled on eventeo in `~/research/f12s-c55c/` (build dir = symlinks to `~/research/f12s-na/build` + own
  `F12S/C55/`), chain Defs → Smooth (sha `b60102b5…`) → Table (sha `3b8d0d69…`) → Assembly, all exit 0, no `sorry`
  warnings. `#print axioms` (04:07 UTC) of `long_run`, `class_digit`, `c12_55_holds`: `propext`,
  `Classical.choice`, `Quot.sound` (no `sorryAx`), with Smooth/Table as of those hashes. Not run: `Remaining4`/
  `CheckC55` (role A's build).

**Leg 4 done — 2026-12-20 04:07 UTC (`date -u`).** All C55 files free of `sorry` at 04:06 UTC (Table, Assembly by C55-B/C55-C as found
on ivory; sha256 prefixes: Defs `bda7bc3b`, Smooth `b60102b5`, Table `3b8d0d69`, Assembly `1f4dc2d1`, Remaining4
`e391fb2d`, CheckC55 `0415a6dd`). `Remaining3.lean` exists with `conj12_of_remaining3`, no `sorry`, compiled in
`~/research/f12s-c57e/` with clean axioms (NOTES-C57), so `Remaining4` is rebuilt on **Remaining3**:
- 29 fields: Remaining3's 23 other than `c12_55` (verbatim) + the six of `In55` (verbatim from Defs, checked identical
  to the sketch). `rows`, `in55`: bare projections; `in59`: as `Remaining3.in59` (`c12_0`, `c12_56`, `c12_57` the
  proved theorems, rest bare projections); `toRemaining3`: bare projections +
  `c12_55 := c12_55_holds R.rows R.in59 R.c12_62 R.c12_63i R.in55` (never `In63`); `conj12_of_remaining4`.
- `build-c55.sh` now seeds `build/` from `~/research/f12s-c57e/build` (has Remaining3). In `~/research/f12s-c55a/`,
  reseeded from it, Defs, Smooth, Table, Assembly, Remaining4, CheckC55 all exit 0 (04:06–04:07 UTC). CheckC55 prints
  `[propext, Classical.choice, Quot.sound]` for `C55.c12_55_holds`, `Remaining4.toRemaining3`,
  `conj12_of_remaining4`. Linter warnings only (unused `hm` in `window_of_window20`, `m6_one`; unused `I` in
  Assembly line 48), all in frozen statements.
- If C55-B or C55-C change Table/Assembly after these hashes, rerun `./build-c55.sh` in `~/research/f12s-c55a/`.
