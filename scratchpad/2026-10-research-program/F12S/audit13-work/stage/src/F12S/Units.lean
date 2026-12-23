import F12S.Inputs

/-!
# F12S: the joints and the units (`DESIGN.md` §3)

The eight joint lemmas of the sketch (`F12S/sketch/Design.lean` §7, unchanged), and C12.65 (c): a unit digit
`1 ≤ x < m`, `gcd(x, m) = 1`, is not long, derived from the fields `c12_64`, `c12_65a`, `c12_65b`.
-/

namespace F12S

open Niceness

/-! ## The joints -/

theorem jle_mono {b x N N' : ℕ} (h : JLe b x N) (hN : N ≤ N') : JLe b x N' := by
  unfold JLe at *
  rintro ⟨v, hv, hvL, hok⟩
  exact h ⟨v, by omega, hvL, hok⟩

theorem kle_mono {b x N N' : ℕ} (h : KLe b x N) (hN : N ≤ N') : KLe b x N' := by
  unfold KLe KGe at *
  rintro (h7 | ⟨u, hu, huL, hok⟩)
  · exact h (Or.inl (by omega))
  · exact h (Or.inr ⟨u, by omega, huL, hok⟩)

/-- the joint C12.15 Theorem E → (H) of C12.16 -/
theorem hypH_of_E (P : ℕ)
    (hE : ∀ x, K3 P x → JLe (3 * P + 1) x (cdiv (13 * (3 * P)) 100 - 1) ∧
      KLe (3 * P + 1) x (cdiv (13 * (3 * P)) 100 - 1)) : HypH P := by
  intro x hx
  have hle : cdiv (13 * (3 * P)) 100 - 1 ≤ Lw (3 * P + 1) - cdiv (7 * (3 * P)) 100 := by
    unfold Lw cdiv; omega
  exact ⟨jle_mono (hE x hx).1 hle, kle_mono (hE x hx).2 hle⟩

/-- the joint 2^i in the gap → C12.37's range -/
theorem pow_range {i : ℕ} (h : 16000000 < 2 ^ i) : 24 ≤ i := by
  by_contra hi
  have : 2 ^ i ≤ 8388608 :=
    calc 2 ^ i ≤ 2 ^ 23 := Nat.pow_le_pow_right (by norm_num) (by omega)
      _ = 8388608 := by norm_num
  omega

/-- the conversion (g, Q, t) ↦ (g; Q; g·t) on the eleven and on the three -/
theorem eleven_conv : ∀ e ∈ ElevenU, (e.1, e.2.1, e.1 * e.2.2) ∈ ElevenT := by decide
theorem resid_conv : ∀ e ∈ ResidU, (e.1, e.2.1, e.1 * e.2.2) ∈ ResidT := by decide

/-- the forced ranges of the four prime families -/
theorem ranges (P : ℕ) :
    (16000000 < 3 * P → 3700000 ≤ P) ∧ (16000000 < 4 * P → 4000000 ≤ P) ∧
    (16000000 < 8 * P → 2000000 ≤ P) ∧ (16000000 < 9 * P → 1000000 ≤ P) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro h <;> omega

/-- the gcd step: a non-unit has g = gcd(m, x²) > 1 -/
theorem g_gt_one {m x : ℕ} (hm : 0 < m) (h : ¬ Nat.Coprime x m) : 1 < gN m x := by
  unfold gN
  have h1 : Nat.gcd x m ∣ Nat.gcd m (x ^ 2) :=
    Nat.dvd_gcd (Nat.gcd_dvd_right x m) ((Nat.gcd_dvd_left x m).trans (dvd_pow_self x two_ne_zero))
  have h2 : 0 < Nat.gcd m (x ^ 2) := Nat.gcd_pos_of_pos_left _ hm
  have h3 : Nat.gcd x m ≠ 1 := h
  have h4 : 0 < Nat.gcd x m := Nat.gcd_pos_of_pos_right _ hm
  have := Nat.le_of_dvd h2 h1
  omega

/-! ## The units: C12.65 (c) -/

/-- C12.65 (c): for `m ≥ 16·10⁶`, no unit digit `1 ≤ x < m` is long. From C12.64 (the list), C12.65 (a)
(the square residuals) and C12.65 (b) (the cube residuals), case by case on `t₀ ≤ 20` and on `Z ∈ {±1, ±2}`. -/
theorem unit_not_long (I : Inputs) {m x : ℕ} (hm : 16000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hc : Nat.Coprime x m) : ¬ Long (m + 1) x := by
  intro hL
  obtain ⟨hsmall, hbig⟩ := I.c12_64 m x hm hx1 hxm hc hL
  by_cases ht : t0 m x ≤ 20
  · obtain ⟨Z, hZ, hdvd, h1, h2⟩ := hsmall ht
    refine I.c12_65b m x Z hm hx1 hxm hc hZ ?_ hL
    have hZ' : Z = 1 ∨ Z = -1 ∨ Z = 2 ∨ Z = -2 := by simpa using hZ
    rcases hZ' with rfl | rfl | rfl | rfl
    · exact Or.inr (Or.inl ⟨rfl, h1 rfl, hdvd⟩)
    · exact Or.inr (Or.inl ⟨rfl, h1 rfl, hdvd⟩)
    · exact Or.inr (Or.inr (Or.inr ⟨rfl, h2 rfl, hdvd⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨rfl, h2 rfl, hdvd⟩))
  · have ht' : 21 ≤ t0 m x := by omega
    rcases hbig ht' with ⟨N, hN1, hN5, hd | hd⟩ | ⟨Z, hZ, hH⟩ | ⟨Z, hZ, hH⟩
    · have hab : |N| = N := abs_of_pos (by omega)
      exact I.c12_65a m x N hm hx1 hxm hc (by rw [hab]; exact hN1) (by rw [hab]; exact hN5) hd ht' hL
    · have hab : |(-N)| = N := by rw [abs_neg]; exact abs_of_pos (by omega)
      exact I.c12_65a m x (-N) hm hx1 hxm hc (by rw [hab]; exact hN1) (by rw [hab]; exact hN5)
        (by rwa [sub_neg_eq_add]) ht' hL
    · have hZ' : Z = 1 ∨ Z = -1 := by simpa using hZ
      rcases hZ' with rfl | rfl
      · exact I.c12_65b m x 1 hm hx1 hxm hc (by simp) (Or.inl ⟨rfl, hH⟩) hL
      · exact I.c12_65b m x (-1) hm hx1 hxm hc (by simp) (Or.inl ⟨rfl, hH⟩) hL
    · have hZ' : Z = 2 ∨ Z = -2 := by simpa using hZ
      rcases hZ' with rfl | rfl
      · exact I.c12_65b m x 2 hm hx1 hxm hc (by simp) (Or.inr (Or.inr (Or.inl ⟨rfl, hH⟩))) hL
      · exact I.c12_65b m x (-2) hm hx1 hxm hc (by simp) (Or.inr (Or.inr (Or.inl ⟨rfl, hH⟩))) hL

end F12S
