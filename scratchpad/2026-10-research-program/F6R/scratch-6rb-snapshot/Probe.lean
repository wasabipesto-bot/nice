import F6R.Blocks
namespace F6R
open Niceness

/-- registers to numerals, for `simp` -/
theorem reg_simps : R.t = 45 ∧ R.u = 46 := ⟨rfl, rfl⟩

set_option profiler true
set_option profiler.threshold 500

-- (1) the `third` block by plain simp
theorem third_block_probe (m : Mem) (hc3 : m R.c3 = 3) :
    execOps bThird m R.aR = thirdN (m R.pp) (m R.aP) (m R.aN)
      ∧ ∀ r, r ∉ [R.t, R.u, R.v, R.aR] → execOps bThird m r = m r := by
  constructor
  · simp [bThird, execOps, Op.exec, Op.val, Op.dest, Function.update_apply, thirdN, emodN, hc3,
      R.t, R.u, R.v, R.aR, R.aP, R.aN, R.pp, R.c3]
  · intro r hr
    apply execOps_frame
    simpa [bThird, Op.dest] using hr

-- (2) a two-operation block with the whole fact list framed (ops8)
theorem ops8_probe (k : ℕ) : OpsOK k 8 bPow1 := by
  intro m h
  have hfr : Holds (fC k) (execOps bPow1 m) := holds_frame bPow1 h (by decide +kernel)
  have hc1 : m R.c1 = 1 := h (R.c1, 1) (by simp [facts, fC, fParams, fBasic, fConsts])
  have hz : m R.zero = 0 := h (R.zero, 0) (by simp [facts, fC, fParams, fBasic, fConsts])
  have hmm : m R.mm = F6A.mm k := h (R.mm, F6A.mm k) (by simp [facts, fC, fParams, fBasic, fConsts])
  show Holds (fC k ++ [(R.Bm, 1), (R.i, F6A.mm k)]) (execOps bPow1 m)
  refine holds_append.2 ⟨hfr, ?_⟩
  intro rv hrv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
  rcases hrv with rfl | rfl
  · simp [bPow1, execOps, Op.exec, Op.val, Op.dest, Function.update_apply, hc1, hz, R.Bm, R.i, R.c1, R.zero, R.mm]
  · simp [bPow1, execOps, Op.exec, Op.val, Op.dest, Function.update_apply, hmm, hz, R.Bm, R.i, R.c1, R.zero, R.mm]

-- (3) a sub-block of bParams: split by `rfl`, read cells by simp, match the mirror lemma
def bP1 : List Op :=
  [Op.mul R.mm R.mu R.p2,
   Op.div R.t R.b R.p2, Op.mul R.t R.gam R.t, Op.sub R.t R.pp R.t, Op.div R.FF R.t R.c5,
   Op.div R.ss R.FF R.mm, Op.mul R.EE R.ss R.mm, Op.mod R.VV R.FF R.mm]

theorem bParams_split : bParams = bP1 ++ bParams.drop 8 := by decide +kernel

theorem bP1_spec (k : ℕ) (m : Mem) (hmu : m R.mu = F6A.mu k) (hp2 : m R.p2 = 2 ^ F6A.jj k)
    (hb : m R.b = 2 ^ k) (hg : m R.gam = F6A.gam k) (hpp : m R.pp = F6A.pp k) (h5 : m R.c5 = 5) :
    Holds [(R.mm, F6A.mm k), (R.FF, F6A.FF k), (R.ss, F6A.ss k), (R.EE, F6A.EE k), (R.VV, F6A.VV k)]
      (execOps bP1 m) := by
  intro rv hrv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
  rcases hrv with rfl | rfl | rfl | rfl | rfl <;>
    simp [bP1, execOps, Op.exec, Op.val, Op.dest, Function.update_apply, hmu, hp2, hb, hg, hpp, h5,
      R.mm, R.mu, R.p2, R.t, R.b, R.gam, R.pp, R.FF, R.c5, R.ss, R.EE, R.VV,
      F6A.mm, F6A.ss, F6A.EE, F6A.VV, FF_eq]

-- (4) the frame over the whole 99-operation block, for the facts of stage 4
theorem params_frame_probe (k : ℕ) (m : Mem) (h : Holds (fBasic k) m) : Holds (fBasic k) (execOps bParams m) :=
  holds_frame bParams h (by decide +kernel)

-- (5) reading through the split
theorem params_mm_probe (k : ℕ) (m : Mem) (hmu : m R.mu = F6A.mu k) (hp2 : m R.p2 = 2 ^ F6A.jj k) :
    execOps bParams m R.mm = F6A.mm k := by
  rw [bParams_split, execOps_append, execOps_frame _ _ _ (by decide +kernel)]
  simp [bP1, execOps, Op.exec, Op.val, Op.dest, Function.update_apply, hmu, hp2,
      R.mm, R.mu, R.p2, R.t, R.b, R.gam, R.pp, R.FF, R.c5, R.ss, R.EE, R.VV, F6A.mm]

-- (6) the pow loop, by induction
theorem pow_iter_probe (y B : ℕ) (hyB : y ≠ B) (hyi : y ≠ R.i) (hBi : B ≠ R.i) (hy1 : y ≠ R.c1)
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
      simp [bPowBody, execOps, Op.exec, Op.val, Op.dest, Function.update_apply, hyi.symm, hc1, hy1.symm, hi1]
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

end F6R
