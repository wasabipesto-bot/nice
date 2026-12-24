import F12S.NonUnits

/-!
# F12S: the assembly (`DESIGN.md` §3)

`conj12_of_inputs_E (I : Inputs) (E : Endpoints) : Niceness.conj12`, by the case tree over bases:
- `b ≤ 16·10⁶`: Proposition V when `b ≡ 1 (mod 5)`, else C12.1 / C12.9 / C12.44 by range;
- `m = b − 1 ≥ 10⁹`: C12.63 (ii);
- `16·10⁶ ≤ m < 10⁹`: Proposition V when `m` is not admissible; the whole-base results C12.16 (with C12.15 E),
  C12.32, C12.34, C12.13, C12.37 on the families; otherwise C12.59, whose hypothesis on every digit `0 ≤ x ≤ m`
  comes from the endpoints, the units (C12.65 (c)) and the non-units (C12.67–C12.70).
-/

namespace F12S

open Niceness

/-- the bases `2 ≤ b ≤ 16·10⁶` -/
theorem small_bases (I : Inputs) {b n : ℕ} (hb : 2 ≤ b) (hb16 : b ≤ 16000000) (hT : TwoRunNice b n) :
    b = 10 ∧ n = 69 := by
  by_cases h5 : b % 5 = 1
  · exfalso
    obtain ⟨_, _, _, _, _, _, _, _, _, _, _, hn⟩ := hT
    exact I.propV b n hb (Or.inl (by omega)) hn
  by_cases h1 : b ≤ 100000
  · exact I.c12_1 b n hb h1 h5 hT
  by_cases h2 : b ≤ 1000000
  · exact absurd hT (I.c12_9 b (by omega) h2 h5 n)
  · exact absurd hT (I.c12_44 b (by omega) hb16 h5 n)

/-- the families 3P, 4P, 8P, 9P, 2^i above 16·10⁶ -/
theorem family_bases (I : Inputs) {m : ℕ} (hm : 16000000 < m) (hF : Family m) : NoTwoRun (m + 1) := by
  rcases hF with ⟨P, hP, rfl⟩ | ⟨P, hP, rfl⟩ | ⟨P, hP, rfl⟩ | ⟨P, hP, rfl⟩ | ⟨i, rfl⟩
  · exact I.c12_16 P hP (by omega) (hypH_of_E P (I.c12_15E P hP (by omega)))
  · exact I.c12_32 P hP (by omega)
  · exact I.c12_34 P hP (by omega)
  · exact I.c12_13 P hP (by omega)
  · exact I.c12_37 i (pow_range hm)

/-- the hypothesis of C12.59: every long digit `0 ≤ x ≤ m` is in the eleven classes -/
theorem long_in_classes (I : Inputs) (E : Endpoints) {m : ℕ} (hm : 16000000 < m) (h9 : m < 10 ^ 9)
    (hA : Adm m) (hF : ¬ Family m) {x : ℕ} (hx : x ≤ m) (hL : Long (m + 1) x) : InClasses m x := by
  rcases Nat.eq_zero_or_pos x with rfl | hx1
  · exact absurd hL (E m hm).1
  rcases lt_or_eq_of_le hx with hxm | rfl
  · by_cases hc : Nat.Coprime x m
    · exact absurd hL (unit_not_long I hm.le hx1 hxm hc)
    · exact nonunit_in_classes I hm h9 hA hF hx1 hxm hc hL
  · exact absurd hL (E _ hm).2

/-- the bases `b = m + 1` with `m ≥ 16·10⁶` -/
theorem large_bases (I : Inputs) (E : Endpoints) {m : ℕ} (hm : 16000000 ≤ m) : NoTwoRun (m + 1) := by
  intro n hT
  by_cases h9 : 10 ^ 9 ≤ m
  · exact I.c12_63 m h9 n hT
  have h9' : m < 10 ^ 9 := Nat.lt_of_not_le h9
  by_cases hA : Adm m
  swap
  · obtain ⟨_, _, _, _, _, _, _, _, _, _, _, hn⟩ := hT
    refine I.propV (m + 1) n (by omega) ?_ hn
    rw [Nat.add_sub_cancel]
    unfold Adm at hA
    omega
  have hm' : 16000000 < m := by
    unfold Adm at hA
    omega
  by_cases hF : Family m
  · exact family_bases I hm' hF n hT
  · have h12 : m < 9 * 10 ^ 12 := lt_trans h9' (by norm_num)
    exact I.c12_59 m hm' h12 hA (fun x hx hL => long_in_classes I E hm' h9' hA hF hx hL) n hT

/-- **Conjecture 12 from the 19 recorded results and the endpoint facts.** -/
theorem conj12_of_inputs_E (I : Inputs) (E : Endpoints) : Niceness.conj12 := by
  intro b n u v a c hb hu hv hac ha0 ha hc hd hnice
  have hT : TwoRunNice b n := ⟨u, v, a, c, hu, hv, hac, ha0, ha, hc, hd, hnice⟩
  by_cases hb16 : b ≤ 16000000
  · exact small_bases I hb hb16 hT
  · exfalso
    obtain ⟨m, rfl⟩ : ∃ m, b = m + 1 := ⟨b - 1, by omega⟩
    exact large_bases I E (by omega) n hT

end F12S
