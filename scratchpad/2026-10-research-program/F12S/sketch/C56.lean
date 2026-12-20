import Combine
import Next

/-! Skeleton for DESIGN-NEXT.md Part 2, item 1: `c12_56` from `Lumen.NineTranslates.nine_translates` (Combine.lean). -/

namespace F12S.Next.C56
open F12S F12S.C70 F12S.Next

#check @Lumen.NineTranslates.nine_translates
#check @Lumen.HeavyNine.classes

/-- the 2,3-part split of U = m/9 or the least-prime split (nine-translates/NOTES.md, "Written application") -/
theorem split56 (m : ℕ) (hm : 16000000 < m) (h5 : ¬ 5 ∣ m) (hC : Cond56 m) :
    ∃ D H : ℕ, m = 9 * D * H ∧ 2 ≤ D ∧ 7 ≤ H ∧ Nat.Coprime 6 H ∧
      (H ≤ 1333 → (2 ∣ D ∨ 3 ∣ D) ∧ Nat.Coprime H D) := by
  sorry

/-- the relation in `HeavyNine.classes` form, with X = 27y³ -/
theorem classes_of56 {m x : ℕ} {Q : ℕ} {A T : ℤ} (hg : gN m x = 9) (hQ : (Q, T.natAbs) ∈ NineCls)
    (hR : (Q : ℤ) * (x : ℤ) ^ 3 = 9 * m * A + T) :
    ∃ y e : ℤ, (e = 1 ∨ e = -1) ∧ (x : ℤ) ^ 3 = 27 * y ^ 3 ∧ Lumen.HeavyNine.classes m ((x : ℤ) ^ 3) A e := by
  sorry

/-- parity: 2 ∣ D → 2 ∤ X (m even forces x odd since gcd(x², m) = 9) -/
theorem odd_X {m x D H : ℕ} (hg : gN m x = 9) (hm : m = 9 * D * H) (hD : 2 ∣ D) : ¬ (2 : ℤ) ∣ (x : ℤ) ^ 3 := by
  sorry

theorem c12_56_holds : ∀ m x (Q : ℕ) (A T : ℤ), 16000000 < m → ¬ 5 ∣ m → Cond56 m → 1 ≤ x → x < m →
    gN m x = 9 → (Q, T.natAbs) ∈ NineCls → (Q : ℤ) * (x : ℤ) ^ 3 = 9 * m * A + T →
    Window12 m ((x : ℤ) ^ 3) := by
  intro m x Q A T hm h5 hC h1 hx hg hQ hR a
  obtain ⟨D, H, hmDH, hD, hH, h6, hfac⟩ := split56 m hm h5 hC
  obtain ⟨y, e, he, hy, hcl⟩ := classes_of56 hg hQ hR
  sorry -- Bezout from h6 and hfac, then `Lumen.NineTranslates.nine_translates … a`, then `Z_eq_lab`

end F12S.Next.C56
