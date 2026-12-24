import R12Layer

/-!
# Round 12 design sketch, part 3: the ends of the two rows prime to three (`R12Ends`)

SKETCH FILE: every `sorry` is intended (`F12S/DESIGN-ROUND12.md` Part 3, groups K and V); `cube_end` is proved
here from V1–V3. The text is ND §4 (a match for the noncube ratios: a count over a power of two) and ND §5 (the
exact interval test for the rational cubes). Both are statements about one END of one digit `x` (the cube phase
`phase m x` and the square window of the same `x`), in the row `Row39 d x y`.

Hand-over chains (design §4.2):
* K: `count_setup` (ND §4.1: the data, the parity of the quadratic, and the match rule) hands a quadratic
  `U·C(j,2) + V·j + c` and the progression `u₀ + h·y²` to `count2` (ND §4.3, with the bound (8) from `quad2`)
  and `mass2` (with the separation from `sep_noncube`); `count_end` concludes.
* V: `cube_shape` (the shape `x = αm + e`), `arc_all` (the table of 1,296 certificates and its period six),
  `arc_hit` (a certificate forces a square–cube match), `cube_end`.
-/

namespace F12S.R12

open Real Finset F12S Lumen.Address F12S.R10

/-! ## Group K: the count of ND §4 -/

/-- K1 `count2` (ND §4.3, first paragraph; any modulus): with `|Σ_j (H₀ − |j|)₊ e(a₀·Zf j/P)| ≤ Bq` for every
`a₀ ≢ 0 (mod P)` and `s` prime to `P`, the weighted count of `Zf j ≡ u₀ + h·s (mod P)` differs from
`H₀²·Mm/P` by at most `Bq·S·R`, where `Mm = Σ_h B₁(h)·C₁(u₀ + h·s)` (the text's `M` is `Mm/(S²R)`) -/
theorem count2 {P H₀ S R : ℕ} (hP : 1 ≤ P) (hH : 1 ≤ H₀) (hS : 1 ≤ S) (hSP : S ≤ P) (hR : 1 ≤ R) (hRP : R ≤ P)
    {s : ℤ} (hs : IsCoprime s (P : ℤ)) (Zf : ℤ → ℤ) (u₀ z₀ h₀ : ℤ) {Bq : ℝ}
    (h8 : ∀ a₀ : ℤ, ¬ (P : ℤ) ∣ a₀ →
      ‖∑ j ∈ Finset.Ioo (-(H₀ : ℤ)) H₀, (tri H₀ 0 j : ℂ) * eX ((a₀ : ℝ) * (Zf j : ℝ) / P)‖ ≤ Bq) :
    let Mm : ℝ := ∑ h ∈ Finset.Ioo (h₀ - S) (h₀ + S), tri S h₀ h * triP P R z₀ (u₀ + h * s)
    let cnt : ℝ := ∑ j ∈ Finset.Ioo (-(H₀ : ℤ)) H₀, ∑ h ∈ Finset.Ioo (h₀ - S) (h₀ + S),
      if (Zf j - (u₀ + h * s)) % (P : ℤ) = 0 then tri H₀ 0 j * tri S h₀ h * triP P R z₀ (u₀ + h * s) else 0
    |cnt - (H₀ : ℝ) ^ 2 * Mm / P| ≤ Bq * S * R := by
  sorry

/-- K2 `quad2` (ND (8), §4.2): over `P = 2^k` with `1600·H₀ ≤ P`, for `Zf j = U·C(j,2) + V·j + c` with `U` odd,
or `V` odd and the 2-part of `U` equal to `2^e`, `2 ≤ e ≤ 10` (from G3) -/
theorem quad2 {k H₀ : ℕ} (hH : 1 ≤ H₀) (hHP : 1600 * H₀ ≤ 2 ^ k) {U V c : ℤ}
    (hUV : Odd U ∨ (Odd V ∧ ∃ e : ℕ, 2 ≤ e ∧ e ≤ 10 ∧ (2 : ℤ) ^ e ∣ U ∧ ¬ (2 : ℤ) ^ (e + 1) ∣ U)) :
    ∀ a₀ : ℤ, ¬ ((2 ^ k : ℕ) : ℤ) ∣ a₀ →
      ‖∑ j ∈ Finset.Ioo (-(H₀ : ℤ)) H₀,
          (tri H₀ 0 j : ℂ) * eX ((a₀ : ℝ) * ((U * (j * (j - 1) / 2) + V * j + c : ℤ) : ℝ) / ((2 ^ k : ℕ) : ℝ))‖ ≤
        (H₀ : ℝ) * √((2 ^ k : ℕ) : ℝ) := by
  sorry

/-- K3 `mass2` (ND §4.3, the bound `M > .05`): over `P = 2^k`, `S = ⌊.04P⌋`, `R = ⌊.06P⌋`, for odd `s` whose
multiples `v₁·s`, `1 ≤ |v₁| ≤ 200`, stay farther than `200` from the multiples of `P` -/
theorem mass2 {k : ℕ} (hk : 20 ≤ k) {s : ℤ} (hs : Odd s)
    (hsep : ∀ v₁ n : ℤ, v₁ ≠ 0 → |v₁| ≤ 200 → 200 < |v₁ * s - n * 2 ^ k|) (u₀ z₀ h₀ : ℤ) :
    (5 / 100 : ℝ) * (Scn (2 ^ k) : ℝ) ^ 2 * (Rcn (2 ^ k) : ℝ) ≤
      ∑ h ∈ Finset.Ioo (h₀ - Scn (2 ^ k)) (h₀ + Scn (2 ^ k)),
        tri (Scn (2 ^ k)) h₀ h * triP (2 ^ k) (Rcn (2 ^ k)) z₀ (u₀ + h * s) := by
  sorry

/-- K4 `sep_noncube` (ND §4.3, second paragraph): for a pair with `|t|/(ρ₀q)` not a rational cube, `v₁·y²` stays
farther than `200` from the multiples of `P` for `1 ≤ |v₁| ≤ 200` -/
theorem sep_noncube {i d y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hd : d = 1 ∨ d = 8 ∨ d = 9) (hy : Odd y)
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hmem : (q, t.natAbs) ∈ NonCube d) :
    ∀ v₁ n : ℤ, v₁ ≠ 0 → |v₁| ≤ 200 → 200 < |v₁ * (y : ℤ) ^ 2 - n * 2 ^ kcnt d i| := by
  sorry

