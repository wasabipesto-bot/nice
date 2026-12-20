import F12S.C55.Defs
import F12S.C57.Engines

/-! Working copy (role L0-C) of the statements of `F12S/sketch/C43.lean` used by S1 and C1–C5, with `sorry`,
until the skeleton exists. Not handed in. -/

namespace F12S.C43
open F12S F12S.C70 F12S.Next F12S.C55 Lumen.Wall

theorem excl_I (m x Q g D N₀ u : ℕ) (A e : ℤ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (he : e = 1 ∨ e = -1) (hQ : 1 ≤ Q) (hmD : m = g * D * N₀) (hD : 0 < D) (hg : 0 < g) (hu : 1 ≤ u)
    (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u) (hcop : Nat.Coprime N₀ (2 * u))
    (hN : 2 * (4 * u + 3) ^ 2 ≤ N₀) (hW : 500 * (N₀ + 6 * (4 * u + 1) * Q * D) < 49 * m) :
    ¬ Long (m + 1) x := by
  sorry

theorem excl_H (m x Q g D N₀ u : ℕ) (A e : ℤ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (he : e = 1 ∨ e = -1) (hQ : 1 ≤ Q) (hmD : m = g * D * N₀) (hD : 0 < D) (hg : 0 < g) (hu : 2 ≤ u)
    (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u) (hQD : (Q * D) % 2 = 1)
    (hcop : Nat.Coprime N₀ u) (hN : 2 * (2 * u + 3) ^ 2 ≤ N₀)
    (hW : 500 * (N₀ + 3 * (2 * u + 1) * Q * D + 1) < 49 * m) : ¬ Long (m + 1) x := by
  sorry

theorem excl_both (m x Q g D N₀ u : ℕ) (A e : ℤ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (he : e = 1 ∨ e = -1) (hQ : 1 ≤ Q) (hmD : m = g * D * N₀) (hD : 0 < D) (hg : 0 < g) (hu : 2 ≤ u)
    (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u) (hQD : (Q * D) % 2 = 1)
    (hcop : Nat.Coprime N₀ (2 * u)) (hN : 2 * (4 * u + 3) ^ 2 ≤ N₀)
    (hW : 1000 * (6 * (4 * u + 1) * Q * D + 1) + 500 * N₀ < 98 * m) : ¬ Long (m + 1) x := by
  sorry

theorem excl_IV_odd (m x Q g D N₁ u : ℕ) (A e : ℤ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (he : e = 1 ∨ e = -1) (hQ : 1 ≤ Q) (hmD : m = g * D * (4 * N₁)) (hD : 0 < D) (hg : 0 < g)
    (hu4 : u % 4 = 2) (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u) (hA : A % 2 = 1)
    (hcop : Nat.Coprime N₁ (2 * u)) (hN : 2 * (4 * u + 3) ^ 2 ≤ 4 * N₁)
    (hW : 500 * (N₁ + 6 * (4 * u + 1) * Q * D + 1) < 49 * m) : ¬ Long (m + 1) x := by
  sorry

theorem excl_IV_even (m x Q g D N₁ u : ℕ) (A e : ℤ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (he : e = 1 ∨ e = -1) (hQ : 1 ≤ Q) (hmD : m = g * D * (4 * N₁)) (hD : 0 < D) (hg : 0 < g)
    (hu4 : u % 4 = 2) (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u) (hA : A % 2 = 0)
    (hQD : (Q * D) % 2 = 1) (hcop : Nat.Coprime N₁ (2 * u)) (hN : 2 * (2 * u + 3) ^ 2 ≤ 4 * N₁)
    (hW : 500 * (2 * N₁ + 3 * (2 * u + 1) * Q * D + 1) < 49 * m) : ¬ Long (m + 1) x := by
  sorry

abbrev ClassHyp (m x Q : ℕ) (A τ : ℤ) (g0 Q0 T0 : ℕ) : Prop :=
  10200000000 ≤ m ∧ Adm m ∧ 1 ≤ x ∧ x < m ∧ Rel m x (gN m x) Q A τ ∧ Int.gcd (Q : ℤ) A = 1 ∧
    Long (m + 1) x ∧ gN m x = g0 ∧ Q = Q0 ∧ τ.natAbs = T0

def piPart (g m : ℕ) : ℕ :=
  2 ^ m.factorization 2 * (if g = 3 ∨ g = 9 then 3 ^ m.factorization 3 else 1) *
    (if g = 7 then 7 ^ m.factorization 7 else 1)

end F12S.C43
