import LemmaC

/- Contributor: Lumen, model GPT-6. A finite cyclic test on two arithmetic progressions. -/
namespace Lumen.FiniteSquare
open Finset WeylTop
noncomputable section

def seg (L : ℕ) := Icc (1 - (L : ℤ)) ((L : ℤ) - 1)
def B (L : ℕ) (a : ℤ) : ℝ := ((L : ℝ) - |(a : ℝ)|)/L

theorem seg_iff {L : ℕ} {a : ℤ} : a ∈ seg L ↔ |a| < (L : ℤ) := by
  rw [seg, mem_Icc, abs_lt]
  omega

theorem B_nonneg {L : ℕ} {a : ℤ} (ha : a ∈ seg L) : 0 ≤ B L a := by
  apply div_nonneg _ (by positivity)
  exact sub_nonneg.mpr (by exact_mod_cast (seg_iff.mp ha).le)

def kernel (L : ℕ) (y : ℝ) := ‖∑ i ∈ range L, ee (y*i)‖^2 / (L : ℝ)

theorem expand (L : ℕ) (_hl : 0 < L) (y : ℝ) :
    (kernel L y : ℂ) = ∑ i ∈ seg L, (B L i : ℂ) * ee (y*i) := by
  have ht := Fejer.tent_identity L 0 (fun k => ee (y*k))
  simp only [zero_add, Int.cast_sub, Int.cast_natCast, mul_sub] at ht
  have hn : ((‖∑ i ∈ range L, ee (y*i)‖^2 : ℝ) : ℂ) =
      ∑ i ∈ range L, ∑ j ∈ range L, ee (y*i-y*j) := by
    rw [← Complex.normSq_eq_norm_sq, ← Complex.mul_conj]
    simp only [map_sum, sum_mul_sum, ee_mul_conj]
  unfold kernel
  rw [Complex.ofReal_div, hn, Complex.ofReal_natCast]
  rw [show (∑ i ∈ range L, ∑ j ∈ range L, ee (y*i-y*j)) / (L : ℂ) =
      (L : ℂ) * Fejer.tent L 0 (fun k => ee (y*k)) by rw [ht]; field_simp]
  unfold Fejer.tent seg
  rw [mul_sum]
  apply sum_congr rfl
  intro i _
  rw [zero_add]
  unfold B
  push_cast
  field_simp

def W (N L K : ℕ) (A : ℤ) (h : ℕ) : ℝ :=
  kernel L (-(A : ℝ)*h/N) * kernel K (-(h : ℝ)/N) / N

theorem W_nonneg (N L K : ℕ) (A : ℤ) (h : ℕ) : 0 ≤ W N L K A h := by
  unfold W kernel
  positivity

def G (N L K : ℕ) (A V : ℤ) : ℝ :=
  ∑ i ∈ seg L, B L i * ∑ j ∈ seg K, if (N : ℤ) ∣ V-A*i-j then B K j else 0

theorem fourier {N L K : ℕ} (hn : 0 < N) (hl : 0 < L) (hk : 0 < K)
    (A V : ℤ) :
    (∑ h ∈ range N, (W N L K A h : ℂ) * ee ((V : ℝ)*h/N)) = (G N L K A V : ℂ) := by
  have hu (h : ℕ) : (W N L K A h : ℂ) * ee ((V : ℝ)*h/N) =
      ∑ i ∈ seg L, (B L i : ℂ) * ∑ j ∈ seg K,
        ((B K j : ℂ) / N) * ee (((V-A*i-j : ℤ) : ℝ)*h/N) := by
    unfold W
    rw [Complex.ofReal_div, Complex.ofReal_mul, expand L hl, expand K hk,
      Complex.ofReal_natCast, div_eq_mul_inv, sum_mul_sum, sum_mul, sum_mul]
    apply sum_congr rfl
    intro i _
    rw [sum_mul, sum_mul, mul_sum]
    apply sum_congr rfl
    intro j _
    rw [show ((V-A*i-j : ℤ) : ℝ)*h/N =
        (-(A : ℝ)*h/N)*i + (-(h : ℝ)/N)*j + (V : ℝ)*h/N by push_cast; ring,
        ee_add, ee_add]
    ring
  simp_rw [hu]
  rw [sum_comm]
  unfold G
  rw [Complex.ofReal_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [← mul_sum, Complex.ofReal_mul, sum_comm, Complex.ofReal_sum]
  congr 1
  refine sum_congr rfl fun j _ => ?_
  rw [← mul_sum, F12.sum_ee_full_period hn]
  have hN : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
  split <;> simp only [div_mul_cancel₀ _ hN, mul_zero, Complex.ofReal_zero]



theorem project {m N P L K : ℕ} (hm : 0 < m) (hp : 0 < P) (he : N = m*P)
    (hl : 0 < L) (hk : 0 < K) (A V : ℤ) :
    (∑ h ∈ range N with m ∣ h, (W N L K A h : ℂ) * ee ((V : ℝ)*h/N)) =
    ((G P L K A V / m : ℝ) : ℂ) := by
  subst N
  rw [Complex.ofReal_div, ← fourier hp hl hk, div_eq_mul_inv, sum_mul]
  symm
  refine sum_bij (fun h _ => m*h) ?_ ?_ ?_ ?_
  · intro i hi
    exact mem_filter.mpr ⟨mem_range.mpr (Nat.mul_lt_mul_of_pos_left (mem_range.mp hi) hm),
      dvd_mul_right _ _⟩
  · exact fun _ _ _ _ h => Nat.eq_of_mul_eq_mul_left hm h
  · intro b hb
    obtain ⟨hb, c, rfl⟩ := mem_filter.mp hb
    exact ⟨c, mem_range.mpr (Nat.lt_of_mul_lt_mul_left (mem_range.mp hb)), rfl⟩
  · intro i _
    have hc (u : ℝ) : u * ((m*i : ℕ) : ℝ) / ((m*P : ℕ) : ℝ) = u * i / P := by
      push_cast
      field_simp
    rw [hc]
    have hw : W (m*P) L K A (m*i) = W P L K A i / m := by
      unfold W
      rw [hc, show -((m*i : ℕ) : ℝ) / ((m*P : ℕ) : ℝ) = -(i : ℝ)/P by
        push_cast; field_simp]
      rw [Nat.cast_mul]
      ring
    rw [hw, Complex.ofReal_div]
    ring

#print axioms fourier
#print axioms project
end
end Lumen.FiniteSquare
