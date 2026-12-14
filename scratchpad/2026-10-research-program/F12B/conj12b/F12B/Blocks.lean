import F12B.TwoRun
import F12B.Linear

/-!
# F12B.Blocks: linear structure of the labels, the partition of the positions by the junctions,
and niceness as a sum (PROOF §2 "A linear block …", "split k modulo q"; CHECK-B "Linear blocks")
-/

namespace F12B

open Finset WeylTop

/-- **square labels form a linear block**: step `-X mod m`, one cut -/
theorem sLab_linear {m : ℕ} (hm : 2 ≤ m) (X U : ℤ) (k₁ : ℕ) :
    ∃ B y₀ : ℕ, ∀ i, sLab (m + 1) X U (k₁ + i) = linLab m B ((-X) % (m : ℤ)).toNat y₀ i := by
  sorry

/-- **cube labels along a class modulo `q` with `m ∣ q X` form a linear block** -/
theorem qLab_linear {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (q k₀ : ℕ) (hq : 1 ≤ q)
    (hdiv : (m : ℤ) ∣ q * X) :
    ∃ B s y₀ : ℕ, ∀ i, qLab (m + 1) X U α β (k₀ + q * i) = linLab m B s y₀ i := by
  sorry

/-- the step of a square block has the same gcd with `m` as `X` -/
theorem gcd_step {m : ℕ} (hm : 1 ≤ m) (X : ℤ) :
    Nat.gcd ((-X) % (m : ℤ)).toNat m = Int.gcd X m := by
  sorry

section
variable {n : ℕ}

/-- on the block of `ε` the sums over the junctions are those at `ε` -/
theorem blk_const (e : Fin n → ℕ) (z : Fin n → ℤ) (q len ε : ℕ) {k : ℕ} (hk : k ∈ blk e q len ε) :
    JX e z k = JX e z ε ∧ JU e z k = JU e z ε ∧ JA e z k = JA e z ε := by
  sorry

/-- every position of a block is `q` above the last junction -/
theorem blk_free (e : Fin n → ℕ) (q len ε : ℕ) {k : ℕ} (hk : k ∈ blk e q len ε) :
    ∀ t, e t ≤ k → e t + q ≤ k := by
  sorry

/-- a block is an interval of positions -/
theorem blk_interval (e : Fin n → ℕ) (q len ε : ℕ) :
    ∃ k₁ N : ℕ, blk e q len ε = Finset.Ico k₁ (k₁ + N) := by
  sorry

/-- blocks of different junction values are disjoint -/
theorem blk_disjoint (e : Fin n → ℕ) (q len : ℕ) {ε ε' : ℕ} (hε : ε ∈ jvals e)
    (hε' : ε' ∈ jvals e) (hne : ε ≠ ε') : Disjoint (blk e q len ε) (blk e q len ε') := by
  sorry

/-- at most `q` positions per junction are in no block -/
theorem blk_cover (e : Fin n → ℕ) (q len : ℕ) (h0 : ∃ t, e t = 0) :
    ((range len).filter (fun k => ∀ ε ∈ jvals e, k ∉ blk e q len ε)).card ≤ q * n := by
  sorry

end

/-- niceness as a sum over the positions -/
theorem nice_sum {b n : ℕ} (hb : 2 ≤ b) (h : NiceDig b n) (F : ℕ → ℂ) :
    ∑ k ∈ range (Niceness.len b (n ^ 2)), F (Niceness.dig b (n ^ 2) k)
        + ∑ k ∈ range (Niceness.len b (n ^ 3)), F (Niceness.dig b (n ^ 3) k)
      = ∑ d ∈ range b, F d := by
  sorry

/-- at most two positions of a nice number carry a digit `0` or `b - 1` -/
theorem nice_extreme {b n : ℕ} (hb : 2 ≤ b) (h : NiceDig b n) :
    ((range (Niceness.len b (n ^ 2))).filter
        (fun k => Niceness.dig b (n ^ 2) k = 0 ∨ Niceness.dig b (n ^ 2) k = b - 1)).card
      + ((range (Niceness.len b (n ^ 3))).filter
        (fun k => Niceness.dig b (n ^ 3) k = 0 ∨ Niceness.dig b (n ^ 3) k = b - 1)).card ≤ 2 := by
  sorry

/-- the end blocks of the high run -/
theorem end_hi {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c) :
    u ≤ (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ((u + v) + v)).card + 4 ∧
    u ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v)).card + 6 := by
  sorry

/-- the end blocks of the low run -/
theorem end_lo {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c) :
    v ≤ (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) 0).card + 3 ∧
    v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) 0).card + 4 := by
  sorry

/-- the middle blocks `[v, v + w)` and `[2L + v - w, 2L + v)`, `w = min u v` -/
theorem mid_blocks {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (hT : TwoRun b n u v a c) :
    min u v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) v).card + 4 ∧
    min u v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v - min u v)).card + 4 := by
  sorry

/-- short low run: the three gaps cover all but `6v + 14` positions of the cube -/
theorem short_blocks_hi {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c)
    (hw : 2 * v < u) :
    3 * (u + v) ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (3 * v)).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ((u + v) + 2 * v)).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v)).card + 6 * v + 14 := by
  sorry

/-- short high run: the three gaps cover all but `6u + 14` positions of the cube -/
theorem short_blocks_lo {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c)
    (hw : 2 * u < v) :
    3 * (u + v) ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) 0).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (v + u)).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v))).card + 6 * u + 14 := by
  sorry

end F12B
