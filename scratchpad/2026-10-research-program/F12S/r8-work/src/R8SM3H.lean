import R8SPass
import R8SRanks
import R8SExtract
import R8SFcut
import R8SFinal
import R8SLedgerRows

/-!
# Round 8, M3 with only the stages S7, S8 as hypotheses (`R8SM3H`, builder A)

Everything below `Field55s` that is handed in and compiled is closed here:
- T1 (`T1Stmt`) from builder G's `test_sep_full` (`R8SRanks`, `hS3` discharged by `s3est_row`);
- T2 (`T2Stmt`) from builder E's `test_extract'` (`R8SExtract`) with G's `s3est` for its `hS3`, builder B's
  `hFi_026` for `hFi` and B's `lemmaF_ii` at `a₀ = 26/1000`, `Q₁ = 80` for `hFii` (adapter `hFii_A`);
- S6 (`stage_pass2_closed`) = `stage_pass2_H t1_closed t2_closed` (`R8SPass`);
- the ledger from builder F's `C55.ledger55_holds` (`R8SLedgerRows`);
- the row estimates `S3Est` that E's new stage forms take (`hS3r`) from `Row55.OK` and G's `s3est_row`.
S7 and S8 (builder E, `R8SCrossStage`, `R8SPair`) enter as hypotheses `S7Type`, `S8Type` (the exact types of D's
`hS7`, `hS8` in `R8SFinal`) so that this file does not depend on E's files while they change; `R8SM3` closes them.
-/

set_option linter.unusedVariables false

namespace F12S.R8.S

open Real Finset F12S F12S.R6 Lumen.Address Niceness WeylTop

/-- T1 closed: `test_sep'` with G's `s3est_row` (`test_sep_full`) -/
theorem t1_closed : T1Stmt := by
  unfold T1Stmt
  intro m x E ε A hm hx1 hxm hg hε hE hEm F X β γ hF hX q Qp T hq1 hqQ hQp k₀ hT t κ₀ κ₁ d₀ ht htd hcong hwin
    w h p c f hh hhw hc hcp hw1 hp1 harc hplat hf hfT hfM
  exact test_sep_full hm hx1 hxm hg hε hE hEm F X β γ hF hX hq1 hqQ hQp k₀ hT t κ₀ κ₁ d₀ ht htd hcong hwin
    hh hhw hc hcp hw1 hp1 harc hplat hf hfT hfM

