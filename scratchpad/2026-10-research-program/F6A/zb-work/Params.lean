import F6A.Prefix

/-!
# F6A.Params: facts about the parameters of `k` (BLUEPRINT-F6A §3; PROOF-v1 §1, Lemma 1.1; referees' gaps 1, 3)
Structure facts under `Side k`; size facts for `36 ≤ k`. No digit of any number appears here.
-/

namespace F6A

open Finset

/-- the head inequalities of the length lemma (PROOF Lemma 1.2), by residue of `k` mod 4 -/
def HeadOK (k : ℕ) : Prop :=
  if k % 4 = 1 then 2 ≤ cstar k ∧ (cstar k + 2) ^ 3 ≤ 2 ^ k
  else if k % 4 = 3 then
    (cstar k + 2) ^ 2 ≤ 2 ^ k ∧ 2 ^ (7 * k) ≤ cstar k ^ 3 * pp k ^ 6 ∧ (cstar k + 2) ^ 3 ≤ 2 ^ (2 * k)
  else
    2 ^ (5 * k) ≤ cstar k ^ 2 * pp k ^ 4 ∧ cstar k + 2 ≤ 2 ^ k ∧ 2 ^ (7 * k) ≤ cstar k ^ 3 * pp k ^ 6
      ∧ (cstar k + 2) ^ 3 ≤ 2 ^ (2 * k)

/-- the numerical hypotheses of the count (true for every admissible `k ≥ 36`) -/
structure Big (k : ℕ) : Prop where
  m4 : 4 ∣ mm k
  e2nn : 0 ≤ e2 k
  e0lb : (ss k : ℤ) ≤ e0 k + 30
  e1lb : (ss k : ℤ) ≤ e1 k + 30
  e2lb : (ss k : ℤ) ≤ e2 k + 66
  sz : (mm k : ℤ) * (e0 k + 12 * mm k) + 24 * ss k < pp k
  szS : EE k + 3 * mm k < pp k
  /-- the chain of the eight bands (BLUEPRINT-F6A §6.3) and the absence of carries in third 0 -/
  c2 : bT1hi k < bS0lo k
  c3 : bS0hi k < bT0lo k 1
  c4 : bT0hi k 1 < bT2lo k 1
  c5 : cutA k ≤ bT1hi k
  c6 : cutBlo k ≤ cutBhi k + 3
  c7 : bT0hi k 2 < bT2lo k 2
  c8 : bT2hi k 2 < bS1lo k + pp k
  car : bT0hi k 2 + 3 * v0 k + 3 * mm k + 3 ≤ pp k

/-! ## Structure (every `k` with `Side k`) -/

theorem two_le_pow {k : ℕ} (h : Side k) : 2 ≤ 2 ^ k := by
  have := h.k12
  calc 2 = 2 ^ 1 := by norm_num
    _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) (by omega)

theorem mem_rowsC_lt {k r : ℕ} (hr : r ∈ rowsC k) : r < mm k := by
  unfold rowsC at hr
  rw [Finset.mem_filter, Finset.mem_range] at hr
  exact hr.1


theorem pp_succ (k : ℕ) : pp k + 1 = 2 ^ k := by
  sorry

/-- `p ≡ 0 (mod 3)` for even `k`, `p ≡ 1 (mod 3)` for odd `k`; `p` is odd and prime to 5 when `4 ∤ k` -/
theorem pp_mod {k : ℕ} (hk : 1 ≤ k) :
    pp k % 3 = (if k % 2 = 0 then 0 else 1) ∧ pp k % 2 = 1 ∧ (¬ 4 ∣ k → pp k % 5 ≠ 0) := by
  sorry

/-- the specification of `third`: `3 · third p y ≡ y (mod p)` and `third p y < p`; for `3 ∣ p` the residue of
`y` must be divisible by 3 -/
theorem third_spec {p : ℕ} (hp : 1 ≤ p) (hp3 : p % 3 = 0 ∨ p % 3 = 1) (y : ℤ)
    (hy : p % 3 = 0 → (3 : ℤ) ∣ y % p) :
    3 * (third p y : ℤ) ≡ y [ZMOD p] ∧ third p y < p := by
  sorry

/-- `5 F = p - γ 2^(k-j)` exactly, `F = E + V`, `V < m`, and `γ 2^(k-j) m = 45 b` -/
theorem F_eq {k : ℕ} (h : Side k) :
    mm k * (pp k - 5 * (EE k + VV k)) = 45 * 2 ^ k ∧ 5 * (EE k + VV k) ≤ pp k ∧ VV k < mm k := by
  sorry

theorem m_dvd {k : ℕ} (h : Side k) : 4 ∣ mm k ∧ 40 ≤ mm k := by
  sorry

/-- `J ∈ {1, 2}`, `3 D* = J p - m`, `3 st = m + 2 J p` -/
theorem J_st {k : ℕ} (h : Side k) :
    (JJ k = 1 ∨ JJ k = 2) ∧ 3 * DD k + mm k = JJ k * pp k ∧ 3 * st k = mm k + 2 * JJ k * pp k := by
  sorry

