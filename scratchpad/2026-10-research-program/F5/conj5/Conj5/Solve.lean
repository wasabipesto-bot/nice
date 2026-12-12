import Conj5.Design

/-!
# Solving the count equations inside the chamber, and rounding
(BLUEPRINT-F5 §4.14, module `Solve`; PROOF Lemmas 7.5, 7.6, via F5-D6)

Abstract: `F` is any affine map `t ↦ α + Σ_j t_j β_j` that is `c₂`-close to the ideal map on the box.  The `p × p`
system is solved by a lower bound `‖𝔅τ‖₁ ≥ (3m/(2ι))|τ|_∞` and `LinearMap.injective_iff_surjective` (no Neumann
series); everything over `ℚ`.
-/

namespace Conj5

open Finset

/-- `B_*` (F5-D9: a sum over digits instead of a maximum, `j < p`) -/
noncomputable def Bstar (b P : ℕ) (β : ℕ → ℕ → ℚ) : ℚ :=
  (P / 2 : ℚ) * ∑ c ∈ range b, ∑ j ∈ range (b - 1), |β j c|

/-- an affine map `ℚ^ℕ → ℚ^ℕ` with linear part `β` -/
def IsAffine (b : ℕ) (F : (ℕ → ℚ) → ℕ → ℚ) (α : ℕ → ℚ) (β : ℕ → ℕ → ℚ) : Prop :=
  ∀ t c, F t c = α c + ∑ j ∈ range b, t j * β j c

/-! ### Auxiliary (leg SOLVE+MAIN, runner CM) -/

section SlvAux

lemma slv_rho_pos (b : ℕ) : 0 < rho b := by rw [des_rho]; have := des_eps0_pos b; positivity

