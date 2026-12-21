import FourPairs

/- Contributor: Lumen, model GPT-6. The two enlarged caps are redundant. -/
namespace Lumen.UnitPairs
open F12S

theorem factor {m x : ℕ} {Z : ℤ} (hm : 16000000 ≤ m) (hc : Nat.Coprime x m)
    (he : (m : ℤ) ∣ (x : ℤ)^3-Z^3) :
    ∃ D : ℤ, (m:ℤ) = D*HZ m x Z ∧ (HZ m x Z : ℤ)%2 = 1 := by
  let y := (x:ℤ)-Z
  let c := (x:ℤ)^2+Z*x+Z^2
  let D := Int.gcd m y
  let H := HZ m x Z
  have hd : (D:ℤ) ∣ (m:ℤ) := Int.gcd_dvd_left _ _
  have hd' : D ∣ m := by exact_mod_cast hd
  have hn : 0 < D := Int.gcd_pos_of_ne_zero_left _ (by omega)
  have hm' : (m:ℤ) = D*(H:ℤ) := by
    exact_mod_cast (Nat.mul_div_cancel' hd').symm
  refine ⟨D,hm',?_⟩
  obtain ⟨A,hA⟩ := he
  have he' : y*c = m*A := by unfold y c; linear_combination hA
  have hq : (H:ℤ) ∣ c := by
    let p := Int.gcdA m y
    let q := Int.gcdB m y
    have hb : (D:ℤ) = m*p+y*q := Int.gcd_eq_gcd_ab _ _
    refine ⟨p*c+q*A,?_⟩
    apply mul_left_cancel₀ (show (D:ℤ) ≠ 0 by omega)
    linear_combination c*hb + q*he' + (p*c+q*A)*hm'
  change (H:ℤ)%2 = 1
  by_contra hn'
  have hh : (2:ℤ) ∣ H := by omega
  have hm2 : (2:ℤ) ∣ (m:ℤ) := by rw [hm']; exact dvd_mul_of_dvd_right hh _
  have hx : (x:ℤ)%2 = 1 := by
    by_contra ho
    have h1 := Nat.dvd_gcd (show 2 ∣ x by omega) (show 2 ∣ m by omega)
    unfold Nat.Coprime at hc
    omega
  have h2 := hh.trans hq
  obtain ⟨u,hu⟩ : ∃ u : ℤ, (x:ℤ) = 2*u+1 := ⟨x/2,by omega⟩
  obtain ⟨v,hv⟩ := Int.even_mul_pred_self Z
  have h3 : c = 2*(2*u^2+2*u+u*Z+Z+v)+1 := by
    unfold c
    rw [hu]
    linear_combination hv
  omega

theorem wide {m x : ℕ} {Z : ℤ} (hm : 16000000 ≤ m) (hx : 1 ≤ x)
    (hx' : x < m) (hc : Nat.Coprime x m) (he : (m:ℤ) ∣ (x:ℤ)^3-Z^3)
    (hr : 65 ≤ HZ m x Z)
    (hz : (Z.natAbs = 1 ∧ HZ m x Z ≤ 231) ∨ (Z.natAbs = 2 ∧ HZ m x Z ≤ 159)) :
    ¬ Long (m+1) x := by
  obtain ⟨D,hD,ho⟩ := factor hm hc he
  obtain ⟨A,hA⟩ := he
  have hX : (x:ℤ)^3 = m*A+Z^3 := by linarith
  rcases hz with ⟨h1,h2⟩|⟨h1,h2⟩
  · apply no_long hm hx hx' hc hD ho (u := 1) (by unfold Range; omega) _ hX
    rcases (show Z = 1 ∨ Z = -1 by omega) with rfl|rfl <;> decide
  · apply no_long hm hx hx' hc hD ho (u := 8) (by unfold Range; omega) _ hX
    rcases (show Z = 2 ∨ Z = -2 by omega) with rfl|rfl <;> decide

def Ordinary : Prop :=
  ∀ m x (Z : ℤ), 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m →
    Z ∈ ([1, -1, 2, -2] : List ℤ) →
    ((Z.natAbs = 1 ∧ HZ m x Z ≤ 100) ∨ (Z.natAbs = 2 ∧ HZ m x Z ≤ 64)) →
    ¬ Long (m+1) x

theorem c12_65b (h : Ordinary) :
    ∀ m x (Z : ℤ), 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m →
    Z ∈ ([1, -1, 2, -2] : List ℤ) →
    ((Z.natAbs = 1 ∧ HZ m x Z ≤ 100) ∨
     (Z.natAbs = 1 ∧ HZ m x Z ≤ 231 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3) ∨
     (Z.natAbs = 2 ∧ HZ m x Z ≤ 64) ∨
     (Z.natAbs = 2 ∧ HZ m x Z ≤ 159 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3)) →
    ¬ Long (m + 1) x := by
  intro m x Z hm hx hx' hc hz ha
  by_cases hr : HZ m x Z ≤ 64
  · exact h m x Z hm hx hx' hc hz (by omega)
  rcases ha with h1|⟨h1,h2,he⟩|h1|⟨h1,h2,he⟩
  · exact h m x Z hm hx hx' hc hz (Or.inl h1)
  · exact wide hm hx hx' hc he (by omega) (Or.inl ⟨h1,h2⟩)
  · exact h m x Z hm hx hx' hc hz (Or.inr h1)
  · exact wide hm hx hx' hc he (by omega) (Or.inr ⟨h1,h2⟩)

#print axioms factor
#print axioms wide
#print axioms c12_65b
end Lumen.UnitPairs
