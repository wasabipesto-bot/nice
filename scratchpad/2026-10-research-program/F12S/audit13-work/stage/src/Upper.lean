import Physical
import Cost
import Denominator

/- Contributor: Lumen, model GPT-6. Apply the spectral estimate to the cyclic weights. -/
namespace Lumen.FiniteSquare
open Finset WeylTop Lumen.Projection
noncomputable section

def freq (m : ℕ) (d : ℤ) (h : ℕ) : ℝ := (d : ℝ) * h / m
def denom (m x h : ℕ) := red m ((h : ℤ)*(x : ℤ)^3)
def off (N m : ℕ) := (range N).filter (fun h => ¬ m ∣ h)

theorem denominator {m x h : ℕ} {d : ℤ} (hm : 0 < m)
    (hx : Nat.Coprime x m) (hd : (m : ℤ) ∣ (x : ℤ)^2 - d) (hh : ¬ m ∣ h) :
    0 < denom m x h ∧ denom m x h ≤ m ∧ 1 ≤ distInt (freq m d h) * denom m x h := by
  let r := denom m x h
  have hp : 0 < r := (reduce hm _).1
  refine ⟨hp, (reduce hm _).2.1, ?_⟩
  have hc : IsCoprime (m : ℤ) (x : ℤ) := Nat.isCoprime_iff_coprime.mpr hx.symm
  have hu : (m : ℤ) ∣ (r : ℤ)*h := by
    apply (hc.pow_right (n := 3)).dvd_of_dvd_mul_right
    rw [mul_assoc]
    exact (red_dvd hm _ _).mpr dvd_rfl
  obtain ⟨p,he⟩ := hu
  let a := round (freq m d h)
  have hne : d*p - a*r ≠ 0 := by
    intro hn
    have ha : d*h = (m : ℤ)*a := by
      apply mul_left_cancel₀ (by positivity : (r : ℤ) ≠ 0)
      linear_combination d * he + (m : ℤ)*hn
    have hv : (m : ℤ) ∣ (x : ℤ)^2*h := by
      convert dvd_add (dvd_mul_of_dvd_left hd (h : ℤ)) (dvd_mul_right (m : ℤ) a) using 1
      linear_combination ha
    exact hh (Int.natCast_dvd_natCast.mp (hc.pow_right.dvd_of_dvd_mul_left hv))
  have hh' : (1 : ℝ) ≤ |((d*p - a*r : ℤ) : ℝ)| := by
    exact_mod_cast (show 1 ≤ |d*p - a*r| by have := abs_pos.mpr hne; omega)
  have he' : (r : ℝ)*h = m * (p : ℝ) := by exact_mod_cast he
  have heq : ((d*p - a*r : ℤ) : ℝ) = (freq m d h - (a : ℝ)) * r := by
    unfold freq
    push_cast
    field_simp
    linear_combination -(d : ℝ)*he'
  rw [heq, abs_mul, show |(r : ℝ)| = r from abs_of_nonneg (Nat.cast_nonneg _)] at hh'
  exact hh'

theorem full_mass {N L K : ℕ} {A : ℤ} (hn : 0 < N) (hl : 0 < L) (hk : 0 < K)
    (hz : G N L K A 0 = 1) : ∑ h ∈ range N, W N L K A h = 1 := by
  have hu := fourier hn hl hk A 0
  simpa [F12.ee_zero, hz, ← Complex.ofReal_sum] using hu

theorem spectrum {m N P L K : ℕ} {d : ℤ} (hm : 0 < m)
    (hl : 0 < L) (hk : 0 < K) (hp : 0 < P) (he : N = m*P)
    (hd : |d| ≤ 10) (hw : m ≤ 41*L) (hp' : P*m = 2*(m+1)*K)
    (hz : G N L K (2*K*d) 0 = 1) :
    TranslationBound (off N m) (W N L K (2*K*d)) (freq m d) m := by
  intro j
  let A := 2*(K : ℤ)*d
  have hn : 0 < N := by rw [he]; positivity
  have hu := congrArg Complex.re (fourier hn hl hk A (P*d*(j : ℤ)))
  simp only [Complex.re_sum, Complex.mul_re, Complex.ofReal_im, zero_mul, sub_zero, Complex.ofReal_re] at hu
  have heq (h : ℕ) : ((P*d*(j : ℤ) : ℤ) : ℝ)*h/N = freq m d h * j := by
    unfold freq
    rw [he]
    push_cast
    field_simp
  simp_rw [heq] at hu
  have hfull : ∑ i ∈ range N, W N L K A i = 1 := full_mass hn hl hk hz
  apply le_trans (sum_le_sum_of_subset_of_nonneg (filter_subset _ _)
    (fun i _ _ => mul_nonneg (W_nonneg _ _ _ _ i) (loss_nonneg _ _)))
  unfold loss
  simp_rw [mul_sub, mul_one, sum_sub_distrib]
  rw [hfull, hu]
  exact sub_le_comm.mp (translate hm hk hw hp' d hd j)


theorem spectral_cost {m N P L K T x : ℕ} {d : ℤ} (hm : 16000000 ≤ m)
    (ht : m ≤ 20*T+80) (hl : 0 < L) (hk : 0 < K) (hp : 0 < P) (he : N = m*P)
    (hd : |d| ≤ 10) (hw : m ≤ 41*L) (hp' : P*m = 2*(m+1)*K)
    (hz : G N L K (2*K*d) 0 = 1)
    (hx : Nat.Coprime x m) (hr : (m : ℤ) ∣ (x : ℤ)^2 - d) :
    (∑ h ∈ off N m, W N L K (2*K*d) h * Fejer.rho T (denom m x h)) < 59/10000 := by
  have ht' := spectrum (by omega : 0 < m) hl hk hp he hd hw hp' hz
  apply off_row _ _ _ _ _ _ hm ht (fun h _ => W_nonneg _ _ _ _ h) _ ht'
  · exact fun h hh => denominator (by omega) hx hr (mem_filter.mp hh).2
  · have hn : 0 < N := by rw [he]; positivity
    exact (sum_le_sum_of_subset_of_nonneg (filter_subset _ _)
      (fun h _ _ => W_nonneg _ _ _ _ h)).trans_eq (full_mass hn hl hk hz)

#print axioms spectral_cost
end
end Lumen.FiniteSquare
