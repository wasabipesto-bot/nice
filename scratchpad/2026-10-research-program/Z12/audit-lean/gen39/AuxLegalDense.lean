import AuxSelection

/- ResidueAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

theorem filterAI (hq : 0<Q) (n : ℕ) :
    (∑ i ∈ range Q, turnZ (i*((n:ℝ)/Q))) = if n%Q=0 then (Q:ℂ) else 0 := by
  have h (i : ℕ) : turnZ (i*((n:ℝ)/Q)) = turnZ (i*((↑(n%Q:ℕ):ℝ)/Q)) := by
    have e : (n:ℝ)=↑(n%Q:ℕ)+(Q:ℝ)*↑(n/Q:ℕ) := by exact_mod_cast (Nat.mod_add_div n Q).symm
    have w : (i:ℝ)*(n/Q:ℝ)=i*((↑(n%Q:ℕ):ℝ)/Q)+↑((i*(n/Q):ℕ):ℤ) := by
      rw [Int.cast_natCast,Nat.cast_mul]
      field_simp
      linear_combination (i:ℝ)*e
    rw [w,turn_add,turn_int,mul_one]
  simp_rw [h]
  split
  · rename_i e;simp [e,turnZ]
  rename_i e
  exact complete_sumZ (Nat.pos_of_ne_zero e) (Nat.mod_lt _ hq)

theorem offset_zeroAI (ha : a<Q) (n : ℕ) :
    (n+(Q-a))%Q=0 ↔ n%Q=a := by
  have e := Nat.mod_lt n (by omega : 0<Q)
  rw [← Nat.mod_add_mod]
  by_cases h : n%Q<a
  · rw [Nat.mod_eq_of_lt (by omega : n%Q+(Q-a)<Q)];omega
  rw [Nat.mod_eq_sub_mod (by omega : Q≤n%Q+(Q-a)),Nat.mod_eq_of_lt (by omega : n%Q+(Q-a)-Q<Q)]
  omega

end Mid
end Cost
end
end AuxNiceness.C3

/- ClassAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

theorem restrictAI (ha : a<Q) (w : ℕ → ℂ) (ξ : ℝ) {X : ℝ}
    (ub : ∀ y : ℝ, ‖∑ n ∈ range M, turnZ (y*n)*w n‖ ≤ X) :
    ‖∑ n ∈ range M with n%Q=a, turnZ (ξ*n)*w n‖ ≤ X := by
  have qp : 0<Q := by omega
  have e : (Q:ℂ)*(∑ n ∈ range M with n%Q=a, turnZ (ξ*n)*w n) =
      ∑ i ∈ range Q, turnZ ((i:ℝ)/Q*↑(Q-a:ℕ))*
        ∑ n ∈ range M, turnZ ((ξ+(i:ℝ)/Q)*n)*w n := by
    simp only [sum_filter,mul_sum]
    rw [sum_comm (s:=range Q)]
    apply sum_congr rfl
    intro n _
    have v := congrArg (fun z : ℂ => z*(turnZ (ξ*n)*w n)) (filterAI qp (n+(Q-a)))
    simp only [sum_mul,offset_zeroAI ha] at v
    rw [← show (if n%Q=a then (Q:ℂ) else 0)*(turnZ (ξ*n)*w n) =
        Q*(if n%Q=a then turnZ (ξ*n)*w n else 0) by split <;> simp,← v]
    apply sum_congr rfl
    intro i _
    rw [← mul_assoc,← turn_add,← mul_assoc,← turn_add,Nat.cast_add]
    congr 2
    ring
  apply le_of_mul_le_mul_left _ (by positivity : (0:ℝ)<Q)
  rw [← show ‖(Q:ℂ)‖=(Q:ℝ) by simp,← norm_mul,e]
  refine (norm_sum_le _ _).trans ?_
  simp only [norm_mul,turn_norm,one_mul,Complex.norm_natCast]
  refine (sum_le_sum (s:=range Q) (fun i _ => ub (ξ+(i:ℝ)/Q))).trans ?_
  simp

end Mid
end Cost
end
end AuxNiceness.C3

/- LegalAI -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {P Q W D N R S Y K M J H L b g A B T : ℕ}
local notation "cj" => starRingEnd ℂ
open Carry
variable {a t j d m k u v r c : ℕ}
set_option exponentiation.threshold 33000

variable [NeZero b] {q : ℕ}
variable (l : LayoutAI L g t) (hm : M=b^(L-g)) (f h : WeightsAI b)

def factorAI (f h : WeightsAI b) (G : ℕ → ℕ → ℂ) (n : ℕ) :=
  if len b (n^2)+len b (n^3)=b then
    G (len b (n^2)) (len b (n^3)) *
    rawAI b 0 (len b (n^2)) 2 n f * rawAI b 0 (len b (n^3)) 3 n h else 0

omit [NeZero b] in
theorem factor_eqAI (G : ℕ → ℕ → ℂ) (ξ : ℝ) :
    ∑ n ∈ range (b^rootLen b), turnZ (ξ*n)*factorAI f h G n = canonicalAI f h G ξ := by
  apply sum_congr rfl
  intro n _
  unfold factorAI
  split <;> ring

theorem legalAI (c : ℕ) (A : ℝ) (ha : 0≤A) :
    ∃ N : ℕ, ∀ (b s : ℕ) [NeZero b], N≤b → b=2^s →
    ∀ (f h : WeightsAI b) (C : Finset ℕ), rootLen b ≤ c*C.card → coreAI (rootLen b) C →
    (∀ i ∈ C, ∃ E, familyZ b s 10000000000000 E ∧ h.f (rootLen b+i)=centeredDigitW b E) →
    ∀ G : ℕ → ℕ → ℂ, (∀ i j, ‖G i j‖≤1) → ∀ ξ : ℝ, ∀ Q a : ℕ, a<Q →
    ∀ V : ℝ, (b:ℝ)^rootLen b ≤ exp b * V →
    ‖∑ n ∈ range (b^rootLen b) with n%Q=a, turnZ (ξ*n)*factorAI f h G n‖ ≤ exp (-(A*b))*V := by
  obtain ⟨N,w⟩ := exponentialAI c (A+1) (by linarith)
  refine ⟨N,?_⟩
  intro b s _ nb bs f h C den core ch G hG ξ Q a aq V hv
  apply restrictAI aq
  intro y
  rw [factor_eqAI]
  have bp := NeZero.pos b
  have e := (div_le_iff₀ (by positivity : (0:ℝ)<(b:ℝ)^rootLen b)).mp
    (w b s nb bs f h C den core ch G hG y)
  refine e.trans ((mul_le_mul_of_nonneg_left hv (exp_pos _).le).trans ?_)
  rw [← mul_assoc,← Real.exp_add,show -((A+1)*(b:ℝ))+b= -(A*b) by ring]

end Mid
end Cost
end
end AuxNiceness.C3