/-- K5a `count_setup` (ND §4.1 with the parities of §4.2): for an end of the row `d` and a pair of `NonCube d`
there are the window of that end, a cube position `k₀`, a square address `p₀`, a quadratic `U·C(j,2) + V·j + c`
(`U` odd, or `V` odd and the 2-part of `U` between `4` and `1024`) and `u₀`, `z₀` such that every solution
`(j, h)`, `|j| < H₀`, `|h − (S + 1)| < S`, of `U·C(j,2) + V·j + c ≡ u₀ + h·y² (mod P)` whose coordinate
`u₀ + h·y²` lies within `R` of `z₀` modulo `P` gives a cube label equal to a square label, both inside the
window (the rounding rule (6), the choice of `k₀` and `C` with `|δ(0)| < .69`, the arc (7)) -/
theorem count_setup {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hx1 : 1 ≤ x)
    (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ NonCube d) :
    ∃ (ε A lo hi k₀ p₀ u₀ z₀ U V c : ℤ),
      Window (9 * 2 ^ i) x (E39 (9 * 2 ^ i)) ε A lo hi ∧
      (Odd U ∨ (Odd V ∧ ∃ e : ℕ, 2 ≤ e ∧ e ≤ 10 ∧ (2 : ℤ) ^ e ∣ U ∧ ¬ (2 : ℤ) ^ (e + 1) ∣ U)) ∧
      ∀ j h : ℤ, |j| < (H0c (2 ^ kcnt d i) : ℤ) → |h - ((Scn (2 ^ kcnt d i) : ℤ) + 1)| < (Scn (2 ^ kcnt d i) : ℤ) →
        (U * (j * (j - 1) / 2) + V * j + c - (u₀ + h * (y : ℤ) ^ 2)) % ((2 ^ kcnt d i : ℕ) : ℤ) = 0 →
        0 < triP (2 ^ kcnt d i) (Rcn (2 ^ kcnt d i)) z₀ (u₀ + h * (y : ℤ) ^ 2) →
        lo ≤ k₀ + (q : ℤ) * (lamc d : ℤ) * j ∧ k₀ + (q : ℤ) * (lamc d : ℤ) * j ≤ hi ∧
        A ≤ p₀ + (lstr d : ℤ) * h ∧ p₀ + (lstr d : ℤ) * h ≤ A + (E39 (9 * 2 ^ i) : ℤ) - 5 ∧
        digit (9 * 2 ^ i) (phase (9 * 2 ^ i) x (k₀ + (q : ℤ) * (lamc d : ℤ) * j) / ((9 * 2 ^ i : ℕ) : ℝ)) =
          square (9 * 2 ^ i) x ε (p₀ + (lstr d : ℤ) * h) := by
  sorry

