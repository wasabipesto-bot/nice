import F12C.Freq

/-!
# F12C.Decomp: forcing a relation on a cube block, log-free (BLUEPRINT-F12C §6.1)

`F12B.nice_decomp`, `anchor_gcd`, `blk_sum_eq_qsum`, `dc_*` are reused unchanged.  Only
`block_relation` is restated, on `force_lf`.
-/

namespace F12C

open Finset WeylTop F12B

/-- a square block without zero phase forces a relation on a cube block of small gcd
(the proof of `F12B.block_relation` with `force_lf` in place of `force_relation`) -/
theorem block_relation_lf {b n u v a c : ℕ} (hb : 8 ≤ b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (ε₂ ε₃ : ℕ) (hε₂ : ε₂ ∈ jvals (je2 u v)) (hε₃ : ε₃ ∈ jvals (je3 u v))
    (hX2 : ¬ ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c ε₂)
    (G A A₁ : ℕ) (hG : Int.gcd (X3 u v a c ε₃) ((b - 1 : ℕ) : ℤ) ≤ G) (hA : 1 ≤ A)
    (hA₁ : 48 * LL (b - 1) * A ≤ A₁) (hbig : 4 * G ^ 2 * A₁ ^ 7 ≤ b - 1)
    (hpos : 0 < (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
      * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card)
    (hforce : b * (64 * LL (b - 1) ^ 2 * b)
      ≤ A * ((blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
        * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card)) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 32 * G * A ^ 3 ∧ τ ≠ 0 ∧ |τ| ≤ 32 * G * A ^ 3 ∧
      ((b - 1 : ℕ) : ℤ) ∣ q * X3 u v a c ε₃ - τ := by
  sorry

end F12C
