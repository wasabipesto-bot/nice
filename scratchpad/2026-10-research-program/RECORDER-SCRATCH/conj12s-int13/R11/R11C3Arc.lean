import R11Defs
import R10E4Dig

/-!
# Round 11, leg L11 (C3 `arc_hit`), builder 4

T24 §2 and EB §4: the square digits of `2·ys` at either end of a word of base `m + 1`, `m = 8P`, in the
explicit coordinates `arcC`, `arcRho`, `arcSig` of `R11Defs`, and the hit: a cube label of `2y`
(`2y³ = 4Ph + v₀`) at `k = k₀ + 2n` whose residue `[Q]_{2P}`, lifted by `2P` below `σ`, lies in the arc is the
square label at the address `a` with `Q ≡ c₁ + a·ys² (mod 2P)`. No edge residue is lost: the arc condition
alone forces the scaled phase into `[0, 64P³)`.

Round 10's `R10E4Dig` (for `m = 4P`) is the model: `e4_sqgen_hi`, `e4_sqgen_lo`, `e4_cube_eq`, `e4_divmod` are
used as they are; the phase identity is the contributor's `phase` of `contrib/lumen/eight-bridge/Pair.lean`
(step `q = 2`), re-proved here by `linear_combination`.
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

/-- the cube digit for `m = 8P`, `x = 2y`, `Y = y³`, as an integer quotient -/
lemma l11_cubeG {P y : ℕ} (hP : 0 < P) (k : ℤ) :
    digit (8 * P) (phase (8 * P) (2 * y) k / ((8 * P : ℕ) : ℝ)) =
      (8 * (P : ℤ) + 1) * ((32 * (y : ℤ) ^ 3 * (k * (k - 1)) * (P : ℤ) ^ 2 + 8 * (y : ℤ) ^ 3 * k * P +
        (y : ℤ) ^ 3) % (64 * (P : ℤ) ^ 3)) / (64 * (P : ℤ) ^ 3) := by
  rw [e4_cube_eq (by omega)]
  obtain ⟨u, hu⟩ := Int.even_mul_pred_self k
  have hd : k * (k - 1) / 2 = u := by rw [hu]; omega
  have e1 : ((2 * y : ℕ) : ℤ) ^ 3 * F12S.C70.poly (8 * P : ℕ) k =
      8 * (32 * (y : ℤ) ^ 3 * (k * (k - 1)) * (P : ℤ) ^ 2 + 8 * (y : ℤ) ^ 3 * k * P + (y : ℤ) ^ 3) := by
    unfold F12S.C70.poly
    rw [hd]
    push_cast
    linear_combination (-256 * (y : ℤ) ^ 3 * (P : ℤ) ^ 2) * hu
  have e2 : ((8 * P : ℕ) : ℤ) ^ 3 = 8 * (64 * (P : ℤ) ^ 3) := by push_cast; ring
  rw [e1, e2, Int.mul_emod_mul_of_pos _ _ (by norm_num : (0 : ℤ) < 8)]
  rw [show (((8 * P : ℕ) : ℤ) + 1) * (8 * ((32 * (y : ℤ) ^ 3 * (k * (k - 1)) * (P : ℤ) ^ 2 +
      8 * (y : ℤ) ^ 3 * k * P + (y : ℤ) ^ 3) % (64 * (P : ℤ) ^ 3))) =
      8 * ((8 * (P : ℤ) + 1) * ((32 * (y : ℤ) ^ 3 * (k * (k - 1)) * (P : ℤ) ^ 2 +
      8 * (y : ℤ) ^ 3 * k * P + (y : ℤ) ^ 3) % (64 * (P : ℤ) ^ 3))) by push_cast; ring]
  rw [Int.mul_ediv_mul_of_pos _ _ (by norm_num : (0 : ℤ) < 8)]

