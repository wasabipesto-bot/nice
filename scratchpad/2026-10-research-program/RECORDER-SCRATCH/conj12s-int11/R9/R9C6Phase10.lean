import R9C6Phase9

/-!
# Round 9, leg L11, part 10: one alias of a line mode, in A1's form (`R9C6Phase10`)

For the modes `±k(L, n)` and an alias `s`, A1's summand (without the address weight) is at most
`l11_G(s + c)` (resp. `l11_G(−s + c)`) plus its `√d/T` allowance.
-/

set_option linter.unusedVariables false

namespace F12S.R9

open Real Finset F12S F12S.R8 F12S.R6

theorem l11_rN_dvd_m (m : ℕ) (R : ℤ) (L : ℕ) (n : ℤ) : rN m R L n ∣ m := by
  unfold rN
  exact Nat.div_dvd_of_dvd (by have := Int.gcd_dvd_left (m : ℤ) ((L : ℤ) + n * R); exact_mod_cast this)

/-- the charge in the sign-symmetric form: `fejQ(εtX, εtX(k₀ + 1/m)) ≤ qR(|P|, d)/√d + √d/T` for `t = P/d` -/
theorem l11_charge_t {m x : ℕ} (hm : 1000000000 ≤ m) (hco : Nat.Coprime x m) (hS : ¬ Small4 m x)
    {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)]) {L : ℕ} {n : ℤ} (hL1 : 1 ≤ L) (hL2 : L ≤ 2)
    (hn : n ≠ 0) (hcop : Int.gcd L n = 1) (hN9 : n.natAbs ≤ 9)
    {d : ℕ} (hd1 : 1 ≤ d) (hdm : d ∣ m) {P : ℤ} (hPd : Int.gcd P d = 1) (k₀ : ℤ) (ε : ℤ) (hε : ε = 1 ∨ ε = -1) :
    fejQ (Tw m) ((ε : ℝ) * ((P : ℝ) / d) * (x : ℝ) ^ 3)
        ((ε : ℝ) * ((P : ℝ) / d) * (x : ℝ) ^ 3 * ((k₀ : ℝ) + 1 / (m : ℝ))) ≤
      LayerI.C62.qR L n.natAbs (rN m R L n) P.natAbs d / √(d : ℝ) + √(d : ℝ) / (Tw m) := by
  have hPd' : Int.gcd (ε * P) d = 1 := by
    rcases hε with h | h <;> subst h <;> simpa using hPd
  have h := l11_charge hm hco hS hR hL1 hL2 hn hcop hN9 hd1 hdm hPd' k₀
  have hab : (ε * P).natAbs = P.natAbs := by rcases hε with h | h <;> subst h <;> simp
  rw [hab] at h
  have e : (((ε * P * (x : ℤ) ^ 3 : ℤ) : ℝ) / d) = (ε : ℝ) * ((P : ℝ) / d) * (x : ℝ) ^ 3 := by
    push_cast; ring
  rw [e] at h
  exact h

theorem l11_Hs_eps (a y : ℝ) {ε : ℤ} (hε : ε = 1 ∨ ε = -1) : Hs a ((ε : ℝ) * y) = Hs a y := by
  rcases hε with h | h <;> subst h
  · simp
  · simp only [Int.cast_neg, Int.cast_one, neg_mul, one_mul]; exact nm_Hs_neg a y

