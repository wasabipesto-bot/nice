import Edge.Defs

/-! # Edge.Arith: E-D1's arithmetic and the counting lemmas (BLUEPRINT-E §5.2)

All proved (scratch `Try1`, `Try2`, `Try4`, `Try5`). `card_midE` is here, not in `Edge.LLN`, because
`Edge.Theta` needs it too. -/

set_option linter.unusedVariables false

open Finset WeylTop

namespace Edge

/-- E-D1: a low part divisible by no `p ^ lam` (`p ∣ b` prime) has `gcd(n₀, b^N) ∣ b^(lam-1)` -/
theorem gcd_dvd_of_primepow_free {b lam n₀ : ℕ} (hb : 2 ≤ b) (hl : 1 ≤ lam)
    (hdiv : ∀ p ∈ b.primeFactors, ¬ p ^ lam ∣ n₀) (N : ℕ) :
    Nat.gcd n₀ (b ^ N) ∣ b ^ (lam - 1) := by
  have hb0 : b ≠ 0 := by omega
  have hn0 : n₀ ≠ 0 := by
    rintro rfl
    obtain ⟨p, hp, hpb⟩ := Nat.exists_prime_and_dvd (show b ≠ 1 by omega)
    exact hdiv p (Nat.mem_primeFactors.2 ⟨hp, hpb, hb0⟩) (dvd_zero _)
  have hg0 : Nat.gcd n₀ (b ^ N) ≠ 0 := Nat.gcd_ne_zero_left hn0
  have hbr0 : b ^ (lam - 1) ≠ 0 := pow_ne_zero _ hb0
  rw [← Nat.factorization_prime_le_iff_dvd hg0 hbr0]
  intro p hp
  rw [Nat.factorization_pow]
  simp only [Finsupp.smul_apply, smul_eq_mul]
  by_cases hpb : p ∣ b
  · have h1 : (Nat.gcd n₀ (b ^ N)).factorization p ≤ n₀.factorization p :=
      (Nat.factorization_le_iff_dvd hg0 hn0).2 (Nat.gcd_dvd_left _ _) p
    have h2 : n₀.factorization p < lam := by
      by_contra h
      exact hdiv p (Nat.mem_primeFactors.2 ⟨hp, hpb, hb0⟩)
        ((hp.pow_dvd_iff_le_factorization hn0).2 (not_lt.1 h))
    have h3 : 1 ≤ b.factorization p := hp.factorization_pos_of_dvd hb0 hpb
    calc (Nat.gcd n₀ (b ^ N)).factorization p ≤ lam - 1 := by omega
      _ ≤ (lam - 1) * b.factorization p := Nat.le_mul_of_pos_right _ h3
  · have h1 : (Nat.gcd n₀ (b ^ N)).factorization p ≤ (b ^ N).factorization p :=
      (Nat.factorization_le_iff_dvd hg0 (pow_ne_zero _ hb0)).2 (Nat.gcd_dvd_right _ _) p
    rw [Nat.factorization_pow] at h1
    simp only [Finsupp.smul_apply, smul_eq_mul, Nat.factorization_eq_zero_of_not_dvd hpb,
      mul_zero] at h1
    omega

/-- E-D1: the factor `n₀` cancels -/
theorem dvd_of_mul_primepow_free {b lam n₀ N : ℕ} (hb : 2 ≤ b) (hl : 1 ≤ lam)
    (hdiv : ∀ p ∈ b.primeFactors, ¬ p ^ lam ∣ n₀) (hN : 2 * lam ≤ N + 1) {Z : ℤ}
    (h : (b : ℤ) ^ N ∣ Z * (n₀ : ℤ)) : (b : ℤ) ^ lam ∣ Z := by
  have hg := gcd_dvd_of_primepow_free hb hl hdiv N
  have h1 : (b : ℤ) ^ N ∣ Z * ((Nat.gcd n₀ (b ^ N) : ℕ) : ℤ) := by
    rw [Nat.gcd_eq_gcd_ab n₀ (b ^ N), mul_add]
    refine dvd_add ?_ ?_
    · rw [← mul_assoc]; exact Dvd.dvd.mul_right h _
    · push_cast
      exact Dvd.dvd.mul_left (Dvd.intro _ rfl) Z
  have h2 : (b : ℤ) ^ N ∣ Z * (b : ℤ) ^ (lam - 1) := by
    refine h1.trans (mul_dvd_mul_left Z ?_)
    have := Int.natCast_dvd_natCast.2 hg
    push_cast at this
    exact this
  obtain ⟨M, hM⟩ : ∃ M, N = M + (lam - 1) := ⟨N - (lam - 1), by omega⟩
  rw [hM, pow_add] at h2
  have hb0 : (b : ℤ) ^ (lam - 1) ≠ 0 := pow_ne_zero _ (by exact_mod_cast (by omega : b ≠ 0))
  have h3 : (b : ℤ) ^ M ∣ Z := (mul_dvd_mul_iff_right hb0).1 h2
  exact (pow_dvd_pow _ (by omega : lam ≤ M)).trans h3

