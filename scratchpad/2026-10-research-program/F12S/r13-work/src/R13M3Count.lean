import R13Defs

/-!
# Round 13, leg M3 (`R13M3Count`): `sub_count` (XII5 Lemma 9, the count)

Part of `F12S/conj12s`, a Lean check of the assembly of a written proof from named hypotheses; it is NOT a Lean
proof of conjecture 12. Frozen statement M3 of `F12S/DESIGN-ROUND13.md` (`sketch/round13/R13Layer.lean`).

Since `k ∣ m`, `aᵢ − aᵢ' + e ≡ (i − i')·s + e (mod k)`. With `g = gcd(s, m)`, `s = g·s'`, `k = g·q` and
`gcd(s', q) = 1`, the indices `i'` of one value of `e ∈ {0, 1, −1}` are pairwise congruent modulo `q`, so at most
`1 + (T − 1)/q = 1 + (T − 1)·g/k` of them lie below `T`. For `g ≠ 1` only `e = 0` occurs (`g ∣ e`), for `g = 1`
the three classes are added (`c_g = 3`). Helpers carry the prefix `m3_`.
-/

namespace F12S.R13

open Real Finset F12S

/-- in `range T`, a set of pairwise congruent indices modulo `q` has `card·q ≤ T − 1 + q` -/
lemma m3_class (T q : ℕ) (P : ℕ → Prop) [DecidablePred P]
    (hP : ∀ a b, P a → P b → a % q = b % q) :
    ((range T).filter P).card * q ≤ T - 1 + q := by
  rcases Nat.eq_zero_or_pos T with rfl | hT
  · simp
  have hc : ((range T).filter P).card ≤ (range ((T - 1) / q + 1)).card := by
    apply Finset.card_le_card_of_injOn (fun a => a / q)
    · intro a ha
      simp only [Finset.coe_filter, Finset.mem_range, Set.mem_ofPred_eq, Finset.coe_range,
        Set.mem_Iio] at ha ⊢
      have : a / q ≤ (T - 1) / q := Nat.div_le_div_right (by omega)
      omega
    · intro a ha b hb hab
      simp only [Finset.coe_filter, Finset.mem_range, Set.mem_ofPred_eq] at ha hb
      have h1 := hP a b ha.2 hb.2
      simp only at hab
      rw [← Nat.div_add_mod a q, ← Nat.div_add_mod b q, hab, h1]
  rw [Finset.card_range] at hc
  calc ((range T).filter P).card * q ≤ ((T - 1) / q + 1) * q := Nat.mul_le_mul_right q hc
    _ = (T - 1) / q * q + q := by ring
    _ ≤ T - 1 + q := by have := Nat.div_mul_le_self (T - 1) q; omega

/-- reduction modulo `m` does not change a congruence modulo a divisor `k` of `m` -/
lemma m3_key {m k : ℤ} (hk : k ∣ m) (x y e : ℤ) (h : k ∣ x % m - y % m + e) : k ∣ x - y + e := by
  have h2 : k ∣ (x % m - y % m + e) - (x - y + e) := by
    have : (x % m - y % m + e) - (x - y + e) = m * (y / m - x / m) := by
      rw [Int.emod_def, Int.emod_def]; ring
    rw [this]; exact Dvd.dvd.mul_right hk _
  have := dvd_sub h h2
  rwa [sub_sub_cancel] at this

