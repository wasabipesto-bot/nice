import Roots
import DigitInputs

/- Contributor: Lumen, model GPT-6. Permit different collision types at the two ends. -/
namespace Lumen.Seven
open F12S Lumen.Address Lumen.Dyadic

abbrev Cert := ℤ × ℤ × ℤ × ℤ
abbrev highHit (m x a k : ℤ) : Prop :=
  (1 ≤ a ∧ 10*(a+4) ≤ m ∧ 2 ≤ k ∧ 10*(k+5) ≤ m ∧ cu m x k = sq m x 1 a) ∨
  (2 ≤ -a ∧ -a < k ∧ 10*(k+5) ≤ m ∧ cu m x (-a) = cu m x k)

abbrev lowHit (m x c j : ℤ) : Prop :=
  (3 ≤ c ∧ 10*(c+2) ≤ m ∧ -m ≤ 10*j ∧ j ≤ -1 ∧ cu m x j = sq m x (-1) c) ∨
  (-m ≤ 10*c ∧ c < j ∧ j ≤ -1 ∧ cu m x c = cu m x j)

abbrev hit (m x : ℤ) (t : Cert) : Prop :=
  highHit m x t.1 t.2.1 ∧ lowHit m x t.2.2.1 t.2.2.2

theorem short {m x : ℕ} (hm : 16000000 ≤ m) (h₁ : 1 ≤ x) (hx : x < m)
    (h : ∃ t, hit m x t) : ¬ Long (m+1) x := by
  obtain ⟨⟨a,k,c,j⟩,h,l⟩ := h
  change highHit m x a k at h
  change lowHit m x c j at l
  unfold Long
  rw [Nat.add_sub_cancel]
  have hh : 8 ≤ bar m := by unfold bar cdiv; omega
  have hb : m ≤ 10*bar m := by unfold bar cdiv; omega
  rintro (w|w)
  · rcases l with ⟨hc,hc',hj,hj',l⟩|⟨hr,hrs,hs,l⟩
    · apply (low (by omega) h₁ hx w).disjoint c j hc (by omega) (by omega) hj'
      rw [cube_eq (by omega), sq_eq]
      exact l
    · obtain ⟨v,hv,_,w⟩ := w
      exact C70.lowOK_inj m x v (by omega) h₁ hx w c j (by omega) hrs hs l
  · rcases h with ⟨ha,ha',hk,hk',h⟩|⟨hp,hpq,hq,h⟩
    · apply (high (by omega) h₁ hx hh w).disjoint a k ha (by omega) hk (by omega)
      rw [cube_eq (by omega), sq_eq]
      exact h
    · rcases w with h7|⟨u,hu,_,w⟩
      · omega
      apply C70.highOK_inj m x u (by omega) h₁ hx w (-a) k _ hpq (by omega) h
      unfold lead0
      split_ifs <;> omega

def liftX (i j : ℕ) (s : ℤ) : ℤ := (j : ℤ)*2^(i-1)+2*s

abbrev test4 (m x s : ℤ) (t : Cert) : Prop :=
  0 < x → x < m → 2*m ∣ x^3 - 8*s → hit m x t

abbrev passes (i : ℕ) (s w : ℤ) (t : Cert) (L : List Cert) : Prop :=
  (0 < w ∧ w < 7*2^i ∧ w%2 = 1 ∧ 7 ∣ w ∧ 7*2^i ∣ w^3-49*s ∧ hit (7*2^i) w t) ∧
  ∀ j ∈ List.range 15, test4 (7*2^i) (liftX i j s) s (L.getD j (0,0,0,0))

def Valid (i : ℕ) (s : ℤ) : Prop := ∃ w t L, passes i s w t L

#print axioms short
end Lumen.Seven
