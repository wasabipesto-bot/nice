import Ladder.ParamsJ

/-!
# KNice5.ParamsV: the parameters in a fixed base (BLUEPRINT-V §5.5, V-D5; PROOF §4)

Ladder's `tauJ`, `K1J`, `K2J`, `DJ`, `TJ` with `m := Y − 4`, `r := 446`; the hypothesis is
`G ^ 447 ≤ b` for a natural `G ≥ ⌊log₂ b⌋ + 5` in place of `GJ b m ^ (446 (r+1)) ≤ b ^ r`.
-/

set_option linter.unusedVariables false

open Finset WeylTop DigitSum Conj10 Ladder

namespace KNice5

/-- `λ' = ⌈log_b (kb)⌉` -/
def lamV (b k : ℕ) : ℕ := Nat.clog b (k * b)

/-- `Y = 8 + (b + 1)·λ'`: `b ^ Y ≥ b⁸ (kb)^(b+1)` -/
def YV (b k : ℕ) : ℕ := 8 + (b + 1) * lamV b k

/-- ladder's `m` -/
def mV (b k : ℕ) : ℕ := YV b k - 4

/-- the edge `D = (37548 Y + 2)(⌊log₂ b⌋ + 1)`; irreducible: elaborating `x ^ DV b k` must not
unfold the literal `446` (maximum recursion, BLUEPRINT-V Appendix A) -/
irreducible_def DV (b k : ℕ) : ℕ := DJ b (mV b k) 446

/-- `N′ = kb − 4D` -/
def NV (b k : ℕ) : ℕ := k * b - 4 * DV b k

theorem mV_add (b k : ℕ) : mV b k + 4 = YV b k := by unfold mV YV; omega

/-- what `G ^ 447 ≤ b` gives (PROOF Lemma 4.1 (a)) -/
theorem sizeV {b G : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) :
    5364 ≤ Nat.log 2 b ∧ 5369 ≤ G ∧ G ^ 446 ≤ b ∧ b ≠ 0 ∧ 2 ^ 5364 ≤ b := by
  sorry

/-- `b ^ Y ≥ b⁸ (kb)^(b+1)` and `5 ≤ λ'` -/
theorem YV_pow {b k : ℕ} (hb : 2 ≤ b) (hk : b ^ 4 ≤ k) :
    b ^ 8 * (k * b) ^ (b + 1) ≤ b ^ YV b k ∧ 5 ≤ lamV b k ∧ k * b ≤ b ^ lamV b k := by
  sorry

/-- `k` against the edge (PROOF Lemma 4.1 (c), (d)): `b ≤ 4D` and `20 (4D + 46 b)² ≤ k` -/
theorem DV_facts {b G k : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k) :
    b ≤ 4 * DV b k ∧ 20 * (4 * DV b k + 46 * b) ^ 2 ≤ k := by
  sorry

/-- PROOF Lemma 4.1 (e) in the form `etaV` needs -/
theorem w2_room {b G k w₂ : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k)
    (hw : k * b ≤ 3 * w₂) :
    2 * DV b k + (K1J (mV b k) 446 + 2) * (7 * (448 * YV b k + 2) * (Nat.log 2 b + 1)) ≤ w₂ := by
  sorry

/-- `HypL` for the fixed base (PROOF Lemma 4.2) -/
theorem hypV {b G k w₂ w₃ : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k)
    (hw : k * b ≤ 3 * w₂) (hw23 : w₂ ≤ w₃) :
    HypL b w₂ w₃ (DV b k) (K1J (mV b k) 446) (K2J (mV b k) 446) (b ^ tauJ (mV b k) 446)
      (QT b 257 84 1) (VT b (707 + 2) 232 2) (QT b 31 10 1) (VT b 73 26 2)
      (G : ℝ) (TJ b (mV b k) 446) (2 ^ 450 * (G : ℝ) ^ 14 / (b : ℝ) ^ YV b k) := by
  sorry

/-- `η_w ≤ 3/b^(447Y+1)` for `w₂ ≤ w ≤ kb` (PROOF Prop. 4.3, the η part) -/
theorem etaV {b G k w₂ w : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k)
    (hw2 : k * b ≤ 3 * w₂) (hw : w₂ ≤ w) (hwk : w ≤ k * b) :
    etaL b w (DV b k) (K1J (mV b k) 446) (K2J (mV b k) 446) (9 / 10)
      ≤ 3 / (b : ℝ) ^ (446 * YV b k + mV b k + 5) := by
  sorry

/-- `E_small + E_big ≤ b^(2−Y)` (PROOF Prop. 4.3, final lines; ladder's `eaddJ` pattern) -/
theorem eaddV {b G k w₂ w₃ : ℕ} (hG : G ^ 447 ≤ b) (hG1 : Nat.log 2 b + 5 ≤ G) (hk : b ^ 4 ≤ k)
    (hw : w₂ + w₃ = k * b) (hw2 : k * b ≤ 3 * w₂) (hw23 : w₂ ≤ w₃) :
    2 ^ 450 * (G : ℝ) ^ 14 / (b : ℝ) ^ YV b k
        + EbigL b w₂ w₃ (DV b k) (K1J (mV b k) 446) (K2J (mV b k) 446) (b ^ tauJ (mV b k) 446)
            (QT b 257 84 1) (VT b (707 + 2) 232 2) (QT b 31 10 1) (VT b 73 26 2) (G : ℝ) (9 / 10)
      ≤ 1 / (b : ℝ) ^ (YV b k - 2) := by
  sorry

end KNice5