/-- the rounding step in integers: the arc condition puts the scaled phase in `[0, 64P³)` and gives the label -/
lemma l11_round {P Qv ρ σ δ G zt : ℤ} (hP : 0 < P)
    (hG : G = 32 * P ^ 2 * Qv + 8 * P ^ 2 * (ρ + 1) - 4 * P * σ + δ)
    (hρ0 : 0 ≤ ρ) (hρ4 : ρ < 4) (hσ1 : 1 ≤ σ) (hσP : σ ≤ 2 * P - 1) (hδ : |δ| ≤ 16 * P ^ 2)
    (hzt : zt = Qv % (2 * P) + if σ ≤ Qv % (2 * P) then 0 else 2 * P)
    (harc1 : 16 * P ≤ 4 * P * (zt - σ) + δ) (harc2 : 4 * P * (zt - σ) + δ ≤ 8 * P ^ 2 - 16 * P) :
    ((8 * P + 1) * (G % (64 * P ^ 3))) / (64 * P ^ 3) =
      4 * (Qv % (2 * P)) + ρ + if σ ≤ Qv % (2 * P) then 1 else 0 := by
  have h2P : 0 < 2 * P := by omega
  have hz0 : 0 ≤ Qv % (2 * P) := Int.emod_nonneg _ h2P.ne'
  have hz1 : Qv % (2 * P) < 2 * P := Int.emod_lt_of_pos _ h2P
  have hj := Int.emod_add_mul_ediv Qv (2 * P)
  set z := Qv % (2 * P) with hz
  set j := Qv / (2 * P)
  have hP2 : 0 < P ^ 2 := by positivity
  have hP3 : 0 < P ^ 3 := by positivity
  obtain ⟨hδ1, hδ2⟩ := abs_le.mp hδ
  set r0 := 32 * P ^ 2 * z + 8 * P ^ 2 * (ρ + 1) - 4 * P * σ + δ with hr0
  have hG' : G = r0 + 64 * P ^ 3 * j := by
    rw [hG, hr0, ← hj]; ring
  set rem := 32 * P ^ 2 * (zt - σ) + 8 * P * δ + (8 * P ^ 2 * (ρ + 1) - 4 * P * σ + δ) with hrem
  -- bounds of the remainder
  have f1 := mul_le_mul_of_nonneg_left harc1 (by positivity : (0 : ℤ) ≤ 8 * P)
  have f2 := mul_le_mul_of_nonneg_left harc2 (by positivity : (0 : ℤ) ≤ 8 * P)
  have f3 : P * σ ≤ P * (2 * P - 1) := mul_le_mul_of_nonneg_left hσP hP.le
  have f4 : P * 1 ≤ P * σ := mul_le_mul_of_nonneg_left hσ1 hP.le
  have f5 : P ^ 2 * ρ ≤ P ^ 2 * 3 := mul_le_mul_of_nonneg_left (by omega) hP2.le
  have f6 : 0 ≤ P ^ 2 * ρ := mul_nonneg hP2.le hρ0
  have e3 : P ^ 3 = P * P ^ 2 := by ring
  have e2 : P ^ 2 = P * P := by ring
  have hrem0 : 0 < rem := by nlinarith
  have hrem1 : rem < 64 * P ^ 3 := by nlinarith
  -- the identity `(8P + 1)·r0 = 64P³·label + rem`
  have hid : rem + 64 * P ^ 3 * (4 * z + ρ + if σ ≤ z then 1 else 0) = (8 * P + 1) * r0 := by
    split_ifs with hι
    · rw [if_pos hι] at hzt
      rw [hrem, hr0, hzt]
      ring
    · rw [if_neg hι] at hzt
      rw [hrem, hr0, hzt]
      ring
  have hL0 : 0 ≤ 4 * z + ρ + (if σ ≤ z then 1 else 0 : ℤ) := by split_ifs <;> omega
  have hL1 : 4 * z + ρ + (if σ ≤ z then 1 else 0 : ℤ) ≤ 8 * P := by split_ifs <;> omega
  have hr00 : 0 ≤ r0 := by
    by_contra hneg
    push_neg at hneg
    have : (8 * P + 1) * r0 < 0 := mul_neg_of_pos_of_neg (by omega) hneg
    nlinarith
  have hr01 : r0 < 64 * P ^ 3 := by
    by_contra hge
    push_neg at hge
    have : (8 * P + 1) * (64 * P ^ 3) ≤ (8 * P + 1) * r0 := mul_le_mul_of_nonneg_left hge (by omega)
    nlinarith
  rw [hG', Int.add_mul_emod_self_left, Int.emod_eq_of_lt hr00 hr01]
  exact e4_divmod (by positivity) hid hrem0.le hrem1

/-- the hit, for given square coordinates `c₁, ρ, σ` of the end -/
lemma l11_hit {P ys : ℕ} (hP : 0 < P) {εs c₁ ρ σ : ℤ} (hρ0 : 0 ≤ ρ) (hρ4 : ρ < 4) (hσ1 : 1 ≤ σ)
    (hσP : σ ≤ 2 * (P : ℤ) - 1)
    (hsq : ∀ a : ℤ, square (8 * P) (2 * ys) εs a =
        4 * ((c₁ + a * (ys : ℤ) ^ 2) % (2 * (P : ℤ))) + ρ +
          if σ ≤ (c₁ + a * (ys : ℤ) ^ 2) % (2 * (P : ℤ)) then 1 else 0) :
    ∀ (y : ℕ) (h v₀ k₀ C₀ n a : ℤ), 2 * (y : ℤ) ^ 3 = 4 * (P : ℤ) * h + v₀ →
        let k : ℤ := k₀ + 2 * n
        let Qv : ℤ := (y : ℤ) ^ 3 * (k * (k - 1)) + h * n + C₀
        let δ : ℤ := 8 * (P : ℤ) * (y : ℤ) ^ 3 * k₀ + (y : ℤ) ^ 3 - 8 * (P : ℤ) ^ 2 * (ρ + 1) + 4 * (P : ℤ) * σ -
          32 * (P : ℤ) ^ 2 * C₀ + 8 * (P : ℤ) * v₀ * n
        let z : ℤ := Qv % (2 * (P : ℤ))
        let zt : ℤ := z + if σ ≤ z then 0 else 2 * (P : ℤ)
        |δ| ≤ 16 * (P : ℤ) ^ 2 → 16 * (P : ℤ) ≤ 4 * (P : ℤ) * (zt - σ) + δ →
        4 * (P : ℤ) * (zt - σ) + δ ≤ 8 * (P : ℤ) ^ 2 - 16 * (P : ℤ) →
        (Qv - c₁ - a * (ys : ℤ) ^ 2) % (2 * (P : ℤ)) = 0 →
        digit (8 * P) (phase (8 * P) (2 * y) k / ((8 * P : ℕ) : ℝ)) = square (8 * P) (2 * ys) εs a := by
  intro y h v₀ k₀ C₀ n a hrel k Qv δ z zt hδ h1 h2 hmod
  have hP' : (0 : ℤ) < P := by exact_mod_cast hP
  have hG : 32 * (y : ℤ) ^ 3 * (k * (k - 1)) * (P : ℤ) ^ 2 + 8 * (y : ℤ) ^ 3 * k * P + (y : ℤ) ^ 3 =
      32 * (P : ℤ) ^ 2 * Qv + 8 * (P : ℤ) ^ 2 * (ρ + 1) - 4 * P * σ + δ := by
    show 32 * (y : ℤ) ^ 3 * ((k₀ + 2 * n) * (k₀ + 2 * n - 1)) * (P : ℤ) ^ 2 +
        8 * (y : ℤ) ^ 3 * (k₀ + 2 * n) * P + (y : ℤ) ^ 3 =
      32 * (P : ℤ) ^ 2 * ((y : ℤ) ^ 3 * ((k₀ + 2 * n) * (k₀ + 2 * n - 1)) + h * n + C₀) +
        8 * (P : ℤ) ^ 2 * (ρ + 1) - 4 * P * σ +
        (8 * (P : ℤ) * (y : ℤ) ^ 3 * k₀ + (y : ℤ) ^ 3 - 8 * (P : ℤ) ^ 2 * (ρ + 1) + 4 * (P : ℤ) * σ -
          32 * (P : ℤ) ^ 2 * C₀ + 8 * (P : ℤ) * v₀ * n)
    linear_combination (8 * (P : ℤ) * n) * hrel
  have hz : Qv % (2 * (P : ℤ)) = (c₁ + a * (ys : ℤ) ^ 2) % (2 * (P : ℤ)) := by
    apply Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr
    rw [show Qv - (c₁ + a * (ys : ℤ) ^ 2) = Qv - c₁ - a * (ys : ℤ) ^ 2 by ring]
    exact hmod
  rw [l11_cubeG hP k, hsq a, l11_round hP' hG hρ0 hρ4 hσ1 hσP hδ rfl h1 h2, hz]

/-- `ys² = 2P·B + s₀` with `s₀ = [ys²]_{2P}` odd -/
lemma l11_split {P ys : ℕ} (hP : 0 < P) (hys : Odd ys) :
    ((ys : ℤ) ^ 2 = 2 * (P : ℤ) * ((ys ^ 2 / (2 * P) : ℕ) : ℤ) + ((ys ^ 2 % (2 * P) : ℕ) : ℤ)) ∧
      1 ≤ ys ^ 2 % (2 * P) ∧ ys ^ 2 % (2 * P) < 2 * P := by
  refine ⟨?_, ?_, Nat.mod_lt _ (by omega)⟩
  · have h := Nat.div_add_mod (ys ^ 2) (2 * P)
    have h' : (((2 * P) * (ys ^ 2 / (2 * P)) + ys ^ 2 % (2 * P) : ℕ) : ℤ) = ((ys ^ 2 : ℕ) : ℤ) := by
      rw [h]
    simp only [Nat.cast_add, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] at h'
    linarith
  · have h1 : ys ^ 2 % 2 = 1 := Nat.odd_iff.mp hys.pow
    have h2 : ys ^ 2 % (2 * P) % 2 = ys ^ 2 % 2 := Nat.mod_mod_of_dvd _ (dvd_mul_right 2 P)
    omega

lemma l11_sq_hi {P ys : ℕ} (hP : 0 < P) (hys : Odd ys) :
    0 ≤ arcRho P ys 1 ∧ arcRho P ys 1 < 4 ∧ 1 ≤ arcSig P ys 1 ∧ arcSig P ys 1 ≤ 2 * (P : ℤ) - 1 ∧
      ∀ a : ℤ, square (8 * P) (2 * ys) 1 a =
        4 * ((arcC P ys 1 + a * (ys : ℤ) ^ 2) % (2 * (P : ℤ))) + arcRho P ys 1 +
          if arcSig P ys 1 ≤ (arcC P ys 1 + a * (ys : ℤ) ^ 2) % (2 * (P : ℤ)) then 1 else 0 := by
  obtain ⟨hdiv, hs1, hs2⟩ := l11_split hP hys
  have hP' : (0 : ℤ) < P := by exact_mod_cast hP
  set B : ℤ := ((ys ^ 2 / (2 * P) : ℕ) : ℤ) with hBdef
  set s : ℤ := ((ys ^ 2 % (2 * P) : ℕ) : ℤ) with hsdef
  have hs1' : 1 ≤ s := by rw [hsdef]; exact_mod_cast hs1
  have hs2' : s < 2 * (P : ℤ) := by rw [hsdef]; exact_mod_cast hs2
  have hB0 : 0 ≤ B := by rw [hBdef]; positivity
  have hB : arcB P ys 1 = B := by simp [arcB, hBdef]
  have hC : arcC P ys 1 = B / 4 := by rw [arcC, hB]
  have hR : arcRho P ys 1 = B % 4 := by rw [arcRho, hB]
  have hS : arcSig P ys 1 = 2 * (P : ℤ) - s := by simp [arcSig, hsdef]
  rw [hC, hR, hS]
  refine ⟨Int.emod_nonneg _ (by norm_num), Int.emod_lt_of_pos _ (by norm_num), by omega, by omega,
    fun a => ?_⟩
  have hBs : ((2 * ys : ℕ) : ℤ) ^ 2 = B * ((8 * P : ℕ) : ℤ) + 4 * s := by
    push_cast
    linear_combination 4 * hdiv
  have hm : 0 < 8 * P := by omega
  rw [e4_sqgen_hi hm hBs (by omega) (by push_cast; omega) a]
  have hred : (B / 4 + a * (ys : ℤ) ^ 2) % (2 * (P : ℤ)) = (B / 4 + a * s) % (2 * (P : ℤ)) := by
    rw [show B / 4 + a * (ys : ℤ) ^ 2 = (B / 4 + a * s) + 2 * (P : ℤ) * (a * B) by
      rw [hdiv]; ring, Int.add_mul_emod_self_left]
  rw [hred]
  have hB4 := Int.emod_add_mul_ediv B 4
  have hu := Int.emod_add_mul_ediv (B / 4 + a * s) (2 * (P : ℤ))
  have hu0 : 0 ≤ (B / 4 + a * s) % (2 * (P : ℤ)) := Int.emod_nonneg _ (by omega)
  have hu1 : (B / 4 + a * s) % (2 * (P : ℤ)) < 2 * (P : ℤ) := Int.emod_lt_of_pos _ (by omega)
  have hρ0 : 0 ≤ B % 4 := Int.emod_nonneg _ (by norm_num)
  have hρ1 : B % 4 < 4 := Int.emod_lt_of_pos _ (by norm_num)
  have e : B + a * (4 * s) = (4 * ((B / 4 + a * s) % (2 * (P : ℤ))) + B % 4) +
      ((8 * P : ℕ) : ℤ) * ((B / 4 + a * s) / (2 * (P : ℤ))) := by
    push_cast; linear_combination (-1 : ℤ) * hB4 - 4 * hu
  have hN : (B + a * (4 * s)) % ((8 * P : ℕ) : ℤ) = 4 * ((B / 4 + a * s) % (2 * (P : ℤ))) + B % 4 := by
    rw [e, Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by omega) (by push_cast; omega)]
  rw [hN]
  congr 1
  exact if_congr (by push_cast; omega) rfl rfl

lemma l11_sq_lo {P ys : ℕ} (hP : 0 < P) (hys : Odd ys) :
    0 ≤ arcRho P ys (-1) ∧ arcRho P ys (-1) < 4 ∧ 1 ≤ arcSig P ys (-1) ∧
      arcSig P ys (-1) ≤ 2 * (P : ℤ) - 1 ∧
      ∀ a : ℤ, square (8 * P) (2 * ys) (-1) a =
        4 * ((arcC P ys (-1) + a * (ys : ℤ) ^ 2) % (2 * (P : ℤ))) + arcRho P ys (-1) +
          if arcSig P ys (-1) ≤ (arcC P ys (-1) + a * (ys : ℤ) ^ 2) % (2 * (P : ℤ)) then 1 else 0 := by
  obtain ⟨hdiv, hs1, hs2⟩ := l11_split hP hys
  have hP' : (0 : ℤ) < P := by exact_mod_cast hP
  set B : ℤ := ((ys ^ 2 / (2 * P) : ℕ) : ℤ) with hBdef
  set s : ℤ := ((ys ^ 2 % (2 * P) : ℕ) : ℤ) with hsdef
  have hs1' : 1 ≤ s := by rw [hsdef]; exact_mod_cast hs1
  have hs2' : s < 2 * (P : ℤ) := by rw [hsdef]; exact_mod_cast hs2
  have hB : arcB P ys (-1) = -B - 1 := by simp [arcB, hBdef]
  have hC : arcC P ys (-1) = (-B - 1) / 4 := by rw [arcC, hB]
  have hR : arcRho P ys (-1) = (-B - 1) % 4 := by rw [arcRho, hB]
  have hS : arcSig P ys (-1) = s := by simp [arcSig, hsdef]
  rw [hC, hR, hS]
  refine ⟨Int.emod_nonneg _ (by norm_num), Int.emod_lt_of_pos _ (by norm_num), hs1', by omega,
    fun a => ?_⟩
  have hBs : ((2 * ys : ℕ) : ℤ) ^ 2 = B * ((8 * P : ℕ) : ℤ) + 4 * s := by
    push_cast
    linear_combination 4 * hdiv
  have hm : 0 < 8 * P := by omega
  rw [e4_sqgen_lo hm hBs (by omega) (by push_cast; omega) a]
  have hred : ((-B - 1) / 4 + a * (ys : ℤ) ^ 2) % (2 * (P : ℤ)) =
      ((-B - 1) / 4 + a * s) % (2 * (P : ℤ)) := by
    rw [show (-B - 1) / 4 + a * (ys : ℤ) ^ 2 = ((-B - 1) / 4 + a * s) + 2 * (P : ℤ) * (a * B) by
      rw [hdiv]; ring, Int.add_mul_emod_self_left]
  rw [hred]
  have hB4 := Int.emod_add_mul_ediv (-B - 1) 4
  have hu := Int.emod_add_mul_ediv ((-B - 1) / 4 + a * s) (2 * (P : ℤ))
  have hu0 : 0 ≤ ((-B - 1) / 4 + a * s) % (2 * (P : ℤ)) := Int.emod_nonneg _ (by omega)
  have hu1 : ((-B - 1) / 4 + a * s) % (2 * (P : ℤ)) < 2 * (P : ℤ) := Int.emod_lt_of_pos _ (by omega)
  have hρ0 : 0 ≤ (-B - 1) % 4 := Int.emod_nonneg _ (by norm_num)
  have hρ1 : (-B - 1) % 4 < 4 := Int.emod_lt_of_pos _ (by norm_num)
  have e : a * (4 * s) - B - 1 = (4 * (((-B - 1) / 4 + a * s) % (2 * (P : ℤ))) + (-B - 1) % 4) +
      ((8 * P : ℕ) : ℤ) * (((-B - 1) / 4 + a * s) / (2 * (P : ℤ))) := by
    push_cast; linear_combination (-1 : ℤ) * hB4 - 4 * hu
  have hN : (a * (4 * s) - B - 1) % ((8 * P : ℕ) : ℤ) =
      4 * (((-B - 1) / 4 + a * s) % (2 * (P : ℤ))) + (-B - 1) % 4 := by
    rw [e, Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by omega) (by push_cast; omega)]
  rw [hN]
  congr 1
  exact if_congr (by omega) rfl rfl