/-- the `e`'s (PROOF Lemma 1.1 (iii), with the referees' corrected ranges) -/
theorem e_facts {k : ℕ} (h : Side k) :
    e0 k % 2 = 1 ∧ e2 k = e0 k - 12 * VV k ∧ e1 k = e0 k - 6 * VV k
      ∧ (ss k : ℤ) + 6 * VV k - 30 ≤ e0 k ∧ (ss k : ℤ) + 12 * VV k - 66 ≤ e0 k
      ∧ e0 k ≤ ss k + 12 * VV k + 5 := by
  sorry

theorem a_bounds {k : ℕ} (h : Side k) :
    16 * pp k ≤ 360 * aa k + 180 ∧ 360 * aa k ≤ 16 * pp k + 900
      ∧ 28 * pp k ≤ 360 * cc k + 180 ∧ 360 * cc k ≤ 28 * pp k + 900 := by
  sorry

/-- ranges of the coefficients of the root -/
theorem coef_range {k : ℕ} (h : Side k) :
    hh k < pp k ∧ 1 ≤ zz k ∧ zz k < pp k ∧ DD k < pp k ∧ ∀ ι, TT k ι < pp k := by
  sorry

/-- **the relation package for the parameters of `k`** (PROOF §1 table and Lemma 1.1 (i), (ii), (iv); both
parities) -/
theorem rel_of_side {k : ℕ} (h : Side k) :
    Rel (pp k) (mm k) (ss k) (hh k) (zz k) (DD k) (JJ k) (kap0 k) (kap2 k) (v0 k) (v2 k) (aa k) (cc k)
      (bet k) (fun ι => (TT k ι : ℤ)) ((2 : ℤ) ^ (k * mm k)) := by
  sorry

/-- `dd k` is the middle intercept of `cube_prefix1`, and `3 d ≡ -3a - 3c + V² - 9s - 3 (mod p)` -/
theorem dd_facts {k : ℕ} (h : Side k) :
    dd k = -(aa k : ℤ) - cc k + 2 - 3 * ss k + (mm k : ℤ) * ((v0 k : ℤ) - v2 k)
        + 3 * ((hh k : ℤ) + zz k) ^ 2 + 3 * ((ss k : ℤ) - 1) * (DD k : ℤ) ^ 2
      ∧ (pp k : ℤ) ∣ 3 * dd k - (-3 * (aa k : ℤ) - 3 * cc k + (VV k : ℤ) ^ 2 - 9 * ss k - 3) := by
  sorry

/-! ## Size (`36 ≤ k`) -/

