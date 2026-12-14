import F6A.Defs

namespace F6A

/-- `k = 12 q + r` with `q ≥ 3`: the powers in terms of `u = 2 ^ (4 q - 12)` -/
theorem pow_split_12 {q r : ℕ} (hq : 3 ≤ q) (ε : ℕ) (hε : ε ≤ 12) :
    2 ^ (4 * q - ε) = 2 ^ (4 * q - 12) * 2 ^ (12 - ε)
      ∧ 2 ^ (12 * q + r) = (2 ^ (4 * q - 12)) ^ 3 * 2 ^ (36 + r) := by
  constructor
  · rw [← pow_add]; congr 1; omega
  · rw [← pow_mul, ← pow_add]; congr 1; omega

theorem m_class {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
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

theorem jj_le {k : ℕ} : jj k ≤ 4 * (k / 12) := by unfold jj; exact Nat.sub_le _ _

/-- `γ 2^(k-j) m = 45 b` -/
theorem gam_mm {k : ℕ} (hk : 36 ≤ k) : gam k * 2 ^ (k - jj k) * mm k = 45 * 2 ^ k := by
  have hj : jj k ≤ k := jj_le.trans (by omega)
  have h2 : 2 ^ (k - jj k) * 2 ^ jj k = 2 ^ k := by rw [← pow_add]; congr 1; omega
  unfold mm
  have hgm : gam k * mu k = 45 := by unfold gam mu; split_ifs <;> norm_num
  calc gam k * 2 ^ (k - jj k) * (mu k * 2 ^ jj k) = (gam k * mu k) * (2 ^ (k - jj k) * 2 ^ jj k) := by ring
    _ = 45 * 2 ^ k := by rw [hgm, h2]

theorem cstar_pow (k : ℕ) : cstar k ^ 5 ≤ 2 ^ (k * tnum k) := by
  unfold cstar
  exact Nat.findGreatest_spec (P := fun c => c ^ 5 ≤ 2 ^ (k * tnum k)) (m := 0) (Nat.zero_le _) (by simp)

theorem side_of_ge {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : Side k := by
  have hp : pp k + 1 = 2 ^ k := by
    unfold pp; have := Nat.one_le_two_pow (n := k); omega
  have hGm := gam_mm hk
  have hcl := m_class hk h4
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
      Nat.pow_le_pow_right (by norm_num) (by have := @jj_le k; omega)
    calc 15 ≤ 3 * 2 ^ 3 := by norm_num
      _ ≤ gam k * 2 ^ (k - jj k) := Nat.mul_le_mul h3 h8
  have hcs : cstar k < 2 ^ (k - 1) := by
    by_contra hcon
    have h1 : (2 ^ (k - 1)) ^ 5 ≤ 2 ^ (k * tnum k) :=
      (Nat.pow_le_pow_left (not_lt.mp hcon) 5).trans (cstar_pow k)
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

/-- the head inequalities of the length lemma (PROOF Lemma 1.2), by residue of `k` mod 4 -/
def HeadOK (k : ℕ) : Prop :=
  if k % 4 = 1 then 2 ≤ cstar k ∧ (cstar k + 2) ^ 3 ≤ 2 ^ k
  else if k % 4 = 3 then
    (cstar k + 2) ^ 2 ≤ 2 ^ k ∧ 2 ^ (7 * k) ≤ cstar k ^ 3 * pp k ^ 6 ∧ (cstar k + 2) ^ 3 ≤ 2 ^ (2 * k)
  else
    2 ^ (5 * k) ≤ cstar k ^ 2 * pp k ^ 4 ∧ cstar k + 2 ≤ 2 ^ k ∧ 2 ^ (7 * k) ≤ cstar k ^ 3 * pp k ^ 6
      ∧ (cstar k + 2) ^ 3 ≤ 2 ^ (2 * k)

/-- `2 ^ e ≤ c* < 2 ^ (e + 1)` with `e = ⌊k t / 5⌋` -/
theorem cstar_bounds {k : ℕ} (ht : tnum k ≤ 3) :
    2 ^ (k * tnum k / 5) ≤ cstar k ∧ cstar k + 2 ≤ 2 ^ (k * tnum k / 5 + 2) := by
  constructor
  · unfold cstar
    apply Nat.le_findGreatest
    · exact Nat.pow_le_pow_right (by norm_num) (by have := Nat.mul_le_mul_left k ht; omega)
    · show (2 ^ (k * tnum k / 5)) ^ 5 ≤ 2 ^ (k * tnum k)
      rw [← pow_mul]; exact Nat.pow_le_pow_right (by norm_num) (by omega)
  · have hlt : cstar k < 2 ^ (k * tnum k / 5 + 1) := by
      by_contra hcon
      have h1 := (Nat.pow_le_pow_left (not_lt.mp hcon) 5).trans (cstar_pow k)
      rw [← pow_mul] at h1
      have := (Nat.pow_le_pow_iff_right (by norm_num : 1 < 2)).mp h1
      omega
    have : 2 ^ (k * tnum k / 5 + 2) = 2 * 2 ^ (k * tnum k / 5 + 1) := by rw [← pow_succ']
    have : 1 ≤ 2 ^ (k * tnum k / 5 + 1) := Nat.one_le_two_pow
    omega

theorem head_of_ge {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : HeadOK k := by
  have ht : tnum k ≤ 3 := by unfold tnum; split_ifs <;> norm_num
  obtain ⟨hlo, hhi⟩ := cstar_bounds ht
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

end F6A
