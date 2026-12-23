import Exclusion
import F12S.Remaining6

/-!
# `c12_65a_holds`: the field `c12_65a` (C12.65 (a)) from `Lumen.FiniteSquare.c12_65a`

The statement below is the type of the field `c12_65a` of `Remaining6` (`F12S/Remaining6.lean`), written out in
full exactly as in the structure. Its proof is the bare contributed constant `Lumen.FiniteSquare.c12_65a`
(`Lumen/Exclusion.lean`, pull request 130 `contrib/lumen/finite-square/`, on 124, 126 and 128), copied unmodified,
hashes in `Lumen/SHA256SUMS`. Nothing audited is edited.
-/

namespace F12S

open Niceness F12S.C70 F12S.Next F12S.C55

/-- C12.65 (a), proved in Lean by the contributed `Lumen.FiniteSquare.c12_65a` (pull request 130) -/
theorem c12_65a_holds : ∀ m x (d : ℤ), 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → 1 ≤ |d| → |d| ≤ 5 →
    (m : ℤ) ∣ (x : ℤ) ^ 2 - d → 21 ≤ t0 m x → ¬ Long (m + 1) x :=
  Lumen.FiniteSquare.c12_65a

end F12S
