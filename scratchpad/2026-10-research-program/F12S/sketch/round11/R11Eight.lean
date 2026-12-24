import R11Layer

/-!
# Round 11 design sketch, part 3: the field `c12_34` (`R11Eight`)

SKETCH FILE: every `sorry` is intended (`F12S/DESIGN-ROUND11.md` Part 2, groups O, E, M, A, C, F). `odd_ends8` and
the final theorem `c12_34_R11` are PROVED here from the frozen statements. The text is
`contrib/lumen/eight-bridge/PROOF.md` (EB); `E8` in a docstring is `contrib/lumen/cofactor-eight/PROOF.md`.
-/

namespace F12S.R11

open Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness

/-! ## Odd digits (EB §1) -/

/-- O1 `odd_class8` (EB §1 to "either I or II"): an odd digit with an end `≥ E8 P` lies in case I or case II -/
theorem odd_class8 {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P) (hod : ¬ Even x)
    (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) :
    (∃ (q : ℕ) (A τ : ℤ), Odd q ∧ q ≤ 15 ∧ Odd A ∧ Int.gcd A q = 1 ∧ Odd τ ∧ |τ| ≤ 300 ∧
        (q : ℤ) * (x : ℤ) ^ 3 = 4 * P * A + τ) ∨
    (∃ A τ : ℤ, Odd τ ∧ |τ| ≤ 300 ∧ (x : ℤ) ^ 3 = 8 * P * A + τ) := by
  sorry

/-- O2 `odd_caseI8` (EB §§1.1, 1.2): case I is impossible -/
theorem odd_caseI8 {P x q : ℕ} {A τ : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P)
    (hod : ¬ Even x) (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) (hq : Odd q) (hq15 : q ≤ 15)
    (hA : Odd A) (hco : Int.gcd A q = 1) (hτ : Odd τ) (hτ1 : |τ| ≤ 300)
    (hrel : (q : ℤ) * (x : ℤ) ^ 3 = 4 * P * A + τ) : False := by
  sorry

/-- O3 `odd_caseII8` (EB §§1.1, 1.3, with E8 §4.3 for the digits `1`, `m − 1`): case II is impossible -/
theorem odd_caseII8 {P x : ℕ} {A τ : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P)
    (hod : ¬ Even x) (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) (hτ : Odd τ) (hτ1 : |τ| ≤ 300)
    (hrel : (x : ℤ) ^ 3 = 8 * P * A + τ) : False := by
  sorry

/-- `odd_ends8` (EB §1, "Both run digits are even"), proved from O1–O3 -/
theorem odd_ends8 {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) : OddEnds8 P := by
  intro x hx1 hxm hod
  by_contra hc
  have hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P) := by
    by_contra hn; exact hc (not_or.1 hn)
  rcases odd_class8 hP hP2 hx1 hxm hod hend with ⟨q, A, τ, hq, hq15, hA, hco, hτ, hτ1, hrel⟩ | ⟨A, τ, hτ, hτ1, hrel⟩
  · exact odd_caseI8 hP hP2 hx1 hxm hod hend hq hq15 hA hco hτ hτ1 hrel
  · exact odd_caseII8 hP hP2 hx1 hxm hod hend hτ hτ1 hrel

/-! ## The ends of an even digit (EB §2 to §2.2) -/

/-- E1 `end_ineq` (EB §2, "the median end inequality E8 §1 with r = 1 at jP", error `< .127`; E8 §1 "P ∤ x"): an
even digit `x = 2y` with an end `≥ E8 P` is not divisible by `P` and satisfies (7) for `Z = y³` -/
theorem end_ineq {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P) (hev : Even x)
    (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) :
    ¬ P ∣ x ∧ Ineq7 P (127 / 1000) (((x / 2 : ℕ) : ℤ) ^ 3) := by
  sorry

/-- E2 `rel_of_ineq` (EB §2 from (7) to the three bullets, and §2.2's exclusions of `|t| = 16` and `Q = 8`, which
use only (7) at `T = T8 P`): (7) with error `≤ .127` and `P ∤ Z` forces `Q·Z = 8Ph + t` with `Q ≤ 9`, `Q ≠ 8`,
`gcd(h, Q) = 1`, `0 < |t| ≤ 17`, `|t| ≠ 16` for even `Q`; and `Q ≤ 7` when the error is `≤ .095` -/
theorem rel_of_ineq {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) {Z : ℤ} (hZ : ¬ (P : ℤ) ∣ Z) {err : ℝ}
    (herr : err ≤ 127 / 1000) (h7 : Ineq7 P err Z) :
    ∃ (Q : ℕ) (h t : ℤ), 1 ≤ Q ∧ Q ≤ 9 ∧ Q ≠ 8 ∧ (err ≤ 95 / 1000 → Q ≤ 7) ∧ Int.gcd h Q = 1 ∧ t ≠ 0 ∧
      |t| ≤ 17 ∧ (Even Q → |t| ≠ 16) ∧ (Q : ℤ) * Z = 8 * P * h + t := by
  sorry

/-- E3 `end_Qodd` (EB §2.1, "End multipliers must be even"): an even digit with an end `≥ E8 P` has no relation
`Q·y³ = 8Ph + t` with `Q` odd, `Q ≤ 9`, `0 < |t| ≤ 17` -/
theorem end_Qodd {P x Q : ℕ} {h t : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P)
    (hev : Even x) (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) (hQo : Odd Q) (hQ9 : Q ≤ 9)
    (ht0 : t ≠ 0) (ht : |t| ≤ 17) (hrel : (Q : ℤ) * ((x / 2 : ℕ) : ℤ) ^ 3 = 8 * P * h + t) : False := by
  sorry

