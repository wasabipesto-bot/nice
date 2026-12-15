import F6R.Arith

/-!
# F6R.Blocks: the reusable pieces of symbolic execution (BLUEPRINT-F6R §8): the `third` block, the generic
power loop (both proved), the LOG, CSTAR and Horner loops as closed forms of `iter`.
-/

namespace F6R

open Niceness

/-- **the `third` block** (proved: twelve operations by one `simp`) -/
theorem third_block (m : Mem) (hc3 : m R.c3 = 3) :
    execOps bThird m R.aR = thirdN (m R.pp) (m R.aP) (m R.aN)
      ∧ ∀ r, r ∉ [R.t, R.u, R.v, R.aR] → execOps bThird m r = m r := by
  constructor
  · simp [bThird, execOps, Op.exec, Op.val, Op.dest, thirdN, emodN, hc3,
      R.t, R.u, R.v, R.aR, R.aP, R.aN, R.pp, R.c3]
  · intro r hr
    apply execOps_frame
    simp only [List.mem_cons, List.not_mem_nil, or_false, not_or] at hr
    simp [bThird, Op.dest]
    tauto

/-- **the power loop**: `j` passes multiply `y` by `B ^ j` and lower the counter by `j` (proved) -/
theorem pow_iter (y B : ℕ) (hyB : y ≠ B) (hyi : y ≠ R.i) (hBi : B ≠ R.i) (hy1 : y ≠ R.c1)
    (m : Mem) (hc1 : m R.c1 = 1) (j : ℕ) :
    iter (bPowBody y B) j m y = m y * m B ^ j ∧ iter (bPowBody y B) j m R.i = m R.i - j
      ∧ ∀ r, r ≠ y → r ≠ R.i → iter (bPowBody y B) j m r = m r := by
  induction j generalizing m with
  | zero => simp [iter]
  | succ j ih =>
    have hi1 : R.i ≠ R.c1 := by decide
    have e1 : execOps (bPowBody y B) m y = m y * m B := by
      simp [bPowBody, execOps, Op.exec, Op.val, Op.dest, Function.update_apply, hyi]
    have e2 : execOps (bPowBody y B) m B = m B := by
      simp [bPowBody, execOps, Op.exec, Op.val, Op.dest, Function.update_apply, hyB.symm, hBi]
    have e3 : execOps (bPowBody y B) m R.i = m R.i - 1 := by
      simp [bPowBody, execOps, Op.exec, Op.val, Op.dest, Function.update_apply, hyi.symm, hc1, hy1.symm]
    have e4 : execOps (bPowBody y B) m R.c1 = 1 := by
      simp [bPowBody, execOps, Op.exec, Op.val, Op.dest, Function.update_apply, hy1.symm, hc1, hi1.symm]
    have e5 : ∀ r, r ≠ y → r ≠ R.i → execOps (bPowBody y B) m r = m r := by
      intro r h1 h2
      simp [bPowBody, execOps, Op.exec, Op.val, Op.dest, Function.update_apply, h1, h2]
    obtain ⟨i1, i2, i3⟩ := ih (execOps (bPowBody y B) m) e4
    refine ⟨?_, ?_, ?_⟩
    · show iter (bPowBody y B) j (execOps (bPowBody y B) m) y = _
      rw [i1, e1, e2]; ring
    · show iter (bPowBody y B) j (execOps (bPowBody y B) m) R.i = _
      rw [i2, e3]; omega
    · intro r h1 h2
      show iter (bPowBody y B) j (execOps (bPowBody y B) m) r = _
      rw [i3 r h1 h2, e5 r h1 h2]

/-- **LOG** -/
theorem log_iter (k : ℕ) (m : Mem) (hc1 : m R.c1 = 1) (hc2 : m R.c2 = 2) (hx : m R.x = 2 ^ k)
    (hf : m R.flag = 2 ^ k - 1) (j : ℕ) (hj : j ≤ k) :
    iter bLogBody j m R.x = 2 ^ (k - j) ∧ iter bLogBody j m R.k = m R.k + j
      ∧ iter bLogBody j m R.flag = 2 ^ (k - j) - 1
      ∧ ∀ r, r ∉ [R.x, R.k, R.flag] → iter bLogBody j m r = m r := by
  sorry

/-- **CSTAR**: after `j` passes the candidate is `j` and the flag is the test value at `j` -/
theorem cstar_iter (m : Mem) (hc1 : m R.c1 = 1) (hcst : m R.cst = 0)
    (hf : m R.flag = (m R.X + 1 - 1 ^ 5) * (m R.b + 1 - 1)) (j : ℕ) :
    iter bCstarBody j m R.cst = j
      ∧ iter bCstarBody j m R.flag = (m R.X + 1 - (j + 1) ^ 5) * (m R.b + 1 - (j + 1))
      ∧ ∀ r, r ∉ [R.cst, R.t, R.u, R.v, R.w, R.flag] → iter bCstarBody j m r = m r := by
  sorry

/-- **the middle Horner loop** -/
theorem horner_iter (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) (m : Mem) (hf : Holds (facts k 15) m)
    (j : ℕ) (hj : j ≤ F6A.ss k - 1) :
    iter bHornerBody j m R.S = hsum k j
      ∧ iter bHornerBody j m R.n1 = N1 k + j * (3 * F6A.DD k ^ 2)
      ∧ iter bHornerBody j m R.i = F6A.ss k - 1 - j
      ∧ ∀ r, r ∉ [R.S, R.n1, R.i, R.aP, R.aN, R.aR, R.t, R.u, R.v] → iter bHornerBody j m r = m r := by
  sorry

end F6R
