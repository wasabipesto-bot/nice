import Block

/- Contributor: Lumen, model GPT-6. Sufficient integer collision certificates. -/
namespace Lumen.Dyadic
open F12S Lumen.Address

def sq (m x s a : ℤ) := ((m+1)*(x^2*(s+m*a))/m^2) % (m+1)
def cu (m x k : ℤ) := C70.lab m (x^3) k

abbrev Both (m x a k c j : ℤ) : Prop :=
  (1 ≤ a ∧ 10*(a+4) ≤ m ∧ 2 ≤ k ∧ 10*(k+5) ≤ m ∧ cu m x k = sq m x 1 a) ∧
  (3 ≤ c ∧ 10*(c+2) ≤ m ∧ -m ≤ 10*j ∧ j ≤ -1 ∧ cu m x j = sq m x (-1) c)

def Blocked (m x : ℤ) : Prop :=
  (∃ a k c j, Both m x a k c j) ∨
  (∃ p q r s, (2 ≤ p ∧ p < q ∧ 10*(q+5) ≤ m ∧ cu m x p = cu m x q) ∧
    (-m ≤ 10*r ∧ r < s ∧ s ≤ -1 ∧ cu m x r = cu m x s))

theorem sq_eq {m : ℕ} (x : ℕ) (s a : ℤ) :
    square m x s a = sq m x s a := by
  unfold square sq
  rw [FiniteSquare.digit_mod, ← mul_div_assoc]
  have eq : ((m : ℝ)+1)*((x : ℝ)^2*(s+m*(a : ℝ))) / (m : ℝ)^2 =
      ((((m : ℤ)+1)*((x : ℤ)^2*(s+m*a)) : ℤ) : ℝ) / ((m^2 : ℕ) : ℝ) := by
    push_cast
    rfl
  rw [eq, Int.floor_div_natCast, Int.floor_intCast]
  push_cast
  rfl

theorem Blocked.short {m x : ℕ} (hm : 16000000 ≤ m) (h₁ : 1 ≤ x) (hx : x < m)
    (b : Blocked m x) : ¬ Long (m+1) x := by
  unfold Long
  rw [Nat.add_sub_cancel]
  have hh : 8 ≤ bar m := by unfold bar cdiv; omega
  have hb : m ≤ 10*bar m := by unfold bar cdiv; omega
  rcases b with ⟨a,k,c,j,⟨ha,ha',hk,hk',h⟩,hc,hc',hj,hj',l⟩ |
    ⟨p,q,r,s,⟨hp,hpq,hq,h⟩,hr,hrs,hs,l⟩
  · rintro (w|w)
    · apply (low (by omega) h₁ hx w).disjoint c j hc (by omega) (by omega) hj'
      rw [cube_eq (by omega), sq_eq]
      exact l
    · apply (high (by omega) h₁ hx hh w).disjoint a k ha (by omega) hk (by omega)
      rw [cube_eq (by omega), sq_eq]
      exact h
  · rintro (⟨v,hv,_,w⟩|h7|⟨u,hu,_,w⟩)
    · exact C70.lowOK_inj m x v (by omega) h₁ hx w r s (by omega) hrs hs l
    · omega
    · apply C70.highOK_inj m x u (by omega) h₁ hx w p q _ hpq (by omega) h
      unfold lead0
      split_ifs <;> omega

theorem digit_cert (m d z q N : ℤ) (hd : 0 < d) (hz : 0 ≤ z) (hm : z ≤ m)
    (hl : 0 ≤ N - d*(z+(m+1)*q)) (hu : 0 < d*(z+(m+1)*q+1) - N) :
    (N/d) % (m+1) = z := by
  have h : N/d = z+(m+1)*q := by
    apply le_antisymm
    · have h' := (Int.ediv_lt_iff_lt_mul hd).mpr
        (show N < (z+(m+1)*q+1)*d by linarith)
      omega
    · apply (Int.le_ediv_iff_mul_le hd).mpr
      linarith
  rw [h, Int.add_mul_emod_self_left, Int.emod_eq_of_lt hz (by omega)]

#print axioms Blocked.short
end Lumen.Dyadic
