import R12S1Seg
import R12S2Seg
import R12C7Pairs
import R12C6Five
import R12Local

/-!
# Round 12, leg L28: F4 `interior` (ND §6, the two interior tests)

From `R12Skel.lean`'s `interior_skel`: each interior segment (S2 for `Z₇`, S1 for `Z₁`) is a `Tested` object with
`d = 9` (`Z` an odd multiple of three, `9 | 27 | c₁`, at least `E − 6` positions since `min(u, v) ≥ E`); C7 gives
`qZ = mH + t` with `(q, |t|) ∈ Tab 9`, so `q ∈ {1, 3, 5, 7}`, `t = ±3, ±9`; with `512 | m`, `Z ≡ t/q (mod 512)`,
one of the fourteen residues of `interiors` (`f4_res`, sixteen cases, `q⁻¹ = 1, 171, 205, 439`).
`f4_interior` takes C7 as an explicit hypothesis (the frozen type of `pairs`); `interior` discharges it by builder
1's `c7_pairs` (`R12C7Pairs`) with this round's C6 `five` (`R12C6Five`). Helpers carry the prefix `f4_`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-- `qZ ≡ t (mod 512)` with `(q, |t|) ∈ Tab 9` puts `Z mod 512` in `interiors` -/
lemma f4_res {q : ℕ} {Z P t : ℤ} (hrel : (q : ℤ) * Z = 512 * P + t) (hmem : (q, t.natAbs) ∈ Tab 9) :
    Z % 512 ∈ Lumen.NineDyadic.interiors := by
  simp [Tab] at hmem
  have hb : ∀ s : ℕ, t.natAbs = s → t = s ∨ t = -(s : ℤ) := by
    intro s hs
    rcases Int.natAbs_eq t with h | h <;> rw [hs] at h
    · exact Or.inl h
    · exact Or.inr h
  rcases hmem with ⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨rfl, h⟩ | ⟨rfl, h⟩ <;>
    rcases hb _ h with ht | ht <;> push_cast at ht <;> subst ht <;> push_cast at hrel
  · rw [show Z % 512 = 3 by omega]; decide
  · rw [show Z % 512 = 509 by omega]; decide
  · rw [show Z % 512 = 9 by omega]; decide
  · rw [show Z % 512 = 503 by omega]; decide
  · rw [show Z % 512 = 1 by omega]; decide
  · rw [show Z % 512 = 511 by omega]; decide
  · rw [show Z % 512 = 3 by omega]; decide
  · rw [show Z % 512 = 509 by omega]; decide
  · rw [show Z % 512 = 103 by omega]; decide
  · rw [show Z % 512 = 409 by omega]; decide
  · rw [show Z % 512 = 309 by omega]; decide
  · rw [show Z % 512 = 203 by omega]; decide
  · rw [show Z % 512 = 293 by omega]; decide
  · rw [show Z % 512 = 219 by omega]; decide
  · rw [show Z % 512 = 367 by omega]; decide
  · rw [show Z % 512 = 145 by omega]; decide

