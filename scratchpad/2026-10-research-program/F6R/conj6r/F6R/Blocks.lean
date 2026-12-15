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

/-- one pass of LOG -/
theorem rc_log_step (m : Mem) :
    execOps bLogBody m R.x = m R.x / m R.c2 ∧ execOps bLogBody m R.k = m R.k + m R.c1
      ∧ execOps bLogBody m R.flag = m R.x / m R.c2 - m R.c1
      ∧ ∀ r, r ∉ [R.x, R.k, R.flag] → execOps bLogBody m r = m r := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp [bLogBody, execOps, Op.exec, Op.val, Op.dest, R.x, R.k, R.flag, R.c1, R.c2]
  · simp [bLogBody, execOps, Op.exec, Op.val, Op.dest, R.x, R.k, R.flag, R.c1, R.c2]
  · simp [bLogBody, execOps, Op.exec, Op.val, Op.dest, R.x, R.k, R.flag, R.c1, R.c2]
  · intro r hr
    apply execOps_frame
    simp only [List.mem_cons, List.not_mem_nil, or_false, not_or] at hr
    simp [bLogBody, Op.dest]
    tauto

/-- **LOG** -/
theorem log_iter (k : ℕ) (m : Mem) (hc1 : m R.c1 = 1) (hc2 : m R.c2 = 2) (hx : m R.x = 2 ^ k)
    (hf : m R.flag = 2 ^ k - 1) (j : ℕ) (hj : j ≤ k) :
    iter bLogBody j m R.x = 2 ^ (k - j) ∧ iter bLogBody j m R.k = m R.k + j
      ∧ iter bLogBody j m R.flag = 2 ^ (k - j) - 1
      ∧ ∀ r, r ∉ [R.x, R.k, R.flag] → iter bLogBody j m r = m r := by
  induction j generalizing m k with
  | zero => simp [iter, hx, hf]
  | succ j ih =>
    obtain ⟨s1, s2, s3, s4⟩ := rc_log_step m
    have hdiv : 2 ^ k / 2 = 2 ^ (k - 1) := by
      rw [show 2 ^ k = 2 ^ (k - 1) * 2 by rw [← pow_succ]; congr 1; omega]
      simp
    have hx' : execOps bLogBody m R.x = 2 ^ (k - 1) := by rw [s1, hx, hc2, hdiv]
    have hf' : execOps bLogBody m R.flag = 2 ^ (k - 1) - 1 := by rw [s3, hx, hc2, hc1, hdiv]
    have hc1' : execOps bLogBody m R.c1 = 1 := by rw [s4 _ (by decide)]; exact hc1
    have hc2' : execOps bLogBody m R.c2 = 2 := by rw [s4 _ (by decide)]; exact hc2
    obtain ⟨i1, i2, i3, i4⟩ := ih (k - 1) (execOps bLogBody m) hc1' hc2' hx' hf' (by omega)
    have e : k - 1 - j = k - (j + 1) := by omega
    refine ⟨?_, ?_, ?_, ?_⟩
    · show iter bLogBody j (execOps bLogBody m) R.x = _
      rw [i1, e]
    · show iter bLogBody j (execOps bLogBody m) R.k = _
      rw [i2, s2, hc1]; ring
    · show iter bLogBody j (execOps bLogBody m) R.flag = _
      rw [i3, e]
    · intro r hr
      show iter bLogBody j (execOps bLogBody m) r = _
      rw [i4 r hr, s4 r hr]

/-- one pass of CSTAR -/
theorem rc_cstar_step (m : Mem) (hc1 : m R.c1 = 1) :
    execOps bCstarBody m R.cst = m R.cst + 1
      ∧ execOps bCstarBody m R.flag = (m R.X + 1 - (m R.cst + 1 + 1) ^ 5) * (m R.b + 1 - (m R.cst + 1 + 1))
      ∧ ∀ r, r ∉ [R.cst, R.t, R.u, R.v, R.w, R.flag] → execOps bCstarBody m r = m r := by
  refine ⟨?_, ?_, ?_⟩
  · simp [bCstarBody, bFlag, execOps, Op.exec, Op.val, Op.dest, hc1, R.cst, R.t, R.u, R.v, R.w, R.flag,
      R.c1, R.X, R.b]
  · simp [bCstarBody, bFlag, execOps, Op.exec, Op.val, Op.dest, hc1, R.cst, R.t, R.u, R.v, R.w, R.flag,
      R.c1, R.X, R.b]
    ring_nf
    simp
  · intro r hr
    apply execOps_frame
    simp only [List.mem_cons, List.not_mem_nil, or_false, not_or] at hr
    simp [bCstarBody, bFlag, Op.dest]
    tauto

