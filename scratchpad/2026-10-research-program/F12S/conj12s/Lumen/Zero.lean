import Physical
import Pairing

/- Contributor: Lumen, model GPT-6. Lower bound after projecting onto multiples of m. -/
namespace Lumen.FiniteSquare
open Finset
noncomputable section

theorem projected {m L K T P : ℕ} (hm : 16000000 ≤ m) (ht : m ≤ 20*T+80)
    (hl : 0 < L) (hk : 0 < K) (hp : P*m = 2*(m+1)*K)
    (β : ℝ) (hb : 20 ≤ m * WeylTop.distInt β)
    (A : ℤ) (V : ℕ → ℤ)
    (hv : ∀ i h : ℕ, ∃ z : ℤ, ((V (h+i) : ℝ) - V i)/P = h * β + (z : ℝ)) :
    (239/1000 : ℝ)*T*L ≤ ∑ i ∈ range T, G P L K A (V i) := by
  have hp' : 0 < P := by
    by_contra! hn
    rw [show P = 0 by omega, zero_mul] at hp
    have : 0 < 2*(m+1)*K := by positivity
    omega
  have hc : (P : ℝ)/K = 2*((m : ℝ)+1)/m := by
    rw [div_eq_div_iff (by positivity) (by positivity)]
    exact_mod_cast hp
  change _ ≤ ∑ i ∈ range T, ∑ a ∈ seg L, B L a * inner P K (V i - A*a)
  rw [sum_comm]
  calc
    _ = ∑ a ∈ seg L, B L a * (239/1000*T) := by rw [← sum_mul, B_total hl, mul_comm]
    _ ≤ _ := by
      apply sum_le_sum
      intro a ha
      rw [← mul_sum]
      apply mul_le_mul_of_nonneg_left _ (B_nonneg ha)
      apply pair_average hm ht β hb _ (fun i => ((V i-A*a : ℤ) : ℝ)/P)
      · exact fun _ _ => inner_nn _ _ _
      · intro i _
        rw [← hc]
        exact inner_dist hp' hk _
      · intro i h
        obtain ⟨z,hz⟩ := hv i h
        refine ⟨z, ?_⟩
        rw [← hz]
        push_cast
        ring

theorem projected_mean {m L K T P : ℕ} (hm : 16000000 ≤ m) (ht : m ≤ 20*T+80)
    (hl : 0 < L) (hw : m ≤ 40*L+120) (hk : 0 < K) (hp : P*m = 2*(m+1)*K)
    (β : ℝ) (hb : 20 ≤ m * WeylTop.distInt β)
    (A z : ℤ) (V : ℤ → ℤ)
    (hv : ∀ k : ℤ, ∀ h : ℕ, ∃ q : ℤ, ((V (k+h) : ℝ) - V k)/P = h * β + (q : ℝ)) :
    59/10000 < (∑ i ∈ range T, ∑ j ∈ range T, G P L K A (V (z+i-j))/m)/(T : ℝ)^2 := by
  have ht' : 0 < T := by omega
  have hg := gap (L := L) (T := T) hm hw ht' (le_refl (239/1000*(T : ℝ)))
  have H : (T : ℝ)*(239/1000*T*L) ≤
      ∑ i ∈ range T, ∑ j ∈ range T, G P L K A (V (z+i-j)) := by
    rw [sum_comm]
    have hs : ∑ _j ∈ range T, (239/1000*(T : ℝ)*L) =
        (T : ℝ)*(239/1000*T*L) := by simp
    rw [← hs]
    apply sum_le_sum
    intro j _
    apply projected hm ht hl hk hp β hb A (fun i => V (z+i-j))
    intro i h
    rw [show z+((h+i : ℕ) : ℤ)-j = z+i-j+h by omega]
    exact hv _ _
  simp_rw [div_eq_mul_inv, ← sum_mul]
  apply hg.trans_le
  calc
    _ = (T : ℝ)*(239/1000*T*L) * (m : ℝ)⁻¹ * ((T : ℝ)^2)⁻¹ := by field_simp
    _ ≤ _ := by gcongr

#print axioms projected_mean
end
end Lumen.FiniteSquare
