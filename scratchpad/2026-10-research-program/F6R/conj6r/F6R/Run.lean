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
  sorry

/-- constants, entry of LOG -/
theorem ops0 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : OpsOK k 0 (bConsts ++ bLogInit) := by sorry
/-- LOG: `k` passes -/
theorem loop1 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : LoopOK k 1 R.flag bLogBody [R.k] k := by sorry
/-- `k % 2 … j, tnum` -/
theorem ops2 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : OpsOK k 2 bBasic := by sorry
/-- `2 ^ j`: `j` passes -/
theorem loop3 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    LoopOK k 3 R.i (bPowBody R.p2 R.c2) [R.p2] (F6A.jj k) := by sorry
/-- the parameters `m … c` -/
theorem ops4 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : OpsOK k 4 bParams := by sorry
/-- `X = b ^ tnum`: `tnum` passes -/
theorem loop5 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    LoopOK k 5 R.i (bPowBody R.X R.b) [R.X] (F6A.tnum k) := by sorry
/-- the first CSTAR test -/
theorem ops6 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : OpsOK k 6 bFlag := by sorry
/-- CSTAR: `cstar k` passes -/
theorem loop7 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    LoopOK k 7 R.flag bCstarBody [R.cst] (F6A.cstar k) := by sorry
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
    LoopOK k 9 R.i (bPowBody R.Bm R.b) [R.Bm] (F6A.mm k) := by sorry
theorem ops10 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : OpsOK k 10 bPow2 := by sorry
/-- `H = b ^ (L - 3)`: `L - 3` passes -/
theorem loop11 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    LoopOK k 11 R.i (bPowBody R.H R.b) [R.H] (F6A.LL k - 3) := by sorry
theorem ops12 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : OpsOK k 12 bPow3 := by sorry
/-- `Rr = Bm ^ s = b ^ E`: `s` passes -/
theorem loop13 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    LoopOK k 13 R.i (bPowBody R.Rr R.Bm) [R.Rr] (F6A.ss k) := by sorry
/-- the first Horner term and the entry of the middle loop -/
theorem ops14 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : OpsOK k 14 bHorner0 := by sorry
/-- the middle Horner terms: `s - 1` passes -/
theorem loop15 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) :
    LoopOK k 15 R.i bHornerBody [R.S, R.n1] (F6A.ss k - 1) := by sorry
/-- the last Horner term and the output -/
theorem ops16 (k : ℕ) (hk : 36 ≤ k) (h4 : ¬ 4 ∣ k) : OpsOK k 16 bLast := by sorry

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
  sorry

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