/-- `middle a c = 3a²(3c − 2a)` is an odd multiple of three for odd `a`, `c` -/
lemma f4_middle {a c : ℕ} (ha : Odd a) (hc : Odd c) :
    Odd (Lumen.NineDyadic.middle (a : ℤ) (c : ℤ)) ∧ (3 : ℤ) ∣ Lumen.NineDyadic.middle (a : ℤ) (c : ℤ) := by
  unfold Lumen.NineDyadic.middle
  obtain ⟨a', rfl⟩ := ha
  obtain ⟨c', rfl⟩ := hc
  have ha' : Odd ((2 * a' + 1 : ℕ) : ℤ) := ⟨a', by push_cast; ring⟩
  have hc' : Odd ((2 * c' + 1 : ℕ) : ℤ) := ⟨c', by push_cast; ring⟩
  refine ⟨((show Odd (3 : ℤ) from ⟨1, by norm_num⟩).mul ha'.pow).mul
    (((show Odd (3 : ℤ) from ⟨1, by norm_num⟩).mul hc').sub_even (even_two_mul _)), ?_⟩
  exact ⟨((2 * a' + 1 : ℕ) : ℤ) ^ 2 * (3 * ((2 * c' + 1 : ℕ) : ℤ) - 2 * ((2 * a' + 1 : ℕ) : ℤ)), by ring⟩

/-- F4 against the frozen type of C7 `pairs` as an explicit hypothesis -/
theorem f4_interior
    (hpairs : ∀ {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A c₁ η : ℤ} {c₀ : ℝ} {lo hi : ℤ},
      Tested i m d X Z x ε A c₁ η c₀ lo hi → (d = 8 → c₁ = 0 ∧ η = 1 ∧ c₀ = (X : ℝ) / (m : ℝ) ^ 2) →
      ∃ (q : ℕ) (H t : ℤ), (q : ℤ) * Z = (m : ℤ) * H + t ∧ Int.gcd H q = 1 ∧ (q, t.natAbs) ∈ Tab d)
    {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 9 * 2 ^ i) (hCm : 3 * C < 9 * 2 ^ i)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n)
    (hEu : E39 (9 * 2 ^ i) ≤ u) (hEv : E39 (9 * 2 ^ i) ≤ v) :
    Lumen.NineDyadic.middle (A : ℤ) (C : ℤ) % 512 ∈ Lumen.NineDyadic.interiors ∧
      Lumen.NineDyadic.middle (C : ℤ) (A : ℤ) % 512 ∈ Lumen.NineDyadic.interiors := by
  have hA1 : 1 ≤ 3 * A := by
    obtain ⟨k, hk⟩ := hA
    omega
  have h512 : (512 : ℤ) ∣ ((9 * 2 ^ i : ℕ) : ℤ) := by
    obtain ⟨k, hk⟩ : ∃ k, i = k + 9 := ⟨i - 9, by omega⟩
    exact ⟨9 * 2 ^ k, by rw [hk]; push_cast; ring⟩
  -- one segment: `Seg` to `Tested` to C7, then the residue step
  have key : ∀ (Z c₁ : ℤ) (c₀ : ℝ) (lo hi : ℤ), Odd Z → (3 : ℤ) ∣ Z → (27 : ℤ) ∣ c₁ →
      lo + (E39 (9 * 2 ^ i) : ℤ) - 7 ≤ hi →
      Seg (9 * 2 ^ i) (3 * A) (E39 (9 * 2 ^ i)) 1 1 (Fq (9 * 2 ^ i) (9 * Z) c₁ (-1) c₀) lo hi →
      Z % 512 ∈ Lumen.NineDyadic.interiors := by
    intro Z c₁ c₀ lo hi hZo hZ3 hc hlen hS
    have hT : Tested i (9 * 2 ^ i) 9 (9 * Z) Z (3 * A) 1 1 c₁ (-1) c₀ lo hi :=
      ⟨hi58, rfl, Or.inr ⟨rfl, hZ3⟩, hZo, by norm_num, hA1, hAm, Or.inl rfl, Or.inr rfl,
        (by norm_num : ((9 : ℕ) : ℤ) ∣ 27).trans hc, hlen, hS⟩
    obtain ⟨q, H, t, hrel, hco, hmem⟩ := hpairs hT (fun h => absurd h (by decide))
    obtain ⟨M, hM⟩ := h512
    rw [hM] at hrel
    exact f4_res (P := M * H) (by rw [hrel]; ring) hmem
  obtain ⟨c₁, c₀, hc, hS1⟩ := seg_x1 hi58 hA hC hAC hAm hCm hd hN hEu hEv
  obtain ⟨c₇, c₀', hc7, hS7⟩ := seg_x7 hi58 hA hC hAC hAm hCm hd hN hEu hEv
  obtain ⟨h7o, h73⟩ := f4_middle hA hC
  obtain ⟨h1o, h13⟩ := f4_middle hC hA
  constructor
  · have hX : (27 * (A : ℤ) ^ 2 * (3 * (C : ℤ) - 2 * (A : ℤ))) = 9 * Lumen.NineDyadic.middle A C := by
      unfold Lumen.NineDyadic.middle; ring
    rw [hX] at hS7
    exact key _ c₇ c₀' _ _ h7o h73 hc7 (by omega) hS7
  · have hX : (27 * (C : ℤ) ^ 2 * (3 * (A : ℤ) - 2 * (C : ℤ))) = 9 * Lumen.NineDyadic.middle C A := by
      unfold Lumen.NineDyadic.middle; ring
    rw [hX] at hS1
    exact key _ c₁ c₀ _ _ h1o h13 hc (by omega) hS1

/-- F4 `interior` (ND §6, the two interior tests): `Z₇ = 3A²(3C − 2A)` and `Z₁ = 3C²(3A − 2C)` are in the list
`interiors` modulo 512 (`±t/q`, `t ∈ {3, 9}`, `q ∈ {1, 3, 5, 7}`); from S2, S1 and C7 with `d = 9` -/
theorem interior {i n u v A C : ℕ} (hi58 : 58 ≤ i) (hA : Odd A) (hC : Odd C) (hAC : A ≠ C)
    (hAm : 3 * A < 9 * 2 ^ i) (hCm : 3 * C < 9 * 2 ^ i)
    (hd : Nat.digits (9 * 2 ^ i + 1) n = List.replicate v (3 * C) ++ List.replicate u (3 * A))
    (hN : Niceness.Nice (9 * 2 ^ i + 1) n)
    (hEu : E39 (9 * 2 ^ i) ≤ u) (hEv : E39 (9 * 2 ^ i) ≤ v) :
    Lumen.NineDyadic.middle (A : ℤ) (C : ℤ) % 512 ∈ Lumen.NineDyadic.interiors ∧
      Lumen.NineDyadic.middle (C : ℤ) (A : ℤ) % 512 ∈ Lumen.NineDyadic.interiors :=
  f4_interior (fun hT h8 => c7_pairs (fun hT' => five hT') hT h8)
    hi58 hA hC hAC hAm hCm hd hN hEu hEv

end F12S.R12
