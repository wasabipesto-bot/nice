import R8Defs
import R8SFcut
import R6Final

/-!
# Round 8, track N, leg N4: S1 `spacing_of_not_branch1`, S2 `loss_le` (NB §1) (`R8NSpacing`), builder E

Both frozen statements are false (counterexample `m = 2²⁴`, `x = 2²³`: `g = m`, `β = x³/(gm)` an integer, yet
`¬ Branch1`; see `NOTES-E.md`, "Track N"). Proved as `spacing_of_not_branch1'` and `loss_le'` with the design's own
condition `64·d < m` (`d = gcd(m, x³)`), used once: a zero `τ` would make `m/d` divide `Q ≤ 64`.
-/

namespace F12S.R8

open Real Finset F12S F12S.R6

/-- S1 (primed): if C12.66's branch (i) fails and `64·d < m`, then `‖jβ‖ > 300/m` for `1 ≤ j ≤ 64` -/
theorem spacing_of_not_branch1' {m x : ℕ} (hm : 16000000 ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hg : 1 < gN m x) (hB : ¬ Branch1 m x) (hmd : 64 * dN m x < m) {j : ℕ} (hj1 : 1 ≤ j) (hj : j ≤ 64) :
    300 / (m : ℝ) < |(j : ℝ) * (x : ℝ) ^ 3 / ((gN m x : ℝ) * m) -
      round ((j : ℝ) * (x : ℝ) ^ 3 / ((gN m x : ℝ) * m))| := by
  by_contra hcon
  push_neg at hcon
  apply hB
  have hm0 : 0 < m := by omega
  have hmR : (0 : ℝ) < m := by exact_mod_cast hm0
  set g := gN m x with hgdef
  have hgR : (0 : ℝ) < g := by exact_mod_cast (show 0 < g by omega)
  set A : ℤ := round ((j : ℝ) * (x : ℝ) ^ 3 / ((g : ℝ) * m)) with hAdef
  set τ : ℤ := (j : ℤ) * (x : ℤ) ^ 3 - (g : ℤ) * m * A with hτdef
  -- |τ| ≤ 300 g
  have hτR : (τ : ℝ) = (g : ℝ) * m * ((j : ℝ) * (x : ℝ) ^ 3 / ((g : ℝ) * m) - A) := by
    rw [hτdef]; push_cast; field_simp
  have hτ300 : |τ| ≤ 300 * (g : ℤ) := by
    have h1 : |(τ : ℝ)| ≤ 300 * g := by
      rw [hτR, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < (g : ℝ) * m)]
      calc (g : ℝ) * m * |(j : ℝ) * (x : ℝ) ^ 3 / ((g : ℝ) * m) - A| ≤ (g : ℝ) * m * (300 / m) :=
            mul_le_mul_of_nonneg_left hcon (by positivity)
        _ = 300 * g := by field_simp
    have : ((|τ| : ℤ) : ℝ) ≤ ((300 * (g : ℤ) : ℤ) : ℝ) := by push_cast; exact h1
    exact_mod_cast this
  -- reduce by c = gcd(A, j)
  have hj0 : (j : ℤ) ≠ 0 := by exact_mod_cast (show j ≠ 0 by omega)
  set c : ℕ := Int.gcd A (j : ℤ) with hcdef
  have hc0 : 0 < c := Int.gcd_pos_of_ne_zero_right _ hj0
  have hcA : (c : ℤ) ∣ A := Int.gcd_dvd_left _ _
  have hcj : (c : ℤ) ∣ (j : ℤ) := Int.gcd_dvd_right _ _
  obtain ⟨A', hA'⟩ := hcA
  obtain ⟨Qz, hQz⟩ := hcj
  have hcop : Int.gcd A' Qz = 1 := by
    have := Int.gcd_div_gcd_div_gcd (i := A) (j := (j : ℤ)) (by omega)
    rw [← hcdef] at this
    have e1 : A / (c : ℤ) = A' := by rw [hA']; exact Int.mul_ediv_cancel_left _ (by exact_mod_cast hc0.ne')
    have e2 : (j : ℤ) / (c : ℤ) = Qz := by rw [hQz]; exact Int.mul_ediv_cancel_left _ (by exact_mod_cast hc0.ne')
    rw [e1, e2] at this; exact this
  have hcZ : (1 : ℤ) ≤ c := by exact_mod_cast hc0
  have hQpos : 0 < Qz := by
    by_contra h; push_neg at h
    have : (j : ℤ) ≤ 0 := by rw [hQz]; exact mul_nonpos_of_nonneg_of_nonpos (by positivity) h
    omega
  have hQle : Qz ≤ 64 := by
    have : Qz ≤ (j : ℤ) := by rw [hQz]; nlinarith
    omega
  set τ' : ℤ := Qz * (x : ℤ) ^ 3 - (g : ℤ) * m * A' with hτ'def
  have hττ : τ = (c : ℤ) * τ' := by rw [hτdef, hτ'def, hQz, hA']; ring
  have hτ'300 : |τ'| ≤ 300 * (g : ℤ) := by
    have : |τ| = (c : ℤ) * |τ'| := by rw [hττ, abs_mul, abs_of_pos (by omega : (0 : ℤ) < c)]
    nlinarith [abs_nonneg τ']
  -- g ∣ τ'
  have hgx : (g : ℤ) ∣ (x : ℤ) ^ 3 := by
    have h1 : g ∣ x ^ 2 := Nat.gcd_dvd_right m (x ^ 2)
    have h2 : (g : ℤ) ∣ (x : ℤ) ^ 2 := by exact_mod_cast h1
    exact h2.trans ⟨x, by ring⟩
  have hgτ' : (g : ℤ) ∣ τ' := by
    rw [hτ'def]; exact dvd_sub (Dvd.dvd.mul_left hgx _) (dvd_mul_of_dvd_left (dvd_mul_right _ _) _)
  -- τ' ≠ 0 (here `64·d < m`)
  have hτ'0 : τ' ≠ 0 := by
    intro h0
    have hrel : Qz * (x : ℤ) ^ 3 = (g : ℤ) * m * A' := by rw [hτ'def] at h0; linarith
    set Qn : ℕ := Qz.toNat with hQn
    have hQn' : (Qn : ℤ) = Qz := Int.toNat_of_nonneg hQpos.le
    have hmdvd : (m : ℤ) ∣ (Qn : ℤ) * (x : ℤ) ^ 3 := ⟨g * A', by rw [hQn', hrel]; ring⟩
    have hmdvdN : m ∣ Qn * x ^ 3 := by exact_mod_cast hmdvd
    set d := dN m x with hddef
    have hd0 : 0 < d := Nat.gcd_pos_of_pos_left _ hm0
    have hdm : d ∣ m := Nat.gcd_dvd_left _ _
    have hdx : d ∣ x ^ 3 := Nat.gcd_dvd_right _ _
    have hcop' : Nat.Coprime (m / d) (x ^ 3 / d) := Nat.coprime_div_gcd_div_gcd hd0
    have h1 : m / d ∣ Qn * (x ^ 3 / d) := by
      obtain ⟨k, hk⟩ := hmdvdN
      refine ⟨k, ?_⟩
      have hm' : m = m / d * d := (Nat.div_mul_cancel hdm).symm
      have hx' : x ^ 3 = x ^ 3 / d * d := (Nat.div_mul_cancel hdx).symm
      have : Qn * (x ^ 3 / d) * d = m / d * k * d := by
        rw [mul_assoc, ← hx']; rw [hk]; nth_rewrite 1 [hm']; ring
      exact Nat.eq_of_mul_eq_mul_right hd0 this
    have h2 : m / d ∣ Qn := hcop'.dvd_of_dvd_mul_right h1
    have hQn1 : 0 < Qn := by omega
    have h3 := Nat.le_of_dvd hQn1 h2
    have h4 : m = m / d * d := (Nat.div_mul_cancel hdm).symm
    have hQn64 : Qn ≤ 64 := by omega
    have : m ≤ 64 * d := by
      calc m = m / d * d := h4
        _ ≤ 64 * d := Nat.mul_le_mul_right _ (h3.trans hQn64)
    omega
  have hgle : (g : ℤ) ≤ |τ'| := by
    obtain ⟨k, hk⟩ := hgτ'
    have hk0 : k ≠ 0 := by rintro rfl; rw [mul_zero] at hk; exact hτ'0 hk
    rw [hk, abs_mul, abs_of_pos (by exact_mod_cast (show 0 < g by omega) : (0 : ℤ) < g)]
    have : 1 ≤ |k| := Int.one_le_abs hk0
    nlinarith
  -- Branch1
  refine ⟨Qz.toNat, A', τ', ?_, ?_, ?_, ?_, hgτ', hgle, hτ'300⟩
  · show ((Qz.toNat : ℕ) : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A' + τ'
    rw [Int.toNat_of_nonneg hQpos.le, hτ'def]; ring
  · rw [Int.toNat_of_nonneg hQpos.le]; exact hcop
  · omega
  · omega

/-! ## S2 -/

lemma sp_Hs_zero (a : ℝ) : Hs a 0 = a := by simp [Hs, sincR]

lemma sp_Hs_neg (a ξ : ℝ) : Hs a (-ξ) = Hs a ξ := by
  unfold Hs sincR
  by_cases h : a * ξ = 0
  · have h' : a * -ξ = 0 := by rw [mul_neg, h, neg_zero]
    rw [if_pos h, if_pos h']
  · have h' : a * -ξ ≠ 0 := by rw [mul_neg]; exact neg_ne_zero.mpr h
    rw [if_neg h, if_neg h', mul_neg, mul_neg, Real.sin_neg, neg_div_neg_eq]

lemma sp_Hs_nonneg {a : ℝ} (ha : 0 ≤ a) (ξ : ℝ) : 0 ≤ Hs a ξ := by
  unfold Hs; positivity

/-- `H(ξ) ≤ 1/(π² a ξ²)` for `ξ ≠ 0` -/
lemma sp_Hs_le {a : ℝ} (ha : 0 < a) {ξ : ℝ} (hξ : ξ ≠ 0) : Hs a ξ ≤ 1 / (π ^ 2 * a * ξ ^ 2) := by
  have haξ : a * ξ ≠ 0 := mul_ne_zero ha.ne' hξ
  unfold Hs sincR
  rw [if_neg haξ, div_pow, Real.sin_sq]
  have hs : 0 ≤ Real.cos (π * (a * ξ)) ^ 2 := sq_nonneg _
  have hp : 0 < (π * (a * ξ)) ^ 2 := by positivity
  rw [mul_div_assoc', div_le_div_iff₀ hp (by positivity)]
  nlinarith [Real.pi_pos, sq_nonneg ξ]

/-- the tent-weighted Fejér average of the sketch is builder B's `fejK` -/
lemma sp_fejK_eq (T : ℕ) (hT : 1 ≤ T) (θ : ℝ) : fejK T θ = F12S.R8.S.fejK T θ := by
  have h := F12S.R8.S.fej_char T hT θ
  have hset : Finset.Ioo (-(T : ℤ)) T = Icc (1 - (T : ℤ)) ((T : ℤ) - 1) := by
    ext v; simp only [Finset.mem_Ioo, Finset.mem_Icc]; omega
  unfold fejK
  rw [hset, Finset.mul_sum]
  have e : ∑ v ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), 1 / ((T : ℂ) ^ 2) * ((((T : ℤ) - |v| : ℤ) : ℂ) *
      Complex.exp (2 * π * Complex.I * ((v : ℝ) * θ))) =
      ∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), ((((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2 : ℝ) : ℂ) *
        WeylTop.ee (θ * k) := by
    apply sum_congr rfl
    intro v _
    unfold WeylTop.ee
    push_cast
    rw [show ((|v| : ℤ) : ℂ) = ((|(v : ℝ)| : ℝ) : ℂ) by rw [← Complex.ofReal_intCast, Int.cast_abs]]
    ring_nf
  rw [e, h, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg]
  unfold F12S.R8.S.fejK; positivity

/-- `Σ_{|s| > 64} 1/s⁴ ≤ 2/(3·64³)`, as a sum over `ℤ` of `C/s⁴` -/
lemma sp_tail {C : ℝ} (hC : 0 ≤ C) :
    HasSum (fun s : ℤ => if 64 < |s| then C / (s : ℝ) ^ 4 else 0)
      (2 * ∑' k : ℕ, (fun s : ℤ => if 64 < |s| then C / (s : ℝ) ^ 4 else 0) ((k : ℤ) + 1)) ∧
    2 * ∑' k : ℕ, (fun s : ℤ => if 64 < |s| then C / (s : ℝ) ^ 4 else 0) ((k : ℤ) + 1) ≤
      2 * C / (3 * 64 ^ 3) := by
  set v : ℤ → ℝ := fun s => if 64 < |s| then C / (s : ℝ) ^ 4 else 0 with hv
  have hv0 : ∀ s, 0 ≤ v s := fun s => by simp only [hv]; split_ifs <;> positivity
  have hle : ∀ k : ℕ, v ((k : ℤ) + 1) ≤ C * (1 / ((k : ℝ) + 1) ^ 4) := by
    intro k; simp only [hv]; split_ifs
    · push_cast; rw [mul_one_div]
    · positivity
  have hs4 : Summable (fun k : ℕ => 1 / ((k : ℝ) + 1) ^ 4) := by
    have := (summable_nat_add_iff 1).mpr (Real.summable_one_div_nat_pow.mpr (by norm_num : 1 < 4))
    simpa using this
  have hsum : Summable (fun k : ℕ => v ((k : ℤ) + 1)) :=
    Summable.of_nonneg_of_le (fun k => hv0 _) hle (hs4.mul_left C)
  refine ⟨hasSum_int_even (by simp [hv]) (fun k => by simp only [hv, abs_neg]; split_ifs <;> [(push_cast; ring); rfl]) hsum, ?_⟩
  rw [← hsum.sum_add_tsum_nat_add 64]
  have hfin : ∑ k ∈ range 64, v ((k : ℤ) + 1) = 0 := by
    apply sum_eq_zero; intro k hk; rw [mem_range] at hk
    simp only [hv]; rw [if_neg (by rw [abs_of_nonneg (by omega)]; omega)]
  rw [hfin, zero_add]
  have htail : ∑' k : ℕ, v (((k + 64 : ℕ) : ℤ) + 1) = C * ∑' k : ℕ, 1 / ((k : ℝ) + 65) ^ 4 := by
    rw [← tsum_mul_left]; apply tsum_congr; intro k
    simp only [hv]; rw [if_pos (by rw [abs_of_nonneg (by omega)]; omega)]
    push_cast; rw [mul_one_div]; ring_nf
  rw [htail]
  have := mul_le_mul_of_nonneg_left F12S.R6.inv_pow4_tail hC
  have e : C * (1 / (3 * 64 ^ 3)) = C / (3 * 64 ^ 3) := by ring
  linarith

set_option maxHeartbeats 1000000 in
/-- S2 (primed): the origin's nonconstant terms cost at most NB's `loss`, given `64·d < m` and group T's
`alias_sum` (explicit, rule 3) -/
theorem loss_le' {m x : ℕ} (hm : 16000000 ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m) (hg : 1 < gN m x)
    (hB : ¬ Branch1 m x) (hmd : 64 * dN m x < m)
    (halias : ∀ (g : ℕ) (hg : 1 ≤ g) {a : ℝ} (ha : 0 < a) (ha2 : a < 1 / 2) (β : ℝ) (i : ℤ),
      HasSum (fun s : ℤ => Hs a (β + s / g) * Hs a (i - β - s / g) / g) (Ycoef a i))
    {w : ℝ} (hw : 0 ≤ w) :
    let g : ℝ := gN m x
    let T : ℕ := ((m + 9) / 10 - 5) / 2
    let β : ℝ := (x : ℝ) ^ 3 / ((gN m x : ℝ) * m)
    (∑' s : ℤ, if s = 0 then 0 else w * Hs aNB (s / g) ^ 2 / g * fejK T (s * β)) ≤
      w * ((2 * aNB / 3 - aNB ^ 2 / g) * (16000000 / (600 * (16000000 / 20 - 3))) ^ 2 +
        2 * g ^ 3 / (3 * π ^ 4 * aNB ^ 2 * 64 ^ 3)) := by
  intro g T β
  have hm0 : 0 < m := by omega
  have hmR : (16000000 : ℝ) ≤ m := by exact_mod_cast hm
  have hmpos : (0 : ℝ) < m := by linarith
  have hg1 : 1 ≤ gN m x := by omega
  have hgR : (1 : ℝ) ≤ g := by show (1 : ℝ) ≤ (gN m x : ℝ); exact_mod_cast hg1
  have ha : (0 : ℝ) < aNB := by unfold aNB; norm_num
  have ha2 : aNB < 1 / 2 := by unfold aNB; norm_num
  have hT1 : 1 ≤ T := by omega
  -- the Fejér bound for 0 < |s| ≤ 64
  set K : ℝ := (16000000 / (600 * (16000000 / 20 - 3))) ^ 2 with hK
  have hTm : (m : ℝ) / 20 - 3 ≤ T := by
    have h1 : m ≤ 10 * ((m + 9) / 10) := by omega
    have h2 : (m + 9) / 10 - 5 ≤ 2 * T + 1 := by omega
    have h3 : (m : ℝ) ≤ 10 * (((m + 9) / 10 : ℕ) : ℝ) := by exact_mod_cast h1
    have h4 : ((((m + 9) / 10 - 5 : ℕ)) : ℝ) ≤ 2 * T + 1 := by exact_mod_cast h2
    have h5 : (5 : ℕ) ≤ (m + 9) / 10 := by omega
    push_cast [Nat.cast_sub h5] at h4
    linarith
  have hfejS : ∀ s : ℤ, s ≠ 0 → |s| ≤ 64 → fejK T (s * β) ≤ K := by
    intro s hs0 hs64
    set j : ℕ := s.natAbs with hj
    have hjs : (j : ℤ) = |s| := by rw [hj]; exact Int.natCast_natAbs s
    have hs0' : 0 < |s| := abs_pos.mpr hs0
    have hj1 : 1 ≤ j := by omega
    have hj64 : j ≤ 64 := by omega
    have hsp := spacing_of_not_branch1' hm hA hx1 hxm hg hB hmd hj1 hj64
    have hdist : 300 / (m : ℝ) < WeylTop.distInt ((s : ℝ) * β) := by
      have e : (j : ℝ) * (x : ℝ) ^ 3 / ((gN m x : ℝ) * m) = |(s : ℝ)| * β := by
        rw [hj, Nat.cast_natAbs, Int.cast_abs]; simp only [β]; ring
      rw [e] at hsp
      rcases abs_choice (s : ℝ) with h | h
      · rw [h] at hsp; exact hsp
      · rw [h, neg_mul] at hsp; rw [← F12S.R8.S.distInt_neg]; exact hsp
    have hd0 : 0 < WeylTop.distInt ((s : ℝ) * β) := lt_trans (by positivity) hdist
    rw [sp_fejK_eq T hT1]
    refine (F12S.R8.S.fejK_le_dist T hT1 _ hd0).trans ?_
    have hTpos : (0 : ℝ) < T := by exact_mod_cast hT1
    have hTm' : (0 : ℝ) < (m : ℝ) / 20 - 3 := by linarith
    have h1 : 1 / (4 * (T : ℝ) ^ 2 * WeylTop.distInt ((s : ℝ) * β) ^ 2) ≤
        1 / (4 * (T : ℝ) ^ 2 * (300 / (m : ℝ)) ^ 2) := by
      apply one_div_le_one_div_of_le (by positivity)
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      exact pow_le_pow_left₀ (by positivity) hdist.le 2
    refine h1.trans ?_
    have e2 : 1 / (4 * (T : ℝ) ^ 2 * (300 / (m : ℝ)) ^ 2) = ((m : ℝ) / (600 * T)) ^ 2 := by
      field_simp; ring
    rw [e2, hK]
    apply pow_le_pow_left₀ (by positivity)
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    nlinarith
  -- the terms
  set u : ℤ → ℝ := fun s => if s = 0 then 0 else w * Hs aNB (s / g) ^ 2 / g with hu
  set C : ℝ := w * g ^ 3 / (π ^ 4 * aNB ^ 2) with hC
  have hC0 : 0 ≤ C := by positivity
  set v : ℤ → ℝ := fun s => if 64 < |s| then C / (s : ℝ) ^ 4 else 0 with hv
  have hgpos : (0 : ℝ) < g := by linarith
  have hu0 : ∀ s, 0 ≤ u s := fun s => by
    simp only [hu]; split_ifs
    · exact le_refl 0
    · have := sp_Hs_nonneg ha.le ((s : ℝ) / g); positivity
  have hv0 : ∀ s, 0 ≤ v s := fun s => by simp only [hv]; split_ifs <;> positivity
  have hK0 : 0 ≤ K := by rw [hK]; positivity
  have hfej1 : ∀ θ, fejK T θ ≤ 1 := fun θ => by rw [sp_fejK_eq T hT1]; exact F12S.R8.S.fejK_le_one T hT1 θ
  have hfej0 : ∀ θ, 0 ≤ fejK T θ := fun θ => by unfold fejK; positivity
  have hpt : ∀ s : ℤ, (if s = 0 then 0 else w * Hs aNB (s / g) ^ 2 / g * fejK T (s * β)) ≤ u s * K + v s := by
    intro s
    by_cases hs0 : s = 0
    · rw [if_pos hs0]; have := hu0 s; have := hv0 s; nlinarith
    rw [if_neg hs0]
    have hus : u s = w * Hs aNB (s / g) ^ 2 / g := by simp only [hu, if_neg hs0]
    by_cases h64 : |s| ≤ 64
    · have := mul_le_mul_of_nonneg_left (hfejS s hs0 h64) (show 0 ≤ w * Hs aNB (s / g) ^ 2 / g by rw [← hus]; exact hu0 s)
      have := hv0 s
      rw [hus]; linarith
    · push_neg at h64
      have hvs : v s = C / (s : ℝ) ^ 4 := by simp only [hv, if_pos h64]
      have hsR : (s : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hs0
      have hξ : (s : ℝ) / g ≠ 0 := div_ne_zero hsR hgpos.ne'
      have hH := sp_Hs_le ha hξ
      have hH0 := sp_Hs_nonneg ha.le ((s : ℝ) / g)
      have hH2 : Hs aNB (s / g) ^ 2 ≤ (1 / (π ^ 2 * aNB * ((s : ℝ) / g) ^ 2)) ^ 2 :=
        pow_le_pow_left₀ hH0 hH 2
      have e : w * (1 / (π ^ 2 * aNB * ((s : ℝ) / g) ^ 2)) ^ 2 / g = C / (s : ℝ) ^ 4 := by
        rw [hC]; field_simp
      have h1 : w * Hs aNB (s / g) ^ 2 / g * fejK T (s * β) ≤ w * Hs aNB (s / g) ^ 2 / g := by
        have := hu0 s; rw [hus] at this
        exact mul_le_of_le_one_right this (hfej1 _)
      have h2 : w * Hs aNB (s / g) ^ 2 / g ≤ w * (1 / (π ^ 2 * aNB * ((s : ℝ) / g) ^ 2)) ^ 2 / g := by
        apply div_le_div_of_nonneg_right _ hgpos.le
        exact mul_le_mul_of_nonneg_left hH2 hw
      have hnn := mul_nonneg (hu0 s) hK0
      rw [hvs]
      exact le_add_of_nonneg_of_le hnn (h1.trans (h2.trans e.le))
  -- the sums
  have halias0 := halias (gN m x) hg1 ha ha2 0 0
  have hY0 : Ycoef aNB 0 = 2 * aNB / 3 := by simp [Ycoef]
  rw [hY0] at halias0
  have hf : HasSum (fun s : ℤ => Hs aNB ((s : ℝ) / g) ^ 2 / g) (2 * aNB / 3) := by
    convert halias0 using 1
    funext s
    have e : ((0 : ℤ) : ℝ) - 0 - (s : ℝ) / (gN m x : ℝ) = -((s : ℝ) / g) := by simp only [g]; push_cast; ring
    rw [e, sp_Hs_neg, zero_add]
    ring
  have hU : HasSum u (w * (2 * aNB / 3 - aNB ^ 2 / g)) := by
    have H := (hf.update 0 0).mul_left w
    convert H using 1
    · funext s
      simp only [hu, Function.update_apply]
      split_ifs <;> ring
    · rw [show ((0 : ℤ) : ℝ) / g = 0 by simp, sp_Hs_zero]; ring
  obtain ⟨hV, hVle⟩ := sp_tail hC0
  have hsUK : Summable (fun s => u s * K) := hU.summable.mul_right K
  have hsT : Summable (fun s : ℤ => if s = 0 then 0 else w * Hs aNB (s / g) ^ 2 / g * fejK T (s * β)) := by
    refine Summable.of_nonneg_of_le (fun s => ?_) hpt (hsUK.add hV.summable)
    split_ifs
    · exact le_refl 0
    · have := sp_Hs_nonneg ha.le ((s : ℝ) / g); have := hfej0 (s * β); positivity
  have hle := hsT.tsum_le_tsum hpt (hsUK.add hV.summable)
  rw [hsUK.tsum_add hV.summable, tsum_mul_right, hU.tsum_eq, hV.tsum_eq] at hle
  have e : 2 * C / (3 * 64 ^ 3) = w * (2 * g ^ 3 / (3 * π ^ 4 * aNB ^ 2 * 64 ^ 3)) := by
    rw [hC]; field_simp
  rw [hK] at hle
  nlinarith [hVle, e]

end F12S.R8
