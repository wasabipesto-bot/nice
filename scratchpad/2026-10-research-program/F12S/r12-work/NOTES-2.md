# Notes of builder 2 (round 12): L6, L7, L4, L5, L12, L13, L14, L28

State (10:30 UTC): ALL EIGHT LEGS DONE: L6 (09:34), L7 (09:38), L4 (09:43), L5 (09:48), L12 (10:04), L13 (10:10),
L14 (10:24), L28 (10:27). Eight statements identical to the sketch (`cmpstmt.py`, one run over all eight at 10:29).
24 source files, equal sha256 lists on ivory and eventeo; 24 oleans in eventeo's `build/`. Nothing of mine runs.
Note for the director: `R12F4Int` imports builder 1's `R12C7Pairs` (NOT DONE as L15 only because `pairs` is not
yet written there) and uses its `c7_pairs` with my `five`; when `R12C7Pairs.lean` is edited to add `pairs`,
recompile `R12F4Int` and `R12CheckL28` (no source change needed).

Slip: at 10:29 one shell line of my final audit wrote two small temporary files (a hash list) to
`F12S/r12-work/b2-sha-ivory.tmp` and `/dev/shm/x` and deleted both in the same command; nothing else of mine went
to /tmp or /dev/shm. Several small text edits of my own sources on ivory were made with `python3 -I` or `sed -i`
(milliseconds each) rather than the edit tool.

## L28 (F4 `interior`, `R12F4Int`, 119 lines; check `R12CheckL28`): DONE 10:27 UTC

- Imports `R12S1Seg`, `R12S2Seg` (mine, DONE), `R12C7Pairs`, `R12Local`, and `R12C6Five` (deviation: L15 is not DONE,
  so `pairs` does not exist yet; I use builder 1's `c7_pairs` with its hypothesis discharged by my `five`).
  Compiled against `R12C7Pairs.lean` sha256 `44d77f53…4ffb346`. `f4_interior` takes the frozen type of `pairs` as an
  explicit hypothesis; `interior` (the frozen statement) supplies it, so no hypothesis remains.
- Compile: exit 0, 6.9 s, 6,638 MB; check exit 0, 4.4 s. Axioms `[propext, Classical.choice, Quot.sound]`. No
  `set_option`. Statement identical. sha256 `19003d14…21fca4`, check `6655eafa…51e6`, equal on both machines.
- Route: `interior_skel` with its sub-goals: `f4_middle` (Z₇, Z₁ odd multiples of three), the length by `omega`,
  `512 | m`, and `f4_res` (q ∈ {1,3,5,7}, t = ±3, ±9: the sixteen residues t·q⁻¹ mod 512, q⁻¹ = 1, 171, 205, 439,
  each by `omega` and `decide`).

## L14 (C6 `five`, `R12C6Five`, 563 lines; check `R12CheckL14`): DONE 10:24 UTC

- Builder 1's L10 (`R12C4bGrid`), L3 (`R12C0Cube`) and L11 (`R12C5Odd`) were DONE when I started (their notes and
  oleans), so no explicit hypotheses: compiled against `R12C4bGrid.lean` sha256 `24dc6d82…0952c`, `R12C0Cube.lean`
  `5cce2711…6ca9`, `R12C5Odd.lean` `976821c6…6d86f`, and my `R12N1aSin`.
- Deviation from the design's imports: `R12C5Odd` is imported as well (design: `R12C4bGrid`, `R12C0Cube`,
  `R12N1aSin`), for builder 1's helpers `c5_Fmin_le`, `c5_jordan`, `c5_sin314`, `c5_cop9` (not redefined here).
  `WeylTop` is opened for `ee`, `norm_ee` (in the closure through `R10X3Gauss`).
- Compile: exit 0, 38.9 s, 6,749 MB; check exit 0, 4.4 s. Axioms `[propext, Classical.choice, Quot.sound]`. No
  `set_option`. Statement identical. sha256 `7c5026e3…52e18`, check `f98ea219…9248f`, equal on both machines.
- Route: the text's (ND §3 "Recompute N, r for each grid index"), per index (`c6_index`): weight
  2f(h_j/b) ≤ min(1, 2f(j/K) + 2/m₀) ≤ w72(j·72/K) (`c6_weight`: Lipschitz one via |sin x − sin y| ≤ |x − y|, then
  N1a); q ∤ N: θ ≥ 1/(2q) (`c6_theta`), |U| ≤ r^(3/2)q²/T² ≤ 552123/T² (`c6_far`); q | N: C0's expansion, shifted by
  ηN′H (`c0_sum_shift`), main kernel ≤ min(1, (7.18qr/(N|t|))²) (`c6_main`, 4439·314/10⁷ ≥ 100/718), the others
  ≤ r²/T² each (`c6_far_DT`, `c6_sum`: ≤ 729/T² in all), r^(-1/2) ≤ C(r) (`c6_Cq`). Sum: 1/2 ≤ S5q + 143·552123/T²
  + .0013·45.1 + 8/b³, so S5q ≥ .44 (slack ≈ .0014).

## L13 (N1b `tab_complete`, `R12N1bTab` with `R12N1bCore` and four tables; check `R12CheckL13`): DONE 10:10 UTC

