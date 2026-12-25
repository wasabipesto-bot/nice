import R12N1aCore
import R12N1aSin
import R15Defs

/-!
# Round 15, leg N1a (`R15N1aW`): the numeric interface of TD (7)

Leg N1a of round 15, proved (builder 1); statement frozen (`F12S/DESIGN-ROUND15.md` Part 3). Model modules: `R12N1aCore`, `R12N1aSin`, `R12N1aTabA` (47 entries instead of 143; the arguments `j/24`).
The model's `n1a_fmin`, `n1a_up`, `n1a_lo` with `72 → 24`, `144 → 48`, `9·2^58 → 3·2^58` (`n1a_fmin24`, `n1a_up24`,
`n1a_lo24`); the 47 entries `n1a_w1` … `n1a_w47`, each one inequality of naturals by `decide +kernel`.
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

/-- `2·Fmin(j/24) = (2 − j/24 + sin(πj/24)/π)/2` -/
theorem n1a_fmin24 (j : ℕ) (hj : j ≤ 47) :
    2 * Fmin ((j : ℝ) / 24) = (2 - (j : ℝ) / 24 + sin (π * (j : ℝ) / ((24 : ℕ) : ℝ)) / π) / 2 := by
  have h0 : (0 : ℝ) ≤ (j : ℝ) / 24 := by positivity
  have hjR : (j : ℝ) ≤ 47 := by exact_mod_cast hj
  have h2 : |(j : ℝ) / 24| ≤ 2 := by rw [abs_of_nonneg h0]; linarith
  unfold Fmin
  rw [if_pos h2, abs_of_nonneg h0]
  push_cast
  rw [show π * ((j : ℝ) / 24) = π * (j : ℝ) / 24 by ring]
  ring

