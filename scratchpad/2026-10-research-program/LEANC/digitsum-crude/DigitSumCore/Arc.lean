import DigitSumCore.Fourier

/-!
# Major arcs carry little envelope mass (BLUEPRINT §3.6; PROOF Lemma 4.1, D3)

`g i a` is the weight of the value `a` of the digit of `h` with index `i` (low end).
-/

set_option linter.unusedVariables false

open Finset WeylTop Polynomial

namespace DigitSum

/-- (A10) two different rationals with denominators `≤ Q` are `1/Q²` apart -/
theorem rat_sep {r r' : ℚ} {Q : ℕ} (hr : r.den ≤ Q) (hr' : r'.den ≤ Q) (hne : r ≠ r') :
    1 / (Q : ℝ) ^ 2 ≤ |(r : ℝ) - r'| := sorry

/-- D3 (a): two arc points with the same `p` leading digits are `2V` apart -/
theorem arc_close {b w Q V p s h h' : ℕ} (hb : 2 ≤ b) (hQ : 1 ≤ Q) (hp : 2 * Q ^ 2 ≤ b ^ p)
    (hs : 2 * V + 1 ≤ b ^ s) (hps : p + s ≤ w) (hh : h < b ^ w) (hh' : h' < b ^ w)
    (hA : InArc b w Q V h) (hA' : InArc b w Q V h') (heq : h / b ^ (w - p) = h' / b ^ (w - p)) :
    |(h : ℤ) - h'| ≤ 2 * (V : ℤ) := sorry

open scoped Classical in
/-- Lemma 4.1 (a) with constant 2 (D3 (c)) -/
theorem arc_mass {b w Q V p s : ℕ} (hb : 2 ≤ b) (hQ : 1 ≤ Q) (hp : 2 * Q ^ 2 ≤ b ^ p)
    (hs : 2 * V + 1 ≤ b ^ s) (hps : p + s ≤ w) (G : ℝ) (hG : 1 ≤ G) (g : ℕ → ℕ → ℝ)
    (hg0 : ∀ i a, 0 ≤ g i a) (hg1 : ∀ i a, g i a ≤ 1) (hgG : ∀ i, ∑ a ∈ range b, g i a ≤ G) :
    ∑ h ∈ (range (b ^ w)).filter (InArc b w Q V),
        (∏ i ∈ Ico (w - p) w, g i (digit b i h)) * ∏ i ∈ range s, g i (digit b i h)
      ≤ 2 * G ^ (p + s) := sorry

open scoped Classical in
/-- Lemma 4.1 (b) -/
theorem arc_mass_full {b w Q V p s : ℕ} (hb : 2 ≤ b) (hQ : 1 ≤ Q) (hp : 2 * Q ^ 2 ≤ b ^ p)
    (hs : 2 * V + 1 ≤ b ^ s) (G : ℝ) (hG : 1 ≤ G) (g : ℕ → ℕ → ℝ)
    (hg0 : ∀ i a, 0 ≤ g i a) (hg1 : ∀ i a, g i a ≤ 1) (hgG : ∀ i, ∑ a ∈ range b, g i a ≤ G) :
    ∑ h ∈ (range (b ^ w)).filter (InArc b w Q V), ∏ i ∈ range w, g i (digit b i h)
      ≤ 2 * G ^ (p + s) := sorry

end DigitSum
