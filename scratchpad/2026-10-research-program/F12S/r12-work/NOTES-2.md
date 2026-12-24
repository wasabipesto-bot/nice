# Notes of builder 2 (round 12): L6, L7, L4, L5, L12, L13, L14, L28

State (09:46 UTC): L6 DONE (09:34), L7 DONE (09:38), L4 DONE (09:43). Working on L5 (S2 `seg_x7`).

## L4 (S1 `seg_x1`, `R12S1Seg`, 205 lines; check `R12CheckL4`): DONE 09:43 UTC

- Imports `R12Defs`, `R8SMiddle`, `F12S.Next.C0` (the design's). Compile: exit 0, 8.0 s, 6,629 MB; check file exit 0,
  4.4 s. Axioms `[propext, Classical.choice, Quot.sound]`. No `set_option`.
- Statement identical to the sketch (`cmpstmt.py`). sha256 `6dcb87df…cada52`, check `2f648582…efbef`, equal on
  both machines.
- Route: round 8's `middle_runs` (disjoint), `Window.high` with `KGe (m+1) (3A) E` from `Next.c12_0_holds` (win),
  `mid_cube_digit` with `Next.C0.word_inj` (cinj); `Fmid = Fq m X₁ c₁ (−1) c₀` pointwise (`s1_form`) with
  c₁ = −Σ_{f>v} Y_f(f − 2) (27 | every Y_f, `s1_coeff_dvd`), X = 3ac² − 2c³ (`s1_X_eq`: round 8's `pair_X_eq`,
  restated, since `R8SPair` is not in the design's imports; `s1_quad` likewise restates `pair_Fmid_quad`).
  m ∤ X since X = 27C²(3A − 2C) is odd.

## L7 (R2 `refl_half`, `R12R2Half`, 141 lines; check `R12CheckL7`): DONE 09:38 UTC

- Imports `R12Defs`, `R12Half` (the contributed `half`, not edited), `Labels` (`rat_digit`). Compile: exit 0,
  8.6 s, 6,613 MB; check file exit 0, 4.3 s. Axioms `[propext, Classical.choice, Quot.sound]`. No `set_option`.
- Statement identical to the sketch (`cmpstmt.py`). sha256 `2f086262…e933c7`, check `b109f662…6c5b`, equal on
  both machines.
- Route: the text's and the audit's (route 5): `half` with ζ = 8H, τ = 8t, D = 9, L = (tc + H)/2^j, m = 72·2^j.
  Helpers `r2_label` (the contributed label `label (m+1) (2m³) (raw m X k)` = the digit of the end phase, from
  `rat_digit` and `C70.mul_div_mod`), `r2_centre`, `r2_size` (the size condition of `half` for m ≥ 2·10⁸,
  q ≤ 143, |t| ≤ 700). Positions c − 3s − 1 … c + 3s + 2 (9q = 2s + 1) fit since 2^j + 6s + 9 ≤ E.

## L6 (R1 `refl_int`, `R12R1Int`, 334 lines; check `R12CheckL6`): DONE 09:34 UTC

- `R12R1Int.lean` imports `R12Defs` only. Compile on eventeo: exit 0, 13.0 s, 6,671 MB. Check file
  `R12CheckL6.lean`: exit 0, 4.4 s; the `example` restates the frozen type (binders copied from
  `sketch/round12/R12Layer.lean`) and closes it with `refl_int`.
- `#print axioms F12S.R12.refl_int`: `[propext, Classical.choice, Quot.sound]`. No `sorry`, no forbidden word,
  no `set_option`.
- Statement identical to the sketch (`cmpstmt.py` in `~/research/f12s-r12-b2/` on eventeo: whitespace-normalised
  comparison of the text from `theorem refl_int` to `:=`).
- sha256 `eb896dc9…2c55c5` (`R12R1Int.lean`), `cd9fa643…ab1a0` (`R12CheckL6.lean`), equal on ivory and eventeo.
- Route: the text's, ND §2 "Integer test". Helpers `r1_pow` (m = 4dD·2^k), `r1_centre` (a centre of (2) in
  every 2^k consecutive integers, by `IsCoprime.pow_right`), `r1_keep` (a remainder that stays in its block keeps
  the label), `r1_contra` (the two remainders cannot be both near the block end and γ apart mod 1/2), `r1_diff`,
  `r1_gap` (the two identities, exact in ℝ), `r1_fr`, `r1_bounds` (4|Δ| ≤ |γ| ≤ 1/2 from 71·d·|t|·q·D² ≤ 10m,
  qD ≥ 4, m ≥ 10). `q ≥ 2` is derived (q = 0 would give t ≡ 0 mod 4).
