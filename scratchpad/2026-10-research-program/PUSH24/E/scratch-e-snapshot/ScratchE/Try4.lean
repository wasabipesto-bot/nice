import ScratchE.Try1
import ScratchE.Try2

/-! # scratch-e: test proofs, fourth batch (counting lemmas of Proposition X′, the tail, θ parameters) -/

set_option linter.unusedVariables false

open Finset

namespace Edge

theorem block_mod {b lam s T : ℕ} (hs : lam ≤ s) (H a : ℕ) :
    (H * b ^ (s + T) + a) % b ^ lam = a % b ^ lam := by
  obtain ⟨q, hq⟩ : b ^ lam ∣ b ^ (s + T) := pow_dvd_pow b (by omega)
  rw [hq, show H * (b ^ lam * q) + a = a + b ^ lam * (H * q) by ring, Nat.add_mul_mod_self_left]

theorem card_famE_le' {b : ℕ} (hb : 4 ≤ b) (j : ℕ) : (famE b j).card ≤ b ^ (2 * j) := by
  have hpos : (posE b).card = 2 * b := by
    unfold posE; rw [card_product, card_range]; rfl
  have hsub : famE b j ⊆ (range (j + 1)).biUnion (fun i => (posE b).powersetCard i) := by
    intro J hJ
    unfold famE at hJ
    rw [mem_filter, mem_powerset] at hJ
    rw [mem_biUnion]
    exact ⟨J.card, mem_range.2 (by omega), mem_powersetCard.2 ⟨hJ.1, rfl⟩⟩
  have h1 := (card_le_card hsub).trans card_biUnion_le
  have h2 : ∑ i ∈ range (j + 1), ((posE b).powersetCard i).card
      ≤ ∑ i ∈ range (j + 1), (2 * b) ^ j := by
    apply sum_le_sum
    intro i hi
    rw [card_powersetCard, hpos]
    calc (2 * b).choose i ≤ (2 * b) ^ i := Nat.choose_le_pow _ _
      _ ≤ (2 * b) ^ j := Nat.pow_le_pow_right (by omega) (by have := mem_range.1 hi; omega)
  rw [sum_const, card_range, smul_eq_mul] at h2
  have h3 : (j + 1) * (2 * b) ^ j ≤ b ^ (2 * j) := by
    have hj : j + 1 ≤ 2 ^ j := Nat.lt_two_pow_self
    calc (j + 1) * (2 * b) ^ j ≤ 2 ^ j * (2 * b) ^ j := Nat.mul_le_mul_right _ hj
      _ = (4 * b) ^ j := by rw [← mul_pow]; ring_nf
      _ ≤ (b * b) ^ j := Nat.pow_le_pow_left (Nat.mul_le_mul_right b hb) j
      _ = b ^ (2 * j) := by rw [← pow_two, ← pow_mul]
  exact h1.trans (h2.trans h3)

