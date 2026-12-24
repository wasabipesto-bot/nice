import MixedClasses

/- Contributor: Lumen, model GPT-6. Adapted from the i ≥ 3 reduction of #138.
   Allow i = 2, where g = 8 cannot occur. -/
namespace Lumen.FourThree
open F12S Lumen.Mixed

theorem part (i j : ℕ) (hi : 2 ≤ i) (hj : 3 ≤ j) :
    (2 : ℤ)^i*3^j / 6 = 2^(i-1)*3^(j-1) := by
  have h : (2 : ℤ)^i*3^j = 6*(2^(i-1)*3^(j-1)) := by
    have he : (2 : ℤ)^i = 2*2^(i-1) := by rw [← pow_succ',show i-1+1=i by omega]
    have hf : (3 : ℤ)^j = 3*3^(j-1) := by rw [← pow_succ',show j-1+1=j by omega]
    rw [he,hf]
    ring
  rw [h, Int.mul_ediv_cancel_left _ (by decide)]

theorem four (i j : ℕ) (hi : 2 ≤ i) (hj : 3 ≤ j)
    (x s : ℤ) (he : 2 ∣ x) (hs : s = 1 ∨ s = -1)
    (h : 2*(2^i*3^j) ∣ x^3 - 8*s) : 2^i*3^j / 6 ∣ x-2*s := by
  obtain ⟨y,rfl⟩ := he
  obtain ⟨A,hA⟩ := h
  have hp : (2 : ℤ)^i = 4*2^(i-2) := by
    rw [show (4 : ℤ) = 2^2 by decide, ← pow_add, Nat.add_sub_of_le (by omega)]
  rw [hp] at hA
  obtain ⟨u,hu⟩ := roots (i-2) (j-1) y s hs ⟨A,by rw [show j-1+1=j by omega]; linarith⟩
  rw [part i j hi hj, show (2 : ℤ)^(i-1) = 2*2^(i-2) by rw [← pow_succ',show i-2+1=i-1 by omega]]
  exact ⟨u,by linarith⟩

theorem nine (i j : ℕ) (hi : 2 ≤ i) (hj : 3 ≤ j)
    (x s : ℤ) (he : 3 ∣ x) (hs : s = 1 ∨ s = -1)
    (h : 9*(2^i*3^j) ∣ 2*x^3 - 54*s) : 2^i*3^j / 6 ∣ x-3*s := by
  obtain ⟨y,rfl⟩ := he
  obtain ⟨A,hA⟩ := h
  have hp : (2 : ℤ)^i = 2*2^(i-1) := by rw [← pow_succ',show i-1+1=i by omega]
  have hq : (3 : ℤ)^j = 3*3^(j-1) := by rw [← pow_succ',show j-1+1=j by omega]
  rw [hp,hq] at hA
  obtain ⟨u,hu⟩ := roots (i-1) (j-2) y s hs ⟨A,by rw [show j-2+1=j-1 by omega]; linarith⟩
  rw [part i j hi hj, show (3 : ℤ)^(j-1) = 3*3^(j-2) by rw [← pow_succ',show j-2+1=j-1 by omega]]
  exact ⟨u,by linarith⟩

theorem nine_info (i j x : ℕ) (hi : 2 ≤ i) (hg : gN (2^i*3^j) x = 9) :
    3 ∣ (x : ℤ) ∧ ¬ 2 ∣ (x : ℤ)^3 := by
  have hs : 9 ∣ x^2 := hg ▸ (show gN (2^i*3^j) x ∣ x^2 from Nat.gcd_dvd_right _ _)
  have hp := Nat.prime_three.dvd_of_dvd_pow (show 3 ∣ x^2 by omega)
  refine ⟨by exact_mod_cast hp,?_⟩
  intro hd
  have he := Nat.prime_two.dvd_of_dvd_pow (show 2 ∣ x^3 by exact_mod_cast hd)
  have hm : 2 ∣ 2^i := dvd_pow_self _ (by omega)
  have ht : 2 ∣ gN (2^i*3^j) x :=
    Nat.dvd_gcd (dvd_mul_of_dvd_left hm _) (dvd_pow he (by decide))
  omega


theorem reduce {j x Q : ℕ} {A τ : ℤ} (i : ℕ) (hi : 2 ≤ i) (hi' : i ≤ 2) (hj : 3 ≤ j)
    (hr : F12S.Rel (2^i*3^j) x (gN (2^i*3^j) x) Q A τ)
    (ht : (gN (2^i*3^j) x,Q,τ.natAbs) ∈ ElevenT ++ ResidT) :
    ∃ d ∈ offsets i, (2 : ℤ)^i*3^j / 6 ∣ (x : ℤ)-d := by
  have hcases : ∀ t ∈ ElevenT ++ ResidT, t.1 ≠ 3 → t.1 ≠ 7 →
      (t.1 = 8 ∧ t.2.1 = 1 ∧ t.2.2 = 64) ∨
      (t.1 = 4 ∧ ((t.2.1 = 1 ∧ t.2.2 = 8) ∨ (t.2.1 = 2 ∧ t.2.2 = 16) ∨
        (t.2.1 = 1 ∧ (t.2.2 = 16 ∨ t.2.2 = 24)))) ∨
      (t.1 = 9 ∧ ((t.2.1 = 1 ∧ t.2.2 = 27) ∨ (t.2.1 = 2 ∧ t.2.2 = 54) ∨
        (t.2.1 = 1 ∧ t.2.2 = 54) ∨ (t.2.1 = 3 ∧ t.2.2 = 27) ∨
        ((t.2.1 = 2 ∨ t.2.1 = 4) ∧ t.2.2 = 27))) := by decide
  obtain ⟨h3,h7⟩ := small_g i j x hj
  have hh := hcases _ ht h3 h7
  dsimp only at hh
  rcases hh with ⟨hg,rfl,hab⟩|⟨hg,ht'⟩|⟨hg,ht'⟩
  · have hd : 8 ∣ 2^i*3^j := hg ▸ Nat.gcd_dvd_left _ _
    have h : (3:ℕ)^j%2 = 1 := by
      have h3 : (3:ℕ) ≡ 1 [MOD 2] := by decide
      have h' := h3.pow j
      rw [one_pow] at h'
      exact h'
    rw [show i = 2 by omega] at hd
    norm_num at hd
    omega
  · rw [hg] at hr
    have hd : 4 ∣ x^2 := hg ▸ (show gN (2^i*3^j) x ∣ x^2 from Nat.gcd_dvd_right _ _)
    have h2 : 2 ∣ (x : ℤ) := by
      exact_mod_cast Nat.prime_two.dvd_of_dvd_pow (show 2 ∣ x^2 by omega)
    rcases ht' with ⟨rfl,hab⟩|⟨rfl,hab⟩|⟨rfl,hab⟩
    · obtain ⟨s,hs,rfl⟩ := sign _ _ hab
      unfold F12S.Rel at hr
      push_cast at hr
      refine ⟨2*s,?_,four i j hi hj x s h2 hs ⟨2*A,by linarith⟩⟩
      unfold offsets; split <;> rcases hs with rfl|rfl <;> norm_num
    · obtain ⟨s,hs,rfl⟩ := sign _ _ hab
      unfold F12S.Rel at hr
      push_cast at hr
      refine ⟨2*s,?_,four i j hi hj x s h2 hs ⟨A,by linarith⟩⟩
      unfold offsets; split <;> rcases hs with rfl|rfl <;> norm_num
    · exact (bad_four (nine_dvd i j hj) hr hab).elim
  · obtain ⟨hx,ho⟩ := nine_info i j x hi hg
    unfold F12S.Rel at hr
    rw [hg] at hr
    push_cast at hr
    have hn : 2 ∣ (2 : ℤ)^i*3^j := dvd_mul_of_dvd_left (dvd_pow_self _ (by omega)) _
    have he : 2 ∣ 9*((2 : ℤ)^i*3^j)*A :=
      dvd_mul_of_dvd_left (dvd_mul_of_dvd_right hn _) _
    rcases ht' with ⟨rfl,hab⟩|⟨rfl,hab⟩|⟨rfl,hab⟩|⟨rfl,hab⟩|⟨hQ,hab⟩
    · obtain ⟨s,hs,rfl⟩ := sign _ _ hab
      push_cast at hr
      refine ⟨3*s,?_,nine i j hi hj x s hx hs ⟨2*A,by linarith⟩⟩
      unfold offsets; split <;> rcases hs with rfl|rfl <;> norm_num
    · obtain ⟨s,hs,rfl⟩ := sign _ _ hab
      push_cast at hr
      refine ⟨3*s,?_,nine i j hi hj x s hx hs ⟨A,by linarith⟩⟩
      unfold offsets; split <;> rcases hs with rfl|rfl <;> norm_num
    · push_cast at hr
      omega
    · obtain ⟨y,hy⟩ := hx
      have hd : (9 : ℤ) ∣ 2^i*3^j := by exact_mod_cast nine_dvd i j hj
      obtain ⟨z,hz⟩ := hd
      rw [hy,hz] at hr
      push_cast at hr
      have h81 : 81 ∣ τ := ⟨y^3-z*A,by linarith⟩
      omega
    · rcases hQ with rfl|rfl <;> push_cast at hr <;> omega

open Lumen.Dyadic

theorem positions (i j x : ℕ) (hi : 2 ≤ i) (hj : 3 ≤ j) (hm : 16000000 < 2^i*3^j)
    (hx : 1 ≤ x) (hx' : x < 2^i*3^j)
    (h : ∃ d ∈ offsets i, (2 : ℤ)^i*3^j / 6 ∣ (x : ℤ)-d) :
    ∃ d ∈ offsets i, ∃ r ∈ List.range 7, (x : ℤ) = candidate (2^i*3^j) r d := by
  obtain ⟨d,hd,k,hk⟩ := h
  have hb : -4 ≤ d ∧ d ≤ 4 := by
    unfold offsets at hd
    split at hd <;> simp at hd <;> omega
  let m : ℤ := 2^i*3^j
  have h1 : (16000000 : ℤ) < m := by unfold m; exact_mod_cast hm
  have h2 : (x : ℤ) < m := by unfold m; exact_mod_cast hx'
  have he : 6 ∣ m := by
    have ha : (2 : ℤ) ∣ 2^i := dvd_pow_self _ (by omega)
    have hb : (3 : ℤ) ∣ 3^j := dvd_pow_self _ (by omega)
    exact mul_dvd_mul ha hb
  have h6 := Int.ediv_mul_cancel he
  change (x : ℤ)-d = m/6*k at hk
  have hlo : 0 ≤ k := by
    by_contra! hn
    have := mul_le_mul_of_nonneg_left (show k ≤ -1 by omega) (show 0 ≤ m/6 by omega)
    omega
  have hhi : k < 7 := by
    by_contra! hn
    have := mul_le_mul_of_nonneg_left hn (show 0 ≤ m/6 by omega)
    omega
  refine ⟨d,hd,k.toNat,List.mem_range.mpr (by omega),?_⟩
  change (x : ℤ) = m/6*(k.toNat : ℤ)+d
  rw [Int.toNat_of_nonneg hlo]
  omega

theorem affine (I : Given) (i j x : ℕ) (hi : 2 ≤ i) (hi' : i ≤ 2) (hj : 3 ≤ j) (hm : 16000000 < 2^i*3^j)
    (hx : x ≤ 2^i*3^j) (hl : Long (2^i*3^j+1) x) :
    ∃ d ∈ offsets i, ∃ r ∈ List.range 7, (x : ℤ) = candidate (2^i*3^j) r d := by
  obtain ⟨h₁,hx'⟩ := long_digit_range hm hx hl
  by_cases hc : Nat.Coprime x (2^i*3^j)
  · exact (unit_not_long I hm.le h₁ hx' hc hl).elim
  have hg : 1 < gN (2^i*3^j) x := by
    have h : Nat.gcd x (2^i*3^j) ∣ gN (2^i*3^j) x := Nat.dvd_gcd (Nat.gcd_dvd_right x _)
      ((Nat.gcd_dvd_left _ _).trans (dvd_pow_self x two_ne_zero))
    have hpos : 0 < gN (2^i*3^j) x := Nat.gcd_pos_of_pos_left _ (by positivity)
    have hle := Nat.le_of_dvd hpos h
    have hp : 0 < Nat.gcd x (2^i*3^j) := Nat.gcd_pos_of_pos_left _ h₁
    unfold Nat.Coprime at hc
    omega
  have ha : Adm (2^i*3^j) := by
    have hf : Nat.Coprime 5 (2^i*3^j) :=
      ((show Nat.Coprime 5 2 by decide).pow_right i).mul_right
        ((show Nat.Coprime 5 3 by decide).pow_right j)
    have hd : 4 ∣ 2^i*3^j := dvd_mul_of_dvd_left (Nat.pow_dvd_pow 2 (by omega : 2 ≤ i)) _
    exact ⟨fun h => by have := hf.eq_one_of_dvd h; omega, by omega⟩
  obtain ⟨_,_,_,hr,ht⟩ := from_table I hm.le ha h₁ hx' hg hl
  exact positions i j x hi hj hm h₁ hx' (reduce i hi hi' hj hr (List.mem_append.mpr (ht.imp_right And.right)))

#print axioms affine
end Lumen.FourThree
