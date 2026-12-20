import F12S.C55.Smooth

/-!
# F12S.C55.Table: the G·P leaf and the table lemmas (DESIGN-C55.md §3)
-/

namespace F12S.C55
open F12S F12S.C70 F12S.Next Niceness

/-- Leaf 3: G·P shapes (P ≥ m/9 ≥ 10¹²) closed by the cofactor rows -/
theorem gp_closed (W : Rows) {m : ℕ} (hm : 9 * 10 ^ 12 ≤ m)
    (h : IsGP 3 m ∨ IsGP 4 m ∨ IsGP 8 m ∨ IsGP 9 m) : NoTwoRun (m + 1) := by sorry

/-- every non-G·P cell of the table has m₆ ≤ 10,560 -/
theorem tab_big {g Q T m : ℕ} (h : TabL g Q T m) (h6 : 10560 < m6 m) :
    IsGP 3 m ∨ IsGP 4 m ∨ IsGP 8 m ∨ IsGP 9 m := by sorry

/-- with 2 ≤ m₆ ≤ 10,560 and m ≥ 9·10¹², only g = 9, (4; 2; 16) and (7; 1; 49) at 7·2^i remain -/
theorem tab_small {g Q T m : ℕ} (hm : 9 * 10 ^ 12 ≤ m) (h : TabL g Q T m) (h2 : 2 ≤ m6 m)
    (h6 : m6 m ≤ 10560) : g = 9 ∨ (g, Q, T) = (4,2,16) ∨ ((g, Q, T) = (7,1,49) ∧ IsGPow2 7 m) := by sorry

end F12S.C55
