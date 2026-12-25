import Upper
import Zero

/- Contributor: Lumen, model GPT-6. Positivity by comparison of the two rows. -/
namespace Lumen.FiniteSquare
open Finset WeylTop Lumen.Projection Lumen.Fejer
noncomputable section

theorem opposite_row {m N P L K : ℕ} (hm : 0 < m) (hp : 0 < P) (he : N = m*P)
    (hl : 0 < L) (hk : 0 < K) (A V : ℤ) (hz : G N L K A V = 0) :
    (∑ h ∈ off N m, (W N L K A h : ℂ) * ee ((V : ℝ)*h/N)) =
    -((G P L K A V / m : ℝ) : ℂ) := by
  have hn : 0 < N := by rw [he]; positivity
  have hu := fourier hn hl hk A V
  rw [← sum_filter_add_sum_filter_not _ (fun h => m ∣ h), project hm hp he hl hk,
    hz, Complex.ofReal_zero] at hu
  exact eq_neg_of_add_eq_zero_left (add_comm _ _ |>.trans hu)

theorem term_bound {m N x T : ℕ} (hm : 0 < m) (ht : 0 < T) (z : ℤ) (V : ℤ → ℤ)
    (u c : ℝ)
    (hv : ∀ k, (V k : ℝ)/N = phase ((x : ℝ)^3/m) u c k) (h : ℕ) :
    ‖tent T z (fun k => ee ((V k : ℝ)*h/N))‖ ≤ rho T (denom m x h) := by
  let n := (h : ℤ)*(x : ℤ)^3
  obtain ⟨a,ha,he⟩ := reduced_phase hm n
  have hf (k : ℤ) : (V k : ℝ)*h/N = phase ((n : ℝ)/m) (h*u) (h*c) k := by
    rw [mul_div_right_comm, hv]
    unfold phase n
    push_cast
    ring
  simp_rw [hf]
  exact lemmaC (red m n) T (reduce hm _).1 ht a ha _ _ _ ⟨0,by simpa using he⟩ z

theorem exchange {ι : Type*} (s : Finset ι) (w : ι → ℝ) (T : ℕ) (z : ℤ)
    (f : ι → ℤ → ℂ) :
    (∑ h ∈ s, (w h : ℂ) * tent T z (f h)) =
      (∑ i ∈ range T, ∑ j ∈ range T, ∑ h ∈ s, (w h : ℂ)*f h (z+i-j))/(T : ℂ)^2 := by
  simp_rw [tent_identity, div_eq_mul_inv, ← mul_assoc, mul_sum, ← sum_mul]
  rw [sum_comm]
  congr 1
  apply sum_congr rfl
  intro i _
  rw [sum_comm]

theorem compare {m N P L K T x : ℕ} {d : ℤ} (hm : 16000000 ≤ m)
    (ht : m ≤ 20*T+80) (hl : 0 < L) (hk : 0 < K) (hp : 0 < P) (he : N = m*P)
    (hd : |d| ≤ 10) (hw : m ≤ 41*L) (hw' : m ≤ 40*L+120) (hp' : P*m = 2*(m+1)*K)
    (hz : G N L K (2*K*d) 0 = 1)
    (hx : Nat.Coprime x m) (hr : (m : ℤ) ∣ (x : ℤ)^2 - d)
    (z : ℤ) (V : ℤ → ℤ) (u c β : ℝ)
    (hv : ∀ k, (V k : ℝ)/N = phase ((x : ℝ)^3/m) u c k)
    (hb : 20 ≤ m * distInt β)
    (hstep : ∀ k : ℤ, ∀ h : ℕ, ∃ q : ℤ, ((V (k+h) : ℝ) - V k)/P = h * β + (q : ℝ))
    (hkill : ∀ k : ℤ, |k-z| < (T : ℤ) → G N L K (2*K*d) (V k) = 0) : False := by
  let A := 2*(K : ℤ)*d
  let f := fun (h : ℕ) (k : ℤ) => ee ((V k : ℝ)*h/N)
  have hu := spectral_cost hm ht hl hk hp he hd hw hp' hz hx hr
  have hub : ‖∑ h ∈ off N m, (W N L K A h : ℂ) * tent T z (f h)‖ < 59/10000 := by
    apply lt_of_le_of_lt (norm_sum_le _ _)
    apply lt_of_le_of_lt _ hu
    refine sum_le_sum fun h _ => ?_
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (W_nonneg _ _ _ _ _)]
    exact mul_le_mul_of_nonneg_left (term_bound (by omega) (by omega) z V u c hv h)
      (W_nonneg _ _ _ _ _)
  have hlow := projected_mean hm ht hl hw' hk hp' β hb A z V hstep
  rw [exchange] at hub
  have hs : (∑ i ∈ range T, ∑ j ∈ range T, ∑ h ∈ off N m, (W N L K A h : ℂ)*f h (z+i-j)) =
      -((∑ i ∈ range T, ∑ j ∈ range T, G P L K A (V (z+i-j))/m : ℝ) : ℂ) := by
    simp only [Complex.ofReal_sum, ← sum_neg_distrib]
    refine sum_congr rfl fun i hi => sum_congr rfl fun j hj => ?_
    rw [mem_range] at hi hj
    exact opposite_row (by omega) hp he hl hk _ _ (hkill _ (by rw [abs_lt]; omega))
  rw [hs, neg_div, norm_neg, ← Complex.ofReal_natCast, ← Complex.ofReal_pow,
    ← Complex.ofReal_div, Complex.norm_real, Real.norm_eq_abs] at hub
  exact (not_lt_of_ge (hlow.le.trans (le_abs_self _))) hub

#print axioms compare
end
end Lumen.FiniteSquare