/-- C3 `arc_hit` (T24 §2, EB §4 "every hit in this rectangle is a digit collision", no edge residue lost): the
square digits of `2·ys` (`ys` odd) at either end are `y_a = 4u_a + ρ + [u_a ≥ σ]`, `u_a = [c₁ + a·ys²]_{2P}`, with
the EXPLICIT `c₁ = arcC`, `ρ = arcRho`, `σ = arcSig` of `R11Defs` (the consumer C5 needs their values); and
for a cube digit `2y` with `2y³ = 4Ph + v₀`, `k = k₀ + 2n`, `Q = y³k(k − 1) + hn + C₀`,
`δ = 8P²·d_n` (EB §4's `d_n`): if `z = [Q]_{2P}`, lifted by `2P` exactly when `z < σ`, has
`4/N ≤ (z̃ − σ)/N + d_n ≤ 1 − 4/N` (scaled by `8P²`) and `Q ≡ c₁ + a·ys² (mod 2P)`, the cube digit at `k` equals
the square digit at address `a` -/
theorem arc_hit {P ys : ℕ} (hP : 0 < P) (hys : Odd ys) {εs : ℤ} (hεs : εs = 1 ∨ εs = -1) :
    let c₁ : ℤ := arcC P ys εs
    let ρ : ℤ := arcRho P ys εs
    let σ : ℤ := arcSig P ys εs
    0 ≤ ρ ∧ ρ < 4 ∧ 1 ≤ σ ∧ σ ≤ 2 * (P : ℤ) - 1 ∧
      (∀ a : ℤ, square (8 * P) (2 * ys) εs a =
        4 * ((c₁ + a * (ys : ℤ) ^ 2) % (2 * (P : ℤ))) + ρ +
          if σ ≤ (c₁ + a * (ys : ℤ) ^ 2) % (2 * (P : ℤ)) then 1 else 0) ∧
      ∀ (y : ℕ) (h v₀ k₀ C₀ n a : ℤ), 2 * (y : ℤ) ^ 3 = 4 * (P : ℤ) * h + v₀ →
        let k : ℤ := k₀ + 2 * n
        let Qv : ℤ := (y : ℤ) ^ 3 * (k * (k - 1)) + h * n + C₀
        let δ : ℤ := 8 * (P : ℤ) * (y : ℤ) ^ 3 * k₀ + (y : ℤ) ^ 3 - 8 * (P : ℤ) ^ 2 * (ρ + 1) + 4 * (P : ℤ) * σ -
          32 * (P : ℤ) ^ 2 * C₀ + 8 * (P : ℤ) * v₀ * n
        let z : ℤ := Qv % (2 * (P : ℤ))
        let zt : ℤ := z + if σ ≤ z then 0 else 2 * (P : ℤ)
        |δ| ≤ 16 * (P : ℤ) ^ 2 → 16 * (P : ℤ) ≤ 4 * (P : ℤ) * (zt - σ) + δ →
        4 * (P : ℤ) * (zt - σ) + δ ≤ 8 * (P : ℤ) ^ 2 - 16 * (P : ℤ) →
        (Qv - c₁ - a * (ys : ℤ) ^ 2) % (2 * (P : ℤ)) = 0 →
        digit (8 * P) (phase (8 * P) (2 * y) k / ((8 * P : ℕ) : ℝ)) = square (8 * P) (2 * ys) εs a := by
  rcases hεs with rfl | rfl
  · obtain ⟨h0, h4, h1, h2, hsq⟩ := l11_sq_hi hP hys
    exact ⟨h0, h4, h1, h2, hsq, l11_hit hP h0 h4 h1 h2 hsq⟩
  · obtain ⟨h0, h4, h1, h2, hsq⟩ := l11_sq_lo hP hys
    exact ⟨h0, h4, h1, h2, hsq, l11_hit hP h0 h4 h1 h2 hsq⟩

end F12S.R11
