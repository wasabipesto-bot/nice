import R6Check69SoundT2
import R7Check69M9SoundA

/-!
# Round 7, leg C-R7 (builder C): the tail conjunct of N5 at `Mc` — `tail_soundM`

Builder B's `tail_sound` (`R6Check69SoundT2`, through `tail_sound_tab`) with `Z₀ = Z0M Mc r`: `tail_core` takes any
`Z₀ > 0` and the two root certificates, which `N12M Mc` gives.
-/

namespace F12S.R7.C9

open F12S.R6 F12S.R6.Enc F12S.R6.C69 Real Finset

theorem tail_soundM (Mc : ℕ) (pp : List (ℕ × ℕ × ℕ)) (sq : List ℕ) (r : Row69) (tx ty : Tab69)
    (fx : TabFacts tx) (fy : TabFacts ty) (gx : TabFacts2 sq tx) (gy : TabFacts2 sq ty) (hsq : sqOK sq = true)
    (hm : tabsMatch tx ty r = true) (h12 : N12M Mc pp r)
    (ht : qle (tailU tx ty r) (r.tailUb, D) = true) :
    ∀ {Z : ℕ} {R : ℤ}, Row.Z₀M Mc (decode pp r) ≤ Z → IsCoprime R (Z : ℤ) →
      outEx (decode pp r).P (Row.Z₀M Mc (decode pp r) : ℝ) I₀ Z R ≤ ((((r.tailUb : ℚ) / Dq : ℚ)) : ℝ) := by
  intro Z R hZ hR
  obtain ⟨hwd, hhd, hpd, hcd, hfd, hQ, hhn, hcn, hd0, ht0⟩ := h12.pos
  rw [← Z0M_eq Mc pp r] at hZ ⊢
  exact tail_core sq r tx ty (tailTab_of_facts sq tx fx gx hsq) (tailTab_of_facts sq ty fy gy hsq) hsq hm hwd hhd
    hhn hpd hcd hcn (Z0M Mc r) (by have := h12.Z0big; omega) h12.A1 h12.V3 ht hZ hR

end F12S.R7.C9
