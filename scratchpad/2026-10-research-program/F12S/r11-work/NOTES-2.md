# Notes of builder 2 (round 11, four builders): legs L0, L1, L16, L17, L12, L19, L24, L20, L25, L26

## State and next step

- L0 DONE 06:36 UTC. L1 DONE 06:57. L16 DONE 07:00. L17 DONE 07:27. L12 DONE 07:43. L19 DONE 07:47.
- L24 DONE 08:10. L20 DONE 08:16, L25 DONE 08:16 (`odd_ends8` of builder 1's `R11OddEnds` imported).
- All my DONE statements compared token for token with the sketch by `b2tools/cmpstmt.py`: IDENTICAL (8 of 8).
  Source sha256 on ivory and eventeo equal (`b2tools/sha-ivory.txt`, `sha-eventeo.txt`, 08:17 UTC).
- L26 DONE 08:31 UTC: `R11F2Final` imports `R11C4Hit`; `pair_final := l26_pair count_hit …` and `c12_34_R11 :
  Field34` (the sketch's proof) have no hypothesis. The frozen `count_hit` in builder 4's source is token for token
  the sketch's, and `l26_C4` is the same type with the same binder order, so `count_hit` is passed as it is:
  no bridge. Checks `R11CheckL26` and `R11CheckM3` (same content) compiled.
- ALL TEN LEGS DONE. A Lean check of the assembly of `c12_34` from the round's written proofs; not a Lean proof
  of conjecture 12.
- Nothing of mine runs on eventeo (checked 08:17 UTC, `ps -u claude`: no `lean`).
- Tools: `r11-work/b2tools/c.sh <Module>…` (scp to eventeo + `compile.sh`, filtered output);
  `b2tools/mkcheck.py <Leg> <Module> <name> [opens]` writes `R11Check<Leg>.lean` from the sketch statement.

## L26 (F2 `pair_final`, F3 `c12_34_R11`, `R11F2Final`, 307 lines; checks `R11CheckL26`, `R11CheckM3`): DONE

- The sketch's `R11Skel.lean` copied (`skel_mid` → `l26_mid`, `skel_hit` → `l26_hit`, `pair_final_skel` →
  `l26_pair`), its nine `sorry`s proved: `h` odd (`gcd(h,4)=1`); `v₀ = t/2` (`omega` after generalising `P·h`);
  the special digit `l26_special_x` (E8 §3.3: `y = jP + ε`, `j ∈ {0,2,4}`, `j = 0` ⇒ `h = 0`, `j = 4` ⇒ `h` even);
  `P ∣ ys⁶ − (t/4)²` and `P ∣ ys² − y²` from the cube relation and `C ≡ ±A` (`l26_cube`, `l26_six`, `l26_sq`;
  A1's slopes are not needed for these). F3 `l26_field` = the sketch's proof of `c12_34_R11` with F1 `l25_main`.
- Final compile 08:31:15 UTC exit 0, 12.1 s, 6,717 MB (eventeo load1 2.24 before). Checks 08:31:34 and
  08:31:53 exit 0 (load1 2.92, 2.85 before); axioms of both `pair_final` and `c12_34_R11`: `[propext,
  Classical.choice, Quot.sound]`. `cmpstmt.py`: both IDENTICAL to the sketch. sha256 of the three files equal on
  ivory and eventeo (08:32).

## L25 (F1 `pair_shape`, `R11F1Shape`, 121 lines; check `R11CheckL25`): DONE

- Imports `R11E6Top`, `R11Z2Val`, `F12S.Next.C0`. Model `R10F3Final`. `4 ∣ a ∧ 4 ∣ c` ⇒ `4 ∣ n` (base ≡ 1 mod 4)
  ⇒ `v₂(n) ≥ 2`, against Z2 (`v₂(8P) = 3`).
- `pair_shape := l25_main odd_ends8 …`. Compile 08:15:50 UTC exit 0, 6.3 s, 6,633 MB. Check 08:16:38 exit 0;
  axioms `'F12S.R11.pair_shape' depends on axioms: [propext, Classical.choice, Quot.sound]`.

## L20 (E6 `top_ends8`, `R11E6Top`, 81 lines; check `R11CheckL20`): DONE

- Imports `R11E4List`, `R11E5Wall`, `R8SFinal`. Even digit with an end `≥ E8 P`: E4 then E5 with `d = 8`,
  `q = Q`, `τ = 8t`, `ζ = 8h` (`6|τ|qd² ≤ 258,048`), ends `< P + 32Q + 6 ≤ P + 198`.
- Imports also `R11OddEnds`; `top_ends8 := l20_main odd_ends8 …`. Compile 08:15:40 UTC exit 0, 7.0 s, 6,610 MB.
  Check 08:16:30 exit 0; axioms `'F12S.R11.top_ends8' depends on axioms: [propext, Classical.choice, Quot.sound]`.

## L24 (C5 `special_digits`, `R11C5Spec`, ~370 lines; check `R11CheckL24`): DONE

- Imports `R11C3Arc` (L11 DONE). `l24_special` is proved against `l24_C3` (the frozen type of `arc_hit`), and
  `special_digits := l24_special arc_hit …`.
- Route (EB §5 last paragraph, E8 §3.4): same end for squares and cubes of `x = 2y`, `y = 2P + ε`; explicit
  `(c₁, ρ, σ)` (`l24_arc`); `h = 4P² + 6Pε + 3`, `v₀ = 2ε`, `k₀ = ηj` (`j ∈ {3,4}` by parity of `κ`,
  `2κ = P + ε`), `C₀ = 2P²k₀ + 3Pεk₀ + k₀ + (k₀+κ)/2 + off`, so `δ = 4P²ε + e`, `1000|e| ≤ 17P²`; the small
  sequence `R(i) ≡ εQ(ηi) (mod 2P)` (`l24_R`) with steps in `[1, P/20]` sweeping `> 2P + P/20` (`n = ηi`,
  `i ≤ ⌊√P⌋`); `l24_ivt` puts `z = [Q]_{2P}` in a window of `P/20` residues: `[κ+1, …)` (high, ε=1),
  `[P + P/100, …)` (high, ε=−1), `[P/100, …)` (low, ε=1), `[2P − P/4, …)` (low, ε=−1). Deviation from the text's
  constants: target windows of width `P/20` in place of the text's `[.56,.58]`/`[.10,.14]` address ranges, and
  `n = ηi` with `k = k₀ + 2n` (C3's parametrisation) in place of the text's `k = η(j + 4i)`; the text's argument
  (strictly increasing small representative, step < target width) is unchanged.
- Compile 08:09:57 UTC exit 0, 28.1 s, 6,748 MB. Check 08:10:28 exit 0, 4.8 s; axioms
  `'F12S.R11.special_digits' depends on axioms: [propext, Classical.choice, Quot.sound]`.

## L19 (E4 `even_end_list`, `R11E4List`, ~125 lines; check `R11CheckL19`): DONE

- Imports `R11E1Ineq`, `R11E2Rel`, `R11E3Refl` (builder 1's L18, DONE). E1 → `P ∤ y³` → E2 → E3 kills odd `Q` →
  `Q ∈ {2,4,6}`; the table by reduction mod 8 (`omega` after generalising `P·h`, `y³`); `Q = 6, |t| = 6` excluded
  by `3 ∣ h` against `gcd(h, 6) = 1` (`P ≠ 3`).
- Compile 07:45:58 UTC exit 0, 9.0 s, 6,721 MB. Check 07:47:25 exit 0, 4.4 s; axioms
  `'F12S.R11.even_end_list' depends on axioms: [propext, Classical.choice, Quot.sound]`.

## L12 (E5 `wallW`, `R11E5Wall`, ~250 lines; check `R11CheckL12`): DONE

- Imports `R11Defs`, `R10E2Odd` (`e2_cube_inj`, `e2_A`, `e2_lab`, `e2_shift`, `e2_diff`, `e2_tri`). New:
  `l12_cong` (text (2),(3)), `l12_cong2` (text (6), doubled), `l12_num` (Steps 4–6 in integers: if neither pair
  collides, `|r₁ − r₂| < 4b·md|τ|`, while `2(r₁ − r₂) ≡ mdτ(2m + 2 − 3mqd) (mod m³)`; no half-integers needed),
  wall point from the inverse of `2τ` mod `P` (`Int.gcd_eq_gcd_ab`).
- Compile 07:35:52 UTC exit 0, 14.5 s, 6,636 MB. Check 07:42:52 exit 0, 4.7 s; axioms
  `'F12S.R11.wallW' depends on axioms: [propext, Classical.choice, Quot.sound]`.

## L17 (E2 `rel_of_ineq`, `R11E2Rel`, ~790 lines; check `R11CheckL17`): DONE

- Imports `R11W1Tab` (L2, DONE), `R10X4Sq` (`x4_DT_le_one`, `x4_DT_nonneg`). `l17_main` takes W1's frozen type
  as hypothesis `l17_W1`; `rel_of_ineq := l17_main wtab_bound …`.
- Route: some `D_j ≥ .049` (`.127 + 7.508·.049 < .5`) → `l17_near` (port of `e1_near`, `T ≥ 5·10⁵`) →
  `QZ = 8Ph + t`, `Q ≤ 15`, `|t| ≤ 38` (`l17_rel`); then every `D_j ≤ β_j` (`l17_beta`: `10⁻⁸` at `Q ∤ j`;
  `min(1, 72.3/(i²τ))` at `j = iQ`; the first term `D_T(±1/P) ≤ .741` via `sin(.3π) = cos(π/5)`,
  `D_T(±2/P) ≤ .265` via `Real.cos_bound`); five rational sums by `decide +kernel` (`l17_numA`–`E`).
  Rational constants used: 72.3 (text 8.52² = 72.59), .741 (text .741), .265 (text .265); none rounder.
- Compile 07:19:59 UTC exit 0, 40.9 s, 6,856 MB. Check 07:27:38 exit 0, 4.7 s; axioms
  `'F12S.R11.rel_of_ineq' depends on axioms: [propext, Classical.choice, Quot.sound]`.

## L16 (E1 `end_ineq`, `R11E1Ineq`, 368 lines; check `R11CheckL16`): DONE

- Port of round 10's `e1_core` to `m = 8P`, with `r = P` exactly at `P ∤ h` (`l16_nondiv`: `8/gcd(8,h)` divides
  `x³`), so `|U| ≤ √P/T` (round 10 used `√m`); `2b√P/T² ≤ .1269` (`l16_numeric`, `s = √P ≥ 1414`,
  `T ≥ .29968P`), `8/b³ ≤ .0001`. The multiples `±jP`, `j ≤ 15`, are folded with `F` even and `|U(−h)| = |U(h)|`
  (`l16_sub`, `l16_fold`). Imports `R11Defs`, `R10E1Class` (for `e1_*` helpers; it brings X1, X2, X3).
- Compile 06:53:25 UTC exit 0, 13.9 s, 6,649 MB. Check 07:00:35 exit 0, 5.5 s; axioms
  `'F12S.R11.end_ineq' depends on axioms: [propext, Classical.choice, Quot.sound]`.


## L1 (Z2 `xii2_lemma5_val`, `R11Z2Val`, 73 lines; check `R11CheckL1`): DONE

- Body is round 10's Z1 proof copied up to `hkB : k + k = B`; then `v₂(n) = k` by `z1_fac`. Imports only
  `R10Z1Lem5` (deviation from the leg table's "`R11Defs`, `R10Z1Lem5`": the statement needs nothing of R11Defs).
- Compile 06:39:40 UTC, exit 0, 5.7 s, 6,535 MB; check file (regenerated by `mkcheck.py`, header form) compiled
  06:57:12 exit 0, 4.9 s; axioms
  `'F12S.R11.xii2_lemma5_val' depends on axioms: [propext, Classical.choice, Quot.sound]`.


## L0 (`R11Defs`): DONE

- 06:34 UTC: hashes of `R11Defs.lean` checked equal on ivory (sketch) and eventeo
  (`~/research/f12s-r6/src/R11Defs.lean`) to `design11-work/sha-ivory.txt` (4063bf93…8792d). Copied to
  `r11-work/src/R11Defs.lean`. Compiled once more on eventeo: START 06:36:16, EXIT 0, wall 5.0 s, peak 6,517 MB.

## Deviations from the design (all builder 2)

- Imports: L1 `R11Z2Val` imports only `R10Z1Lem5` (table: also `R11Defs`); L16 imports `R10E1Class` (brings
  X1–X3 and its `e1_*` helpers) with `R11Defs`; L17 imports `R11W1Tab` and `R10X4Sq` (for `x4_DT_le_one`);
  L24 imports `R11C3Arc` only.
- L24's constants: target windows of `P/20` residues placed per case (see L24) instead of the text's address
  ranges `[.56,.58]`, `[.10,.14]`, and C3's `k = k₀ + 2n` with `n = ηi` instead of the text's `k = η(j + 4i)`.
  Same argument, no frozen statement touched.
- No primed statement; no frozen statement found false.

## Rule log

- Small Python scripts (text edits of my sources, the check-file generator `mkcheck.py`, the statement comparer
  `cmpstmt.py`; each well under a second) ran on ivory without the `nice`/`ulimit`/`timeout` wrapper of
  IVORY-RULES rule 2 and without reading the load first. No compile, no Lean, nothing under `/tmp`.
- The check of L19 was compiled in a call that ran `c.sh` detached (`( … &)`), alone, and finished in seconds
  (07:47); it was not polled.