theorem card_div_le' {b : ℕ} (hb : 2 ≤ b) (lam : ℕ) :
    ((range (b ^ lam)).filter (fun a => ∃ p ∈ b.primeFactors, p ^ lam ∣ a)).card
      ≤ b * (b / 2) ^ lam := by
  classical
  have hsub : (range (b ^ lam)).filter (fun a => ∃ p ∈ b.primeFactors, p ^ lam ∣ a)
      ⊆ b.primeFactors.biUnion (fun p => (range (b ^ lam)).filter (fun a => p ^ lam ∣ a)) := by
    intro a ha
    rw [mem_filter] at ha
    obtain ⟨hr, p, hp, hd⟩ := ha
    rw [mem_biUnion]
    exact ⟨p, hp, mem_filter.2 ⟨hr, hd⟩⟩
  have hone : ∀ p ∈ b.primeFactors,
      ((range (b ^ lam)).filter (fun a => p ^ lam ∣ a)).card ≤ (b / 2) ^ lam := by
    intro p hp
    obtain ⟨hpp, hpb, _⟩ := Nat.mem_primeFactors.1 hp
    obtain ⟨c, hc⟩ := hpb
    have himg : (range (b ^ lam)).filter (fun a => p ^ lam ∣ a)
        ⊆ (range (c ^ lam)).image (fun q => p ^ lam * q) := by
      intro a ha
      rw [mem_filter, mem_range] at ha
      obtain ⟨hr, q, rfl⟩ := ha
      rw [mem_image]
      refine ⟨q, mem_range.2 ?_, rfl⟩
      rw [hc, mul_pow] at hr
      exact Nat.lt_of_mul_lt_mul_left hr
    have hcb : c ≤ b / 2 := by
      rw [Nat.le_div_iff_mul_le (by norm_num), hc]
      nlinarith [hpp.two_le]
    calc ((range (b ^ lam)).filter (fun a => p ^ lam ∣ a)).card
        ≤ ((range (c ^ lam)).image (fun q => p ^ lam * q)).card := card_le_card himg
      _ ≤ (range (c ^ lam)).card := card_image_le
      _ = c ^ lam := card_range _
      _ ≤ (b / 2) ^ lam := Nat.pow_le_pow_left hcb lam
  have hpf : b.primeFactors.card ≤ b := by
    calc b.primeFactors.card ≤ (Icc 1 b).card := card_le_card (fun p hp =>
          mem_Icc.2 ⟨(Nat.mem_primeFactors.1 hp).1.pos, Nat.le_of_mem_primeFactors hp⟩)
      _ = b := by simp
  calc ((range (b ^ lam)).filter (fun a => ∃ p ∈ b.primeFactors, p ^ lam ∣ a)).card
      ≤ (b.primeFactors.biUnion (fun p => (range (b ^ lam)).filter (fun a => p ^ lam ∣ a))).card :=
        card_le_card hsub
    _ ≤ ∑ p ∈ b.primeFactors, ((range (b ^ lam)).filter (fun a => p ^ lam ∣ a)).card :=
        card_biUnion_le
    _ ≤ b.primeFactors.card • (b / 2) ^ lam := sum_le_card_nsmul _ _ _ hone
    _ ≤ b * (b / 2) ^ lam := by rw [smul_eq_mul]; exact Nat.mul_le_mul_right _ hpf

theorem one_add_pow_le' {b g q : ℕ} (hb : 2 ≤ b) (hg : g ≤ b) (hq : q ≤ 2) :
    (1 + (q : ℝ) / b) ^ g ≤ 9 := by
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  have hq0 : (0 : ℝ) ≤ (q : ℝ) / b := by positivity
  have h1 : 1 + (q : ℝ) / b ≤ Real.exp ((q : ℝ) / b) := by
    have := Real.add_one_le_exp ((q : ℝ) / b); linarith
  have h2 : (1 + (q : ℝ) / b) ^ g ≤ Real.exp ((g : ℝ) * ((q : ℝ) / b)) := by
    calc (1 + (q : ℝ) / b) ^ g ≤ (Real.exp ((q : ℝ) / b)) ^ g :=
          pow_le_pow_left₀ (by positivity) h1 g
      _ = Real.exp ((g : ℝ) * ((q : ℝ) / b)) := by rw [← Real.exp_nat_mul]
  have h3 : (g : ℝ) * ((q : ℝ) / b) ≤ 2 := by
    have hgR : (g : ℝ) ≤ b := by exact_mod_cast hg
    have hqR : (q : ℝ) ≤ 2 := by exact_mod_cast hq
    have hg0 : (0 : ℝ) ≤ g := Nat.cast_nonneg g
    have hqb : (q : ℝ) / b ≤ 2 / b := div_le_div_of_nonneg_right hqR hbpos.le
    calc (g : ℝ) * ((q : ℝ) / b) ≤ (b : ℝ) * (2 / b) := mul_le_mul hgR hqb hq0 hbpos.le
      _ = 2 := by field_simp
  have h4 : Real.exp 2 ≤ 9 := by
    have h := Real.exp_one_lt_d9
    have e : Real.exp 2 = Real.exp 1 * Real.exp 1 := by rw [← Real.exp_add]; norm_num
    rw [e]; nlinarith [Real.exp_pos 1]
  exact h2.trans ((Real.exp_le_exp.2 h3).trans h4)