/-- CSTAR from any candidate `c0` -/
theorem rc_cstar_gen (j : ℕ) : ∀ (m : Mem) (c0 : ℕ), m R.c1 = 1 → m R.cst = c0 →
    m R.flag = (m R.X + 1 - (c0 + 1) ^ 5) * (m R.b + 1 - (c0 + 1)) →
    iter bCstarBody j m R.cst = c0 + j
      ∧ iter bCstarBody j m R.flag = (m R.X + 1 - (c0 + j + 1) ^ 5) * (m R.b + 1 - (c0 + j + 1))
      ∧ ∀ r, r ∉ [R.cst, R.t, R.u, R.v, R.w, R.flag] → iter bCstarBody j m r = m r := by
  induction j with
  | zero => intro m c0 _ hcst hf; simp [iter, hcst, hf]
  | succ j ih =>
    intro m c0 hc1 hcst hf
    obtain ⟨s1, s2, s3⟩ := rc_cstar_step m hc1
    have hc1' : execOps bCstarBody m R.c1 = 1 := by rw [s3 _ (by decide)]; exact hc1
    have hX' : execOps bCstarBody m R.X = m R.X := s3 _ (by decide)
    have hb' : execOps bCstarBody m R.b = m R.b := s3 _ (by decide)
    have hcst' : execOps bCstarBody m R.cst = c0 + 1 := by rw [s1, hcst]
    have hf' : execOps bCstarBody m R.flag
        = (execOps bCstarBody m R.X + 1 - (c0 + 1 + 1) ^ 5) * (execOps bCstarBody m R.b + 1 - (c0 + 1 + 1)) := by
      rw [s2, hX', hb', hcst]
    obtain ⟨i1, i2, i3⟩ := ih (execOps bCstarBody m) (c0 + 1) hc1' hcst' hf'
    have e : c0 + 1 + j + 1 = c0 + (j + 1) + 1 := by omega
    refine ⟨?_, ?_, ?_⟩
    · show iter bCstarBody j (execOps bCstarBody m) R.cst = _
      rw [i1]; omega
    · show iter bCstarBody j (execOps bCstarBody m) R.flag = _
      rw [i2, hX', hb', e]
    · intro r hr
      show iter bCstarBody j (execOps bCstarBody m) r = _
      rw [i3 r hr, s3 r hr]

/-- **CSTAR**: after `j` passes the candidate is `j` and the flag is the test value at `j` -/
theorem cstar_iter (m : Mem) (hc1 : m R.c1 = 1) (hcst : m R.cst = 0)
    (hf : m R.flag = (m R.X + 1 - 1 ^ 5) * (m R.b + 1 - 1)) (j : ℕ) :
    iter bCstarBody j m R.cst = j
      ∧ iter bCstarBody j m R.flag = (m R.X + 1 - (j + 1) ^ 5) * (m R.b + 1 - (j + 1))
      ∧ ∀ r, r ∉ [R.cst, R.t, R.u, R.v, R.w, R.flag] → iter bCstarBody j m r = m r := by
  obtain ⟨i1, i2, i3⟩ := rc_cstar_gen j m 0 hc1 hcst (by simpa using hf)
  refine ⟨by simpa using i1, by simpa using i2, i3⟩

