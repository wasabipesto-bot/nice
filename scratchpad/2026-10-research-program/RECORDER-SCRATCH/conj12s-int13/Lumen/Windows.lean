import Labels

/- Contributor: Lumen, model GPT-6. XII15 Lemma B from the concrete F12S ends. -/
namespace Lumen.Address
open F12S

structure Window (m x E : ℕ) (ε A lo hi : ℤ) : Prop where
  disjoint : ∀ a k : ℤ, A ≤ a → a ≤ A + E - 5 → lo ≤ k → k ≤ hi →
    digit m (phase m x k / m) ≠ square m x ε a
  inj : ∀ a a' : ℤ, A ≤ a → a ≤ A + E - 5 → A ≤ a' → a' ≤ A + E - 5 →
    square m x ε a = square m x ε a' → a = a'

theorem high {m x E : ℕ} (hm : 2 ≤ m) (h₁ : 1 ≤ x) (hx : x < m) (hE : 8 ≤ E)
    (h : KGe (m+1) x E) : Window m x E 1 1 2 ((E : ℤ)-5) := by
  rcases h with h|⟨u,hu,_,h⟩
  · omega
  obtain ⟨hs,_,hd⟩ := List.nodup_append.mp h
  have hm' : 0 < m := by omega
  have hz : lead0 (m+1) (x^2) ((m+1-1)^2) ≤ 1 := by
    have hsq : (m+1-1)^2 ≤ (m+1)^2*x^2 := by
      calc
        _ ≤ (m+1)^2 := by gcongr; omega
        _ ≤ _ := Nat.le_mul_of_pos_right _ (by positivity)
    unfold lead0
    rw [ite_eq_left hsq]
    split <;> omega
  have hz' : lead0 (m+1) (x^3) ((m+1-1)^3) ≤ 2 := by
    unfold lead0
    split_ifs <;> omega
  have hmemb (a : ℤ) (ha : 1 ≤ a) (ha' : a ≤ 1+(E : ℤ)-5) :
      a.toNat + 1 ∈ List.Ico (lead0 (m+1) (x^2) ((m+1-1)^2)+1) (u-2) :=
    List.Ico.mem.mpr ⟨by omega,by omega⟩
  have hsq (a : ℤ) (ha : 1 ≤ a) :
      (fracDig (m+1) (x^2) ((m+1-1)^2) (a.toNat+1) : ℤ) = square m x 1 a := by
    rw [square_high hm', Int.toNat_of_nonneg (by omega : 0 ≤ a)]
  constructor
  · intro a k ha ha' hk hk' he
    have hmem : k.toNat + 1 ∈ List.Ico (lead0 (m+1) (x^3) ((m+1-1)^3)+1) (u-3) :=
      List.Ico.mem.mpr ⟨by omega,by omega⟩
    apply hd _ (List.mem_map_of_mem (hmemb a ha ha')) _ (List.mem_map_of_mem hmem)
    apply Int.ofNat_inj.mp
    rw [hsq a ha, F12S.C70.fracDig_eq_lab m x _ hm h₁ hx (by omega),
      show ((k.toNat+1 : ℕ) : ℤ)-1 = k by omega, ← cube_eq hm']
    exact he.symm
  · intro a a' ha hb ha' hb' he
    have hi := List.inj_on_of_nodup_map hs (hmemb a ha hb) (hmemb a' ha' hb')
    have hh := hi (Int.ofNat_inj.mp (by rw [hsq a ha, hsq a' ha', he]))
    omega

theorem low {m x E : ℕ} (hm : 2 ≤ m) (h₁ : 1 ≤ x) (hx : x < m)
    (h : JGe (m+1) x E) : Window m x E (-1) 3 (-(E : ℤ)) (-1) := by
  obtain ⟨v,hv,_,y,z,hy,hz,hyd,hzd,hnd⟩ := h
  obtain ⟨hs,_,hd⟩ := List.nodup_append.mp hnd
  have hmemb (a : ℤ) (ha : 3 ≤ a) (ha' : a ≤ 3+(E : ℤ)-5) :
      (a-1).toNat ∈ List.range v := List.mem_range.mpr (by omega)
  have hsq (a : ℤ) (ha : 3 ≤ a) (ha' : a ≤ 3+(E : ℤ)-5) :
      (Niceness.dig (m+1) y (a-1).toNat : ℤ) = square m x (-1) a := by
    rw [square_low hm h₁ hx hy hyd (by omega) (by omega),
      show (((a-1).toNat+1 : ℕ) : ℤ) = a by omega]
  constructor
  · intro a k ha ha' hk hk' he
    have hmem : (-k-1).toNat ∈ List.range v := List.mem_range.mpr (by omega)
    apply hd _ (List.mem_map_of_mem (hmemb a ha ha')) _ (List.mem_map_of_mem hmem)
    apply Int.ofNat_inj.mp
    rw [hsq a ha ha', F12S.C70.dig_low_eq_lab m x v z _ hm h₁ hx hz hzd (by omega),
      show -((-k-1).toNat : ℤ)-1 = k by omega, ← cube_eq (by omega)]
    exact he.symm
  · intro a a' ha hb ha' hb' he
    have hi := List.inj_on_of_nodup_map hs (hmemb a ha hb) (hmemb a' ha' hb')
    have hh := hi (Int.ofNat_inj.mp (by rw [hsq a ha hb, hsq a' ha' hb', he]))
    omega


theorem M_pos {m : ℕ} (hm : 0 < m) (x : ℕ) : 0 < M m x := by
  have hh := gM (m := m) x
  by_contra! hn
  rw [show M m x = 0 by omega, Nat.mul_zero] at hh
  omega

theorem Window.period {m x E : ℕ} {ε A lo hi : ℤ} (w : Window m x E ε A lo hi)
    (hm : 0 < m) : E - 4 ≤ M m x := by
  by_contra! h
  have hM := M_pos hm x
  have h' : A ≡ A + M m x [ZMOD (M m x : ℤ)] :=
    Int.modEq_iff_dvd.mpr ⟨1, by ring⟩
  have he := w.inj A (A+M m x) le_rfl (by omega) (by omega) (by omega)
    (square_period hm ε _ _ h')
  omega

theorem Window.g_bound {m x E : ℕ} {ε A lo hi : ℤ} (w : Window m x E ε A lo hi)
    (hm : 0 < m) : gN m x * (E - 4) ≤ m := by
  exact (Nat.mul_le_mul_left _ (w.period hm)).trans_eq (gM x)

theorem Window.ten {m x : ℕ} {ε A lo hi : ℤ} (w : Window m x (bar m) ε A lo hi)
    (hm : 440 < m) : gN m x ≤ 10 := by
  by_contra! h
  have hu := (Nat.mul_le_mul_right _ h).trans (w.g_bound (by omega))
  unfold bar cdiv at hu
  omega

#print axioms high
#print axioms low
#print axioms Window.period
#print axioms Window.ten
end Lumen.Address
