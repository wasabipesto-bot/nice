import F12S.C55.Defs
import F12S.Next.Shapes59

/-!
# F12S.C55.Smooth: m₆ bookkeeping and Leaf 4 (DESIGN-C55.md §3)
-/

namespace F12S.C55
open F12S F12S.C70 F12S.Next Niceness

/-- m₆(2^e·3^f·H) = H when gcd(H, 6) = 1 -/
theorem m6_eq (e f H : ℕ) (hH : Nat.Coprime H 6) : m6 (2 ^ e * 3 ^ f * H) = H := by sorry

theorem m6_one {m : ℕ} (hm : 0 < m) (h : m6 m = 1) : ∃ i j, m = 2 ^ i * 3 ^ j := by sorry

theorem m6_ge7 {m : ℕ} (hm : 0 < m) (hA : Adm m) (h : m6 m ≠ 1) : 7 ≤ m6 m := by sorry

/-- Leaf 4: m₆ = 1 closed by the rows (3^j, 4·3^j, 2^i, 3·2^i, 9·2^i, 2^i3^j; 2·3^j by `Adm`) -/
theorem smooth_rows (W : Rows) (I : In59) (N : In55) {m : ℕ} (hm : 9 * 10 ^ 12 ≤ m) (hA : Adm m)
    (h : m6 m = 1) : NoTwoRun (m + 1) := by sorry

end F12S.C55
