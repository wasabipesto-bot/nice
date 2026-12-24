import R11Defs

/-!
# Round 11, leg L22: A1 `pair_alg` (EB §2.3, with the parity argument of its last paragraph) (`R11A1Alg`)

Route (EB §2.3; design decisions D-1, D-3):
- the end rows (`l22_row`): `Q·i = 3t` with `i = 3t/Q` (the text's `3α`), `|i| ∈ {1, 3, 4, 5, 6, 7, 9, 12, 15, 21}`, and
  `|i| ∈ {4, 6, 12}` exactly for even `y`;
- modulo `P` (in `ZMod P`): `i ≡ 3A³`, `j ≡ 3C³`, `u = 3t₇ + 2di ≡ 9dA²C`, `v = 3t₁ + 2fj ≡ 9fAC²`; the contributor's
  `lift_pair` (`contrib/lumen/eight-bridge/Pair.lean`, ported here as `l22_lift_pair`) gives `u³ = 27d³i²j` over ℤ;
- `3d ∣ u`, so `k³ = i²j`, and over the ten values `|i| = |j|` (`l22_cube`, by `decide`); hence `k = j`, `A² ≡ C²`,
  and `C ≡ ±A (mod P)` with the sign of `j = ±i`;
- `|i| = |j|` puts `A`, `C` in the same parity class, and not both even is a hypothesis: both odd;
- equal multipliers `Q ∈ {2, 6}` are impossible (`l22_same`: `Q/2` odd, `h` odd; `σ = 1` gives `A ≡ C (mod 4P)`,
  `σ = −1` gives `C = 4P − A` and then `h_C` even). This covers `|i| ∈ {1, 5, 7, 15, 21}` and both `Q = 2` (D-1).
  What is left is `|i| ∈ {3, 9}`, `Q ∈ {2, 4}`, one `Q = 4`, slopes `1` or `3`.
Helpers carry the prefix `l22_`.
-/

namespace F12S.R11

open Finset F12S

/-- the contributor's `lift_zero` (`Pair.lean`), ported -/
theorem l22_lift_zero {x P : ℤ} (hp : 2000000 ≤ P) (hd : P ∣ x) (hb : |x| < 2000000) : x = 0 := by
  have h := hb.trans_le (hp.trans (le_abs_self P))
  rw [Int.abs_eq_natAbs, Int.abs_eq_natAbs] at h
  exact Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd (by exact_mod_cast h)

/-- the contributor's `lift_pair` (`Pair.lean`, EB §2.3), ported -/
theorem l22_lift_pair (P d f i j u v : ℤ) (hp : 2000000 ≤ P)
    (hd : 0 < d) (hf : 0 < f) (hd' : d ≤ 7) (hf' : f ≤ 7)
    (hi : |i| ≤ 21) (hj : |j| ≤ 21) (hu : |u| ≤ 345) (hv : |v| ≤ 345)
    (h₁ : P ∣ u*v-9*d*f*i*j) (h₂ : P ∣ u^2*f-3*i*v*d^2) :
    u*v = 9*d*f*i*j ∧ u^2*f = 3*i*v*d^2 ∧ u^3 = 27*d^3*i^2*j := by
  have l₁ : u*v = 9*d*f*i*j := by
    apply sub_eq_zero.mp
    apply l22_lift_zero hp h₁
    calc
      _ ≤ |u*v| + |9*d*f*i*j| := abs_sub _ _
      _ = |u| * |v| + 9*d*f * |i| * |j| := by
        simp only [abs_mul, abs_of_pos hd, abs_of_pos hf, abs_of_pos (by decide : (0:ℤ) < 9)]
      _ ≤ 345*345 + 9*7*7*21*21 := by gcongr
      _ < 2000000 := by decide
  have l₂ : u^2*f = 3*i*v*d^2 := by
    apply sub_eq_zero.mp
    apply l22_lift_zero hp h₂
    calc
      _ ≤ |u^2*f| + |3*i*v*d^2| := abs_sub _ _
      _ = |u|^2*f + 3 * |i| * |v| * d^2 := by
        simp only [abs_mul, abs_pow, abs_of_pos hd, abs_of_pos hf, abs_of_pos (by decide : (0:ℤ) < 3)]
      _ ≤ 345^2*7 + 3*21*345*7^2 := by gcongr
      _ < 2000000 := by decide
  refine ⟨l₁,l₂, mul_left_cancel₀ hf.ne' ?_⟩
  linear_combination u*l₂ + 3*i*d^2*l₁

/-- the end rows with `i = 3t/Q` -/
theorem l22_row {Q : ℕ} {t : ℤ} {y : ℕ} (hL : EndList Q t y) :
    ∃ i : ℤ, (Q : ℤ) * i = 3 * t ∧ -14 ≤ t ∧ t ≤ 14 ∧ t ≠ 0 ∧ -21 ≤ i ∧ i ≤ 21 ∧ 1 ≤ Q ∧ Q ≤ 6 ∧
      i.natAbs ∈ ([1, 3, 4, 5, 6, 7, 9, 12, 15, 21] : List ℕ) ∧ ((Odd y ∧ i % 2 = 1) ∨ (Even y ∧ i % 2 = 0)) ∧
      (Odd y → (((i = 1 ∨ i = -1) ∧ Q = 6) ∨ ((i = 5 ∨ i = -5) ∧ Q = 6) ∨ ((i = 7 ∨ i = -7) ∧ Q = 6) ∨
          ((i = 15 ∨ i = -15) ∧ Q = 2) ∨ ((i = 21 ∨ i = -21) ∧ Q = 2) ∨
          ((i = 3 ∨ i = -3) ∧ (Q = 2 ∨ Q = 4) ∧ (t = Q ∨ t = -Q)) ∨
          ((i = 9 ∨ i = -9) ∧ (Q = 2 ∨ Q = 4) ∧ (t = 3 * Q ∨ t = -(3 * Q))))) := by
  refine ⟨3 * t / Q, ?_⟩
  unfold EndList at hL
  rcases hL with ⟨hy, h⟩ | ⟨hy, hQ, ht⟩
  · rcases h with ⟨rfl, ht | ht | ht | ht⟩ | ⟨rfl, ht | ht⟩ | ⟨rfl, ht | ht | ht⟩ <;>
      rcases (abs_eq (by norm_num)).mp ht with rfl | rfl <;>
      exact ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide,
        Or.inl ⟨hy, by decide⟩, fun _ => by decide⟩
  · rcases hQ with rfl | rfl | rfl <;> rcases (abs_eq (by norm_num)).mp ht with rfl | rfl <;>
      exact ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide,
        Or.inr ⟨hy, by decide⟩, fun h => absurd hy (Nat.not_even_iff_odd.mpr h)⟩

/-- `c³ = a²b` over the ten values forces `a = b` (the valuations of the values range over at most two) -/
theorem l22_cubeN : ∀ a ∈ ([1, 3, 4, 5, 6, 7, 9, 12, 15, 21] : List ℕ), ∀ b ∈ ([1, 3, 4, 5, 6, 7, 9, 12, 15, 21] : List ℕ), ∀ c ∈ List.range 22,
    c ^ 3 = a ^ 2 * b → a = b := by
  decide +kernel

/-- the cube identity `k³ = i²j` over the values of the end rows forces `i = ±j` -/
theorem l22_cube {i j k : ℤ} (ha : i.natAbs ∈ ([1, 3, 4, 5, 6, 7, 9, 12, 15, 21] : List ℕ)) (hb : j.natAbs ∈ ([1, 3, 4, 5, 6, 7, 9, 12, 15, 21] : List ℕ))
    (h : k ^ 3 = i ^ 2 * j) : i = j ∨ i = -j := by
  have hN : k.natAbs ^ 3 = i.natAbs ^ 2 * j.natAbs := by
    have := congrArg Int.natAbs h
    rwa [Int.natAbs_pow, Int.natAbs_mul, Int.natAbs_pow] at this
  have hL21 : ∀ x ∈ ([1, 3, 4, 5, 6, 7, 9, 12, 15, 21] : List ℕ), x ≤ 21 := by decide
  have ha21 := hL21 _ ha
  have hb21 := hL21 _ hb
  have hc : k.natAbs ∈ List.range 22 := by
    rw [List.mem_range]
    by_contra hc
    push Not at hc
    have h1 : 22 ^ 3 ≤ k.natAbs ^ 3 := Nat.pow_le_pow_left hc 3
    have h2 : i.natAbs ^ 2 * j.natAbs ≤ 21 ^ 2 * 21 :=
      Nat.mul_le_mul (Nat.pow_le_pow_left ha21 2) hb21
    omega
  exact Int.natAbs_eq_natAbs_iff.mp (l22_cubeN _ ha _ hb _ hc hN)

/-- `(n : ZMod P) ≠ 0` for `0 < n < P` -/
theorem l22_ne {P n : ℕ} (h0 : 0 < n) (hn : n < P) : (n : ZMod P) ≠ 0 := by
  rw [Ne, ZMod.natCast_eq_zero_iff]
  intro h
  exact absurd (Nat.le_of_dvd h0 h) (by omega)

/-- an end relation modulo `P` -/
theorem l22_cast {P Q y : ℕ} {h t : ℤ} (e : (Q : ℤ) * (y : ℤ) ^ 3 = 8 * P * h + t) :
    ((t : ℤ) : ZMod P) = (Q : ZMod P) * (y : ZMod P) ^ 3 := by
  have := congrArg (Int.cast : ℤ → ZMod P) e
  push_cast at this
  rw [ZMod.natCast_self] at this
  linear_combination -this

/-- `P ∤ y` for an end relation with `0 < |t| ≤ 14` -/
theorem l22_y_ne {P Q y : ℕ} (hP : P.Prime) {h t : ℤ} (hP2 : 2000000 ≤ P)
    (e : (Q : ℤ) * (y : ℤ) ^ 3 = 8 * P * h + t) (ht1 : -14 ≤ t) (ht2 : t ≤ 14) (ht0 : t ≠ 0) :
    (y : ZMod P) ≠ 0 := by
  haveI : NeZero P := ⟨hP.ne_zero⟩
  intro h0
  have hc := l22_cast e
  rw [h0] at hc
  have h1 : ((t : ℤ) : ZMod P) = 0 := by rw [hc]; ring
  have hd := (ZMod.intCast_zmod_eq_zero_iff_dvd t P).mp h1
  have hPZ : (2000000 : ℤ) ≤ P := by exact_mod_cast hP2
  exact ht0 (Int.eq_zero_of_abs_lt_dvd hd (by rw [abs_lt]; constructor <;> omega))

/-- a middle relation modulo `P`, with `d = 1`, `t = 0` when `P ∣ Z` -/
theorem l22_mid {P : ℕ} {Z : ℤ} (hP : P.Prime) (hM : MidRel P Z) :
    ∃ (d : ℕ) (t : ℤ), 1 ≤ d ∧ d ≤ 7 ∧ -17 ≤ t ∧ t ≤ 17 ∧ ((t : ℤ) : ZMod P) = (d : ZMod P) * (Z : ZMod P) := by
  haveI : NeZero P := ⟨hP.ne_zero⟩
  rcases hM with hPZ | ⟨Q, h, t, hQ1, hQ7, -, ht, he⟩
  · refine ⟨1, 0, le_rfl, by norm_num, by norm_num, by norm_num, ?_⟩
    rw [(ZMod.intCast_zmod_eq_zero_iff_dvd Z P).mpr hPZ]
    simp
  · refine ⟨Q, t, hQ1, hQ7, by linarith [neg_abs_le t], by linarith [le_abs_self t], ?_⟩
    have := congrArg (Int.cast : ℤ → ZMod P) he
    push_cast at this
    rw [ZMod.natCast_self] at this
    linear_combination -this

/-- `gcd(h, Q) = 1` with `Q` even makes `h` odd -/
theorem l22_hodd {h : ℤ} {Q : ℕ} (hg : Int.gcd h Q = 1) (h2 : 2 ∣ Q) : Odd h := by
  by_contra hne
  rw [Int.not_odd_iff_even] at hne
  have h1 : (2 : ℤ) ∣ h := even_iff_two_dvd.mp hne
  have h2' : (2 : ℤ) ∣ (Q : ℤ) := by exact_mod_cast h2
  have := Int.dvd_coe_gcd h1 h2'
  rw [hg] at this
  norm_num at this

/-- equal end multipliers `Q ∈ {2, 6}` are impossible (EB §2.3, last paragraph, for both `Q = 6` and both `Q = 2`;
design decision D-1) -/
theorem l22_same {P A C Q : ℕ} {hA hC tA tC : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hq : Q = 2 ∨ Q = 6)
    (eA : (Q : ℤ) * (A : ℤ) ^ 3 = 8 * P * hA + tA) (eC : (Q : ℤ) * (C : ℤ) ^ 3 = 8 * P * hC + tC)
    (hAo : Odd A) (hCo : Odd C) (hhA : Odd hA) (hhC : Odd hC) (hA1 : 1 ≤ A) (hA4 : A < 4 * P) (hC1 : 1 ≤ C)
    (hC4 : C < 4 * P) (hAC : A ≠ C)
    (hσ : (tC = tA ∧ (P : ℤ) ∣ (C : ℤ) - A) ∨ (tC = -tA ∧ (P : ℤ) ∣ (C : ℤ) + A)) : False := by
  have hPo : P % 2 = 1 := Nat.odd_iff.mp (hP.odd_of_ne_two (by omega))
  have hPZ : (2000000 : ℤ) ≤ P := by exact_mod_cast hP2
  obtain ⟨a, rfl⟩ := hAo
  obtain ⟨c, rfl⟩ := hCo
  obtain ⟨x, rfl⟩ := hhA
  obtain ⟨y, rfl⟩ := hhC
  have hAZ : (1 : ℤ) ≤ ((2 * a + 1 : ℕ) : ℤ) ∧ ((2 * a + 1 : ℕ) : ℤ) < 4 * P := ⟨by omega, by omega⟩
  have hCZ : (1 : ℤ) ≤ ((2 * c + 1 : ℕ) : ℤ) ∧ ((2 * c + 1 : ℕ) : ℤ) < 4 * P := ⟨by omega, by omega⟩
  push_cast at eA eC hAZ hCZ
  rcases hσ with ⟨rfl, ⟨s, hs⟩⟩ | ⟨rfl, ⟨s, hs⟩⟩
  · push_cast at hs
    obtain ⟨K, hK⟩ : ∃ K : ℤ, K = (2 * (a : ℤ) ^ 3 + 3 * (a : ℤ) ^ 2 + a) - (2 * (c : ℤ) ^ 3 + 3 * (c : ℤ) ^ 2 + c) :=
      ⟨_, rfl⟩
    obtain ⟨M, hM⟩ : ∃ M : ℤ, M = (P : ℤ) * ((2 * x + 1) - (2 * y + 1)) := ⟨_, rfl⟩
    have E : (Q : ℤ) * ((2 * (a : ℤ) + 1) - (2 * (c : ℤ) + 1)) + 4 * Q * K - 8 * M = 0 := by
      rw [hK, hM]; linear_combination eA - eC
    have hs1 : -4 < s := by
      by_contra h; push Not at h
      nlinarith
    have hs2 : s < 4 := by
      by_contra h; push Not at h
      nlinarith
    rcases hq with rfl | rfl <;> interval_cases s <;> omega
  · push_cast at hs
    obtain ⟨K, hK⟩ : ∃ K : ℤ, K = (2 * (a : ℤ) ^ 3 + 3 * (a : ℤ) ^ 2 + a) + (2 * (c : ℤ) ^ 3 + 3 * (c : ℤ) ^ 2 + c) :=
      ⟨_, rfl⟩
    obtain ⟨M, hM⟩ : ∃ M : ℤ, M = (P : ℤ) * ((2 * x + 1) + (2 * y + 1)) := ⟨_, rfl⟩
    have E : (Q : ℤ) * ((2 * (a : ℤ) + 1) + (2 * (c : ℤ) + 1)) + 4 * Q * K - 8 * M = 0 := by
      rw [hK, hM]; linear_combination eA + eC
    have hs1 : 0 < s := by
      by_contra h; push Not at h
      nlinarith
    have hs2 : s < 8 := by
      by_contra h; push Not at h
      nlinarith
    have h4 : s = 4 := by
      rcases hq with rfl | rfl <;> interval_cases s <;> omega
    subst h4
    have hCval : (2 * (c : ℤ) + 1) = 4 * P - (2 * (a : ℤ) + 1) := by linarith
    have G : (4 * (P : ℤ)) * ((Q : ℤ) * (16 * (P : ℤ) ^ 2 - 12 * P * (2 * (a : ℤ) + 1) + 3 * (2 * (a : ℤ) + 1) ^ 2) -
        2 * ((2 * x + 1) + (2 * y + 1))) = 0 := by
      linear_combination eA + eC - (Q : ℤ) * ((2 * (c : ℤ) + 1) ^ 2 + (2 * (c : ℤ) + 1) * (4 * P - (2 * (a : ℤ) + 1)) +
        (4 * P - (2 * (a : ℤ) + 1)) ^ 2) * hCval
    have G' := (mul_eq_zero.mp G).resolve_left (by positivity)
    obtain ⟨V, hV⟩ : ∃ V : ℤ, V = 8 * (P : ℤ) ^ 2 - 6 * P * (2 * (a : ℤ) + 1) + 6 * (a : ℤ) ^ 2 + 6 * a := ⟨_, rfl⟩
    have hfin : (Q : ℤ) * (2 * V + 3) = 2 * ((2 * x + 1) + (2 * y + 1)) := by
      rw [hV]; linear_combination G'
    rcases hq with rfl | rfl <;> omega

/-- the odd rows with `i = ±j`: equal multipliers in `{2, 6}`, or the conclusion of A1 for `|i| ∈ {3, 9}` -/
theorem l22_key {QA QC : ℕ} {i j tA tC : ℤ}
    (hiO : ((i = 1 ∨ i = -1) ∧ QA = 6) ∨ ((i = 5 ∨ i = -5) ∧ QA = 6) ∨ ((i = 7 ∨ i = -7) ∧ QA = 6) ∨
          ((i = 15 ∨ i = -15) ∧ QA = 2) ∨ ((i = 21 ∨ i = -21) ∧ QA = 2) ∨
          ((i = 3 ∨ i = -3) ∧ (QA = 2 ∨ QA = 4) ∧ (tA = QA ∨ tA = -QA)) ∨
          ((i = 9 ∨ i = -9) ∧ (QA = 2 ∨ QA = 4) ∧ (tA = 3 * QA ∨ tA = -(3 * QA))))
    (hjO : ((j = 1 ∨ j = -1) ∧ QC = 6) ∨ ((j = 5 ∨ j = -5) ∧ QC = 6) ∨ ((j = 7 ∨ j = -7) ∧ QC = 6) ∨
          ((j = 15 ∨ j = -15) ∧ QC = 2) ∨ ((j = 21 ∨ j = -21) ∧ QC = 2) ∨
          ((j = 3 ∨ j = -3) ∧ (QC = 2 ∨ QC = 4) ∧ (tC = QC ∨ tC = -QC)) ∨
          ((j = 9 ∨ j = -9) ∧ (QC = 2 ∨ QC = 4) ∧ (tC = 3 * QC ∨ tC = -(3 * QC))))
    (hij : i = j ∨ i = -j) :
    (QA = QC ∧ (QA = 2 ∨ QA = 6)) ∨
      ((QA = 4 ∨ QC = 4) ∧ (QA = 2 ∨ QA = 4) ∧ (QC = 2 ∨ QC = 4) ∧
        (((tA = QA ∨ tA = -(QA : ℤ)) ∧ (tC = QC ∨ tC = -(QC : ℤ))) ∨
          ((tA = 3 * QA ∨ tA = -(3 * (QA : ℤ))) ∧ (tC = 3 * QC ∨ tC = -(3 * (QC : ℤ)))))) := by
  rcases hiO with ⟨hi, rfl⟩ | ⟨hi, rfl⟩ | ⟨hi, rfl⟩ | ⟨hi, rfl⟩ | ⟨hi, rfl⟩ | ⟨hi, hQ, ht⟩ | ⟨hi, hQ, ht⟩ <;>
  rcases hjO with ⟨hj, rfl⟩ | ⟨hj, rfl⟩ | ⟨hj, rfl⟩ | ⟨hj, rfl⟩ | ⟨hj, rfl⟩ | ⟨hj, hQ', ht'⟩ | ⟨hj, hQ', ht'⟩ <;>
  (try rcases hQ with rfl | rfl) <;> (try rcases hQ' with rfl | rfl) <;>
  (try rcases ht with rfl | rfl) <;> (try rcases ht' with rfl | rfl) <;>
  rcases hi with rfl | rfl <;> rcases hj with rfl | rfl <;> first | decide | omega

set_option maxHeartbeats 1000000 in
/-- A1 `pair_alg` (EB §2.3 with the parity argument of its last paragraph applied to both `Q = 6` and both
`Q = 2`: design decisions D-1, D-3): the two end relations and the two middle relations of digits `2A ≠ 2C`, not
both `≡ 0 (mod 4)`, leave: `A`, `C` odd, both `Q ∈ {2, 4}` and one `Q = 4`, both slopes `|t|/Q` equal to `1` or
both equal to `3`, and `C ≡ ±A (mod P)` -/
theorem pair_alg {P A C QA QC : ℕ} {hA tA hC tC : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hA1 : 1 ≤ A) (hA4 : A < 4 * P) (hC1 : 1 ≤ C) (hC4 : C < 4 * P) (hAC : A ≠ C)
    (hpar : ¬ (Even A ∧ Even C)) (hEA : EndRel P A QA hA tA) (hEC : EndRel P C QC hC tC)
    (hM7 : MidRel P (3 * (A : ℤ) ^ 2 * (C : ℤ) - 2 * (A : ℤ) ^ 3))
    (hM1 : MidRel P (3 * (A : ℤ) * (C : ℤ) ^ 2 - 2 * (C : ℤ) ^ 3)) :
    Odd A ∧ Odd C ∧ (QA = 4 ∨ QC = 4) ∧ (QA = 2 ∨ QA = 4) ∧ (QC = 2 ∨ QC = 4) ∧
      ((|tA| = QA ∧ |tC| = QC) ∨ (|tA| = 3 * QA ∧ |tC| = 3 * QC)) ∧
      ((P : ℤ) ∣ (C : ℤ) - A ∨ (P : ℤ) ∣ (C : ℤ) + A) := by
  haveI : Fact P.Prime := ⟨hP⟩
  haveI : NeZero P := ⟨hP.ne_zero⟩
  have hPZ : (2000000 : ℤ) ≤ P := by exact_mod_cast hP2
  obtain ⟨eA, gA, lA⟩ := hEA
  obtain ⟨eC, gC, lC⟩ := hEC
  obtain ⟨i, hiQ, htA1, htA2, htA0, hi1, hi2, hQA1, hQA6, hiS, hpA, hiOimp⟩ := l22_row lA
  obtain ⟨j, hjQ, htC1, htC2, htC0, hj1, hj2, hQC1, hQC6, hjS, hpC, hjOimp⟩ := l22_row lC
  have hi21 : -21 ≤ i ∧ i ≤ 21 := ⟨hi1, hi2⟩
  have hj21 : -21 ≤ j ∧ j ≤ 21 := ⟨hj1, hj2⟩
  -- modulo `P`
  have castA := l22_cast eA
  have castC := l22_cast eC
  have hQA0 : (QA : ZMod P) ≠ 0 := l22_ne (by omega) (by omega)
  have hQC0 : (QC : ZMod P) ≠ 0 := l22_ne (by omega) (by omega)
  have hA0 : (A : ZMod P) ≠ 0 := l22_y_ne hP hP2 eA htA1 htA2 htA0
  have hC0 : (C : ZMod P) ≠ 0 := l22_y_ne hP hP2 eC htC1 htC2 htC0
  have h3 : (3 : ZMod P) ≠ 0 := by
    have := l22_ne (P := P) (n := 3) (by norm_num) (by omega); simpa using this
  have h9 : (9 : ZMod P) ≠ 0 := by
    have := l22_ne (P := P) (n := 9) (by norm_num) (by omega); simpa using this
  have hiZ : ((i : ℤ) : ZMod P) = 3 * (A : ZMod P) ^ 3 := by
    have h1 := congrArg (Int.cast : ℤ → ZMod P) hiQ
    push_cast at h1
    rw [castA] at h1
    apply mul_left_cancel₀ hQA0
    linear_combination h1
  have hjZ : ((j : ℤ) : ZMod P) = 3 * (C : ZMod P) ^ 3 := by
    have h1 := congrArg (Int.cast : ℤ → ZMod P) hjQ
    push_cast at h1
    rw [castC] at h1
    apply mul_left_cancel₀ hQC0
    linear_combination h1
  obtain ⟨d, t7, hd1, hd7, ht71, ht72, ht7Z⟩ := l22_mid hP hM7
  obtain ⟨f, t1, hf1, hf7, ht11, ht12, ht1Z⟩ := l22_mid hP hM1
  push_cast at ht7Z ht1Z
  obtain ⟨u, hu⟩ : ∃ u : ℤ, u = 3 * t7 + 2 * d * i := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v : ℤ, v = 3 * t1 + 2 * f * j := ⟨_, rfl⟩
  have huZ : ((u : ℤ) : ZMod P) = 9 * (d : ZMod P) * (A : ZMod P) ^ 2 * (C : ZMod P) := by
    rw [hu]; push_cast; rw [ht7Z, hiZ]; ring
  have hvZ : ((v : ℤ) : ZMod P) = 9 * (f : ZMod P) * (A : ZMod P) * (C : ZMod P) ^ 2 := by
    rw [hv]; push_cast; rw [ht1Z, hjZ]; ring
  have h₁ : (P : ℤ) ∣ u * v - 9 * d * f * i * j := by
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]; push_cast; rw [huZ, hvZ, hiZ, hjZ]; ring
  have h₂ : (P : ℤ) ∣ u ^ 2 * f - 3 * i * v * d ^ 2 := by
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]; push_cast; rw [huZ, hvZ, hiZ]; ring
  -- the lift
  have hdZ : (1 : ℤ) ≤ d ∧ (d : ℤ) ≤ 7 := ⟨by exact_mod_cast hd1, by exact_mod_cast hd7⟩
  have hfZ : (1 : ℤ) ≤ f ∧ (f : ℤ) ≤ 7 := ⟨by exact_mod_cast hf1, by exact_mod_cast hf7⟩
  have hdi : -147 ≤ (d : ℤ) * i ∧ (d : ℤ) * i ≤ 147 := by
    have p1 : 0 ≤ (d : ℤ) * (21 - i) := mul_nonneg (by linarith only [hdZ.1]) (by linarith only [hi21.2])
    have p2 : 0 ≤ (d : ℤ) * (21 + i) := mul_nonneg (by linarith only [hdZ.1]) (by linarith only [hi21.1])
    constructor
    · linarith only [p2, hdZ.2]
    · linarith only [p1, hdZ.2]
  have hfj : -147 ≤ (f : ℤ) * j ∧ (f : ℤ) * j ≤ 147 := by
    have p1 : 0 ≤ (f : ℤ) * (21 - j) := mul_nonneg (by linarith only [hfZ.1]) (by linarith only [hj21.2])
    have p2 : 0 ≤ (f : ℤ) * (21 + j) := mul_nonneg (by linarith only [hfZ.1]) (by linarith only [hj21.1])
    constructor
    · linarith only [p2, hfZ.2]
    · linarith only [p1, hfZ.2]
  have hu345 : |u| ≤ 345 := by
    rw [hu, abs_le]; constructor <;> linarith only [hdi.1, hdi.2, ht71, ht72]
  have hv345 : |v| ≤ 345 := by
    rw [hv, abs_le]; constructor <;> linarith only [hfj.1, hfj.2, ht11, ht12]
  obtain ⟨-, -, l3⟩ := l22_lift_pair (P : ℤ) d f i j u v hPZ (by omega) (by omega) hdZ.2 hfZ.2
    (by rw [abs_le]; constructor <;> omega) (by rw [abs_le]; constructor <;> omega) hu345 hv345 h₁ h₂
  have hdvd : 3 * (d : ℤ) ∣ u :=
    (Int.pow_dvd_pow_iff (by norm_num : (3 : ℕ) ≠ 0)).mp ⟨i ^ 2 * j, by rw [l3]; ring⟩
  obtain ⟨k, hk⟩ := hdvd
  have hk3 : k ^ 3 = i ^ 2 * j := by
    have h27 : (27 * (d : ℤ) ^ 3) * k ^ 3 = (27 * (d : ℤ) ^ 3) * (i ^ 2 * j) := by
      rw [hk] at l3; linear_combination l3
    exact mul_left_cancel₀ (by positivity) h27
  have hij := l22_cube hiS hjS hk3
  have hkj : k = j := by
    have : k ^ 3 = j ^ 3 := by
      rw [hk3]; rcases hij with h | h <;> rw [h] <;> ring
    exact (Odd.strictMono_pow (by decide : Odd 3)).injective this
  have huj : ((u : ℤ) : ZMod P) = 3 * (d : ZMod P) * ((j : ℤ) : ZMod P) := by
    rw [hk, hkj]; push_cast; ring
  have hdZ0 : (d : ZMod P) ≠ 0 := l22_ne (by omega) (by omega)
  have hAC2 : (A : ZMod P) ^ 2 = (C : ZMod P) ^ 2 := by
    have e : (9 * (d : ZMod P) * (C : ZMod P)) * ((A : ZMod P) ^ 2 - (C : ZMod P) ^ 2) = 0 := by
      linear_combination huj - huZ + 3 * (d : ZMod P) * hjZ
    have := (mul_eq_zero.mp e).resolve_left (mul_ne_zero (mul_ne_zero h9 hdZ0) hC0)
    linear_combination this
  have hdivA : i = j → (P : ℤ) ∣ (C : ℤ) - A := by
    intro h
    have hijZ : ((i : ℤ) : ZMod P) = ((j : ℤ) : ZMod P) := by rw [h]
    have e : (3 * (A : ZMod P) ^ 2) * ((C : ZMod P) - A) = 0 := by
      linear_combination 3 * (C : ZMod P) * hAC2 - hjZ + hiZ - hijZ
    have := (mul_eq_zero.mp e).resolve_left (mul_ne_zero h3 (pow_ne_zero 2 hA0))
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]; push_cast; exact this
  have hdivB : i = -j → (P : ℤ) ∣ (C : ℤ) + A := by
    intro h
    have hijZ : ((i : ℤ) : ZMod P) = -((j : ℤ) : ZMod P) := by rw [h]; push_cast; ring
    have e : (3 * (A : ZMod P) ^ 2) * ((C : ZMod P) + A) = 0 := by
      linear_combination 3 * (C : ZMod P) * hAC2 - hiZ - hjZ + hijZ
    have := (mul_eq_zero.mp e).resolve_left (mul_ne_zero h3 (pow_ne_zero 2 hA0))
    rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]; push_cast; exact this
  have hdiv : (P : ℤ) ∣ (C : ℤ) - A ∨ (P : ℤ) ∣ (C : ℤ) + A := by
    rcases hij with h | h
    · exact Or.inl (hdivA h)
    · exact Or.inr (hdivB h)
  -- parity: `|i| = |j|` and `i ≡ y (mod 2)` on every row
  have hAo : Odd A ∧ Odd C := by
    rcases hpA with ⟨hAo, hio⟩ | ⟨hAe, hie⟩ <;> rcases hpC with ⟨hCo, hjo⟩ | ⟨hCe, hje⟩
    · exact ⟨hAo, hCo⟩
    · exfalso; rcases hij with h | h <;> omega
    · exfalso; rcases hij with h | h <;> omega
    · exact absurd ⟨hAe, hCe⟩ hpar
  obtain ⟨hAo, hCo⟩ := hAo
  have hiO := hiOimp hAo
  have hjO := hjOimp hCo
  clear hiOimp hjOimp hpA hpC
  have key := l22_key hiO hjO hij
  clear hiO hjO
  refine ⟨hAo, hCo, ?_⟩
  rcases key with ⟨hQQ, hq⟩ | hgoal
  · exfalso
    subst hQQ
    have hhA : Odd hA := l22_hodd gA (by omega)
    have hhC : Odd hC := l22_hodd gC (by omega)
    have hσ : (tC = tA ∧ (P : ℤ) ∣ (C : ℤ) - A) ∨ (tC = -tA ∧ (P : ℤ) ∣ (C : ℤ) + A) := by
      rcases hij with h | h
      · refine Or.inl ⟨?_, hdivA h⟩
        rw [h] at hiQ
        linarith
      · refine Or.inr ⟨?_, hdivB h⟩
        rw [h] at hiQ
        linarith
    exact l22_same hP hP2 hq eA eC hAo hCo hhA hhC hA1 hA4 hC1 hC4 hAC hσ
  · have k1 : |tA| = (QA : ℤ) ↔ (tA = QA ∨ tA = -(QA : ℤ)) := abs_eq (by positivity)
    have k2 : |tC| = (QC : ℤ) ↔ (tC = QC ∨ tC = -(QC : ℤ)) := abs_eq (by positivity)
    have k3 : |tA| = 3 * (QA : ℤ) ↔ (tA = 3 * QA ∨ tA = -(3 * (QA : ℤ))) := abs_eq (by positivity)
    have k4 : |tC| = 3 * (QC : ℤ) ↔ (tC = 3 * QC ∨ tC = -(3 * (QC : ℤ))) := abs_eq (by positivity)
    rw [k1, k2, k3, k4]
    obtain ⟨g1, g2, g3, g4⟩ := hgoal
    exact ⟨g1, g2, g3, g4, hdiv⟩

end F12S.R11
