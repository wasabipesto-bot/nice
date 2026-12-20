import F12S.C55.Defs
import F12S.C57.Engines

/-!
# Skeleton for DESIGN-ROUND4.md §2: `c12_43L0` (XII16 Theorem L₀ + Proposition L′) from the wall engines.
Statements only where `sorry`. The proof re-derives Theorem L₀ with the engines' constants (c = 4u + 1 for type I,
2u + 1 for type H, bar 49m/500 through `not_long_of_window`) in place of XII16's (r₀ = 4|τ| + 1, bar m/10); the
thresholds this gives are below the table's, so the table follows (DESIGN-ROUND4.md §2.0).
-/

namespace F12S.C43
open F12S F12S.C70 F12S.Next F12S.C55 Lumen.Wall

/-! ## 1. The engines with a general q (Wall's criterion carries q; `scaled` and `zero_half` fix q = 1) -/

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

/-! ## 2. The exclusions: Theorem B′ (i)–(iv) in engine form, each ending in `¬ Long` -/

/-- B′(i): type I walls, gcd(N₀, 2u) = 1 (`placed` with q = Q, c = 4u + 1) -/
theorem excl_I (m x Q g D N₀ u : ℕ) (A e : ℤ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (he : e = 1 ∨ e = -1) (hQ : 1 ≤ Q) (hmD : m = g * D * N₀) (hD : 0 < D) (hg : 0 < g) (hu : 1 ≤ u)

end F12S.C43