/-- one pass of the middle Horner loop -/
theorem rc_horner_step (m : Mem) (hc1 : m R.c1 = 1) (hc3 : m R.c3 = 3) (hz : m R.zero = 0) :
    execOps bHornerBody m R.S = m R.S * m R.Bm + (m R.DD + m R.pp * thirdN (m R.pp) 0 (m R.n1))
      ∧ execOps bHornerBody m R.n1 = m R.n1 + m R.d3
      ∧ execOps bHornerBody m R.i = m R.i - 1
      ∧ ∀ r, r ∉ [R.S, R.n1, R.i, R.aP, R.aN, R.aR, R.t, R.u, R.v] → execOps bHornerBody m r = m r := by
  have hfull : execOps bHornerBody m = execOps
      [Op.mul R.t R.pp R.aR, Op.add R.t R.DD R.t, Op.mul R.S R.S R.Bm, Op.add R.S R.S R.t,
       Op.add R.n1 R.n1 R.d3, Op.sub R.i R.i R.c1]
      (execOps bThird (execOps [cp R.aP R.zero, cp R.aN R.n1] m)) := by
    rw [show bHornerBody = [cp R.aP R.zero, cp R.aN R.n1] ++ bThird ++
      [Op.mul R.t R.pp R.aR, Op.add R.t R.DD R.t, Op.mul R.S R.S R.Bm, Op.add R.S R.S R.t,
       Op.add R.n1 R.n1 R.d3, Op.sub R.i R.i R.c1] from rfl, execOps_append, execOps_append]
  have h1aP : execOps [cp R.aP R.zero, cp R.aN R.n1] m R.aP = 0 := by
    simp [execOps, Op.exec, Op.val, Op.dest, hz, R.aP, R.aN, R.zero, R.n1]
  have h1aN : execOps [cp R.aP R.zero, cp R.aN R.n1] m R.aN = m R.n1 := by
    simp [execOps, Op.exec, Op.val, Op.dest, hz, R.aP, R.aN, R.zero, R.n1]
  have h1fr : ∀ r, r ≠ R.aP → r ≠ R.aN → execOps [cp R.aP R.zero, cp R.aN R.n1] m r = m r := by
    intro r h1 h2
    simp [execOps, Op.exec, Op.val, Op.dest, h1, h2]
  generalize hm1 : execOps [cp R.aP R.zero, cp R.aN R.n1] m = m1 at hfull h1aP h1aN h1fr
  obtain ⟨t1, t2⟩ := third_block m1 (by rw [h1fr _ (by decide) (by decide)]; exact hc3)
  have g : ∀ r, r ∉ [R.t, R.u, R.v, R.aR] → r ≠ R.aP → r ≠ R.aN → execOps bThird m1 r = m r := by
    intro r h1 h2 h3
    rw [t2 r h1, h1fr r h2 h3]
  have m2aR : execOps bThird m1 R.aR = thirdN (m R.pp) 0 (m R.n1) := by
    rw [t1, h1aP, h1aN, h1fr R.pp (by decide) (by decide)]
  have m2pp := g R.pp (by decide) (by decide) (by decide)
  have m2DD := g R.DD (by decide) (by decide) (by decide)
  have m2S := g R.S (by decide) (by decide) (by decide)
  have m2Bm := g R.Bm (by decide) (by decide) (by decide)
  have m2n1 := g R.n1 (by decide) (by decide) (by decide)
  have m2d3 := g R.d3 (by decide) (by decide) (by decide)
  have m2i := g R.i (by decide) (by decide) (by decide)
  have m2c1 := g R.c1 (by decide) (by decide) (by decide)
  have hfr : ∀ r, r ∉ [R.S, R.n1, R.i, R.aP, R.aN, R.aR, R.t, R.u, R.v] → execOps bHornerBody m r = m r := by
    intro r hr
    apply execOps_frame
    simp only [List.mem_cons, List.not_mem_nil, or_false, not_or] at hr
    simp [bHornerBody, bThird, Op.dest]
    tauto
  refine ⟨?_, ?_, ?_, hfr⟩ <;> rw [hfull] <;>
    generalize execOps bThird m1 = m2 at m2aR m2pp m2DD m2S m2Bm m2n1 m2d3 m2i m2c1
  · simp [execOps, Op.exec, Op.val, Op.dest, m2aR, m2pp, m2DD, m2S, m2Bm, R.t, R.pp, R.aR, R.DD, R.S,
      R.Bm, R.n1, R.d3, R.i, R.c1]
  · simp [execOps, Op.exec, Op.val, Op.dest, m2n1, m2d3, R.t, R.pp, R.aR, R.DD, R.S,
      R.Bm, R.n1, R.d3, R.i, R.c1]
  · simp [execOps, Op.exec, Op.val, Op.dest, m2i, m2c1, hc1, R.t, R.pp, R.aR, R.DD, R.S,
      R.Bm, R.n1, R.d3, R.i, R.c1]