set_option maxHeartbeats 1000000 in
/-- one alias of the mode `εk(L, n)` in A1's form -/
theorem l11_line_alias {m x : ℕ} (hm : 1000000000 ≤ m) (hco : Nat.Coprime x m) (hS : ¬ Small4 m x)
    {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)]) {L : ℕ} {n : ℤ} (hL1 : 1 ≤ L) (hL2 : L ≤ 2)
    (hn : n ≠ 0) (hcop : Int.gcd L n = 1) (hN9 : n.natAbs ≤ 9) (k : ℕ) (k₀ : ℤ) :
    ∃ c : ℤ, (k = 0 → c = 0) ∧ ∀ (s ε : ℤ), (ε = 1 ∨ ε = -1) → (k = 0 → s ≠ 0) →
      Hs aTL (((ε * k * n : ℤ) : ℝ) * R / m + ((ε * s : ℤ) : ℝ)) *
        Hs aTL (((ε * k * L : ℤ) : ℝ) - (((ε * k * n : ℤ) : ℝ) * R / m + ((ε * s : ℤ) : ℝ))) *
        fejQ (Tw m) ((((ε * k * n : ℤ) : ℝ) * R / m + ((ε * s : ℤ) : ℝ) + ((ε * k * L : ℤ) : ℝ) / m) * (x : ℝ) ^ 3)
          ((((ε * k * n : ℤ) : ℝ) * R / m + ((ε * s : ℤ) : ℝ) + ((ε * k * L : ℤ) : ℝ) / m) * (x : ℝ) ^ 3 *
            ((k₀ : ℝ) + 1 / (m : ℝ))) ≤
      l11_G m L n.natAbs (rN m R L n)
          ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (rN m R L n : ℤ)).toNat k (s + c) +
        Hs aTL (((k : ℝ) * n) * R / m + s) * Hs aTL ((k * L : ℝ) - (((k : ℝ) * n) * R / m + s)) *
          (√((rN m R L n / Nat.gcd k (rN m R L n) : ℕ) : ℝ) / (Tw m)) := by
  have hm0 : 0 < m := by omega
  obtain ⟨c, hc0, hc⟩ := l11_alias_real hm0 R L n k
  refine ⟨c, hc0, fun s ε hε hs => ?_⟩
  set r := rN m R L n with hr
  set u₀ : ℕ := ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (r : ℤ)).toNat with hu₀
  set e := Nat.gcd k r with he
  set d := r / e with hd
  set v₀ := k * u₀ % r / e with hv
  have hr1 : 1 ≤ r := l11_rN_pos hm0 R L n
  have hepos : 0 < e := Nat.gcd_pos_of_pos_right k (by omega)
  have hd1 : 1 ≤ d := Nat.div_pos (Nat.gcd_le_right _ (by omega)) hepos
  have hdm : d ∣ m := (Nat.div_dvd_of_dvd (Nat.gcd_dvd_right k r)).trans (l11_rN_dvd_m m R L n)
  set P : ℤ := (s + c) * (d : ℤ) + (v₀ : ℤ) with hP
  have hPd : Int.gcd P d = 1 := l11_P_coprime hm0 R L n k (s + c)
  have hdR : (d : ℝ) ≠ 0 := by exact_mod_cast (by omega : d ≠ 0)
  have hmR : (m : ℝ) ≠ 0 := by exact_mod_cast hm0.ne'
  have ht := hc s
  have htP : ((P : ℤ) : ℝ) / d = ((s + c : ℤ) : ℝ) + (v₀ : ℝ) / d := by
    rw [hP]; push_cast; field_simp
  -- the three arguments
  have h1 : ((ε * k * n : ℤ) : ℝ) * R / m + ((ε * s : ℤ) : ℝ) =
      (ε : ℝ) * (((P : ℤ) : ℝ) / d - (k * L : ℝ) / m) := by
    rw [htP, ← ht]; push_cast; ring
  have h2 : ((ε * k * L : ℤ) : ℝ) - (((ε * k * n : ℤ) : ℝ) * R / m + ((ε * s : ℤ) : ℝ)) =
      (ε : ℝ) * ((k * L : ℝ) - ((P : ℤ) : ℝ) / d + (k * L : ℝ) / m) := by
    rw [h1]; push_cast; ring
  have h3 : ((ε * k * n : ℤ) : ℝ) * R / m + ((ε * s : ℤ) : ℝ) + ((ε * k * L : ℤ) : ℝ) / m =
      (ε : ℝ) * (((P : ℤ) : ℝ) / d) := by
    rw [h1]; push_cast; ring
  have h4 : ((k : ℝ) * n) * R / m + s = ((P : ℤ) : ℝ) / d - (k * L : ℝ) / m := by
    rw [htP, ← ht]; ring
  rw [h2, h3, h1, l11_Hs_eps _ _ hε, l11_Hs_eps _ _ hε, h4]
  have hq := l11_charge_t hm hco hS hR hL1 hL2 hn hcop hN9 hd1 hdm hPd k₀ ε hε
  have hG : l11_G m L n.natAbs r u₀ k (s + c) =
      Hs aTL (((P : ℤ) : ℝ) / d - (k * L : ℝ) / m) * Hs aTL ((k * L : ℝ) - ((P : ℤ) : ℝ) / d + (k * L : ℝ) / m) *
        (LayerI.C62.qR L n.natAbs r P.natAbs d / √(d : ℝ)) := by
    unfold l11_G
    rw [if_neg]
    · rintro ⟨hk, hsc⟩
      have := hc0 hk; rw [this, add_zero] at hsc; exact hs hk hsc
  rw [hG]
  have e5 : (k * L : ℝ) - (((P : ℤ) : ℝ) / d - (k * L : ℝ) / m) =
      (k * L : ℝ) - ((P : ℤ) : ℝ) / d + (k * L : ℝ) / m := by ring
  rw [e5]
  have hH : 0 ≤ Hs aTL (((P : ℤ) : ℝ) / d - (k * L : ℝ) / m) *
      Hs aTL ((k * L : ℝ) - ((P : ℤ) : ℝ) / d + (k * L : ℝ) / m) :=
    mul_nonneg (nm_Hs_nonneg l11_aTL_pos.le _) (nm_Hs_nonneg l11_aTL_pos.le _)
  have := mul_le_mul_of_nonneg_left hq hH
  have e6 : ((ε : ℝ) * (((P : ℤ) : ℝ) / d)) * (x : ℝ) ^ 3 = (ε : ℝ) * (((P : ℤ) : ℝ) / d) * (x : ℝ) ^ 3 := rfl
  linarith

end F12S.R9
