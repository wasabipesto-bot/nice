import LowCurve
import JointHeight

/-!
From Zeolite's Nice3-proof, lean/Middle.lean, lines 50 to 70.
https://github.com/zeolite311/Nice3-proof
SHA256 d517078b676abb8df59792da204d55586e432365b91bfdb299db6b08c01f5987
Regenerate with jointweyl/extract.py.
-/

namespace Niceness.Audit.Weyl
open Finset Real Niceness.C3
noncomputable section

theorem separated {a η : ℝ} (hp : 0 < η) (h : ∀ z : ℤ, η ≤ |a-z|)
    (J : ℕ) (c : ℝ) : ‖∑ i ∈ range J, turnZ (a*i+c)‖ ≤ 5/η := by
  let z := ⌊a⌋
  have hl : (z:ℝ)+η ≤ a := by
    have t := h z
    rw [abs_of_nonneg (sub_nonneg.mpr (Int.floor_le a))] at t
    linarith
  have hu : a ≤ (z:ℝ)+1-η := by
    have t := h (z+1)
    push_cast at t
    rw [abs_of_nonpos (by linarith [show a < (z:ℝ)+1 from Int.lt_floor_add_one a])] at t
    linarith
  cases J with
  | zero => simp;positivity
  | succ j =>
    rw [show range (j+1) = Icc 0 j by ext;simp]
    apply (first_difference (fun i => a*i+c) z hp (Nat.zero_le j)
      (fun i _ => by push_cast;constructor <;> linarith)
      (fun i _ => by push_cast;linarith)).trans
    have : 1 ≤ 1/η := (one_le_div hp).mpr (by linarith)
    linarith only [this,show 5/η = 1/η + 4/η by ring]

end
end Niceness.Audit.Weyl
