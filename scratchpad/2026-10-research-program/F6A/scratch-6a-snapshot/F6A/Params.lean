import F6A.Prefix

/-!
# F6A.Params: facts about the parameters of `k` (BLUEPRINT-F6A §3; PROOF-v1 §1, Lemma 1.1; referees' gaps 1, 3)
Structure facts under `Side k`; size facts for `36 ≤ k`. No digit of any number appears here.
-/

namespace F6A

open Finset

/-- the head inequalities of the length lemma (PROOF Lemma 1.2), by residue of `k` mod 4 -/
def HeadOK (k : ℕ) : Prop :=
  if k % 4 = 1 then 2 ≤ cstar k ∧ (cstar k + 2) ^ 3 ≤ 2 ^ k
  else if k % 4 = 3 then
    (cstar k + 2) ^ 2 ≤ 2 ^ k ∧ 2 ^ (7 * k) ≤ cstar k ^ 3 * pp k ^ 6 ∧ (cstar k + 2) ^ 3 ≤ 2 ^ (2 * k)
  else
    2 ^ (5 * k) ≤ cstar k ^ 2 * pp k ^ 4 ∧ cstar k + 2 ≤ 2 ^ k ∧ 2 ^ (7 * k) ≤ cstar k ^ 3 * pp k ^ 6
      ∧ (cstar k + 2) ^ 3 ≤ 2 ^ (2 * k)

/-- the numerical hypotheses of the count (true for every admissible `k ≥ 36`) -/
structure Big (k : ℕ) : Prop where
  m4 : 4 ∣ mm k
  e2nn : 0 ≤ e2 k
  e0lb : (ss k : ℤ) ≤ e0 k + 30
  e1lb : (ss k : ℤ) ≤ e1 k + 30
  e2lb : (ss k : ℤ) ≤ e2 k + 66
  sz : (mm k : ℤ) * (e0 k + 12 * mm k) + 24 * ss k < pp k
  szS : EE k + 3 * mm k < pp k
  /-- the chain of the eight bands (BLUEPRINT-F6A §6.3) and the absence of carries in third 0 -/
  c2 : bT1hi k < bS0lo k
  c3 : bS0hi k < bT0lo k 1
  c4 : bT0hi k 1 < bT2lo k 1
  c5 : cutA k ≤ bT1hi k
  c6 : cutBlo k ≤ cutBhi k + 3
  c7 : bT0hi k 2 < bT2lo k 2
  c8 : bT2hi k 2 < bS1lo k + pp k
  car : bT0hi k 2 + 3 * v0 k + 3 * mm k + 3 ≤ pp k

/-! ## Structure (every `k` with `Side k`) -/

theorem two_le_pow {k : ℕ} (h : Side k) : 2 ≤ 2 ^ k := by
  have := h.k12
  calc 2 = 2 ^ 1 := by norm_num
    _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) (by omega)

theorem mem_rowsC_lt {k r : ℕ} (hr : r ∈ rowsC k) : r < mm k := by
  unfold rowsC at hr
  rw [Finset.mem_filter, Finset.mem_range] at hr
  exact hr.1


theorem pp_succ (k : ℕ) : pp k + 1 = 2 ^ k := by
  sorry

/-- `p ≡ 0 (mod 3)` for even `k`, `p ≡ 1 (mod 3)` for odd `k`; `p` is odd and prime to 5 when `4 ∤ k` -/
theorem pp_mod {k : ℕ} (hk : 1 ≤ k) :
    pp k % 3 = (if k % 2 = 0 then 0 else 1) ∧ pp k % 2 = 1 ∧ (¬ 4 ∣ k → pp k % 5 ≠ 0) := by
  sorry

/-- the specification of `third`: `3 · third p y ≡ y (mod p)` and `third p y < p`; for `3 ∣ p` the residue of
`y` must be divisible by 3 -/
theorem third_spec {p : ℕ} (hp : 1 ≤ p) (hp3 : p % 3 = 0 ∨ p % 3 = 1) (y : ℤ)
    (hy : p % 3 = 0 → (3 : ℤ) ∣ y % p) :
    3 * (third p y : ℤ) ≡ y [ZMOD p] ∧ third p y < p := by
  sorry