/-- K5 `count_end` (ND §4, conclusion): an end of length `E` in the row `d` has no relation with `(q, |t|)` in
`NonCube d` (from K5a, K1 with `Bq = H₀√P` from K2, K3 with K4: the count is positive since
`(H₀/P)(S/P)·.05·√P > 1`, and a solution contradicts `Window.disjoint`) -/
theorem count_end {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hx1 : 1 ≤ x)
    (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ NonCube d) : False := by
  sorry

/-! ## Group V: the interval test of ND §5 -/

/-- V1 `cube_shape` (ND §5, first paragraph): `|t| = q` in a row prime to three gives `x = αm + e`,
`α = h|e|/(3q)`, in one of the 108 shapes -/
theorem cube_shape {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hd : d = 1 ∨ d = 8)
    (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ CubeTab d) :
    ∃ (h : ℕ) (e : ℤ), Shape39 q h e ∧
      3 * (q : ℤ) * (x : ℤ) = (h : ℤ) * |e| * ((9 * 2 ^ i : ℕ) : ℤ) + 3 * (q : ℤ) * e := by
  sorry

/-- V2 `arc_all` (ND §5, "Table"): every shape has a certificate on both sides, for every `i ≥ 58` (the 1,296
cases `58 ≤ i ≤ 63` by evaluation, and the period six of `ArcOK` in `i`) -/
theorem arc_all {i q h : ℕ} {e side : ℤ} (hi58 : 58 ≤ i) (hsh : Shape39 q h e) (hside : side = 1 ∨ side = -1) :
    ∃ (κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool), ArcOK (9 * 2 ^ i) q h e side κ16 k₀ a₀ c₀ mv := by
  sorry

/-- V3 `arc_hit` (ND §5, "Hitting the interval"): a certificate on a side excludes an end of length `E` of
`x = αm + e` on that side (a tested cube label equals a tested square label) -/
theorem arc_hit {i x q h : ℕ} {e side κ16 : ℤ} {k₀ : ℕ} {a₀ c₀ mv : Bool} (hi58 : 58 ≤ i)
    (hsh : Shape39 q h e)
    (hx : 3 * (q : ℤ) * (x : ℤ) = (h : ℤ) * |e| * ((9 * 2 ^ i : ℕ) : ℤ) + 3 * (q : ℤ) * e)
    (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i) (hok : ArcOK (9 * 2 ^ i) q h e side κ16 k₀ a₀ c₀ mv)
    (hend : (side = 1 ∧ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) ∨
      (side = -1 ∧ JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)))) : False := by
  sorry

/-- V4 `cube_end` (ND §5, conclusion): an end of length `E` in a row prime to three has no relation with
`(q, |t|)` in `CubeTab d`. Proved here from V1, V2, V3 -/
theorem cube_end {i d x y q : ℕ} {H t : ℤ} (hi58 : 58 ≤ i) (hrow : Row39 d x y) (hd : d = 1 ∨ d = 8)
    (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)))
    (hrel : (q : ℤ) * Zrow d y = ((9 * 2 ^ i : ℕ) : ℤ) * H + t) (hco : Int.gcd H q = 1)
    (hmem : (q, t.natAbs) ∈ CubeTab d) : False := by
  obtain ⟨h, e, hsh, hx⟩ := cube_shape hi58 hrow hd hx1 hxm hrel hco hmem
  rcases hend with hJ | hK
  · obtain ⟨κ16, k₀, a₀, c₀, mv, hok⟩ := arc_all (side := -1) hi58 hsh (Or.inr rfl)
    exact arc_hit hi58 hsh hx hx1 hxm hok (Or.inr ⟨rfl, hJ⟩)
  · obtain ⟨κ16, k₀, a₀, c₀, mv, hok⟩ := arc_all (side := 1) hi58 hsh (Or.inl rfl)
    exact arc_hit hi58 hsh hx hx1 hxm hok (Or.inl ⟨rfl, hK⟩)

end F12S.R12
