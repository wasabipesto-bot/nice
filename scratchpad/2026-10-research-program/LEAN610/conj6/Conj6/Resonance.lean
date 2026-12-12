import Conj6.Phase
import Conj6.LinCong

/-!
# `Conj6.Resonance`: resonances are congruences on the prefix; the prefix chosen by averaging
(BLUEPRINT-6 §4 D4.5–D4.8, §5.8; replaces PROOF §5)

Milestone S5. The injectivity hypothesis `hinj` is essential (BLUEPRINT-6-CHECK, D4.5: counterexample
`b = 6`, `pos = ((2,1),(2,1))`, `fq = (−17, −13)`); for `ι = ↥J` it is `Subtype.val_injective`.
-/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Conj6

section config
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- D4.5: the top non-zero frequency of a vector of non-zero weight is not divisible by `b` -/
theorem numE_not_dvd {b : ℕ} (hb : 2 ≤ b) (pos : ι → ℕ × ℕ) (hinj : Function.Injective pos)
    (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3) {fq : ι → ℤ} (hfq : fq ∈ Freq b pos) (h0 : fq ≠ 0)
    (hW : Wt b pos fq ≠ 0) : ¬ (b : ℤ) ∣ numE b pos fq 2 ∨ ¬ (b : ℤ) ∣ numE b pos fq 3 := by
  have hne : (univ.filter (fun i => fq i ≠ 0)).Nonempty := by
    obtain ⟨i, hi⟩ := Function.ne_iff.mp h0
    exact ⟨i, by simpa using hi⟩
  obtain ⟨j, hjS, hj⟩ :=
    Finset.exists_mem_eq_sup (univ.filter (fun i => fq i ≠ 0)) hne (fun i => (pos i).2 + 1)
  have hlvl : lvl pos fq = (pos j).2 + 1 := hj
  have hfj : fq j ≠ 0 := (Finset.mem_filter.mp hjS).2
  have hle : ∀ i, fq i ≠ 0 → (pos i).2 + 1 ≤ lvl pos fq := fun i hi =>
    Finset.le_sup (f := fun i => (pos i).2 + 1) (Finset.mem_filter.mpr ⟨mem_univ i, hi⟩)
  have hndj : ¬ (b : ℤ) ∣ fq j := by
    intro hd
    have hmem : fq j ∈ cen (b ^ ((pos j).2 + 1)) := Fintype.mem_piFinset.mp hfq j
    have hz := wt_eq_zero_of_dvd hb (pos j).2 hmem hfj hd
    apply hW
    unfold Wt
    exact Finset.prod_eq_zero (mem_univ j) hz
  have key : ∀ e, (pos j).1 = e → ¬ (b : ℤ) ∣ numE b pos fq e := by
    intro e he hd
    unfold numE at hd
    rw [← Finset.add_sum_erase _ _ (mem_univ j)] at hd
    have hrest : (b : ℤ) ∣ ∑ i ∈ univ.erase j,
        (if (pos i).1 = e then fq i * (b : ℤ) ^ (lvl pos fq - ((pos i).2 + 1)) else 0) := by
      apply Finset.dvd_sum
      intro i hi
      have hij : i ≠ j := Finset.ne_of_mem_erase hi
      split_ifs with hie
      · by_cases hfi : fq i = 0
        · simp [hfi]
        · apply Dvd.dvd.mul_left
          have h1 := hle i hfi
          have h2 : (pos i).2 ≠ (pos j).2 := by
            intro h; apply hij; apply hinj; exact Prod.ext (by rw [hie, he]) h
          apply dvd_pow_self
          omega
      · exact dvd_zero _
    have hj' := (dvd_add_left hrest).mp hd
    simp only [he, ↓reduceIte, hlvl, Nat.sub_self, pow_zero, mul_one] at hj'
    exact hndj hj'
  rcases hpw j with h | h
  · exact Or.inl (key 2 h)
  · exact Or.inr (key 3 h)