/-- E's `hFii` from B's `lemmaF_ii` at `a₀ = 26/1000`, `Q₁ = 80` (`fejAvg`, `cutL` unfold to E's sum) -/
theorem hFii_A : ∀ {δ β₀ f₀ : ℝ} {T : ℕ}, 0 < δ →
    (∀ q : ℕ, 1 ≤ q → q ≤ 80 → δ < WeylTop.distInt ((q : ℝ) * β₀)) → 1 ≤ T → ∀ kc : ℤ,
    (26 / 1000 : ℝ) - π ^ 2 / 6 * (26 / 1000) * (1 / (T * δ)) ^ 2 -
        1 / (3 * (26 / 1000) * ((80 : ℕ) : ℝ) ^ 2) * (1 + π ^ 2 / 4 * (1 / (T * δ)) ^ 2) ≤
      ∑ k ∈ Icc (1 - (T : ℤ)) ((T : ℤ) - 1), (((T : ℝ) - |(k : ℝ)|) / (T : ℝ) ^ 2) *
        max 0 (1 - WeylTop.distInt (β₀ * ((kc + k : ℤ) : ℝ) + f₀) / (26 / 1000)) := by
  intro δ β₀ f₀ T hδ hsp hT kc
  exact lemmaF_ii (a₀ := 26 / 1000) (Q₁ := 80) (by norm_num) (by norm_num) (by norm_num) hδ hsp hT kc

/-- T2 closed: E's `test_extract'` with `s3est`, `hFi_026`, `hFii_A` -/
theorem t2_closed : T2Stmt := by
  unfold T2Stmt
  intro m x ε A lo hi hm hx1 hxm hg hε hwin hlohi hspace w h p c hh hhw hc hcp hw1 hp1 harc hplat
  exact test_extract' hm hx1 hxm hg hε hwin hspace hh hhw hc hcp hw1 hp1 harc hplat hlohi
    (s3est hh hc (by linarith) (by linarith)) hFi_026 hFii_A

/-- S6 `stage_pass2`, closed (frozen type) -/
theorem stage_pass2_closed {rows : List Row55} (hL : Ledger55 rows) {i x : ℕ} (hi : 41 ≤ i)
    (hx1 : 1 ≤ x) (hxm : x < 7 * 2 ^ i) (hg : gN (7 * 2 ^ i) x = 7)
    (hend : KGe (7 * 2 ^ i + 1) x (E85 (7 * 2 ^ i)) ∨ JGe (7 * 2 ^ i + 1) x (E85 (7 * 2 ^ i))) :
    ((7 * 7 * 2 ^ i : ℤ) ∣ (x : ℤ) ^ 3 - 49 ∨ (7 * 7 * 2 ^ i : ℤ) ∣ (x : ℤ) ^ 3 + 49) ∧
      ¬ KGe (7 * 2 ^ i + 1) x (E115 (7 * 2 ^ i)) ∧ ¬ JGe (7 * 2 ^ i + 1) x (E115 (7 * 2 ^ i)) :=
  stage_pass2_H t1_closed t2_closed hL hi hx1 hxm hg hend

/-- the row estimates of E's stage forms (`hS3r`), from `Row55.OK` -/
theorem s3r_of_ledger {rows : List Row55} (hL : Ledger55 rows) :
    ∀ r ∈ rows, S3Est (r.w : ℝ) r.h r.p r.c (7 * (r.Qp : ℝ) ^ 2 / M55) := by
  intro r hr
  obtain ⟨o1, -, o3, o4, -, o6, -, -, -⟩ := hL.rows_ok r hr
  exact s3est_row r.Qp (by exact_mod_cast o1) (by exact_mod_cast o3) (by exact_mod_cast o4)
    (by exact_mod_cast o6)

/-- the type of D's `hS7` (primed `stage_cross'`) -/
def S7Type : Prop :=
  ∀ {rows : List Row55}, Ledger55 rows → ∀ {i n u v a c : ℕ}, 41 ≤ i →
      Nat.digits (7 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a → Nice (7 * 2 ^ i + 1) n →
      a ≠ c → 1 ≤ a → a < 7 * 2 ^ i → 1 ≤ c → c < 7 * 2 ^ i → 1 ≤ u → 1 ≤ v →
      ((7 * 2 ^ i ≤ 10 * u ∧ gN (7 * 2 ^ i) a = 7) → gN (7 * 2 ^ i) c = 7) ∧
        ((7 * 2 ^ i ≤ 10 * v ∧ gN (7 * 2 ^ i) c = 7) → gN (7 * 2 ^ i) a = 7)

/-- the type of D's `hS8` (frozen `stage_pair`) -/
def S8Type : Prop :=
  ∀ {rows : List Row55}, Ledger55 rows → ∀ {i n u v a c : ℕ}, 41 ≤ i →
      Nat.digits (7 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a → Nice (7 * 2 ^ i + 1) n →
      a ≠ c → 1 ≤ a → a < 7 * 2 ^ i → 1 ≤ c → c < 7 * 2 ^ i →
      gN (7 * 2 ^ i) a = 7 → gN (7 * 2 ^ i) c = 7 →
      E85 (7 * 2 ^ i) ≤ u → E85 (7 * 2 ^ i) ≤ v → False

/-- the field `c12_55s` from the kernel-checked ledger and S6 (closed), with S7 and S8 as hypotheses -/
theorem c12_55s_M3_of (hS7 : S7Type) (hS8 : S8Type) : Field55s :=
  c12_55s_of_ledger C55.ledger55_holds
    (fun {rows} hL {i x} hi hx1 hxm hg hend => stage_pass2_closed hL hi hx1 hxm hg hend) hS7 hS8

end F12S.R8.S
