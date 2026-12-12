import KNice5.Jackson
import KNice5.Feasible

/-!
# KNice5.TheoremV: j prescribed digits exact, the others within a bounded defect
(BLUEPRINT-V §1.2, §5.10; PROOF §7)
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10 Ladder

namespace KNice5

/-- `s = ⌊√(b−1)⌋ + 1 ≥ √(b − 1)` -/
def sV (b : ℕ) : ℕ := Nat.sqrt (b - 1) + 1

/-- `H = R₀·kb` and `m = 72·s·kb`: the frequency radius is `2H/m = R₀/(36 s)` -/
def HV (R₀ b k : ℕ) : ℕ := R₀ * (k * b)
def mmV (b k : ℕ) : ℕ := 72 * sV b * (k * b)

/-- `Δ_K² = (9/8)·3q m²/(π² H²) = 27 q (72 s)²/(8 π² R₀²)` -/
noncomputable def Δ2V (b R₀ q : ℕ) : ℝ :=
  27 * (q : ℝ) * ((72 * sV b : ℕ) : ℝ) ^ 2 / (8 * Real.pi ^ 2 * (R₀ : ℝ) ^ 2)

/-- the defect radius of Theorem V, `Δ = 46(b − 1)/R₀` -/
noncomputable def DeltaT (b R₀ : ℕ) : ℝ := 46 * ((b : ℝ) - 1) / R₀

/-- the constant of the hypothesis: `G = ⌊log₂ b⌋ + 5 + R₀ + 15⌈√j⌉` -/
noncomputable def GV (b R₀ j : ℕ) : ℕ := Nat.log 2 b + 5 + R₀ + 15 * ⌈Real.sqrt j⌉₊

/-- the two arithmetic facts of the kernel: `Δ_K² ≤ Δ²(1 − ε)` with room for the `τ`-step, and
`R₀ ≤ 6 s` -/
theorem Δ2V_le {b R₀ j : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b) {q : ℕ} (hq : q ≤ b - 1) :
    Δ2V b R₀ q * (1 + 1 / (b : ℝ)) ≤ DeltaT b R₀ ^ 2 ∧ R₀ ≤ 6 * sV b := by
  sorry

/-- every frequency of `Ψ_J` passes the comparison (PROOF Lemma 3.4 + the `G` budget) -/
theorem box_ok {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b)
    {J I : Finset (Fin b)} (hJ : J.card = j) (hI : I.card ≤ b - 1) {θ : Fin b → ℝ}
    (hθ : Box (rhoV (mmV b k) (HV R₀ b k) J I) θ) :
    Real.log b + 5 + 5 * Real.sqrt (Sq b (fth θ)) ≤ GV b R₀ j := by
  sorry