/-- the slope of a map that is affine along the lines through `t⁰` and bounded on the box -/
lemma slv_line {b : ℕ} (hb : 1 ≤ b) {H : (ℕ → ℚ) → ℕ → ℚ}
    (hH : ∀ (v : ℕ → ℚ) (s : ℚ) c, H (fun j => t0 b j + s * v j) c - H (fun j => t0 b j) c
      = s * (H (fun j => t0 b j + v j) c - H (fun j => t0 b j) c)) {c₂ : ℚ}
    (hclose : ∀ t, InBox b (rho b) (fun j => t j) → ∑ c ∈ range b, |H t c| ≤ c₂)
    (v : ℕ → ℚ) (r : ℚ) (hv : ∀ j < b, |v j| ≤ r) :
    ∑ c ∈ range b, |H (fun j => t0 b j + v j) c - H (fun j => t0 b j) c| ≤ (2 * c₂ / rho b) * r := by
  have hρ := slv_rho_pos b
  set D := ∑ c ∈ range b, |H (fun j => t0 b j + v j) c - H (fun j => t0 b j) c| with hD
  -- for every `s` with `s·r ≤ ρ`, `s·D ≤ 2c₂`
  have key : ∀ s : ℚ, 0 < s → s * r ≤ rho b → s * D ≤ 2 * c₂ := by
    intro s hs hsr
    have hbox : ∀ σ : ℚ, |σ| = s → InBox b (rho b) (fun j => (fun i => t0 b i + σ * v i) j) := by
      intro σ hσ j
      simp only [add_sub_cancel_left, abs_mul, hσ]
      calc s * |v j| ≤ s * r := mul_le_mul_of_nonneg_left (hv j j.isLt) hs.le
        _ ≤ rho b := hsr
    have h0 : InBox b (rho b) (fun j => (fun i => t0 b i) j) := fun j => by
      simp only [sub_self, abs_zero]; exact hρ.le
    have e1 := hclose (fun i => t0 b i + s * v i) (hbox s (abs_of_pos hs))
    have e2 := hclose (fun i => t0 b i) h0
    calc s * D = ∑ c ∈ range b, |H (fun j => t0 b j + s * v j) c - H (fun j => t0 b j) c| := by
          rw [hD, mul_sum]; refine sum_congr rfl fun c _ => ?_
          rw [hH v s c, abs_mul, abs_of_pos hs]
      _ ≤ ∑ c ∈ range b, (|H (fun j => t0 b j + s * v j) c| + |H (fun j => t0 b j) c|) :=
          sum_le_sum fun c _ => abs_sub _ _
      _ ≤ 2 * c₂ := by rw [sum_add_distrib]; linarith
  have hD0 : 0 ≤ D := sum_nonneg fun c _ => abs_nonneg _
  have hc0 : 0 ≤ c₂ := by
    have := key (rho b / (|r| + 1)) (by positivity) (by
      rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
      nlinarith [le_abs_self r, abs_nonneg r])
    have : 0 ≤ rho b / (|r| + 1) * D := by positivity
    linarith
  rcases lt_or_ge 0 r with hr | hr
  · have := key (rho b / r) (by positivity) (by rw [div_mul_cancel₀ _ hr.ne'])
    rw [div_mul_eq_mul_div, div_le_iff₀ hr] at this
    rw [div_mul_eq_mul_div, le_div_iff₀ hρ]
    linarith
  · -- `r ≤ 0`: then `D = 0`
    have hD' : D ≤ 0 := by
      by_contra hpos
      rw [not_le] at hpos
      have := key ((2 * c₂ + 1) / D) (by positivity) (by
        have : (2 * c₂ + 1) / D * r ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) hr
        linarith)
      rw [div_mul_cancel₀ _ hpos.ne'] at this
      linarith
    have : (2 * c₂ / rho b) * r = (2 * c₂ / rho b) * r := rfl
    have hv0 : ∀ j < b, |v j| ≤ 0 := fun j hj => (hv j hj).trans hr
    have hr0 : 0 ≤ r ∨ b = 0 := by
      rcases Nat.eq_zero_or_pos b with h | h
      · exact Or.inr h
      · exact Or.inl ((abs_nonneg _).trans (hv 0 h))
    rcases hr0 with hr0 | hb0
    · have : r = 0 := le_antisymm hr hr0
      rw [this, mul_zero]; linarith
    · omega

lemma slv_sum_lin (t v : ℕ → ℚ) (s : ℚ) (K : ℕ → ℚ) (S : Finset ℕ) :
    ∑ l ∈ S, (t l + s * v l - (t (l - 1) + s * v (l - 1))) * K l
      = ∑ l ∈ S, (t l - t (l - 1)) * K l + s * ∑ l ∈ S, (v l - v (l - 1)) * K l := by
  rw [mul_sum, ← sum_add_distrib]; exact sum_congr rfl fun l _ => by ring

lemma slv_sum_lin1 (t v : ℕ → ℚ) (K : ℕ → ℚ) (S : Finset ℕ) :
    ∑ l ∈ S, (t l + v l - (t (l - 1) + v (l - 1))) * K l
      = ∑ l ∈ S, (t l - t (l - 1)) * K l + ∑ l ∈ S, (v l - v (l - 1)) * K l := by
  rw [← sum_add_distrib]; exact sum_congr rfl fun l _ => by ring

/-- the ideal square law is affine along lines -/
lemma slv_Sid_line {b : ℕ} (t v : ℕ → ℚ) (s : ℚ) (c : ℕ) :
    Sid b (fun j => t j + s * v j) c - Sid b t c = s * (Sid b (fun j => t j + v j) c - Sid b t c) := by
  simp only [Sid]
  split_ifs <;> (try simp only [slv_sum_lin, slv_sum_lin1]) <;> ring

lemma slv_Fid_line {b m : ℕ} (t v : ℕ → ℚ) (s : ℚ) (c : ℕ) :
    Fid b m (fun j => t j + s * v j) c - Fid b m t c = s * (Fid b m (fun j => t j + v j) c - Fid b m t c) := by
  unfold Fid
  have := slv_Sid_line (b := b) t v s c
  linear_combination 2 * (m : ℚ) * this

lemma slv_aff_line {b : ℕ} {F : (ℕ → ℚ) → ℕ → ℚ} {α : ℕ → ℚ} {β : ℕ → ℕ → ℚ} (hF : IsAffine b F α β)
    (t v : ℕ → ℚ) (c : ℕ) :
    F (fun j => t j + v j) c - F t c = ∑ j ∈ range b, v j * β j c := by
  rw [hF, hF, add_sub_add_left_eq_sub, ← sum_sub_distrib]
  exact sum_congr rfl fun j _ => by ring

end SlvAux

lemma slv_round (u : ℚ) (hu : 1 ≤ u) : ∃ n : ℕ, 1 ≤ n ∧ |(n : ℚ) - u| ≤ 1 / 2 := by
  have h1 := Int.floor_le (u + 1 / 2)
  have h2 := Int.lt_floor_add_one (u + 1 / 2)
  have h0 : (1 : ℤ) ≤ ⌊u + 1 / 2⌋ := Int.le_floor.2 (by push_cast; linarith)
  refine ⟨(⌊u + 1 / 2⌋).toNat, by omega, ?_⟩
  have : (((⌊u + 1 / 2⌋).toNat : ℕ) : ℚ) = ((⌊u + 1 / 2⌋ : ℤ) : ℚ) := by
    rw [show (((⌊u + 1 / 2⌋).toNat : ℕ) : ℚ) = ((((⌊u + 1 / 2⌋).toNat : ℕ) : ℤ) : ℚ) by push_cast; rfl,
      Int.toNat_of_nonneg (by omega)]
  rw [this, abs_le]; constructor <;> linarith

/-- an affine map: the coordinate sums of the slopes vanish when the coordinate sum of `F` is constant -/
lemma slv_beta_sum {b : ℕ} {F : (ℕ → ℚ) → ℕ → ℚ} {α : ℕ → ℚ} {β : ℕ → ℕ → ℚ} (hF : IsAffine b F α β)
    {K : ℚ} (hsum : ∀ t, ∑ c ∈ range b, F t c = K) {j : ℕ} (hj : j < b) : ∑ c ∈ range b, β j c = 0 := by
  have e : ∀ c, F (fun i => if i = j then 1 else 0) c = F (fun _ => 0) c + β j c := by
    intro c; rw [hF, hF]; simp [hj]
  have h1 := hsum (fun i => if i = j then 1 else 0)
  rw [sum_congr rfl (fun c _ => e c), sum_add_distrib, hsum] at h1
  linarith

/-- the slope of an affine map that is bounded on a box is bounded (PROOF Lemma 7.5, first lines) -/
theorem slope_of_box {b : ℕ} {F G : (ℕ → ℚ) → ℕ → ℚ} {α β α' β'} (hb : 20 ≤ b) (hF : IsAffine b F α β)
    (hG : IsAffine b G α' β') {c₂ : ℚ}
    (hclose : ∀ t, InBox b (rho b) (fun j => t j) → ∑ c ∈ range b, |F t c - G t c| ≤ c₂)
    (τ : ℕ → ℚ) (r : ℚ) (hτ : ∀ j < b, |τ j| ≤ r) :
    ∑ c ∈ range b, |∑ j ∈ range b, τ j * (β j c - β' j c)| ≤ (2 * c₂ / rho b) * r := by
  have hH : ∀ (v : ℕ → ℚ) (s : ℚ) c, (fun t c => F t c - G t c) (fun j => t0 b j + s * v j) c
      - (fun t c => F t c - G t c) (fun j => t0 b j) c
      = s * ((fun t c => F t c - G t c) (fun j => t0 b j + v j) c - (fun t c => F t c - G t c) (fun j => t0 b j) c) := by
    intro v s c
    have h1 := slv_aff_line hF (fun j => t0 b j) (fun j => s * v j) c
    have h2 := slv_aff_line hG (fun j => t0 b j) (fun j => s * v j) c
    have h3 := slv_aff_line hF (fun j => t0 b j) v c
    have h4 := slv_aff_line hG (fun j => t0 b j) v c
    rw [show F (fun j => t0 b j + s * v j) c - G (fun j => t0 b j + s * v j) c - (F (fun j => t0 b j) c
        - G (fun j => t0 b j) c) = (F (fun j => t0 b j + s * v j) c - F (fun j => t0 b j) c)
        - (G (fun j => t0 b j + s * v j) c - G (fun j => t0 b j) c) by ring, h1, h2,
      show F (fun j => t0 b j + v j) c - G (fun j => t0 b j + v j) c - (F (fun j => t0 b j) c
        - G (fun j => t0 b j) c) = (F (fun j => t0 b j + v j) c - F (fun j => t0 b j) c)
        - (G (fun j => t0 b j + v j) c - G (fun j => t0 b j) c) by ring, h3, h4, ← sum_sub_distrib,
      ← sum_sub_distrib, mul_sum]
    exact sum_congr rfl fun j _ => by ring
  have := slv_line (by omega) hH hclose τ r hτ
  refine le_of_eq_of_le ?_ this
  refine sum_congr rfl fun c _ => ?_
  congr 1
  have h3 := slv_aff_line hF (fun j => t0 b j) τ c
  have h4 := slv_aff_line hG (fun j => t0 b j) τ c
  rw [show F (fun j => t0 b j + τ j) c - G (fun j => t0 b j + τ j) c - (F (fun j => t0 b j) c
        - G (fun j => t0 b j) c) = (F (fun j => t0 b j + τ j) c - F (fun j => t0 b j) c)
        - (G (fun j => t0 b j + τ j) c - G (fun j => t0 b j) c) by ring, h3, h4, ← sum_sub_distrib]
  exact sum_congr rfl fun j _ => by ring

/-- **Lemma 7.5 (a)** (F5-D6): the lower bound for the `p × p` system (digits and offsets `< p`) -/
theorem sys_lower {b m : ℕ} (hb : 20 ≤ b) (hic : IC b) {F : (ℕ → ℚ) → ℕ → ℚ} {α : ℕ → ℚ} {β : ℕ → ℕ → ℚ}
    (hF : IsAffine b F α β) {c₂ : ℚ}
    (hclose : ∀ t, InBox b (rho b) (fun j => t j) → ∑ c ∈ range b, |F t c - Fid b m t c| ≤ c₂)
    (hc₂ : 4 * iota b * c₂ ≤ m * rho b) (τ : ℕ → ℚ) (j : ℕ) (hj : j < b - 1) :
    |τ j| * (3 * m) ≤ 2 * iota b * ∑ c ∈ range (b - 1), |∑ i ∈ range (b - 1), τ i * β i c| := by
  obtain ⟨hι, -⟩ := iota_pos hb hic
  have hρ := slv_rho_pos b
  obtain ⟨jm, hjm, hmax⟩ := (range (b - 1)).exists_max_image (fun i => |τ i|) ⟨0, mem_range.2 (by omega)⟩
  rw [mem_range] at hjm
  set r := |τ jm| with hr
  have hr0 : 0 ≤ r := abs_nonneg _
  set τ' : ℕ → ℚ := fun i => if i < b - 1 then τ i else 0 with hτ'
  have hτ'b : τ' (b - 1) = 0 := by simp [hτ']
  have hτ'r : ∀ i < b, |τ' i| ≤ r := by
    intro i _
    simp only [hτ']
    split_ifs with h
    · exact hmax i (mem_range.2 h)
    · rw [abs_zero]; exact hr0
  have hA := jac_lower hb hic (fun j => t0 b j) τ' hτ'b jm hjm
  have hτ'jm : τ' jm = τ jm := by simp [hτ', hjm]
  rw [hτ'jm, ← hr] at hA
  set H : (ℕ → ℚ) → ℕ → ℚ := fun t c => F t c - Fid b m t c with hHdef
  have hH : ∀ (v : ℕ → ℚ) (s : ℚ) c, H (fun j => t0 b j + s * v j) c - H (fun j => t0 b j) c
      = s * (H (fun j => t0 b j + v j) c - H (fun j => t0 b j) c) := by
    intro v s c
    have h1 : F (fun j => t0 b j + s * v j) c - F (fun j => t0 b j) c = ∑ j ∈ range b, s * v j * β j c :=
      slv_aff_line hF _ _ c
    have h2 : F (fun j => t0 b j + v j) c - F (fun j => t0 b j) c = ∑ j ∈ range b, v j * β j c :=
      slv_aff_line hF _ _ c
    have h3 := slv_Fid_line (b := b) (m := m) (fun j => t0 b j) v s c
    have hs : ∑ j ∈ range b, s * v j * β j c = s * ∑ j ∈ range b, v j * β j c := by
      rw [mul_sum]; exact sum_congr rfl fun j _ => by ring
    simp only [hHdef]
    linear_combination h1 - s * h2 - h3 + hs
  have hS := slv_line (by omega) hH (fun t ht => hclose t ht) τ' r hτ'r
  -- the ideal slope through the actual slope and the error
  have hD : ∀ c, 2 * (m : ℚ) * (Sid b (fun i => t0 b i + τ' i) c - Sid b (fun i => t0 b i) c)
      = ∑ i ∈ range (b - 1), τ i * β i c - (H (fun j => t0 b j + τ' j) c - H (fun j => t0 b j) c) := by
    intro c
    have h2 : F (fun j => t0 b j + τ' j) c - F (fun j => t0 b j) c = ∑ j ∈ range b, τ' j * β j c :=
      slv_aff_line hF _ _ c
    have hsplit : ∑ j ∈ range b, τ' j * β j c = ∑ i ∈ range (b - 1), τ i * β i c := by
      rw [show b = (b - 1) + 1 by omega, sum_range_succ, Nat.add_sub_cancel, hτ'b, zero_mul, add_zero]
      exact sum_congr rfl fun i hi => by rw [mem_range] at hi; simp [hτ', hi]
    simp only [hHdef]
    unfold Fid
    linear_combination h2 + hsplit
  have hι2 : 2 * c₂ / rho b * iota b ≤ m / 2 := by
    rw [div_mul_eq_mul_div, div_le_iff₀ hρ]; linarith
  set X := ∑ c ∈ range (b - 1), |∑ i ∈ range (b - 1), τ i * β i c| with hX
  have hchain : 2 * (m : ℚ) * r ≤ iota b * (X + 2 * c₂ / rho b * r) := by
    calc 2 * (m : ℚ) * r ≤ 2 * m * (iota b * ∑ c ∈ range (b - 1),
          |Sid b (fun i => t0 b i + τ' i) c - Sid b (fun i => t0 b i) c|) :=
          mul_le_mul_of_nonneg_left hA (by positivity)
      _ = iota b * ∑ c ∈ range (b - 1), |∑ i ∈ range (b - 1), τ i * β i c
            - (H (fun j => t0 b j + τ' j) c - H (fun j => t0 b j) c)| := by
          rw [mul_left_comm, mul_sum]
          congr 1
          refine sum_congr rfl fun c _ => ?_
          rw [← hD c, abs_mul, abs_of_nonneg (by positivity : (0 : ℚ) ≤ 2 * m)]
      _ ≤ iota b * (X + ∑ c ∈ range b, |H (fun j => t0 b j + τ' j) c - H (fun j => t0 b j) c|) := by
          refine mul_le_mul_of_nonneg_left ?_ hι.le
          rw [hX, ← sub_nonneg]
          have e1 : ∑ c ∈ range (b - 1), |H (fun j => t0 b j + τ' j) c - H (fun j => t0 b j) c|
              ≤ ∑ c ∈ range b, |H (fun j => t0 b j + τ' j) c - H (fun j => t0 b j) c| :=
            sum_le_sum_of_subset_of_nonneg (range_subset_range.2 (by omega)) (fun _ _ _ => abs_nonneg _)
          have e2 : ∑ c ∈ range (b - 1), |∑ i ∈ range (b - 1), τ i * β i c
              - (H (fun j => t0 b j + τ' j) c - H (fun j => t0 b j) c)|
              ≤ ∑ c ∈ range (b - 1), (|∑ i ∈ range (b - 1), τ i * β i c|
                + |H (fun j => t0 b j + τ' j) c - H (fun j => t0 b j) c|) :=
            sum_le_sum fun c _ => abs_sub _ _
          rw [sum_add_distrib] at e2
          linarith
      _ ≤ iota b * (X + 2 * c₂ / rho b * r) := by gcongr
  have hτj : |τ j| ≤ r := hmax j (mem_range.2 hj)
  have : iota b * (2 * c₂ / rho b * r) ≤ m / 2 * r := by
    have := mul_le_mul_of_nonneg_right hι2 hr0; linarith
  have hm0 : (0 : ℚ) ≤ m := Nat.cast_nonneg _
  nlinarith

/-- **Lemmas 7.5 (b) and 7.6**: a point of the chamber with every count within `B_*` of `k` -/
theorem solve_round {b m P Θ : ℕ} (hb : 20 ≤ b) (hic : IC b) {F : (ℕ → ℚ) → ℕ → ℚ} {α : ℕ → ℚ}
    {β : ℕ → ℕ → ℚ} (hF : IsAffine b F α β) {c₂ : ℚ}
    (hclose : ∀ t, InBox b (rho b) (fun j => t j) → ∑ c ∈ range b, |F t c - Fid b m t c| ≤ c₂)
    (hc₂ : 4 * iota b * c₂ ≤ m * rho b) (hm5 : 40 * iota b ≤ m * rho b) (hsum : ∀ t, ∑ c ∈ range b, F t c = 5 * (m + 1))
    (hP : 1 ≤ P) (E : ℕ → ℚ) {V : ℕ} (hPV : P ∣ V)
    (hV1 : 8 * iota b * (2 * ∑ c ∈ range b, |E c| + P * ∑ c ∈ range b, |β (b - 1) c|) ≤ m * rho b * V)
    (hV2 : 4 * (P : ℚ) ≤ rho b * V) (hV3 : 2 * (Θ : ℚ) ≤ eps0 b * V)
    {k : ℕ} (hk : (k : ℚ) * b = 5 * (m + 1) * V + ∑ c ∈ range b, E c) :
    ∃ x : ℕ → ℕ, Chamber b P Θ V x ∧ (∀ j < b, 0 < x j) ∧
      ∀ c < b, |(V : ℚ) * F (fun j => (x j : ℚ) / V) c + E c - k| ≤ Bstar b P β := by
  obtain ⟨hι, -⟩ := iota_pos hb hic
  have hρ := slv_rho_pos b
  have he0 := des_eps0_pos b
  have hρe : rho b = eps0 b / 12 := des_rho b
  have hel := des_eps0_le (b := b) (by omega)
  have hzz := des_zz_upper hb
  have hzz0 : 3 / 20 ≤ zz b := des_t0_ge _
  have hsig := des_sig_pos b
  have hP' : (1 : ℚ) ≤ P := by exact_mod_cast hP
  have hVpos : (0 : ℚ) < V := by
    by_contra h; push_neg at h; nlinarith [mul_nonneg hρ.le (show (0 : ℚ) ≤ -V by linarith)]
  have hV0 : 0 < V := by exact_mod_cast hVpos
  have hm0 : (0 : ℚ) < m := by
    by_contra h; push_neg at h; nlinarith [mul_nonneg hρ.le (show (0 : ℚ) ≤ -m by linarith)]
  have hρs : rho b ≤ 1 / 100 := by rw [hρe]; linarith
  set p := b - 1 with hp
  have hbp : b = p + 1 := by omega
  have hrange : range b = range (p + 1) := by rw [← hbp]
  -- the last coordinate, fixed first
  obtain ⟨N0, hN01, hN0⟩ := slv_round (t0 b p * V / P) (by
    rw [le_div_iff₀ (by linarith)]; have := des_t0_ge (b := b) p; nlinarith)
  set xl : ℕ := P * N0 with hxl
  have hxlV : |(xl : ℚ) - t0 b p * V| ≤ P / 2 := by
    have : (xl : ℚ) - t0 b p * V = P * ((N0 : ℚ) - t0 b p * V / P) := by
      rw [hxl]; push_cast; field_simp
    rw [this, abs_mul, abs_of_pos (by linarith)]
    have := mul_le_mul_of_nonneg_left hN0 (by linarith : (0 : ℚ) ≤ P)
    linarith
  set ts : ℕ → ℚ := fun j => if j = p then (xl : ℚ) / V else t0 b j with hts
  set R : ℕ → ℚ := fun c => k - E c - V * F ts c with hR
  -- the `p × p` system
  set ext : (Fin p → ℚ) → ℕ → ℚ := fun τ n => if h : n < p then τ ⟨n, h⟩ else 0 with hext
  set Bt : Matrix (Fin p) (Fin p) ℚ := fun c i => β i c with hBt
  have hmv : ∀ (τ : Fin p → ℚ) (c : Fin p), (Matrix.mulVecLin Bt τ) c = ∑ i ∈ range p, ext τ i * β i c := by
    intro τ c
    rw [Matrix.mulVecLin_apply, Matrix.mulVec, dotProduct,
      ← Fin.sum_univ_eq_sum_range (fun i => ext τ i * β i c) p]
    refine sum_congr rfl fun i _ => ?_
    simp [hext, hBt, mul_comm]
  have hlow : ∀ (τ : Fin p → ℚ) (j : ℕ), j < p →
      |ext τ j| * (3 * m) ≤ 2 * iota b * ∑ c ∈ range p, |∑ i ∈ range p, ext τ i * β i c| :=
    fun τ j hj => sys_lower hb hic hF hclose hc₂ (ext τ) j hj
  have hinj : Function.Injective (Matrix.mulVecLin Bt) := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro τ hτ
    funext j
    have h := hlow τ j j.isLt
    have hz : ∀ c ∈ range p, |∑ i ∈ range p, ext τ i * β i c| = 0 := by
      intro c hc
      rw [mem_range] at hc
      have := congrFun hτ ⟨c, hc⟩
      rw [hmv] at this
      rw [this]; simp
    rw [sum_congr rfl hz, sum_const_zero, mul_zero] at h
    have : |ext τ j| = 0 := by
      have h3 : (0 : ℚ) < 3 * m := by linarith
      nlinarith [abs_nonneg (ext τ j)]
    simpa [hext, j.isLt] using this
  obtain ⟨τ, hτ⟩ := (LinearMap.injective_iff_surjective.1 hinj) (fun c : Fin p => R c / V)
  set τe := ext τ with hτe
  have hsolve : ∀ c < p, ∑ i ∈ range p, τe i * β i c = R c / V := by
    intro c hc
    have := congrFun hτ ⟨c, hc⟩
    rw [hmv] at this; exact this
  -- the size of `R`
  have hFt : ∀ c, V * F ts c = V * F (fun j => t0 b j) c + ((xl : ℚ) - t0 b p * V) * β p c := by
    intro c
    rw [hF ts, hF (fun j => t0 b j), hrange, sum_range_succ, sum_range_succ]
    have : ∑ x ∈ range p, ts x * β x c = ∑ x ∈ range p, t0 b x * β x c :=
      sum_congr rfl fun x hx => by rw [mem_range] at hx; simp [hts, show x ≠ p by omega]
    rw [this]
    simp only [hts, if_true]
    field_simp
    ring
  have hRle : ∑ c ∈ range p, |R c| ≤ 5 * V + 2 * ∑ c ∈ range b, |E c| + V * c₂ + P * ∑ c ∈ range b, |β p c| := by
    have hkq : (k : ℚ) = (5 * (m + 1) * V + ∑ c ∈ range b, E c) / b := by
      rw [eq_div_iff (by positivity)]; linarith
    have hFid := fun c (hc : c < b) => Fid_t0 (m := m) hb c hc
    have hH0 := hclose (fun j => t0 b j) (fun j => by simp only [sub_self, abs_zero]; exact hρ.le)
    have hRc : ∀ c < p, R c = 5 * V / b + (∑ c' ∈ range b, E c') / b - E c
        - V * (F (fun j => t0 b j) c - Fid b m (fun j => t0 b j) c) - ((xl : ℚ) - t0 b p * V) * β p c := by
      intro c hc
      simp only [hR]
      rw [hFt c, hFid c (by omega), hkq]
      field_simp
      ring
    have hb0 : (0 : ℚ) < b := by positivity
    have hpb : (p : ℚ) ≤ b := by exact_mod_cast (show p ≤ b by omega)
    have hEs : |∑ c' ∈ range b, E c'| ≤ ∑ c ∈ range b, |E c| := abs_sum_le_sum_abs _ _
    calc ∑ c ∈ range p, |R c|
        ≤ ∑ c ∈ range p, (5 * V / b + |∑ c' ∈ range b, E c'| / b + |E c|
            + V * |F (fun j => t0 b j) c - Fid b m (fun j => t0 b j) c| + P * |β p c|) := by
          refine sum_le_sum fun c hc => ?_
          rw [hRc c (mem_range.1 hc)]
          have a1 := abs_sub (5 * V / b + (∑ c' ∈ range b, E c') / b - E c
            - V * (F (fun j => t0 b j) c - Fid b m (fun j => t0 b j) c)) (((xl : ℚ) - t0 b p * V) * β p c)
          have a2 := abs_sub (5 * V / b + (∑ c' ∈ range b, E c') / b - E c)
            (V * (F (fun j => t0 b j) c - Fid b m (fun j => t0 b j) c))
          have a3 := abs_sub (5 * V / b + (∑ c' ∈ range b, E c') / b) (E c)
          have a4 := abs_add_le ((5 : ℚ) * V / b) ((∑ c' ∈ range b, E c') / b)
          rw [abs_mul, abs_of_pos hVpos] at a2
          rw [abs_mul] at a1
          rw [abs_of_pos (show (0 : ℚ) < 5 * V / b by positivity), abs_div, abs_of_pos hb0] at a4
          have a5 : |(xl : ℚ) - t0 b p * V| * |β p c| ≤ P * |β p c| :=
            mul_le_mul_of_nonneg_right (hxlV.trans (by linarith)) (abs_nonneg _)
          linarith
      _ = p * (5 * V / b) + p * (|∑ c' ∈ range b, E c'| / b) + ∑ c ∈ range p, |E c|
            + V * ∑ c ∈ range p, |F (fun j => t0 b j) c - Fid b m (fun j => t0 b j) c|
            + P * ∑ c ∈ range p, |β p c| := by
          simp only [sum_add_distrib, sum_const, card_range, nsmul_eq_mul, mul_sum]
      _ ≤ 5 * V + 2 * ∑ c ∈ range b, |E c| + V * c₂ + P * ∑ c ∈ range b, |β p c| := by
          have s1 : ∑ c ∈ range p, |E c| ≤ ∑ c ∈ range b, |E c| :=
            sum_le_sum_of_subset_of_nonneg (range_subset_range.2 (by omega)) (fun _ _ _ => abs_nonneg _)
          have s2 : ∑ c ∈ range p, |F (fun j => t0 b j) c - Fid b m (fun j => t0 b j) c| ≤ c₂ :=
            (sum_le_sum_of_subset_of_nonneg (range_subset_range.2 (by omega)) (fun _ _ _ => abs_nonneg _)).trans hH0
          have s3 : ∑ c ∈ range p, |β p c| ≤ ∑ c ∈ range b, |β p c| :=
            sum_le_sum_of_subset_of_nonneg (range_subset_range.2 (by omega)) (fun _ _ _ => abs_nonneg _)
          have t1 : (p : ℚ) * (5 * V / b) ≤ 5 * V := by
            rw [mul_div_assoc', div_le_iff₀ hb0]
            have := mul_le_mul_of_nonneg_right hpb (by positivity : (0 : ℚ) ≤ 5 * V)
            linarith
          have t2 : (p : ℚ) * (|∑ c' ∈ range b, E c'| / b) ≤ ∑ c ∈ range b, |E c| := by
            rw [mul_div_assoc', div_le_iff₀ hb0]
            have h1 := mul_le_mul_of_nonneg_right hpb (abs_nonneg (∑ c' ∈ range b, E c'))
            have h2 := mul_le_mul_of_nonneg_left hEs (by positivity : (0 : ℚ) ≤ b)
            linarith
          have t3 := mul_le_mul_of_nonneg_left s2 hVpos.le
          have t4 := mul_le_mul_of_nonneg_left s3 (by linarith : (0 : ℚ) ≤ P)
          linarith
  -- the solution is small
  have hτs : ∀ j < p, |τe j| ≤ rho b / 3 := by
    intro j hj
    have h := hlow τ j hj
    have h2 : ∑ c ∈ range p, |∑ i ∈ range p, ext τ i * β i c| = (∑ c ∈ range p, |R c|) / V := by
      rw [sum_div]; refine sum_congr rfl fun c hc => ?_
      rw [show ext τ = τe from rfl, hsolve c (mem_range.1 hc), abs_div, abs_of_pos hVpos]
    rw [h2] at h
    have h3 : (∑ c ∈ range p, |R c|) / V ≤ 5 + c₂ + (2 * ∑ c ∈ range b, |E c| + P * ∑ c ∈ range b, |β p c|) / V := by
      rw [div_le_iff₀ hVpos, add_mul, div_mul_cancel₀ _ hVpos.ne']; linarith
    have h4 : 2 * iota b * ((2 * ∑ c ∈ range b, |E c| + P * ∑ c ∈ range b, |β p c|) / V) ≤ m * rho b / 4 := by
      rw [← mul_div_assoc, div_le_iff₀ hVpos]; linarith
    have h5 : |τe j| * (3 * m) ≤ m * rho b := by
      have := mul_le_mul_of_nonneg_left h3 (by positivity : (0 : ℚ) ≤ 2 * iota b)
      have e : 2 * iota b * (5 + c₂ + (2 * ∑ c ∈ range b, |E c| + P * ∑ c ∈ range b, |β p c|) / V)
          = 10 * iota b + 2 * iota b * c₂
            + 2 * iota b * ((2 * ∑ c ∈ range b, |E c| + P * ∑ c ∈ range b, |β p c|) / V) := by ring
      linarith
    by_contra hc
    push_neg at hc
    have := mul_lt_mul_of_pos_right hc (by positivity : (0 : ℚ) < 3 * m)
    have e : rho b / 3 * (3 * m) = m * rho b := by ring
    linarith
  -- rounding
  have hround : ∀ j, ∃ n : ℕ, 1 ≤ n ∧ |(n : ℚ) - V * (t0 b j + τe j) / P| ≤ 1 / 2 := by
    intro j
    refine slv_round _ ?_
    rw [le_div_iff₀ (by linarith)]
    have h1 := des_t0_ge (b := b) j
    have h2 : |τe j| ≤ rho b / 3 := by
      by_cases hj : j < p
      · exact hτs j hj
      · simp [hτe, hext, hj]; positivity
    rw [abs_le] at h2
    have e1 : V * (1 / 10 : ℚ) ≤ V * (t0 b j + τe j) := mul_le_mul_of_nonneg_left (by linarith) hVpos.le
    have e2 := mul_le_mul_of_nonneg_right hρs hVpos.le
    linarith
  choose N hN1 hN using hround
  set x : ℕ → ℕ := fun j => if j = p then xl else P * N j with hx
  have hθ : ∀ j, j ≠ p → |(x j : ℚ) - V * (t0 b j + τe j)| ≤ P / 2 := by
    intro j hj
    simp only [hx, hj, if_false]
    have : ((P * N j : ℕ) : ℚ) - V * (t0 b j + τe j) = P * ((N j : ℚ) - V * (t0 b j + τe j) / P) := by
      push_cast; field_simp
    rw [this, abs_mul, abs_of_pos (by linarith)]
    have := mul_le_mul_of_nonneg_left (hN j) (by linarith : (0 : ℚ) ≤ P)
    linarith
  refine ⟨x, ⟨hV0, hPV, fun j => ?_, fun j => ?_, hV3⟩, fun j hj => ?_, fun c hc => ?_⟩
  · simp only [hx]; split_ifs
    · exact dvd_mul_right _ _
    · exact dvd_mul_right _ _
  · -- the box
    simp only
    by_cases hj : (j : ℕ) = p
    · have : (x j : ℚ) = xl := by simp [hx, hj]
      rw [this, hj]
      rw [show (xl : ℚ) / V - t0 b p = ((xl : ℚ) - t0 b p * V) / V by field_simp, abs_div, abs_of_pos hVpos,
        div_le_iff₀ hVpos]
      linarith
    · have h1 := hθ j hj
      have h2 := hτs j (by have := j.isLt; omega)
      rw [show (x j : ℚ) / V - t0 b j = ((x j : ℚ) - V * (t0 b j + τe j)) / V + τe j by field_simp; ring]
      refine (abs_add_le _ _).trans ?_
      rw [abs_div, abs_of_pos hVpos]
      have : |(x j : ℚ) - V * (t0 b j + τe j)| / V ≤ rho b / 8 := by
        rw [div_le_iff₀ hVpos]; linarith
      linarith
  · simp only [hx]; split_ifs
    · positivity
    · exact Nat.mul_pos (by omega) (hN1 j)
  · -- the counts
    have hFx : ∀ c, (V : ℚ) * F (fun j => (x j : ℚ) / V) c
        = V * α c + ∑ j ∈ range p, (x j : ℚ) * β j c + xl * β p c := by
      intro c
      have e : ∀ j, (V : ℚ) * ((x j : ℚ) / V * β j c) = x j * β j c := fun j => by field_simp
      rw [hF, hrange, sum_range_succ, mul_add, mul_add, mul_sum]
      simp only [e]
      rw [show x p = xl by simp [hx]]
      ring
    have hlin : ∀ c < p, V * α c + ∑ j ∈ range p, V * (t0 b j + τe j) * β j c + xl * β p c + E c = k := by
      intro c hc
      have h1 := hsolve c hc
      have h2 := hFt c
      have h3 : V * F ts c = V * α c + ∑ j ∈ range p, V * t0 b j * β j c + xl * β p c := by
        rw [hF ts, hrange, sum_range_succ, mul_add, mul_add, mul_sum]
        have : ∑ x ∈ range p, V * (ts x * β x c) = ∑ x ∈ range p, V * t0 b x * β x c :=
          sum_congr rfl fun x hx => by rw [mem_range] at hx; simp [hts, show x ≠ p by omega]; ring
        rw [this]; simp only [hts, if_true]; field_simp; ring
      have h4 : ∑ j ∈ range p, V * (t0 b j + τe j) * β j c
          = ∑ j ∈ range p, V * t0 b j * β j c + V * ∑ j ∈ range p, τe j * β j c := by
        rw [mul_sum, ← sum_add_distrib]; exact sum_congr rfl fun j _ => by ring
      rw [h4, h1]
      simp only [hR] at h3 ⊢
      field_simp
      linarith
    set θ : ℕ → ℚ := fun j => (x j : ℚ) - V * (t0 b j + τe j) with hθdef
    have hcnt : ∀ c < p, (V : ℚ) * F (fun j => (x j : ℚ) / V) c + E c - k = ∑ j ∈ range p, θ j * β j c := by
      intro c hc
      rw [hFx c, ← hlin c hc]
      simp only [hθdef, sub_mul, sum_sub_distrib]
      ring
    have hall : ∑ c ∈ range b, ((V : ℚ) * F (fun j => (x j : ℚ) / V) c + E c - k) = 0 := by
      rw [sum_sub_distrib, sum_add_distrib, ← mul_sum, hsum, sum_const, card_range, nsmul_eq_mul]
      linarith
    have hall' : ∑ c ∈ range b, ∑ j ∈ range p, θ j * β j c = 0 := by
      rw [sum_comm]
      refine sum_eq_zero fun j hj => ?_
      rw [← mul_sum, slv_beta_sum hF hsum (by rw [mem_range] at hj; omega), mul_zero]
    have hcnt' : (V : ℚ) * F (fun j => (x j : ℚ) / V) c + E c - k = ∑ j ∈ range p, θ j * β j c := by
      by_cases hcp : c < p
      · exact hcnt c hcp
      · have hc' : c = p := by omega
        rw [hrange, sum_range_succ] at hall hall'
        rw [sum_congr rfl (fun c' hc' => hcnt c' (mem_range.1 hc'))] at hall
        rw [hc']
        linarith
    rw [hcnt']
    have hθb : ∀ j ∈ range p, |θ j| ≤ P / 2 := fun j hj => hθ j (by rw [mem_range] at hj; omega)
    calc |∑ j ∈ range p, θ j * β j c| ≤ ∑ j ∈ range p, |θ j * β j c| := abs_sum_le_sum_abs _ _
      _ ≤ ∑ j ∈ range p, (P / 2) * |β j c| := sum_le_sum fun j hj => by
          rw [abs_mul]; exact mul_le_mul_of_nonneg_right (hθb j hj) (abs_nonneg _)
      _ = (P / 2) * ∑ j ∈ range p, |β j c| := by rw [mul_sum]
      _ ≤ (P / 2) * ∑ c' ∈ range b, ∑ j ∈ range (b - 1), |β j c'| := by
          refine mul_le_mul_of_nonneg_left ?_ (by positivity)
          exact single_le_sum (f := fun c' => ∑ j ∈ range (b - 1), |β j c'|)
            (fun _ _ => sum_nonneg fun _ _ => abs_nonneg _) (mem_range.2 hc)
      _ = Bstar b P β := by unfold Bstar; push_cast; ring

end Conj5
