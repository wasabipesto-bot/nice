import R12Defs
import R10E4Dig
import R10E4Choice

/-!
# Round 12, leg L20 (K5a), part 2 (`R12K5aLem`): integer lemmas for `count_setup`

* `k5a_sq`: the square digits of an end with `x² = g·y²`, `m = g·N₀`: `g·u + ρ + [σ ≤ u]`, `u = (c₀ + a·y²) mod N₀`;
* `k5a_round`, `k5a_A`, `k5a_arcAB`: the rounding rule (6) of ND §4.1 in integers;
* `k5a_centre`, `k5a_triP`: the centre `z₀` of the arc (7);
* `k5a_near`, `k5a_grid`: the choice of `k₀` and `C`.
Helpers carry the prefix `k5a_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

lemma k5a_mod_split {g N₀ m ρ : ℤ} (hm : m = g * N₀) (hg : 0 < g) (hN : 0 < N₀) (hρ0 : 0 ≤ ρ) (hρg : ρ < g)
    (n : ℤ) : (ρ + g * n) % m = g * (n % N₀) + ρ := by
  have hn := Int.emod_add_mul_ediv n N₀
  have h0 : 0 ≤ n % N₀ := Int.emod_nonneg _ hN.ne'
  have h1 : n % N₀ < N₀ := Int.emod_lt_of_pos _ hN
  have f : g * (n % N₀) ≤ g * (N₀ - 1) := mul_le_mul_of_nonneg_left (by omega) hg.le
  have f0 : 0 ≤ g * (n % N₀) := mul_nonneg hg.le h0
  have e : ρ + g * n = (g * (n % N₀) + ρ) + m * (n / N₀) := by
    rw [hm]; linear_combination g * hn.symm
  rw [e, Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by linarith) (by rw [hm]; linarith)]

lemma k5a_brk {g σ u ρ : ℤ} (hg : 0 < g) (h0 : 0 ≤ ρ) (h1 : ρ < g) : g * σ ≤ g * u + ρ ↔ σ ≤ u := by
  constructor
  · intro h
    by_contra hc
    push Not at hc
    have : g * u ≤ g * (σ - 1) := mul_le_mul_of_nonneg_left (by omega) hg.le
    linarith
  · intro h
    have : g * σ ≤ g * u := mul_le_mul_of_nonneg_left h hg.le
    linarith

/-- the square digits of an end with `x² = g·y²` and `m = g·N₀`, either sign -/
lemma k5a_sq {m g N₀ x y : ℕ} (hm : m = g * N₀) (hg : 1 ≤ g) (hN : 1 ≤ N₀) (hx : x ^ 2 = g * y ^ 2)
    (hs : ¬ (N₀ : ℤ) ∣ (y : ℤ) ^ 2) {ε : ℤ} (hε : ε = 1 ∨ ε = -1) :
    ∃ c₀ ρ σ : ℤ, 0 ≤ ρ ∧ ρ < g ∧ 1 ≤ σ ∧ σ ≤ (N₀ : ℤ) - 1 ∧ ∀ a : ℤ,
      square m x ε a = g * ((c₀ + a * (y : ℤ) ^ 2) % N₀) + ρ +
        if σ ≤ (c₀ + a * (y : ℤ) ^ 2) % N₀ then 1 else 0 := by
  have hN' : (0 : ℤ) < N₀ := by exact_mod_cast hN
  have hg' : (0 : ℤ) < g := by exact_mod_cast hg
  have hm0 : 0 < m := by rw [hm]; positivity
  have hmZ : (m : ℤ) = g * N₀ := by exact_mod_cast hm
  have hyB := Int.emod_add_mul_ediv ((y : ℤ) ^ 2) N₀
  set s : ℤ := (y : ℤ) ^ 2 % N₀ with hs_def
  set B : ℤ := (y : ℤ) ^ 2 / N₀ with hB_def
  have hs0 : 0 ≤ s := Int.emod_nonneg _ hN'.ne'
  have hs1 : 1 ≤ s := by
    have : s ≠ 0 := fun h0 => hs (Int.dvd_of_emod_eq_zero h0)
    omega
  have hsN : s < N₀ := Int.emod_lt_of_pos _ hN'
  have hx' : (x : ℤ) ^ 2 = g * (y : ℤ) ^ 2 := by exact_mod_cast hx
  have hBs : (x : ℤ) ^ 2 = B * (m : ℤ) + g * s := by
    rw [hmZ]; linear_combination hx' - (g : ℤ) * hyB
  have hgs1 : 1 ≤ (g : ℤ) * s := by nlinarith
  have hgsm : (g : ℤ) * s < m := by rw [hmZ]; exact mul_lt_mul_of_pos_left hsN hg'
  -- `a·s` and `a·y²` agree modulo `N₀`
  have hmodN : ∀ c a : ℤ, (c + a * s) % N₀ = (c + a * (y : ℤ) ^ 2) % N₀ := by
    intro c a
    have : c + a * (y : ℤ) ^ 2 = (c + a * s) + N₀ * (a * B) := by
      linear_combination a * hyB.symm
    rw [this, Int.add_mul_emod_self_left]
  rcases hε with rfl | rfl
  · -- high window: `σ = N₀ − s`
    refine ⟨B / g, B % g, N₀ - s, Int.emod_nonneg _ hg'.ne', Int.emod_lt_of_pos _ hg', by omega, by omega,
      fun a => ?_⟩
    rw [e4_sqgen_hi hm0 hBs (by omega) hgsm a]
    have hρ0 : 0 ≤ B % g := Int.emod_nonneg _ hg'.ne'
    have hρg : B % g < g := Int.emod_lt_of_pos _ hg'
    have hB := Int.emod_add_mul_ediv B g
    have e : B + a * (g * s) = B % g + g * (B / g + a * s) := by linear_combination hB.symm
    rw [e, k5a_mod_split hmZ hg' hN' hρ0 hρg, hmodN]
    congr 1
    refine if_congr ⟨fun h => (k5a_brk hg' hρ0 hρg).mp (by rw [hmZ] at h; linarith),
      fun h => by have := (k5a_brk hg' hρ0 hρg).mpr h; rw [hmZ]; linarith⟩ rfl rfl
  · -- low window: `σ = s`
    refine ⟨(-B - 1) / g, (-B - 1) % g, s, Int.emod_nonneg _ hg'.ne', Int.emod_lt_of_pos _ hg', hs1, by omega,
      fun a => ?_⟩
    rw [e4_sqgen_lo hm0 hBs hgs1 hgsm a]
    have hρ0 : 0 ≤ (-B - 1) % g := Int.emod_nonneg _ hg'.ne'
    have hρg : (-B - 1) % g < g := Int.emod_lt_of_pos _ hg'
    have hB := Int.emod_add_mul_ediv (-B - 1) g
    have e : a * (g * s) - B - 1 = (-B - 1) % g + g * ((-B - 1) / g + a * s) := by
      linear_combination hB.symm
    rw [e, k5a_mod_split hmZ hg' hN' hρ0 hρg, hmodN]
    congr 1
    exact if_congr (k5a_brk hg' hρ0 hρg) rfl rfl

/-- the rounding step (ND (6)) in integers: the cube digit `((m+1)·(G mod m³))/m³` -/
lemma k5a_round {m g N₀ G z ρ σ Δ : ℤ} (hm : 0 < m) (hgN : g * N₀ = m) (hg : 0 < g)
    (hz0 : 0 ≤ z) (hzN : z < N₀) (hρ0 : 0 ≤ ρ) (hρg : ρ < g)
    (hG : m ^ 3 ∣ G - (m ^ 2 * (g * z + ρ + 1) - m * g * σ + Δ))
    (hA0 : 0 ≤ (m + 1) * (m ^ 2 * (g * z + ρ + 1) - m * g * σ + Δ) -
      m ^ 3 * (g * z + ρ + if σ ≤ z then 1 else 0))
    (hA1 : (m + 1) * (m ^ 2 * (g * z + ρ + 1) - m * g * σ + Δ) -
      m ^ 3 * (g * z + ρ + if σ ≤ z then 1 else 0) < m ^ 3) :
    (m + 1) * (G % m ^ 3) / m ^ 3 = g * z + ρ + if σ ≤ z then 1 else 0 := by
  set G₀ := m ^ 2 * (g * z + ρ + 1) - m * g * σ + Δ with hG₀
  set yv := g * z + ρ + (if σ ≤ z then 1 else 0) with hyv
  have hm3 : 0 < m ^ 3 := by positivity
  have hb : (0 : ℤ) ≤ (if σ ≤ z then 1 else 0) ∧ (if σ ≤ z then 1 else 0 : ℤ) ≤ 1 := by
    split_ifs <;> norm_num
  have hgz0 : 0 ≤ g * z := mul_nonneg hg.le hz0
  have hgz1 : g * z ≤ g * (N₀ - 1) := mul_le_mul_of_nonneg_left (by omega) hg.le
  have hy0 : 0 ≤ yv := by rw [hyv]; linarith [hb.1]
  have hym : yv ≤ m := by
    rw [hyv]; have : g * (N₀ - 1) = m - g := by rw [← hgN]; ring
    linarith [hb.2]
  have hG0 : 0 ≤ G₀ := by
    by_contra h
    push Not at h
    have h1 := mul_neg_of_pos_of_neg (by linarith : (0 : ℤ) < m + 1) h
    have h2 := mul_nonneg hm3.le hy0
    linarith
  have hGm : G₀ < m ^ 3 := by
    by_contra h
    push Not at h
    have h1 := mul_le_mul_of_nonneg_left h (by linarith : (0 : ℤ) ≤ m + 1)
    have h2 := mul_le_mul_of_nonneg_left (show yv + 1 ≤ m + 1 by linarith) hm3.le
    nlinarith
  obtain ⟨k, hk⟩ := hG
  rw [show G = G₀ + m ^ 3 * k by linarith, Int.add_mul_emod_self_left, Int.emod_eq_of_lt hG0 hGm]
  exact e4_divmod hm3 (r := (m + 1) * G₀ - m ^ 3 * yv) (by ring) hA0 hA1

/-- the two inequalities of the rounding step from the lift `w` of `z` into `[σ, σ + N₀)` -/
lemma k5a_A {m g N₀ z ρ σ Δ w : ℤ} (hm : 0 < m) (hgN : g * N₀ = m) (hg : 0 < g)
    (hρ0 : 0 ≤ ρ) (hρg : ρ < g) (hσ1 : 1 ≤ σ) (hσN : σ ≤ N₀ - 1)
    (hw : w = z + if σ ≤ z then 0 else N₀)
    (hlow : 0 ≤ m ^ 2 * g * (w - σ) + (m + 1) * Δ)
    (hhigh : m ^ 2 * g * (w - σ + 1) + (m + 1) * Δ < m ^ 3) :
    0 ≤ (m + 1) * (m ^ 2 * (g * z + ρ + 1) - m * g * σ + Δ) - m ^ 3 * (g * z + ρ + if σ ≤ z then 1 else 0) ∧
    (m + 1) * (m ^ 2 * (g * z + ρ + 1) - m * g * σ + Δ) - m ^ 3 * (g * z + ρ + if σ ≤ z then 1 else 0) <
      m ^ 3 := by
  have key : (m + 1) * (m ^ 2 * (g * z + ρ + 1) - m * g * σ + Δ) - m ^ 3 * (g * z + ρ + if σ ≤ z then 1 else 0)
      = m ^ 2 * g * (w - σ) + (m ^ 2 * (ρ + 1) - m * g * σ) + (m + 1) * Δ := by
    rw [hw]
    split_ifs
    · ring
    · linear_combination (-(m ^ 2)) * hgN
  rw [key]
  have hmg : 0 ≤ m * g := by positivity
  have h1 : m * g * σ ≤ m * g * (N₀ - 1) := mul_le_mul_of_nonneg_left hσN hmg
  have h1' : m * g * (N₀ - 1) = m * m - m * g := by rw [← hgN]; ring
  have h2 : m ^ 2 * 1 ≤ m ^ 2 * (ρ + 1) := mul_le_mul_of_nonneg_left (by omega) (by positivity)
  have h3 : m ^ 2 * (ρ + 1) ≤ m ^ 2 * g := mul_le_mul_of_nonneg_left (by omega) (by positivity)
  have h4 : 0 ≤ m * g * σ := mul_nonneg hmg (by omega)
  have h5 : 0 ≤ m * g := hmg
  constructor <;> nlinarith

/-- the arc (7) in integers: the two inequalities of `k5a_A` for `w` in `[σ + a₁, σ + N₀ − 1 − a₂]` -/
lemma k5a_arcAB {m T N₀ Δ₀ D₁ Δ w σ : ℤ} (hm : 0 < m) (hT : 0 < T) (hTN : T * N₀ = m ^ 3)
    (hΔ : |Δ - Δ₀| ≤ D₁)
    (hw1 : ((m + 1) * max 0 (D₁ - Δ₀)) / T + 1 ≤ w - σ)
    (hw2 : w - σ ≤ N₀ - 1 - (((m + 1) * max 0 (Δ₀ + D₁)) / T + 1)) :
    0 ≤ T * (w - σ) + (m + 1) * Δ ∧ T * (w - σ + 1) + (m + 1) * Δ < m ^ 3 := by
  obtain ⟨h1, h2⟩ := abs_le.mp hΔ
  have e1 := Int.lt_ediv_add_one_mul_self ((m + 1) * max 0 (D₁ - Δ₀)) hT
  have e2 := Int.lt_ediv_add_one_mul_self ((m + 1) * max 0 (Δ₀ + D₁)) hT
  have f1 : T * (((m + 1) * max 0 (D₁ - Δ₀)) / T + 1) ≤ T * (w - σ) := mul_le_mul_of_nonneg_left hw1 hT.le
  have f2 : T * (w - σ + 1) ≤ T * (N₀ - (((m + 1) * max 0 (Δ₀ + D₁)) / T + 1)) :=
    mul_le_mul_of_nonneg_left (by linarith) hT.le
  have g1 : (m + 1) * (D₁ - Δ₀) ≤ (m + 1) * max 0 (D₁ - Δ₀) :=
    mul_le_mul_of_nonneg_left (le_max_right _ _) (by linarith)
  have g2 : (m + 1) * (Δ₀ + D₁) ≤ (m + 1) * max 0 (Δ₀ + D₁) :=
    mul_le_mul_of_nonneg_left (le_max_right _ _) (by linarith)
  have g3 : (m + 1) * (Δ₀ - D₁) ≤ (m + 1) * Δ := mul_le_mul_of_nonneg_left (by linarith) (by linarith)
  have g4 : (m + 1) * Δ ≤ (m + 1) * (Δ₀ + D₁) := mul_le_mul_of_nonneg_left (by linarith) (by linarith)
  constructor <;> linarith

/-- the centre `z₀`: `ξ + l·z'` lies in `[lo', hi']` for `|z' − z₀| < R` -/
lemma k5a_centre {l R ξ lo' hi' : ℤ} (hl : 0 < l) (hlen : lo' + 2 * l * R ≤ hi') :
    ∃ z₀ : ℤ, ∀ z' : ℤ, |z' - z₀| < R → lo' ≤ ξ + l * z' ∧ ξ + l * z' ≤ hi' := by
  refine ⟨(lo' - ξ) / l + R, fun z' hz => ?_⟩
  obtain ⟨h1, h2⟩ := abs_lt.mp hz
  have e1 := Int.lt_ediv_add_one_mul_self (lo' - ξ) hl
  have e2 := Int.ediv_mul_le (lo' - ξ) hl.ne'
  have f1 : l * ((lo' - ξ) / l + 1) ≤ l * z' := mul_le_mul_of_nonneg_left (by omega) hl.le
  have f2 : l * z' ≤ l * ((lo' - ξ) / l + 2 * R) := mul_le_mul_of_nonneg_left (by omega) hl.le
  constructor <;> linarith

/-- a positive periodised triangle has a representative within `R` of its centre -/
lemma k5a_triP {N R : ℕ} {z₀ z : ℤ} (h : 0 < triP N R z₀ z) :
    ∃ z' : ℤ, (z' - z) % (N : ℤ) = 0 ∧ |z' - z₀| < R := by
  by_contra hc
  push Not at hc
  have : triP N R z₀ z ≤ 0 := by
    unfold triP
    apply Finset.sum_nonpos
    intro z' _
    split_ifs with h1
    · unfold tri
      apply max_le le_rfl
      have h2 := hc z' h1
      have h3 : ((R : ℤ) : ℝ) ≤ ((|z' - z₀| : ℤ) : ℝ) := by exact_mod_cast h2
      rw [Int.cast_abs] at h3
      push_cast at h3 ⊢
      linarith
    · exact le_rfl
  linarith

/-- `C(k₀ + w, 2) = C(k₀, 2) + k₀·w + C(w, 2)` with integer division -/
lemma k5a_B2_add (k₀ w : ℤ) :
    (k₀ + w) * (k₀ + w - 1) / 2 = k₀ * (k₀ - 1) / 2 + k₀ * w + w * (w - 1) / 2 := by
  have h1 := Int.ediv_mul_cancel (Int.even_mul_pred_self (k₀ + w)).two_dvd
  have h2 := Int.ediv_mul_cancel (Int.even_mul_pred_self k₀).two_dvd
  have h3 := Int.ediv_mul_cancel (Int.even_mul_pred_self w).two_dvd
  have : 2 * ((k₀ + w) * (k₀ + w - 1) / 2) = 2 * (k₀ * (k₀ - 1) / 2 + k₀ * w + w * (w - 1) / 2) := by
    linear_combination h1 - h2 - h3
  exact mul_left_cancel₀ two_ne_zero this

/-- `C(a·j, 2) = a²·C(j, 2) + C(a, 2)·j` with integer division -/
lemma k5a_B2_mul (a j : ℤ) :
    (a * j) * (a * j - 1) / 2 = a ^ 2 * (j * (j - 1) / 2) + (a * (a - 1) / 2) * j := by
  have h1 := Int.ediv_mul_cancel (Int.even_mul_pred_self (a * j)).two_dvd
  have h2 := Int.ediv_mul_cancel (Int.even_mul_pred_self j).two_dvd
  have h3 := Int.ediv_mul_cancel (Int.even_mul_pred_self a).two_dvd
  have : 2 * ((a * j) * (a * j - 1) / 2) = 2 * (a ^ 2 * (j * (j - 1) / 2) + (a * (a - 1) / 2) * j) := by
    linear_combination h1 - a ^ 2 * h2 - j * h3
  exact mul_left_cancel₀ two_ne_zero this

/-- a point of the class `K₁ mod q` in `[kL, kU]` whose value `μK + c₁` (μ ≥ 0) is near `γ` -/
lemma k5a_near_pos {μ c₁ q kL kU K₁ γ : ℤ} (hμ : 0 ≤ μ) (hq : 0 < q) (hk : q ≤ kU - kL) :
    ∃ K, kL ≤ K ∧ K ≤ kU ∧ q ∣ K - K₁ ∧
      |μ * K + c₁ - γ| ≤ max 0 (max (μ * kL + c₁ - γ) (γ - (μ * kU + c₁))) + μ * q := by
  obtain ⟨K₀, hK₀⟩ : ∃ K₀, K₀ = kL + (K₁ - kL) % q := ⟨_, rfl⟩
  have hr0 : 0 ≤ (K₁ - kL) % q := Int.emod_nonneg _ hq.ne'
  have hr1 : (K₁ - kL) % q < q := Int.emod_lt_of_pos _ hq
  have hK₀d : q ∣ K₀ - K₁ := by
    have := Int.emod_add_mul_ediv (K₁ - kL) q
    exact ⟨-((K₁ - kL) / q), by rw [hK₀]; linarith⟩
  have hK0a : kL ≤ K₀ := by rw [hK₀]; linarith
  have hK0b : K₀ < kL + q := by rw [hK₀]; linarith
  have hcls : ∀ r, q ∣ (K₀ + q * r) - K₁ := fun r => by
    obtain ⟨c, hc⟩ := hK₀d; exact ⟨c + r, by linarith⟩
  have hM : 0 ≤ max 0 (max (μ * kL + c₁ - γ) (γ - (μ * kU + c₁))) := le_max_left _ _
  have hM1 : μ * kL + c₁ - γ ≤ max 0 (max (μ * kL + c₁ - γ) (γ - (μ * kU + c₁))) :=
    le_trans (le_max_left _ _) (le_max_right _ _)
  have hM2 : γ - (μ * kU + c₁) ≤ max 0 (max (μ * kL + c₁ - γ) (γ - (μ * kU + c₁))) :=
    le_trans (le_max_right _ _) (le_max_right _ _)
  rcases hμ.lt_or_eq with hμp | hμ0
  · obtain ⟨Rm, hRm⟩ : ∃ Rm, Rm = (kU - K₀) / q := ⟨_, rfl⟩
    have hR1 := Int.ediv_mul_le (kU - K₀) hq.ne'
    have hR2 := Int.lt_ediv_add_one_mul_self (kU - K₀) hq
    have hRm0 : 0 ≤ Rm := by rw [hRm]; exact Int.ediv_nonneg (by linarith) hq.le
    rw [← hRm] at hR1 hR2
    have hsp : 0 < μ * q := mul_pos hμp hq
    obtain ⟨r, hr⟩ : ∃ r, r = (γ - (μ * K₀ + c₁)) / (μ * q) := ⟨_, rfl⟩
    have hr1' := Int.ediv_mul_le (γ - (μ * K₀ + c₁)) hsp.ne'
    have hr2' := Int.lt_ediv_add_one_mul_self (γ - (μ * K₀ + c₁)) hsp
    rw [← hr] at hr1' hr2'
    have hqR0 : 0 ≤ q * Rm := mul_nonneg hq.le hRm0
    by_cases hneg : r < 0
    · refine ⟨K₀, hK0a, by linarith, hK₀d, ?_⟩
      have hlt : γ - (μ * K₀ + c₁) < 0 := by
        by_contra hc; push Not at hc
        have := Int.ediv_nonneg hc hsp.le
        rw [← hr] at this; linarith
      rw [abs_of_pos (by linarith)]
      have : μ * K₀ ≤ μ * (kL + q) := mul_le_mul_of_nonneg_left (by linarith) hμ
      linarith
    by_cases hbig : Rm < r
    · refine ⟨K₀ + q * Rm, by linarith, by linarith, hcls Rm, ?_⟩
      have h1 : μ * q * (Rm + 1) ≤ μ * q * r := mul_le_mul_of_nonneg_left (Int.add_one_le_iff.mpr hbig) hsp.le
      have h2 : μ * (kU - q) ≤ μ * (K₀ + q * Rm) := mul_le_mul_of_nonneg_left (by linarith) hμ
      rw [abs_of_nonpos (by linarith)]
      linarith
    · push Not at hneg hbig
      have hqr0 : 0 ≤ q * r := mul_nonneg hq.le hneg
      have hqr1 : q * r ≤ q * Rm := mul_le_mul_of_nonneg_left hbig hq.le
      refine ⟨K₀ + q * r, by linarith, by linarith, hcls r, ?_⟩
      rw [abs_le]
      constructor <;> linarith
  · subst hμ0
    refine ⟨K₀, hK0a, by linarith, hK₀d, ?_⟩
    simp only [zero_mul, zero_add] at hM1 hM2 ⊢
    rw [abs_le]; constructor <;> linarith

/-- the same for either sign of `μ` -/
lemma k5a_near {μ c₁ q kL kU K₁ γ : ℤ} (hq : 0 < q) (hk : q ≤ kU - kL) :
    ∃ K, kL ≤ K ∧ K ≤ kU ∧ q ∣ K - K₁ ∧
      |μ * K + c₁ - γ| ≤ max 0 (max (min (μ * kL + c₁) (μ * kU + c₁) - γ)
        (γ - max (μ * kL + c₁) (μ * kU + c₁))) + |μ| * q := by
  rcases le_total 0 μ with hμ | hμ
  · obtain ⟨K, h1, h2, h3, h4⟩ := k5a_near_pos (c₁ := c₁) (K₁ := K₁) (γ := γ) hμ hq hk
    refine ⟨K, h1, h2, h3, ?_⟩
    have a1 : μ * kL ≤ μ * kU := mul_le_mul_of_nonneg_left (by omega) hμ
    have f1 : min (μ * kL + c₁) (μ * kU + c₁) = μ * kL + c₁ := min_eq_left (by linarith)
    have f2 : max (μ * kL + c₁) (μ * kU + c₁) = μ * kU + c₁ := max_eq_right (by linarith)
    rw [f1, f2, abs_of_nonneg hμ]
    exact h4
  · obtain ⟨K, h1, h2, h3, h4⟩ := k5a_near_pos (μ := -μ) (c₁ := -c₁) (K₁ := K₁) (γ := -γ)
      (by linarith) hq hk
    refine ⟨K, h1, h2, h3, ?_⟩
    have a1 : μ * kU ≤ μ * kL := mul_le_mul_of_nonpos_left (by omega) hμ
    have f1 : min (μ * kL + c₁) (μ * kU + c₁) = μ * kU + c₁ := min_eq_right (by linarith)
    have f2 : max (μ * kL + c₁) (μ * kU + c₁) = μ * kL + c₁ := max_eq_left (by linarith)
    rw [f1, f2, abs_of_nonpos hμ]
    have e1 : |μ * K + c₁ - γ| = |-μ * K + -c₁ - -γ| := by
      rw [show -μ * K + -c₁ - -γ = -(μ * K + c₁ - γ) by ring, abs_neg]
    rw [e1]
    have e2 : -μ * kL + -c₁ - -γ = γ - (μ * kL + c₁) := by ring
    have e3 : -γ - (-μ * kU + -c₁) = μ * kU + c₁ - γ := by ring
    rw [e2, e3] at h4
    have e4 : max 0 (max (γ - (μ * kL + c₁)) (μ * kU + c₁ - γ)) =
        max 0 (max (μ * kU + c₁ - γ) (γ - (μ * kL + c₁))) := by rw [max_comm (γ - _)]
    rw [e4] at h4
    linarith

/-- the choice of `k₀` and `C` (ND §4.1): the grid `a·K − b·C` covers `e·ℤ` class by class modulo `q`, and the
continuous part `μ·K` moves over `|μ|·(kU − kL)` -/
lemma k5a_grid {M2 e q μ c₁ kL kU a b : ℤ} (hM : 0 < M2) (he : 0 < e) (hq : 0 < q) (hk : q ≤ kU - kL)
    (hrep : ∀ n : ℤ, ∃ K₁ : ℤ, ∀ K : ℤ, q ∣ K - K₁ → ∃ C : ℤ, a * K - b * C = -(e * n)) :
    ∃ K C : ℤ, kL ≤ K ∧ K ≤ kU ∧
      2 * |M2 * (a * K - b * C) + μ * K + c₁| ≤ max 0 (M2 * e - |μ| * (kU - kL)) + 2 * (|μ| * q) := by
  have hDp : 0 < M2 * e := mul_pos hM he
  obtain ⟨lo, hlo⟩ : ∃ lo, lo = min (μ * kL + c₁) (μ * kU + c₁) := ⟨_, rfl⟩
  obtain ⟨hi, hhi⟩ : ∃ hi, hi = max (μ * kL + c₁) (μ * kU + c₁) := ⟨_, rfl⟩
  have hk0 : (0 : ℤ) < kU - kL := by linarith
  have hlen : hi - lo = |μ| * (kU - kL) := by
    rw [hlo, hhi]
    rcases le_total (μ * kL + c₁) (μ * kU + c₁) with h | h
    · rw [min_eq_left h, max_eq_right h]
      have hμ : 0 ≤ μ := by
        by_contra hc; push Not at hc
        have := mul_neg_of_neg_of_pos hc hk0
        linarith
      rw [abs_of_nonneg hμ]; ring
    · rw [min_eq_right h, max_eq_left h]
      have hμ : μ ≤ 0 := by
        by_contra hc; push Not at hc
        have := mul_pos hc hk0
        linarith
      rw [abs_of_nonpos hμ]; ring
  have hlohi : lo ≤ hi := by rw [hlo, hhi]; exact min_le_max
  have hn1 := Int.ediv_mul_le hi hDp.ne'
  have hn2 := Int.lt_ediv_add_one_mul_self hi hDp
  generalize hi / (M2 * e) = n at hn1 hn2
  -- the grid point `M2·e·n'` and the bound on its distance to `[lo, hi]`
  have hpick : ∃ n' : ℤ, 2 * max 0 (max (lo - M2 * e * n') (M2 * e * n' - hi)) ≤
      max 0 (M2 * e - |μ| * (kU - kL)) := by
    by_cases hA : lo ≤ M2 * e * n
    · refine ⟨n, ?_⟩
      have : max 0 (max (lo - M2 * e * n) (M2 * e * n - hi)) = 0 :=
        max_eq_left (max_le (by linarith) (by linarith))
      rw [this]; simp
    · push Not at hA
      by_cases hB : lo - M2 * e * n ≤ M2 * e * (n + 1) - hi
      · refine ⟨n, ?_⟩
        have : max 0 (max (lo - M2 * e * n) (M2 * e * n - hi)) = lo - M2 * e * n := by
          rw [max_eq_left (by linarith : M2 * e * n - hi ≤ lo - M2 * e * n), max_eq_right (by linarith)]
        rw [this]
        exact le_trans (by linarith) (le_max_right _ _)
      · push Not at hB
        refine ⟨n + 1, ?_⟩
        have : max 0 (max (lo - M2 * e * (n + 1)) (M2 * e * (n + 1) - hi)) = M2 * e * (n + 1) - hi := by
          rw [max_eq_right (by linarith : lo - M2 * e * (n + 1) ≤ M2 * e * (n + 1) - hi),
            max_eq_right (by linarith)]
        rw [this]
        exact le_trans (by linarith) (le_max_right _ _)
  obtain ⟨n', hn'⟩ := hpick
  obtain ⟨K₁, hK₁⟩ := hrep n'
  obtain ⟨K, h1, h2, h3, h4⟩ := k5a_near (μ := μ) (c₁ := c₁) (K₁ := K₁) (γ := M2 * e * n') hq hk
  rw [← hlo, ← hhi] at h4
  obtain ⟨C, hC⟩ := hK₁ K h3
  refine ⟨K, C, h1, h2, ?_⟩
  have e : M2 * (a * K - b * C) + μ * K + c₁ = μ * K + c₁ - M2 * e * n' := by rw [hC]; ring
  rw [e]
  linarith

lemma k5a_two_part {W : ℤ} (hW : Odd W) (e : ℕ) : ¬ (2 : ℤ) ^ (e + 1) ∣ W * 2 ^ e := by
  intro h
  rw [pow_succ, mul_comm ((2 : ℤ) ^ e) 2] at h
  have h2 : (2 : ℤ) ∣ W := (mul_dvd_mul_iff_right (pow_ne_zero e (by norm_num : (2 : ℤ) ≠ 0))).mp h
  exact (Int.not_even_iff_odd.mpr hW) (even_iff_two_dvd.mpr h2)

/-- `|Δ₀| < .69·m²` from the bound of the grid (K5a (a), (d)) -/
lemma k5a_delta0 {m g c q t' K Δ : ℚ} (hm : 0 < m) (hq : 0 < q) (hg : 0 ≤ g) (hc : 0 ≤ c) (ht : 0 ≤ t')
    (hkk : 8 / 100 * m ≤ K)
    (hgr : 2 * q * |Δ| ≤ max 0 (m ^ 2 * (g * c) - m * g * c * t' * K) + 2 * (m * g * c * t' * q))
    (sa : max 0 ((g * c / q - 8 / 100 * (g * c) * t' / q) / 2) + g * c * t' / m < 69 / 100) :
    |Δ| < 69 / 100 * m ^ 2 := by
  generalize hY : (g * c / q - 8 / 100 * (g * c) * t' / q) / 2 = Y at sa
  have hY2 : 2 * q * m ^ 2 * Y = m ^ 2 * (g * c) - 8 / 100 * m ^ 2 * (g * c) * t' := by
    rw [← hY]; field_simp <;> ring
  have hmono : m * g * c * t' * (8 / 100 * m) ≤ m * g * c * t' * K :=
    mul_le_mul_of_nonneg_left hkk (by positivity)
  have hmax : max 0 (m ^ 2 * (g * c) - m * g * c * t' * K) ≤ 2 * q * m ^ 2 * max 0 Y := by
    rw [mul_max_of_nonneg _ _ (by positivity), mul_zero]
    exact max_le_max le_rfl (by linarith)
  have hsa : 2 * q * m ^ 2 * (max 0 Y + g * c * t' / m) < 2 * q * m ^ 2 * (69 / 100) :=
    mul_lt_mul_of_pos_left sa (by positivity)
  have he : 2 * q * m ^ 2 * (g * c * t' / m) = 2 * (m * g * c * t' * q) := by
    field_simp <;> ring
  have h3 : 2 * q * |Δ| < 2 * q * (69 / 100 * m ^ 2) := by linarith
  exact lt_of_mul_lt_mul_left h3 (by positivity)

/-- the room for the arc (7) (K5a (a), (b), (c)) -/
lemma k5a_room {m g N₀ l R : ℕ} {Δ₀ D₁ a₁ a₂ : ℤ} (hm : 0 < m) (hg : 1 ≤ g) (hmN : m = g * N₀)
    (ha₁ : a₁ = ((m + 1) * max 0 (D₁ - Δ₀)) / ((m : ℤ) ^ 2 * g) + 1)
    (ha₂ : a₂ = ((m + 1) * max 0 (Δ₀ + D₁)) / ((m : ℤ) ^ 2 * g) + 1)
    (hD₁0 : 0 ≤ D₁) (hD₁b : (D₁ : ℚ) ≤ 71 / 10000 * (m : ℚ) ^ 2)
    (hΔ₀b : |(Δ₀ : ℚ)| < 69 / 100 * (m : ℚ) ^ 2)
    (sc : (N₀ : ℚ) * (29 / 100) - 8 > 4 * l * R) :
    a₁ + 2 * l * R ≤ N₀ - 1 - a₂ := by
  have hm0 : (0 : ℤ) < m := by exact_mod_cast hm
  have hT0 : (0 : ℤ) < (m : ℤ) ^ 2 * g := by positivity
  have e1 := Int.ediv_mul_le ((m + 1) * max 0 (D₁ - Δ₀)) hT0.ne'
  have e2 := Int.ediv_mul_le ((m + 1) * max 0 (Δ₀ + D₁)) hT0.ne'
  have hsum : max 0 (D₁ - Δ₀) + max 0 (Δ₀ + D₁) ≤ 2 * D₁ + |Δ₀| := by
    rcases le_total 0 Δ₀ with h | h
    · rw [abs_of_nonneg h]
      have : max 0 (D₁ - Δ₀) ≤ D₁ := max_le hD₁0 (by linarith)
      have : max 0 (Δ₀ + D₁) ≤ Δ₀ + D₁ := max_le (by linarith) le_rfl
      linarith
    · rw [abs_of_nonpos h]
      have : max 0 (D₁ - Δ₀) ≤ D₁ - Δ₀ := max_le (by linarith) le_rfl
      have : max 0 (Δ₀ + D₁) ≤ D₁ := max_le hD₁0 (by linarith)
      linarith
  have hmul : ((m : ℤ) + 1) * (max 0 (D₁ - Δ₀) + max 0 (Δ₀ + D₁)) ≤ ((m : ℤ) + 1) * (2 * D₁ + |Δ₀|) :=
    mul_le_mul_of_nonneg_left hsum (by omega)
  have h1 : (a₁ - 1) * ((m : ℤ) ^ 2 * g) + (a₂ - 1) * ((m : ℤ) ^ 2 * g) ≤ ((m : ℤ) + 1) * (2 * D₁ + |Δ₀|) := by
    rw [ha₁, ha₂]; simp only [add_sub_cancel_right]; linarith
  have hq1 : ((a₁ : ℚ) - 1) * ((m : ℚ) ^ 2 * g) + ((a₂ : ℚ) - 1) * ((m : ℚ) ^ 2 * g) ≤
      ((m : ℚ) + 1) * (2 * D₁ + |(Δ₀ : ℚ)|) := by
    have := (Int.cast_le (R := ℚ)).mpr h1
    push_cast at this
    linarith
  have hm' : (0 : ℚ) < m := by exact_mod_cast hm
  have hg' : (1 : ℚ) ≤ g := by exact_mod_cast hg
  have hmq : (m : ℚ) = g * N₀ := by exact_mod_cast hmN
  have hb1 : ((m : ℚ) + 1) * (2 * D₁ + |(Δ₀ : ℚ)|) < ((m : ℚ) + 1) * (7042 / 10000 * (m : ℚ) ^ 2) :=
    mul_lt_mul_of_pos_left (by linarith) (by linarith)
  have hb2 : (((a₁ : ℚ) - 1) + ((a₂ : ℚ) - 1)) * g * (m : ℚ) ^ 2 <
      (7042 / 10000 * ((m : ℚ) + 1)) * (m : ℚ) ^ 2 := by linarith
  have hb3 := lt_of_mul_lt_mul_right hb2 (by positivity)
  have hb4 : ((((a₁ : ℚ) - 1) + ((a₂ : ℚ) - 1)) - 7042 / 10000 * N₀ - 7042 / 10000) * g < 0 := by
    rw [hmq] at hb3; linarith
  have hb5 : (((a₁ : ℚ) - 1) + ((a₂ : ℚ) - 1)) - 7042 / 10000 * N₀ - 7042 / 10000 < 0 := by
    by_contra hc; push Not at hc
    have := mul_nonneg hc (by linarith : (0 : ℚ) ≤ g)
    linarith
  have hlR : (0 : ℚ) ≤ l * R := by positivity
  have hN0q : (0 : ℚ) ≤ N₀ := by positivity
  have : ((a₁ + 2 * l * R : ℤ) : ℚ) ≤ ((N₀ - 1 - a₂ : ℤ) : ℚ) := by
    push_cast; linarith
  exact_mod_cast this

set_option maxHeartbeats 1000000 in
/-- the match for one solution `(j, h)`: the rounding rule (6) with the lift of the arc (7) -/
lemma k5a_match {m x y g c N₀ l P q lam : ℕ} {ε c₀ ρ σ ξ U V cq u₀ z' k₀ C Z H t Δ₀ D₁ a₁ a₂ j h p₀ : ℤ}
    (hm : 0 < m) (hgN : (g : ℤ) * N₀ = m) (hg0 : (0 : ℤ) < g) (hN0 : (0 : ℤ) < N₀) (hNZ : (N₀ : ℤ) = l * P)
    (hρ0 : 0 ≤ ρ) (hρg : ρ < g) (hσ1 : 1 ≤ σ) (hσN : σ ≤ (N₀ : ℤ) - 1)
    (hsq : square m x ε (p₀ + l * h) = g * ((c₀ + (p₀ + l * h) * (y : ℤ) ^ 2) % N₀) + ρ +
      if σ ≤ (c₀ + (p₀ + l * h) * (y : ℤ) ^ 2) % N₀ then 1 else 0)
    (hx3 : (x : ℤ) ^ 3 = g * c * Z) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hQj : c * Z * ((k₀ + q * lam * j) * (k₀ + q * lam * j - 1) / 2) + c * H * lam * j + C =
      ξ + l * (U * (j * (j - 1) / 2) + V * j + cq))
    (hu₀l : (l : ℤ) * u₀ = c₀ + p₀ * (y : ℤ) ^ 2 - ξ)
    (hPd1 : (P : ℤ) ∣ U * (j * (j - 1) / 2) + V * j + cq - (u₀ + h * (y : ℤ) ^ 2))
    (hPd2 : (P : ℤ) ∣ z' - (u₀ + h * (y : ℤ) ^ 2))
    (hw1 : σ + a₁ ≤ ξ + l * z') (hw2 : ξ + l * z' ≤ σ + N₀ - 1 - a₂) (ha₁1 : 1 ≤ a₁) (ha₂1 : 1 ≤ a₂)
    (ha₁ : a₁ = ((m + 1) * max 0 (D₁ - Δ₀)) / ((m : ℤ) ^ 2 * g) + 1)
    (ha₂ : a₂ = ((m + 1) * max 0 (Δ₀ + D₁)) / ((m : ℤ) ^ 2 * g) + 1)
    (hΔb : |(Δ₀ + m * g * c * t * lam * j) - Δ₀| ≤ D₁)
    (hΔ₀ : Δ₀ = m * (g * c * Z) * k₀ + g * c * Z - m ^ 2 * g * C - m ^ 2 * (ρ + 1) + m * g * σ) :
    digit m (phase m x (k₀ + (q : ℤ) * (lam : ℤ) * j) / ((m : ℕ) : ℝ)) = square m x ε (p₀ + (l : ℤ) * h) := by
  have hm0 : (0 : ℤ) < m := by exact_mod_cast hm
  obtain ⟨w, hwd⟩ : ∃ w : ℤ, w = ξ + l * z' := ⟨_, rfl⟩
  rw [← hwd] at hw1 hw2
  obtain ⟨Q, hQdef⟩ : ∃ Q : ℤ, Q = c * Z * ((k₀ + q * lam * j) * (k₀ + q * lam * j - 1) / 2) +
      c * H * lam * j + C := ⟨_, rfl⟩
  have hQw : (N₀ : ℤ) ∣ Q - w := by
    obtain ⟨a1, ha1⟩ := hPd1
    obtain ⟨a2, ha2⟩ := hPd2
    refine ⟨a1 - a2, ?_⟩
    rw [hQdef, hQj, hwd, hNZ]
    linear_combination (l : ℤ) * ha1 - (l : ℤ) * ha2
  have hpw : (N₀ : ℤ) ∣ (c₀ + (p₀ + l * h) * (y : ℤ) ^ 2) - w := by
    obtain ⟨a2, ha2⟩ := hPd2
    refine ⟨-a2, ?_⟩
    rw [hwd, hNZ]
    linear_combination -hu₀l - (l : ℤ) * ha2
  obtain ⟨z, hz⟩ : ∃ z : ℤ, z = Q % N₀ := ⟨_, rfl⟩
  have hz0 : 0 ≤ z := by rw [hz]; exact Int.emod_nonneg _ hN0.ne'
  have hzN : z < N₀ := by rw [hz]; exact Int.emod_lt_of_pos _ hN0
  have hpz : (c₀ + (p₀ + l * h) * (y : ℤ) ^ 2) % N₀ = z := by
    rw [hz]
    have h1 : (c₀ + (p₀ + l * h) * (y : ℤ) ^ 2) ≡ w [ZMOD N₀] := (Int.modEq_iff_dvd.mpr (by
      have := dvd_neg.mpr hpw; rwa [neg_sub] at this))
    have h2 : Q ≡ w [ZMOD N₀] := (Int.modEq_iff_dvd.mpr (by
      have := dvd_neg.mpr hQw; rwa [neg_sub] at this))
    exact h1.trans h2.symm
  have hQz := Int.emod_add_mul_ediv Q N₀
  rw [← hz] at hQz
  -- the lift of `z` is `w`
  have hwlift : w = z + if σ ≤ z then 0 else (N₀ : ℤ) := by
    obtain ⟨b1, hb1⟩ := hQw
    have hwz : w - z = N₀ * (Q / N₀ - b1) := by linarith
    obtain ⟨kk, hkk'⟩ : ∃ kk : ℤ, kk = Q / N₀ - b1 := ⟨_, rfl⟩
    rw [← hkk'] at hwz
    have hk1 : kk ≤ 1 := by
      by_contra hc; push Not at hc
      have : (N₀ : ℤ) * 2 ≤ N₀ * kk := mul_le_mul_of_nonneg_left (by omega) hN0.le
      linarith
    have hk2 : 0 ≤ kk := by
      by_contra hc; push Not at hc
      have : (N₀ : ℤ) * kk ≤ N₀ * (-1) := mul_le_mul_of_nonneg_left (by omega) hN0.le
      linarith
    rcases (show kk = 0 ∨ kk = 1 by omega) with h0 | h1
    · rw [h0, mul_zero] at hwz
      rw [if_pos (by linarith)]; linarith
    · rw [h1, mul_one] at hwz
      rw [if_neg (by linarith)]; linarith
  -- the rounding step
  have hTN : (m : ℤ) ^ 2 * g * N₀ = (m : ℤ) ^ 3 := by rw [mul_assoc, hgN]; ring
  obtain ⟨hlow, hhigh⟩ := k5a_arcAB hm0 (by positivity) hTN hΔb (w := w) (σ := σ)
    (by rw [← ha₁]; linarith) (by rw [← ha₂]; linarith)
  obtain ⟨hA0, hA1⟩ := k5a_A hm0 hgN hg0 hρ0 hρg hσ1 hσN hwlift hlow hhigh
  have hG : (m : ℤ) ^ 3 ∣ (x : ℤ) ^ 3 * F12S.C70.poly m (k₀ + q * lam * j) -
      ((m : ℤ) ^ 2 * (g * z + ρ + 1) - m * g * σ + (Δ₀ + m * g * c * t * lam * j)) := by
    refine ⟨Q / N₀, ?_⟩
    unfold F12S.C70.poly
    rw [hΔ₀, ← hTN]
    linear_combination ((m : ℤ) ^ 2 * ((k₀ + q * lam * j) * (k₀ + q * lam * j - 1) / 2) +
      m * (k₀ + q * lam * j) + 1) * hx3 + (m * g * c * lam * j : ℤ) * hrel - (m : ℤ) ^ 2 * g * hQdef -
      (m : ℤ) ^ 2 * g * hQz
  have hcube := k5a_round hm0 hgN hg0 hz0 hzN hρ0 hρg hG hA0 hA1
  rw [e4_cube_eq hm, hcube, hsq, hpz]

end F12S.R12

#print axioms F12S.R12.k5a_sq
#print axioms F12S.R12.k5a_round
#print axioms F12S.R12.k5a_A
#print axioms F12S.R12.k5a_arcAB
#print axioms F12S.R12.k5a_grid
#print axioms F12S.R12.k5a_delta0
#print axioms F12S.R12.k5a_room
#print axioms F12S.R12.k5a_match