- Six modules: `R12N1bCore` (55 lines: `n1b_w72_nonneg`, `n1b_mono`, `n1b_case`), tables `R12N1bTab1` (d = 1,
  439 lines), `R12N1bTab9` (d = 9, 439), `R12N1bTab8a` (d = 8, q ≤ 72, 226), `R12N1bTab8b` (d = 8, q ≥ 73, 223), and
  `R12N1bTab` (458 lines, `tab_complete` by `interval_cases q` over the 429 pairs). Imports `R12Defs` only (core).
  Compile (exit 0): core 5.5 s, Tab1 9.1 s, Tab9 9.3 s, Tab8a 17.4 s, Tab8b 12.6 s, final 5.3 s, check 4.3 s; peak
  6,762 MB. A timing module of 12 pairs (d = 8, q ≤ 12) ran first, 9.0 s; deleted afterwards (as was a probe of
  `Decidable` instances: the form `∀ t, t < t₀ → Adm … → …` has no instance, `¬ Adm … ∨ …` has, so `n1b_case`
  takes the second form).
- Axioms `[propext, Classical.choice, Quot.sound]`. No `set_option`. Statement identical. Rational arithmetic only.
- sha256 (equal on both machines): core `4b92a6fa…7799a`, Tab1 `39e2cfbc…d53d7`, Tab8a `8b991447…fd242`,
  Tab8b `f86a9f76…235dd`, Tab9 `b32ec44c…82b03`, final `b2195cf0…22331`, check `6077437b…f3ca0`.
- Route: the design's (Part 6.6 risk 6): `n1b_mono` (S5q nonincreasing in t ≥ 1; w72 ≥ 0 by `decide +kernel` on the
  143 entries, Cq ≥ 0), then per pair one `decide +kernel` of `S5q d q t₀ < 44/100` and one of `Adm` below t₀, t₀
  from `design12-work/n1b_first_fail.txt` (a wrong t₀ would fail).

## L12 (N1a `w72_le`, `R12N1aSin` with `R12N1aCore`, `R12N1aTabA`, `R12N1aTabB`; check `R12CheckL12`): DONE 10:04 UTC

- Four modules (one core, two tables of 72 and 71 entries, the theorem): 243 + 226 + 223 + 164 lines. Imports:
  `R12Defs`, `LayerSin` (core); the tables import the core; `R12N1aSin` imports the tables. Compile times (exit 0):
  core 10.9 s, table A 5.9 s, table B 6.6 s, `R12N1aSin` 4.6 s (`interval_cases j`, 143 cases), check 4.3 s; peak
  6,620 MB. A timing module of two entries (j = 66 and j = 100) ran first: 4.4 s in all; it was deleted afterwards
  (source and olean). Axioms `[propext, Classical.choice, Quot.sound]`. No `set_option`. Statement identical.
- sha256 (equal on both machines): core `84870048…5798c3`, A `317a340d…5424a8`, B `67d1c93a…ccfd4`, theorem
  `329e6eba…5292fa`, check `65e201f1…30182`.
- Route: rule 9's precision. j ≤ 72: round 9's `LayerI.abs_sin_le_sinU` (|sin(πj/72)| ≤ U, Taylor degree 17) and
  π > LN/PD; j > 72: the new lower bound `n1a_sin_ge` (alternating Taylor sum with 8 terms, `n1a_taylor_le` from
  Mathlib's `Antitone.alternating_series_le_tendsto`; positive terms at LN·s/(PD·72), negative at HN·s/(PD·72))
  and π < HN/PD, with sin(πj/72) ≤ 0. Each entry is one inequality of naturals (`n1a_up`, `n1a_lo`), checked by
  `decide +kernel`; `hw : w72 j = N/10⁶` by `rfl`. The table values N were read from the frozen `R12Defs.lean` by a
  script (`~/research/f12s-r12-b2/w72list.py`, `gen_n1a.py`); a wrong N would fail `rfl`.

## L5 (S2 `seg_x7`, `R12S2Seg`, 166 lines; check `R12CheckL5`): DONE 09:48 UTC

- Round 11 imported (design Part 3.5, the "DONE" column): at the start of the leg `build/R11M1Seg7.olean` and
  `build/R11M2Cross.olean` existed on eventeo and `r11-work/NOTES-3.md` says L5 and L7 DONE. Compiled against
  `R11M1Seg7.lean` sha256 `25223af5…89ad1`, `R11M2Cross.lean` `1560df0b…36f39` (and, through it, `R11M1Quad.lean`
  `b8122097…234fd`), equal on both machines. If one of them is replaced, this leg is compiled again.
- Imports `R12Defs`, `R11M2Cross`, `F12S.Next.C0`. Compile: exit 0, 7.0 s, 6,608 MB; check exit 0, 4.4 s. Axioms
  `[propext, Classical.choice, Quot.sound]`. No `set_option`. Statement identical (`cmpstmt.py`). sha256
  `3185cf2f…19e253`, check `0240fae2…79957`, equal on both machines.
- Used from round 11: `cross_windows` (fourth part, first half: the high square window of a, length u ≥ E),
  `l7_mid7` (the digit and its position inside n³, from `mid7_digit`), `l5_expand7` (X₇ = 3a²c − 2a³), the
  definitions `Fcut`, `cut7`, `X7`. Mine: the rewriting `Fcut … cut7 = Fq m X₇ c₁ (−1) c₀` (`s2_quad`, `s2_form`),
  27 | c₁ (`s2_coeff_dvd`), m ∤ X₇ (odd), `win` (`Window.high`, `KGe` from `c12_0_holds`), `cinj` (`word_inj`).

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
