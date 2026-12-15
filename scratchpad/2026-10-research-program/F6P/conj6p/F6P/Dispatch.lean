import F6R.Main

/-!
# F6P.Dispatch: the table of stored roots in front of F6R's program (ASSESS/C6-PROGRAM §2.4–2.5, with one
change of layout, see NOTES.md).

The program `progP r` is, for a list of keys `ks` (exponents) and a function `r` (the stored root of each key):

* one **unit** of eight instructions per key `k'`, at offset `o`:
  `const 101 2^k'; sub 102 0 101; sub 103 101 0; add 102 102 103; jz 102 (o+6); jmp (o+8); const 0 (r k'); halt`.
  Cell 102 becomes `|b − 2^k'|`; on zero the unit loads its stored root into cell 0 and halts, otherwise it
  jumps to the next unit. The stored root is a constant of the program; nothing computes it.
* after the last unit, `const 101 0; const 102 0; const 103 0` (the scratch cells are cleared, so the memory is
  again exactly `(RAM.initState [b]).mem`), then F6R's seventeen segments compiled at the current offset.

Nothing here evaluates a stored root: the roots enter only as the argument of a `const`, and every lemma is
stated for an arbitrary `r`.
-/

namespace F6P

open Niceness F6R

/-! ## The code -/

/-- the comparison `m[102] := (m[0] − v) + (v − m[0])`, scratch cells 101–103 -/
def cmpOps (v : ℕ) : List Op := [.const 101 v, .sub 102 0 101, .sub 103 101 0, .add 102 102 103]

/-- one unit of the table, placed at offset `o`: compare `b` with `v`; on equality output `n` and halt -/
def unit (o v n : ℕ) : List RAM.Instr :=
  (cmpOps v).map Op.toInstr ++ [.jz 102 (o + 6), .jmp (o + 8), .const 0 n, .halt]

/-- the scratch cells cleared -/
def clearOps : List Op := [.const 101 0, .const 102 0, .const 103 0]

/-- the table over the keys `ks`, from offset `o`, followed by the clearing and F6R's code -/
def disp (r : ℕ → ℕ) : ℕ → List ℕ → List RAM.Instr
  | o, [] => clearOps.map Op.toInstr ++ compileFrom (o + 3) segs
  | o, k :: ks => unit o (2 ^ k) (r k) ++ disp r (o + 8) ks

/-- the admissible exponents below 36 (the members 2^k of the pinned family with k < 36) -/
def keys : List ℕ := [3, 5, 6, 7, 9, 10, 11, 13, 14, 15, 17, 18, 19, 21, 22, 23, 25, 26, 27, 29, 30, 31, 33, 34, 35]

/-- **the program**, for a choice `r` of stored roots -/
def progP (r : ℕ → ℕ) : RAM.Program := disp r 0 keys

/-- the cost bound of one unit passed over, for input `b` (keys at most 35, so `bits (2^k') ≤ 36`) -/
def unitB (b : ℕ) : ℕ := 6 + 9 * (RAM.bits b + 36)

/-! ## Lengths and code placement -/

theorem unit_length (o v n : ℕ) : (unit o v n).length = 8 := by
  simp [unit, cmpOps]

theorem disp_length (r : ℕ → ℕ) (o : ℕ) (ks : List ℕ) :
    (disp r o ks).length = 8 * ks.length + 3 + progLen segs := by
  induction ks generalizing o with
  | nil => simp [disp, clearOps, compileFrom_length]; omega
  | cons k ks ih =>
    simp only [disp, List.length_append, unit_length, ih, List.length_cons]
    ring

theorem codeAt_left {p : RAM.Program} {o : ℕ} {a b : List RAM.Instr} (h : CodeAt p o (a ++ b)) :
    CodeAt p o a := by
  intro i hi
  rw [h i (by simp only [List.length_append]; omega), List.getElem?_append_left hi]

theorem codeAt_right {p : RAM.Program} {o : ℕ} {a b : List RAM.Instr} (h : CodeAt p o (a ++ b)) :
    CodeAt p (o + a.length) b := by
  intro i hi
  rw [Nat.add_assoc, h (a.length + i) (by simp only [List.length_append]; omega),
    List.getElem?_append_right (by omega)]
  congr 1
  omega

theorem codeAt_self (p : RAM.Program) : CodeAt p 0 p := by
  intro i _
  simp

/-! ## Bits -/

theorem bits_mono {a c : ℕ} (h : a ≤ c) : RAM.bits a ≤ RAM.bits c := Nat.size_le_size h

theorem bits_two_pow (k : ℕ) : RAM.bits (2 ^ k) = k + 1 := Nat.size_pow