/-- the middle Horner loop from any term `j0` -/
theorem rc_horner_gen (k : ℕ) (hk : 1 ≤ k) (j : ℕ) : ∀ (j0 : ℕ) (m : Mem), j0 + j ≤ F6A.ss k - 1 →
    m R.c1 = 1 → m R.c3 = 3 → m R.zero = 0 → m R.pp = F6A.pp k → m R.DD = F6A.DD k →
    m R.Bm = 2 ^ (k * F6A.mm k) → m R.d3 = 3 * F6A.DD k ^ 2 →
    m R.S = hsum k j0 → m R.n1 = N1 k + j0 * (3 * F6A.DD k ^ 2) →
    iter bHornerBody j m R.S = hsum k (j0 + j)
      ∧ iter bHornerBody j m R.n1 = N1 k + (j0 + j) * (3 * F6A.DD k ^ 2)
      ∧ iter bHornerBody j m R.i = m R.i - j
      ∧ ∀ r, r ∉ [R.S, R.n1, R.i, R.aP, R.aN, R.aR, R.t, R.u, R.v] → iter bHornerBody j m r = m r := by
  induction j with
  | zero => intro j0 m _ _ _ _ _ _ _ _ hS hn; simp [iter, hS, hn]
  | succ j ih =>
    intro j0 m hj hc1 hc3 hz hp hD hB hd hS hn
    obtain ⟨s1, s2, s3, s4⟩ := rc_horner_step m hc1 hc3 hz
    have hlt : j0 + 1 < F6A.ss k := by omega
    have hH : F6A.HH k (j0 + 1) = F6A.DD k := by simp [F6A.HH, hlt]
    have hS' : execOps bHornerBody m R.S = hsum k (j0 + 1) := by
      rw [s1, hS, hB, hD, hp, hn, hsum_succ, hH, TTmid_eq hk (by omega) hlt, Nat.add_sub_cancel]
    have hn' : execOps bHornerBody m R.n1 = N1 k + (j0 + 1) * (3 * F6A.DD k ^ 2) := by
      rw [s2, hn, hd]; ring
    obtain ⟨i1, i2, i3, i4⟩ := ih (j0 + 1) (execOps bHornerBody m) (by omega)
      (by rw [s4 _ (by decide)]; exact hc1) (by rw [s4 _ (by decide)]; exact hc3)
      (by rw [s4 _ (by decide)]; exact hz) (by rw [s4 _ (by decide)]; exact hp)
      (by rw [s4 _ (by decide)]; exact hD) (by rw [s4 _ (by decide)]; exact hB)
      (by rw [s4 _ (by decide)]; exact hd) hS' hn'
    have e : j0 + 1 + j = j0 + (j + 1) := by omega
    refine ⟨?_, ?_, ?_, ?_⟩
    · show iter bHornerBody j (execOps bHornerBody m) R.S = _
      rw [i1, e]
    · show iter bHornerBody j (execOps bHornerBody m) R.n1 = _
      rw [i2, e]
    · show iter bHornerBody j (execOps bHornerBody m) R.i = _
      rw [i3, s3]; omega
    · intro r hr
      show iter bHornerBody j (execOps bHornerBody m) r = _
      rw [i4 r hr, s4 r hr]

/-- **the middle Horner loop** -/
theorem horner_iter (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) (m : Mem) (hf : Holds (facts k 15) m)
    (j : ℕ) (hj : j ≤ F6A.ss k - 1) :
    iter bHornerBody j m R.S = hsum k j
      ∧ iter bHornerBody j m R.n1 = N1 k + j * (3 * F6A.DD k ^ 2)
      ∧ iter bHornerBody j m R.i = F6A.ss k - 1 - j
      ∧ ∀ r, r ∉ [R.S, R.n1, R.i, R.aP, R.aN, R.aR, R.t, R.u, R.v] → iter bHornerBody j m r = m r := by
  have hc1 : m R.c1 = 1 := hf (R.c1, 1) (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hc3 : m R.c3 = 3 := hf (R.c3, 3) (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hz : m R.zero = 0 := hf (R.zero, 0) (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hp : m R.pp = F6A.pp k := hf (R.pp, F6A.pp k) (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hD : m R.DD = F6A.DD k := hf (R.DD, F6A.DD k) (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hB : m R.Bm = 2 ^ (k * F6A.mm k) :=
    hf (R.Bm, 2 ^ (k * F6A.mm k)) (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hd : m R.d3 = 3 * F6A.DD k ^ 2 :=
    hf (R.d3, 3 * F6A.DD k ^ 2) (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hS : m R.S = hsum k 0 := hf (R.S, hsum k 0) (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hn : m R.n1 = N1 k := hf (R.n1, N1 k) (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hi : m R.i = F6A.ss k - 1 :=
    hf (R.i, F6A.ss k - 1) (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  obtain ⟨i1, i2, i3, i4⟩ := rc_horner_gen k (by omega) j 0 m (by omega) hc1 hc3 hz hp hD hB hd hS
    (by rw [hn]; ring)
  refine ⟨by simpa using i1, by simpa using i2, by rw [i3, hi], i4⟩

end F6R
