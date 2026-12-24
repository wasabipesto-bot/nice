import Arc

/- Contributor: Lumen, model GPT-6. Find an exact arithmetic progression of
   square digits modulo b inside either concrete F12S end. -/
namespace Lumen.FiniteSquare
open F12S Lumen.Address

theorem digit_mod (m : ℕ) (u : ℝ) :
    digit m u = ⌊((m : ℝ)+1)*u⌋ % ((m : ℤ)+1) := by
  have he : ((m : ℝ)+1)*u = ((m : ℝ)+1)*Int.fract u +
      ((((m : ℤ)+1)*⌊u⌋ : ℤ) : ℝ) := by
    unfold Int.fract
    push_cast
    ring
  rw [he, Int.floor_add_intCast, Int.add_mul_emod_self_left]
  have hl : 0 ≤ digit m u := Int.floor_nonneg.mpr
    (mul_nonneg (by positivity) (Int.fract_nonneg _))
  have hh : digit m u < (m : ℤ)+1 := by
    apply Int.floor_lt.mpr
    push_cast
    nlinarith [Int.fract_lt_one u, Nat.cast_nonneg (α := ℝ) m]
  exact (Int.emod_eq_of_lt hl hh).symm

theorem square_mod {m x : ℕ} {d : ℤ} (hm : 0 < m)
    (hd : (m : ℤ) ∣ (x : ℤ)^2 - d) (ε a : ℤ) :
    square m x ε a =
      (⌊((m : ℝ)+1)*ε*(x : ℝ)^2/(m : ℝ)^2 + (a : ℝ)*d/m⌋ + a*d) % ((m : ℤ)+1) := by
  obtain ⟨p,hp⟩ := hd
  have he : (x : ℝ)^2 - d = m*(p : ℝ) := by exact_mod_cast hp
  unfold square
  rw [digit_mod]
  have h : ((m : ℝ)+1)*((x : ℝ)^2 * (ε + (m : ℝ)*a) / (m : ℝ)^2) =
      ((m : ℝ)+1)*ε*(x : ℝ)^2/(m : ℝ)^2 + (a : ℝ)*d/m +
      ((a*d : ℤ) : ℝ) + ((((m : ℤ)+1)*(a*p) : ℤ) : ℝ) := by
    push_cast
    field_simp
    linear_combination (m : ℝ)*(m+1)*(a : ℝ)*he
  rw [h, Int.floor_add_intCast, Int.floor_add_intCast, Int.add_mul_emod_self_left]

