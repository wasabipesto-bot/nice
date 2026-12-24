import R11E4List
import R11E5Wall
import R8SFinal
import R11OddEnds

/-!
# Round 11, leg L20: E6 `top_ends8` (XII14 Corollary 8 (a), re-derived: design decision D-2)

Every digit `1 ≤ x < m`, `m = 8P`, has both ends `< Etop P = P + 1030`:
- odd `x`: both ends `< E8 P ≤ Etop P` (`odd_ends8`, leg L15b);
- even `x` with both ends `< E8 P`: monotonicity (`JGe_mono`, `KGe_mono` of `R8SFinal`);
- even `x = 2y` with an end `≥ E8 P`: E4 gives `Q·y³ = 8Ph + t`, `Q ∈ {2, 4, 6}`, `1 ≤ |t| ≤ 14`; so
  `Q·x³ = 8P·(8h) + 8t` and Lemma W (E5) with `d = 8`, `q = Q`, `τ = 8t`, `6|τ|qd² ≤ 258,048 ≤ m` bounds both ends
  by `P + 32Q + 6 ≤ P + 198 < Etop P`.
`odd_ends8` (leg L15b, builder 1) enters as the explicit hypothesis `l20_O` (its frozen type) in `l20_main`, and is
discharged by the imported `odd_ends8` (L15b DONE) in `top_ends8`.
Helpers carry the prefix `l20_`.
-/

namespace F12S.R11

open F12S F12S.R8.S

/-- the frozen type of `odd_ends8` (leg L15b, builder 1) -/
abbrev l20_O : Prop := ∀ {P : ℕ}, P.Prime → 2000000 ≤ P → OddEnds8 P

/-- E6 against the frozen type of `odd_ends8` -/
theorem l20_main (hO : l20_O) {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) : TopEnds8 P := by
  intro x hx1 hxm
  have hE : E8 P = (5994 * P + 10000 - 1) / 10000 := rfl
  have hEt : E8 P ≤ Etop P := by unfold Etop; omega
  rcases Nat.even_or_odd x with hev | hod
  · by_cases hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)
    · obtain ⟨Q, h, t, hrel, -, hlist⟩ := even_end_list hP hP2 hx1 hxm hev hend
      have hQt : (Q = 2 ∨ Q = 4 ∨ Q = 6) ∧ 1 ≤ |t| ∧ |t| ≤ 14 := by
        unfold EndList at hlist
        rcases hlist with ⟨-, ⟨hQ, ht⟩ | ⟨hQ, ht⟩ | ⟨hQ, ht⟩⟩ | ⟨-, hQ, ht⟩
        · refine ⟨Or.inl hQ, ?_, ?_⟩ <;> rcases ht with h' | h' | h' | h' <;> rw [h'] <;> norm_num
        · refine ⟨Or.inr (Or.inl hQ), ?_, ?_⟩ <;> rcases ht with h' | h' <;> rw [h'] <;> norm_num
        · refine ⟨Or.inr (Or.inr hQ), ?_, ?_⟩ <;> rcases ht with h' | h' | h' <;> rw [h'] <;> norm_num
        · refine ⟨hQ, ?_, ?_⟩ <;> rw [ht] <;> norm_num
      obtain ⟨hQ, ht1, ht14⟩ := hQt
      have hx2 : (x : ℤ) = 2 * ((x / 2 : ℕ) : ℤ) := by
        obtain ⟨r, hr⟩ := hev
        omega
      have hrelW : (Q : ℤ) * (x : ℤ) ^ 3 = ((8 * P : ℕ) : ℤ) * (8 * h) + 8 * t := by
        have h8 : ((8 * P : ℕ) : ℤ) = 8 * (P : ℤ) := by push_cast; ring
        rw [hx2, h8]
        linear_combination 8 * hrel
      have hτ : (8 : ℤ) * t ≠ 0 := by
        intro h0
        have : t = 0 := by omega
        rw [this] at ht1
        norm_num at ht1
      have hQ6 : (Q : ℤ) ≤ 6 := by rcases hQ with rfl | rfl | rfl <;> norm_num
      have hsize : 6 * |8 * t| * Q * ((8 : ℕ) : ℤ) ^ 2 ≤ ((8 * P : ℕ) : ℤ) := by
        rw [abs_mul]
        push_cast
        have h1 : |t| * (Q : ℤ) ≤ 14 * 6 := mul_le_mul ht14 hQ6 (by positivity) (by norm_num)
        have h2 : (2000000 : ℤ) ≤ P := by exact_mod_cast hP2
        have h3 : |(8 : ℤ)| = 8 := by norm_num
        rw [h3]
        nlinarith
      have hW := wallW (d := 8) (q := Q) (τ := 8 * t) (ζ := 8 * h) hP (by omega) (by norm_num) hx1 hxm
        (by rcases hQ with rfl | rfl | rfl <;> norm_num) hτ hrelW (by rcases hQ with rfl | rfl | rfl <;> norm_num)
        hsize
      have hlim : P + 4 * Q * 8 + 6 ≤ Etop P := by
        unfold Etop
        rcases hQ with rfl | rfl | rfl <;> omega
      exact ⟨fun hJ => hW.1 (JGe_mono hJ hlim), fun hK => hW.2 (KGe_mono hK hlim)⟩
    · push Not at hend
      exact ⟨fun hJ => hend.1 (JGe_mono hJ hEt), fun hK => hend.2 (KGe_mono hK hEt)⟩
  · have h := hO hP hP2 x hx1 hxm (Nat.not_even_iff_odd.mpr hod)
    exact ⟨fun hJ => h.1 (JGe_mono hJ hEt), fun hK => h.2 (KGe_mono hK hEt)⟩

/-- **E6** `top_ends8` (XII14 Corollary 8 (a), re-derived: odd digits by `odd_ends8`, even digits by E4 and Lemma W
with `q = Q ≤ 6`, `τ = 8t`): every digit `1 ≤ x ≤ m − 1` has both ends `≤ P + 1029` -/
theorem top_ends8 {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) : TopEnds8 P :=
  l20_main odd_ends8 hP hP2

end F12S.R11