/-- `2^80·δ⁻²⁶·b^m < b^(m+κ+1)` for `δ = b⁻ᵈ`, `κ = 26d+1`, in ℕ -/
theorem big_ltK {b : ℕ} (hb : 2 ^ 80 ≤ b) (d m : ℕ) :
    2 ^ 80 * (b ^ d) ^ 26 * b ^ m < b ^ (m + (26 * d + 1) + 1) := by
  have h2 : 2 ≤ b := le_trans (by norm_num) hb
  have hsq : 2 ^ 80 < b ^ 2 := lt_of_le_of_lt hb (by nlinarith)
  have hP : 0 < (b ^ d) ^ 26 * b ^ m := by
    have : 0 < b := by omega
    positivity
  calc 2 ^ 80 * (b ^ d) ^ 26 * b ^ m = 2 ^ 80 * ((b ^ d) ^ 26 * b ^ m) := by ring
    _ < b ^ 2 * ((b ^ d) ^ 26 * b ^ m) := Nat.mul_lt_mul_of_pos_right hsq hP
    _ = b ^ (m + (26 * d + 1) + 1) := by ring

theorem big_leK {b : ℕ} (hb : 2 ^ 80 ≤ b) (d : ℕ) : 2 ^ 68 * (b ^ d) ^ 22 ≤ b ^ (26 * d + 1) := by
  have h2 : 2 ≤ b := le_trans (by norm_num) hb
  calc 2 ^ 68 * (b ^ d) ^ 22 ≤ b * (b ^ d) ^ 22 :=
        Nat.mul_le_mul_right _ (le_trans (by norm_num) hb)
    _ = b ^ (d * 22 + 1) := by rw [← pow_mul, ← pow_succ']
    _ ≤ b ^ (26 * d + 1) := Nat.pow_le_pow_right (by omega) (by omega)

theorem card_div_le {b : ℕ} (hb : 2 ≤ b) (lam : ℕ) :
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

theorem card_famE_le {b : ℕ} (hb : 4 ≤ b) (j : ℕ) : (famE b j).card ≤ b ^ (2 * j) := by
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

theorem big_ell2 (l : ℕ) (hl : 100 ≤ l) : 10 ^ 9 * (l + 1) ^ 2 ≤ 2 ^ l := by
  induction l, hl using Nat.le_induction with
  | base => norm_num
  | succ l hl ih =>
    rw [pow_succ 2 l]
    nlinarith

theorem block_mod {b lam s T : ℕ} (hs : lam ≤ s) (H a : ℕ) :
    (H * b ^ (s + T) + a) % b ^ lam = a % b ^ lam := by
  obtain ⟨q, hq⟩ : b ^ lam ∣ b ^ (s + T) := pow_dvd_pow b (by omega)
  rw [hq, show H * (b ^ lam * q) + a = a + b ^ lam * (H * q) by ring, Nat.add_mul_mod_self_left]

/-- the number of middle positions -/
theorem card_midE (lamv kapv s m : ℕ) :
    (midE lamv kapv s m).card
      = (2 * m - kapv - 2 + 1 - (s + 2 * lamv)) + (3 * m - kapv - 2 + 1 - (s + 2 * lamv)) := by
  unfold midE
  rw [card_union_of_disjoint]
  · simp only [card_product, card_singleton, Nat.card_Icc, one_mul]
  · rw [disjoint_left]
    intro p hp hq
    simp only [mem_product, mem_singleton] at hp hq
    omega

end Edge
