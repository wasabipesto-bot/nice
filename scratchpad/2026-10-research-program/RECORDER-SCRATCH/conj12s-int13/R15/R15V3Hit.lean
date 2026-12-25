import R12V3Hit
import R15Defs
import R15V3Lem

/-!
# Round 15, leg V3 (`R15V3Hit`): TD §7.1, "Hitting the interval"

Leg module, proved (builder 2). The statement is the frozen one of `F12S/DESIGN-ROUND15.md` Part 3, unchanged.
Model modules: `R12V3Lem`, `R12V3Hit`; the adapted lemmas are in the helper module `R15V3Lem` (added import):
`l = 8`, `R = 512`, `α = h|e|/q`, `κ = 0`, the width `.084`, `m = 768·T = q·n`, `n = 3qρT`, `q²ρ = 256`,
`J` the first index of the walk `k = k₀ + 2λR + jλR` reaching the target, increments below `8R·y ≤ m/500`.
The proof holds for every certificate that `ArcOK41` accepts (only its three fields are used).
Written proof: `contrib/lumen/three-dyadic/PROOF.md` (TD). Part of a Lean check of the assembly of a written
proof from named hypotheses, not a Lean proof of conjecture 12.
-/

namespace F12S.R15

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12 F12S.R13 F12S.R14

