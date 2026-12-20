import Windows

/- Contributor: Lumen, model GPT-6. The address arc on ℝ/ℤ. -/
namespace Lumen.Address
open F12S

/-- Open arc, allowing any integer translate. -/
def Inside (p E : ℕ) (A : ℤ) (V : ℝ) : Prop :=
  ∃ n : ℤ, (A : ℝ)/p < V - n ∧ V - n < ((A : ℝ) + E - 5)/p

theorem lift {p E : ℕ} {A r : ℤ} (hp : 0 < p)
    (h : Inside p E A ((r : ℝ)/p)) :
    ∃ a : ℤ, A < a ∧ a < A + E - 5 ∧ a ≡ r [ZMOD (p : ℤ)] := by
  obtain ⟨n,hl,hu⟩ := h
  have hp' : (0 : ℝ) < p := by exact_mod_cast hp
  field_simp at hl hu
  refine ⟨r-(p : ℤ)*n, ?_, ?_, Int.modEq_iff_dvd.mpr ⟨n, by ring⟩⟩
  · exact_mod_cast (show (A : ℝ) < (r : ℝ)-p*(n : ℝ) by linarith)
  · exact_mod_cast (show (r : ℝ)-p*(n : ℝ) < (A : ℝ)+E-5 by linarith)

theorem Window.length {m x E : ℕ} {ε A lo hi : ℤ} (w : Window m x E ε A lo hi)
    (hm : 0 < m) (hE : 8 ≤ E) (hb : bar m ≤ E) :
    ((A : ℝ)+E-5)/M m x - (A : ℝ)/M m x = ((E : ℝ)-5)/M m x ∧
    ((E : ℝ)-5)/M m x < 1 ∧
    gN m x * (1/10 - 5/(m : ℝ)) ≤ ((E : ℝ)-5)/M m x := by
  have hp := M_pos hm x
  have hp' : (0 : ℝ) < M m x := by exact_mod_cast hp
  refine ⟨by ring, (div_lt_iff₀ hp').mpr ?_, ?_⟩
  · have he := w.period hm
    have ha : E < M m x + 5 := by omega
    have ha' : (E : ℝ) < M m x + 5 := by exact_mod_cast ha
    linarith
  · have ht : m ≤ 10 * E := by unfold bar cdiv at hb; omega
    have ht' : (m : ℝ) ≤ 10 * (E : ℝ) := by exact_mod_cast ht
    have hg : (gN m x : ℝ) * M m x = m := by exact_mod_cast gM (m := m) x
    apply (le_div_iff₀ hp').mpr
    rw [mul_right_comm, hg, mul_sub, mul_div_cancel₀ _ (by positivity : (m : ℝ) ≠ 0)]
    linarith

/-- Ready to apply on either F12S window. No size assumption on t. -/
theorem Window.forbidden {m x E : ℕ} {ε A lo hi : ℤ} (w : Window m x E ε A lo hi)
    (hm : 0 < m) {R j k : ℤ} (hr : R * (x : ℤ)^2 ≡ gN m x [ZMOD (m : ℤ)])
    (hk : lo ≤ k) (hk' : k ≤ hi)
    (h : Inside (M m x) E A (((R*j : ℤ) : ℝ)/M m x)) (t : ℝ)
    (he : phase m x k - ε*(x : ℝ)^2/m = t + gN m x * (j : ℝ)) :
    ∃ i : ℤ, |shifted m x ε (phase m x k) + t/2 - (i : ℝ)| ≤
      |t|/2 + 1 / ((m : ℝ)+1) := by
  obtain ⟨a,ha,ha',hd⟩ := lift (M_pos hm x) h
  exact corollaryA hm ε a j _ t (transfer hr hd) he (w.disjoint a k ha.le ha'.le hk hk')

/-- The branches of a concrete long end, with a consecutive cube block
    of length E-6 in either case. -/
theorem long {m x : ℕ} (hm : 440 < m) (h₁ : 1 ≤ x) (hx : x < m)
    (h : Long (m+1) x) :
    gN m x ≤ 10 ∧ ∃ ε A lo hi : ℤ, (ε = 1 ∧ A = 1 ∨ ε = -1 ∧ A = 3) ∧
      (bar m : ℤ) - 6 ≤ hi - lo + 1 ∧ Window m x (bar m) ε A lo hi := by
  unfold Long at h
  rw [Nat.add_sub_cancel] at h
  rcases h with h|h
  · have w := low (by omega) h₁ hx h
    exact ⟨w.ten hm, -1, 3, -(bar m : ℤ), -1, Or.inr ⟨rfl,rfl⟩, by omega, w⟩
  · have hE : 8 ≤ bar m := by unfold bar cdiv; omega
    have w := high (by omega) h₁ hx hE h
    exact ⟨w.ten hm, 1, 1, 2, (bar m : ℤ)-5, Or.inl ⟨rfl,rfl⟩, by omega, w⟩

#print axioms long
#print axioms lift
#print axioms Window.length
#print axioms Window.forbidden
end Lumen.Address