/-- two indices of one class `e` are congruent modulo `q` -/
lemma m3_pair {s s' : ℤ} {k g q : ℕ} (hg0 : g ≠ 0) (hk : (k : ℤ) = g * q) (hs : s = g * s')
    (hcop : IsCoprime (q : ℤ) s') (i e : ℤ) (a b : ℕ)
    (ha : (k : ℤ) ∣ (i - a) * s + e) (hb : (k : ℤ) ∣ (i - b) * s + e) : a % q = b % q := by
  have h1 : (k : ℤ) ∣ ((b : ℤ) - a) * s := by
    have := dvd_sub ha hb
    have e1 : (i - a) * s + e - ((i - b) * s + e) = ((b : ℤ) - a) * s := by ring
    rwa [e1] at this
  rw [hk, hs, show ((b : ℤ) - a) * (g * s') = (g : ℤ) * (((b : ℤ) - a) * s') by ring] at h1
  have h2 : (q : ℤ) ∣ ((b : ℤ) - a) * s' :=
    (mul_dvd_mul_iff_left (by exact_mod_cast hg0 : (g : ℤ) ≠ 0)).mp h1
  have h3 : (q : ℤ) ∣ (b : ℤ) - a := hcop.dvd_of_dvd_mul_right h2
  exact (Nat.modEq_iff_dvd.mpr h3)

/-- M3 `sub_count` (XII5 Lemma 9, the count): along the progression `aᵢ = [ℓ + (a₀ + i)s]ₘ`, for `k | m` with
`g = gcd(s, m) | k`, the indices `i' < T` with `aᵢ − aᵢ' ≡ 0, ±1 (mod k)` are at most `c_g·(1 + (T − 1)g/k)` -/
theorem sub_count {m k T : ℕ} (hm : 2 ≤ m) (hk : k ∣ m) (s ℓ a₀ : ℤ) (hg : Int.gcd s (m : ℤ) ∣ k) (i : ℕ) :
    (((Finset.range T).filter (fun i' : ℕ =>
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ)) % (k : ℤ) = 0 ∨
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) + 1) % (k : ℤ) = 0 ∨
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) - 1) % (k : ℤ) = 0)).card : ℝ) ≤
      (cg (Int.gcd s (m : ℤ)) : ℝ) * (1 + ((T : ℝ) - 1) * (Int.gcd s (m : ℤ) : ℝ) / k) := by
  set g := Int.gcd s (m : ℤ) with hgdef
  have hm0 : (m : ℤ) ≠ 0 := by exact_mod_cast (show m ≠ 0 by omega)
  have hgpos : 0 < g := Int.gcd_pos_iff.mpr (Or.inr hm0)
  have hk0 : 0 < k := Nat.pos_of_ne_zero (by rintro rfl; simp at hk; omega)
  have hgk : g ≤ k := Nat.le_of_dvd hk0 hg
  set q := k / g with hqdef
  have hkq : k = g * q := (Nat.mul_div_cancel' hg).symm
  have hq0 : 0 < q := by
    rcases Nat.eq_zero_or_pos q with h | h
    · rw [h, mul_zero] at hkq; omega
    · exact h
  -- s = g·s', m = g·m', gcd(s', m') = 1, q ∣ m'
  have hgs : (g : ℤ) ∣ s := Int.gcd_dvd_left ..
  have hgm : (g : ℤ) ∣ (m : ℤ) := Int.gcd_dvd_right ..
  set s' := s / (g : ℤ) with hs'
  set m' := (m : ℤ) / (g : ℤ) with hm'
  have hs : s = g * s' := (Int.mul_ediv_cancel' hgs).symm
  have hmm : (m : ℤ) = g * m' := (Int.mul_ediv_cancel' hgm).symm
  have hcop0 : IsCoprime s' m' := Int.isCoprime_iff_gcd_eq_one.mpr (Int.gcd_div_gcd_div_gcd hgpos)
  have hkz : (k : ℤ) = g * q := by exact_mod_cast hkq
  have hqm : (q : ℤ) ∣ m' := by
    have hkm : (k : ℤ) ∣ (m : ℤ) := by exact_mod_cast hk
    rw [hkz, hmm] at hkm
    exact (mul_dvd_mul_iff_left (by exact_mod_cast hgpos.ne' : (g : ℤ) ≠ 0)).mp hkm
  have hcop : IsCoprime (q : ℤ) s' := (hcop0.of_isCoprime_of_dvd_right hqm).symm
  have hkmz : (k : ℤ) ∣ (m : ℤ) := by exact_mod_cast hk
  -- the three classes
  set x : ℕ → ℤ := fun j => ℓ + (a₀ + j) * s with hx
  have hxd : ∀ j : ℕ, x i - x j = ((i : ℤ) - j) * s := by intro j; simp only [hx]; ring
  have cls : ∀ e : ℤ, ∀ j : ℕ, (k : ℤ) ∣ x i % m - x j % m + e → (k : ℤ) ∣ ((i : ℤ) - j) * s + e := by
    intro e j h
    have := m3_key hkmz (x i) (x j) e h
    rwa [hxd] at this
  -- the bound for one class
  have one : ∀ e : ℤ, (((range T).filter (fun j : ℕ => (k : ℤ) ∣ x i % m - x j % m + e)).card) * q ≤
      T - 1 + q := by
    intro e
    apply m3_class T q
    intro a b ha hb
    exact m3_pair hgpos.ne' hkz hs hcop i e a b (cls e a ha) (cls e b hb)
  -- the filter as a union of the three classes
  have hsub : (Finset.range T).filter (fun i' : ℕ =>
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ)) % (k : ℤ) = 0 ∨
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) + 1) % (k : ℤ) = 0 ∨
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) - 1) % (k : ℤ) = 0) ⊆
      ((range T).filter (fun j : ℕ => (k : ℤ) ∣ x i % m - x j % m + 0)) ∪
      (((range T).filter (fun j : ℕ => (k : ℤ) ∣ x i % m - x j % m + 1)) ∪
       ((range T).filter (fun j : ℕ => (k : ℤ) ∣ x i % m - x j % m + (-1)))) := by
    intro j hj
    simp only [Finset.mem_filter, Finset.mem_union, Finset.mem_range] at hj ⊢
    obtain ⟨hjT, h0 | h1 | h2⟩ := hj
    · left; exact ⟨hjT, by rw [add_zero]; exact Int.dvd_of_emod_eq_zero h0⟩
    · right; left; exact ⟨hjT, Int.dvd_of_emod_eq_zero h1⟩
    · right; right; exact ⟨hjT, by rw [← sub_eq_add_neg]; exact Int.dvd_of_emod_eq_zero h2⟩
  -- T = 0
  rcases Nat.eq_zero_or_pos T with hT0 | hT
  · subst hT0
    simp only [Finset.range_zero, Finset.filter_empty, Finset.card_empty, Nat.cast_zero]
    have hcg : (0 : ℝ) ≤ cg g := Nat.cast_nonneg _
    have hkr : (0 : ℝ) < k := by exact_mod_cast hk0
    have h1 : (g : ℝ) / k ≤ 1 := (div_le_one hkr).mpr (by exact_mod_cast hgk)
    have h2 : 0 ≤ 1 + ((0 : ℝ) - 1) * g / k := by
      rw [show ((0 : ℝ) - 1) * g / k = -((g : ℝ) / k) by ring]; linarith
    exact mul_nonneg hcg h2
  have hqr : (0 : ℝ) < q := by exact_mod_cast hq0
  have hgr : (0 : ℝ) < g := by exact_mod_cast hgpos
  have hkr : (k : ℝ) = g * q := by exact_mod_cast hkq
  have hTr : ((T - 1 : ℕ) : ℝ) = (T : ℝ) - 1 := by rw [Nat.cast_sub hT]; simp
  -- the real bound of one class
  have oneR : ∀ c : ℕ, c * q ≤ T - 1 + q → (c : ℝ) ≤ 1 + ((T : ℝ) - 1) * g / k := by
    intro c hc
    have hc' : (c : ℝ) * q ≤ (T : ℝ) - 1 + q := by
      rw [← hTr]; exact_mod_cast hc
    rw [hkr, show ((T : ℝ) - 1) * g / (g * q) = ((T : ℝ) - 1) / q by field_simp]
    have : (c : ℝ) ≤ ((T : ℝ) - 1 + q) / q := (le_div_iff₀ hqr).mpr hc'
    calc (c : ℝ) ≤ ((T : ℝ) - 1 + q) / q := this
      _ = 1 + ((T : ℝ) - 1) / q := by field_simp; ring
  by_cases hg1 : g = 1
  · -- three classes
    have hcg : cg g = 3 := by simp [cg, hg1]
    rw [hcg]
    have hc := Finset.card_le_card hsub
    have hu1 := Finset.card_union_le ((range T).filter (fun j : ℕ => (k : ℤ) ∣ x i % m - x j % m + 0))
      (((range T).filter (fun j : ℕ => (k : ℤ) ∣ x i % m - x j % m + 1)) ∪
       ((range T).filter (fun j : ℕ => (k : ℤ) ∣ x i % m - x j % m + (-1))))
    have hu2 := Finset.card_union_le ((range T).filter (fun j : ℕ => (k : ℤ) ∣ x i % m - x j % m + 1))
       ((range T).filter (fun j : ℕ => (k : ℤ) ∣ x i % m - x j % m + (-1)))
    have b0 := oneR _ (one 0)
    have b1 := oneR _ (one 1)
    have b2 := oneR _ (one (-1))
    have hcR : (((Finset.range T).filter (fun i' : ℕ =>
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ)) % (k : ℤ) = 0 ∨
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) + 1) % (k : ℤ) = 0 ∨
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) - 1) % (k : ℤ) = 0)).card : ℝ) ≤
        (((range T).filter (fun j : ℕ => (k : ℤ) ∣ x i % m - x j % m + 0)).card : ℝ) +
        (((range T).filter (fun j : ℕ => (k : ℤ) ∣ x i % m - x j % m + 1)).card : ℝ) +
        (((range T).filter (fun j : ℕ => (k : ℤ) ∣ x i % m - x j % m + (-1))).card : ℝ) := by
      have : ((Finset.range T).filter (fun i' : ℕ =>
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ)) % (k : ℤ) = 0 ∨
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) + 1) % (k : ℤ) = 0 ∨
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) - 1) % (k : ℤ) = 0)).card ≤
        ((range T).filter (fun j : ℕ => (k : ℤ) ∣ x i % m - x j % m + 0)).card +
        ((range T).filter (fun j : ℕ => (k : ℤ) ∣ x i % m - x j % m + 1)).card +
        ((range T).filter (fun j : ℕ => (k : ℤ) ∣ x i % m - x j % m + (-1))).card := by omega
      exact_mod_cast this
    push_cast
    linarith
  · -- only the class `e = 0`
    have hcg : cg g = 1 := by simp [cg, hg1]
    rw [hcg, Nat.cast_one, one_mul]
    have hsub0 : (Finset.range T).filter (fun i' : ℕ =>
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ)) % (k : ℤ) = 0 ∨
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) + 1) % (k : ℤ) = 0 ∨
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) - 1) % (k : ℤ) = 0) ⊆
        (range T).filter (fun j : ℕ => (k : ℤ) ∣ x i % m - x j % m + 0) := by
      intro j hj
      have hj' := hsub hj
      simp only [Finset.mem_union, Finset.mem_filter] at hj' ⊢
      rcases hj' with h0 | h1 | h2
      · exact h0
      · exfalso
        have hgk' : (g : ℤ) ∣ (k : ℤ) := by rw [hkz]; exact Dvd.intro _ rfl
        have h3 := dvd_trans hgk' (cls 1 j h1.2)
        have h4 : (g : ℤ) ∣ ((i : ℤ) - j) * s := Dvd.dvd.mul_left hgs _
        have h5 : (g : ℤ) ∣ 1 := by
          have := dvd_sub h3 h4; rwa [add_sub_cancel_left] at this
        have : (g : ℤ) = 1 := Int.eq_one_of_dvd_one (by positivity) h5
        exact hg1 (by exact_mod_cast this)
      · exfalso
        have hgk' : (g : ℤ) ∣ (k : ℤ) := by rw [hkz]; exact Dvd.intro _ rfl
        have h3 := dvd_trans hgk' (cls (-1) j h2.2)
        have h4 : (g : ℤ) ∣ ((i : ℤ) - j) * s := Dvd.dvd.mul_left hgs _
        have h5 : (g : ℤ) ∣ -1 := by
          have := dvd_sub h3 h4; rwa [add_sub_cancel_left] at this
        have : (g : ℤ) = 1 := Int.eq_one_of_dvd_one (by positivity) (dvd_neg.mp h5)
        exact hg1 (by exact_mod_cast this)
    have hc := Finset.card_le_card hsub0
    have b0 := oneR _ (one 0)
    calc _ ≤ (((range T).filter (fun j : ℕ => (k : ℤ) ∣ x i % m - x j % m + 0)).card : ℝ) := by
          exact_mod_cast hc
      _ ≤ _ := b0

end F12S.R13
