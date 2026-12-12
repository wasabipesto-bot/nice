import Mathlib

/-!
# KNice5.Mult: the multinomial near its centre (BLUEPRINT-V §5.7, PROOF §5, V-D7)
-/

set_option linter.unusedVariables false

open Finset

namespace KNice5

/-- the multinomial law of `N` uniform digits, `N!/(Π y_c!)·b^(−N)` -/
noncomputable def Mult (b N : ℕ) (y : Fin b → ℕ) : ℝ :=
  (Nat.multinomial Finset.univ y : ℝ) / (b : ℝ) ^ N

/-- `P₀ = N!·k^(kb−N)/((k!)^b·b^N)` -/
noncomputable def P0 (b k N : ℕ) : ℝ :=
  (N.factorial : ℝ) * (k : ℝ) ^ (k * b - N) / ((k.factorial : ℝ) ^ b * (b : ℝ) ^ N)

/-- `τ_k(y) = k!/(y!·k^(k−y))` (an integer power of `k`, either sign) -/
noncomputable def tauK (k y : ℕ) : ℝ := (k.factorial : ℝ) / ((y.factorial : ℝ) * (k : ℝ) ^ ((k : ℤ) - y))

/-- `τ_k(y)` with natural powers -/
theorem tauK_eq {k : ℕ} (hk : 1 ≤ k) (y : ℕ) :
    tauK k y = (k.factorial : ℝ) * (k : ℝ) ^ y / ((y.factorial : ℝ) * (k : ℝ) ^ k) := by
  unfold tauK
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
  have hy0 : (0 : ℝ) < y.factorial := by exact_mod_cast Nat.factorial_pos y
  rw [zpow_sub₀ hk0.ne', zpow_natCast, zpow_natCast,
    div_eq_div_iff (by positivity) (by positivity)]
  field_simp

