import F12B.Main

/-!
# F12C: conjecture 12 for every base `b ≥ 10^8000000 + 1` (indeed from `10^5592406 + 1`).
Definitions (BLUEPRINT-F12C §2, §3, §5)

Everything of F12B is reused through `open F12B`; this module adds the scale predicate `Large` and the
data of the binary obstruction with separate parameters, `BinP`.  `Λ = LL (b - 1)` is the only scale.
-/

namespace F12C

open Finset WeylTop F12B

/-- **the only form in which the size of the base enters the proof**: `Λ ≥ 2^24` and `Λ^670000 ≤ m`.
The numeral `10^8000000` occurs in `F12C.Scale` (`large_of_numeral`) and in `F12C.Main` only. -/
def Large (b : ℕ) : Prop := 2 ^ 24 ≤ LL (b - 1) ∧ LL (b - 1) ^ 670000 ≤ b - 1

/-- the data of the binary obstruction with **separate parameters**: `W` bounds the ℓ¹ norm of the
transform of `Sf`, `G` the gcds of the blocks, `K` the heights of their relations, `Θ` is the cut-off.
(F12B's `BinData` is the case `W = G = H`, `K = H^7`, `Θ = H^35`, with `H^401 ≤ m` in place of
`hfine`, `hadd`.) -/
structure BinP (m W G K Θ : ℕ) (Sf R : Finset ℕ) {ι : Type} (Q : Finset ι)
    (X U α β : ι → ℤ) (k₁ N : ι → ℕ) : Prop where
  hm : 2 ≤ m
  hW2 : 2 ≤ W
  hG1 : 1 ≤ G
  hK1 : 1 ≤ K
  hΘ : 2 ^ 72 * G ^ 2 * K * W ^ 10 ≤ Θ
  hfine : 4 * G ^ 2 * (48 * LL m * (32 * Θ)) ^ 7 ≤ m
  hadd : 2 ^ 63 * G ^ 4 * Θ ^ 9 ≤ m
  hSf : Sf ⊆ range (m + 1)
  hR : R ⊆ range (m + 1)
  hmean : m + 1 ≤ 20 * Sf.card ∧ 20 * Sf.card ≤ 19 * (m + 1)
  hW : ∑ h ∈ sres (m + 1), ‖fsum (m + 1) Sf h‖ ≤ (W : ℝ) * (m + 1)
  hRc : 2 * R.card * Θ ≤ m + 1
  hQ : Q.card ≤ 16
  hN : ∀ i ∈ Q, N i ≤ m
  hG : ∀ i ∈ Q, Int.gcd (X i) m ≤ G
  hrel : ∀ i ∈ Q, ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ K ∧ τ ≠ 0 ∧ |τ| ≤ K ∧ (m : ℤ) ∣ q * X i - τ
  hdec : ∀ h : ℤ, fsum (m + 1) Sf h
      = ∑ i ∈ Q, qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h + fsum (m + 1) R h

end F12C