theorem bits_sub_le (a c : ℕ) : RAM.bits (a - c) ≤ RAM.bits a := bits_mono (Nat.sub_le a c)

theorem bits_absdiff_le (a c : ℕ) : RAM.bits ((a - c) + (c - a)) ≤ RAM.bits a + RAM.bits c := by
  rcases le_total a c with h | h
  · have : (a - c) + (c - a) ≤ c := by omega
    exact le_trans (bits_mono this) (Nat.le_add_left _ _)
  · have : (a - c) + (c - a) ≤ a := by omega
    exact le_trans (bits_mono this) (Nat.le_add_right _ _)

/-- the root's load: from `n ∈ I (2^k)`, `bits n ≤ k · 2^k` -/
theorem bits_le_of_mem_I {k n : ℕ} (h : n ∈ I (2 ^ k)) : RAM.bits n ≤ k * 2 ^ k := by
  have h1 : n < (2 ^ k) ^ rootBound (2 ^ k) 2 3 := by
    simp only [I, lengthRoots, Finset.mem_filter, Finset.mem_range] at h
    exact h.1
  have h2 : rootBound (2 ^ k) 2 3 ≤ 2 ^ k := by
    unfold rootBound
    have : 1 ≤ 2 ^ k := Nat.one_le_two_pow
    have : (2 ^ k - 2) / (2 + 3) ≤ 2 ^ k - 2 := Nat.div_le_self _ _
    by_cases hk : 2 ≤ 2 ^ k
    · omega
    · have : (2 ^ k - 2) = 0 := by omega
      simp only [this, Nat.zero_div, zero_add]
      omega
  have h3 : n < 2 ^ (k * 2 ^ k) := by
    calc n < (2 ^ k) ^ rootBound (2 ^ k) 2 3 := h1
      _ = 2 ^ (k * rootBound (2 ^ k) 2 3) := by rw [← pow_mul]
      _ ≤ 2 ^ (k * 2 ^ k) := Nat.pow_le_pow_right (by norm_num) (Nat.mul_le_mul_left _ h2)
  exact Nat.size_le.mpr h3

/-! ## The comparison block -/

theorem cmp_mem (v : ℕ) (m : Mem) : execOps (cmpOps v) m 102 = (m 0 - v) + (v - m 0) := by
  simp [cmpOps, execOps, Op.exec, Op.dest, Op.val]

theorem cmp_frame (v : ℕ) (m : Mem) (x : ℕ) (h1 : x ≠ 101) (h2 : x ≠ 102) (h3 : x ≠ 103) :
    execOps (cmpOps v) m x = m x := by
  apply execOps_frame
  simp [cmpOps, Op.dest, h1, h2, h3]

theorem cmp_cost (v : ℕ) (m : Mem) :
    costOps (cmpOps v) m ≤ 4 + 8 * (RAM.bits (m 0) + RAM.bits v) := by
  have e : costOps (cmpOps v) m = (1 + RAM.bits v) + ((1 + RAM.bits (m 0) + RAM.bits v + RAM.bits (m 0 - v))
      + ((1 + RAM.bits v + RAM.bits (m 0) + RAM.bits (v - m 0))
      + ((1 + RAM.bits (m 0 - v) + RAM.bits (v - m 0) + RAM.bits ((m 0 - v) + (v - m 0))) + 0))) := by
    simp [cmpOps, costOps, Op.exec, Op.dest, Op.val, Op.cost]
  have e1 := bits_sub_le (m 0) v
  have e2 : RAM.bits (v - m 0) ≤ RAM.bits v := bits_sub_le v (m 0)
  have e3 := bits_absdiff_le (m 0) v
  rw [e]
  omega

/-! ## One unit: passed over, or hit -/

