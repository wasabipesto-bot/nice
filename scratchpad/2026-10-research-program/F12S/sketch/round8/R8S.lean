import R8SDefs

/-!
# Round 8 design sketch, track S, part 2: the field `c12_55s` from a seven-row ledger (`R8S`)

SKETCH FILE: every `sorry` is intended (`F12S/DESIGN-ROUND8.md` Part 2). The written proof is divisor-ranks
`PROOF.md` §5.3 with heavy-seven `PROOF.md` §§1–5 and divisor-ranks §1 (1); `m = 7·2^i`, `i ≥ 41`, so
`m ≥ 1.539·10¹³ ≥ M = 9·10¹²`.

Hand-over chain (design §2.4): a nice two-run word with a run of length `≥ m/10` whose digit has `g = 7`
→ (W1 `cross_runs`) all its windows and the other run's cube labels are mutually distinct
→ (S5 `stage_extract`, row tag 0) the digit satisfies `QX = 7mA + τ`, `Q ≤ 80`, `0 < |τ| ≤ 2800`, `49 ∣ τ`
→ (S6 `stage_pass2`, rows 1–4) `7m ∣ X ∓ 49`, and no end reaches `⌈.115m⌉`, so the other run is longer than `.085m`
→ (S7 `stage_cross`, row 5) the other digit also has `g = 7`
→ (S8 `stage_pair`, row 6, W2 `middle_runs`) contradiction. Each stage names its row by tag; `Ledger55.complete`
hands that row with the table's exact parameters. Empty instance: `rows = []` makes `complete` false.

Degenerate values examined before freezing (design §2.3): `ε ∉ {±1}` excluded (`hε`); `T = 0`, `q = 0` excluded;
`E < 8` excluded (windows need `E ≥ 8`); `a = c`, `a = 0`, `c = 0`, `a = m`, `c = m` excluded by `1 ≤ a < m`,
`1 ≤ c < m` (the field's `a ≠ 0` plus the endpoint lemma `F12S.endpoints` and C12.0's lengths give these for the
field); `f ≤ 0` excluded; negative `w`, `p` excluded by `0 < h ≤ w`, `0 < c ≤ p`; the middle segment empty
(`min u v ≤ 4`) excluded by `8 ≤ E ≤ min u v`; `m ∣ X` in W2 excluded (`hX`).
-/

namespace F12S.R8.S

open Real Finset F12S Lumen.Address Niceness

/-- `⌈85m/1000⌉`, `⌈115m/1000⌉` -/
def E85 (m : ℕ) : ℕ := cdiv (85 * m) 1000
def E115 (m : ℕ) : ℕ := cdiv (115 * m) 1000

/-! ## Group W: windows of a nice two-run word (heavy-seven §1, §4; XII2 [C12], XII5, XII8 Lemma 3) -/

