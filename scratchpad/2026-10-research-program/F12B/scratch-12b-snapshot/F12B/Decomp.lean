import F12B.Blocks
import F12B.Freq

/-!
# F12B.Decomp: what niceness gives (PROOF §2 last paragraphs, §5 first paragraphs; CHECK-B (g))

The anchor (a square block is a linear block of distinct labels), the forcing of a relation on a
cube block by a square block, and the decomposition of the alphabet into the labels of the linear
blocks and the set `Sf` (quadratic blocks plus a few removed positions).
-/

namespace F12B

open Finset WeylTop

/-- **the period of a square block**: its length is at most `m / gcd(X, m) + 2` -/
theorem anchor_gcd {b n u v a c : ℕ} (hb : 8 ≤ b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n) (ε : ℕ) (hε : ε ∈ jvals (je2 u v)) :
    ((blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε).card - 2)
        * Int.gcd (X2 u v a c ε) ((b - 1 : ℕ) : ℤ) ≤ b - 1 := by
  sorry

/-- **a square block forces a relation on a cube block** (PROOF §3 "Forcing", §5 "the anchor") -/
theorem block_relation {b n u v a c : ℕ} (hb : 8 ≤ b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (ε₂ ε₃ : ℕ) (hε₂ : ε₂ ∈ jvals (je2 u v)) (hε₃ : ε₃ ∈ jvals (je3 u v))
    (hX2 : ¬ ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c ε₂)
    (G A : ℕ) (hG : Int.gcd (X3 u v a c ε₃) ((b - 1 : ℕ) : ℤ) ≤ G) (hA : 1 ≤ A)
    (hbig : 4 * G ^ 2 * A ^ 7 ≤ b - 1)
    (hpos : 0 < (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
      * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card)
    (hforce : 48 * LL (b - 1) * b * (64 * LL (b - 1) ^ 2 * b)
      ≤ A * ((blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
        * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card)) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 4 * G * A ^ 5 ∧ τ ≠ 0 ∧ |τ| ≤ G * A ^ 3 ∧
      ((b - 1 : ℕ) : ℤ) ∣ q * X3 u v a c ε₃ - τ := by
  sorry

/-- **the decomposition of the alphabet of a nice two-run number.**  `QS`: junction values whose
cube blocks are kept as quadratic blocks (`m ∤ X`); `LS`: junction values whose cube blocks are
split into `q` linear classes (`m ∣ q X`); all square blocks are linear.  `Sf` is the set of labels
outside the linear blocks, `R` the labels of `Sf` outside the quadratic blocks. -/
theorem nice_decomp {b n u v a c : ℕ} (hb : 8 ≤ b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (QS LS : Finset ℕ) (hQS : QS ⊆ jvals (je3 u v)) (hLS : LS ⊆ jvals (je3 u v))
    (hdisj : Disjoint QS LS)
    (hQ : ∀ ε ∈ QS, ¬ ((b - 1 : ℕ) : ℤ) ∣ X3 u v a c ε)
    (q : ℕ) (hq : 1 ≤ q) (hL : ∀ ε ∈ LS, ((b - 1 : ℕ) : ℤ) ∣ q * X3 u v a c ε) :
    ∃ Sf R : Finset ℕ, Sf ⊆ range b ∧ R ⊆ range b ∧
      (∀ h : ℤ, fsum b Sf h
        = ∑ ε ∈ QS, ∑ k ∈ blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε,
            ee ((h : ℝ) * (qLab b (X3 u v a c ε) (U3 u v a c ε) (A3 u v a c ε) (B3 u v a c ε) k : ℝ) / b)
          + fsum b R h) ∧
      R.card ≤ ∑ ε ∈ jvals (je3 u v) \ (QS ∪ LS),
          (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card + 60 ∧
      ∑ h ∈ sres b, ‖fsum b Sf h‖ ≤ (3 + 64 * (LL (b - 1) : ℝ) ^ 2 * (6 + 10 * q)) * b ∧
      ∑ ε ∈ QS, (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card ≤ Sf.card ∧
      ∀ ε₂ ∈ jvals (je2 u v),
        Sf.card + (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card ≤ b + 2 := by
  sorry

/-- a sum over a block of positions as a block sum from its first position -/
theorem blk_sum_eq_qsum {b : ℕ} {n : ℕ} (e : Fin n → ℕ) (len ε : ℕ) (X U α β : ℤ) :
    ∃ k₁ N : ℕ, N = (blk e 4 len ε).card ∧ ∀ h : ℤ,
      ∑ k ∈ blk e 4 len ε, ee ((h : ℝ) * (qLab b X U α β k : ℝ) / b) = qsum b X U α β k₁ N h := by
  sorry

end F12B