open LayerI in
/-- an entry `j ≤ 24` from one inequality of naturals -/
theorem n1a_up24 (j N : ℕ) (hj1 : 1 ≤ j) (hj : j ≤ 24) (hw : w24 j = (N : ℚ) / 1000000)
    (hchk : 48 * 2 * (sinU j 24).2 * LN * (3 * 2 ^ 58) * 10 ^ 6 +
        (sinU j 24).1 * PD * 48 * (3 * 2 ^ 58) * 10 ^ 6 + 2 * 48 * 2 * (sinU j 24).2 * LN * 10 ^ 6 ≤
      N * 48 * 2 * (sinU j 24).2 * LN * (3 * 2 ^ 58) + j * 2 * (sinU j 24).2 * LN * (3 * 2 ^ 58) * 10 ^ 6) :
    min 1 (2 * Fmin ((j : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 j : ℚ) : ℝ) := by
  refine le_trans (min_le_right _ _) ?_
  rw [n1a_fmin24 j (by omega), hw]
  have hS := abs_sin_le_sinU j 24 (by norm_num)
  have hden := sinU_den_pos j 24 (by norm_num)
  generalize sinU j 24 = su at hS hden hchk
  have hPD : (0 : ℝ) < PD := by unfold PD; norm_num
  have hLN : (0 : ℝ) < LN := by unfold LN; norm_num
  have hsd : (0 : ℝ) < su.2 := by exact_mod_cast hden
  have hs0 : (0 : ℝ) ≤ su.1 := Nat.cast_nonneg _
  have hsd' : (su.2 : ℝ) ≠ 0 := hsd.ne'
  have hLN' : (LN : ℝ) ≠ 0 := hLN.ne'
  have hPD' : (PD : ℝ) ≠ 0 := hPD.ne'
  have hsinpi : sin (π * (j : ℝ) / ((24 : ℕ) : ℝ)) / π ≤ (su.1 : ℝ) * PD / ((su.2 : ℝ) * LN) := by
    have h1 : sin (π * (j : ℝ) / ((24 : ℕ) : ℝ)) ≤ (su.1 : ℝ) / su.2 := le_trans (le_abs_self _) hS
    have h2 : (LN : ℝ) / PD ≤ π := pi_lo.le
    have hq0 : (0 : ℝ) ≤ (su.1 : ℝ) / su.2 := by positivity
    calc sin (π * (j : ℝ) / ((24 : ℕ) : ℝ)) / π ≤ ((su.1 : ℝ) / su.2) / π :=
          div_le_div_of_nonneg_right h1 pi_pos.le
      _ ≤ ((su.1 : ℝ) / su.2) / ((LN : ℝ) / PD) := div_le_div_of_nonneg_left hq0 (by positivity) h2
      _ = (su.1 : ℝ) * PD / ((su.2 : ℝ) * LN) := by field_simp
  have hc : ((48 * 2 * su.2 * LN * (3 * 2 ^ 58) * 10 ^ 6 +
        su.1 * PD * 48 * (3 * 2 ^ 58) * 10 ^ 6 + 2 * 48 * 2 * su.2 * LN * 10 ^ 6 : ℕ) : ℝ) ≤
      ((N * 48 * 2 * su.2 * LN * (3 * 2 ^ 58) + j * 2 * su.2 * LN * (3 * 2 ^ 58) * 10 ^ 6 : ℕ) : ℝ) := by
    exact_mod_cast hchk
  push_cast at hc
  have hD : (0 : ℝ) < 48 * 2 * (su.2 : ℝ) * LN * (3 * 2 ^ 58) * 10 ^ 6 := by positivity
  have e1 : (2 - (j : ℝ) / 24 + (su.1 : ℝ) * PD / ((su.2 : ℝ) * LN)) / 2 + 2 / (3 * 2 ^ 58) =
      (48 * 2 * (su.2 : ℝ) * LN * (3 * 2 ^ 58) * 10 ^ 6 + (su.1 : ℝ) * PD * 48 * (3 * 2 ^ 58) * 10 ^ 6 +
        2 * 48 * 2 * (su.2 : ℝ) * LN * 10 ^ 6 - j * 2 * (su.2 : ℝ) * LN * (3 * 2 ^ 58) * 10 ^ 6) /
      (48 * 2 * (su.2 : ℝ) * LN * (3 * 2 ^ 58) * 10 ^ 6) := by
    field_simp
    ring
  have e2 : (((N : ℚ) / 1000000 : ℚ) : ℝ) = (N * 48 * 2 * (su.2 : ℝ) * LN * (3 * 2 ^ 58)) /
      (48 * 2 * (su.2 : ℝ) * LN * (3 * 2 ^ 58) * 10 ^ 6) := by
    push_cast
    field_simp
    ring
  calc (2 - (j : ℝ) / 24 + sin (π * (j : ℝ) / ((24 : ℕ) : ℝ)) / π) / 2 + 2 / (3 * 2 ^ 58)
      ≤ (2 - (j : ℝ) / 24 + (su.1 : ℝ) * PD / ((su.2 : ℝ) * LN)) / 2 + 2 / (3 * 2 ^ 58) := by linarith
    _ = _ := e1
    _ ≤ _ := div_le_div_of_nonneg_right (by linarith) hD.le
    _ = _ := e2.symm

open LayerI in
/-- an entry `j ≥ 24` from one inequality of naturals -/
theorem n1a_lo24 (j N : ℕ) (hj1 : 24 ≤ j) (hj : j ≤ 47) (hw : w24 j = (N : ℚ) / 1000000)
    (hpos : tm (LN * min (j % 24) (24 - j % 24)) (PD * 24) 8 + sinNeg (HN * min (j % 24) (24 - j % 24)) (PD * 24) ≤
      sinPos (LN * min (j % 24) (24 - j % 24)) (PD * 24))
    (hchk : 48 * 2 * HN * ((PD * 24) ^ 17 * F17) * (3 * 2 ^ 58) * 10 ^ 6 +
        2 * 48 * 2 * HN * ((PD * 24) ^ 17 * F17) * 10 ^ 6 +
        (tm (LN * min (j % 24) (24 - j % 24)) (PD * 24) 8 + sinNeg (HN * min (j % 24) (24 - j % 24)) (PD * 24)) *
          PD * 48 * (3 * 2 ^ 58) * 10 ^ 6 ≤
      N * 48 * 2 * HN * ((PD * 24) ^ 17 * F17) * (3 * 2 ^ 58) +
        j * 2 * HN * ((PD * 24) ^ 17 * F17) * (3 * 2 ^ 58) * 10 ^ 6 +
        sinPos (LN * min (j % 24) (24 - j % 24)) (PD * 24) * PD * 48 * (3 * 2 ^ 58) * 10 ^ 6) :
    min 1 (2 * Fmin ((j : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 j : ℚ) : ℝ) := by
  refine le_trans (min_le_right _ _) ?_
  rw [n1a_fmin24 j hj, hw]
  have hB := n1a_sin_ge j 24 (by norm_num)
  generalize sinPos (LN * min (j % 24) (24 - j % 24)) (PD * 24) = P at hB hpos hchk
  generalize tm (LN * min (j % 24) (24 - j % 24)) (PD * 24) 8 = T at hB hpos hchk
  generalize sinNeg (HN * min (j % 24) (24 - j % 24)) (PD * 24) = Ng at hB hpos hchk
  have hjR : (24 : ℝ) ≤ j := by exact_mod_cast hj1
  have hjR' : (j : ℝ) ≤ 47 := by exact_mod_cast hj
  have hsin0 : sin (π * (j : ℝ) / ((24 : ℕ) : ℝ)) ≤ 0 := by
    have hx : π * (j : ℝ) / ((24 : ℕ) : ℝ) - π = π * ((j : ℝ) - 24) / 24 := by push_cast; ring
    have h1 : 0 ≤ sin (π * (j : ℝ) / ((24 : ℕ) : ℝ) - π) := by
      rw [hx]
      apply sin_nonneg_of_nonneg_of_le_pi
      · have : (0 : ℝ) ≤ (j : ℝ) - 24 := by linarith
        exact div_nonneg (mul_nonneg pi_pos.le this) (by norm_num)
      · rw [div_le_iff₀ (by norm_num)]
        nlinarith [pi_pos]
    rw [sin_sub_pi] at h1
    linarith
  have hPD : (0 : ℝ) < PD := by unfold PD; norm_num
  have hHN : (0 : ℝ) < HN := by unfold HN; norm_num
  have hD17 : (0 : ℝ) < ((PD * 24 : ℕ) : ℝ) ^ 17 * (F17 : ℝ) := by
    have : (0 : ℝ) < ((PD * 24 : ℕ) : ℝ) := by unfold PD; norm_num
    unfold F17; positivity
  have hposR : (T : ℝ) + Ng ≤ P := by exact_mod_cast hpos
  have hsinpi : sin (π * (j : ℝ) / ((24 : ℕ) : ℝ)) / π ≤
      -(((P : ℝ) - T - Ng) / (((PD * 24 : ℕ) : ℝ) ^ 17 * (F17 : ℝ)) * PD / HN) := by
    have hB0 : 0 ≤ ((P : ℝ) - T - Ng) / (((PD * 24 : ℕ) : ℝ) ^ 17 * (F17 : ℝ)) :=
      div_nonneg (by linarith) hD17.le
    rw [abs_of_nonpos hsin0] at hB
    have h2 : π ≤ (HN : ℝ) / PD := pi_hi.le
    have e : sin (π * (j : ℝ) / ((24 : ℕ) : ℝ)) / π = -(-sin (π * (j : ℝ) / ((24 : ℕ) : ℝ)) / π) := by ring
    rw [e]
    have h3 : ((P : ℝ) - T - Ng) / (((PD * 24 : ℕ) : ℝ) ^ 17 * (F17 : ℝ)) / ((HN : ℝ) / PD) ≤
        -sin (π * (j : ℝ) / ((24 : ℕ) : ℝ)) / π := by
      calc ((P : ℝ) - T - Ng) / (((PD * 24 : ℕ) : ℝ) ^ 17 * (F17 : ℝ)) / ((HN : ℝ) / PD)
          ≤ ((P : ℝ) - T - Ng) / (((PD * 24 : ℕ) : ℝ) ^ 17 * (F17 : ℝ)) / π :=
            div_le_div_of_nonneg_left hB0 pi_pos h2
        _ ≤ -sin (π * (j : ℝ) / ((24 : ℕ) : ℝ)) / π := div_le_div_of_nonneg_right hB pi_pos.le
    have e2 : ((P : ℝ) - T - Ng) / (((PD * 24 : ℕ) : ℝ) ^ 17 * (F17 : ℝ)) / ((HN : ℝ) / PD) =
        ((P : ℝ) - T - Ng) / (((PD * 24 : ℕ) : ℝ) ^ 17 * (F17 : ℝ)) * PD / HN := by
      field_simp
    rw [e2] at h3
    linarith
  have hc : ((48 * 2 * HN * ((PD * 24) ^ 17 * F17) * (3 * 2 ^ 58) * 10 ^ 6 +
        2 * 48 * 2 * HN * ((PD * 24) ^ 17 * F17) * 10 ^ 6 + (T + Ng) * PD * 48 * (3 * 2 ^ 58) * 10 ^ 6 : ℕ) :
        ℝ) ≤
      ((N * 48 * 2 * HN * ((PD * 24) ^ 17 * F17) * (3 * 2 ^ 58) +
        j * 2 * HN * ((PD * 24) ^ 17 * F17) * (3 * 2 ^ 58) * 10 ^ 6 + P * PD * 48 * (3 * 2 ^ 58) * 10 ^ 6 : ℕ) :
        ℝ) := by
    exact_mod_cast hchk
  push_cast at hc
  generalize hG : ((PD * 24 : ℕ) : ℝ) ^ 17 * (F17 : ℝ) = G at hD17 hsinpi
  have hGG : ((PD : ℝ) * 24) ^ 17 * (F17 : ℝ) = G := by rw [← hG]; push_cast; ring
  rw [hGG] at hc
  have hD : (0 : ℝ) < 48 * 2 * HN * G * (3 * 2 ^ 58) * 10 ^ 6 := by positivity
  have hG' : G ≠ 0 := hD17.ne'
  have hHN' : (HN : ℝ) ≠ 0 := hHN.ne'
  have hPD' : (PD : ℝ) ≠ 0 := hPD.ne'
  have e1 : (2 - (j : ℝ) / 24 + -(((P : ℝ) - T - Ng) / G * PD / HN)) / 2 + 2 / (3 * 2 ^ 58) =
      (48 * 2 * HN * G * (3 * 2 ^ 58) * 10 ^ 6 + 2 * 48 * 2 * HN * G * 10 ^ 6 +
        ((T : ℝ) + Ng) * PD * 48 * (3 * 2 ^ 58) * 10 ^ 6 - j * 2 * HN * G * (3 * 2 ^ 58) * 10 ^ 6 -
        (P : ℝ) * PD * 48 * (3 * 2 ^ 58) * 10 ^ 6) / (48 * 2 * HN * G * (3 * 2 ^ 58) * 10 ^ 6) := by
    field_simp
    ring
  have e2 : (((N : ℚ) / 1000000 : ℚ) : ℝ) = (N * 48 * 2 * HN * G * (3 * 2 ^ 58)) /
      (48 * 2 * HN * G * (3 * 2 ^ 58) * 10 ^ 6) := by
    push_cast
    field_simp
    ring
  calc (2 - (j : ℝ) / 24 + sin (π * (j : ℝ) / ((24 : ℕ) : ℝ)) / π) / 2 + 2 / (3 * 2 ^ 58)
      ≤ (2 - (j : ℝ) / 24 + -(((P : ℝ) - T - Ng) / G * PD / HN)) / 2 + 2 / (3 * 2 ^ 58) := by linarith
    _ = _ := e1
    _ ≤ _ := div_le_div_of_nonneg_right (by linarith) hD.le
    _ = _ := e2.symm

theorem n1a_w1 : min 1 (2 * Fmin (((1 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 1 : ℚ) : ℝ) :=
  n1a_up24 1 999941 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w2 : min 1 (2 * Fmin (((2 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 2 : ℚ) : ℝ) :=
  n1a_up24 2 999526 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w3 : min 1 (2 * Fmin (((3 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 3 : ℚ) : ℝ) :=
  n1a_up24 3 998406 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w4 : min 1 (2 * Fmin (((4 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 4 : ℚ) : ℝ) :=
  n1a_up24 4 996245 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w5 : min 1 (2 * Fmin (((5 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 5 : ℚ) : ℝ) :=
  n1a_up24 5 992721 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w6 : min 1 (2 * Fmin (((6 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 6 : ℚ) : ℝ) :=
  n1a_up24 6 987540 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w7 : min 1 (2 * Fmin (((7 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 7 : ℚ) : ℝ) :=
  n1a_up24 7 980433 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w8 : min 1 (2 * Fmin (((8 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 8 : ℚ) : ℝ) :=
  n1a_up24 8 971166 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w9 : min 1 (2 * Fmin (((9 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 9 : ℚ) : ℝ) :=
  n1a_up24 9 959540 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w10 : min 1 (2 * Fmin (((10 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 10 : ℚ) : ℝ) :=
  n1a_up24 10 945399 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w11 : min 1 (2 * Fmin (((11 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 11 : ℚ) : ℝ) :=
  n1a_up24 11 928627 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w12 : min 1 (2 * Fmin (((12 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 12 : ℚ) : ℝ) :=
  n1a_up24 12 909155 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w13 : min 1 (2 * Fmin (((13 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 13 : ℚ) : ℝ) :=
  n1a_up24 13 886961 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w14 : min 1 (2 * Fmin (((14 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 14 : ℚ) : ℝ) :=
  n1a_up24 14 862066 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w15 : min 1 (2 * Fmin (((15 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 15 : ℚ) : ℝ) :=
  n1a_up24 15 834540 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w16 : min 1 (2 * Fmin (((16 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 16 : ℚ) : ℝ) :=
  n1a_up24 16 804499 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w17 : min 1 (2 * Fmin (((17 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 17 : ℚ) : ℝ) :=
  n1a_up24 17 772100 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w18 : min 1 (2 * Fmin (((18 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 18 : ℚ) : ℝ) :=
  n1a_up24 18 737540 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w19 : min 1 (2 * Fmin (((19 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 19 : ℚ) : ℝ) :=
  n1a_up24 19 701055 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w20 : min 1 (2 * Fmin (((20 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 20 : ℚ) : ℝ) :=
  n1a_up24 20 662911 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w21 : min 1 (2 * Fmin (((21 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 21 : ℚ) : ℝ) :=
  n1a_up24 21 623406 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w22 : min 1 (2 * Fmin (((22 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 22 : ℚ) : ℝ) :=
  n1a_up24 22 582859 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w23 : min 1 (2 * Fmin (((23 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 23 : ℚ) : ℝ) :=
  n1a_up24 23 541608 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w24 : min 1 (2 * Fmin (((24 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 24 : ℚ) : ℝ) :=
  n1a_up24 24 500001 (by norm_num) (by norm_num) (by rfl) (by decide +kernel)

theorem n1a_w25 : min 1 (2 * Fmin (((25 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 25 : ℚ) : ℝ) :=
  n1a_lo24 25 458393 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w26 : min 1 (2 * Fmin (((26 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 26 : ℚ) : ℝ) :=
  n1a_lo24 26 417142 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w27 : min 1 (2 * Fmin (((27 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 27 : ℚ) : ℝ) :=
  n1a_lo24 27 376595 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w28 : min 1 (2 * Fmin (((28 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 28 : ℚ) : ℝ) :=
  n1a_lo24 28 337090 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w29 : min 1 (2 * Fmin (((29 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 29 : ℚ) : ℝ) :=
  n1a_lo24 29 298946 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w30 : min 1 (2 * Fmin (((30 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 30 : ℚ) : ℝ) :=
  n1a_lo24 30 262461 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w31 : min 1 (2 * Fmin (((31 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 31 : ℚ) : ℝ) :=
  n1a_lo24 31 227901 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w32 : min 1 (2 * Fmin (((32 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 32 : ℚ) : ℝ) :=
  n1a_lo24 32 195502 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w33 : min 1 (2 * Fmin (((33 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 33 : ℚ) : ℝ) :=
  n1a_lo24 33 165461 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w34 : min 1 (2 * Fmin (((34 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 34 : ℚ) : ℝ) :=
  n1a_lo24 34 137935 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w35 : min 1 (2 * Fmin (((35 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 35 : ℚ) : ℝ) :=
  n1a_lo24 35 113040 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w36 : min 1 (2 * Fmin (((36 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 36 : ℚ) : ℝ) :=
  n1a_lo24 36 90846 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w37 : min 1 (2 * Fmin (((37 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 37 : ℚ) : ℝ) :=
  n1a_lo24 37 71374 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w38 : min 1 (2 * Fmin (((38 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 38 : ℚ) : ℝ) :=
  n1a_lo24 38 54602 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w39 : min 1 (2 * Fmin (((39 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 39 : ℚ) : ℝ) :=
  n1a_lo24 39 40461 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w40 : min 1 (2 * Fmin (((40 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 40 : ℚ) : ℝ) :=
  n1a_lo24 40 28835 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w41 : min 1 (2 * Fmin (((41 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 41 : ℚ) : ℝ) :=
  n1a_lo24 41 19568 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w42 : min 1 (2 * Fmin (((42 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 42 : ℚ) : ℝ) :=
  n1a_lo24 42 12461 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w43 : min 1 (2 * Fmin (((43 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 43 : ℚ) : ℝ) :=
  n1a_lo24 43 7280 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w44 : min 1 (2 * Fmin (((44 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 44 : ℚ) : ℝ) :=
  n1a_lo24 44 3756 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w45 : min 1 (2 * Fmin (((45 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 45 : ℚ) : ℝ) :=
  n1a_lo24 45 1595 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w46 : min 1 (2 * Fmin (((46 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 46 : ℚ) : ℝ) :=
  n1a_lo24 46 475 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

theorem n1a_w47 : min 1 (2 * Fmin (((47 : ℕ) : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 47 : ℚ) : ℝ) :=
  n1a_lo24 47 60 (by norm_num) (by norm_num) (by rfl) (by decide +kernel) (by decide +kernel)

/-- N1a `w24_le` (the numeric interface of (7)): the table bounds `min(1, 2f(j/24) + 2/m₁)`, `m₁ = 3·2^58`.
Round 12's `w72_le` for the table `w24` -/
theorem w24_le {j : ℕ} (hj1 : 1 ≤ j) (hj : j ≤ 47) :
    min 1 (2 * Fmin ((j : ℝ) / 24) + 2 / (3 * 2 ^ 58)) ≤ ((w24 j : ℚ) : ℝ) := by
  interval_cases j
  · exact n1a_w1
  · exact n1a_w2
  · exact n1a_w3
  · exact n1a_w4
  · exact n1a_w5
  · exact n1a_w6
  · exact n1a_w7
  · exact n1a_w8
  · exact n1a_w9
  · exact n1a_w10
  · exact n1a_w11
  · exact n1a_w12
  · exact n1a_w13
  · exact n1a_w14
  · exact n1a_w15
  · exact n1a_w16
  · exact n1a_w17
  · exact n1a_w18
  · exact n1a_w19
  · exact n1a_w20
  · exact n1a_w21
  · exact n1a_w22
  · exact n1a_w23
  · exact n1a_w24
  · exact n1a_w25
  · exact n1a_w26
  · exact n1a_w27
  · exact n1a_w28
  · exact n1a_w29
  · exact n1a_w30
  · exact n1a_w31
  · exact n1a_w32
  · exact n1a_w33
  · exact n1a_w34
  · exact n1a_w35
  · exact n1a_w36
  · exact n1a_w37
  · exact n1a_w38
  · exact n1a_w39
  · exact n1a_w40
  · exact n1a_w41
  · exact n1a_w42
  · exact n1a_w43
  · exact n1a_w44
  · exact n1a_w45
  · exact n1a_w46
  · exact n1a_w47

end F12S.R15