/-- the two size classes of `m`, by the nine residues of `k` mod 12 (BLUEPRINT-F6A §3.1) -/
theorem z_m_class {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    (mm k ^ 3 ≤ 16 * 2 ^ k ∧ 15360 ≤ mm k) ∨ (mm k ^ 3 ≤ 8 * 2 ^ k ∧ 10240 ≤ mm k) := by
  obtain ⟨q, r, hr, rfl⟩ : ∃ q r, r < 12 ∧ k = 12 * q + r :=
    ⟨k / 12, k % 12, Nat.mod_lt _ (by norm_num), (Nat.div_add_mod k 12).symm⟩
  have hq : 3 ≤ q := by omega
  have hu : 1 ≤ 2 ^ (4 * q - 12) := Nat.one_le_two_pow
  have hd : (12 * q + r) / 12 = q := by omega
  have h4' : (12 * q + r) % 4 = r % 4 := by omega
  have h2' : (12 * q + r) % 2 = r % 2 := by omega
  unfold mm mu jj
  rw [hd, h4', h2']
  have hr4 : r % 4 ≠ 0 := by omega
  interval_cases r <;> simp only [Nat.reduceMod] at h4' h2' hr4 ⊢ <;> (try omega) <;> norm_num
  · -- r = 1
    right
    rw [show 4 * q - 1 = (4 * q - 12) + 11 by omega,
      show 12 * q + 1 = 3 * (4 * q - 12) + 37 by omega, pow_add, pow_add, pow_mul']
    generalize 2 ^ (4 * q - 12) = u at hu ⊢
    have hu3 : 1 ≤ u ^ 3 := Nat.one_le_pow _ _ hu
    constructor <;> nlinarith
  · -- r = 2
    left
    rw [show 4 * q - 2 = (4 * q - 12) + 10 by omega,
      show 12 * q + 2 = 3 * (4 * q - 12) + 38 by omega, pow_add, pow_add, pow_mul']
    generalize 2 ^ (4 * q - 12) = u at hu ⊢
    have hu3 : 1 ≤ u ^ 3 := Nat.one_le_pow _ _ hu
    constructor <;> nlinarith
  · -- r = 3
    left
    rw [show 4 * q = (4 * q - 12) + 12 by omega,
      show 12 * q + 3 = 3 * (4 * q - 12) + 39 by omega, pow_add, pow_add, pow_mul']
    generalize 2 ^ (4 * q - 12) = u at hu ⊢
    have hu3 : 1 ≤ u ^ 3 := Nat.one_le_pow _ _ hu
    constructor <;> nlinarith
  · -- r = 5
    right
    rw [show 4 * q - 1 = (4 * q - 12) + 11 by omega,
      show 12 * q + 5 = 3 * (4 * q - 12) + 41 by omega, pow_add, pow_add, pow_mul']
    generalize 2 ^ (4 * q - 12) = u at hu ⊢
    have hu3 : 1 ≤ u ^ 3 := Nat.one_le_pow _ _ hu
    constructor <;> nlinarith
  · -- r = 6
    right
    rw [show 4 * q - 2 = (4 * q - 12) + 10 by omega,
      show 12 * q + 6 = 3 * (4 * q - 12) + 42 by omega, pow_add, pow_add, pow_mul']
    generalize 2 ^ (4 * q - 12) = u at hu ⊢
    have hu3 : 1 ≤ u ^ 3 := Nat.one_le_pow _ _ hu
    constructor <;> nlinarith
  · -- r = 7
    right
    rw [show 4 * q = (4 * q - 12) + 12 by omega,
      show 12 * q + 7 = 3 * (4 * q - 12) + 43 by omega, pow_add, pow_add, pow_mul']
    generalize 2 ^ (4 * q - 12) = u at hu ⊢
    have hu3 : 1 ≤ u ^ 3 := Nat.one_le_pow _ _ hu
    constructor <;> nlinarith
  · -- r = 9
    right
    rw [show 4 * q - 1 = (4 * q - 12) + 11 by omega,
      show 12 * q + 9 = 3 * (4 * q - 12) + 45 by omega, pow_add, pow_add, pow_mul']
    generalize 2 ^ (4 * q - 12) = u at hu ⊢
    have hu3 : 1 ≤ u ^ 3 := Nat.one_le_pow _ _ hu
    constructor <;> nlinarith
  · -- r = 10
    right
    rw [show 4 * q - 2 = (4 * q - 12) + 10 by omega,
      show 12 * q + 10 = 3 * (4 * q - 12) + 46 by omega, pow_add, pow_add, pow_mul']
    generalize 2 ^ (4 * q - 12) = u at hu ⊢
    have hu3 : 1 ≤ u ^ 3 := Nat.one_le_pow _ _ hu
    constructor <;> nlinarith
  · -- r = 11
    right
    rw [show 4 * q = (4 * q - 12) + 12 by omega,
      show 12 * q + 11 = 3 * (4 * q - 12) + 47 by omega, pow_add, pow_add, pow_mul']
    generalize 2 ^ (4 * q - 12) = u at hu ⊢
    have hu3 : 1 ≤ u ^ 3 := Nat.one_le_pow _ _ hu
    constructor <;> nlinarith

theorem z_jj_le {k : ℕ} : jj k ≤ 4 * (k / 12) := by unfold jj; exact Nat.sub_le _ _

/-- `γ 2^(k-j) m = 45 b` -/
theorem z_gam_mm {k : ℕ} (hk : 36 ≤ k) : gam k * 2 ^ (k - jj k) * mm k = 45 * 2 ^ k := by
  have hj : jj k ≤ k := z_jj_le.trans (by omega)
  have h2 : 2 ^ (k - jj k) * 2 ^ jj k = 2 ^ k := by rw [← pow_add]; congr 1; omega
  unfold mm
  have hgm : gam k * mu k = 45 := by unfold gam mu; split_ifs <;> norm_num
  calc gam k * 2 ^ (k - jj k) * (mu k * 2 ^ jj k) = (gam k * mu k) * (2 ^ (k - jj k) * 2 ^ jj k) := by ring
    _ = 45 * 2 ^ k := by rw [hgm, h2]

theorem z_cstar_pow (k : ℕ) : cstar k ^ 5 ≤ 2 ^ (k * tnum k) := by
  unfold cstar
  exact Nat.findGreatest_spec (P := fun c => c ^ 5 ≤ 2 ^ (k * tnum k)) (m := 0) (Nat.zero_le _) (by simp)

/-- existence of the canonical member and the side conditions for every admissible `k ≥ 36`
(referee A gap 1; referee B gaps 1, 3) -/
theorem side_of_ge {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : Side k := by
  have hp : pp k + 1 = 2 ^ k := by
    unfold pp; have := Nat.one_le_two_pow (n := k); omega
  have hGm := z_gam_mm hk
  have hcl := z_m_class hk h4
  have hm1 : 10240 ≤ mm k := by rcases hcl with h | h <;> omega
  have hm3 : mm k ^ 3 ≤ 16 * 2 ^ k := by rcases hcl with h | h <;> omega
  have hm2 : 104857600 * mm k ≤ 16 * 2 ^ k := by
    have : 104857600 * mm k ≤ mm k ^ 3 := by
      have := Nat.mul_le_mul hm1 hm1
      calc 104857600 * mm k = (10240 * 10240) * mm k := by norm_num
        _ ≤ (mm k * mm k) * mm k := Nat.mul_le_mul_right _ this
        _ = mm k ^ 3 := by ring
    omega
  have hG1 : 10240 * (gam k * 2 ^ (k - jj k)) ≤ 45 * 2 ^ k := by
    rw [← hGm, mul_comm (10240 : ℕ)]; exact Nat.mul_le_mul_left _ hm1
  have hG15 : 15 ≤ gam k * 2 ^ (k - jj k) := by
    have h3 : 3 ≤ gam k := by unfold gam; split_ifs <;> norm_num
    have h8 : 2 ^ 3 ≤ 2 ^ (k - jj k) :=
      Nat.pow_le_pow_right (by norm_num) (by have := @z_jj_le k; omega)
    calc 15 ≤ 3 * 2 ^ 3 := by norm_num
      _ ≤ gam k * 2 ^ (k - jj k) := Nat.mul_le_mul h3 h8
  have hcs : cstar k < 2 ^ (k - 1) := by
    by_contra hcon
    have h1 : (2 ^ (k - 1)) ^ 5 ≤ 2 ^ (k * tnum k) :=
      (Nat.pow_le_pow_left (not_lt.mp hcon) 5).trans (z_cstar_pow k)
    have ht : tnum k ≤ 3 := by unfold tnum; split_ifs <;> norm_num
    have h2 : 2 ^ (k * tnum k) < (2 ^ (k - 1)) ^ 5 := by
      rw [← pow_mul]; exact Nat.pow_lt_pow_right (by norm_num) (by have := Nat.mul_le_mul_left k ht; omega)
    omega
  have hB2 : 2 ^ k = 2 * 2 ^ (k - 1) := by rw [← pow_succ']; congr 1; omega
  have hFF : 5 * FF k ≤ pp k - gam k * 2 ^ (k - jj k)
      ∧ pp k - gam k * 2 ^ (k - jj k) < 5 * FF k + 5 := by unfold FF; omega
  have hEF : ss k * mm k ≤ FF k := Nat.div_mul_le_self _ _
  have hsF : ss k ≤ FF k := Nat.div_le_self _ _
  have hVm : VV k < mm k := Nat.mod_lt _ (by omega)
  refine ⟨by omega, h4, by omega, ?_, ?_, ?_, ?_, ?_⟩
  · unfold ss; rw [Nat.le_div_iff_mul_le (by omega)]; omega
  · unfold v0; dsimp only; split_ifs <;> omega
  · unfold v2 v0; dsimp only; split_ifs <;> omega
  · unfold EE LL; omega
  · omega

/-- `m³ = (μ³ / 2^δ) b` with nine values of the ratio; two classes suffice -/
theorem m_class {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    (mm k ^ 3 ≤ 16 * 2 ^ k ∧ 15360 ≤ mm k) ∨ (mm k ^ 3 ≤ 8 * 2 ^ k ∧ 10240 ≤ mm k) :=
  z_m_class hk h4

/-- the size facts in abstract form -/
theorem z_size_core (p m q s V v0 v2 e0 e1 e2 a c X E : ℤ)
    (hq : m = 4 * q) (hm : 10240 ≤ m) (hm3 : m ^ 3 ≤ 16 * (p + 1))
    (hX : m * X = 45 * (p + 1)) (hX0 : 0 ≤ X) (hFE : 5 * (E + V) + X = p)
    (hE : E = s * m) (hs : 0 ≤ s) (hV : 0 ≤ V) (hVm : V < m)
    (hv2 : v2 = v0 - V) (he0 : e0 = 12 * v0 - p) (he2 : e2 = e0 - 12 * V) (he1 : e1 = e0 - 6 * V)
    (hl1 : s + 6 * V - 30 ≤ e0) (hl2 : s + 12 * V - 66 ≤ e0) (hu : e0 ≤ s + 12 * V + 5)
    (ha1 : 16 * p ≤ 360 * a + 180) (ha2 : 360 * a ≤ 16 * p + 900)
    (hc1 : 28 * p ≤ 360 * c + 180) (hc2 : 360 * c ≤ 28 * p + 900) :
    0 ≤ e2 ∧ s ≤ e0 + 30 ∧ s ≤ e1 + 30 ∧ s ≤ e2 + 66
    ∧ m * (e0 + 12 * m) + 24 * s < p ∧ E + 3 * m < p
    ∧ p - 3 * a - 3 * c + V ^ 2 - 6 * s - 3 - 3 * (v0 + v2) < 2 * v0
    ∧ 2 * v0 + E + 2 * m < 3 * a + 3 * v0 - 6 * s
    ∧ 3 * a + 3 * v0 + q * (e0 + 6 * m) < 3 * c + 3 * v2
    ∧ E - 2 * v2 + 1 ≤ p - 3 * a - 3 * c + V ^ 2 - 6 * s - 3 - 3 * (v0 + v2)
    ∧ 3 * c + 3 * v2 + 3 * s + q * (e2 + 6 * m) + 1 ≤ 3 * a + 6 * v0 - 6 * s - 4 + 3
    ∧ 3 * a + 6 * v0 + q * (e0 + 6 * m) < 3 * c + 6 * v2
    ∧ 3 * c + 6 * v2 + 3 * s + q * (e2 + 6 * m) < -2 * v2 - 2 * m + p
    ∧ 3 * a + 6 * v0 + q * (e0 + 6 * m) + 3 * v0 + 3 * m + 3 ≤ p := by
  have hm0 : 0 ≤ m := by linarith
  have hq0 : 0 ≤ q := by linarith
  have d0 : 10240 * (m * m) ≤ m * (m * m) := mul_le_mul_of_nonneg_right hm (by positivity)
  have d1 : 640 * (m * m) ≤ p + 1 := by nlinarith
  have d1' : 10240 * m ≤ m * m := by nlinarith
  have d2 : 6553600 * m ≤ p + 1 := by nlinarith
  have dX : 10240 * X ≤ 45 * (p + 1) := by nlinarith
  have dE : 10240 * s ≤ E := by rw [hE]; nlinarith
  have d3 : 51200 * s ≤ p := by linarith
  have d4 : 66 ≤ s := by
    by_contra hcon
    have : E ≤ 65 * m := by rw [hE]; nlinarith
    linarith
  have dVV : V * V ≤ m * m := by nlinarith
  have dV2 : 0 ≤ V ^ 2 := sq_nonneg V
  have dqe0 : q * e0 ≤ q * (s + 12 * V + 5) := mul_le_mul_of_nonneg_left hu hq0
  have dqe2 : q * e2 ≤ q * (s + 5) := mul_le_mul_of_nonneg_left (by linarith) hq0
  have dqV : q * V ≤ q * m := mul_le_mul_of_nonneg_left hVm.le hq0
  have dme0 : m * e0 ≤ m * (s + 12 * V + 5) := mul_le_mul_of_nonneg_left hu hm0
  have dmV : m * V ≤ m * m := mul_le_mul_of_nonneg_left hVm.le hm0
  subst hq
  refine ⟨by linarith, by linarith, by linarith, by linarith, ?_, by linarith, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · linarith
  · linarith
  · linarith
  · linarith
  · linarith
  · linarith
  · linarith
  · linarith
  · linarith

/-- the hypotheses of `z_size_core` for the parameters of `k` -/
theorem z_size_hyps {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : ∃ q X : ℤ,
    (mm k : ℤ) = 4 * q ∧ ((mm k / 4 : ℕ) : ℤ) = q ∧ ((mm k / 2 : ℕ) : ℤ) = 2 * q
    ∧ (((mm k : ℤ) ^ 3 ≤ 16 * ((pp k : ℤ) + 1) ∧ 15360 ≤ (mm k : ℤ))
      ∨ ((mm k : ℤ) ^ 3 ≤ 8 * ((pp k : ℤ) + 1) ∧ 10240 ≤ (mm k : ℤ)))
    ∧ 10240 ≤ (mm k : ℤ) ∧ (mm k : ℤ) ^ 3 ≤ 16 * ((pp k : ℤ) + 1)
    ∧ (mm k : ℤ) * X = 45 * ((pp k : ℤ) + 1) ∧ 0 ≤ X ∧ 5 * ((EE k : ℤ) + VV k) + X = pp k
    ∧ (EE k : ℤ) = ss k * mm k ∧ (VV k : ℤ) < mm k
    ∧ (v2 k : ℤ) = v0 k - VV k ∧ e0 k = 12 * (v0 k : ℤ) - pp k
    ∧ e2 k = e0 k - 12 * VV k ∧ e1 k = e0 k - 6 * VV k
    ∧ (ss k : ℤ) + 6 * VV k - 30 ≤ e0 k ∧ (ss k : ℤ) + 12 * VV k - 66 ≤ e0 k
    ∧ e0 k ≤ ss k + 12 * VV k + 5
    ∧ 16 * (pp k : ℤ) ≤ 360 * aa k + 180 ∧ 360 * (aa k : ℤ) ≤ 16 * pp k + 900
    ∧ 28 * (pp k : ℤ) ≤ 360 * cc k + 180 ∧ 360 * (cc k : ℤ) ≤ 28 * pp k + 900
    ∧ ((2 : ℤ) ^ k = pp k + 1) := by
  have hS := side_of_ge hk h4
  obtain ⟨hF1, hF2, hF3⟩ := F_eq hS
  obtain ⟨-, he2, he1, hl1, hl2, hu⟩ := e_facts hS
  obtain ⟨ha1, ha2, hc1, hc2⟩ := a_bounds hS
  obtain ⟨q, hq⟩ := (m_dvd hS).1
  have hp : pp k + 1 = 2 ^ k := by
    unfold pp; have := Nat.one_le_two_pow (n := k); omega
  have hcl := z_m_class hk h4
  rw [← hp] at hF1 hcl
  refine ⟨q, ((pp k - 5 * (EE k + VV k) : ℕ) : ℤ), by rw [hq]; push_cast; ring, ?_, ?_, ?_, ?_, ?_,
    ?_, by positivity, ?_, by unfold EE; push_cast; ring, by exact_mod_cast hF3, ?_, rfl, he2, he1,
    hl1, hl2, hu, by exact_mod_cast ha1, by exact_mod_cast ha2, by exact_mod_cast hc1,
    by exact_mod_cast hc2, by exact_mod_cast hp.symm⟩
  · rw [hq, Nat.mul_div_cancel_left _ (by norm_num)]
  · rw [hq, show 4 * q = 2 * (2 * q) by ring, Nat.mul_div_cancel_left _ (by norm_num)]; push_cast; ring
  · exact_mod_cast hcl
  · rcases hcl with h | h <;> exact_mod_cast (by omega : 10240 ≤ mm k)
  · rcases hcl with h | h <;> exact_mod_cast (by omega : mm k ^ 3 ≤ 16 * (pp k + 1))
  · exact_mod_cast hF1
  · rw [Nat.cast_sub hF2]; push_cast; ring
  · unfold v2; rw [Nat.cast_sub hS.Vv]

theorem big_of_ge {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : Big k := by
  obtain ⟨q, X, hq, hq4, -, -, hm, hm3, hX, hX0, hFE, hE, hVm, hv2, he0, he2, he1, hl1, hl2, hu,
    ha1, ha2, hc1, hc2, -⟩ := z_size_hyps hk h4
  obtain ⟨c0, c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13⟩ :=
    z_size_core (pp k) (mm k) q (ss k) (VV k) (v0 k) (v2 k) (e0 k) (e1 k) (e2 k) (aa k) (cc k) X (EE k)
      hq hm hm3 hX hX0 hFE hE (by positivity) (by positivity) hVm hv2 he0 he2 he1 hl1 hl2 hu
      ha1 ha2 hc1 hc2
  refine ⟨(m_dvd (side_of_ge hk h4)).1, c0, c1, c2, c3, c4, by exact_mod_cast c5, ?_, ?_, ?_, ?_, ?_,
    ?_, ?_, ?_⟩
  · unfold bT1hi bS0lo; linarith
  · unfold bS0hi bT0lo; push_cast; linarith
  · unfold bT0hi bT2lo; rw [hq4]; push_cast; linarith
  · unfold cutA bS1hi bT1hi; linarith
  · unfold cutBlo cutBhi bT2hi bT0lo; rw [hq4]; push_cast; linarith
  · unfold bT0hi bT2lo; rw [hq4]; push_cast; linarith
  · unfold bT2hi bS1lo; rw [hq4]; push_cast; linarith
  · unfold bT0hi; rw [hq4]; push_cast; linarith

/-- `2 ^ e ≤ c* < 2 ^ (e + 1)` with `e = ⌊k t / 5⌋` -/
theorem z_cstar_bounds {k : ℕ} (ht : tnum k ≤ 3) :
    2 ^ (k * tnum k / 5) ≤ cstar k ∧ cstar k + 2 ≤ 2 ^ (k * tnum k / 5 + 2) := by
  constructor
  · unfold cstar
    apply Nat.le_findGreatest
    · exact Nat.pow_le_pow_right (by norm_num) (by have := Nat.mul_le_mul_left k ht; omega)
    · show (2 ^ (k * tnum k / 5)) ^ 5 ≤ 2 ^ (k * tnum k)
      rw [← pow_mul]; exact Nat.pow_le_pow_right (by norm_num) (by omega)
  · have hlt : cstar k < 2 ^ (k * tnum k / 5 + 1) := by
      by_contra hcon
      have h1 := (Nat.pow_le_pow_left (not_lt.mp hcon) 5).trans (z_cstar_pow k)
      rw [← pow_mul] at h1
      have := (Nat.pow_le_pow_iff_right (by norm_num : 1 < 2)).mp h1
      omega
    have : 2 ^ (k * tnum k / 5 + 2) = 2 * 2 ^ (k * tnum k / 5 + 1) := by rw [← pow_succ']
    have : 1 ≤ 2 ^ (k * tnum k / 5 + 1) := Nat.one_le_two_pow
    omega

theorem head_of_ge {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : HeadOK k := by
  have ht : tnum k ≤ 3 := by unfold tnum; split_ifs <;> norm_num
  obtain ⟨hlo, hhi⟩ := z_cstar_bounds ht
  have hp : 2 ^ (k - 1) ≤ pp k := by
    have : 2 ^ k = 2 * 2 ^ (k - 1) := by rw [← pow_succ']; congr 1; omega
    unfold pp; omega
  unfold HeadOK
  generalize hc : cstar k = c at hlo hhi ⊢
  generalize he : k * tnum k / 5 = e at hlo hhi
  have cube : ∀ n, (c + 2) ^ n ≤ 2 ^ ((e + 2) * n) := fun n => by
    rw [pow_mul]; exact Nat.pow_le_pow_left hhi n
  have low : ∀ x y, 2 ^ (x * e + y * (k - 1)) ≤ c ^ x * pp k ^ y := fun x y => by
    rw [pow_add, pow_mul', pow_mul']
    exact Nat.mul_le_mul (Nat.pow_le_pow_left hlo x) (Nat.pow_le_pow_left hp y)
  have mono : ∀ {x y : ℕ}, x ≤ y → 2 ^ x ≤ 2 ^ y := fun h => Nat.pow_le_pow_right (by norm_num) h
  by_cases h1 : k % 4 = 1
  · have : tnum k = 1 := by unfold tnum; simp [h1]
    rw [this] at he
    simp only [h1, ↓reduceIte]
    refine ⟨le_trans ?_ hlo, (cube 3).trans (mono (y := k) (by omega))⟩
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ e := mono (by omega)
  by_cases h3 : k % 4 = 3
  · have : tnum k = 2 := by unfold tnum; simp [h3]
    rw [this] at he
    simp only [h1, h3, ↓reduceIte]
    exact ⟨(cube 2).trans (mono (y := k) (by omega)),
      (mono (y := 3 * e + 6 * (k - 1)) (by omega)).trans (low 3 6),
      (cube 3).trans (mono (y := 2 * k) (by omega))⟩
  · have h2 : k % 4 = 2 := by omega
    have : tnum k = 3 := by unfold tnum; simp [h2]
    rw [this] at he
    simp only [h1, h3, ↓reduceIte]
    refine ⟨(mono (y := 2 * e + 4 * (k - 1)) (by omega)).trans (low 2 4), ?_,
      (mono (y := 3 * e + 6 * (k - 1)) (by omega)).trans (low 3 6),
      (cube 3).trans (mono (y := 2 * k) (by omega))⟩
    calc c + 2 ≤ (c + 2) ^ 1 := by rw [pow_one]
      _ ≤ 2 ^ k := (cube 1).trans (mono (y := k) (by omega))

/-- the three cut losses in abstract form -/
theorem z_lam_core (p m q s V v0 v2 e0 e1 e2 a c X E : ℤ)
    (hq : m = 4 * q) (hm : 10240 ≤ m) (hm3 : m ^ 3 ≤ 16 * (p + 1))
    (hX : m * X = 45 * (p + 1)) (hX0 : 0 ≤ X) (hFE : 5 * (E + V) + X = p)
    (hE : E = s * m) (hs : 0 ≤ s) (hV : 0 ≤ V) (hVm : V < m)
    (hv2 : v2 = v0 - V) (he0 : e0 = 12 * v0 - p) (he2 : e2 = e0 - 12 * V) (he1 : e1 = e0 - 6 * V)
    (hl1 : s + 6 * V - 30 ≤ e0) (hl2 : s + 12 * V - 66 ≤ e0) (hu : e0 ≤ s + 12 * V + 5)
    (ha1 : 16 * p ≤ 360 * a + 180) (ha2 : 360 * a ≤ 16 * p + 900)
    (hc1 : 28 * p ≤ 360 * c + 180) (hc2 : 360 * c ≤ 28 * p + 900) :
    3 * ((E - 2 * v2 + 1) - (p - 3 * a - 3 * c + V ^ 2 - 9 * s - 3 - 3 * (v0 + v2)
        - 2 * q * (e1 + 6 * m))) ≤ 15 * m ^ 2 + 28 * s + 12 * m + 63
    ∧ 4 * ((3 * c + 3 * v2 + 3 * s + q * (e2 + 6 * m) + 1) - (p - 3 * a - 3 * c + V ^ 2 - 9 * s - 3
        - 2 * q * (e1 + 6 * m))) ≤ 26 * m ^ 2 + 49 * s + 15 * m + 112
    ∧ p - 3 * a - 3 * c + V ^ 2 - 6 * s - 6 - (3 * a + 6 * v0 - 6 * s - 4) ≤ m ^ 2 := by
  have hm0 : 0 ≤ m := by linarith
  have hq0 : 0 ≤ q := by linarith
  have d0 : 10240 * (m * m) ≤ m * (m * m) := mul_le_mul_of_nonneg_right hm (by positivity)
  have d1 : 640 * (m * m) ≤ p + 1 := by nlinarith
  have d1' : 10240 * m ≤ m * m := by nlinarith
  have d2 : 6553600 * m ≤ p + 1 := by nlinarith
  have dX : 10240 * X ≤ 45 * (p + 1) := by nlinarith
  have dE : 10240 * s ≤ E := by rw [hE]; nlinarith
  have d4 : 66 ≤ s := by
    by_contra hcon
    have : E ≤ 65 * m := by rw [hE]; nlinarith
    linarith
  have dVV : V * V ≤ m * m := by nlinarith
  have dV2 : 0 ≤ V ^ 2 := sq_nonneg V
  have dqe1 : q * e1 ≤ q * (s + 6 * V + 5) := mul_le_mul_of_nonneg_left (by linarith) hq0
  have dqe2 : q * e2 ≤ q * (s + 5) := mul_le_mul_of_nonneg_left (by linarith) hq0
  have dmix : 0 ≤ (m - V) * (2 * m - V) := mul_nonneg (by linarith) (by linarith)
  subst hq
  refine ⟨?_, ?_, ?_⟩
  · linarith
  · linarith
  · linarith

/-- the loss at the three cuts -/
theorem Lam_le {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    2 * Lam k ≤ 25 * mm k ^ 2 + 44 * ss k + 16 * mm k + 140 := by
  obtain ⟨q, X, hq, hq4, hq2, -, hm, hm3, hX, hX0, hFE, hE, hVm, hv2, he0, he2, he1, hl1, hl2, hu,
    ha1, ha2, hc1, hc2, -⟩ := z_size_hyps hk h4
  obtain ⟨t1, t2, t3⟩ :=
    z_lam_core (pp k) (mm k) q (ss k) (VV k) (v0 k) (v2 k) (e0 k) (e1 k) (e2 k) (aa k) (cc k) X (EE k)
      hq hm hm3 hX hX0 hFE hE (by positivity) (by positivity) hVm hv2 he0 he2 he1 hl1 hl2 hu
      ha1 ha2 hc1 hc2
  have u1 : 3 * (cutA k - lowT1 k 1) ≤ 15 * (mm k : ℤ) ^ 2 + 28 * ss k + 12 * mm k + 63 := by
    unfold cutA bS1hi lowT1; rw [hq2]; push_cast; linarith
  have u2 : 4 * (cutBlo k - lowT1 k 0) ≤ 26 * (mm k : ℤ) ^ 2 + 49 * ss k + 15 * mm k + 112 := by
    unfold cutBlo bT2hi lowT1; rw [hq2, hq4]; push_cast; linarith
  have u3 : (pp k : ℤ) - 3 * aa k - 3 * cc k + (VV k : ℤ) ^ 2 - 6 * ss k - 6 - cutBhi k
      ≤ (mm k : ℤ) ^ 2 := by
    unfold cutBhi bT0lo; push_cast; linarith
  have hs : (0 : ℤ) ≤ ss k := by positivity
  have hm0 : (0 : ℤ) ≤ mm k := by positivity
  have hm2 : (0 : ℤ) ≤ (mm k : ℤ) ^ 2 := by positivity
  zify
  unfold Lam
  push_cast
  simp only [Int.toNat_eq_max]
  generalize cutA k - lowT1 k 1 = x1 at u1 ⊢
  generalize cutBlo k - lowT1 k 0 = x2 at u2 ⊢
  generalize (pp k : ℤ) - 3 * aa k - 3 * cc k + (VV k : ℤ) ^ 2 - 6 * ss k - 6 - cutBhi k = x3 at u3 ⊢
  rcases max_cases x1 0 with ⟨h1, _⟩ | ⟨h1, _⟩ <;> rcases max_cases x2 0 with ⟨h2, _⟩ | ⟨h2, _⟩ <;>
    rcases max_cases x3 0 with ⟨h3, _⟩ | ⟨h3, _⟩ <;> rw [h1, h2, h3] <;> linarith

/-- the final inequality in abstract form -/
theorem z_final_core (p m s V X E Λ : ℤ) (hm : 10240 ≤ m)
    (hcl : (m ^ 3 ≤ 16 * (p + 1) ∧ 15360 ≤ m) ∨ (m ^ 3 ≤ 8 * (p + 1) ∧ 10240 ≤ m))
    (hX : m * X = 45 * (p + 1)) (hX0 : 0 ≤ X) (hFE : 5 * (E + V) + X = p)
    (hE : E = s * m) (hs : 0 ≤ s) (hV : 0 ≤ V) (hVm : V < m)
    (hL : 2 * Λ ≤ 25 * m ^ 2 + 44 * s + 16 * m + 140) :
    3 * (p + 1) + 12 * Λ + 564 * s ≤ 16 * E := by
  have hm0 : 0 < m := by linarith
  have dsX : 225 * s < X := by
    have : (225 * s) * m < X * m := by nlinarith
    exact lt_of_mul_lt_mul_right this hm0.le
  have d1' : 10240 * m ≤ m * m := by nlinarith
  rcases hcl with ⟨h3, h15⟩ | ⟨h3, h10⟩
  · have dmX : 45 * (m * m) ≤ 16 * X := by
      have : m * (45 * (m * m)) ≤ m * (16 * X) := by nlinarith
      exact le_of_mul_le_mul_left this hm0
    have dX : 15360 * X ≤ 45 * (p + 1) := by nlinarith
    nlinarith
  · have dmX : 45 * (m * m) ≤ 8 * X := by
      have : m * (45 * (m * m)) ≤ m * (8 * X) := by nlinarith
      exact le_of_mul_le_mul_left this hm0
    have dX : 10240 * X ≤ 45 * (p + 1) := by nlinarith
    nlinarith

/-- **the final inequality** -/
theorem final_ineq {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    3 * 2 ^ k + 12 * Lam k + 564 * ss k ≤ 16 * (ss k * mm k) := by
  obtain ⟨q, X, -, -, -, hcl, hm, -, hX, hX0, hFE, hE, hVm, -, -, -, -, -, -, -,
    -, -, -, -, hB⟩ := z_size_hyps hk h4
  have hL : 2 * (Lam k : ℤ) ≤ 25 * (mm k : ℤ) ^ 2 + 44 * ss k + 16 * mm k + 140 := by
    exact_mod_cast Lam_le hk h4
  have := z_final_core (pp k) (mm k) (ss k) (VV k) X (EE k) (Lam k) hm hcl hX hX0 hFE hE
    (by positivity) (by positivity) hVm hL
  zify
  rw [hB, ← hE]
  exact this

end F6A
