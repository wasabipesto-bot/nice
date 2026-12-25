import Grid

/- Contributor: Lumen, model GPT-6. Stronger version of F12S.Remaining6.c12_65a. -/
namespace Lumen.FiniteSquare
open F12S

theorem normalized {m : ℕ} {d : ℤ} (hm : 16000000 ≤ m)
    (hd : 1 ≤ |d|) (hd' : |d| ≤ 10) :
    G (size m) (width m) (m^3) (2*((m^3 : ℕ) : ℤ)*d) 0 = 1 := by
  have hl : 0 < width m := by unfold width; omega
  have hw : 40*(width m : ℤ) ≤ m := by unfold width; omega
  have hb : |2*((m^3 : ℕ) : ℤ)*d| = 2*((m^3 : ℕ) : ℤ)*|d| := by
    rw [abs_mul, abs_of_pos (by positivity : (0 : ℤ) < 2*((m^3 : ℕ) : ℤ))]
  apply G_zero (by unfold size; positivity) hl (by positivity)
  · rw [hb]
    exact le_mul_of_one_le_right (by positivity) hd
  · rw [hb]
    have hs : 2*|d| * (width m : ℤ) + 1 ≤ 2*((m : ℤ)+1) := by
      nlinarith [mul_le_mul_of_nonneg_right hd' (Int.natCast_nonneg (width m))]
    unfold size
    push_cast
    nlinarith [mul_le_mul_of_nonneg_right hs (show (0 : ℤ) ≤ (m : ℤ)^3 by positivity)]

theorem small_square (m x : ℕ) (d : ℤ) (hm : 16000000 ≤ m) (h₁ : 1 ≤ x) (hx : x < m)
    (hc : Nat.Coprime x m) (hd : 1 ≤ |d|) (hd' : |d| ≤ 10)
    (hr : (m : ℤ) ∣ (x : ℤ)^2 - d) (hb : 20 ≤ t0 m x) :
    ¬ Long (m+1) x := by
  intro h
  obtain ⟨Y,z,H⟩ := block hm h₁ hx hd' hr h
  have hm' : 0 < m := by omega
  have ht : m ≤ 20 * span m + 80 := by unfold span; omega
  have hl : 0 < width m := by unfold width; omega
  have hw : m ≤ 41 * width m := by unfold width; omega
  have hw' : m ≤ 40 * width m + 120 := by unfold width; omega
  have hp : 0 < subsize m := by unfold subsize; positivity
  have he : size m = m * subsize m := by unfold size subsize; ring
  have hp' : subsize m * m = 2*(m+1)*m^3 := by unfold subsize; ring
  exact compare hm ht hl (by positivity : 0 < m^3) hp he hd' hw hw' hp'
    (normalized hm hd hd') hc hr z (grid m x Y) _ _ _ (poly_eq hm' x Y)
    (cube_distance hm' hb) (step hm' x Y) (fun k hk => miss hm' (H k · hk))

/-- Target field, including the original thresholds. -/
theorem c12_65a : ∀ m x (d : ℤ), 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → 1 ≤ |d| → |d| ≤ 5 →
    (m : ℤ) ∣ (x : ℤ) ^ 2 - d → 21 ≤ t0 m x → ¬ Long (m + 1) x := by
  intro m x d hm h₁ hx hc hd hd' hr hb
  exact small_square m x d hm h₁ hx hc hd (by omega) hr (by omega)

#print axioms small_square
#print axioms c12_65a
end Lumen.FiniteSquare
