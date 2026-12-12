import Ladder.ExpandL
import NicenessConjectures.Basic
import KNice5.Mult

/-!
# KNice5.Word: his word, the count vector, characters of a phase vector (BLUEPRINT-V §5.6, V-D6)
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10 Ladder

namespace KNice5

/-- `N_c(n)`: the occurrences of the digit `c` in his word -/
def cnt (b n c : ℕ) : ℕ := (Niceness.word b 2 3 n).count c

/-- the digit function of a phase vector `θ : Fin b → ℝ` (`1` above the alphabet) -/
noncomputable def fth {b : ℕ} (θ : Fin b → ℝ) (c : ℕ) : ℂ :=
  if h : c < b then ee (θ ⟨c, h⟩) else 1

theorem norm_fth_le {b : ℕ} (θ : Fin b → ℝ) (c : ℕ) : ‖fth θ c‖ ≤ 1 := by
  unfold fth
  split_ifs
  · rw [norm_ee]
  · simp

/-- the counts at the `4D` edge positions -/
def ecnt (b w₂ w₃ D n c : ℕ) : ℕ :=
  ((range D ∪ Ico (w₂ - D) w₂).filter (fun i => digit b i (n ^ 2) = c)).card
    + ((range D ∪ Ico (w₃ - D) w₃).filter (fun i => digit b i (n ^ 3) = c)).card

/-- the letters of his word are digits -/
theorem word_lt {b n x : ℕ} (hb : 2 ≤ b) (hx : x ∈ Niceness.word b 2 3 n) : x < b := by
  unfold Niceness.word at hx
  rcases List.mem_append.1 hx with h | h
  · exact Nat.digits_lt_base (by omega) h
  · exact Nat.digits_lt_base (by omega) h

/-- `Σ_c N_c = ℓ(n²) + ℓ(n³)` -/
theorem sum_cnt {b n : ℕ} (hb : 2 ≤ b) :
    ∑ c : Fin b, cnt b n c = Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) := by
  sorry

/-- `Σ_c c·N_c ≡ n² + n³ (mod b − 1)` (PROOF Theorem F (a)) -/
theorem sum_mul_cnt_modEq {b n : ℕ} (hb : 2 ≤ b) :
    ∑ c : Fin b, (c : ℕ) * cnt b n c ≡ n ^ 2 + n ^ 3 [MOD b - 1] := by
  sorry

/-- the product of `fth θ` over the digits of both powers is `e(θ·N(n))` -/
theorem pdig_word {b n w₂ w₃ : ℕ} (hb : 2 ≤ b) (h2 : Niceness.len b (n ^ 2) = w₂)
    (h3 : Niceness.len b (n ^ 3) = w₃) (θ : Fin b → ℝ) :
    pdig b w₂ (fth θ) (n ^ 2) * pdig b w₃ (fth θ) (n ^ 3)
      = ee (∑ c : Fin b, θ c * (cnt b n c : ℝ)) := by
  sorry

/-- the same over the edge positions -/
theorem pdigE_word {b w₂ w₃ D : ℕ} (hb : 2 ≤ b) (θ : Fin b → ℝ) (n : ℕ) :
    pdigE b w₂ D (fth θ) (n ^ 2) * pdigE b w₃ D (fth θ) (n ^ 3)
      = ee (∑ c : Fin b, θ c * (ecnt b w₂ w₃ D n c : ℝ)) := by
  sorry

theorem sum_ecnt {b w₂ w₃ D : ℕ} (hb : 2 ≤ b) (h2 : 2 * D ≤ w₂) (h3 : 2 * D ≤ w₃) (n : ℕ) :
    ∑ c : Fin b, ecnt b w₂ w₃ D n c = 4 * D := by
  sorry

/-- the multinomial theorem at `fth θ` (ladder's `lmean_pow_vchar` for any phases) -/
theorem lmean_pow_fth {b : ℕ} (hb : 0 < b) (θ : Fin b → ℝ) (N : ℕ) :
    lmean b (fth θ) ^ N
      = ∑ y ∈ (Finset.univ : Finset (Fin b)).piAntidiag N,
          (Mult b N y : ℂ) * ee (∑ c : Fin b, θ c * (y c : ℝ)) := by
  sorry

end KNice5