/-- E4 `even_end_list` (EB §2.2, the table): an even digit `x = 2y` with an end `≥ E8 P` has an end relation of
the list -/
theorem even_end_list {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx1 : 1 ≤ x) (hxm : x < 8 * P)
    (hev : Even x) (hend : JGe (8 * P + 1) x (E8 P) ∨ KGe (8 * P + 1) x (E8 P)) :
    ∃ (Q : ℕ) (h t : ℤ), EndRel P (x / 2) Q h t := by
  sorry

/-- E6 `top_ends8` (XII14 Corollary 8 (a), re-derived: odd digits by `odd_ends8`, even digits by E4 and Lemma W
with `q = Q ≤ 6`, `τ = 8t`): every digit `1 ≤ x ≤ m − 1` has both ends `≤ P + 1029` -/
theorem top_ends8 {P : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) : TopEnds8 P := by
  sorry

/-! ## The pair (EB §§2–5) -/

/-- F1 `pair_shape` (EB's first paragraph and the last line of §1; XII2 Lemma 5 for "not both ≡ 0 mod 4") -/
theorem pair_shape {P n u v a c : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hu : 1 ≤ u) (hv : 1 ≤ v) (hac : a ≠ c)
    (ha0 : a ≠ 0) (ha : a < 8 * P + 1) (hc : c < 8 * P + 1)
    (hd : Nat.digits (8 * P + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (8 * P + 1) n) :
    PairShape P u v a c := by
  sorry

/-- M3 `mid_ineq` (EB §2, "For Z = Z₇, Z₁ use XII8 Theorem 2 with G = 8, M = P, X = 8Z", error `< .095`; the
cube window of half-width `T8 P` inside either segment, the median square weights on the LONGER end) -/
theorem mid_ineq {P n u v a c : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hd : Nat.digits (8 * P + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (8 * P + 1) n)
    (hS : PairShape P u v a c) :
    (¬ (P : ℤ) ∣ Z7 a c → Ineq7 P (95 / 1000) (Z7 a c)) ∧
    (¬ (P : ℤ) ∣ Z1 a c → Ineq7 P (95 / 1000) (Z1 a c)) := by
  sorry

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
  sorry

/-- C4 `count_hit` (EB §§3–5, rows `(q, |v₀|) = (2, 6)` and `(2, 2)` with `s′ ≢ 1`): a cube window (either end,
length `Ec ≥ E8 P`) of a digit `2y` with `2y³ = 4Ph + v₀`, `h` odd, `v₀ = ±2, ±6`, and a square window (either
end, length `Es` with `Es + min(Ec, .8P) ≥ 1.6P`) of a digit `2·ys` with `ys⁶ ≡ (v₀/2)² (mod P)` (and `ys² ≢ 1`
when `v₀ = ±2`) share a digit value -/
theorem count_hit {P y ys Es Ec : ℕ} {h v₀ εs As lo hi : ℤ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hy : Odd y) (hy4 : y < 4 * P) (hys : Odd ys) (hys4 : ys < 4 * P)
    (hrel : 2 * (y : ℤ) ^ 3 = 4 * P * h + v₀) (hh : Odd h) (hv : v₀ = 2 ∨ v₀ = -2 ∨ v₀ = 6 ∨ v₀ = -6)
    (hs6 : (P : ℤ) ∣ (ys : ℤ) ^ 6 - (v₀ / 2) ^ 2)
    (hns : (v₀ = 2 ∨ v₀ = -2) → ¬ (P : ℤ) ∣ (ys : ℤ) ^ 2 - 1)
    (hEc : E8 P ≤ Ec) (hcw : (lo = 2 ∧ hi = (Ec : ℤ) - 5) ∨ (lo = -(Ec : ℤ) ∧ hi = -1))
    (hsw : (εs = 1 ∧ As = 1) ∨ (εs = -1 ∧ As = 3))
    (hlen : 8 * P ≤ 5 * Es + min (5 * Ec) (4 * P)) :
    ¬ CrossWin (8 * P) (2 * ys) Es εs As (phase (8 * P) (2 * y)) lo hi := by
  sorry

/-- C5 `special_digits` (EB §5 last paragraph with E8 §3.4): the digits `4P ± 2` (`y = 2P ± 1`) have both ends
below `E8 P` -/
theorem special_digits {P x : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P) (hx : x = 4 * P + 2 ∨ x = 4 * P - 2) :
    ¬ JGe (8 * P + 1) x (E8 P) ∧ ¬ KGe (8 * P + 1) x (E8 P) := by
  sorry

/-- F2 `pair_final` (EB §§2–5 assembled): no nice two-run word has the shape left by the reduction -/
theorem pair_final {P n u v a c : ℕ} (hP : P.Prime) (hP2 : 2000000 ≤ P)
    (hd : Nat.digits (8 * P + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (8 * P + 1) n)
    (hS : PairShape P u v a c) : False := by
  sorry

/-- F3: the field, proved here from F1 and F2 -/
theorem c12_34_R11 : Field34 := by
  intro P hP hP2 n htr
  obtain ⟨u, v, a, c, hu, hv, hac, ha0, ha, hc, hd, hN⟩ := htr
  exact pair_final hP hP2 hd hN (pair_shape hP hP2 hu hv hac ha0 ha hc hd hN)

end F12S.R11
