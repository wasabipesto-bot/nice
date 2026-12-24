import MixedClasses
import MixedLedger

/- Contributor: Lumen, model GPT-6. Separate the uniform restriction from the finite test. -/
namespace Lumen.Mixed
open F12S Lumen.Dyadic

theorem positions (i j x : ℕ) (hi : 3 ≤ i) (hj : 3 ≤ j) (hm : 16000000 < 2^i*3^j)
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

theorem affine (I : Given) (i j x : ℕ) (hi : 3 ≤ i) (hj : 3 ≤ j) (hm : 16000000 < 2^i*3^j)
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
  exact positions i j x hi hj hm h₁ hx' (reduce hi hj hr (List.mem_append.mpr (ht.imp_right And.right)))

theorem no_long (I : Given) (i j : ℕ) (hi : 3 ≤ i) (hj : 3 ≤ j)
    (hl : 16000000 < 2^i*3^j) (hu : 2^i*3^j < 10^16) (x : ℕ)
    (hx : x ≤ 2^i*3^j) : ¬ Long (2^i*3^j+1) x := by
  intro h
  obtain ⟨h₁,hx'⟩ := long_digit_range hl hx h
  obtain ⟨d,hd,r,hr,he⟩ := affine I i j x hi hj hl hx h
  apply Seven.short hl.le h₁ hx' _ h
  push_cast
  rw [he]
  apply finite i j hi hj hl hu d hd r hr
  · rw [← he]; omega
  · rw [← he]; exact_mod_cast hx'

theorem c12_46 (I : Given) : ∀ i j, 3 ≤ i → 3 ≤ j → 16000000 < 2^i*3^j →
    2^i*3^j < 10^16 → NoTwoRun (2^i*3^j+1) := by
  intro i j hi hj hl hu n h
  obtain ⟨x,hx,hL⟩ := long_digit hl h
  exact no_long I i j hi hj hl hu x hx hL

#print axioms affine
#print axioms no_long
#print axioms c12_46
end Lumen.Mixed
