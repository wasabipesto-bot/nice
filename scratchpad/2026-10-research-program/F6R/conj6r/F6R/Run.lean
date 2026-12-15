import F6R.Blocks

/-!
# F6R.Run: the seventeen value statements, the seventeen segments and the run of the whole program
(BLUEPRINT-F6R §6, §8). Moved verbatim from `F6R.Spec` by the integrator (S0b) so that the legs proving the
value statements have `F6R.Arith` and `F6R.Blocks` in scope; no statement changed.
-/

namespace F6R

open Niceness

/-! ## The seventeen value statements (legs B, C, D) -/

/-- the pass counts are at most `2 ^ k` -/
theorem passes_le {k : ℕ} (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    k ≤ 2 ^ k ∧ F6A.jj k ≤ 2 ^ k ∧ F6A.tnum k ≤ 2 ^ k ∧ F6A.cstar k ≤ 2 ^ k ∧ F6A.mm k ≤ 2 ^ k
      ∧ F6A.LL k - 3 ≤ 2 ^ k ∧ F6A.ss k ≤ 2 ^ k ∧ F6A.ss k - 1 ≤ 2 ^ k := by
  obtain ⟨hm, hL, _, _, hm2, _⟩ := size_facts hk h4
  have hkb : k ≤ 2 ^ k := Nat.lt_two_pow_self.le
  have hjj : F6A.jj k ≤ k := le_trans F6A.z_jj_le (by omega)
  have ht : F6A.tnum k ≤ 3 := by unfold F6A.tnum; split_ifs <;> omega
  have h8 : 8 ≤ 2 ^ k := by
    calc 8 = 2 ^ 3 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) (by omega)
  have hc : F6A.cstar k ≤ 2 ^ k := by unfold F6A.cstar; exact Nat.findGreatest_le _
  have hsE : F6A.ss k ≤ F6A.EE k := by unfold F6A.EE; exact Nat.le_mul_of_pos_right _ (by omega)
  have hEL : F6A.EE k ≤ F6A.LL k := by have := (size_facts hk h4).2.2.1; omega
  refine ⟨hkb, by omega, by omega, hc, by omega, by omega, by omega, by omega⟩

/-- constants, entry of LOG -/
theorem ops0 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : OpsOK k 0 (bConsts ++ bLogInit) := by
  intro m h
  have hb : m R.b = 2 ^ k := h (R.b, 2 ^ k) (by simp [facts])
  have hz : m R.zero = 0 := h (R.zero, 0) (by simp [facts])
  have hk0 : m R.k = 0 := h (R.k, 0) (by simp [facts])
  have hcst : m R.cst = 0 := h (R.cst, 0) (by simp [facts])
  simp only [Holds, facts, fConsts, List.cons_append, List.nil_append, List.mem_cons, List.not_mem_nil,
    or_false, forall_eq_or_imp, forall_eq]
  and_intros <;> simp [bConsts, bLogInit, execOps, Op.exec, Op.val, Op.dest, hb, hz, hk0, hcst]