theorem flat {m L : ℕ} {d : ℤ} (hm : 0 < m) (hL : 40*L ≤ m)
    (hd : |d| ≤ 10) (c : ℝ) :
    ∃ s : ℤ, |s| ≤ L ∧ ∀ i : ℤ, |i| < L →
      ⌊c + (((s+i : ℤ) : ℝ)*d)/m⌋ = ⌊c⌋ := by
  have hm' : (0 : ℝ) < m := by positivity
  have hl : 40*(L : ℝ) ≤ m := by exact_mod_cast hL
  have hd' : |(d : ℝ)| ≤ 10 := by exact_mod_cast hd
  have h₀ := Int.floor_le c
  have h₁ := Int.lt_floor_add_one c
  obtain ⟨s,hs,hs'⟩ : ∃ s : ℤ, |s| ≤ L ∧ (s : ℝ)*d = L * |(d : ℝ)| := by
    rcases le_total 0 d with h|h
    · refine ⟨L, by simp, ?_⟩
      rw [abs_of_nonneg (by exact_mod_cast h : (0 : ℝ) ≤ d), Int.cast_natCast]
    · refine ⟨-(L : ℤ), by simp, ?_⟩
      rw [abs_of_nonpos (by exact_mod_cast h : (d : ℝ) ≤ 0)]
      push_cast
      ring
  have haux (i : ℤ) (hi : |i| < L) :
      -(L * |(d : ℝ)|) ≤ (i : ℝ)*d ∧ (i : ℝ)*d ≤ L * |(d : ℝ)| := by
    apply abs_le.mp
    rw [abs_mul]
    gcongr
    exact_mod_cast hi.le
  have hv : (L : ℝ)*|(d : ℝ)| ≤ m/4 := by
    nlinarith [mul_le_mul_of_nonneg_left hd' (Nat.cast_nonneg (α := ℝ) L)]
  rcases lt_or_ge c ((⌊c⌋ : ℝ) + 1/2) with h|h
  · refine ⟨s, hs, fun i hi => ?_⟩
    obtain ⟨hi₀,hi₁⟩ := haux i hi
    rw [Int.cast_add, add_mul, hs']
    have hh : 0 ≤ (L*|(d : ℝ)|+(i : ℝ)*d)/m := div_nonneg (by linarith) hm'.le
    have hh' : (L*|(d : ℝ)|+(i : ℝ)*d)/m ≤ 1/2 := (div_le_iff₀ hm').mpr (by linarith)
    exact Int.floor_eq_iff.mpr ⟨by linarith, by linarith⟩
  · refine ⟨-s, by rwa [abs_neg], fun i hi => ?_⟩
    obtain ⟨hi₀,hi₁⟩ := haux i hi
    rw [Int.cast_add, Int.cast_neg, add_mul, neg_mul, hs']
    have hh : -(1/2) ≤ (-(L*|(d : ℝ)|)+(i : ℝ)*d)/m := (le_div_iff₀ hm').mpr (by linarith)
    have hh' : (-(L*|(d : ℝ)|)+(i : ℝ)*d)/m ≤ 0 := div_nonpos_of_nonpos_of_nonneg
      (by linarith) hm'.le
    exact Int.floor_eq_iff.mpr ⟨by linarith, by linarith⟩


def width (m : ℕ) := m / 40 - 2
def span (m : ℕ) := m / 20 - 3

theorem block {m x : ℕ} {d : ℤ} (hm : 16000000 ≤ m) (h₁ : 1 ≤ x) (hx : x < m)
    (hd : |d| ≤ 10) (hr : (m : ℤ) ∣ (x : ℤ)^2 - d)
    (h : Long (m+1) x) :
    ∃ Y z : ℤ, ∀ k i : ℤ, |k-z| < (span m : ℤ) → |i| < (width m : ℤ) →
      digit m (phase m x k / m) ≠ (Y+d*i) % ((m : ℤ)+1) := by
  obtain ⟨_, ε, A, lo, hi, _, hlen, w⟩ := long (by omega) h₁ hx h
  let B := A + 2 * (width m : ℤ) - 1
  let c := ((m : ℝ)+1)*ε*(x : ℝ)^2/(m : ℝ)^2 + (B : ℝ)*d/m
  have hw : 40 * width m ≤ m := by unfold width; omega
  have hw' : 4 * width m ≤ bar m - 4 := by unfold width bar cdiv; omega
  have ht : 2 * span m ≤ bar m - 5 := by unfold span bar cdiv; omega
  have he : 8 ≤ bar m := by unfold bar cdiv; omega
  obtain ⟨s, hs, hf⟩ := flat (by omega : 0 < m) hw hd c
  refine ⟨⌊c⌋+(B+s)*d, lo + span m - 1, ?_⟩
  intro k i hk hi'
  rw [abs_le] at hs
  rw [abs_lt] at hi' hk
  have ha : A ≤ B+s+i := by unfold B; omega
  have hb : B+s+i ≤ A + (bar m : ℤ)-5 := by unfold B; omega
  have hd' := w.disjoint (B+s+i) k ha hb (by omega) (by omega)
  rw [square_mod (by omega) hr] at hd'
  have heq : ((m : ℝ)+1)*ε*(x : ℝ)^2/(m : ℝ)^2 + ((B+s+i : ℤ) : ℝ)*d/m =
      c + ((s+i : ℤ) : ℝ)*d/m := by
    unfold c
    push_cast
    ring
  rw [heq,hf _ (abs_lt.mpr hi'), show ⌊c⌋+(B+s+i)*d = ⌊c⌋+(B+s)*d+d*i by ring] at hd'
  exact hd'

#print axioms block
end Lumen.FiniteSquare