/-- PROOF §7 Step 1 with V-D8: a positive value of `Ψ_J` at a balanced vector in the box -/
theorem psiJ_pos_imp {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    {J : Finset (Fin b)} {c₀ : Fin b} (hc₀ : c₀ ∉ J) {u : Fin b → ℤ}
    (hbox : ∀ c, |u c| ≤ k * b) (hsum : ∑ c, u c = 0)
    (hpos : 0 < PsiJ (mmV b k) (HV R₀ b k) (Δ2V b R₀ (univ \ insert c₀ J).card) J
      (univ \ insert c₀ J) u) :
    (∀ c ∈ J, u c = 0) ∧ ∑ c ∈ univ \ J, ((u c : ℝ)) ^ 2 < DeltaT b R₀ ^ 2 := by
  sorry

/-- PROOF §7 Step 4: the model term of one root, from below -/
theorem model_lower {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hGV : GV b R₀ j ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    {J : Finset (Fin b)} {c₀ : Fin b} (hc₀ : c₀ ∉ J) {e : Fin b → ℕ}
    (he : ∑ c, e c = 4 * DV b k) :
    P0 b k (NV b k) * (1 / 16 * (3 * ((univ \ insert c₀ J).card : ℝ) * ((mmV b k : ℕ) : ℝ) ^ 2
        / (Real.pi ^ 2 * ((HV R₀ b k : ℕ) : ℝ) ^ 2))
        * (((mmV b k : ℕ) : ℝ) * Etri (HV R₀ b k)) ^ (univ \ insert c₀ J).card)
      ≤ ∑ y ∈ (univ : Finset (Fin b)).piAntidiag (NV b k), Mult b (NV b k) y
          * PsiJ (mmV b k) (HV R₀ b k) (Δ2V b R₀ (univ \ insert c₀ J).card) J (univ \ insert c₀ J)
              (fun c => (y c : ℤ) + e c - k) := by
  sorry

/-- `|A_t| ≥ M/(2b)` for an interval of `M ≥ 2b` roots and any residue -/
theorem card_cong_ge {b N₁ M r : ℕ} (hb : 2 ≤ b) (hM : 2 * b ≤ M) (hr : ∃ t < M, CongR b N₁ r t) :
    (M : ℝ) / (2 * b) ≤ ((range M).filter (CongR b N₁ r)).card := by
  sorry

/-- PROOF §7 Step 5: the main term beats the error -/
theorem final_ineqV {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    {q : ℕ} (hq : q ≤ b - 1) (hq1 : 1 ≤ q) {M : ℝ} (hM : 0 < M) :
    (Δ2V b R₀ q + ((q : ℝ) + 1) * ((mmV b k : ℕ) : ℝ) ^ 2 / Real.pi ^ 2)
        * (4 * ((HV R₀ b k : ℕ) : ℝ) ^ 4) ^ q * (M * (1 / (b : ℝ) ^ (YV b k - 2)))
      < M / (2 * b) * (P0 b k (NV b k) * (1 / 16 * (3 * (q : ℝ) * ((mmV b k : ℕ) : ℝ) ^ 2
          / (Real.pi ^ 2 * ((HV R₀ b k : ℕ) : ℝ) ^ 2))
          * (((mmV b k : ℕ) : ℝ) * Etri (HV R₀ b k)) ^ q)) := by
  sorry

/-- **Theorem V in convenient terms**: in the class of total length `kb`, in the residue `r` of
`KFeasible`, some root has the digits of `J` exactly `k` times and a defect `< Δ²` on the others -/
theorem theoremV_class {b R₀ j k N₁ M w₂ w₃ r : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b)
    (hk : b ^ 4 ≤ k) (B : BigClass b (k * b) N₁ M w₂ w₃) (hr : ∃ t < M, CongR b N₁ r t)
    {J : Finset (Fin b)} (hJ : J.card = j) :
    ∃ t < M, CongR b N₁ r t ∧ (∀ c ∈ J, cnt b (N₁ + t) c = k) ∧
      ∑ c ∈ univ \ J, ((cnt b (N₁ + t) c : ℝ) - k) ^ 2 < DeltaT b R₀ ^ 2 := by
  sorry

/-- **Theorem V** through his definitions -/
theorem theoremV {b R₀ j k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ j ^ 447 ≤ b)
    (J : Finset ℕ) (hJ : J ⊆ range b) (hJc : J.card = j) (hk : b ^ 4 ≤ k)
    (hF : Niceness.KFeasible b k) :
    ∃ n, Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = k * b ∧
      n ^ 2 + n ^ 3 ≡ k * (b * (b - 1) / 2) [MOD b - 1] ∧
      (∀ c ∈ J, (Niceness.word b 2 3 n).count c = k) ∧
      ∑ c ∈ range b \ J, (((Niceness.word b 2 3 n).count c : ℝ) - k) ^ 2
        < (46 * ((b : ℝ) - 1) / R₀) ^ 2 := by
  sorry

/-- the case `J` = every digit would be `KNice` (vacuous: `G ^ 447 ≤ b` forces `j < b`) -/
theorem theoremV_all {b R₀ k : ℕ} (hR : 1 ≤ R₀) (hG : GV b R₀ b ^ 447 ≤ b) (hk : b ^ 4 ≤ k)
    (hF : Niceness.KFeasible b k) : ∃ n, Niceness.KNice b k n := by
  obtain ⟨n, -, -, hJ, -⟩ := theoremV hR hG (range b) subset_rfl (card_range b) hk hF
  exact ⟨n, fun d hd => hJ d (mem_range.2 hd)⟩

end KNice5
