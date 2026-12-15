import F6R.Arith

/-!
# F6R.Blocks: the reusable pieces of symbolic execution (BLUEPRINT-F6R §8): the `third` block, the generic
power loop, the LOG, CSTAR and Horner loops as closed forms of `iter`, and the frame lemma for fact lists.
-/

namespace F6R

open Niceness

/-- facts about cells that a block does not write survive it -/
theorem holds_frame {L : List (ℕ × ℕ)} {m : Mem} (l : List Op) (h : Holds L m)
    (hd : ∀ rv ∈ L, rv.1 ∉ l.map Op.dest) : Holds L (execOps l m) := by
  intro rv hrv
  rw [execOps_frame l m rv.1 (hd rv hrv)]
  exact h rv hrv

theorem holds_append {L L' : List (ℕ × ℕ)} {m : Mem} : Holds (L ++ L') m ↔ Holds L m ∧ Holds L' m := by
  unfold Holds
  constructor
  · intro h
    exact ⟨fun rv hrv => h rv (List.mem_append_left _ hrv), fun rv hrv => h rv (List.mem_append_right _ hrv)⟩
  · rintro ⟨h1, h2⟩ rv hrv
    rcases List.mem_append.1 hrv with h | h
    · exact h1 rv h
    · exact h2 rv h

/-- **the `third` block** -/
theorem third_block (m : Mem) (hc3 : m R.c3 = 3) :
    execOps bThird m R.aR = thirdN (m R.pp) (m R.aP) (m R.aN)
      ∧ ∀ r, r ∉ [R.t, R.u, R.v, R.aR] → execOps bThird m r = m r := by
  sorry

/-- **the power loop**: `j` passes multiply `y` by `B ^ j` and lower the counter by `j` -/
theorem pow_iter (y B : ℕ) (hyB : y ≠ B) (hyi : y ≠ R.i) (hBi : B ≠ R.i) (hy1 : y ≠ R.c1)
    (m : Mem) (hc1 : m R.c1 = 1) (j : ℕ) :
    iter (bPowBody y B) j m y = m y * m B ^ j ∧ iter (bPowBody y B) j m R.i = m R.i - j
      ∧ ∀ r, r ≠ y → r ≠ R.i → iter (bPowBody y B) j m r = m r := by
  sorry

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