/-- D4.3: resonance depends only on the prefix `a mod b ^ lam` -/
theorem Res_congr {b lam : ℕ} (pos : ι → ℕ × ℕ) (fq : ι → ℤ) {a a' : ℕ}
    (h : a % b ^ lam = a' % b ^ lam) : Res b lam pos fq a ↔ Res b lam pos fq a' := by
  have key : ∀ a a' : ℕ, a % b ^ lam = a' % b ^ lam → Res b lam pos fq a → Res b lam pos fq a' := by
    rintro a a' h ⟨c, hc, Q, hQ, hd⟩
    refine ⟨c, hc, Q, hQ, ?_⟩
    have h1 : ((b ^ lam : ℕ) : ℤ) ∣ (a' : ℤ) - a := Nat.ModEq.dvd h
    push_cast at h1
    have e : (Q : ℤ) * (c * numE b pos fq 2 + (a' : ℤ) * (3 * numE b pos fq 3)) =
        (Q : ℤ) * (c * numE b pos fq 2 + (a : ℤ) * (3 * numE b pos fq 3))
          + ((a' : ℤ) - a) * (Q * (3 * numE b pos fq 3)) := by ring
    rw [e]
    exact dvd_add hd (Dvd.dvd.mul_right h1 _)
  exact ⟨key a a' h, key a' a h.symm⟩

open Classical in
/-- D4.7: few prefixes resonate with a given frequency vector of non-zero weight -/
theorem card_res_le {b : ℕ} (hb : 2 ≤ b) (lam : ℕ) (pos : ι → ℕ × ℕ) (hinj : Function.Injective pos)
    (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3) {fq : ι → ℤ} (hfq : fq ∈ Freq b pos) (h0 : fq ≠ 0)
    (hW : Wt b pos fq ≠ 0) :
    (((range (b ^ lam)).filter (fun a => Res b lam pos fq a)).card : ℝ)
      ≤ 6 * (b : ℝ) ^ (2 * kap) * ((b : ℝ) / 2) ^ lam := by
  set A := numE b pos fq 2 with hAdef
  set B := numE b pos fq 3 with hBdef
  have hnd := numE_not_dvd hb pos hinj hpw hfq h0 hW
  have hM : 0 < b ^ lam := by positivity
  set I : Finset (ℕ × ℕ) := ({1, 2} : Finset ℕ) ×ˢ Icc 1 (b ^ kap) with hI
  set F : ℕ × ℕ → Finset ℕ := fun cq => (range (b ^ lam)).filter (fun a : ℕ =>
    ((b ^ lam : ℕ) : ℤ) ∣ ((cq.2 * cq.1 : ℕ) : ℤ) * A + a * (((3 * cq.2 : ℕ) : ℤ) * B)) with hF
  have hsub : (range (b ^ lam)).filter (fun a => Res b lam pos fq a) ⊆ I.biUnion F := by
    intro a ha
    rw [Finset.mem_filter] at ha
    obtain ⟨hr, c, hc, Q, hQ, hd⟩ := ha
    rw [Finset.mem_biUnion]
    have hc' : c = 1 ∨ c = 2 := by simpa using hc
    refine ⟨(c.toNat, Q), ?_, ?_⟩
    · rw [hI, Finset.mem_product]
      refine ⟨?_, hQ⟩
      rcases hc' with rfl | rfl <;> simp
    · rw [hF, Finset.mem_filter]
      refine ⟨hr, ?_⟩
      have hcc : ((c.toNat : ℕ) : ℤ) = c := by rcases hc' with rfl | rfl <;> rfl
      push_cast
      rw [hcc]
      have e : (Q : ℤ) * c * A + (a : ℤ) * (3 * Q * B) = (Q : ℤ) * (c * A + a * (3 * B)) := by ring
      rw [e]
      exact hd
  have hFle : ∀ cq ∈ I, (F cq).card ≤ 3 * b ^ kap * (b / 2) ^ lam := by
    intro cq hcq
    rw [hI, Finset.mem_product, Finset.mem_insert, Finset.mem_singleton, Finset.mem_Icc] at hcq
    obtain ⟨hc, hQ1, hQ2⟩ := hcq
    have hcl : 1 ≤ cq.1 ∧ cq.1 ≤ 2 := by omega
    have hcard := card_lin_cong_le (b ^ lam) hM (((cq.2 * cq.1 : ℕ) : ℤ) * A)
      (((3 * cq.2 : ℕ) : ℤ) * B)
    rcases hnd with hA | hB
    · calc (F cq).card ≤ Int.gcd (((cq.2 * cq.1 : ℕ) : ℤ) * A) ((b ^ lam : ℕ) : ℤ) := hcard.2
        _ ≤ (cq.2 * cq.1) * Int.gcd A ((b ^ lam : ℕ) : ℤ) :=
          int_gcd_mul_le (Nat.mul_pos (by omega) (by omega)) A (b ^ lam)
        _ ≤ (cq.2 * cq.1) * (b / 2) ^ lam := Nat.mul_le_mul_left _ (gcd_pow_le_of_not_dvd hb hA lam)
        _ ≤ 3 * b ^ kap * (b / 2) ^ lam := by
          apply Nat.mul_le_mul_right
          calc cq.2 * cq.1 ≤ b ^ kap * 3 := Nat.mul_le_mul hQ2 (by omega)
            _ = 3 * b ^ kap := by ring
    · calc (F cq).card ≤ Int.gcd (((3 * cq.2 : ℕ) : ℤ) * B) ((b ^ lam : ℕ) : ℤ) := hcard.1
        _ ≤ (3 * cq.2) * Int.gcd B ((b ^ lam : ℕ) : ℤ) :=
          int_gcd_mul_le (Nat.mul_pos (by omega) (by omega)) B (b ^ lam)
        _ ≤ (3 * cq.2) * (b / 2) ^ lam := Nat.mul_le_mul_left _ (gcd_pow_le_of_not_dvd hb hB lam)
        _ ≤ 3 * b ^ kap * (b / 2) ^ lam := by
          apply Nat.mul_le_mul_right
          omega
  have hIcard : I.card = 2 * b ^ kap := by
    rw [hI, Finset.card_product, Nat.card_Icc]
    simp
  have hnat : ((range (b ^ lam)).filter (fun a => Res b lam pos fq a)).card
      ≤ 6 * b ^ (2 * kap) * (b / 2) ^ lam := by
    calc ((range (b ^ lam)).filter (fun a => Res b lam pos fq a)).card ≤ (I.biUnion F).card :=
          Finset.card_le_card hsub
      _ ≤ ∑ cq ∈ I, (F cq).card := Finset.card_biUnion_le
      _ ≤ I.card • (3 * b ^ kap * (b / 2) ^ lam) := Finset.sum_le_card_nsmul _ _ _ hFle
      _ = 6 * b ^ (2 * kap) * (b / 2) ^ lam := by rw [hIcard, smul_eq_mul]; ring
  have hdiv : ((b / 2 : ℕ) : ℝ) ≤ (b : ℝ) / 2 := by
    have := Nat.cast_div_le (α := ℝ) (m := b) (n := 2)
    simpa using this
  calc (((range (b ^ lam)).filter (fun a => Res b lam pos fq a)).card : ℝ)
      ≤ ((6 * b ^ (2 * kap) * (b / 2) ^ lam : ℕ) : ℝ) := by exact_mod_cast hnat
    _ = 6 * (b : ℝ) ^ (2 * kap) * ((b / 2 : ℕ) : ℝ) ^ lam := by push_cast; ring
    _ ≤ 6 * (b : ℝ) ^ (2 * kap) * ((b : ℝ) / 2) ^ lam := by
      gcongr

open Classical in
/-- the total weight of the frequency vectors that resonate with `a` -/
noncomputable def resW (b lam : ℕ) (pos : ι → ℕ × ℕ) (a : ℕ) : ℝ :=
  ∑ fq ∈ (Freq b pos).filter (fun fq => fq ≠ 0 ∧ Res b lam pos fq a), Wt b pos fq

open Classical in
theorem sum_resW_le {b : ℕ} (hb : 2 ≤ b) (lam : ℕ) (pos : ι → ℕ × ℕ) (hinj : Function.Injective pos)
    (hpw : ∀ i, (pos i).1 = 2 ∨ (pos i).1 = 3) (hp : ∀ i, (pos i).2 + 1 ≤ b) :
    ∑ a ∈ range (b ^ lam), resW b lam pos a
      ≤ ((b : ℝ) ^ 2) ^ Fintype.card ι * (6 * (b : ℝ) ^ (2 * kap) * ((b : ℝ) / 2) ^ lam) := by
  set C := 6 * (b : ℝ) ^ (2 * kap) * ((b : ℝ) / 2) ^ lam with hC
  have hC0 : 0 ≤ C := by positivity
  have hWnn : ∀ fq, 0 ≤ Wt b pos fq := fun fq => Finset.prod_nonneg (fun i _ => wt_nonneg _ _ _)
  unfold resW
  simp_rw [Finset.sum_filter]
  rw [Finset.sum_comm]
  calc ∑ fq ∈ Freq b pos, ∑ a ∈ range (b ^ lam),
        (if fq ≠ 0 ∧ Res b lam pos fq a then Wt b pos fq else 0)
      ≤ ∑ fq ∈ Freq b pos, Wt b pos fq * C := by
        apply Finset.sum_le_sum
        intro fq hfq
        by_cases h0 : fq = 0
        · simp only [h0, ne_eq, not_true_eq_false, false_and, ↓reduceIte, Finset.sum_const_zero]
          exact mul_nonneg (hWnn _) hC0
        by_cases hW : Wt b pos fq = 0
        · simp [hW]
        simp only [h0, ne_eq, not_false_eq_true, true_and]
        rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, mul_comm]
        apply mul_le_mul_of_nonneg_left _ (hWnn _)
        have := card_res_le hb lam pos hinj hpw hfq h0 hW
        convert this using 3
    _ = (∑ fq ∈ Freq b pos, Wt b pos fq) * C := by rw [Finset.sum_mul]
    _ ≤ ((b : ℝ) ^ 2) ^ Fintype.card ι * C :=
        mul_le_mul_of_nonneg_right (sum_Wt_le (by omega) pos hp) hC0

end config

/-- D4.8: a prefix `a' ≡ -1 (mod b)` that is good for every configuration of a family -/
theorem exists_prefix {b lam : ℕ} (hb : 2 ^ 100 ≤ b) (hlam : 800 * (Nat.log 2 b + 1) ≤ lam)
    (𝒥 : Finset (Finset (ℕ × ℕ))) (h𝒥 : (𝒥.card : ℝ) ≤ (b : ℝ) ^ 5)
    (hJ : ∀ J ∈ 𝒥, J.card ≤ 4 ∧ ∀ p ∈ J, (p.1 = 2 ∨ p.1 = 3) ∧ p.2 + 1 ≤ b) :
    ∃ a' : ℕ, a' < b ^ lam ∧ a' % b = b - 1 ∧
      ∀ J ∈ 𝒥, resW b lam (fun p : J => (p : ℕ × ℕ)) a' ≤ ((b : ℝ) ^ 14)⁻¹ := by
  have hb2 : 2 ≤ b := le_trans (by norm_num) hb
  have hb6 : 6 ≤ b := le_trans (by norm_num) hb
  have hl : 1 ≤ lam := by omega
  have hbpos : (0 : ℝ) < b := by exact_mod_cast (show 0 < b by omega)
  set C := 6 * (b : ℝ) ^ (2 * kap) * ((b : ℝ) / 2) ^ lam with hC
  have hC0 : 0 ≤ C := by positivity
  set P := (range (b ^ lam)).filter (fun a => a % b = b - 1) with hP
  have hPcard : P.card = b ^ (lam - 1) := card_prefix hb2 hl
  have hPne : P.Nonempty := by
    rw [← Finset.card_pos, hPcard]; positivity
  have hRnn : ∀ (J : Finset (ℕ × ℕ)) (a : ℕ), 0 ≤ resW b lam (fun p : J => (p : ℕ × ℕ)) a := by
    intro J a
    unfold resW
    exact Finset.sum_nonneg (fun fq _ => Finset.prod_nonneg (fun i _ => wt_nonneg _ _ _))
  have hJsum : ∀ J ∈ 𝒥,
      ∑ a ∈ range (b ^ lam), resW b lam (fun p : J => (p : ℕ × ℕ)) a ≤ (b : ℝ) ^ 8 * C := by
    intro J hJ'
    obtain ⟨h4, hJp⟩ := hJ J hJ'
    have := sum_resW_le hb2 lam (fun p : J => (p : ℕ × ℕ)) Subtype.val_injective
      (fun p => (hJp p p.2).1) (fun p => (hJp p p.2).2)
    refine this.trans ?_
    rw [Fintype.card_coe]
    apply mul_le_mul_of_nonneg_right _ hC0
    rw [← pow_mul]
    exact pow_le_pow_right₀ (by exact_mod_cast (show 1 ≤ b by omega)) (by omega)
  have hkey : (6 : ℝ) * (b : ℝ) ^ 758 ≤ 2 ^ lam := by
    have h1 : b < 2 ^ (Nat.log 2 b + 1) := Nat.lt_pow_succ_log_self (by norm_num) b
    have h2 : b ^ 800 ≤ 2 ^ lam := by
      calc b ^ 800 ≤ (2 ^ (Nat.log 2 b + 1)) ^ 800 := Nat.pow_le_pow_left h1.le 800
        _ = 2 ^ (800 * (Nat.log 2 b + 1)) := by rw [← pow_mul, mul_comm]
        _ ≤ 2 ^ lam := Nat.pow_le_pow_right (by norm_num) hlam
    have h3 : 6 * b ^ 758 ≤ b ^ 800 := by
      have : 6 ≤ b ^ 42 := le_trans hb6 (Nat.le_self_pow (by norm_num) b)
      calc 6 * b ^ 758 ≤ b ^ 42 * b ^ 758 := Nat.mul_le_mul_right _ this
        _ = b ^ 800 := by rw [← pow_add]
    exact_mod_cast h3.trans h2
  have harith : (b : ℝ) ^ 5 * ((b : ℝ) ^ 8 * C) ≤ (P.card : ℝ) * ((b : ℝ) ^ 14)⁻¹ := by
    rw [hPcard, hC]
    obtain ⟨m, rfl⟩ : ∃ m, lam = m + 1 := ⟨lam - 1, by omega⟩
    have hk : 2 * kap = 730 := by norm_num [kap]
    rw [hk, Nat.add_sub_cancel]
    push_cast
    have e : (b : ℝ) ^ 5 * ((b : ℝ) ^ 8 * (6 * (b : ℝ) ^ 730 * ((b : ℝ) / 2) ^ (m + 1)))
        * (b : ℝ) ^ 14 = (6 * (b : ℝ) ^ 758) * (b : ℝ) ^ m / 2 ^ (m + 1) := by
      rw [div_pow]; field_simp; ring
    rw [le_mul_inv_iff₀ (by positivity), e, div_le_iff₀ (by positivity)]
    calc 6 * (b : ℝ) ^ 758 * (b : ℝ) ^ m ≤ 2 ^ (m + 1) * (b : ℝ) ^ m :=
          mul_le_mul_of_nonneg_right hkey (by positivity)
      _ = (b : ℝ) ^ m * 2 ^ (m + 1) := mul_comm _ _
  have htotal : ∑ a ∈ P, ∑ J ∈ 𝒥, resW b lam (fun p : J => (p : ℕ × ℕ)) a
      ≤ ∑ a ∈ P, ((b : ℝ) ^ 14)⁻¹ := by
    rw [Finset.sum_comm]
    calc ∑ J ∈ 𝒥, ∑ a ∈ P, resW b lam (fun p : J => (p : ℕ × ℕ)) a
        ≤ ∑ J ∈ 𝒥, (b : ℝ) ^ 8 * C := by
          apply Finset.sum_le_sum
          intro J hJ'
          exact (Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
            (fun a _ _ => hRnn J a)).trans (hJsum J hJ')
      _ = (𝒥.card : ℝ) * ((b : ℝ) ^ 8 * C) := by rw [Finset.sum_const, nsmul_eq_mul]
      _ ≤ (b : ℝ) ^ 5 * ((b : ℝ) ^ 8 * C) := mul_le_mul_of_nonneg_right h𝒥 (by positivity)
      _ ≤ (P.card : ℝ) * ((b : ℝ) ^ 14)⁻¹ := harith
      _ = ∑ a ∈ P, ((b : ℝ) ^ 14)⁻¹ := by rw [Finset.sum_const, nsmul_eq_mul]
  obtain ⟨a', ha'P, ha'⟩ := Finset.exists_le_of_sum_le hPne htotal
  rw [hP, Finset.mem_filter, Finset.mem_range] at ha'P
  refine ⟨a', ha'P.1, ha'P.2, fun J hJ' => le_trans ?_ ha'⟩
  exact Finset.single_le_sum (f := fun J : Finset (ℕ × ℕ) => resW b lam (fun p : J => (p : ℕ × ℕ)) a')
    (fun J _ => hRnn J a') hJ'

end Conj6