/-- W1 `cross_runs`: the high square of `a` misses the low cube labels of `c`, and the low square of `c` misses
the high cube labels of `a` (both are actual digits of `n²`, `n³`, and `n` is nice) -/
theorem cross_runs {m n u v a c : ℕ} (hm : 16000000 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (m + 1) n)
    (hac : a ≠ c) (ha1 : 1 ≤ a) (ham : a < m) (hc1 : 1 ≤ c) (hcm : c < m)
    {E E' : ℕ} (hE : 8 ≤ E) (hE' : 8 ≤ E') (hEu : E ≤ u) (hEv : E' ≤ v) :
    CrossWin m a E 1 1 (phase m c) (-(E' : ℤ)) (-1) ∧ CrossWin m c E' (-1) 3 (phase m a) 2 ((E : ℤ) - 5) := by
  sorry

/-- W2 `middle_runs` (XII8 Lemma 3 at the first middle segment `v + 4 ≤ k < v + min(u, v)`): the high square of `a`
misses the middle cube labels `⌊b{Fmid k/m}⌋` -/
theorem middle_runs {m n u v a c : ℕ} (hm : 16000000 ≤ m)
    (hd : Nat.digits (m + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (m + 1) n)
    (hac : a ≠ c) (ha1 : 1 ≤ a) (ham : a < m) (hc1 : 1 ≤ c) (hcm : c < m)
    {E : ℕ} (hE : 8 ≤ E) (hEu : E ≤ u) (hEv : E ≤ v)
    (hX : ¬ (m : ℤ) ∣ ∑ f ∈ (Finset.range (3 * (u + v) + 1)).filter (fun f => v < f), cubeCoef a c u v f) :
    CrossWin m a E 1 1 (Fmid m a c u v) ((v : ℤ) + 4) ((v : ℤ) + min u v - 1) := by
  sorry

/-! ## Group T: the separate-square test (heavy-seven §2 with divisor-ranks §1 (1)) -/

/-- T1 `test_sep`: a square window of `x` (`g ∈ {1, 4, 7}`) that misses the cube labels of a quadratic `F` with
binomial coefficient `X`, `gcd(X, m) = 7`, along a progression of step `q ≤ Q₊` with an affine lift `t`,
`|t| ≤ d₀`, forces `w − p ≤ Err` for admissible values of the seven series (projection on the small line, XII15
Lemmas A, C, D(i), E; the rank lemmas of divisor-ranks §1) -/
theorem test_sep {m x E : ℕ} {ε A : ℤ} (hm : 9000000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hg : gN m x = 1 ∨ gN m x = 4 ∨ gN m x = 7) (hε : ε = 1 ∨ ε = -1) (hE : 8 ≤ E) (hEm : E ≤ m)
    (F : ℤ → ℝ) (X : ℤ) (β γ : ℝ) (hF : ∀ k : ℤ, F k = X * ((k : ℝ) * ((k : ℝ) - 1) / 2) + β * k + γ)
    (hX : Int.gcd X m = 7)
    {q Qp T : ℕ} (hq1 : 1 ≤ q) (hqQ : q ≤ Qp) (hQp : Qp ≤ 80) (k₀ : ℤ) (hT : 1 ≤ T)
    (t : ℤ → ℝ) (κ₀ κ₁ d₀ : ℝ) (ht : ∀ j : ℤ, t j = κ₀ + κ₁ * j) (htd : ∀ j : ℤ, |j| < T → |t j| ≤ d₀)
    (hcong : ∀ j : ℤ, |j| < T → ∃ J : ℤ, F (k₀ + q * j) - ε * (x : ℝ) ^ 2 / m - t j = (gN m x : ℝ) * J)
    (hwin : CrossWin m x E ε A F (k₀ - q * ((T : ℤ) - 1)) (k₀ + q * ((T : ℤ) - 1)))
    {w h p c f : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hc : 0 < c) (hcp : c ≤ p) (hw1 : w + h < 1) (hp1 : p + c < 1)
    (harc : w + h ≤ ((E : ℝ) - 5) * gN m x / m) (hplat : d₀ + 2 * gN m x / M55 ≤ p - c)
    (hf : 0 < f) (hfT : f * m - 1 ≤ T) :
    ∃ u u1 v v1 C b0 b1 : ℝ, 0 ≤ u ∧ 0 ≤ u1 ∧ 0 ≤ v ∧ 0 ≤ v1 ∧ 0 ≤ C ∧ 0 ≤ b0 ∧ 0 ≤ b1 ∧
      u ≤ uU w h ∧ u1 ≤ u1U w h ∧ v ≤ uU p c ∧ v1 ≤ u1U p c ∧ C ≤ CU w h p c ∧ b0 ≤ b0U p c ∧ b1 ≤ b1U p c ∧
      w - p ≤ Err 7 Qp 7 w p c f u u1 v v1 C b0 b1 := by
  sorry

/-- T2 `test_extract` (heavy-seven §3 "Extraction": XII15 Proposition 1 with the cutoff `Λ`, Lemma F (i), (ii)):
a `g = 7` window of length `E ≥ ⌈.085m⌉` and no small cube approximation (`‖qX/(7m)‖ > 400/m`, `q ≤ 80`) force
`(w − p)·λ ≤ Err` at `Q₊ = 1`, `f = .0424` -/
theorem test_extract {m x : ℕ} {ε A lo hi : ℤ} (hm : 9000000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hg : gN m x = 7) (hε : ε = 1 ∨ ε = -1) (hwin : Window m x (E85 m) ε A lo hi)
    (hspace : ∀ q : ℕ, 1 ≤ q → q ≤ 80 →
      400 / (m : ℝ) < |(q : ℝ) * (x : ℝ) ^ 3 / (7 * m) - round ((q : ℝ) * (x : ℝ) ^ 3 / (7 * m))|)
    {w h p c : ℝ} (hh : 0 < h) (hhw : h ≤ w) (hc : 0 < c) (hcp : c ≤ p) (hw1 : w + h < 1) (hp1 : p + c < 1)
    (harc : w + h ≤ ((E85 m : ℝ) - 5) * 7 / m) (hplat : 7 * (26 / 1000) + 14 / M55 ≤ p - c) :
    ∃ u u1 v v1 C b0 b1 : ℝ, 0 ≤ u ∧ 0 ≤ u1 ∧ 0 ≤ v ∧ 0 ≤ v1 ∧ 0 ≤ C ∧ 0 ≤ b0 ∧ 0 ≤ b1 ∧
      u ≤ uU w h ∧ u1 ≤ u1U w h ∧ v ≤ uU p c ∧ v1 ≤ u1U p c ∧ C ≤ CU w h p c ∧ b0 ≤ b0U p c ∧ b1 ≤ b1U p c ∧
      (w - p) * (lam55 : ℝ) ≤ Err 7 1 7 w p c (424 / 10000) u u1 v v1 C b0 b1 := by
  sorry

/-! ## Group S: the stages, each from the ledger -/

/-- S5 `stage_extract`: an end of a `g = 7` digit reaching `⌈.085m⌉` gives a small cube relation -/
theorem stage_extract {rows : List Row55} (hL : Ledger55 rows) {i x : ℕ} (hi : 41 ≤ i)
    (hx1 : 1 ≤ x) (hxm : x < 7 * 2 ^ i) (hg : gN (7 * 2 ^ i) x = 7)
    (hend : KGe (7 * 2 ^ i + 1) x (E85 (7 * 2 ^ i)) ∨ JGe (7 * 2 ^ i + 1) x (E85 (7 * 2 ^ i))) :
    ∃ (Q : ℕ) (A τ : ℤ), Rel (7 * 2 ^ i) x 7 Q A τ ∧ Int.gcd (Q : ℤ) A = 1 ∧ 1 ≤ Q ∧ Q ≤ 80 ∧
      τ ≠ 0 ∧ |τ| ≤ 2800 ∧ (49 : ℤ) ∣ τ := by
  sorry

/-- S6 `stage_pass2`: then `7m ∣ x³ ∓ 49`, and no end reaches `⌈.115m⌉` -/
theorem stage_pass2 {rows : List Row55} (hL : Ledger55 rows) {i x : ℕ} (hi : 41 ≤ i)
    (hx1 : 1 ≤ x) (hxm : x < 7 * 2 ^ i) (hg : gN (7 * 2 ^ i) x = 7)
    (hend : KGe (7 * 2 ^ i + 1) x (E85 (7 * 2 ^ i)) ∨ JGe (7 * 2 ^ i + 1) x (E85 (7 * 2 ^ i))) :
    ((7 * 7 * 2 ^ i : ℤ) ∣ (x : ℤ) ^ 3 - 49 ∨ (7 * 7 * 2 ^ i : ℤ) ∣ (x : ℤ) ^ 3 + 49) ∧
      ¬ KGe (7 * 2 ^ i + 1) x (E115 (7 * 2 ^ i)) ∧ ¬ JGe (7 * 2 ^ i + 1) x (E115 (7 * 2 ^ i)) := by
  sorry

/-- S7 `stage_cross`: in a nice two-run word whose high run (digit `a`, `g = 7`) has length `≥ m/10`, the low digit
`c` has `g = 7` too (the cross rows exclude `g ∈ {1, 4}`; `16 ∣ m` excludes every other `g ≤ 11`); and symmetrically -/
theorem stage_cross {rows : List Row55} (hL : Ledger55 rows) {i n u v a c : ℕ} (hi : 41 ≤ i)
    (hd : Nat.digits (7 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (7 * 2 ^ i + 1) n)
    (hac : a ≠ c) (ha1 : 1 ≤ a) (ham : a < 7 * 2 ^ i) (hc1 : 1 ≤ c) (hcm : c < 7 * 2 ^ i) :
    ((7 * 2 ^ i ≤ 10 * u ∧ gN (7 * 2 ^ i) a = 7) → gN (7 * 2 ^ i) c = 7) ∧
      ((7 * 2 ^ i ≤ 10 * v ∧ gN (7 * 2 ^ i) c = 7) → gN (7 * 2 ^ i) a = 7) := by
  sorry

/-- S8 `stage_pair`: both digits with `g = 7` and both runs longer than `.085m` is impossible (`a + c = m`, the
middle segment, the interior row) -/
theorem stage_pair {rows : List Row55} (hL : Ledger55 rows) {i n u v a c : ℕ} (hi : 41 ≤ i)
    (hd : Nat.digits (7 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a) (hN : Nice (7 * 2 ^ i + 1) n)
    (hac : a ≠ c) (ha1 : 1 ≤ a) (ham : a < 7 * 2 ^ i) (hc1 : 1 ≤ c) (hcm : c < 7 * 2 ^ i)
    (hga : gN (7 * 2 ^ i) a = 7) (hgc : gN (7 * 2 ^ i) c = 7)
    (hu : E85 (7 * 2 ^ i) ≤ u) (hv : E85 (7 * 2 ^ i) ≤ v) : False := by
  sorry

/-- S9 `c12_55s_of_ledger`: the field from the ledger (W1, W2, S5–S8, C12.0's `u + v = ⌈b/5⌉` and end bounds,
`F12S.endpoints`) -/
theorem c12_55s_of_ledger {rows : List Row55} (hL : Ledger55 rows) : Field55s := by
  sorry

end F12S.R8.S