/-- facts about cells outside `ex` survive a change of memory that keeps every cell outside `ex` (the side
condition a closed Boolean, as in `holds_frame'`) -/
theorem rc_holds_keep {L : List (ℕ × ℕ)} {m m' : Mem} {regs ex : List ℕ} (h : Holds L m)
    (hL : L.map Prod.fst = regs) (hd : (regs.all fun r => !ex.contains r) = true)
    (hfr : ∀ r, r ∉ ex → m' r = m r) : Holds L m' := by
  intro rv hrv
  have h1 : rv.1 ∈ regs := hL ▸ List.mem_map.2 ⟨rv, hrv, rfl⟩
  have h2 := List.all_eq_true.1 hd rv.1 h1
  rw [hfr rv.1 (by simpa using h2)]
  exact h rv hrv

/-- a number at most `2 ^ k` is below `2 ^ U k` -/
theorem rc_small_lt_U {k x : ℕ} (hk : 1 ≤ k) (hx : x ≤ 2 ^ k) : x < 2 ^ U k := by
  refine lt_of_le_of_lt hx (Nat.pow_lt_pow_right (by norm_num) ?_)
  unfold U
  have h2 : 2 ≤ 2 ^ k := by
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
  nlinarith

/-- LOG: `k` passes -/
theorem loop1 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : LoopOK k 1 R.flag bLogBody [R.k] k := by
  intro m h
  have h' : Holds (fConsts ++ [(R.b, 2 ^ k), (R.k, 0), (R.cst, 0), (R.x, 2 ^ k), (R.flag, 2 ^ k - 1)]) m := h
  have hc1 : m R.c1 = 1 := h' (R.c1, 1) (by simp [fConsts])
  have hc2 : m R.c2 = 2 := h' (R.c2, 2) (by simp [fConsts])
  have hx : m R.x = 2 ^ k := h' (R.x, 2 ^ k) (by simp [fConsts])
  have hf : m R.flag = 2 ^ k - 1 := h' (R.flag, 2 ^ k - 1) (by simp [fConsts])
  have hk0 : m R.k = 0 := h' (R.k, 0) (by simp [fConsts])
  have hb : m R.b = 2 ^ k := h' (R.b, 2 ^ k) (by simp [fConsts])
  have hcst : m R.cst = 0 := h' (R.cst, 0) (by simp [fConsts])
  have L := fun j (hj : j ≤ k) => log_iter k m hc1 hc2 hx hf j hj
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro j hj
    rw [(L j hj.le).2.2.1]
    have : 2 ≤ 2 ^ (k - j) := by
      calc 2 = 2 ^ 1 := by norm_num
        _ ≤ 2 ^ (k - j) := Nat.pow_le_pow_right (by norm_num) (by omega)
    omega
  · rw [(L k le_rfl).2.2.1]; simp
  · obtain ⟨_, i2, _, i4⟩ := L k le_rfl
    show Holds (fConsts ++ [(R.b, 2 ^ k), (R.k, k), (R.cst, 0)]) _
    refine holds_append.2 ⟨rc_holds_keep (holds_append.1 h').1 rfl (by decide +kernel) i4, ?_⟩
    intro rv hrv
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
    rcases hrv with rfl | rfl | rfl <;> dsimp only
    · rw [i4 R.b (by decide)]; exact hb
    · rw [i2, hk0]; simp
    · rw [i4 R.cst (by decide)]; exact hcst
  · intro j hj r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    subst hr
    rw [(L j hj).2.1, hk0]
    exact rc_small_lt_U (by omega) (by have : k ≤ 2 ^ k := Nat.lt_two_pow_self.le; omega)
/-- `k % 2 … j, tnum` -/
theorem ops2 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : OpsOK k 2 bBasic := by
  intro m h
  have hfr : Holds (facts k 2) (execOps bBasic m) :=
    holds_frame' bBasic h (regs := (facts 0 2).map Prod.fst) rfl (by decide +kernel)
  have g : ∀ r v, (r, v) ∈ facts k 2 → m r = v := fun r v hm => h (r, v) hm
  have hz : m R.zero = 0 := g _ _ (by simp [facts, fConsts])
  have hc1 : m R.c1 = 1 := g _ _ (by simp [facts, fConsts])
  have hc2 : m R.c2 = 2 := g _ _ (by simp [facts, fConsts])
  have hc3 : m R.c3 = 3 := g _ _ (by simp [facts, fConsts])
  have hc4 : m R.c4 = 4 := g _ _ (by simp [facts, fConsts])
  have hc5 : m R.c5 = 5 := g _ _ (by simp [facts, fConsts])
  have hc6 : m R.c6 = 6 := g _ _ (by simp [facts, fConsts])
  have hc10 : m R.c10 = 10 := g _ _ (by simp [facts, fConsts])
  have hc12 : m R.c12 = 12 := g _ _ (by simp [facts, fConsts])
  have hc15 : m R.c15 = 15 := g _ _ (by simp [facts, fConsts])
  have hb : m R.b = 2 ^ k := g _ _ (by simp [facts, fConsts])
  have hkk : m R.k = k := g _ _ (by simp [facts, fConsts])
  simp only [Holds, facts, fBasic, fConsts, List.cons_append, List.nil_append, List.mem_cons,
    List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  and_intros <;>
    first
    | (refine hfr (_, _) ?_; simp [facts, fConsts]; done)
    | simp [bBasic, execOps, Op.exec, Op.val, Op.dest, hz, hc1, hc2, hc3, hc4, hc5, hc6, hc10, hc12, hc15,
        hb, hkk, F6A.pp, F6A.LL, mu_eq, gam_eq, jj_eq, tnum_eq]
/-- a power loop from `y = 1`, `i = n`: `n` passes, `y = B ^ n` -/
theorem rc_pow_loop (y B : ℕ) (hyB : y ≠ B) (hyi : y ≠ R.i) (hBi : B ≠ R.i) (hy1 : y ≠ R.c1)
    (m : Mem) (hc1 : m R.c1 = 1) {n : ℕ} (hi : m R.i = n) (hy : m y = 1) :
    (∀ j < n, iter (bPowBody y B) j m R.i ≠ 0) ∧ iter (bPowBody y B) n m R.i = 0
      ∧ iter (bPowBody y B) n m y = m B ^ n ∧ (∀ j ≤ n, iter (bPowBody y B) j m y = m B ^ j)
      ∧ ∀ r, r ∉ [y, R.i] → iter (bPowBody y B) n m r = m r := by
  have P := pow_iter y B hyB hyi hBi hy1 m hc1
  refine ⟨fun j hj => by rw [(P j).2.1, hi]; omega, by rw [(P n).2.1, hi]; simp,
    by rw [(P n).1, hy, one_mul], fun j _ => by rw [(P j).1, hy, one_mul], fun r hr => ?_⟩
  simp only [List.mem_cons, List.not_mem_nil, or_false, not_or] at hr
  exact (P n).2.2 r hr.1 hr.2

/-- `2 ^ j`: `j` passes -/
theorem loop3 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    LoopOK k 3 R.i (bPowBody R.p2 R.c2) [R.p2] (F6A.jj k) := by
  intro m h
  have h' : Holds (fBasic k ++ [(R.cst, 0), (R.p2, 1), (R.i, F6A.jj k)]) m := h
  have hc1 : m R.c1 = 1 := h' (R.c1, 1) (by simp [fBasic, fConsts])
  have hc2 : m R.c2 = 2 := h' (R.c2, 2) (by simp [fBasic, fConsts])
  have hcst : m R.cst = 0 := h' (R.cst, 0) (by simp [fBasic, fConsts])
  have hy : m R.p2 = 1 := h' (R.p2, 1) (by simp [fBasic, fConsts])
  have hi : m R.i = F6A.jj k := h' (R.i, F6A.jj k) (by simp [fBasic, fConsts])
  obtain ⟨a1, a2, a3, a4, a5⟩ := rc_pow_loop R.p2 R.c2 (by decide) (by decide) (by decide) (by decide)
    m hc1 hi hy
  refine ⟨a1, a2, ?_, ?_⟩
  · show Holds (fBasic k ++ [(R.cst, 0), (R.p2, 2 ^ F6A.jj k)]) _
    refine holds_append.2 ⟨rc_holds_keep (holds_append.1 h').1 (fst_fBasic k) (by decide +kernel) a5, ?_⟩
    intro rv hrv
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
    rcases hrv with rfl | rfl <;> dsimp only
    · rw [a5 R.cst (by decide)]; exact hcst
    · rw [a3, hc2]
  · intro j hj r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    subst hr
    rw [a4 j hj, hc2]
    have hjj : F6A.jj k ≤ k := le_trans F6A.z_jj_le (by omega)
    exact rc_small_lt_U (by omega) (Nat.pow_le_pow_right (by norm_num) (by omega))
/-! ### `ops4`: `bParams` in nine sub-blocks (BLUEPRINT-F6R §8 table), one stage list per sub-block -/

open Op in
/-- operations 0–7: m, F, s, E, V -/
private def re_P0 : List Op :=
  [mul R.mm R.mu R.p2,
   div R.t R.b R.p2, mul R.t R.gam R.t, sub R.t R.pp R.t, div R.FF R.t R.c5,
   div R.ss R.FF R.mm, mul R.EE R.ss R.mm, mod R.VV R.FF R.mm]
open Op in
/-- operations 8–16: J, D -/
private def re_P1 : List Op :=
  [mul R.t R.c2 R.mm, add R.t R.pp R.t, mod R.t R.t R.c3, add R.t R.t R.c1, div R.t R.t R.c2,
   add R.JJ R.t R.c1,
   mul R.t R.JJ R.pp, sub R.t R.t R.mm, div R.DD R.t R.c3]
open Op in
/-- operations 17–30: v₀, v₂ -/
private def re_P2 : List Op :=
  [mul R.t R.c6 R.VV, sub R.u R.t R.c36, add R.w R.pp R.ss, add R.w R.w R.t, add R.w R.w R.u,
   sub R.w R.w R.c30, add R.w R.w R.c11, div R.w R.w R.c12,
   mod R.t R.w R.c3, sub R.t R.c3 R.t, mod R.t R.t R.c3, mul R.t R.t R.ne, add R.v0 R.w R.t,
   sub R.v2 R.v0 R.VV]
/-- operations 31–32: the arguments of the first `third` -/
private def re_P3a : List Op := [cp R.aP R.v0, cp R.aN R.zero]
/-- operations 31–45: h -/
private def re_P3 : List Op := re_P3a ++ bThird ++ [cp R.hh R.aR]
open Op in
/-- operations 46–47: the arguments of the second `third` -/
private def re_P4a : List Op := [cp R.aP R.zero, add R.aN R.v2 R.mm]
/-- operations 46–60: z -/
private def re_P4 : List Op := re_P4a ++ bThird ++ [cp R.zz R.aR]
open Op in
/-- operations 61–74: κ₀⁺, κ₀⁻, κ₂, β -/
private def re_P5 : List Op :=
  [mul R.t R.c3 R.hh, sub R.u R.t R.v0, div R.k0P R.u R.pp,
   sub R.u R.v0 R.t, add R.u R.u R.pp, sub R.u R.u R.c1, div R.k0N R.u R.pp,
   add R.t R.v2 R.mm, mul R.u R.c3 R.zz, add R.t R.t R.u, div R.kap2 R.t R.pp,
   sub R.t R.mm R.c1, mul R.t R.mm R.t, div R.bet R.t R.c2]
open Op in
/-- operations 75–85: a -/
private def re_P6 : List Op :=
  [mul R.t R.c4 R.pp, add R.t R.t R.c45, div R.w R.t R.c90,
   mod R.u R.k0P R.c3, add R.u R.u R.c3, add R.v R.k0N R.w, mod R.v R.v R.c3, sub R.u R.u R.v,
   mod R.u R.u R.c3, mul R.u R.u R.ne, add R.aa R.w R.u]
open Op in
/-- operations 86–96: c -/
private def re_P7 : List Op :=
  [mul R.t R.c7 R.pp, add R.t R.t R.c45, div R.w R.t R.c90,
   add R.u R.c1 R.c3, add R.v R.ss R.kap2, add R.v R.v R.w, mod R.v R.v R.c3, sub R.u R.u R.v,
   mod R.u R.u R.c3, mul R.u R.u R.ne, add R.cc R.w R.u]
/-- operations 97–98: entry of the loop for `X` -/
private def re_P8 : List Op := [cp R.X R.c1, cp R.i R.tn]

private theorem re_split :
    bParams = re_P0 ++ re_P1 ++ re_P2 ++ re_P3 ++ re_P4 ++ re_P5 ++ re_P6 ++ re_P7 ++ re_P8 := by
  decide +kernel

/-- the facts after each sub-block -/
private def re_L1 (k : ℕ) : List (ℕ × ℕ) := facts k 4 ++
  [(R.mm, F6A.mm k), (R.FF, F6A.FF k), (R.ss, F6A.ss k), (R.EE, F6A.EE k), (R.VV, F6A.VV k)]
private def re_L2 (k : ℕ) : List (ℕ × ℕ) := re_L1 k ++ [(R.JJ, F6A.JJ k), (R.DD, F6A.DD k)]
private def re_L3 (k : ℕ) : List (ℕ × ℕ) := re_L2 k ++ [(R.v0, F6A.v0 k), (R.v2, F6A.v2 k)]
private def re_L4 (k : ℕ) : List (ℕ × ℕ) := re_L3 k ++ [(R.hh, F6A.hh k)]
private def re_L5 (k : ℕ) : List (ℕ × ℕ) := re_L4 k ++ [(R.zz, F6A.zz k)]
private def re_L6 (k : ℕ) : List (ℕ × ℕ) :=
  re_L5 k ++ [(R.k0P, kap0P k), (R.k0N, kap0N k), (R.kap2, kap2N k), (R.bet, F6A.bet k)]
private def re_L7 (k : ℕ) : List (ℕ × ℕ) := re_L6 k ++ [(R.aa, F6A.aa k)]
private def re_L8 (k : ℕ) : List (ℕ × ℕ) := re_L7 k ++ [(R.cc, F6A.cc k)]
private def re_L9 (k : ℕ) : List (ℕ × ℕ) := re_L8 k ++ [(R.X, 1), (R.i, F6A.tnum k)]

private theorem re_fst0 (k : ℕ) : (facts k 4).map Prod.fst = (facts 0 4).map Prod.fst := rfl
private theorem re_fst1 (k : ℕ) : (re_L1 k).map Prod.fst = (re_L1 0).map Prod.fst := rfl
private theorem re_fst2 (k : ℕ) : (re_L2 k).map Prod.fst = (re_L2 0).map Prod.fst := rfl
private theorem re_fst3 (k : ℕ) : (re_L3 k).map Prod.fst = (re_L3 0).map Prod.fst := rfl
private theorem re_fst4 (k : ℕ) : (re_L4 k).map Prod.fst = (re_L4 0).map Prod.fst := rfl
private theorem re_fst5 (k : ℕ) : (re_L5 k).map Prod.fst = (re_L5 0).map Prod.fst := rfl
private theorem re_fst6 (k : ℕ) : (re_L6 k).map Prod.fst = (re_L6 0).map Prod.fst := rfl
private theorem re_fst7 (k : ℕ) : (re_L7 k).map Prod.fst = (re_L7 0).map Prod.fst := rfl
private theorem re_fst8 (k : ℕ) : (re_L8 k).map Prod.fst = (re_L8 0).map Prod.fst := rfl

/-- sub-block a (operations 75–85), against `aa_eq` -/
private theorem re_st7 (k : ℕ) (hk : 1 ≤ k) (m : Mem) (h : Holds (re_L6 k) m) :
    Holds (re_L7 k) (execOps re_P6 m) := by
  have hfr : Holds (re_L6 k) (execOps re_P6 m) := holds_frame' re_P6 h (re_fst6 k) (by decide +kernel)
  have hpp : m R.pp = F6A.pp k := h (R.pp, F6A.pp k) (by
    simp [re_L6, re_L5, re_L4, re_L3, re_L2, re_L1, facts, fBasic])
  have hkP : m R.k0P = kap0P k := h (R.k0P, kap0P k) (by simp [re_L6])
  have hkN : m R.k0N = kap0N k := h (R.k0N, kap0N k) (by simp [re_L6])
  have hne : m R.ne = 1 - k % 2 := h (R.ne, 1 - k % 2) (by
    simp [re_L6, re_L5, re_L4, re_L3, re_L2, re_L1, facts, fBasic])
  have hc3 : m R.c3 = 3 := h (R.c3, 3) (by
    simp [re_L6, re_L5, re_L4, re_L3, re_L2, re_L1, facts, fBasic, fConsts])
  have hc4 : m R.c4 = 4 := h (R.c4, 4) (by
    simp [re_L6, re_L5, re_L4, re_L3, re_L2, re_L1, facts, fBasic, fConsts])
  have hc45 : m R.c45 = 45 := h (R.c45, 45) (by
    simp [re_L6, re_L5, re_L4, re_L3, re_L2, re_L1, facts, fBasic, fConsts])
  have hc90 : m R.c90 = 90 := h (R.c90, 90) (by
    simp [re_L6, re_L5, re_L4, re_L3, re_L2, re_L1, facts, fBasic, fConsts])
  refine holds_append.2 ⟨hfr, ?_⟩
  intro rv hrv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
  subst hrv
  simp [re_P6, execOps, Op.exec, Op.val, Op.dest, hpp, hkP, hkN, hne, hc3, hc4, hc45, hc90, aa_eq hk,
    R.t, R.c4, R.pp, R.c45, R.w, R.c90, R.u, R.k0P, R.c3, R.v, R.k0N, R.ne, R.aa]

/-- sub-block c (operations 86–96), against `cc_eq` -/
private theorem re_st8 (k : ℕ) (hk : 1 ≤ k) (m : Mem) (h : Holds (re_L7 k) m) :
    Holds (re_L8 k) (execOps re_P7 m) := by
  have hfr : Holds (re_L7 k) (execOps re_P7 m) := holds_frame' re_P7 h (re_fst7 k) (by decide +kernel)
  have hpp : m R.pp = F6A.pp k := h (R.pp, F6A.pp k) (by
    simp [re_L7, re_L6, re_L5, re_L4, re_L3, re_L2, re_L1, facts, fBasic])
  have hss : m R.ss = F6A.ss k := h (R.ss, F6A.ss k) (by
    simp [re_L7, re_L6, re_L5, re_L4, re_L3, re_L2, re_L1])
  have hk2 : m R.kap2 = kap2N k := h (R.kap2, kap2N k) (by simp [re_L7, re_L6])
  have hne : m R.ne = 1 - k % 2 := h (R.ne, 1 - k % 2) (by
    simp [re_L7, re_L6, re_L5, re_L4, re_L3, re_L2, re_L1, facts, fBasic])
  have hc1 : m R.c1 = 1 := h (R.c1, 1) (by
    simp [re_L7, re_L6, re_L5, re_L4, re_L3, re_L2, re_L1, facts, fBasic, fConsts])
  have hc3 : m R.c3 = 3 := h (R.c3, 3) (by
    simp [re_L7, re_L6, re_L5, re_L4, re_L3, re_L2, re_L1, facts, fBasic, fConsts])
  have hc7 : m R.c7 = 7 := h (R.c7, 7) (by
    simp [re_L7, re_L6, re_L5, re_L4, re_L3, re_L2, re_L1, facts, fBasic, fConsts])
  have hc45 : m R.c45 = 45 := h (R.c45, 45) (by
    simp [re_L7, re_L6, re_L5, re_L4, re_L3, re_L2, re_L1, facts, fBasic, fConsts])
  have hc90 : m R.c90 = 90 := h (R.c90, 90) (by
    simp [re_L7, re_L6, re_L5, re_L4, re_L3, re_L2, re_L1, facts, fBasic, fConsts])
  refine holds_append.2 ⟨hfr, ?_⟩
  intro rv hrv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
  subst hrv
  simp [re_P7, execOps, Op.exec, Op.val, Op.dest, hpp, hss, hk2, hne, hc1, hc3, hc7, hc45, hc90, cc_eq hk,
    R.t, R.c7, R.pp, R.c45, R.w, R.c90, R.u, R.c1, R.c3, R.v, R.ss, R.kap2, R.ne, R.cc]


/-- membership of a fact in a stage list -/
local macro "re_mem" : tactic =>
  `(tactic| simp [re_L8, re_L7, re_L6, re_L5, re_L4, re_L3, re_L2, re_L1, facts, fBasic, fConsts])

/-- sub-block m, F, s, E, V (operations 0–7) -/
private theorem re_st1 (k : ℕ) (m : Mem) (h : Holds (facts k 4) m) :
    Holds (re_L1 k) (execOps re_P0 m) := by
  have hfr : Holds (facts k 4) (execOps re_P0 m) := holds_frame' re_P0 h (re_fst0 k) (by decide +kernel)
  have hmu : m R.mu = F6A.mu k := h (R.mu, F6A.mu k) (by re_mem)
  have hp2 : m R.p2 = 2 ^ F6A.jj k := h (R.p2, 2 ^ F6A.jj k) (by re_mem)
  have hb : m R.b = 2 ^ k := h (R.b, 2 ^ k) (by re_mem)
  have hgam : m R.gam = F6A.gam k := h (R.gam, F6A.gam k) (by re_mem)
  have hpp : m R.pp = F6A.pp k := h (R.pp, F6A.pp k) (by re_mem)
  have hc5 : m R.c5 = 5 := h (R.c5, 5) (by re_mem)
  refine holds_append.2 ⟨hfr, ?_⟩
  intro rv hrv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
  rcases hrv with rfl | rfl | rfl | rfl | rfl <;>
  simp [re_P0, execOps, Op.exec, Op.val, Op.dest, hmu, hp2, hb, hgam, hpp, hc5, FF_eq,
    F6A.mm, F6A.ss, F6A.EE, F6A.VV,
    R.mm, R.mu, R.p2, R.t, R.b, R.gam, R.pp, R.FF, R.c5, R.ss, R.EE, R.VV]

/-- sub-block J, D (operations 8–16) -/
private theorem re_st2 (k : ℕ) (m : Mem) (h : Holds (re_L1 k) m) :
    Holds (re_L2 k) (execOps re_P1 m) := by
  have hfr : Holds (re_L1 k) (execOps re_P1 m) := holds_frame' re_P1 h (re_fst1 k) (by decide +kernel)
  have hmm : m R.mm = F6A.mm k := h (R.mm, F6A.mm k) (by re_mem)
  have hpp : m R.pp = F6A.pp k := h (R.pp, F6A.pp k) (by re_mem)
  have hc1 : m R.c1 = 1 := h (R.c1, 1) (by re_mem)
  have hc2 : m R.c2 = 2 := h (R.c2, 2) (by re_mem)
  have hc3 : m R.c3 = 3 := h (R.c3, 3) (by re_mem)
  refine holds_append.2 ⟨hfr, ?_⟩
  intro rv hrv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
  rcases hrv with rfl | rfl <;>
  simp [re_P1, execOps, Op.exec, Op.val, Op.dest, hmm, hpp, hc1, hc2, hc3, JJ_eq, F6A.DD,
    R.t, R.c2, R.mm, R.pp, R.c3, R.c1, R.JJ, R.DD]

/-- sub-block v₀, v₂ (operations 17–30) -/
private theorem re_st3 (k : ℕ) (m : Mem) (h : Holds (re_L2 k) m) :
    Holds (re_L3 k) (execOps re_P2 m) := by
  have hfr : Holds (re_L2 k) (execOps re_P2 m) := holds_frame' re_P2 h (re_fst2 k) (by decide +kernel)
  have hVV : m R.VV = F6A.VV k := h (R.VV, F6A.VV k) (by re_mem)
  have hss : m R.ss = F6A.ss k := h (R.ss, F6A.ss k) (by re_mem)
  have hpp : m R.pp = F6A.pp k := h (R.pp, F6A.pp k) (by re_mem)
  have hne : m R.ne = 1 - k % 2 := h (R.ne, 1 - k % 2) (by re_mem)
  have hc3 : m R.c3 = 3 := h (R.c3, 3) (by re_mem)
  have hc6 : m R.c6 = 6 := h (R.c6, 6) (by re_mem)
  have hc11 : m R.c11 = 11 := h (R.c11, 11) (by re_mem)
  have hc12 : m R.c12 = 12 := h (R.c12, 12) (by re_mem)
  have hc30 : m R.c30 = 30 := h (R.c30, 30) (by re_mem)
  have hc36 : m R.c36 = 36 := h (R.c36, 36) (by re_mem)
  refine holds_append.2 ⟨hfr, ?_⟩
  intro rv hrv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
  rcases hrv with rfl | rfl <;>
  simp [re_P2, execOps, Op.exec, Op.val, Op.dest, hVV, hss, hpp, hne, hc3, hc6, hc11, hc12, hc30, hc36,
    v0_eq, v0w, F6A.v2,
    R.t, R.c6, R.VV, R.u, R.c36, R.w, R.pp, R.ss, R.c30, R.c11, R.c12, R.c3, R.ne, R.v0, R.v2]

/-- sub-block h (operations 31–45): the first `third` block, by `third_block` -/
private theorem re_st4 (k : ℕ) (hk : 1 ≤ k) (m : Mem) (h : Holds (re_L3 k) m) :
    Holds (re_L4 k) (execOps re_P3 m) := by
  have hfr : Holds (re_L3 k) (execOps re_P3 m) := holds_frame' re_P3 h (re_fst3 k) (by decide +kernel)
  have hpp : m R.pp = F6A.pp k := h (R.pp, F6A.pp k) (by re_mem)
  have hv0 : m R.v0 = F6A.v0 k := h (R.v0, F6A.v0 k) (by re_mem)
  have hz : m R.zero = 0 := h (R.zero, 0) (by re_mem)
  have hc3 : m R.c3 = 3 := h (R.c3, 3) (by re_mem)
  have e1 : execOps re_P3a m R.aP = F6A.v0 k := by
    simp [re_P3a, execOps, Op.exec, Op.val, Op.dest, hv0, hz, R.aP, R.aN, R.v0, R.zero]
  have e2 : execOps re_P3a m R.aN = 0 := by
    simp [re_P3a, execOps, Op.exec, Op.val, Op.dest, hz, R.aP, R.aN, R.v0, R.zero]
  have e3 : execOps re_P3a m R.pp = F6A.pp k := by
    simp [re_P3a, execOps, Op.exec, Op.val, Op.dest, hpp, R.aP, R.aN, R.pp]
  have e4 : execOps re_P3a m R.c3 = 3 := by
    simp [re_P3a, execOps, Op.exec, Op.val, Op.dest, hc3, R.aP, R.aN, R.c3]
  have e5 : execOps re_P3a m R.zero = 0 := by
    simp [re_P3a, execOps, Op.exec, Op.val, Op.dest, hz, R.aP, R.aN, R.zero]
  obtain ⟨t1, t2⟩ := third_block (execOps re_P3a m) e4
  have t3 : execOps bThird (execOps re_P3a m) R.zero = 0 := by rw [t2 R.zero (by decide)]; exact e5
  refine holds_append.2 ⟨hfr, ?_⟩
  intro rv hrv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
  subst hrv
  show execOps re_P3 m R.hh = F6A.hh k
  rw [re_P3, execOps_append, execOps_append]
  simp only [execOps, Op.exec, Op.val, Op.dest, cp, Function.update_self]
  rw [t1, t3, e1, e2, e3, hh_eq hk, Nat.add_zero]

/-- sub-block z (operations 46–60): the second `third` block -/
private theorem re_st5 (k : ℕ) (hk : 1 ≤ k) (m : Mem) (h : Holds (re_L4 k) m) :
    Holds (re_L5 k) (execOps re_P4 m) := by
  have hfr : Holds (re_L4 k) (execOps re_P4 m) := holds_frame' re_P4 h (re_fst4 k) (by decide +kernel)
  have hpp : m R.pp = F6A.pp k := h (R.pp, F6A.pp k) (by re_mem)
  have hv2 : m R.v2 = F6A.v2 k := h (R.v2, F6A.v2 k) (by re_mem)
  have hmm : m R.mm = F6A.mm k := h (R.mm, F6A.mm k) (by re_mem)
  have hz : m R.zero = 0 := h (R.zero, 0) (by re_mem)
  have hc3 : m R.c3 = 3 := h (R.c3, 3) (by re_mem)
  have e1 : execOps re_P4a m R.aP = 0 := by
    simp [re_P4a, execOps, Op.exec, Op.val, Op.dest, hz, R.aP, R.aN, R.zero]
  have e2 : execOps re_P4a m R.aN = F6A.v2 k + F6A.mm k := by
    simp [re_P4a, execOps, Op.exec, Op.val, Op.dest, hv2, hmm, R.aP, R.aN, R.v2, R.mm]
  have e3 : execOps re_P4a m R.pp = F6A.pp k := by
    simp [re_P4a, execOps, Op.exec, Op.val, Op.dest, hpp, R.aP, R.aN, R.pp]
  have e4 : execOps re_P4a m R.c3 = 3 := by
    simp [re_P4a, execOps, Op.exec, Op.val, Op.dest, hc3, R.aP, R.aN, R.c3]
  have e5 : execOps re_P4a m R.zero = 0 := by
    simp [re_P4a, execOps, Op.exec, Op.val, Op.dest, hz, R.aP, R.aN, R.zero]
  obtain ⟨t1, t2⟩ := third_block (execOps re_P4a m) e4
  have t3 : execOps bThird (execOps re_P4a m) R.zero = 0 := by rw [t2 R.zero (by decide)]; exact e5
  refine holds_append.2 ⟨hfr, ?_⟩
  intro rv hrv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
  subst hrv
  show execOps re_P4 m R.zz = F6A.zz k
  rw [re_P4, execOps_append, execOps_append]
  simp only [execOps, Op.exec, Op.val, Op.dest, cp, Function.update_self]
  rw [t1, t3, e1, e2, e3, zz_eq hk, Nat.add_zero]

/-- sub-block κ₀⁺, κ₀⁻, κ₂, β (operations 61–74) -/
private theorem re_st6 (k : ℕ) (m : Mem) (h : Holds (re_L5 k) m) :
    Holds (re_L6 k) (execOps re_P5 m) := by
  have hfr : Holds (re_L5 k) (execOps re_P5 m) := holds_frame' re_P5 h (re_fst5 k) (by decide +kernel)
  have hpp : m R.pp = F6A.pp k := h (R.pp, F6A.pp k) (by re_mem)
  have hhh : m R.hh = F6A.hh k := h (R.hh, F6A.hh k) (by re_mem)
  have hzz : m R.zz = F6A.zz k := h (R.zz, F6A.zz k) (by re_mem)
  have hv0 : m R.v0 = F6A.v0 k := h (R.v0, F6A.v0 k) (by re_mem)
  have hv2 : m R.v2 = F6A.v2 k := h (R.v2, F6A.v2 k) (by re_mem)
  have hmm : m R.mm = F6A.mm k := h (R.mm, F6A.mm k) (by re_mem)
  have hc1 : m R.c1 = 1 := h (R.c1, 1) (by re_mem)
  have hc2 : m R.c2 = 2 := h (R.c2, 2) (by re_mem)
  have hc3 : m R.c3 = 3 := h (R.c3, 3) (by re_mem)
  refine holds_append.2 ⟨hfr, ?_⟩
  intro rv hrv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
  rcases hrv with rfl | rfl | rfl | rfl <;>
  simp [re_P5, execOps, Op.exec, Op.val, Op.dest, hpp, hhh, hzz, hv0, hv2, hmm, hc1, hc2, hc3,
    kap0P, kap0N, kap2N, bet_eq,
    R.t, R.c3, R.hh, R.u, R.v0, R.k0P, R.pp, R.c1, R.k0N, R.v2, R.mm, R.zz, R.kap2, R.c2, R.bet]

/-- entry of the loop for `X` (operations 97–98) -/
private theorem re_st9 (k : ℕ) (m : Mem) (h : Holds (re_L8 k) m) :
    Holds (re_L9 k) (execOps re_P8 m) := by
  have hfr : Holds (re_L8 k) (execOps re_P8 m) := holds_frame' re_P8 h (re_fst8 k) (by decide +kernel)
  have hc1 : m R.c1 = 1 := h (R.c1, 1) (by re_mem)
  have hz : m R.zero = 0 := h (R.zero, 0) (by re_mem)
  have htn : m R.tn = F6A.tnum k := h (R.tn, F6A.tnum k) (by re_mem)
  refine holds_append.2 ⟨hfr, ?_⟩
  intro rv hrv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
  rcases hrv with rfl | rfl <;>
  simp [re_P8, execOps, Op.exec, Op.val, Op.dest, hc1, hz, htn, R.X, R.c1, R.zero, R.i, R.tn]

/-- the last stage list contains the facts of stage 5 -/
private theorem re_fin (k : ℕ) (m : Mem) (h : Holds (re_L9 k) m) : Holds (facts k 5) m := by
  intro rv hrv
  apply h
  simp only [facts, fParams, re_L9, re_L8, re_L7, re_L6, re_L5, re_L4, re_L3, re_L2, re_L1,
    List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at hrv ⊢
  tauto

/-- the parameters `m … c` -/
theorem ops4 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : OpsOK k 4 bParams := by
  intro m h
  have hk1 : 1 ≤ k := by omega
  have h9 := re_st9 k _ (re_st8 k hk1 _ (re_st7 k hk1 _ (re_st6 k _ (re_st5 k hk1 _
    (re_st4 k hk1 _ (re_st3 k _ (re_st2 k _ (re_st1 k m h))))))))
  rw [re_split]
  simp only [execOps_append]
  exact re_fin k _ h9
/-- a power of `2 ^ k` with exponent below `2 ^ k` is below `2 ^ U k` -/
theorem rc_pow_lt_U {k e : ℕ} (hk : 1 ≤ k) (he : e < 2 ^ k) : 2 ^ (k * e) < 2 ^ U k :=
  Nat.pow_lt_pow_right (by norm_num) (by unfold U; exact (Nat.mul_lt_mul_left (by omega)).2 he)

/-- `X = b ^ tnum`: `tnum` passes -/
theorem loop5 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    LoopOK k 5 R.i (bPowBody R.X R.b) [R.X] (F6A.tnum k) := by
  intro m h
  have h' : Holds (fParams k ++ [(R.cst, 0), (R.X, 1), (R.i, F6A.tnum k)]) m := h
  have hc1 : m R.c1 = 1 := h' (R.c1, 1) (by simp [fParams, fBasic, fConsts])
  have hb : m R.b = 2 ^ k := h' (R.b, 2 ^ k) (by simp [fParams, fBasic, fConsts])
  have hcst : m R.cst = 0 := h' (R.cst, 0) (by simp [fParams, fBasic, fConsts])
  have hy : m R.X = 1 := h' (R.X, 1) (by simp [fParams, fBasic, fConsts])
  have hi : m R.i = F6A.tnum k := h' (R.i, F6A.tnum k) (by simp [fParams, fBasic, fConsts])
  obtain ⟨a1, a2, a3, a4, a5⟩ := rc_pow_loop R.X R.b (by decide) (by decide) (by decide) (by decide)
    m hc1 hi hy
  refine ⟨a1, a2, ?_, ?_⟩
  · show Holds (fParams k ++ [(R.cst, 0), (R.X, 2 ^ (k * F6A.tnum k))]) _
    refine holds_append.2 ⟨rc_holds_keep (holds_append.1 h').1 (fst_fParams k) (by decide +kernel) a5, ?_⟩
    intro rv hrv
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
    rcases hrv with rfl | rfl <;> dsimp only
    · rw [a5 R.cst (by decide)]; exact hcst
    · rw [a3, hb, ← pow_mul]
  · intro j hj r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    subst hr
    rw [a4 j hj, hb, ← pow_mul]
    have ht : F6A.tnum k ≤ 3 := by unfold F6A.tnum; split_ifs <;> omega
    have h8 : 8 ≤ 2 ^ k := by
      calc 8 = 2 ^ 3 := by norm_num
        _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) (by omega)
    exact rc_pow_lt_U (by omega) (by omega)
/-- the first CSTAR test -/
theorem ops6 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : OpsOK k 6 bFlag := by
  intro m h
  have hfr : Holds (facts k 6) (execOps bFlag m) :=
    holds_frame' bFlag h (regs := (facts 0 6).map Prod.fst) rfl (by decide +kernel)
  have hc1 : m R.c1 = 1 := h (R.c1, 1) (by simp [facts, fParams, fBasic, fConsts])
  have hb : m R.b = 2 ^ k := h (R.b, 2 ^ k) (by simp [facts, fParams, fBasic, fConsts])
  have hcst : m R.cst = 0 := h (R.cst, 0) (by simp [facts, fParams, fBasic, fConsts])
  have hX : m R.X = 2 ^ (k * F6A.tnum k) := h (R.X, _) (by simp [facts, fParams, fBasic, fConsts])
  show Holds (facts k 6 ++ [(R.flag, flagV k 0)]) (execOps bFlag m)
  refine holds_append.2 ⟨hfr, ?_⟩
  intro rv hrv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
  subst hrv
  simp [bFlag, execOps, Op.exec, Op.val, Op.dest, hc1, hb, hcst, hX, flagV]
/-- CSTAR: `cstar k` passes -/
theorem loop7 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    LoopOK k 7 R.flag bCstarBody [R.cst] (F6A.cstar k) := by
  intro m h
  have h' : Holds (fParams k ++ [(R.cst, 0), (R.X, 2 ^ (k * F6A.tnum k)), (R.flag, flagV k 0)]) m := h
  have hc1 : m R.c1 = 1 := h' (R.c1, 1) (by simp [fParams, fBasic, fConsts])
  have hb : m R.b = 2 ^ k := h' (R.b, 2 ^ k) (by simp [fParams, fBasic, fConsts])
  have hcst : m R.cst = 0 := h' (R.cst, 0) (by simp [fParams, fBasic, fConsts])
  have hX : m R.X = 2 ^ (k * F6A.tnum k) := h' (R.X, 2 ^ (k * F6A.tnum k)) (by simp [fParams, fBasic, fConsts])
  have hf : m R.flag = flagV k 0 := h' (R.flag, flagV k 0) (by simp [fParams, fBasic, fConsts])
  have hf' : m R.flag = (m R.X + 1 - 1 ^ 5) * (m R.b + 1 - 1) := by rw [hf, hX, hb]; simp [flagV]
  have C := cstar_iter m hc1 hcst hf'
  have hfl : ∀ j, iter bCstarBody j m R.flag = flagV k j := by
    intro j; rw [(C j).2.1, hX, hb, flagV]
  obtain ⟨s1, s2⟩ := cstar_scan k
  refine ⟨fun j hj => by rw [hfl]; exact s1 j hj, by rw [hfl]; exact s2, ?_, ?_⟩
  · show Holds (fParams k ++ [(R.X, 2 ^ (k * F6A.tnum k)), (R.cst, F6A.cstar k)]) _
    refine holds_append.2 ⟨rc_holds_keep (holds_append.1 h').1 (fst_fParams k) (by decide +kernel)
      (C _).2.2, ?_⟩
    intro rv hrv
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
    rcases hrv with rfl | rfl <;> dsimp only
    · rw [(C _).2.2 R.X (by decide)]; exact hX
    · exact (C _).1
  · intro j hj r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    subst hr
    rw [(C j).1]
    exact rc_small_lt_U (by omega) (le_trans hj (passes_le hk h4).2.2.2.1)
/-- entry of the loop for `Bm` (**proved: the model for the straight blocks**: frame the old facts by
`holds_frame'`, read each new cell by `simp`) -/
theorem ops8 (k : ℕ) (_hk : 36 ≤ k) (_h4 : ¬ 4 ∣ k) : OpsOK k 8 bPow1 := by
  intro m h
  have hfr : Holds (fC k) (execOps bPow1 m) := holds_frame' bPow1 h (fst_fC k) (by decide +kernel)
  have hc1 : m R.c1 = 1 := h (R.c1, 1) (by simp [facts, fC, fParams, fBasic, fConsts])
  have hz : m R.zero = 0 := h (R.zero, 0) (by simp [facts, fC, fParams, fBasic, fConsts])
  have hmm : m R.mm = F6A.mm k := h (R.mm, F6A.mm k) (by simp [facts, fC, fParams, fBasic, fConsts])
  show Holds (fC k ++ [(R.Bm, 1), (R.i, F6A.mm k)]) (execOps bPow1 m)
  refine holds_append.2 ⟨hfr, ?_⟩
  intro rv hrv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
  rcases hrv with rfl | rfl
  · simp [bPow1, execOps, Op.exec, Op.val, Op.dest, hc1, hz, R.Bm, R.i, R.c1, R.zero, R.mm]
  · simp [bPow1, execOps, Op.exec, Op.val, Op.dest, hmm, hz, R.Bm, R.i, R.c1, R.zero, R.mm]
/-- `Bm = b ^ m`: `m` passes -/
theorem loop9 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    LoopOK k 9 R.i (bPowBody R.Bm R.b) [R.Bm] (F6A.mm k) := by
  intro m h
  have h' : Holds (fC k ++ [(R.Bm, 1), (R.i, F6A.mm k)]) m := h
  have hc1 : m R.c1 = 1 := h' (R.c1, 1) (by simp [fC, fParams, fBasic, fConsts])
  have hb : m R.b = 2 ^ k := h' (R.b, 2 ^ k) (by simp [fC, fParams, fBasic, fConsts])
  have hy : m R.Bm = 1 := h' (R.Bm, 1) (by simp [fC, fParams, fBasic, fConsts])
  have hi : m R.i = F6A.mm k := h' (R.i, F6A.mm k) (by simp [fC, fParams, fBasic, fConsts])
  obtain ⟨a1, a2, a3, a4, a5⟩ := rc_pow_loop R.Bm R.b (by decide) (by decide) (by decide) (by decide)
    m hc1 hi hy
  refine ⟨a1, a2, ?_, ?_⟩
  · show Holds (fC k ++ [(R.Bm, 2 ^ (k * F6A.mm k))]) _
    refine holds_append.2 ⟨rc_holds_keep (holds_append.1 h').1 (fst_fC k) (by decide +kernel) a5, ?_⟩
    intro rv hrv
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
    subst hrv
    dsimp only
    rw [a3, hb, ← pow_mul]
  · intro j hj r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    subst hr
    rw [a4 j hj, hb, ← pow_mul]
    exact rc_pow_lt_U (by omega) (lt_of_le_of_lt hj (size_facts hk h4).1)
theorem ops10 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : OpsOK k 10 bPow2 := by
  intro m h
  have hfr : Holds (facts k 10) (execOps bPow2 m) :=
    holds_frame' bPow2 h (regs := (facts 0 10).map Prod.fst) rfl (by decide +kernel)
  have hc1 : m R.c1 = 1 := h (R.c1, 1) (by simp [facts, fC, fParams, fBasic, fConsts])
  have hc3 : m R.c3 = 3 := h (R.c3, 3) (by simp [facts, fC, fParams, fBasic, fConsts])
  have hz : m R.zero = 0 := h (R.zero, 0) (by simp [facts, fC, fParams, fBasic, fConsts])
  have hLL : m R.LL = F6A.LL k := h (R.LL, F6A.LL k) (by simp [facts, fC, fParams, fBasic, fConsts])
  show Holds (facts k 10 ++ [(R.H, 1), (R.i, F6A.LL k - 3)]) (execOps bPow2 m)
  refine holds_append.2 ⟨hfr, ?_⟩
  intro rv hrv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
  rcases hrv with rfl | rfl
  · simp [bPow2, execOps, Op.exec, Op.val, Op.dest, hc1, hz]
  · simp [bPow2, execOps, Op.exec, Op.val, Op.dest, hc3, hLL]
/-- `H = b ^ (L - 3)`: `L - 3` passes -/
theorem loop11 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    LoopOK k 11 R.i (bPowBody R.H R.b) [R.H] (F6A.LL k - 3) := by
  intro m h
  have h' : Holds (fC k ++ [(R.Bm, 2 ^ (k * F6A.mm k)), (R.H, 1), (R.i, F6A.LL k - 3)]) m := h
  have hc1 : m R.c1 = 1 := h' (R.c1, 1) (by simp [fC, fParams, fBasic, fConsts])
  have hb : m R.b = 2 ^ k := h' (R.b, 2 ^ k) (by simp [fC, fParams, fBasic, fConsts])
  have hB : m R.Bm = 2 ^ (k * F6A.mm k) := h' (R.Bm, 2 ^ (k * F6A.mm k)) (by simp [fC, fParams, fBasic, fConsts])
  have hy : m R.H = 1 := h' (R.H, 1) (by simp [fC, fParams, fBasic, fConsts])
  have hi : m R.i = F6A.LL k - 3 := h' (R.i, F6A.LL k - 3) (by simp [fC, fParams, fBasic, fConsts])
  obtain ⟨a1, a2, a3, a4, a5⟩ := rc_pow_loop R.H R.b (by decide) (by decide) (by decide) (by decide)
    m hc1 hi hy
  refine ⟨a1, a2, ?_, ?_⟩
  · show Holds (fC k ++ [(R.Bm, 2 ^ (k * F6A.mm k)), (R.H, 2 ^ (k * (F6A.LL k - 3)))]) _
    refine holds_append.2 ⟨rc_holds_keep (holds_append.1 h').1 (fst_fC k) (by decide +kernel) a5, ?_⟩
    intro rv hrv
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
    rcases hrv with rfl | rfl <;> dsimp only
    · rw [a5 R.Bm (by decide)]; exact hB
    · rw [a3, hb, ← pow_mul]
  · intro j hj r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    subst hr
    rw [a4 j hj, hb, ← pow_mul]
    have hL := (size_facts hk h4).2.1
    exact rc_pow_lt_U (by omega) (by omega)
theorem ops12 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : OpsOK k 12 bPow3 := by
  intro m h
  have hfr : Holds (facts k 12) (execOps bPow3 m) :=
    holds_frame' bPow3 h (regs := (facts 0 12).map Prod.fst) rfl (by decide +kernel)
  have hc1 : m R.c1 = 1 := h (R.c1, 1) (by simp [facts, fC, fParams, fBasic, fConsts])
  have hz : m R.zero = 0 := h (R.zero, 0) (by simp [facts, fC, fParams, fBasic, fConsts])
  have hss : m R.ss = F6A.ss k := h (R.ss, F6A.ss k) (by simp [facts, fC, fParams, fBasic, fConsts])
  show Holds (facts k 12 ++ [(R.Rr, 1), (R.i, F6A.ss k)]) (execOps bPow3 m)
  refine holds_append.2 ⟨hfr, ?_⟩
  intro rv hrv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
  rcases hrv with rfl | rfl
  · simp [bPow3, execOps, Op.exec, Op.val, Op.dest, hc1, hz]
  · simp [bPow3, execOps, Op.exec, Op.val, Op.dest, hss, hz]
/-- `Rr = Bm ^ s = b ^ E`: `s` passes -/
theorem loop13 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    LoopOK k 13 R.i (bPowBody R.Rr R.Bm) [R.Rr] (F6A.ss k) := by
  intro m h
  have h' : Holds (fC k ++ [(R.Bm, 2 ^ (k * F6A.mm k)), (R.H, 2 ^ (k * (F6A.LL k - 3))), (R.Rr, 1),
      (R.i, F6A.ss k)]) m := h
  have hc1 : m R.c1 = 1 := h' (R.c1, 1) (by simp [fC, fParams, fBasic, fConsts])
  have hB : m R.Bm = 2 ^ (k * F6A.mm k) := h' (R.Bm, 2 ^ (k * F6A.mm k)) (by simp [fC, fParams, fBasic, fConsts])
  have hH : m R.H = 2 ^ (k * (F6A.LL k - 3)) :=
    h' (R.H, 2 ^ (k * (F6A.LL k - 3))) (by simp [fC, fParams, fBasic, fConsts])
  have hy : m R.Rr = 1 := h' (R.Rr, 1) (by simp [fC, fParams, fBasic, fConsts])
  have hi : m R.i = F6A.ss k := h' (R.i, F6A.ss k) (by simp [fC, fParams, fBasic, fConsts])
  obtain ⟨a1, a2, a3, a4, a5⟩ := rc_pow_loop R.Rr R.Bm (by decide) (by decide) (by decide) (by decide)
    m hc1 hi hy
  refine ⟨a1, a2, ?_, ?_⟩
  · show Holds (fC k ++ [(R.Bm, 2 ^ (k * F6A.mm k)), (R.H, 2 ^ (k * (F6A.LL k - 3))),
      (R.Rr, 2 ^ (k * F6A.EE k))]) _
    refine holds_append.2 ⟨rc_holds_keep (holds_append.1 h').1 (fst_fC k) (by decide +kernel) a5, ?_⟩
    intro rv hrv
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
    rcases hrv with rfl | rfl | rfl <;> dsimp only
    · rw [a5 R.Bm (by decide)]; exact hB
    · rw [a5 R.H (by decide)]; exact hH
    · rw [a3, hB, ← pow_mul, F6A.EE, mul_assoc, mul_comm (F6A.mm k)]
  · intro j hj r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    subst hr
    rw [a4 j hj, hB, ← pow_mul, mul_assoc]
    obtain ⟨_, hL, hE, _, _, _⟩ := size_facts hk h4
    have hmj : F6A.mm k * j ≤ F6A.EE k := by
      calc F6A.mm k * j ≤ F6A.mm k * F6A.ss k := Nat.mul_le_mul_left _ hj
        _ = F6A.EE k := by unfold F6A.EE; ring
    exact rc_pow_lt_U (by omega) (by omega)
/-- the first Horner term and the entry of the middle loop -/
theorem ops14 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : OpsOK k 14 bHorner0 := by
  intro m h
  have hfr : Holds (fPow k) (execOps bHorner0 m) := holds_frame' bHorner0 h (fst_fPow k) (by decide +kernel)
  have g : ∀ r v, (r, v) ∈ facts k 14 → m r = v := fun r v hm => h (r, v) hm
  have hc1 : m R.c1 = 1 := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hc2 : m R.c2 = 2 := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hc3 : m R.c3 = 3 := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hc6 : m R.c6 = 6 := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hpp : m R.pp = F6A.pp k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have haa : m R.aa = F6A.aa k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hk0N : m R.k0N = kap0N k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hk0P : m R.k0P = kap0P k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hhh : m R.hh = F6A.hh k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hmm : m R.mm = F6A.mm k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hv0 : m R.v0 = F6A.v0 k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hbet : m R.bet = F6A.bet k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hJJ : m R.JJ = F6A.JJ k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hDD : m R.DD = F6A.DD k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hss : m R.ss = F6A.ss k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  show Holds (fPow k ++ [(R.S, hsum k 0), (R.n1, N1 k), (R.d3, 3 * F6A.DD k ^ 2), (R.i, F6A.ss k - 1)])
    (execOps bHorner0 m)
  refine holds_append.2 ⟨hfr, ?_⟩
  have e : bHorner0 = [Op.add R.aP R.aa R.k0N, Op.mul R.t R.hh R.hh, Op.mul R.t R.c3 R.t,
      Op.add R.aN R.k0P R.t] ++ bThird ++
      [Op.mul R.t R.pp R.aR, Op.add R.S R.hh R.t,
      Op.mul R.t R.mm R.v0, Op.add R.n1 R.c2 R.t, Op.add R.n1 R.n1 R.bet, Op.add R.n1 R.n1 R.JJ,
      Op.mul R.t R.c6 R.hh, Op.mul R.t R.t R.DD, Op.add R.n1 R.n1 R.t,
      Op.mul R.t R.DD R.DD, Op.mul R.d3 R.c3 R.t, Op.sub R.i R.ss R.c1] := rfl
  rw [e, execOps_append, execOps_append]
  -- the numerator block
  have a1 : execOps [Op.add R.aP R.aa R.k0N, Op.mul R.t R.hh R.hh, Op.mul R.t R.c3 R.t,
      Op.add R.aN R.k0P R.t] m R.aP = F6A.aa k + kap0N k := by
    simp [execOps, Op.exec, Op.val, Op.dest, haa, hk0N]
  have a2 : execOps [Op.add R.aP R.aa R.k0N, Op.mul R.t R.hh R.hh, Op.mul R.t R.c3 R.t,
      Op.add R.aN R.k0P R.t] m R.aN = kap0P k + 3 * (F6A.hh k * F6A.hh k) := by
    simp [execOps, Op.exec, Op.val, Op.dest, hk0P, hhh, hc3]
  have a3 : ∀ r ∈ [R.c1, R.c2, R.c3, R.c6, R.pp, R.hh, R.mm, R.v0, R.bet, R.JJ, R.DD, R.ss],
      execOps [Op.add R.aP R.aa R.k0N, Op.mul R.t R.hh R.hh, Op.mul R.t R.c3 R.t,
      Op.add R.aN R.k0P R.t] m r = m r := by
    intro r hr
    apply execOps_frame
    revert r
    decide
  generalize execOps [Op.add R.aP R.aa R.k0N, Op.mul R.t R.hh R.hh, Op.mul R.t R.c3 R.t,
      Op.add R.aN R.k0P R.t] m = m1 at a1 a2 a3 ⊢
  -- the `third` block
  have b3 : m1 R.c3 = 3 := by rw [a3 _ (by simp), hc3]
  obtain ⟨tR, tF⟩ := third_block m1 b3
  have hT : execOps bThird m1 R.aR = F6A.TT k 0 := by
    rw [tR, a1, a2, a3 _ (by simp), hpp, TT0_eq (by omega)]
  have b4 : ∀ r ∈ [R.c1, R.c2, R.c3, R.c6, R.pp, R.hh, R.mm, R.v0, R.bet, R.JJ, R.DD, R.ss],
      execOps bThird m1 r = m r := by
    intro r hr
    rw [tF r (by revert hr; revert r; decide), a3 r hr]
  generalize execOps bThird m1 = m2 at hT b4 ⊢
  have q1 := b4 R.c1 (by simp)
  have q2 := b4 R.c2 (by simp)
  have q3 := b4 R.c3 (by simp)
  have q6 := b4 R.c6 (by simp)
  have qpp := b4 R.pp (by simp)
  have qhh := b4 R.hh (by simp)
  have qmm := b4 R.mm (by simp)
  have qv0 := b4 R.v0 (by simp)
  have qbet := b4 R.bet (by simp)
  have qJJ := b4 R.JJ (by simp)
  have qDD := b4 R.DD (by simp)
  have qss := b4 R.ss (by simp)
  intro rv hrv
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
  rcases hrv with rfl | rfl | rfl | rfl
  · show _ = hsum k 0
    have fin : execOps [Op.mul R.t R.pp R.aR, Op.add R.S R.hh R.t,
        Op.mul R.t R.mm R.v0, Op.add R.n1 R.c2 R.t, Op.add R.n1 R.n1 R.bet, Op.add R.n1 R.n1 R.JJ,
        Op.mul R.t R.c6 R.hh, Op.mul R.t R.t R.DD, Op.add R.n1 R.n1 R.t,
        Op.mul R.t R.DD R.DD, Op.mul R.d3 R.c3 R.t, Op.sub R.i R.ss R.c1] m2 R.S
        = m2 R.hh + m2 R.pp * m2 R.aR := by
      simp [execOps, Op.exec, Op.val, Op.dest]
    rw [fin, qhh, qpp, hT, hhh, hpp, hsum_zero]
  · show _ = N1 k
    have fin : execOps [Op.mul R.t R.pp R.aR, Op.add R.S R.hh R.t,
        Op.mul R.t R.mm R.v0, Op.add R.n1 R.c2 R.t, Op.add R.n1 R.n1 R.bet, Op.add R.n1 R.n1 R.JJ,
        Op.mul R.t R.c6 R.hh, Op.mul R.t R.t R.DD, Op.add R.n1 R.n1 R.t,
        Op.mul R.t R.DD R.DD, Op.mul R.d3 R.c3 R.t, Op.sub R.i R.ss R.c1] m2 R.n1
        = m2 R.c2 + m2 R.mm * m2 R.v0 + m2 R.bet + m2 R.JJ + m2 R.c6 * m2 R.hh * m2 R.DD := by
      simp [execOps, Op.exec, Op.val, Op.dest]
    rw [fin, q2, qmm, qv0, qbet, qJJ, q6, qhh, qDD, hc2, hmm, hv0, hbet, hJJ, hc6, hhh, hDD, N1]
  · show _ = 3 * F6A.DD k ^ 2
    have fin : execOps [Op.mul R.t R.pp R.aR, Op.add R.S R.hh R.t,
        Op.mul R.t R.mm R.v0, Op.add R.n1 R.c2 R.t, Op.add R.n1 R.n1 R.bet, Op.add R.n1 R.n1 R.JJ,
        Op.mul R.t R.c6 R.hh, Op.mul R.t R.t R.DD, Op.add R.n1 R.n1 R.t,
        Op.mul R.t R.DD R.DD, Op.mul R.d3 R.c3 R.t, Op.sub R.i R.ss R.c1] m2 R.d3
        = m2 R.c3 * (m2 R.DD * m2 R.DD) := by
      simp [execOps, Op.exec, Op.val, Op.dest]
    rw [fin, q3, qDD, hc3, hDD, sq]
  · show _ = F6A.ss k - 1
    have fin : execOps [Op.mul R.t R.pp R.aR, Op.add R.S R.hh R.t,
        Op.mul R.t R.mm R.v0, Op.add R.n1 R.c2 R.t, Op.add R.n1 R.n1 R.bet, Op.add R.n1 R.n1 R.JJ,
        Op.mul R.t R.c6 R.hh, Op.mul R.t R.t R.DD, Op.add R.n1 R.n1 R.t,
        Op.mul R.t R.DD R.DD, Op.mul R.d3 R.c3 R.t, Op.sub R.i R.ss R.c1] m2 R.i
        = m2 R.ss - m2 R.c1 := by
      simp [execOps, Op.exec, Op.val, Op.dest]
    rw [fin, qss, q1, hss, hc1]
/-- the middle Horner terms: `s - 1` passes -/
theorem loop15 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    LoopOK k 15 R.i bHornerBody [R.S, R.n1] (F6A.ss k - 1) := by
  intro m h
  have h' : Holds (fPow k ++ [(R.S, hsum k 0), (R.n1, N1 k), (R.d3, 3 * F6A.DD k ^ 2),
      (R.i, F6A.ss k - 1)]) m := h
  have H := fun j (hj : j ≤ F6A.ss k - 1) => horner_iter k hk h4 m h j hj
  obtain ⟨_, hL, hE, _, _, hN⟩ := size_facts hk h4
  refine ⟨fun j hj => by rw [(H j hj.le).2.2.1]; omega, by rw [(H _ le_rfl).2.2.1]; simp, ?_, ?_⟩
  · show Holds (fPow k ++ [(R.S, hsum k (F6A.ss k - 1))]) _
    refine holds_append.2 ⟨rc_holds_keep (holds_append.1 h').1 (fst_fPow k) (by decide +kernel)
      (H _ le_rfl).2.2.2, ?_⟩
    intro rv hrv
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hrv
    subst hrv
    exact (H _ le_rfl).1
  · intro j hj r hr
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    have h8 : 8 ≤ 2 ^ k := by
      calc 8 = 2 ^ 3 := by norm_num
        _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) (by omega)
    rcases hr with rfl | rfl
    · rw [(H j hj).1]
      refine lt_of_lt_of_le (hsum_lt hk h4 j) (Nat.pow_le_pow_right (by norm_num) ?_)
      have hmj : F6A.mm k * j ≤ F6A.EE k := by
        calc F6A.mm k * j ≤ F6A.mm k * F6A.ss k := Nat.mul_le_mul_left _ (by omega)
          _ = F6A.EE k := by unfold F6A.EE; ring
      unfold U
      exact Nat.mul_le_mul_left _ (by omega)
    · rw [(H j hj).2.1]
      have hjs : j * (3 * F6A.DD k ^ 2) ≤ F6A.ss k * (3 * F6A.DD k ^ 2) :=
        Nat.mul_le_mul_right _ (by omega)
      refine lt_of_lt_of_le (lt_of_le_of_lt (Nat.add_le_add_left hjs _) hN)
        (Nat.pow_le_pow_right (by norm_num) ?_)
      unfold U
      rw [mul_comm 4 k]
      exact Nat.mul_le_mul_left _ (by omega)
/-- the last Horner term and the output -/
theorem ops16 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : OpsOK k 16 bLast := by
  intro m h
  have hs : 1 ≤ F6A.ss k := by have := (size_facts hk h4).2.2.2.1; omega
  have g : ∀ r v, (r, v) ∈ facts k 16 → m r = v := fun r v hm => h (r, v) hm
  have hc1 : m R.c1 = 1 := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hc3 : m R.c3 = 3 := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hpp : m R.pp = F6A.pp k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hzz : m R.zz = F6A.zz k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hss : m R.ss = F6A.ss k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hkap2 : m R.kap2 = kap2N k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hmm : m R.mm = F6A.mm k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hv2 : m R.v2 = F6A.v2 k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hbet : m R.bet = F6A.bet k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hcc : m R.cc = F6A.cc k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hS : m R.S = hsum k (F6A.ss k - 1) := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hBm : m R.Bm = 2 ^ (k * F6A.mm k) := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hcst : m R.cst = F6A.cstar k := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hH : m R.H = 2 ^ (k * (F6A.LL k - 3)) := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have hRr : m R.Rr = 2 ^ (k * F6A.EE k) := g _ _ (by simp [facts, fPow, fC, fParams, fBasic, fConsts])
  have e : bLast = [Op.mul R.t R.zz R.zz, Op.mul R.t R.c3 R.t, Op.add R.aP R.c1 R.t,
      Op.add R.aN R.ss R.kap2, Op.mul R.t R.mm R.v2, Op.add R.aN R.aN R.t, Op.add R.aN R.aN R.bet,
      Op.add R.aN R.aN R.cc] ++ bThird ++
      [Op.mul R.t R.pp R.aR, Op.add R.t R.zz R.t, Op.mul R.S R.S R.Bm, Op.add R.S R.S R.t,
      Op.mul R.t R.pp R.pp, Op.mul R.t R.cst R.t, Op.mul R.t R.t R.H,
      Op.sub R.u R.Rr R.c1, Op.div R.u R.u R.pp, Op.add R.t R.t R.u, Op.add R.b R.t R.S] := rfl
  show Holds [(R.b, F6A.root k)] (execOps bLast m)
  rw [e, execOps_append, execOps_append]
  -- the numerator block
  have a1 : execOps [Op.mul R.t R.zz R.zz, Op.mul R.t R.c3 R.t, Op.add R.aP R.c1 R.t,
      Op.add R.aN R.ss R.kap2, Op.mul R.t R.mm R.v2, Op.add R.aN R.aN R.t, Op.add R.aN R.aN R.bet,
      Op.add R.aN R.aN R.cc] m R.aP = 1 + 3 * (F6A.zz k * F6A.zz k) := by
    simp [execOps, Op.exec, Op.val, Op.dest, hc1, hc3, hzz]
  have a2 : execOps [Op.mul R.t R.zz R.zz, Op.mul R.t R.c3 R.t, Op.add R.aP R.c1 R.t,
      Op.add R.aN R.ss R.kap2, Op.mul R.t R.mm R.v2, Op.add R.aN R.aN R.t, Op.add R.aN R.aN R.bet,
      Op.add R.aN R.aN R.cc] m R.aN
      = F6A.ss k + kap2N k + F6A.mm k * F6A.v2 k + F6A.bet k + F6A.cc k := by
    simp [execOps, Op.exec, Op.val, Op.dest, hss, hkap2, hmm, hv2, hbet, hcc]
  have a3 : ∀ r ∈ [R.c1, R.c3, R.pp, R.zz, R.S, R.Bm, R.cst, R.H, R.Rr],
      execOps [Op.mul R.t R.zz R.zz, Op.mul R.t R.c3 R.t, Op.add R.aP R.c1 R.t,
      Op.add R.aN R.ss R.kap2, Op.mul R.t R.mm R.v2, Op.add R.aN R.aN R.t, Op.add R.aN R.aN R.bet,
      Op.add R.aN R.aN R.cc] m r = m r := by
    intro r hr
    apply execOps_frame
    revert r
    decide
  generalize execOps [Op.mul R.t R.zz R.zz, Op.mul R.t R.c3 R.t, Op.add R.aP R.c1 R.t,
      Op.add R.aN R.ss R.kap2, Op.mul R.t R.mm R.v2, Op.add R.aN R.aN R.t, Op.add R.aN R.aN R.bet,
      Op.add R.aN R.aN R.cc] m = m1 at a1 a2 a3 ⊢
  -- the `third` block
  have b3 : m1 R.c3 = 3 := by rw [a3 _ (by simp), hc3]
  obtain ⟨tR, tF⟩ := third_block m1 b3
  have hT : execOps bThird m1 R.aR = F6A.TT k (F6A.ss k) := by
    rw [tR, a1, a2, a3 _ (by simp), hpp, TTlast_eq (by omega) hs]
  have b4 : ∀ r ∈ [R.c1, R.pp, R.zz, R.S, R.Bm, R.cst, R.H, R.Rr], execOps bThird m1 r = m r := by
    intro r hr
    rw [tF r (by revert r; decide), a3 r (by revert hr; revert r; decide)]
  generalize execOps bThird m1 = m2 at hT b4 ⊢
  -- the last block
  have fin : execOps [Op.mul R.t R.pp R.aR, Op.add R.t R.zz R.t, Op.mul R.S R.S R.Bm, Op.add R.S R.S R.t,
      Op.mul R.t R.pp R.pp, Op.mul R.t R.cst R.t, Op.mul R.t R.t R.H,
      Op.sub R.u R.Rr R.c1, Op.div R.u R.u R.pp, Op.add R.t R.t R.u, Op.add R.b R.t R.S] m2 R.b
      = m2 R.cst * (m2 R.pp * m2 R.pp) * m2 R.H + (m2 R.Rr - m2 R.c1) / m2 R.pp
        + (m2 R.S * m2 R.Bm + (m2 R.zz + m2 R.pp * m2 R.aR)) := by
    simp [execOps, Op.exec, Op.val, Op.dest]
  intro rv hrv
  simp only [List.mem_singleton] at hrv
  subst hrv
  show _ = F6A.root k
  rw [fin, hT, b4 R.c1 (by simp), b4 R.pp (by simp), b4 R.zz (by simp), b4 R.S (by simp),
    b4 R.Bm (by simp), b4 R.cst (by simp), b4 R.H (by simp), b4 R.Rr (by simp),
    hc1, hpp, hzz, hS, hBm, hcst, hH, hRr, root_eq_hsum hs]
  have hsu := hsum_succ k (F6A.ss k - 1)
  rw [Nat.sub_add_cancel hs] at hsu
  have hHH : F6A.HH k (F6A.ss k) = F6A.zz k := by
    unfold F6A.HH
    split_ifs <;> omega
  rw [hsu, hHH, sq]

/-! ## The seventeen segments (proved from the value statements) -/

theorem seg0 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : SegOK k 0 :=
  segOK_ops (by omega) (by norm_num) rfl (ops0 k hk h4)
theorem seg1 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : SegOK k 1 :=
  segOK_loop (by omega) (by norm_num) rfl rfl (passes_le hk h4).1 (loop1 k hk h4)
theorem seg2 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : SegOK k 2 :=
  segOK_ops (by omega) (by norm_num) rfl (ops2 k hk h4)
theorem seg3 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : SegOK k 3 :=
  segOK_loop (by omega) (by norm_num) rfl rfl (passes_le hk h4).2.1 (loop3 k hk h4)
theorem seg4 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : SegOK k 4 :=
  segOK_ops (by omega) (by norm_num) rfl (ops4 k hk h4)
theorem seg5 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : SegOK k 5 :=
  segOK_loop (by omega) (by norm_num) rfl rfl (passes_le hk h4).2.2.1 (loop5 k hk h4)
theorem seg6 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : SegOK k 6 :=
  segOK_ops (by omega) (by norm_num) rfl (ops6 k hk h4)
theorem seg7 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : SegOK k 7 :=
  segOK_loop (by omega) (by norm_num) rfl rfl (passes_le hk h4).2.2.2.1 (loop7 k hk h4)
theorem seg8 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : SegOK k 8 :=
  segOK_ops (by omega) (by norm_num) rfl (ops8 k hk h4)
theorem seg9 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : SegOK k 9 :=
  segOK_loop (by omega) (by norm_num) rfl rfl (passes_le hk h4).2.2.2.2.1 (loop9 k hk h4)
theorem seg10 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : SegOK k 10 :=
  segOK_ops (by omega) (by norm_num) rfl (ops10 k hk h4)
theorem seg11 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : SegOK k 11 :=
  segOK_loop (by omega) (by norm_num) rfl rfl (passes_le hk h4).2.2.2.2.2.1 (loop11 k hk h4)
theorem seg12 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : SegOK k 12 :=
  segOK_ops (by omega) (by norm_num) rfl (ops12 k hk h4)
theorem seg13 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : SegOK k 13 :=
  segOK_loop (by omega) (by norm_num) rfl rfl (passes_le hk h4).2.2.2.2.2.2.1 (loop13 k hk h4)
theorem seg14 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : SegOK k 14 :=
  segOK_ops (by omega) (by norm_num) rfl (ops14 k hk h4)
theorem seg15 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : SegOK k 15 :=
  segOK_loop (by omega) (by norm_num) rfl rfl (passes_le hk h4).2.2.2.2.2.2.2 (loop15 k hk h4)
theorem seg16 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : SegOK k 16 :=
  segOK_ops (by omega) (by norm_num) rfl (ops16 k hk h4)

/-! ## The whole run -/

/-- the initial memory has the facts of stage 0 -/
theorem init_facts (k : ℕ) : Holds (facts k 0) (RAM.initState [2 ^ k]).mem := by
  intro rv hrv
  simp only [facts, List.mem_cons, List.not_mem_nil, or_false] at hrv
  rcases hrv with rfl | rfl | rfl | rfl <;> simp [RAM.initState]

/-- the initial memory has the width map of stage 0: `k + 1` bits in cell 0, nothing elsewhere -/
theorem init_wb (k : ℕ) (hk : 1 ≤ k) : WB (wAt 0) (U k) (RAM.initState [2 ^ k]).mem := by
  intro r
  rcases r with _ | r
  · have hs : RAM.bits (2 ^ k) = k + 1 := Nat.size_pow
    have h2 : 2 ≤ 2 ^ k := by
      calc 2 = 2 ^ 1 := by norm_num
        _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
    have h3 : k * 2 ≤ k * 2 ^ k := Nat.mul_le_mul_left k h2
    show RAM.bits (2 ^ k) ≤ (wAt 0).getD 0 0 * (k * 2 ^ k)
    rw [hs]
    have hw : (wAt 0).getD 0 0 = 1 := by decide
    rw [hw]
    omega
  · show RAM.bits ([2 ^ k].getD (r + 1) 0) ≤ _
    simp [RAM.bits]

theorem K0_eq : K0 = 5190 := by decide +kernel

/-! the coefficients, evaluated by the kernel -/
theorem kap_0 : kap 0 = 82 := by decide +kernel
theorem kap_1 : kap 1 = 22 := by decide +kernel
theorem kap_2 : kap 2 = 174 := by decide +kernel
theorem kap_3 : kap 3 = 26 := by decide +kernel
theorem kap_4 : kap 4 = 1841 := by decide +kernel
theorem kap_5 : kap 5 = 21 := by decide +kernel
theorem kap_6 : kap 6 = 92 := by decide +kernel
theorem kap_7 : kap 7 = 134 := by decide +kernel
theorem kap_8 : kap 8 = 16 := by decide +kernel
theorem kap_9 : kap 9 = 27 := by decide +kernel
theorem kap_10 : kap 10 = 13 := by decide +kernel
theorem kap_11 : kap 11 = 18 := by decide +kernel
theorem kap_12 : kap 12 = 8 := by decide +kernel
theorem kap_13 : kap 13 = 15 := by decide +kernel
theorem kap_14 : kap 14 = 1427 := by decide +kernel
theorem kap_15 : kap 15 = 242 := by decide +kernel
theorem kap_16 : kap 16 = 1015 := by decide +kernel

/-- the costs of the seventeen segments add up to at most `K0 (2^k)^3`: the coefficients sum to 5173, each
segment is allowed one more step, and `2^k · U k = k (2^k)^2 ≤ (2^k)^3` -/
theorem cost_sum (k : ℕ) (hk : 1 ≤ k) {c1 c2 c3 c4 c5 c6 c7 c8 c9 c10 c11 c12 c13 c14 c15 c16 c17 : ℕ}
    (b1 : c1 ≤ segBound k 0) (b2 : c2 ≤ segBound k 1) (b3 : c3 ≤ segBound k 2) (b4 : c4 ≤ segBound k 3)
    (b5 : c5 ≤ segBound k 4) (b6 : c6 ≤ segBound k 5) (b7 : c7 ≤ segBound k 6) (b8 : c8 ≤ segBound k 7)
    (b9 : c9 ≤ segBound k 8) (b10 : c10 ≤ segBound k 9) (b11 : c11 ≤ segBound k 10)
    (b12 : c12 ≤ segBound k 11) (b13 : c13 ≤ segBound k 12) (b14 : c14 ≤ segBound k 13)
    (b15 : c15 ≤ segBound k 14) (b16 : c16 ≤ segBound k 15) (b17 : c17 ≤ segBound k 16) :
    c1 + (c2 + (c3 + (c4 + (c5 + (c6 + (c7 + (c8 + (c9 + (c10 + (c11 + (c12 + (c13 + (c14 + (c15
        + (c16 + (c17 + 0)))))))))))))))) ≤ K0 * (2 ^ k) ^ 3 := by
  have hX : 1 ≤ 2 ^ k * U k := by
    have h1 : 1 ≤ 2 ^ k := Nat.one_le_two_pow
    have h2 : 1 ≤ U k := by
      unfold U
      exact Nat.one_le_iff_ne_zero.2 (Nat.mul_ne_zero (by omega) (by positivity))
    exact Nat.one_le_iff_ne_zero.2 (Nat.mul_ne_zero (by omega) (by omega))
  have hX3 : 2 ^ k * U k ≤ (2 ^ k) ^ 3 := by
    have hk2 : k ≤ 2 ^ k := Nat.le_of_lt Nat.lt_two_pow_self
    unfold U
    calc 2 ^ k * (k * 2 ^ k) ≤ 2 ^ k * (2 ^ k * 2 ^ k) := by gcongr
      _ = (2 ^ k) ^ 3 := by ring
  rw [segBound, kap_0] at b1
  rw [segBound, kap_1] at b2
  rw [segBound, kap_2] at b3
  rw [segBound, kap_3] at b4
  rw [segBound, kap_4] at b5
  rw [segBound, kap_5] at b6
  rw [segBound, kap_6] at b7
  rw [segBound, kap_7] at b8
  rw [segBound, kap_8] at b9
  rw [segBound, kap_9] at b10
  rw [segBound, kap_10] at b11
  rw [segBound, kap_11] at b12
  rw [segBound, kap_12] at b13
  rw [segBound, kap_13] at b14
  rw [segBound, kap_14] at b15
  rw [segBound, kap_15] at b16
  rw [segBound, kap_16] at b17
  rw [K0_eq]
  generalize 2 ^ k * U k = X at *
  generalize (2 ^ k) ^ 3 = Y at *
  have h := Nat.add_le_add b1 (Nat.add_le_add b2 (Nat.add_le_add b3 (Nat.add_le_add b4 (Nat.add_le_add b5 (Nat.add_le_add b6 (Nat.add_le_add b7 (Nat.add_le_add b8 (Nat.add_le_add b9 (Nat.add_le_add b10 (Nat.add_le_add b11 (Nat.add_le_add b12 (Nat.add_le_add b13 (Nat.add_le_add b14 (Nat.add_le_add b15 (Nat.add_le_add b16 (Nat.add_le_add b17 (le_refl 0)))))))))))))))))
  refine le_trans h ?_
  have e : 82 * X + 1 + (22 * X + 1 + (174 * X + 1 + (26 * X + 1 + (1841 * X + 1 + (21 * X + 1 + (92 * X + 1 + (134 * X + 1 + (16 * X + 1 + (27 * X + 1 + (13 * X + 1 + (18 * X + 1 + (8 * X + 1 + (15 * X + 1 + (1427 * X + 1 + (242 * X + 1 + (1015 * X + 1 + (0))))))))))))))))) = 5173 * X + 17 := by ring
  rw [e]
  have h2 : 5190 * X ≤ 5190 * Y := Nat.mul_le_mul_left _ hX3
  linarith

/-- **the run of the program on `[2 ^ k]`**: it ends with `root k` in cell 0, at cost at most `K0 (2^k)^3` -/
theorem main_run (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    ∃ m' c, ProgRuns segs (RAM.initState [2 ^ k]).mem m' c ∧ m' 0 = F6A.root k ∧ c ≤ K0 * (2 ^ k) ^ 3 := by
  obtain ⟨m1, c1, r1, f1, w1, b1⟩ := seg0 k hk h4 _ (init_facts k) (init_wb k (by omega))
  obtain ⟨m2, c2, r2, f2, w2, b2⟩ := seg1 k hk h4 m1 f1 w1
  obtain ⟨m3, c3, r3, f3, w3, b3⟩ := seg2 k hk h4 m2 f2 w2
  obtain ⟨m4, c4, r4, f4, w4, b4⟩ := seg3 k hk h4 m3 f3 w3
  obtain ⟨m5, c5, r5, f5, w5, b5⟩ := seg4 k hk h4 m4 f4 w4
  obtain ⟨m6, c6, r6, f6, w6, b6⟩ := seg5 k hk h4 m5 f5 w5
  obtain ⟨m7, c7, r7, f7, w7, b7⟩ := seg6 k hk h4 m6 f6 w6
  obtain ⟨m8, c8, r8, f8, w8, b8⟩ := seg7 k hk h4 m7 f7 w7
  obtain ⟨m9, c9, r9, f9, w9, b9⟩ := seg8 k hk h4 m8 f8 w8
  obtain ⟨m10, c10, r10, f10, w10, b10⟩ := seg9 k hk h4 m9 f9 w9
  obtain ⟨m11, c11, r11, f11, w11, b11⟩ := seg10 k hk h4 m10 f10 w10
  obtain ⟨m12, c12, r12, f12, w12, b12⟩ := seg11 k hk h4 m11 f11 w11
  obtain ⟨m13, c13, r13, f13, w13, b13⟩ := seg12 k hk h4 m12 f12 w12
  obtain ⟨m14, c14, r14, f14, w14, b14⟩ := seg13 k hk h4 m13 f13 w13
  obtain ⟨m15, c15, r15, f15, w15, b15⟩ := seg14 k hk h4 m14 f14 w14
  obtain ⟨m16, c16, r16, f16, w16, b16⟩ := seg15 k hk h4 m15 f15 w15
  obtain ⟨m17, c17, r17, f17, _, b17⟩ := seg16 k hk h4 m16 f16 w16
  have hrun : ProgRuns segs (RAM.initState [2 ^ k]).mem m17
      (c1 + (c2 + (c3 + (c4 + (c5 + (c6 + (c7 + (c8 + (c9 + (c10 + (c11 + (c12 + (c13 + (c14 + (c15
        + (c16 + (c17 + 0))))))))))))))))) :=
    ProgRuns.cons _ _ _ _ _ _ _ r1 <| ProgRuns.cons _ _ _ _ _ _ _ r2 <| ProgRuns.cons _ _ _ _ _ _ _ r3 <|
    ProgRuns.cons _ _ _ _ _ _ _ r4 <| ProgRuns.cons _ _ _ _ _ _ _ r5 <| ProgRuns.cons _ _ _ _ _ _ _ r6 <|
    ProgRuns.cons _ _ _ _ _ _ _ r7 <| ProgRuns.cons _ _ _ _ _ _ _ r8 <| ProgRuns.cons _ _ _ _ _ _ _ r9 <|
    ProgRuns.cons _ _ _ _ _ _ _ r10 <| ProgRuns.cons _ _ _ _ _ _ _ r11 <| ProgRuns.cons _ _ _ _ _ _ _ r12 <|
    ProgRuns.cons _ _ _ _ _ _ _ r13 <| ProgRuns.cons _ _ _ _ _ _ _ r14 <| ProgRuns.cons _ _ _ _ _ _ _ r15 <|
    ProgRuns.cons _ _ _ _ _ _ _ r16 <| ProgRuns.cons _ _ _ _ _ _ _ r17 <| ProgRuns.nil _
  refine ⟨m17, _, hrun, ?_, ?_⟩
  · exact f17 (R.b, F6A.root k) (by simp [facts])
  · exact cost_sum k (by omega) b1 b2 b3 b4 b5 b6 b7 b8 b9 b10 b11 b12 b13 b14 b15 b16 b17

end F6R