theorem unit_miss (p : RAM.Program) (o v n : ℕ) (m : Mem) (hc : CodeAt p o (unit o v n)) (hne : m 0 ≠ v) :
    ∃ m' c, Reaches p ⟨o, m⟩ ⟨o + 8, m'⟩ c ∧ c ≤ 6 + 9 * (RAM.bits (m 0) + RAM.bits v) ∧
      ∀ x, x ≠ 101 → x ≠ 102 → x ≠ 103 → m' x = m x := by
  have hops : CodeAt p o ((cmpOps v).map Op.toInstr) := codeAt_left hc
  have hrest := codeAt_right hc
  have hlen : ((cmpOps v).map Op.toInstr).length = 4 := by simp [cmpOps]
  rw [hlen] at hrest
  have hjz : p[o + 4]? = some (RAM.Instr.jz 102 (o + 6)) := by
    have := hrest 0 (by simp); simpa using this
  have hjmp : p[o + 5]? = some (RAM.Instr.jmp (o + 8)) := by
    have := hrest 1 (by simp); simpa [Nat.add_assoc] using this
  have r1 := reaches_ops p (cmpOps v) o m hops
  have hl4 : (cmpOps v).length = 4 := rfl
  rw [hl4] at r1
  set m1 := execOps (cmpOps v) m with hm1
  have h102 : m1 102 ≠ 0 := by
    rw [hm1, cmp_mem]; omega
  have r2 := Reaches.single (step_jz p ⟨o + 4, m1⟩ 102 (o + 6) hjz)
  simp only [h102, ite_false] at r2
  have r3 := Reaches.single (step_jmp p ⟨o + 4 + 1, m1⟩ (o + 8) (by simpa using hjmp))
  refine ⟨m1, _, r1.trans (r2.trans r3), ?_, ?_⟩
  · have := cmp_cost v m
    have e : RAM.bits (m1 102) ≤ RAM.bits (m 0) + RAM.bits v := by
      rw [hm1, cmp_mem]; exact bits_absdiff_le _ _
    omega
  · intro x h1 h2 h3
    exact cmp_frame v m x h1 h2 h3

theorem unit_hit (p : RAM.Program) (o v n : ℕ) (m : Mem) (hc : CodeAt p o (unit o v n)) (heq : m 0 = v) :
    ∃ t c, RAM.RunsTo p ⟨o, m⟩ t c ∧ t.mem 0 = n ∧ c ≤ 6 + 9 * (RAM.bits (m 0) + RAM.bits v) + RAM.bits n := by
  have hops : CodeAt p o ((cmpOps v).map Op.toInstr) := codeAt_left hc
  have hrest := codeAt_right hc
  have hlen : ((cmpOps v).map Op.toInstr).length = 4 := by simp [cmpOps]
  rw [hlen] at hrest
  have hjz : p[o + 4]? = some (RAM.Instr.jz 102 (o + 6)) := by
    have := hrest 0 (by simp); simpa using this
  have hcst : p[o + 6]? = some (Op.const 0 n).toInstr := by
    have := hrest 2 (by simp); simpa [Nat.add_assoc, Op.toInstr] using this
  have hhalt : p[o + 6 + 1]? = some RAM.Instr.halt := by
    have := hrest 3 (by simp); simpa [Nat.add_assoc] using this
  have r1 := reaches_ops p (cmpOps v) o m hops
  have hl4 : (cmpOps v).length = 4 := rfl
  rw [hl4] at r1
  set m1 := execOps (cmpOps v) m with hm1
  have h102 : m1 102 = 0 := by
    rw [hm1, cmp_mem]; omega
  have r2 := Reaches.single (step_jz p ⟨o + 4, m1⟩ 102 (o + 6) hjz)
  simp only [h102, ite_true] at r2
  have r3 := Reaches.single (step_op p ⟨o + 6, m1⟩ (Op.const 0 n) hcst)
  have hend : RAM.step p ⟨o + 6 + 1, (Op.const 0 n).exec m1⟩ = none := by
    simp only [RAM.step, hhalt]
  refine ⟨_, _, runsTo_of_reaches (r1.trans (r2.trans r3)) hend, ?_, ?_⟩
  · simp [Op.exec, Op.dest, Op.val]
  · have := cmp_cost v m
    simp only [Op.cost, RAM.bits, Nat.size_zero] at this ⊢
    omega

/-! ## The table: every unit passed over, or a hit -/