theorem tail_small' {b g q : ℕ} (hb : 2 ^ 100 ≤ b) (hg : g ≤ b) (hq : q ≤ 2) :
    3 * (g.choose (KL b) : ℝ) * ((q : ℝ) / b) ^ KL b ≤ 1 / (2 * (b : ℝ) ^ 2) := by
  have hb1 : 1 ≤ b := le_trans (by norm_num) hb
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (by omega : 0 < b)
  obtain ⟨n, hn, hn'⟩ : ∃ n, KL b = 3 + n ∧ n = 2 * (Nat.log 2 b + 1) + 3 :=
    ⟨2 * (Nat.log 2 b + 1) + 3, by unfold KL; omega, rfl⟩
  generalize KL b = K at *
  have h1 : (g.choose K : ℝ) ≤ (g : ℝ) ^ K / (K.factorial : ℝ) := Nat.choose_le_pow_div K g
  have hqR : (q : ℝ) ≤ 2 := by exact_mod_cast hq
  have h2 : ((q : ℝ) / b) ^ K ≤ (2 / (b : ℝ)) ^ K :=
    pow_le_pow_left₀ (by positivity) (div_le_div_of_nonneg_right hqR hbpos.le) K
  have hgb : ((g : ℝ) / b) ^ K ≤ 1 :=
    pow_le_one₀ (by positivity) ((div_le_one hbpos).2 (by exact_mod_cast hg))
  have hfpos : (0 : ℝ) < (K.factorial : ℝ) := by exact_mod_cast K.factorial_pos
  have h3 : (g.choose K : ℝ) * ((q : ℝ) / b) ^ K ≤ (2 : ℝ) ^ K / (K.factorial : ℝ) := by
    calc (g.choose K : ℝ) * ((q : ℝ) / b) ^ K
        ≤ (g : ℝ) ^ K / (K.factorial : ℝ) * (2 / (b : ℝ)) ^ K :=
          mul_le_mul h1 h2 (by positivity) (by positivity)
      _ = ((g : ℝ) / b) ^ K * ((2 : ℝ) ^ K / (K.factorial : ℝ)) := by
          rw [div_pow, div_pow]; field_simp
      _ ≤ 1 * ((2 : ℝ) ^ K / (K.factorial : ℝ)) :=
          mul_le_mul_of_nonneg_right hgb (by positivity)
      _ = (2 : ℝ) ^ K / (K.factorial : ℝ) := one_mul _
  have h4 : 6 * 4 ^ n ≤ K.factorial := by
    rw [hn]; exact Nat.factorial_mul_pow_le_factorial (m := 3) (n := n)
  have h4R : (6 : ℝ) * 4 ^ n ≤ (K.factorial : ℝ) := by exact_mod_cast h4
  have h5 : 8 * b ^ 2 ≤ 2 ^ n := by
    have hlog : b < 2 ^ (Nat.log 2 b + 1) := Nat.lt_pow_succ_log_self (by norm_num) b
    rw [hn', pow_add, mul_comm 2 (Nat.log 2 b + 1), pow_mul]
    have : b ^ 2 ≤ (2 ^ (Nat.log 2 b + 1)) ^ 2 := Nat.pow_le_pow_left hlog.le 2
    omega
  have h5R : (8 : ℝ) * (b : ℝ) ^ 2 ≤ 2 ^ n := by exact_mod_cast h5
  have h6 : (2 : ℝ) ^ K / (K.factorial : ℝ) ≤ 4 / 3 / 2 ^ n := by
    rw [div_le_div_iff₀ hfpos (by positivity)]
    have e : (2 : ℝ) ^ K * 2 ^ n = 8 * 4 ^ n := by
      rw [hn, pow_add, show (4 : ℝ) = 2 * 2 by norm_num, mul_pow]; ring
    rw [e]; linarith
  have h7 : (4 : ℝ) / 3 / 2 ^ n ≤ 1 / (6 * (b : ℝ) ^ 2) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  have h8 : 3 * (g.choose K : ℝ) * ((q : ℝ) / b) ^ K ≤ 3 * (1 / (6 * (b : ℝ) ^ 2)) := by
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left (h3.trans (h6.trans h7)) (by norm_num)
  refine h8.trans (le_of_eq ?_)
  field_simp; ring

/-! ## θ: parameters and the prefix -/

def lamT (b : ℕ) : ℕ := lamE b 10 1 2
def kapT : ℕ := kapE 10 1
def ssT (b : ℕ) : ℕ := (Conj6.LL b - 1 - lamT b - kapT) / 2
def TTT (b : ℕ) : ℕ := Conj6.LL b - 1 - ssT b
def midT (b : ℕ) : Finset (ℕ × ℕ) := midE (lamT b) kapT (ssT b) (Conj6.LL b - 1)
def P2T (b : ℕ) : Finset ℕ :=
  Ico (lamT b) (ssT b) ∪ Icc (ssT b + 2 * lamT b) (2 * (Conj6.LL b - 1) - kapT - 2)
def P3T (b : ℕ) : Finset ℕ :=
  Ico (lamT b) (ssT b) ∪ Icc (ssT b + 2 * lamT b) (3 * (Conj6.LL b - 1) - kapT - 2)

set_option maxRecDepth 20000 in
theorem paramsT {b : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) :
    1 ≤ lamT b ∧ lamT b ≤ ssT b ∧ ssT b + lamT b + kapT ≤ TTT b ∧
      ssT b + TTT b = Conj6.LL b - 1 ∧ lamT b ≤ Conj6.LL b - 1 ∧ 10 * (ssT b - lamT b) ≤ b ∧
      19999 * b ≤ 100000 * (2 * (ssT b - lamT b)) ∧ 2 * (ssT b - lamT b) ≤ b ∧
      79999 * b ≤ 100000 * (midT b).card ∧ (midT b).card ≤ b ∧
      (∀ p ∈ midT b, (p.1 = 2 ∨ p.1 = 3) ∧ ssT b + 2 * lamT b ≤ p.2 ∧
        (p.1 = 2 → p.2 + kapT + 2 ≤ 2 * (ssT b + TTT b)) ∧
        (p.1 = 3 → p.2 + kapT + 2 ≤ 3 * (ssT b + TTT b)) ∧ p.2 + 1 ≤ b ∧
        (p.1 = 2 → p.2 ∈ P2T b) ∧ (p.1 = 3 → p.2 ∈ P3T b)) ∧
      (∀ i ∈ P2T b, i < 2 * Conj6.LL b - 1) ∧ (∀ i ∈ P3T b, i < 3 * Conj6.LL b - 2) := by
  have hb0 : b ≠ 0 := by
    have : 0 < 2 ^ 100 := by positivity
    omega
  have hl : 100 ≤ Nat.log 2 b := Nat.le_log_of_pow_le (by norm_num) hb
  have h1 := (big_ell2 _ hl).trans (Nat.pow_log_le_self 2 hb0)
  have hq : Nat.log 2 b + 1 ≤ (Nat.log 2 b + 1) ^ 2 := by nlinarith
  have hb' : 1267650600228229401496703205376 ≤ b := by norm_num at hb; exact hb
  have hlam : lamT b = 1668 * (Nat.log 2 b + 1) := by unfold lamT lamE; ring
  have hkap : kapT = 807 := rfl
  unfold midT
  rw [card_midE]
  simp only [midE, P2T, P3T, mem_union, mem_product, mem_singleton, mem_Icc, mem_Ico]
  unfold TTT ssT Conj6.LL
  rw [hlam, hkap]
  generalize (Nat.log 2 b + 1) ^ 2 = q at *
  generalize Nat.log 2 b = l at *
  refine ⟨by omega, by omega, by omega, by omega, by omega, by omega, by omega, by omega, by omega,
    by omega, ?_, ?_, ?_⟩
  · rintro ⟨e, t⟩ hp
    simp only at hp ⊢
    omega
  · intro i hi; omega
  · intro i hi; omega

theorem exists_prefixE {b : ℕ} (hb : 2 ^ 100 ≤ b) :
    ∃ a' : ℕ, a' < b ^ lamT b ∧ a' % b = b - 1 ∧ a' ∉ excE b 10 1 2 := by
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  have hl2 : 2 ≤ lamT b := by
    unfold lamT lamE; generalize Nat.log 2 b = l; omega
  obtain ⟨m, hm⟩ : ∃ m, lamT b = m + 2 := ⟨lamT b - 2, by omega⟩
  have hE : (excE b 10 1 2).card * b ^ 2 ≤ b ^ lamT b := card_excE_le hb 10 1 2
  have hP := Conj6.card_prefix (b := b) (lam := lamT b) hb2 (by omega)
  have hlt : (excE b 10 1 2).card
      < ((range (b ^ lamT b)).filter (fun a => a % b = b - 1)).card := by
    rw [hP, hm] at *
    have h1 : (excE b 10 1 2).card ≤ b ^ m := by
      rw [pow_add] at hE
      exact Nat.le_of_mul_le_mul_right hE (by positivity)
    have h2 : b ^ m < b ^ (m + 2 - 1) := Nat.pow_lt_pow_right (by omega) (by omega)
    omega
  obtain ⟨a', ha', hn⟩ := Finset.exists_mem_notMem_of_card_lt_card hlt
  rw [mem_filter, mem_range] at ha'
  exact ⟨a', ha'.1, ha'.2, hn⟩

/-- the analogue of `Conj6.count_ge` (statement only) -/
theorem count_geT {b c₀ a x : ℕ} (hb : 2 ^ 100 ≤ b) (h5 : b % 5 ≠ 1) (ha : a < b ^ ssT b) :
    ((Ico (lamT b) (ssT b)).image (fun i => DigitSum.digit b i (a ^ 2)) ∪
        (Ico (lamT b) (ssT b)).image (fun i => DigitSum.digit b i (a ^ 3))).card +
      ((range b \ ((Ico (lamT b) (ssT b)).image (fun i => DigitSum.digit b i (a ^ 2)) ∪
          (Ico (lamT b) (ssT b)).image (fun i => DigitSum.digit b i (a ^ 3)))).filter
        (fun v => ∃ p ∈ midT b, dg b p (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) = v)).card
      ≤ ((P2T b).image (fun i => (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) ^ 2 / b ^ i % b) ∪
          (P3T b).image (fun i => (c₀ * b ^ (Conj6.LL b - 1) + a + x * b ^ ssT b) ^ 3 / b ^ i % b)).card :=
  sorry

theorem T6_of_theta' (h : Theta 6405 10000) : Conj6.T6 := by
  obtain ⟨B, hB⟩ := h
  refine ⟨B, fun b hb h5 => ?_⟩
  obtain ⟨n, ℓ₂, ℓ₃, h1, h2, h3, h4, h5', P₂, P₃, hP₂, hP₃, hc⟩ := hB b hb h5
  exact ⟨n, ℓ₂, ℓ₃, h1, h2, h3, h4, h5', P₂, P₃, hP₂, hP₃, by omega⟩

end Edge