set_option maxHeartbeats 4000000 in
/-- V3 `arc_hit41` (TD §7.1, "Hitting the interval"): a certificate on a side excludes an end of length `E`
of `x = αm + e` on that side (a tested cube label equals a tested square label). Round 12's `arc_hit` -/
theorem arc_hit41 {i x q h : ℕ} {e side κ16 : ℤ} {k₀ : ℕ} {a₀ c₀ mv : Bool} (hi58 : 58 ≤ i)
    (hsh : Shape41 q h e)
    (hx : (q : ℤ) * (x : ℤ) = (h : ℤ) * |e| * ((3 * 2 ^ i : ℕ) : ℤ) + (q : ℤ) * e)
    (hx1 : 1 ≤ x) (hxm : x < 3 * 2 ^ i) (hok : ArcOK41 (3 * 2 ^ i) q h e side κ16 k₀ a₀ c₀ mv)
    (hend : (side = 1 ∧ KGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i))) ∨
      (side = -1 ∧ JGe (3 * 2 ^ i + 1) x (E41 (3 * 2 ^ i)))) :
    False := by
  obtain ⟨hκ, hk0, hdvd, hlen⟩ := v341_cert hok
  /- the shape -/
  obtain ⟨hqe, hh3, -, -, -⟩ := hsh
  have hE : e = 1 ∨ e = -1 ∨ e = 2 ∨ e = -2 := by
    rcases hqe with ⟨h1, -⟩ | ⟨h1, -⟩ <;> omega
  have hqs : q = 1 ∨ q = 4 ∨ q = 8 ∨ q = 16 := by
    rcases hqe with ⟨-, h1⟩ | ⟨-, h1⟩ <;> omega
  have hq8 : (q : ℤ) ∣ 8 * |e| := by
    rcases hqe with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · have : |e| = 1 := by rcases h1 with rfl | rfl <;> norm_num
      rw [this, h2]; norm_num
    · have : |e| = 2 := by rcases h1 with rfl | rfl <;> norm_num
      rw [this]; rcases h2 with rfl | rfl | rfl <;> norm_num
  obtain ⟨ρ4, hQ⟩ : ∃ ρ4 : ℕ, v341_Q (q : ℤ) (ρ4 : ℤ) := by
    unfold v341_Q
    rcases hqs with rfl | rfl | rfl | rfl
    · exact ⟨256, by norm_num⟩
    · exact ⟨16, by norm_num⟩
    · exact ⟨4, by norm_num⟩
    · exact ⟨1, by norm_num⟩
  have hq2 : q * q * ρ4 = 256 ∧ 1 ≤ ρ4 := by
    unfold v341_Q at hQ
    rcases hQ with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ <;>
      (constructor <;> zify <;> simp only [h1, h2] <;> norm_num)
  have hqpos : 0 < q := by omega
  have hE1 : |e| = 1 ∨ |e| = 2 := by rcases hE with rfl | rfl | rfl | rfl <;> norm_num
  /- `m = 768·T = q·n`, `n = 3qρT` -/
  set T : ℕ := 2 ^ (i - 8) with hTdef
  have hT : 3 * 2 ^ i = 768 * T := by
    have : 2 ^ i = 2 ^ 8 * 2 ^ (i - 8) := by rw [← pow_add]; congr 1; omega
    rw [this, hTdef]; ring
  have hTpos : 0 < T := by positivity
  have hT50 : 2 ^ 50 ≤ T := by
    rw [hTdef]; exact Nat.pow_le_pow_right (by norm_num) (by omega)
  have hT2 : 2 ≤ T := le_trans (by norm_num) hT50
  have h32T : (32 : ℤ) ∣ (T : ℤ) := by
    have : (32 : ℕ) ∣ T := by
      rw [hTdef, show (32 : ℕ) = 2 ^ 5 by norm_num]; exact Nat.pow_dvd_pow 2 (by omega)
    exact_mod_cast this
  set n : ℕ := 3 * q * ρ4 * T with hn
  have hmn : 3 * 2 ^ i = q * n := by
    rw [hT, hn]
    calc 768 * T = 3 * (q * q * ρ4) * T := by rw [hq2.1]
      _ = q * (3 * q * ρ4 * T) := by ring
  have hn5 : 5 ≤ n := by
    rw [hn]
    calc 5 ≤ 3 * 1 * 1 * 2 := by norm_num
      _ ≤ 3 * q * ρ4 * T := by gcongr <;> omega
  set m : ℕ := 3 * 2 ^ i with hm
  have hmT : (m : ℤ) = 768 * T := by rw [hT]; push_cast; ring
  have hmQ : (m : ℚ) = 768 * T := by exact_mod_cast hmT
  have hmpos : 0 < m := by omega
  have hmbig : (3 * 2 ^ 58 : ℚ) ≤ m := by
    rw [hmQ]
    have : ((2 ^ 50 : ℕ) : ℚ) ≤ T := by exact_mod_cast hT50
    push_cast at this
    linarith
  /- `x = h|e|n + e` -/
  have hxe : (x : ℤ) = (h : ℤ) * |e| * n + e := by
    have hm3 : ((m : ℕ) : ℤ) = q * n := by rw [hmn]; push_cast; ring
    rw [hm3] at hx
    have h3 : ((q : ℤ)) * ((x : ℤ) - ((h : ℤ) * |e| * n + e)) = 0 := by linear_combination hx
    have h3' : ((q : ℤ)) ≠ 0 := by positivity
    have := (mul_eq_zero.mp h3).resolve_left h3'
    linarith
  /- the square data -/
  set Y : ℤ := (h : ℤ) * |e| * ((h : ℤ) * |e| * n + 2 * e) with hYdef
  obtain ⟨hB, hr0, hxs, hs0, hs1⟩ := v341_square_data (m := m) (h := h) hmn hqpos hn5 hE hxe
  set B : ℤ := Y / q with hBdef
  set yt : ℤ := Y % q with hyt
  set s : ℤ := n * yt + e ^ 2 with hsdef
  have hyt0 : 0 ≤ yt := Int.emod_nonneg _ (by positivity)
  have hyt1 : yt < q := Int.emod_lt_of_pos _ (by positivity)
  /- the side and the window -/
  have hl : side = 1 ∨ side = -1 := by rcases hend with ⟨h1, -⟩ | ⟨h1, -⟩ <;> simp [h1]
  set E := E41 m with hEdef
  have hE1000 := v341_E m
  have hm2 : 2 ≤ m := by omega
  have hE8 : 8 ≤ E := by omega
  obtain ⟨A, lok, hik, hW, hA, hr1, hr2⟩ : ∃ A lok hik : ℤ, Window m x E side A lok hik ∧ A = 2 - side ∧
      (side = 1 → lok = 2 ∧ hik = E - 5) ∧ (side = -1 → lok = -E ∧ hik = -1) := by
    rcases hend with ⟨rfl, hK⟩ | ⟨rfl, hJ⟩
    · exact ⟨1, 2, E - 5, Lumen.Address.high hm2 hx1 hxm hE8 hK, by norm_num, fun _ => ⟨rfl, rfl⟩,
        fun h => by norm_num at h⟩
    · exact ⟨3, -E, -1, Lumen.Address.low hm2 hx1 hxm hJ, by norm_num, fun h => by norm_num at h,
        fun _ => ⟨rfl, rfl⟩⟩
  /- the certificate's bounds -/
  set lo := v341_lo m q h e side κ16 k₀ a₀ c₀ mv with hlodef
  set hi := v341_hi m q h e side κ16 k₀ a₀ c₀ mv with hhidef
  set r0 : ℚ := Int.fract (v341_b0 m q h e) with hr0def
  set z : ℚ := v341_z m q h e κ16 k₀ with hzdef
  set st : ℚ := v341_start m q h e side κ16 k₀ a₀ c₀ with hstdef
  set mvq : ℚ := if mv then 1 else 0 with hmvq
  have hlo1 : 0 ≤ lo := le_trans (le_max_left _ _) (le_max_left _ _)
  have hlo2 : (if a₀ then v341_cut m q h e side else 0) ≤ lo :=
    le_trans (le_max_right _ _) (le_max_left _ _)
  have hlo3 : (if c₀ then 1 - Int.fract z else 0) ≤ lo :=
    le_trans (le_max_left _ _) (le_max_right _ _)
  have hlo4 : st - mvq ≤ lo := le_trans (le_max_right _ _) (le_max_right _ _)
  have hhi1 : hi ≤ 1 := le_trans (min_le_left _ _) (min_le_left _ _)
  have hhi2 : hi ≤ (if a₀ then 1 else v341_cut m q h e side) := le_trans (min_le_left _ _) (min_le_right _ _)
  have hhi3 : hi ≤ (if c₀ then 1 else 1 - Int.fract z) := le_trans (min_le_right _ _) (min_le_left _ _)
  have hhi4 : hi ≤ st + 84 / 1000 * ((e ^ 2 : ℤ) : ℚ) - mvq :=
    le_trans (min_le_right _ _) (min_le_right _ _)
  set mid : ℚ := (lo + hi) / 2 with hmid
  /- the cube phase -/
  set α : ℚ := v341_al q h e with hαdef
  set c : ℤ := (h : ℤ) * |e| * (3 * (q : ℤ) * ρ4 * T) with hcdef
  have hnz : ((n : ℕ) : ℤ) = 3 * (q : ℤ) * ρ4 * T := by rw [hn]; push_cast; ring
  have hxc : (x : ℤ) = c + e := by rw [hxe, hnz]
  have hα : α * m = c := by
    have hnpos : 0 < n := by omega
    rw [hαdef, v341_al_eq hqpos hnpos, hcdef]
    have hnQ : (n : ℚ) = 3 * q * ρ4 * T := by exact_mod_cast hnz
    have hmn' : ((q * n : ℕ) : ℚ) = m := by exact_mod_cast hmn.symm
    rw [hmn']
    have hm0 : (m : ℚ) ≠ 0 := by positivity
    field_simp
    push_cast
    rw [hnQ]
  have hα0 : 0 ≤ α := by rw [hαdef, v341_al]; positivity
  have hα1 : α ≤ 1 := by
    rw [hαdef, v341_al, div_le_one (by positivity)]
    exact_mod_cast hh3
  set E1 : ℤ := |e| with hE1def
  set σ : ℤ := if 0 < e then 1 else -1 with hσdef
  have heσ : e = σ * E1 := by
    rcases hE with rfl | rfl | rfl | rfl <;> norm_num [hσdef, hE1def]
  have hσ : σ = 1 ∨ σ = -1 := by rw [hσdef]; split_ifs <;> simp
  have hσ2 : σ * σ = 1 := by rcases hσ with h | h <;> rw [h] <;> norm_num
  set C0 : ℤ := (k₀ : ℤ) * ((k₀ : ℤ) - 1) / 2 with hC0def
  have hC0 : 2 * C0 = (k₀ : ℤ) * ((k₀ : ℤ) - 1) := by
    obtain ⟨u, hu⟩ := Int.even_mul_pred_self (k₀ : ℤ)
    rw [hC0def, hu]; omega
  set D0 : ℤ := v341_D q ρ4 T h E1 e C0 k₀ (2 * side) with hD0
  set Dj : ℕ → ℤ := fun j => v341_D q ρ4 T h E1 e C0 k₀ (2 * side + side * j) with hDj
  set Ψ : ℕ → ℤ := fun j => v341_Psi q ρ4 h E1 e side k₀ j with hΨ
  have hstep : ∀ j : ℕ, ∃ t1 : ℤ, Dj j - D0 - Ψ j = m * t1 := by
    intro j
    obtain ⟨t1, ht1⟩ := v341_D_step (h := h) (E1 := E1) (e := e) (C0 := C0) (k₀ := k₀) (T := T)
      hQ hl (j : ℤ)
    exact ⟨t1, by rw [hmT]; exact ht1⟩
  set H : ℤ := h * E1 * (6 * q * ρ4) with hHdef
  have hH0 : 0 ≤ H := by positivity
  have hH1 : H ≤ 1536 := by
    have h1 : (h : ℤ) * E1 ≤ q := hh3
    have h2 : ((q : ℤ) * q * ρ4) = 256 := by exact_mod_cast hq2.1
    have h3 : (0 : ℤ) ≤ 6 * q * ρ4 := by positivity
    calc H = (h * E1) * (6 * q * ρ4) := by rw [hHdef]
      _ ≤ (q) * (6 * q * ρ4) := mul_le_mul_of_nonneg_right h1 h3
      _ = 6 * (q * q * ρ4) := by ring
      _ = 1536 := by rw [h2]; norm_num
  have hΨform : ∀ j : ℕ, Ψ j = (σ * E1) ^ 3 * (side * 512 * j * (k₀ + 2 * side * 512) +
      256 * j * (512 * j - side)) + side * j * (σ * E1) ^ 2 * H := by
    intro j
    simp only [hΨ, v341_Psi, hHdef]
    rw [← heσ]
    ring
  have hwb : ∀ j : ℕ, 256 * 512 * (j : ℤ) ^ 2 ≤ σ * Ψ j ∧
      σ * (Ψ (j + 1) - Ψ j) ≤ 8 * 512 ^ 2 * ((j : ℤ) + 4) := by
    intro j
    have := v341_walk_bounds (E1 := E1) (σ := σ) (lam := side) (k₀ := k₀) (H := H) (j := j)
      (by rw [hE1def]; exact hE1) hσ hl (by positivity) (by exact_mod_cast hk0) hH0 hH1 (by positivity)
    simp only at this
    rw [hΨform j, hΨform (j + 1)]
    push_cast
    exact this
  /- the target and the first index `J` of the walk reaching it -/
  have hmQpos : (0 : ℚ) < m := by positivity
  set D₀ : ℤ := ⌊z⌋ + D0 with hD₀
  set ξ : ℚ := (σ : ℚ) * ((m : ℚ) * mid - D₀) / m with hξ
  set τ : ℚ := (m : ℚ) * Int.fract ξ with hτ
  have hτ0 : 0 ≤ τ := mul_nonneg hmQpos.le (Int.fract_nonneg _)
  have hτ1 : τ < m := by
    rw [hτ]; exact mul_lt_of_lt_one_right hmQpos (Int.fract_lt_one ξ)
  have hτe : τ = (σ : ℚ) * ((m : ℚ) * mid - D₀) - m * ⌊ξ⌋ := by
    have h1 := Int.fract_add_floor ξ
    have hξm : (m : ℚ) * ξ = σ * ((m : ℚ) * mid - D₀) := by rw [hξ]; field_simp
    rw [hτ]
    linear_combination (m : ℚ) * h1 + hξm
  set f : ℕ → ℚ := fun j => ((σ * Ψ j : ℤ) : ℚ) with hf
  have hlow : ∀ j : ℕ, (256 * 512 : ℚ) * (j : ℚ) ^ 2 ≤ f j := by
    intro j
    have := (hwb j).1
    simp only [hf]
    exact_mod_cast this
  obtain ⟨J, hJ1, hJ2⟩ := v3_ivt f (256 * 512) (by norm_num) hlow τ
  set y : ℚ := 512 * ((J : ℚ) + 3) with hy
  have hy0 : 0 ≤ y := by positivity
  have hy2 : y ^ 2 ≤ 4 * m + 32 * 512 ^ 2 := by
    rcases hJ2 with h0 | hlt
    · rw [hy, h0]; push_cast; linarith
    · have hL := hlow (J - 1)
      have hu : (J : ℚ) ≤ ((J - 1 : ℕ) : ℚ) + 1 := by exact_mod_cast (show J ≤ (J - 1) + 1 by omega)
      have hu0 : (0 : ℚ) ≤ ((J - 1 : ℕ) : ℚ) := by positivity
      have h1 : y ≤ 512 * (((J - 1 : ℕ) : ℚ) + 4) := by rw [hy]; linarith
      have h2 : y ^ 2 ≤ (512 * (((J - 1 : ℕ) : ℚ) + 4)) ^ 2 := by
        exact pow_le_pow_left₀ hy0 h1 2
      have h3 := v341_sq4 ((J - 1 : ℕ) : ℚ)
      have h4 : (256 * 512 : ℚ) * ((J - 1 : ℕ) : ℚ) ^ 2 < m := by linarith
      linarith
  have hyb := v341_jbound hmbig hy0 hy2
  set e' : ℚ := f J - τ with he'
  have he'0 : 0 ≤ e' := by rw [he']; linarith
  have he'1 : e' ≤ m / 500 := by
    by_cases hJ0 : J = 0
    · have : f J = 0 := by simp [hf, hΨ, v341_Psi, hJ0]
      rw [he', this]; linarith
    · have hlt : f (J - 1) < τ := by
        rcases hJ2 with h0 | h0
        · exact absurd h0 hJ0
        · exact h0
      have hst := (hwb (J - 1)).2
      have hJJ : J - 1 + 1 = J := by omega
      rw [hJJ] at hst
      have hJc : ((J - 1 : ℕ) : ℤ) = (J : ℤ) - 1 := by omega
      rw [hJc] at hst
      have hstQ : (f J - f (J - 1)) ≤ 8 * 512 ^ 2 * ((J : ℚ) + 3) := by
        simp only [hf]
        push_cast at hst ⊢
        have : (σ : ℚ) * Ψ J - σ * Ψ (J - 1) = σ * (Ψ J - Ψ (J - 1)) := by ring
        rw [this]
        have hst' : ((σ * (Ψ J - Ψ (J - 1)) : ℤ) : ℚ) ≤ ((8 * 512 ^ 2 * ((J : ℤ) - 1 + 4) : ℤ) : ℚ) := by
          exact_mod_cast hst
        push_cast at hst'
        linarith
      rw [he']
      have : 8 * 512 ^ 2 * ((J : ℚ) + 3) = 8 * 512 * y := by rw [hy]; ring
      linarith
  /- the cube coordinate `w = A(k_J) mod m` near `m·mid` -/
  obtain ⟨t1, ht1⟩ := hstep J
  set Fl : ℤ := ⌊ξ⌋ with hFl
  set Kint : ℤ := t1 - σ * Fl with hKint
  set X : ℤ := ⌊z⌋ + Dj J with hX
  set w : ℤ := X - Kint * m with hw
  have hwQ : (w : ℚ) = m * mid + σ * e' := by
    have hfJ : f J = (σ : ℚ) * Ψ J := by simp only [hf]; push_cast; ring
    have hσ2Q : (σ : ℚ) * σ = 1 := by exact_mod_cast hσ2
    have ht1Q : (Dj J : ℚ) - D0 - Ψ J = m * t1 := by exact_mod_cast ht1
    rw [hw, hX, hKint]
    push_cast
    rw [hD₀] at hτe
    push_cast at hτe
    linear_combination ht1Q + (-(σ : ℚ)) * he' + (-(σ : ℚ)) * hfJ + (σ : ℚ) * hτe -
      (((⌊z⌋ : ℤ) : ℚ) + D0 + Ψ J - m * mid) * hσ2Q
  have hσe : |(σ : ℚ) * e'| ≤ m / 500 := by
    rcases hσ with h1 | h1 <;> rw [h1] <;> push_cast <;> rw [abs_le] <;> constructor <;> linarith
  have hml : 1 / 200 < mid - lo := by rw [hmid]; linarith
  have hmh : 1 / 200 < hi - mid := by rw [hmid]; linarith
  have hwlo : (m : ℚ) * (lo + 3 / 1000) < w := by
    rw [abs_le] at hσe
    have := mul_pos hmQpos (show (0 : ℚ) < mid - lo - 1 / 200 by linarith)
    rw [hwQ]; linarith
  have hwhi : (w : ℚ) < m * (hi - 3 / 1000) := by
    rw [abs_le] at hσe
    have := mul_pos hmQpos (show (0 : ℚ) < hi - mid - 1 / 200 by linarith)
    rw [hwQ]; linarith
  /- the phase at `k_J` -/
  obtain ⟨kJ, hkJ⟩ : ∃ kJ : ℤ, kJ = (k₀ : ℤ) + 512 * (2 * side + side * (J : ℤ)) := ⟨_, rfl⟩
  set εJ : ℚ := ((e : ℚ) ^ 3 * ((kJ : ℚ) - (κ16 : ℚ) * m / 16) + 3 * α * ((e ^ 2 : ℤ) : ℚ)) / m +
    (e : ℚ) ^ 3 / (m : ℚ) ^ 2 with hεJ
  have hph : v3_ph m x kJ = z + (Dj J : ℚ) + εJ := by
    have h1 := v3_split hmpos (α := α) (c := c) (x := (x : ℤ)) (e := e) (k := kJ) (k₀ := (k₀ : ℤ))
      (κ16 := κ16) hxc hα
    have hD := v341_D_eq (m := m) (q := q) (ρ := ρ4) (T := T) (h := h) (E1 := E1) (e := e) (C0 := C0)
      (k₀ := k₀) (w := 2 * side + side * (J : ℤ)) hmT (by exact_mod_cast hTpos) hC0
    simp only at hD
    rw [← hcdef, ← hxc, ← hkJ] at hD
    have hz : (e : ℚ) ^ 3 * (((k₀ : ℤ) : ℚ) * (((k₀ : ℤ) : ℚ) - 1) / 2) +
        (α ^ 3 * (m : ℚ) ^ 2 + 3 * α ^ 2 * (e : ℚ) * (m : ℚ) + 3 * α * ((e ^ 2 : ℤ) : ℚ)) * ((k₀ : ℤ) : ℚ) +
        α ^ 3 * (m : ℚ) + 3 * α ^ 2 * (e : ℚ) + (e : ℚ) ^ 3 * (κ16 : ℚ) / 16 = z := by
      rw [hzdef, v341_z, ← hαdef]; push_cast; ring
    have hDJ : (Dj J : ℚ) = (v341_D q ρ4 T h E1 e C0 k₀ (2 * side + side * (J : ℤ)) : ℚ) := by
      simp only [hDj]
    rw [hDJ, hεJ]
    linear_combination h1 + hD + hz
  /- `|ε(k_J)| < 10⁻⁴` -/
  have hu : |(kJ : ℚ) - (κ16 : ℚ) * m / 16| ≤ y := by
    have : (kJ : ℚ) - (κ16 : ℚ) * m / 16 = k₀ + 512 * side * ((J : ℚ) + 2) := by
      rw [hkJ, hκ]; push_cast; ring
    rw [this, hy]
    exact v341_u_bound hl hk0
  have he3 : |(e : ℚ) ^ 3| ≤ 8 := by
    rcases hE with h1 | h1 | h1 | h1 <;> rw [h1] <;> norm_num
  have he2 : (0 : ℚ) ≤ ((e ^ 2 : ℤ) : ℚ) ∧ ((e ^ 2 : ℤ) : ℚ) ≤ 4 := by
    rcases hE with h1 | h1 | h1 | h1 <;> rw [h1] <;> norm_num
  have hεb : |εJ| ≤ 1 / 10000 := by
    rw [hεJ]; exact v341_eps_bound hmbig hyb hy0 he3 hu hα0 hα1 he2.1 he2.2
  /- the cube label at `k_J` -/
  set θ : ℚ := Int.fract z + εJ with hθ
  have hXw : X = Kint * m + w := by rw [hw]; ring
  have hm6 : (1000000 : ℚ) ≤ m := by linarith only [hmbig]
  have hcube := v3_cube_carry (c₀ := c₀) (θ := θ) hm6 hθ (Int.fract_nonneg z) (Int.fract_lt_one z) hεb hlo1
    hhi1 hwlo hwhi hlo3 hhi3
  have hdig : digit m (phase m x kJ / m) = w + (if c₀ then 1 else 0) := by
    refine v3_cube_hit hmpos (X := X) (Kint := Kint) (θ := θ) ?_ hXw hcube.1 hcube.2.1 hcube.2.2.1
      hcube.2.2.2
    rw [v3_phase_eq, hph]
    congr 1
    rw [hX, hθ]; push_cast
    have := Int.floor_add_fract z
    linarith only [this]
  /- the square side: the class of the target -/
  have hg2 : e ^ 2 = 1 ∨ e ^ 2 = 4 := by rcases hE with h1 | h1 | h1 | h1 <;> rw [h1] <;> norm_num
  obtain ⟨d', hd'⟩ := hdvd
  have hp0 : v341_p0 m q h e side κ16 k₀ a₀ c₀ = d' % 8 := by
    have he20 : e ^ 2 ≠ 0 := by rcases hg2 with h1 | h1 <;> rw [h1] <;> norm_num
    unfold v341_p0; rw [hd', Int.mul_ediv_cancel_left _ he20]
  obtain ⟨p₁, hp1⟩ : ∃ p₁ : ℤ, p₁ = 2 + (d' % 8 - 2) % 8 := ⟨_, rfl⟩
  have hp1a : 2 ≤ p₁ ∧ p₁ ≤ 9 := by omega
  have hp1b : (8 : ℤ) ∣ d' - p₁ := by omega
  have hp1c : (8 : ℤ) ∣ p₁ - d' % 8 := by omega
  obtain ⟨a₁, ha1⟩ : ∃ a₁ : ℤ, a₁ = p₁ - side := ⟨_, rfl⟩
  /- `8·r₀ = Ω` and `8·s ≡ 8·g (mod m)` -/
  obtain ⟨Ω, hΩ⟩ : (q : ℤ) ∣ 8 * yt := by
    obtain ⟨u, hu⟩ := hq8
    have h1 : (q : ℤ) ∣ 8 * Y := ⟨u * (h * (h * E1 * n + 2 * e)), by
      rw [hYdef]; linear_combination ((h : ℤ) * (h * E1 * n + 2 * e)) * hu⟩
    have h2 : 8 * yt = 8 * Y - q * (8 * B) := by
      rw [hyt, hBdef, Int.emod_def]; ring
    rw [h2]
    exact dvd_sub h1 (dvd_mul_right _ _)
  have hqQ : (q : ℚ) ≠ 0 := by exact_mod_cast hqpos.ne'
  have h8r0 : 8 * r0 = Ω := by
    rw [hr0]
    have : (8 * yt : ℚ) = q * Ω := by exact_mod_cast hΩ
    field_simp
    linear_combination this
  have hmn3 : (m : ℤ) = q * n := by exact_mod_cast hmn
  have hsg : (m : ℤ) ∣ 8 * (s - e ^ 2) := ⟨Ω, by rw [hsdef, hmn3]; linear_combination (n : ℤ) * hΩ⟩
  /- `start = r₀·a₁ + λα² − I₁` -/
  obtain ⟨I₁, hI1⟩ : ∃ I₁ : ℤ, I₁ = ⌊r0 * a₁ + side * α ^ 2⌋ := ⟨_, rfl⟩
  have hst : st = r0 * a₁ + side * α ^ 2 - I₁ := by
    have h1 : st = Int.fract (r0 * (((d' % 8 : ℤ) : ℚ) - side) + side * α ^ 2) := by
      rw [hstdef, v341_start, ← hr0def, ← hαdef, hp0]
    obtain ⟨k48, hk48⟩ := hp1c
    have hk48Q : (p₁ : ℚ) - ((d' % 8 : ℤ) : ℚ) = 8 * k48 := by exact_mod_cast hk48
    have h2 : r0 * a₁ + side * α ^ 2 = (r0 * (((d' % 8 : ℤ) : ℚ) - side) + side * α ^ 2) +
        ((Ω * k48 : ℤ) : ℚ) := by
      rw [ha1]; push_cast
      linear_combination r0 * hk48Q + (k48 : ℚ) * h8r0
    rw [h1, hI1, h2, Int.floor_add_intCast]
    push_cast
    unfold Int.fract
    ring
  /- `S₁ = m(r₀a₁ + λα²) + ζ` -/
  have hsQ : (s : ℚ) = m * r0 + ((e ^ 2 : ℤ) : ℚ) := by
    have hmQ3 : (m : ℚ) = q * n := by exact_mod_cast hmn3
    rw [hsdef, hr0, hmQ3]
    push_cast
    field_simp
  have hBQ : (B : ℚ) = α ^ 2 * m + 2 * α * e - r0 := by
    have h1 := Int.floor_add_fract (v341_b0 m q h e)
    rw [hB, ← hr0def] at h1
    have h2 : v341_b0 m q h e = α ^ 2 * m + 2 * α * e := by rw [v341_b0, ← hαdef]
    linarith only [h1, h2]
  set Nt : ℤ := w + (if c₀ then 1 else 0) - (if a₀ then 1 else 0) with hNt
  set mvb : ℤ := if mv then 1 else 0 with hmvb
  have hmvbQ : (mvb : ℚ) = mvq := by rw [hmvb, hmvq]; split_ifs <;> norm_num
  set β : ℤ := Nt - (s * a₁ + side * B - (if side < 0 then 1 else 0)) + m * (I₁ + mvb) with hβdef
  set ζ : ℚ := ((e ^ 2 : ℤ) : ℚ) * a₁ + side * (2 * α * e - r0) -
    ((if side < 0 then 1 else 0 : ℤ) : ℚ) with hζ
  have hβQ : (β : ℚ) = Nt - m * st - ζ + m * mvq := by
    rw [hβdef, hζ, hst, ← hmvbQ]; push_cast; rw [hsQ, hBQ]; push_cast; ring
  /- the bounds -/
  have hNtw : |(Nt : ℚ) - w| ≤ 1 := by
    rw [hNt]; push_cast; split_ifs <;> norm_num
  have hr0lo : 0 ≤ r0 := by rw [hr0def]; exact Int.fract_nonneg _
  have hr0hi : r0 < 1 := by rw [hr0def]; exact Int.fract_lt_one _
  have hlQ : (side : ℚ) = 1 ∨ (side : ℚ) = -1 := by rcases hl with h1 | h1 <;> rw [h1] <;> norm_num
  have heQ : |(e : ℚ)| ≤ 2 := by rcases hE with h1 | h1 | h1 | h1 <;> rw [h1] <;> norm_num
  have hι : (0 : ℚ) ≤ ((if side < 0 then 1 else 0 : ℤ) : ℚ) ∧ ((if side < 0 then 1 else 0 : ℤ) : ℚ) ≤ 1 := by
    split_ifs <;> norm_num
  have ha1Q : (1 : ℚ) ≤ a₁ ∧ (a₁ : ℚ) ≤ 51 := by
    have : 1 ≤ a₁ ∧ a₁ ≤ 51 := by rcases hl with h1 | h1 <;> omega
    exact ⟨by exact_mod_cast this.1, by exact_mod_cast this.2⟩
  have hζb := v3_zeta he2.1 he2.2 ha1Q.1 ha1Q.2 hα0 hα1 heQ hr0lo hr0hi hι.1 hι.2 hlQ
  have hβb := v341_beta_bounds hm6 hNtw hwlo hwhi hlo4 hhi4 hζb.1 hζb.2
  rw [← hβQ] at hβb
  have hβ0 : 0 ≤ β := by exact_mod_cast hβb.1
  /- the class: `8·g ∣ β` -/
  have hdivβ : 8 * e ^ 2 ∣ β := by
    have hoff : v341_off m q h e side = side * (B - e ^ 2) - (if side < 0 then 1 else 0) := by
      unfold v341_off; rw [hB]
    have hdl : v341_dl m q h e side κ16 k₀ a₀ c₀ = ⌊z⌋ + (if c₀ then 1 else 0) -
        (side * (B - e ^ 2) - (if side < 0 then 1 else 0)) - (if a₀ then 1 else 0) := by
      unfold v341_dl; rw [hoff]
    have hd'' := hd'
    rw [hdl] at hd''
    have hβeq : β = e ^ 2 * (d' - p₁) + Dj J - n * yt * a₁ + m * (I₁ + mvb - Kint) := by
      rw [hβdef, hNt, hw, hX, hsdef]
      linear_combination hd'' - e ^ 2 * ha1
    have h32n : (32 : ℤ) ∣ n := by rw [hnz]; exact h32T.mul_left _
    have h8g : 8 * e ^ 2 ∣ (32 : ℤ) := by rcases hg2 with h1 | h1 <;> rw [h1] <;> norm_num
    have hD32 : (32 : ℤ) ∣ Dj J := v341_D_dvd hQ h32T
    have hm32 : (32 : ℤ) ∣ m := ⟨24 * T, by rw [hmT]; ring⟩
    obtain ⟨k, hk⟩ := hp1b
    rw [hβeq]
    exact dvd_add (dvd_sub (dvd_add ⟨k, by rw [hk]; ring⟩ (h8g.trans hD32))
      (((h8g.trans h32n).mul_right yt).mul_right a₁)) ((h8g.trans hm32).mul_right _)
  /- the square carry and the lift into the window -/
  have hcut : v341_cut m q h e side = if side < 0 then r0 else 1 - r0 := rfl
  rw [hcut] at hlo2 hhi2
  have hcar := v3_sq_carry (Nt := Nt) (a₀ := a₀) hm6 hsQ hr0lo hr0hi he2.1 he2.2 hl hNtw hlo1 hhi1 hwlo hwhi
    hlo2 hhi2
  have hNt0 : 0 ≤ Nt := by
    have : (0 : ℚ) ≤ Nt := by
      have := abs_le.mp hNtw
      have : (0 : ℚ) ≤ m * lo := mul_nonneg hmQpos.le hlo1
      linarith only [this, hwlo, abs_le.mp hNtw, hm6]
    exact_mod_cast this
  have hNt1 : Nt < m := by
    have : (Nt : ℚ) < m := by
      have : m * hi ≤ (m : ℚ) := by nlinarith only [hhi1, hmQpos]
      linarith only [this, hwhi, abs_le.mp hNtw, hm6]
    exact_mod_cast this
  have hA1 : A ≤ a₁ ∧ a₁ ≤ A + 9 := by rw [hA]; omega
  obtain ⟨a, ha, ha', hsqa⟩ := v341_lift hmpos hE1000.1 hmbig (B := B) (s := s) (side := side) (A := A)
    (g := e ^ 2) (Nt := Nt) (a₁ := a₁) (β := β) (K₁ := I₁ + mvb) hxs (by omega) hs1 hl hg2 hsg hNt0 hNt1
    hA1.1 hA1.2 hβdef hβ0 hβb.2 hdivβ hcar.1 hcar.2
  /- the cube position is in the window, and the two labels agree -/
  have hyz : 4000 * 512 * (512 * ((J : ℤ) + 3)) ≤ m := by
    have : (4000 * 512 * (512 * ((J : ℤ) + 3)) : ℚ) ≤ m := by rw [hy] at hyb; push_cast; linarith only [hyb]
    exact_mod_cast this
  have hkw := v341_k_window hkJ hl hk0 hyz hE1000.1
  have hk : lok ≤ kJ ∧ kJ ≤ hik := by
    rcases hl with h1 | h1
    · obtain ⟨h2, h3⟩ := hr1 h1; rw [h2, h3]; exact hkw.1 h1
    · obtain ⟨h2, h3⟩ := hr2 h1; rw [h2, h3]; exact hkw.2 h1
  apply hW.disjoint a kJ ha ha' hk.1 hk.2
  rw [hdig, hsqa, hNt]
  ring

end F12S.R15