/-- `5 F = p - γ 2^(k-j)` exactly, `F = E + V`, `V < m`, and `γ 2^(k-j) m = 45 b` -/
theorem F_eq {k : ℕ} (h : Side k) :
    mm k * (pp k - 5 * (EE k + VV k)) = 45 * 2 ^ k ∧ 5 * (EE k + VV k) ≤ pp k ∧ VV k < mm k := by
  sorry

theorem m_dvd {k : ℕ} (h : Side k) : 4 ∣ mm k ∧ 40 ≤ mm k := by
  sorry

/-- `J ∈ {1, 2}`, `3 D* = J p - m`, `3 st = m + 2 J p` -/
theorem J_st {k : ℕ} (h : Side k) :
    (JJ k = 1 ∨ JJ k = 2) ∧ 3 * DD k + mm k = JJ k * pp k ∧ 3 * st k = mm k + 2 * JJ k * pp k := by
  sorry

/-- the `e`'s (PROOF Lemma 1.1 (iii), with the referees' corrected ranges) -/
theorem e_facts {k : ℕ} (h : Side k) :
    e0 k % 2 = 1 ∧ e2 k = e0 k - 12 * VV k ∧ e1 k = e0 k - 6 * VV k
      ∧ (ss k : ℤ) + 6 * VV k - 30 ≤ e0 k ∧ (ss k : ℤ) + 12 * VV k - 66 ≤ e0 k
      ∧ e0 k ≤ ss k + 12 * VV k + 5 := by
  sorry

theorem a_bounds {k : ℕ} (h : Side k) :
    16 * pp k ≤ 360 * aa k + 180 ∧ 360 * aa k ≤ 16 * pp k + 900
      ∧ 28 * pp k ≤ 360 * cc k + 180 ∧ 360 * cc k ≤ 28 * pp k + 900 := by
  sorry

/-- ranges of the coefficients of the root -/
theorem coef_range {k : ℕ} (h : Side k) :
    hh k < pp k ∧ 1 ≤ zz k ∧ zz k < pp k ∧ DD k < pp k ∧ ∀ ι, TT k ι < pp k := by
  sorry

/-- **the relation package for the parameters of `k`** (PROOF §1 table and Lemma 1.1 (i), (ii), (iv); both
parities) -/
theorem rel_of_side {k : ℕ} (h : Side k) :
    Rel (pp k) (mm k) (ss k) (hh k) (zz k) (DD k) (JJ k) (kap0 k) (kap2 k) (v0 k) (v2 k) (aa k) (cc k)
      (bet k) (fun ι => (TT k ι : ℤ)) ((2 : ℤ) ^ (k * mm k)) := by
  sorry

/-- `dd k` is the middle intercept of `cube_prefix1`, and `3 d ≡ -3a - 3c + V² - 9s - 3 (mod p)` -/
theorem dd_facts {k : ℕ} (h : Side k) :
    dd k = -(aa k : ℤ) - cc k + 2 - 3 * ss k + (mm k : ℤ) * ((v0 k : ℤ) - v2 k)
        + 3 * ((hh k : ℤ) + zz k) ^ 2 + 3 * ((ss k : ℤ) - 1) * (DD k : ℤ) ^ 2
      ∧ (pp k : ℤ) ∣ 3 * dd k - (-3 * (aa k : ℤ) - 3 * cc k + (VV k : ℤ) ^ 2 - 9 * ss k - 3) := by
  sorry

/-! ## Size (`36 ≤ k`) -/

/-- existence of the canonical member and the side conditions for every admissible `k ≥ 36`
(referee A gap 1; referee B gaps 1, 3) -/
theorem side_of_ge {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : Side k := by
  sorry

/-- `m³ = (μ³ / 2^δ) b` with nine values of the ratio; two classes suffice -/
theorem m_class {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    (mm k ^ 3 ≤ 16 * 2 ^ k ∧ 15360 ≤ mm k) ∨ (mm k ^ 3 ≤ 8 * 2 ^ k ∧ 10240 ≤ mm k) := by
  sorry

theorem big_of_ge {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : Big k := by
  sorry

theorem head_of_ge {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : HeadOK k := by
  sorry

/-- the loss at the three cuts -/
theorem Lam_le {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    2 * Lam k ≤ 25 * mm k ^ 2 + 44 * ss k + 16 * mm k + 140 := by
  sorry

/-- **the final inequality** -/
theorem final_ineq {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    3 * 2 ^ k + 12 * Lam k + 564 * ss k ≤ 16 * (ss k * mm k) := by
  sorry

end F6A