/-- steps without halting, then a halting run -/
theorem runsTo_of_reaches_runsTo {p : RAM.Program} {s u t : RAM.State} {c c' : ℕ}
    (h : Reaches p s u c) (h' : RAM.RunsTo p u t c') : RAM.RunsTo p s t (c + c') := by
  revert h'
  induction h with
  | refl s => intro h'; simpa using h'
  | step s s' u c₁ c₂ hs _ ih =>
    intro h'
    have := RAM.RunsTo.next s s' t c₁ (c₂ + c') hs (ih h')
    simpa [Nat.add_assoc] using this

theorem disp_codeAt_tail (p : RAM.Program) (r : ℕ → ℕ) (ks : List ℕ) (o : ℕ) (h : CodeAt p o (disp r o ks)) :
    CodeAt p (o + 8 * ks.length) (disp r (o + 8 * ks.length) []) := by
  induction ks generalizing o with
  | nil => simpa using h
  | cons k ks ih =>
    have h2 := codeAt_right (show CodeAt p o (unit o (2 ^ k) (r k) ++ disp r (o + 8) ks) from h)
    rw [unit_length] at h2
    have := ih (o + 8) h2
    simp only [List.length_cons] at this ⊢
    have e : o + 8 + 8 * ks.length = o + 8 * (ks.length + 1) := by ring
    rwa [e] at this

theorem disp_miss (p : RAM.Program) (r : ℕ → ℕ) (b : ℕ) (ks : List ℕ) (hks : ∀ k ∈ ks, k ≤ 35)
    (hmiss : ∀ k ∈ ks, b ≠ 2 ^ k) (o : ℕ) (m : Mem) (h : CodeAt p o (disp r o ks)) (hb : m 0 = b) :
    ∃ m' c, Reaches p ⟨o, m⟩ ⟨o + 8 * ks.length, m'⟩ c ∧ c ≤ ks.length * unitB b ∧
      ∀ x, x ≠ 101 → x ≠ 102 → x ≠ 103 → m' x = m x := by
  induction ks generalizing o m with
  | nil => exact ⟨m, 0, by simpa using Reaches.refl (p := p) (⟨o, m⟩ : RAM.State), by simp, fun _ _ _ _ => rfl⟩
  | cons k ks ih =>
    have hc : CodeAt p o (unit o (2 ^ k) (r k) ++ disp r (o + 8) ks) := h
    have h1 := codeAt_left hc
    have h2 := codeAt_right hc
    rw [unit_length] at h2
    obtain ⟨m1, c1, r1, b1, f1⟩ :=
      unit_miss p o (2 ^ k) (r k) m h1 (by rw [hb]; exact hmiss k (by simp))
    have hb1 : m1 0 = b := by rw [f1 0 (by omega) (by omega) (by omega), hb]
    obtain ⟨m2, c2, r2, b2, f2⟩ := ih (fun k' hk' => hks k' (by simp [hk']))
      (fun k' hk' => hmiss k' (by simp [hk'])) (o + 8) m1 h2 hb1
    refine ⟨m2, c1 + c2, ?_, ?_, ?_⟩
    · have := r1.trans r2
      have e : o + 8 + 8 * ks.length = o + 8 * (k :: ks).length := by simp only [List.length_cons]; ring
      rwa [e] at this
    · have hv : RAM.bits (2 ^ k) ≤ 36 := by rw [bits_two_pow]; have := hks k (by simp); omega
      simp only [List.length_cons, unitB] at b2 ⊢
      rw [hb] at b1
      nlinarith
    · intro x h1 h2 h3
      rw [f2 x h1 h2 h3, f1 x h1 h2 h3]

theorem disp_hit (p : RAM.Program) (r : ℕ → ℕ) (k : ℕ) (ks : List ℕ) (hks : ∀ k ∈ ks, k ≤ 35)
    (hk : k ∈ ks) (o : ℕ) (m : Mem) (h : CodeAt p o (disp r o ks)) (hb : m 0 = 2 ^ k) :
    ∃ t c, RAM.RunsTo p ⟨o, m⟩ t c ∧ t.mem 0 = r k ∧ c ≤ ks.length * unitB (2 ^ k) + RAM.bits (r k) := by
  induction ks generalizing o m with
  | nil => simp at hk
  | cons k' ks ih =>
    have hc : CodeAt p o (unit o (2 ^ k') (r k') ++ disp r (o + 8) ks) := h
    have h1 := codeAt_left hc
    have h2 := codeAt_right hc
    rw [unit_length] at h2
    have hv : RAM.bits (2 ^ k') ≤ 36 := by rw [bits_two_pow]; have := hks k' (by simp); omega
    by_cases he : k = k'
    · subst he
      obtain ⟨t, c, rt, ht, hcst⟩ := unit_hit p o (2 ^ k) (r k) m h1 hb
      refine ⟨t, c, rt, ht, ?_⟩
      simp only [List.length_cons, unitB] at hcst ⊢
      rw [hb] at hcst
      nlinarith
    · have hk2 : k ∈ ks := by
        rcases List.mem_cons.mp hk with h | h
        · exact absurd h he
        · exact h
      have hne : m 0 ≠ 2 ^ k' := by
        rw [hb]; intro h; exact he (Nat.pow_right_injective le_rfl h)
      obtain ⟨m1, c1, r1, b1, f1⟩ := unit_miss p o (2 ^ k') (r k') m h1 hne
      have hb1 : m1 0 = 2 ^ k := by rw [f1 0 (by omega) (by omega) (by omega), hb]
      obtain ⟨t, c2, rt, ht, b2⟩ := ih (fun k'' hk'' => hks k'' (by simp [hk''])) hk2 (o + 8) m1 h2 hb1
      refine ⟨t, c1 + c2, ?_, ht, ?_⟩
      · exact runsTo_of_reaches_runsTo r1 rt
      · simp only [List.length_cons, unitB] at b2 ⊢
        rw [hb] at b1
        nlinarith

end F6P
