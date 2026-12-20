import F12S.C55.Defs
import F12S.C57.Engines

/-! stub of L0-A's Engines (statements of the skeleton, sorry), for L0-B's local compiles only -/

namespace F12S.C43
open F12S F12S.C70 F12S.Next F12S.C55 Lumen.Wall
/-- `SixClasses.scaled` at f = 1 with a general odd q·D (XII16 Proposition 6, type H, ω′ ≠ 0) -/
theorem scaled_q (m X q D g H B t s v c : ℤ) (hm : m = g * D * H) (hd : 0 < D) (hg : 0 < g) (hM : 0 < m)
    (hq : 0 < q) (hx : q * X = m * B + g * t) (hw : g * t * (s - 1) + 2 * B = g * H * v)
    (hs : s % 2 = 1) (hqD : (q * D) % 2 = 1) (hv : 2 ∣ v) (hc : 5 ≤ c) (ho : c % 2 = 1)
    (hb : 2 * (c + 2) ^ 2 ≤ H) (ht : 2 * |t| * (m + 1) ≤ c * m) (hn : ¬ H ∣ t * q * D) :
    ∃ r : ℤ, 1 ≤ r ∧ r ≤ c ∧ r % 2 = 1 ∧
      (digit m X (left s q D r) = digit m X (right s q D r) ∨
       digit m X (left s q D (3 * r)) = digit m X (right s q D (3 * r))) := by
  sorry

/-- `zero_half` with a general odd q·D (Proposition 6, type H, ω′ = 0) -/
theorem zero_half_q (m X q D g H B t s v : ℤ) (hM : 0 < m) (hm : m = g * D * H) (hx : q * X = m * B + g * t)
    (hw : g * t * (s - 1) + 2 * B = g * H * v) (hs : s % 2 = 1) (hqD : (q * D) % 2 = 1) (hv : 2 ∣ v)
    (hn : H ∣ t * q * D) (hsmall : 2 * |drift m D (g * t)| < scale m) :
    digit m X (left s q D 1) = digit m X (right s q D 1) ∨
    digit m X (right s q D 1) = digit m X (right s q D 3) := by
  sorry

end F12S.C43