/-- `τ_k(y)` below the centre: a falling factorial over a power -/
theorem tauK_of_le {k y : ℕ} (hk : 1 ≤ k) (hy : y ≤ k) :
    tauK k y = (k.descFactorial (k - y) : ℝ) / (k : ℝ) ^ (k - y) := by
  rw [tauK_eq hk]
  have h1 : (y.factorial : ℝ) * (k.descFactorial (k - y) : ℝ) = k.factorial := by
    have := Nat.factorial_mul_descFactorial (Nat.sub_le k y)
    rw [Nat.sub_sub_self hy] at this
    exact_mod_cast this
  have h2 : (k : ℝ) ^ k = (k : ℝ) ^ y * (k : ℝ) ^ (k - y) := by
    rw [← pow_add, Nat.add_sub_cancel' hy]
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
  have hy0 : (0 : ℝ) < y.factorial := by exact_mod_cast Nat.factorial_pos y
  rw [← h1, h2, div_eq_div_iff (by positivity) (by positivity)]
  ring

/-- `τ_k(y)` above the centre: a power over a falling factorial -/
theorem tauK_of_ge {k y : ℕ} (hk : 1 ≤ k) (hy : k ≤ y) :
    tauK k y = (k : ℝ) ^ (y - k) / (y.descFactorial (y - k) : ℝ) := by
  rw [tauK_eq hk]
  have h1 : (k.factorial : ℝ) * (y.descFactorial (y - k) : ℝ) = y.factorial := by
    have := Nat.factorial_mul_descFactorial (Nat.sub_le y k)
    rw [Nat.sub_sub_self hy] at this
    exact_mod_cast this
  have h2 : (k : ℝ) ^ y = (k : ℝ) ^ k * (k : ℝ) ^ (y - k) := by
    rw [← pow_add, Nat.add_sub_cancel' hy]
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
  have hkf : (0 : ℝ) < k.factorial := by exact_mod_cast Nat.factorial_pos k
  have hd : (0 : ℝ) < (y.descFactorial (y - k) : ℝ) := by
    have h3 := Nat.pow_sub_le_descFactorial y (y - k)
    have h4 : 0 < (y + 1 - (y - k)) ^ (y - k) := Nat.pow_pos (by omega)
    exact_mod_cast lt_of_lt_of_le h4 h3
  rw [← h1, h2, div_eq_div_iff (by positivity) (by positivity)]
  ring

/-- `Π(1 − x_i) ≥ 1 − Σ x_i` on `[0, 1]` -/
theorem one_sub_sum_le_prod {ι : Type*} (s : Finset ι) (x : ι → ℝ) (h0 : ∀ i ∈ s, 0 ≤ x i)
    (h1 : ∀ i ∈ s, x i ≤ 1) : 1 - ∑ i ∈ s, x i ≤ ∏ i ∈ s, (1 - x i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.prod_insert ha]
    have ih' := ih (fun i hi => h0 i (Finset.mem_insert_of_mem hi))
      (fun i hi => h1 i (Finset.mem_insert_of_mem hi))
    have hS : 0 ≤ ∑ i ∈ s, x i := Finset.sum_nonneg fun i hi => h0 i (Finset.mem_insert_of_mem hi)
    have ha0 := h0 a (Finset.mem_insert_self a s)
    have ha1 := h1 a (Finset.mem_insert_self a s)
    nlinarith [mul_nonneg (sub_nonneg.2 ha1) (sub_nonneg.2 ih'), mul_nonneg ha0 hS]

theorem P0_nonneg (b k N : ℕ) : 0 ≤ P0 b k N := by
  unfold P0; positivity

/-- PROOF Lemma 5.1 (b), the identity -/
theorem mult_eq {b k N : ℕ} (hk : 1 ≤ k) (hN : N ≤ k * b) {y : Fin b → ℕ}
    (hy : y ∈ (Finset.univ : Finset (Fin b)).piAntidiag N) :
    Mult b N y = P0 b k N * ∏ c, tauK k (y c) := by
  have hsum : ∑ c, y c = N := (Finset.mem_piAntidiag.1 hy).1
  have hspec := Nat.multinomial_spec (Finset.univ : Finset (Fin b)) y
  rw [hsum] at hspec
  have hspecR : (∏ c, ((y c).factorial : ℝ)) * (Nat.multinomial Finset.univ y : ℝ)
      = (N.factorial : ℝ) := by exact_mod_cast hspec
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
  have hkf : (0 : ℝ) < k.factorial := by exact_mod_cast Nat.factorial_pos k
  have hF : (0 : ℝ) < ∏ c, ((y c).factorial : ℝ) :=
    Finset.prod_pos fun c _ => by exact_mod_cast Nat.factorial_pos _
  have hpow : ((k : ℝ) ^ k) ^ b = (k : ℝ) ^ (k * b - N) * (k : ℝ) ^ N := by
    rw [← pow_mul, ← pow_add, Nat.sub_add_cancel hN]
  unfold Mult P0
  simp_rw [tauK_eq hk]
  rw [Finset.prod_div_distrib, Finset.prod_mul_distrib, Finset.prod_mul_distrib, Finset.prod_const,
    Finset.prod_const, Finset.card_univ, Fintype.card_fin, Finset.prod_pow_eq_pow_sum, hsum, hpow,
    ← hspecR]
  rcases Nat.eq_zero_or_pos b with rfl | hb
  · obtain rfl : N = 0 := by omega
    simp
  have hb0 : (0 : ℝ) < b := by exact_mod_cast hb
  field_simp

theorem tauK_pos {k : ℕ} (hk : 1 ≤ k) (y : ℕ) : 0 < tauK k y := by
  rw [tauK_eq hk]
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
  have hkf : (0 : ℝ) < k.factorial := by exact_mod_cast Nat.factorial_pos k
  have hy0 : (0 : ℝ) < y.factorial := by exact_mod_cast Nat.factorial_pos y
  positivity

theorem tauK_le_one {k : ℕ} (hk : 1 ≤ k) (y : ℕ) : tauK k y ≤ 1 := by
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
  rcases le_total y k with hy | hy
  · rw [tauK_of_le hk hy, div_le_one (by positivity)]
    exact_mod_cast Nat.descFactorial_le_pow k (k - y)
  · have hd := Nat.pow_sub_le_descFactorial y (y - k)
    have he : y + 1 - (y - k) = k + 1 := by omega
    rw [he] at hd
    have hd' : (k : ℝ) ^ (y - k) ≤ (y.descFactorial (y - k) : ℝ) := by
      have : k ^ (y - k) ≤ (k + 1) ^ (y - k) := Nat.pow_le_pow_left (by omega) _
      exact_mod_cast this.trans hd
    rw [tauK_of_ge hk hy, div_le_one (lt_of_lt_of_le (by positivity) hd')]
    exact hd'

/-- PROOF Lemma 5.1 (a) -/
theorem tauK_ge {k y : ℕ} (hk : 1 ≤ k) (hy : ((y : ℝ) - k) ^ 2 ≤ k) :
    1 - ((y : ℝ) - k) ^ 2 / k ≤ tauK k y := by
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
  rcases le_total y k with hyk | hyk
  · set d := k - y with hd
    have hdk : d ≤ k := Nat.sub_le k y
    have hdR : ((y : ℝ) - k) ^ 2 = (d : ℝ) ^ 2 := by
      rw [hd, Nat.cast_sub hyk]; ring
    have hlow : ((k - d : ℕ) : ℝ) ^ d ≤ (k.descFactorial d : ℝ) := by
      have h1 := Nat.pow_sub_le_descFactorial k d
      have h2 : (k - d) ^ d ≤ (k + 1 - d) ^ d := Nat.pow_le_pow_left (by omega) _
      exact_mod_cast h2.trans h1
    rw [Nat.cast_sub hdk] at hlow
    have hdkR : (d : ℝ) ≤ k := by exact_mod_cast hdk
    have hbern := one_add_mul_le_pow (a := -((d : ℝ) / k))
      (by rw [neg_le_neg_iff, div_le_iff₀ hk0]; linarith) d
    have e1 : (1 + -((d : ℝ) / k)) ^ d = ((k : ℝ) - d) ^ d / (k : ℝ) ^ d := by
      rw [← div_pow]; congr 1; field_simp; ring
    rw [tauK_of_le hk hyk, ← hd]
    calc 1 - ((y : ℝ) - k) ^ 2 / k = 1 + (d : ℝ) * -((d : ℝ) / k) := by rw [hdR]; ring
      _ ≤ (1 + -((d : ℝ) / k)) ^ d := hbern
      _ = ((k : ℝ) - d) ^ d / (k : ℝ) ^ d := e1
      _ ≤ (k.descFactorial d : ℝ) / (k : ℝ) ^ d :=
          div_le_div_of_nonneg_right hlow (by positivity)
  · set d := y - k with hd
    have hdR : ((y : ℝ) - k) ^ 2 = (d : ℝ) ^ 2 := by
      rw [hd, Nat.cast_sub hyk]
    have hy0 := hy
    rw [hdR] at hy
    have hdd : (d : ℝ) ≤ (d : ℝ) ^ 2 := by
      rcases Nat.eq_zero_or_pos d with h0 | h0
      · rw [h0]; norm_num
      · have : (1 : ℝ) ≤ d := by exact_mod_cast h0
        nlinarith
    have hdkR : (d : ℝ) ≤ k := hdd.trans hy
    have hupp : (y.descFactorial d : ℝ) ≤ ((k : ℝ) + d) ^ d := by
      have h1 := Nat.descFactorial_le_pow y d
      have h2 : ((y.descFactorial d : ℕ) : ℝ) ≤ ((y ^ d : ℕ) : ℝ) := by exact_mod_cast h1
      have h3 : (y : ℝ) = k + d := by rw [hd, Nat.cast_sub hyk]; ring
      push_cast at h2
      rw [h3] at h2
      exact h2
    have hdpos : (0 : ℝ) < (y.descFactorial d : ℝ) := by
      have h3 := Nat.pow_sub_le_descFactorial y d
      have h4 : 0 < (y + 1 - d) ^ d := Nat.pow_pos (by omega)
      exact_mod_cast lt_of_lt_of_le h4 h3
    have hbern := one_add_mul_le_pow (a := -((d : ℝ) / k))
      (by rw [neg_le_neg_iff, div_le_iff₀ hk0]; linarith) d
    have hd0 : (0 : ℝ) ≤ d := Nat.cast_nonneg d
    have hfac : 1 + -((d : ℝ) / k) ≤ (k : ℝ) / (k + d) := by
      rw [le_div_iff₀ (by positivity)]
      have : (1 + -((d : ℝ) / k)) * (k + d) = k - d ^ 2 / k := by field_simp; ring
      rw [this]
      have : 0 ≤ (d : ℝ) ^ 2 / k := by positivity
      linarith
    have h0 : 0 ≤ 1 + -((d : ℝ) / k) := by
      rw [← sub_eq_add_neg, sub_nonneg, div_le_one hk0]; exact hdkR
    rw [tauK_of_ge hk hyk, ← hd]
    calc 1 - ((y : ℝ) - k) ^ 2 / k = 1 + (d : ℝ) * -((d : ℝ) / k) := by rw [hdR]; ring
      _ ≤ (1 + -((d : ℝ) / k)) ^ d := hbern
      _ ≤ ((k : ℝ) / (k + d)) ^ d := pow_le_pow_left₀ h0 hfac d
      _ = (k : ℝ) ^ d / ((k : ℝ) + d) ^ d := div_pow _ _ _
      _ ≤ (k : ℝ) ^ d / (y.descFactorial d : ℝ) :=
          div_le_div_of_nonneg_left (by positivity) hdpos hupp

theorem P0_pos {b k N : ℕ} (hk : 1 ≤ k) (hb : 1 ≤ b) : 0 < P0 b k N := by
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
  have hb0 : (0 : ℝ) < b := by exact_mod_cast hb
  have hkf : (0 : ℝ) < k.factorial := by exact_mod_cast Nat.factorial_pos k
  have hNf : (0 : ℝ) < N.factorial := by exact_mod_cast Nat.factorial_pos N
  unfold P0
  positivity

theorem mult_le_P0 {b k N : ℕ} (hk : 1 ≤ k) (hN : N ≤ k * b) {y : Fin b → ℕ}
    (hy : y ∈ (Finset.univ : Finset (Fin b)).piAntidiag N) : Mult b N y ≤ P0 b k N := by
  rw [mult_eq hk hN hy]
  exact mul_le_of_le_one_right (P0_nonneg b k N)
    (Finset.prod_le_one₀ (fun c _ => (tauK_pos hk _).le) (fun c _ => tauK_le_one hk _))

/-- PROOF Lemma 5.1 (b), the lower bound -/
theorem mult_ge {b k N : ℕ} (hk : 1 ≤ k) (hN : N ≤ k * b) {y : Fin b → ℕ}
    (hy : y ∈ (Finset.univ : Finset (Fin b)).piAntidiag N)
    (hs : ∑ c, ((y c : ℝ) - k) ^ 2 ≤ k) :
    P0 b k N * (1 - (∑ c, ((y c : ℝ) - k) ^ 2) / k) ≤ Mult b N y := by
  rw [mult_eq hk hN hy]
  have hk0 : (0 : ℝ) < k := by exact_mod_cast hk
  have hsing : ∀ c, ((y c : ℝ) - k) ^ 2 ≤ k := fun c =>
    le_trans (Finset.single_le_sum (f := fun c => ((y c : ℝ) - k) ^ 2) (fun i _ => sq_nonneg _)
      (Finset.mem_univ c)) hs
  have hx1 : ∀ c, ((y c : ℝ) - k) ^ 2 / k ≤ 1 := fun c => (div_le_one hk0).2 (hsing c)
  have hx0 : ∀ c, 0 ≤ ((y c : ℝ) - k) ^ 2 / k := fun c => by positivity
  refine mul_le_mul_of_nonneg_left ?_ (P0_nonneg b k N)
  calc 1 - (∑ c, ((y c : ℝ) - k) ^ 2) / k = 1 - ∑ c, ((y c : ℝ) - k) ^ 2 / k := by
        rw [Finset.sum_div]
    _ ≤ ∏ c, (1 - ((y c : ℝ) - k) ^ 2 / k) :=
        one_sub_sum_le_prod _ _ (fun c _ => hx0 c) (fun c _ => hx1 c)
    _ ≤ ∏ c, tauK k (y c) :=
        Finset.prod_le_prod₀ (fun c _ => by linarith [hx1 c]) (fun c _ => tauK_ge hk (hsing c))

theorem sum_mult {b N : ℕ} (hb : 1 ≤ b) :
    ∑ y ∈ (Finset.univ : Finset (Fin b)).piAntidiag N, Mult b N y = 1 := by
  have h := Finset.sum_pow_eq_sum_piAntidiag (Finset.univ : Finset (Fin b)) (fun _ => (1 : ℝ)) N
  simp only [one_pow, Finset.prod_const_one, mul_one, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul] at h
  have hb0 : (b : ℝ) ^ N ≠ 0 := pow_ne_zero _ (by exact_mod_cast (by omega : b ≠ 0))
  unfold Mult
  rw [← Finset.sum_div, ← h]
  exact div_self hb0

theorem card_piAntidiag_le {b N : ℕ} (hb : 1 ≤ b) :
    ((Finset.univ : Finset (Fin b)).piAntidiag N).card ≤ (N + 1) ^ (b - 1) := by
  obtain ⟨n, rfl⟩ : ∃ n, b = n + 1 := ⟨b - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  have hcard : (Fintype.piFinset (fun _ : Fin n => range (N + 1))).card = (N + 1) ^ n := by
    simp [Fintype.card_piFinset]
  rw [← hcard]
  refine Finset.card_le_card_of_injOn (fun y i => y i.castSucc) ?_ ?_
  · intro y hy
    have hy' := (Finset.mem_piAntidiag.1 (Finset.mem_coe.1 hy)).1
    simp only [Finset.mem_coe, Fintype.mem_piFinset, Finset.mem_range]
    intro i
    have := Finset.single_le_sum (f := y) (fun _ _ => Nat.zero_le _) (Finset.mem_univ i.castSucc)
    have h2 : ∑ x, y x = N := hy'
    omega
  · intro y hy z hz hyz
    have hy' := (Finset.mem_piAntidiag.1 (Finset.mem_coe.1 hy)).1
    have hz' := (Finset.mem_piAntidiag.1 (Finset.mem_coe.1 hz)).1
    have hc : ∀ i : Fin n, y i.castSucc = z i.castSucc := fun i => congrFun hyz i
    rw [Fin.sum_univ_castSucc] at hy' hz'
    have hs : ∑ i : Fin n, y i.castSucc = ∑ i : Fin n, z i.castSucc :=
      Finset.sum_congr rfl fun i _ => hc i
    funext c
    refine Fin.lastCases ?_ (fun i => hc i) c
    omega

/-- PROOF Lemma 5.1 (c), with the count `(N+1)^(b−1)` of V-D7 -/
theorem P0_ge {b k N : ℕ} (hk : 1 ≤ k) (hb : 2 ≤ b) (hN : N + 1 ≤ k * b) :
    1 / ((k * b : ℕ) : ℝ) ^ (b - 1) ≤ P0 b k N := by
  have hN' : N ≤ k * b := by omega
  have h1 : (1 : ℝ) ≤ ((Finset.univ : Finset (Fin b)).piAntidiag N).card * P0 b k N := by
    rw [← sum_mult (b := b) (N := N) (by omega)]
    calc ∑ y ∈ (Finset.univ : Finset (Fin b)).piAntidiag N, Mult b N y
        ≤ ∑ y ∈ (Finset.univ : Finset (Fin b)).piAntidiag N, P0 b k N :=
          Finset.sum_le_sum fun y hy => mult_le_P0 hk hN' hy
      _ = _ := by rw [Finset.sum_const, nsmul_eq_mul]
  have h2 : (((Finset.univ : Finset (Fin b)).piAntidiag N).card : ℝ)
      ≤ ((k * b : ℕ) : ℝ) ^ (b - 1) := by
    have h3 := card_piAntidiag_le (b := b) (N := N) (by omega)
    have h4 : (N + 1) ^ (b - 1) ≤ (k * b) ^ (b - 1) := Nat.pow_le_pow_left hN _
    exact_mod_cast h3.trans h4
  have hP := P0_pos hk (by omega : 1 ≤ b) (N := N)
  have hkb : (0 : ℝ) < ((k * b : ℕ) : ℝ) := by exact_mod_cast (by omega : 0 < k * b)
  have hpos : (0 : ℝ) < ((k * b : ℕ) : ℝ) ^ (b - 1) := pow_pos hkb _
  rw [div_le_iff₀ hpos]
  nlinarith [mul_le_mul_of_nonneg_right h2 hP.le]

end KNice5
