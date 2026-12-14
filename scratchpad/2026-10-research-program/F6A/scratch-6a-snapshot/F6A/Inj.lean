import F6A.Arith

/-!
# F6A.Inj: injectivity inside each of the five families (abstract)
(BLUEPRINT-F6A §6.2; replaces PROOF-v1 Lemmas 4.2, 5.1–5.3 and hypotheses H1a–H1c, H2). Each lemma is a
"small integer combination" argument: a multiple of `p` of absolute value `< p` is `0`.
-/

namespace F6A

open Finset

/-- third 0: the values `a - 2i + r v₀ + C(r,2)` are distinct modulo `p` -/
theorem inj_T0 {p m s v0 : ℕ} {e0 a : ℤ} (h12 : 12 * (v0 : ℤ) = p + e0) (hodd : e0 % 2 = 1)
    (hlb : (s : ℤ) ≤ e0 + 30) (he : 0 ≤ e0) (hsz : (m : ℤ) * (e0 + 12 * m) + 24 * s < p)
    {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m)
    (h : a - 2 * i + r * v0 + r.choose 2 ≡ a - 2 * i' + r' * v0 + r'.choose 2 [ZMOD p]) :
    i = i' ∧ r = r' := by
  sorry

/-- third 2: the digits `cdig p (c + i + r v₂ + C(r,2)) (l r)` on rows `r ≥ 1` are distinct -/
theorem inj_T2 {p m s v2 : ℕ} {e2 c : ℤ} (l : ℕ → ℕ) (hp : 1 ≤ p) (h12 : 12 * (v2 : ℤ) = p + e2)
    (hlb : (s : ℤ) ≤ e2 + 66) (he : 0 ≤ e2) (hsz : (m : ℤ) * (e2 + 12 * m) + 12 * s + 12 < p)
    {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m) (h1 : 1 ≤ r) (h1' : 1 ≤ r')
    (h : cdig p (c + i + r * v2 + r.choose 2) (l r) = cdig p (c + i' + r' * v2 + r'.choose 2) (l r')) :
    i = i' ∧ r = r' := by
  sorry

/-- third 1: the digits `cdig p (d + i - r w - 2 C(r,2)) (l r)`, `6 w = p + e₁`, on rows `r ≥ 1` -/
theorem inj_T1 {p m s w : ℕ} {e1 d : ℤ} (l : ℕ → ℕ) (hp : 1 ≤ p) (h6 : 6 * (w : ℤ) = p + e1)
    (hlb : (s : ℤ) ≤ e1 + 30) (he : 0 ≤ e1) (hsz : (m : ℤ) * (e1 + 12 * m) + 6 * s + 6 < p)
    {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m) (h1 : 1 ≤ r) (h1' : 1 ≤ r')
    (h : cdig p (d + i - r * w - 2 * r.choose 2) (l r) = cdig p (d + i' - r' * w - 2 * r'.choose 2) (l r')) :
    i = i' ∧ r = r' := by
  sorry

/-- the pre-carry values of third 1 are distinct modulo `p` (used for the count at the cuts) -/
theorem inj_T1y {p m s w : ℕ} {e1 d : ℤ} (hp : 1 ≤ p) (h6 : 6 * (w : ℤ) = p + e1)
    (hlb : (s : ℤ) ≤ e1 + 30) (he : 0 ≤ e1) (hsz : (m : ℤ) * (e1 + 12 * m) + 6 * s + 6 < p)
    {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m) (h1 : 1 ≤ r) (h1' : 1 ≤ r')
    (h : d + i - r * w - 2 * r.choose 2 ≡ d + i' - r' * w - 2 * r'.choose 2 [ZMOD p]) :
    i = i' ∧ r = r' := by
  sorry

/-- squares, upper half: `y₀ + i st + r` with `3 st = m + 2 J p`, `J ∈ {1, 2}` -/
theorem inj_S0 {p m s st J : ℕ} {y0 : ℤ} (hp : 1 ≤ p) (h3 : 3 * st = m + 2 * J * p) (hJ : J = 1 ∨ J = 2)
    (hsz : s * m + 3 * m < p) {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m)
    (h : y0 + i * st + r ≡ y0 + i' * st + r' [ZMOD p]) : i = i' ∧ r = r' := by
  sorry

/-- squares, lower half -/
theorem inj_S1 {p m s st J : ℕ} {y0 : ℤ} (hp : 1 ≤ p) (h3 : 3 * st = m + 2 * J * p) (hJ : J = 1 ∨ J = 2)
    (hsz : s * m + 3 * m < p) {i i' r r' : ℕ} (hi : i < s) (hi' : i' < s) (hr : r < m) (hr' : r' < m)
    (h : y0 - i * st - r ≡ y0 - i' * st - r' [ZMOD p]) : i = i' ∧ r = r' := by
  sorry

end F6A
