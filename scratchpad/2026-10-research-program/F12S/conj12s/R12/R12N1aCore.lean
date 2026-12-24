import R12Defs
import LayerSin

/-!
# Round 12, leg L12 (N1a `w72_le`), part 1: the enclosures of `2f(j/72)` (`R12N1aCore`)

`2·Fmin(z) = (2 − z + sin(πz)/π)/2` for `z = j/72`, `1 ≤ j ≤ 143`.
* `j ≤ 72` (`sin(πz) ≥ 0`): `sin(πz)/π ≤ |sin(πj/72)|/π ≤ (U₁/U₂)·PD/LN`, `U = LayerI.sinU j 72` (round 9's upper
  bound of `|sin|`, Taylor degree 17, π to 10⁻²⁰) and `π > LN/PD` (`n1a_up`);
* `j > 72` (`sin(πz) ≤ 0`): `sin(πz)/π = −|sin(πj/72)|/π ≤ −B·PD/HN` with the new lower bound
  `B ≤ |sin(πj/72)|` (`n1a_sin_ge`: the alternating Taylor sum with 8 terms, positive terms at `LN·s/(PD·72)`,
  negative ones at `HN·s/(PD·72)`) and `π < HN/PD` (`n1a_lo`).
Each case ends in one inequality of natural numbers, checked per entry by `decide +kernel` in the table modules.
Helpers carry the prefix `n1a_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10 LayerI

/-- the alternating Taylor sum with 8 terms is a lower bound of `sin` on `[0, 2]` -/
theorem n1a_taylor_le {x : ℝ} (h0 : 0 ≤ x) (h2 : x ≤ 2) :
    ∑ i ∈ range 8, (-1 : ℝ) ^ i * (x ^ (2 * i + 1) / ((2 * i + 1).factorial : ℝ)) ≤ sin x := by
  have ht : Filter.Tendsto (fun n => ∑ i ∈ range n, (-1 : ℝ) ^ i * (x ^ (2 * i + 1) / ((2 * i + 1).factorial : ℝ)))
      Filter.atTop (nhds (sin x)) := by
    have := (Real.hasSum_sin x).tendsto_sum_nat
    simpa [mul_div_assoc] using this
  have hanti : Antitone (fun i : ℕ => x ^ (2 * i + 1) / ((2 * i + 1).factorial : ℝ)) := by
    apply antitone_nat_of_succ_le
    intro n
    have hF : (((2 * (n + 1) + 1).factorial : ℕ) : ℝ)
        = ((2 * n + 3 : ℝ) * (2 * n + 2)) * ((2 * n + 1).factorial : ℝ) := by
      have : 2 * (n + 1) + 1 = (2 * n + 1) + 1 + 1 := by ring
      rw [this, Nat.factorial_succ, Nat.factorial_succ]; push_cast; ring
    have hP : x ^ (2 * (n + 1) + 1) = x ^ (2 * n + 1) * x ^ 2 := by
      rw [← pow_add]; congr 1
    rw [hF, hP]
    have hA : 0 ≤ x ^ (2 * n + 1) := pow_nonneg h0 _
    have hFp : (0 : ℝ) < ((2 * n + 1).factorial : ℝ) := by exact_mod_cast Nat.factorial_pos _
    have hx2 : x ^ 2 ≤ (2 * n + 3 : ℝ) * (2 * n + 2) := by nlinarith
    rw [div_le_div_iff₀ (by positivity) hFp]
    calc x ^ (2 * n + 1) * x ^ 2 * ((2 * n + 1).factorial : ℝ)
        ≤ x ^ (2 * n + 1) * ((2 * n + 3 : ℝ) * (2 * n + 2)) * ((2 * n + 1).factorial : ℝ) := by gcongr
      _ = x ^ (2 * n + 1) * ((2 * n + 3 : ℝ) * (2 * n + 2) * ((2 * n + 1).factorial : ℝ)) := by ring
  have := hanti.alternating_series_le_tendsto ht 4
  simpa using this

/-- a lower bound of `|sin(πn/q)|` as exact naturals: `(P − T₈ − N)/(Q¹⁷·17!)` with `Q = PD·q` -/
theorem n1a_sin_ge (n q : ℕ) (hq : 0 < q) :
    (((sinPos (LN * min (n % q) (q - n % q)) (PD * q) : ℕ) : ℝ) -
        ((tm (LN * min (n % q) (q - n % q)) (PD * q) 8 : ℕ) : ℝ) -
        ((sinNeg (HN * min (n % q) (q - n % q)) (PD * q) : ℕ) : ℝ)) /
      (((PD * q : ℕ) : ℝ) ^ 17 * (F17 : ℝ)) ≤ |sin (π * n / q)| := by
  rw [abs_sin_reduce n q hq]
  have hρ : n % q < q := Nat.mod_lt _ hq
  have hs2 : 2 * min (n % q) (q - n % q) ≤ q := by omega
  generalize min (n % q) (q - n % q) = s at hs2 ⊢
  have hqR : (0 : ℝ) < q := by exact_mod_cast hq
  have hPD : (0 : ℝ) < PD := by unfold PD; norm_num
  have hsR : (2 : ℝ) * s ≤ q := by exact_mod_cast hs2
  have eA : (LN : ℝ) / PD * s / q = ((LN * s : ℕ) : ℝ) / ((PD * q : ℕ) : ℝ) := by
    push_cast; field_simp
  have eB : (HN : ℝ) / PD * s / q = ((HN * s : ℕ) : ℝ) / ((PD * q : ℕ) : ℝ) := by
    push_cast; field_simp
  have hQ : 0 < PD * q := Nat.mul_pos (by unfold PD; norm_num) hq
  have ePos := ePos_gen (LN * s) (PD * q) hQ
  have eNeg := eNeg_gen (HN * s) (PD * q) hQ
  have e8 := tm_eq (LN * s) (PD * q) 8 (by norm_num) hQ
  rw [← eA] at ePos e8
  rw [← eB] at eNeg
  generalize PD * q = Q at hQ ePos eNeg e8 ⊢
  have hx0 : 0 ≤ π * (s : ℝ) / q := by positivity
  have hx2 : π * (s : ℝ) / q ≤ 2 := by
    rw [div_le_iff₀ hqR]; nlinarith [pi_lt_four, pi_pos]
  have hT := n1a_taylor_le hx0 hx2
  have hlo0 : 0 ≤ (LN : ℝ) / PD * s / q := by unfold LN PD; positivity
  have hxl : (LN : ℝ) / PD * s / q ≤ π * (s : ℝ) / q := by gcongr; exact pi_lo.le
  have hxh : π * (s : ℝ) / q ≤ (HN : ℝ) / PD * s / q := by gcongr; exact pi_hi.le
  have up : ∀ k : ℕ, (π * (s : ℝ) / q) ^ k ≤ ((HN : ℝ) / PD * s / q) ^ k :=
    fun k => pow_le_pow_left₀ hx0 hxh k
  have dn : ∀ k : ℕ, ((LN : ℝ) / PD * s / q) ^ k ≤ (π * (s : ℝ) / q) ^ k :=
    fun k => pow_le_pow_left₀ hlo0 hxl k
  have d1 := dn 1; have d5 := dn 5; have d9 := dn 9; have d13 := dn 13
  have u3 := up 3; have u7 := up 7; have u11 := up 11; have u15 := up 15
  simp only [Finset.sum_range_succ, Finset.sum_range_zero] at hT
  norm_num [Nat.factorial] at hT ePos eNeg e8 d1
  have hDp : (0 : ℝ) < (Q : ℝ) ^ 17 * F17 := by unfold F17; positivity
  rw [sub_div, sub_div, ePos, eNeg, e8]
  linarith

/-- `2·Fmin(j/72) = (2 − j/72 + sin(πj/72)/π)/2` -/
theorem n1a_fmin (j : ℕ) (hj : j ≤ 143) :
    2 * Fmin ((j : ℝ) / 72) = (2 - (j : ℝ) / 72 + sin (π * (j : ℝ) / ((72 : ℕ) : ℝ)) / π) / 2 := by
  have h0 : (0 : ℝ) ≤ (j : ℝ) / 72 := by positivity
  have hjR : (j : ℝ) ≤ 143 := by exact_mod_cast hj
  have h2 : |(j : ℝ) / 72| ≤ 2 := by rw [abs_of_nonneg h0]; linarith
  unfold Fmin
  rw [if_pos h2, abs_of_nonneg h0]
  push_cast
  rw [show π * ((j : ℝ) / 72) = π * (j : ℝ) / 72 by ring]
  ring

/-- an entry `j ≤ 72` from one inequality of naturals -/
theorem n1a_up (j N : ℕ) (hj1 : 1 ≤ j) (hj : j ≤ 72) (hw : w72 j = (N : ℚ) / 1000000)
    (hchk : 144 * 2 * (sinU j 72).2 * LN * (9 * 2 ^ 58) * 10 ^ 6 +
        (sinU j 72).1 * PD * 144 * (9 * 2 ^ 58) * 10 ^ 6 + 2 * 144 * 2 * (sinU j 72).2 * LN * 10 ^ 6 ≤
      N * 144 * 2 * (sinU j 72).2 * LN * (9 * 2 ^ 58) + j * 2 * (sinU j 72).2 * LN * (9 * 2 ^ 58) * 10 ^ 6) :
    min 1 (2 * Fmin ((j : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 j : ℚ) : ℝ) := by
  refine le_trans (min_le_right _ _) ?_
  rw [n1a_fmin j (by omega), hw]
  have hS := abs_sin_le_sinU j 72 (by norm_num)
  have hden := sinU_den_pos j 72 (by norm_num)
  generalize sinU j 72 = su at hS hden hchk
  have hPD : (0 : ℝ) < PD := by unfold PD; norm_num
  have hLN : (0 : ℝ) < LN := by unfold LN; norm_num
  have hsd : (0 : ℝ) < su.2 := by exact_mod_cast hden
  have hs0 : (0 : ℝ) ≤ su.1 := Nat.cast_nonneg _
  have hsd' : (su.2 : ℝ) ≠ 0 := hsd.ne'
  have hLN' : (LN : ℝ) ≠ 0 := hLN.ne'
  have hPD' : (PD : ℝ) ≠ 0 := hPD.ne'
  -- `sin/π ≤ (U₁/U₂)·PD/LN`
  have hsinpi : sin (π * (j : ℝ) / ((72 : ℕ) : ℝ)) / π ≤ (su.1 : ℝ) * PD / ((su.2 : ℝ) * LN) := by
    have h1 : sin (π * (j : ℝ) / ((72 : ℕ) : ℝ)) ≤ (su.1 : ℝ) / su.2 := le_trans (le_abs_self _) hS
    have h2 : (LN : ℝ) / PD ≤ π := pi_lo.le
    have hq0 : (0 : ℝ) ≤ (su.1 : ℝ) / su.2 := by positivity
    calc sin (π * (j : ℝ) / ((72 : ℕ) : ℝ)) / π ≤ ((su.1 : ℝ) / su.2) / π :=
          div_le_div_of_nonneg_right h1 pi_pos.le
      _ ≤ ((su.1 : ℝ) / su.2) / ((LN : ℝ) / PD) := div_le_div_of_nonneg_left hq0 (by positivity) h2
      _ = (su.1 : ℝ) * PD / ((su.2 : ℝ) * LN) := by field_simp
  have hc : ((144 * 2 * su.2 * LN * (9 * 2 ^ 58) * 10 ^ 6 +
        su.1 * PD * 144 * (9 * 2 ^ 58) * 10 ^ 6 + 2 * 144 * 2 * su.2 * LN * 10 ^ 6 : ℕ) : ℝ) ≤
      ((N * 144 * 2 * su.2 * LN * (9 * 2 ^ 58) + j * 2 * su.2 * LN * (9 * 2 ^ 58) * 10 ^ 6 : ℕ) : ℝ) := by
    exact_mod_cast hchk
  push_cast at hc
  have hD : (0 : ℝ) < 144 * 2 * (su.2 : ℝ) * LN * (9 * 2 ^ 58) * 10 ^ 6 := by positivity
  have e1 : (2 - (j : ℝ) / 72 + (su.1 : ℝ) * PD / ((su.2 : ℝ) * LN)) / 2 + 2 / (9 * 2 ^ 58) =
      (144 * 2 * (su.2 : ℝ) * LN * (9 * 2 ^ 58) * 10 ^ 6 + (su.1 : ℝ) * PD * 144 * (9 * 2 ^ 58) * 10 ^ 6 +
        2 * 144 * 2 * (su.2 : ℝ) * LN * 10 ^ 6 - j * 2 * (su.2 : ℝ) * LN * (9 * 2 ^ 58) * 10 ^ 6) /
      (144 * 2 * (su.2 : ℝ) * LN * (9 * 2 ^ 58) * 10 ^ 6) := by
    field_simp
    ring
  have e2 : (((N : ℚ) / 1000000 : ℚ) : ℝ) = (N * 144 * 2 * (su.2 : ℝ) * LN * (9 * 2 ^ 58)) /
      (144 * 2 * (su.2 : ℝ) * LN * (9 * 2 ^ 58) * 10 ^ 6) := by
    push_cast
    field_simp
    ring
  calc (2 - (j : ℝ) / 72 + sin (π * (j : ℝ) / ((72 : ℕ) : ℝ)) / π) / 2 + 2 / (9 * 2 ^ 58)
      ≤ (2 - (j : ℝ) / 72 + (su.1 : ℝ) * PD / ((su.2 : ℝ) * LN)) / 2 + 2 / (9 * 2 ^ 58) := by linarith
    _ = _ := e1
    _ ≤ _ := div_le_div_of_nonneg_right (by linarith) hD.le
    _ = _ := e2.symm

/-- an entry `j > 72` from one inequality of naturals -/
theorem n1a_lo (j N : ℕ) (hj1 : 72 ≤ j) (hj : j ≤ 143) (hw : w72 j = (N : ℚ) / 1000000)
    (hpos : tm (LN * min (j % 72) (72 - j % 72)) (PD * 72) 8 + sinNeg (HN * min (j % 72) (72 - j % 72)) (PD * 72) ≤
      sinPos (LN * min (j % 72) (72 - j % 72)) (PD * 72))
    (hchk : 144 * 2 * HN * ((PD * 72) ^ 17 * F17) * (9 * 2 ^ 58) * 10 ^ 6 +
        2 * 144 * 2 * HN * ((PD * 72) ^ 17 * F17) * 10 ^ 6 +
        (tm (LN * min (j % 72) (72 - j % 72)) (PD * 72) 8 + sinNeg (HN * min (j % 72) (72 - j % 72)) (PD * 72)) *
          PD * 144 * (9 * 2 ^ 58) * 10 ^ 6 ≤
      N * 144 * 2 * HN * ((PD * 72) ^ 17 * F17) * (9 * 2 ^ 58) +
        j * 2 * HN * ((PD * 72) ^ 17 * F17) * (9 * 2 ^ 58) * 10 ^ 6 +
        sinPos (LN * min (j % 72) (72 - j % 72)) (PD * 72) * PD * 144 * (9 * 2 ^ 58) * 10 ^ 6) :
    min 1 (2 * Fmin ((j : ℝ) / 72) + 2 / (9 * 2 ^ 58)) ≤ ((w72 j : ℚ) : ℝ) := by
  refine le_trans (min_le_right _ _) ?_
  rw [n1a_fmin j hj, hw]
  have hB := n1a_sin_ge j 72 (by norm_num)
  generalize sinPos (LN * min (j % 72) (72 - j % 72)) (PD * 72) = P at hB hpos hchk
  generalize tm (LN * min (j % 72) (72 - j % 72)) (PD * 72) 8 = T at hB hpos hchk
  generalize sinNeg (HN * min (j % 72) (72 - j % 72)) (PD * 72) = Ng at hB hpos hchk
  have hjR : (72 : ℝ) ≤ j := by exact_mod_cast hj1
  have hjR' : (j : ℝ) ≤ 143 := by exact_mod_cast hj
  -- `sin(πj/72) ≤ 0`
  have hsin0 : sin (π * (j : ℝ) / ((72 : ℕ) : ℝ)) ≤ 0 := by
    have hx : π * (j : ℝ) / ((72 : ℕ) : ℝ) - π = π * ((j : ℝ) - 72) / 72 := by push_cast; ring
    have h1 : 0 ≤ sin (π * (j : ℝ) / ((72 : ℕ) : ℝ) - π) := by
      rw [hx]
      apply sin_nonneg_of_nonneg_of_le_pi
      · have : (0 : ℝ) ≤ (j : ℝ) - 72 := by linarith
        exact div_nonneg (mul_nonneg pi_pos.le this) (by norm_num)
      · rw [div_le_iff₀ (by norm_num)]
        nlinarith [pi_pos]
    rw [sin_sub_pi] at h1
    linarith
  have hPD : (0 : ℝ) < PD := by unfold PD; norm_num
  have hHN : (0 : ℝ) < HN := by unfold HN; norm_num
  have hD17 : (0 : ℝ) < ((PD * 72 : ℕ) : ℝ) ^ 17 * (F17 : ℝ) := by
    have : (0 : ℝ) < ((PD * 72 : ℕ) : ℝ) := by unfold PD; norm_num
    unfold F17; positivity
  have hposR : (T : ℝ) + Ng ≤ P := by exact_mod_cast hpos
  -- `sin/π ≤ −B·PD/HN`
  have hsinpi : sin (π * (j : ℝ) / ((72 : ℕ) : ℝ)) / π ≤
      -(((P : ℝ) - T - Ng) / (((PD * 72 : ℕ) : ℝ) ^ 17 * (F17 : ℝ)) * PD / HN) := by
    have hB0 : 0 ≤ ((P : ℝ) - T - Ng) / (((PD * 72 : ℕ) : ℝ) ^ 17 * (F17 : ℝ)) :=
      div_nonneg (by linarith) hD17.le
    rw [abs_of_nonpos hsin0] at hB
    have h2 : π ≤ (HN : ℝ) / PD := pi_hi.le
    have e : sin (π * (j : ℝ) / ((72 : ℕ) : ℝ)) / π = -(-sin (π * (j : ℝ) / ((72 : ℕ) : ℝ)) / π) := by ring
    rw [e]
    have h3 : ((P : ℝ) - T - Ng) / (((PD * 72 : ℕ) : ℝ) ^ 17 * (F17 : ℝ)) / ((HN : ℝ) / PD) ≤
        -sin (π * (j : ℝ) / ((72 : ℕ) : ℝ)) / π := by
      calc ((P : ℝ) - T - Ng) / (((PD * 72 : ℕ) : ℝ) ^ 17 * (F17 : ℝ)) / ((HN : ℝ) / PD)
          ≤ ((P : ℝ) - T - Ng) / (((PD * 72 : ℕ) : ℝ) ^ 17 * (F17 : ℝ)) / π :=
            div_le_div_of_nonneg_left hB0 pi_pos h2
        _ ≤ -sin (π * (j : ℝ) / ((72 : ℕ) : ℝ)) / π := div_le_div_of_nonneg_right hB pi_pos.le
    have e2 : ((P : ℝ) - T - Ng) / (((PD * 72 : ℕ) : ℝ) ^ 17 * (F17 : ℝ)) / ((HN : ℝ) / PD) =
        ((P : ℝ) - T - Ng) / (((PD * 72 : ℕ) : ℝ) ^ 17 * (F17 : ℝ)) * PD / HN := by
      field_simp
    rw [e2] at h3
    linarith
  have hc : ((144 * 2 * HN * ((PD * 72) ^ 17 * F17) * (9 * 2 ^ 58) * 10 ^ 6 +
        2 * 144 * 2 * HN * ((PD * 72) ^ 17 * F17) * 10 ^ 6 + (T + Ng) * PD * 144 * (9 * 2 ^ 58) * 10 ^ 6 : ℕ) :
        ℝ) ≤
      ((N * 144 * 2 * HN * ((PD * 72) ^ 17 * F17) * (9 * 2 ^ 58) +
        j * 2 * HN * ((PD * 72) ^ 17 * F17) * (9 * 2 ^ 58) * 10 ^ 6 + P * PD * 144 * (9 * 2 ^ 58) * 10 ^ 6 : ℕ) :
        ℝ) := by
    exact_mod_cast hchk
  push_cast at hc
  generalize hG : ((PD * 72 : ℕ) : ℝ) ^ 17 * (F17 : ℝ) = G at hD17 hsinpi
  have hGG : ((PD : ℝ) * 72) ^ 17 * (F17 : ℝ) = G := by rw [← hG]; push_cast; ring
  rw [hGG] at hc
  have hD : (0 : ℝ) < 144 * 2 * HN * G * (9 * 2 ^ 58) * 10 ^ 6 := by positivity
  have hG' : G ≠ 0 := hD17.ne'
  have hHN' : (HN : ℝ) ≠ 0 := hHN.ne'
  have hPD' : (PD : ℝ) ≠ 0 := hPD.ne'
  have e1 : (2 - (j : ℝ) / 72 + -(((P : ℝ) - T - Ng) / G * PD / HN)) / 2 + 2 / (9 * 2 ^ 58) =
      (144 * 2 * HN * G * (9 * 2 ^ 58) * 10 ^ 6 + 2 * 144 * 2 * HN * G * 10 ^ 6 +
        ((T : ℝ) + Ng) * PD * 144 * (9 * 2 ^ 58) * 10 ^ 6 - j * 2 * HN * G * (9 * 2 ^ 58) * 10 ^ 6 -
        (P : ℝ) * PD * 144 * (9 * 2 ^ 58) * 10 ^ 6) / (144 * 2 * HN * G * (9 * 2 ^ 58) * 10 ^ 6) := by
    field_simp
    ring
  have e2 : (((N : ℚ) / 1000000 : ℚ) : ℝ) = (N * 144 * 2 * HN * G * (9 * 2 ^ 58)) /
      (144 * 2 * HN * G * (9 * 2 ^ 58) * 10 ^ 6) := by
    push_cast
    field_simp
    ring
  calc (2 - (j : ℝ) / 72 + sin (π * (j : ℝ) / ((72 : ℕ) : ℝ)) / π) / 2 + 2 / (9 * 2 ^ 58)
      ≤ (2 - (j : ℝ) / 72 + -(((P : ℝ) - T - Ng) / G * PD / HN)) / 2 + 2 / (9 * 2 ^ 58) := by linarith
    _ = _ := e1
    _ ≤ _ := div_le_div_of_nonneg_right (by linarith) hD.le
    _ = _ := e2.symm

end F12S.R12
