import Exclusion
import F12S.Endpoints
import F12S.Next.C0

/- Contributor: Lumen, model GPT-6. Keep exactly six field types.
   Adapted from F12S/Remaining7, Units, NonUnits and Next/Assembly59
   in the same repository (see root LICENSE). -/
namespace Lumen.Dyadic
open F12S

structure Given : Prop where
  c12_64 : ∀ m x, 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → Long (m + 1) x →
    (t0 m x ≤ 20 → ∃ Z ∈ ([1, -1, 2, -2] : List ℤ), (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3 ∧
        (Z.natAbs = 1 → HZ m x Z ≤ 231) ∧ (Z.natAbs = 2 → HZ m x Z ≤ 159)) ∧
    (21 ≤ t0 m x →
      (∃ N : ℤ, 1 ≤ N ∧ N ≤ 5 ∧ ((m : ℤ) ∣ (x : ℤ) ^ 2 - N ∨ (m : ℤ) ∣ (x : ℤ) ^ 2 + N)) ∨
      (∃ Z ∈ ([1, -1] : List ℤ), HZ m x Z ≤ 100) ∨ (∃ Z ∈ ([2, -2] : List ℤ), HZ m x Z ≤ 64))
  c12_65b : ∀ m x (Z : ℤ), 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m →
    Z ∈ ([1, -1, 2, -2] : List ℤ) →
    ((Z.natAbs = 1 ∧ HZ m x Z ≤ 100) ∨
     (Z.natAbs = 1 ∧ HZ m x Z ≤ 231 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3) ∨
     (Z.natAbs = 2 ∧ HZ m x Z ≤ 64) ∨
     (Z.natAbs = 2 ∧ HZ m x Z ≤ 159 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3)) →
    ¬ Long (m + 1) x
  c12_67 : ∀ m x, 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
    ∃ (Q : ℕ) (A τ : ℤ), F12S.Rel m x (gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧ 1 ≤ Q ∧ Q ≤ 64 ∧
      (gN m x : ℤ) ∣ τ ∧ (gN m x : ℤ) ≤ |τ| ∧ |τ| ≤ 300 * (gN m x : ℤ)
  c12_68 : ∀ m x (Q : ℕ) (A u : ℤ), 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x →
    Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) →
    Int.gcd (Q : ℤ) A = 1 → 1 ≤ Q → Q ≤ 64 → 1 ≤ |u| → |u| ≤ 300 →
    InTable (gN m x) (dN m x) Q u.natAbs
  c12_69 : ∀ m x (Q : ℕ) (A u : ℤ), 16000000 ≤ m → m < 10 ^ 9 → Adm m → 1 ≤ x → x < m →
    1 < gN m x → Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) →
    Int.gcd (Q : ℤ) A = 1 → u ≠ 0 → InTable (gN m x) (dN m x) Q u.natAbs →
    (gN m x, Q, u.natAbs) ∈ ElevenU ++ ResidU
  c12_63i : ∀ m x, 10 ^ 9 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
    ∃ (Q : ℕ) (A τ : ℤ), F12S.Rel m x (gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧ (gN m x, Q, τ.natAbs) ∈ ElevenT

theorem unit_not_long (I : Given) {m x : ℕ} (hm : 16000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hc : Nat.Coprime x m) : ¬ Long (m + 1) x := by
  intro hL
  obtain ⟨hsmall, hbig⟩ := I.c12_64 m x hm hx1 hxm hc hL
  by_cases ht : t0 m x ≤ 20
  · obtain ⟨Z, hZ, hdvd, h1, h2⟩ := hsmall ht
    refine I.c12_65b m x Z hm hx1 hxm hc hZ ?_ hL
    have hZ' : Z = 1 ∨ Z = -1 ∨ Z = 2 ∨ Z = -2 := by simpa using hZ
    rcases hZ' with rfl | rfl | rfl | rfl
    · exact Or.inr (Or.inl ⟨rfl, h1 rfl, hdvd⟩)
    · exact Or.inr (Or.inl ⟨rfl, h1 rfl, hdvd⟩)
    · exact Or.inr (Or.inr (Or.inr ⟨rfl, h2 rfl, hdvd⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨rfl, h2 rfl, hdvd⟩))
  · have ht' : 21 ≤ t0 m x := by omega
    rcases hbig ht' with ⟨N, hN1, hN5, hd | hd⟩ | ⟨Z, hZ, hH⟩ | ⟨Z, hZ, hH⟩
    · have hab : |N| = N := abs_of_pos (by omega)
      exact FiniteSquare.c12_65a m x N hm hx1 hxm hc (by rw [hab]; exact hN1) (by rw [hab]; exact hN5) hd ht' hL
    · have hab : |(-N)| = N := by rw [abs_neg]; exact abs_of_pos (by omega)
      exact FiniteSquare.c12_65a m x (-N) hm hx1 hxm hc (by rw [hab]; exact hN1) (by rw [hab]; exact hN5)
        (by rwa [sub_neg_eq_add]) ht' hL
    · have hZ' : Z = 1 ∨ Z = -1 := by simpa using hZ
      rcases hZ' with rfl | rfl
      · exact I.c12_65b m x 1 hm hx1 hxm hc (by simp) (Or.inl ⟨rfl, hH⟩) hL
      · exact I.c12_65b m x (-1) hm hx1 hxm hc (by simp) (Or.inl ⟨rfl, hH⟩) hL
    · have hZ' : Z = 2 ∨ Z = -2 := by simpa using hZ
      rcases hZ' with rfl | rfl
      · exact I.c12_65b m x 2 hm hx1 hxm hc (by simp) (Or.inr (Or.inr (Or.inl ⟨rfl, hH⟩))) hL
      · exact I.c12_65b m x (-2) hm hx1 hxm hc (by simp) (Or.inr (Or.inr (Or.inl ⟨rfl, hH⟩))) hL

theorem from_table (I : Given) {m x : ℕ} (hm : 16000000 ≤ m)
    (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m) (hg : 1 < gN m x) (hL : Long (m + 1) x) :
    ∃ Q A τ, F12S.Rel m x (gN m x) Q A τ ∧
      ((gN m x, Q, τ.natAbs) ∈ ElevenT ∨ (m < 10^9 ∧ (gN m x, Q, τ.natAbs) ∈ ResidT)) := by
  by_cases h9 : m < 10^9
  swap
  · obtain ⟨Q,A,τ,hR,_,hT⟩ := I.c12_63i m x (by omega) hA hx1 hxm hg hL
    exact ⟨Q,A,τ,hR,Or.inl hT⟩
  obtain ⟨Q, A, τ, hRel, hgcd, hQ1, hQ64, hgdvd, hgle, hle300⟩ :=
    I.c12_67 m x hm hA hx1 hxm hg hL
  obtain ⟨u, rfl⟩ := hgdvd
  have hgpos : (0 : ℤ) < (gN m x : ℤ) := by exact_mod_cast (show 0 < gN m x by omega)
  have habs : |(gN m x : ℤ) * u| = (gN m x : ℤ) * |u| := by
    rw [abs_mul, abs_of_pos hgpos]
  rw [habs] at hgle hle300
  have hu1 : 1 ≤ |u| := by
    by_contra h
    rw [not_le] at h
    nlinarith [abs_nonneg u]
  have hu300 : |u| ≤ 300 := by
    by_contra h
    rw [not_le] at h
    nlinarith
  have hu0 : u ≠ 0 := by
    intro h
    rw [h, abs_zero] at hu1
    omega
  have hform : (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) := by
    rw [hRel]; ring
  have hgcd' : Int.gcd (Q : ℤ) A = 1 := by rw [Int.gcd_comm]; exact hgcd
  have hT := I.c12_68 m x Q A u hm hA hx1 hxm hg hL hform hgcd' hQ1 hQ64 hu1 hu300
  have hmem := I.c12_69 m x Q A u hm h9 hA hx1 hxm hg hL hform hgcd' hu0 hT
  have hnat : ((gN m x : ℤ) * u).natAbs = gN m x * u.natAbs := by
    rw [Int.natAbs_mul, Int.natAbs_natCast]
  refine ⟨Q,A,(gN m x : ℤ)*u,hRel,?_⟩
  rw [hnat]
  rcases List.mem_append.mp hmem with h|h
  · have hconv : ∀ t ∈ ElevenU, (t.1,t.2.1,t.1*t.2.2) ∈ ElevenT := by decide
    exact Or.inl (hconv _ h)
  · have hconv : ∀ t ∈ ResidU, (t.1,t.2.1,t.1*t.2.2) ∈ ResidT := by decide
    exact Or.inr ⟨h9,hconv _ h⟩

theorem long_digit {m n : ℕ} (hm : 16000000 < m) (hT : TwoRunNice (m + 1) n) :
    ∃ x, x ≤ m ∧ Long (m + 1) x := by
  obtain ⟨u, v, a, c, hu, hv, hac, ha0, ha, hc, hd, hN⟩ := hT
  obtain ⟨hL, hJ, hK⟩ := Next.c12_0_holds (m + 1) n u v a c (by omega) hu hv hac ha0 ha hc hd hN
  have hL' : u + v = (m + 1 + 5 - 1) / 5 := hL
  have hbar : bar (m + 1 - 1) = (m + 10 - 1) / 10 := by simp only [bar, cdiv, Nat.add_sub_cancel]
  have hb : bar (m + 1 - 1) ≤ u ∨ bar (m + 1 - 1) ≤ v := by rw [hbar]; omega
  rcases hb with h | h
  · refine ⟨a, by omega, Or.inr ?_⟩
    rcases hK with h7 | ⟨u', h1, h2, h3⟩
    · exact Or.inl (by omega)
    · exact Or.inr ⟨u', by omega, h2, h3⟩
  · obtain ⟨v', h1, h2, h3⟩ := hJ
    exact ⟨c, by omega, Or.inl ⟨v', by omega, h2, h3⟩⟩

/-- a long digit is neither 0 nor m (`endpoints`) -/
theorem long_digit_range {m x : ℕ} (hm : 16000000 < m) (hx : x ≤ m) (hL : Long (m + 1) x) :
    1 ≤ x ∧ x < m := by
  obtain ⟨h0, hmm⟩ := endpoints m hm
  refine ⟨?_, ?_⟩
  · rcases Nat.eq_zero_or_pos x with rfl | h
    · exact absurd hL h0
    · exact h
  · rcases lt_or_eq_of_le hx with h | rfl
    · exact h
    · exact absurd hL hmm

#print axioms unit_not_long
#print axioms from_table
#print axioms long_digit
end Lumen.Dyadic
