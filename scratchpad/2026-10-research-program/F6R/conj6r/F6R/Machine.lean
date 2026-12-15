import Mathlib
import NicenessConjectures.Statements

/-!
# F6R.Machine: runs of his RAM (`Niceness.RAM`, `Machine.lean` at `7eb2feab`) through a flat structured language
(BLUEPRINT-F6R §2, §3). Nothing is defined in namespace `Niceness`.

* `Reaches`: zero or more steps with total cost (no halting required); `runsTo_of_reaches`.
* `Op`: the six instructions that neither jump nor address indirectly; `execOps`, `costOps` are *functions*.
* `Seg`: a straight block or `while m[x] ≠ 0 do (straight block)`; a program is a `List Seg` (no nesting).
* `compile`: the instruction list; `compile_sound`: a run of the segments is a halting run of the list with the
  same cost (the list is left by running off its end, which is how his machine halts at cost 0).
-/

namespace F6R

open Niceness

abbrev Mem := ℕ → ℕ

/-! ## Reaches -/

/-- from `s`, `p` takes zero or more steps to `t` at total cost `c` -/
inductive Reaches (p : RAM.Program) : RAM.State → RAM.State → ℕ → Prop
  | refl (s : RAM.State) : Reaches p s s 0
  | step (s s' t : RAM.State) (c c' : ℕ) :
      RAM.step p s = some (s', c) → Reaches p s' t c' → Reaches p s t (c + c')

theorem Reaches.trans {p : RAM.Program} {s t u : RAM.State} {c c' : ℕ}
    (h₁ : Reaches p s t c) (h₂ : Reaches p t u c') : Reaches p s u (c + c') := by
  induction h₁ with
  | refl s => simpa using h₂
  | step s s' t c₁ c₂ hs _ ih =>
    have := Reaches.step s s' u c₁ (c₂ + c') hs (ih h₂)
    simpa [Nat.add_assoc] using this

theorem Reaches.single {p : RAM.Program} {s s' : RAM.State} {c : ℕ}
    (h : RAM.step p s = some (s', c)) : Reaches p s s' c := by
  simpa using Reaches.step s s' s' c 0 h (Reaches.refl s')

theorem runsTo_of_reaches {p : RAM.Program} {s t : RAM.State} {c : ℕ}
    (h : Reaches p s t c) (hh : RAM.step p t = none) : RAM.RunsTo p s t c := by
  induction h with
  | refl s => exact RAM.RunsTo.done s hh
  | step s s' t c₁ c₂ hs _ ih => exact RAM.RunsTo.next s s' t c₁ c₂ hs (ih hh)

/-! ## Straight-line operations -/

inductive Op
  | const (d v : ℕ)
  | add (d x y : ℕ)
  | sub (d x y : ℕ)
  | mul (d x y : ℕ)
  | div (d x y : ℕ)
  | mod (d x y : ℕ)
  deriving DecidableEq, Repr

def Op.toInstr : Op → RAM.Instr
  | .const d v => .const d v
  | .add d x y => .add d x y
  | .sub d x y => .sub d x y
  | .mul d x y => .mul d x y
  | .div d x y => .div d x y
  | .mod d x y => .mod d x y

def Op.dest : Op → ℕ
  | .const d _ => d
  | .add d _ _ => d
  | .sub d _ _ => d
  | .mul d _ _ => d
  | .div d _ _ => d
  | .mod d _ _ => d

/-- the value written -/
def Op.val (m : Mem) : Op → ℕ
  | .const _ v => v
  | .add _ x y => m x + m y
  | .sub _ x y => m x - m y
  | .mul _ x y => m x * m y
  | .div _ x y => m x / m y
  | .mod _ x y => m x % m y

/-- the cost charged by `RAM.step` -/
def Op.cost (m : Mem) : Op → ℕ
  | .const _ v => 1 + RAM.bits v
  | .add _ x y => 1 + RAM.bits (m x) + RAM.bits (m y) + RAM.bits (m x + m y)
  | .sub _ x y => 1 + RAM.bits (m x) + RAM.bits (m y) + RAM.bits (m x - m y)
  | .mul _ x y => 1 + RAM.bits (m x) + RAM.bits (m y) + RAM.bits (m x * m y)
  | .div _ x y => 1 + RAM.bits (m x) + RAM.bits (m y) + RAM.bits (m x / m y)
  | .mod _ x y => 1 + RAM.bits (m x) + RAM.bits (m y) + RAM.bits (m x % m y)

def Op.exec (o : Op) (m : Mem) : Mem := Function.update m o.dest (o.val m)

/-- **one instruction**: the step of his machine at an `Op` -/
theorem step_op (p : RAM.Program) (s : RAM.State) (o : Op) (h : p[s.pc]? = some o.toInstr) :
    RAM.step p s = some (⟨s.pc + 1, o.exec s.mem⟩, o.cost s.mem) := by
  cases o <;> simp [RAM.step, h, Op.toInstr, Op.exec, Op.cost, Op.dest, Op.val, RAM.arith]

theorem step_jz (p : RAM.Program) (s : RAM.State) (x t : ℕ) (h : p[s.pc]? = some (.jz x t)) :
    RAM.step p s = some (⟨if s.mem x = 0 then t else s.pc + 1, s.mem⟩, 1 + RAM.bits (s.mem x)) := by
  simp [RAM.step, h]

theorem step_jmp (p : RAM.Program) (s : RAM.State) (t : ℕ) (h : p[s.pc]? = some (.jmp t)) :
    RAM.step p s = some (⟨t, s.mem⟩, 1) := by
  simp [RAM.step, h]

theorem step_end (p : RAM.Program) (s : RAM.State) (h : p.length ≤ s.pc) : RAM.step p s = none := by
  have : p[s.pc]? = none := List.getElem?_eq_none h
  simp [RAM.step, this]

/-- a straight block, as a function on memories -/
def execOps : List Op → Mem → Mem
  | [], m => m
  | o :: os, m => execOps os (o.exec m)

/-- its exact cost -/
def costOps : List Op → Mem → ℕ
  | [], _ => 0
  | o :: os, m => o.cost m + costOps os (o.exec m)

theorem execOps_append (a b : List Op) (m : Mem) : execOps (a ++ b) m = execOps b (execOps a m) := by
  induction a generalizing m with
  | nil => rfl
  | cons o os ih => simp [execOps, ih]

theorem costOps_append (a b : List Op) (m : Mem) :
    costOps (a ++ b) m = costOps a m + costOps b (execOps a m) := by
  induction a generalizing m with
  | nil => simp [execOps, costOps]
  | cons o os ih => simp [execOps, costOps, ih, Nat.add_assoc]

/-- **frame**: a cell that no operation of the block writes is unchanged -/
theorem execOps_frame (l : List Op) (m : Mem) (r : ℕ) (h : r ∉ l.map Op.dest) : execOps l m r = m r := by
  induction l generalizing m with
  | nil => rfl
  | cons o os ih =>
    simp only [List.map_cons, List.mem_cons, not_or] at h
    rw [execOps, ih _ h.2, Op.exec, Function.update_of_ne h.1]

/-! ## Segments and flat programs -/

inductive Seg
  | ops (l : List Op)
  | loop (x : ℕ) (body : List Op)
  deriving Repr

def Seg.len : Seg → ℕ
  | .ops l => l.length
  | .loop _ body => body.length + 2

/-- the code of a segment placed at instruction index `o` -/
def Seg.code (o : ℕ) : Seg → List RAM.Instr
  | .ops l => l.map Op.toInstr
  | .loop x body => RAM.Instr.jz x (o + body.length + 2) :: (body.map Op.toInstr ++ [RAM.Instr.jmp o])

def compileFrom : ℕ → List Seg → List RAM.Instr
  | _, [] => []
  | o, s :: ss => s.code o ++ compileFrom (o + s.len) ss

/-- **the compiler** -/
def compile (P : List Seg) : RAM.Program := compileFrom 0 P

theorem Seg.code_length (o : ℕ) (s : Seg) : (s.code o).length = s.len := by
  cases s <;> simp [Seg.code, Seg.len]

def progLen : List Seg → ℕ
  | [] => 0
  | s :: ss => s.len + progLen ss

theorem compileFrom_length (o : ℕ) (P : List Seg) : (compileFrom o P).length = progLen P := by
  induction P generalizing o with
  | nil => rfl
  | cons s ss ih => simp [compileFrom, progLen, Seg.code_length, ih]

/-- `n` passes of a loop body -/
def iter (body : List Op) : ℕ → Mem → Mem
  | 0, m => m
  | n + 1, m => iter body n (execOps body m)

/-- the cost of `n` passes of `while m[x] ≠ 0 do body`: test, body, jump back -/
def loopCost (x : ℕ) (body : List Op) : ℕ → Mem → ℕ
  | 0, _ => 0
  | n + 1, m => (1 + RAM.bits (m x)) + costOps body m + 1 + loopCost x body n (execOps body m)

/-- a segment takes memory `m` to `m'` at cost `c` -/
inductive SegRuns : Seg → Mem → Mem → ℕ → Prop
  | ops (l : List Op) (m : Mem) : SegRuns (.ops l) m (execOps l m) (costOps l m)
  | loop (x : ℕ) (body : List Op) (m : Mem) (n : ℕ) :
      (∀ i < n, iter body i m x ≠ 0) → iter body n m x = 0 →
      SegRuns (.loop x body) m (iter body n m) (loopCost x body n m + 1)

inductive ProgRuns : List Seg → Mem → Mem → ℕ → Prop
  | nil (m : Mem) : ProgRuns [] m m 0
  | cons (s : Seg) (ss : List Seg) (m m' m'' : Mem) (c c' : ℕ) :
      SegRuns s m m' c → ProgRuns ss m' m'' c' → ProgRuns (s :: ss) m m'' (c + c')

/-- `code` sits in `p` at instruction index `o` -/
def CodeAt (p : RAM.Program) (o : ℕ) (code : List RAM.Instr) : Prop :=
  ∀ i, i < code.length → p[o + i]? = code[i]?

theorem reaches_ops (p : RAM.Program) (l : List Op) (o : ℕ) (m : Mem)
    (h : CodeAt p o (l.map Op.toInstr)) :
    Reaches p ⟨o, m⟩ ⟨o + l.length, execOps l m⟩ (costOps l m) := by
  induction l generalizing o m with
  | nil => simpa [execOps, costOps] using Reaches.refl (p := p) (⟨o, m⟩ : RAM.State)
  | cons op os ih =>
    have h0 : p[o]? = some op.toInstr := by
      have := h 0 (by simp)
      simpa using this
    have hs := step_op p ⟨o, m⟩ op h0
    have ht : CodeAt p (o + 1) (os.map Op.toInstr) := by
      intro i hi
      have hi' : i + 1 < (List.map Op.toInstr (op :: os)).length := by
        simp only [List.length_map, List.length_cons] at hi ⊢; omega
      have := h (i + 1) hi'
      have e : o + 1 + i = o + (i + 1) := by omega
      rw [e, this, List.map_cons, List.getElem?_cons_succ]
    have := Reaches.step _ _ _ _ _ hs (ih (o + 1) (op.exec m) ht)
    have e : o + (op :: os).length = o + 1 + os.length := by simp only [List.length_cons]; omega
    rw [e]
    exact this

theorem reaches_loop (p : RAM.Program) (x : ℕ) (body : List Op) (o : ℕ) (m : Mem) (n : ℕ)
    (h : CodeAt p o ((Seg.loop x body).code o))
    (hne : ∀ i < n, iter body i m x ≠ 0) (hz : iter body n m x = 0) :
    Reaches p ⟨o, m⟩ ⟨o + body.length + 2, iter body n m⟩ (loopCost x body n m + 1) := by
  have hj : p[o]? = some (RAM.Instr.jz x (o + body.length + 2)) := by
    have := h 0 (by simp [Seg.code])
    simpa [Seg.code] using this
  have hb : CodeAt p (o + 1) (body.map Op.toInstr) := by
    intro i hi
    have hi' : i + 1 < ((Seg.loop x body).code o).length := by
      simp only [Seg.code, List.length_cons, List.length_append, List.length_map] at hi ⊢; omega
    have := h (i + 1) hi'
    have e : o + 1 + i = o + (i + 1) := by omega
    rw [e, this]
    simp only [Seg.code, List.getElem?_cons_succ]
    exact List.getElem?_append_left hi
  have hjmp : p[o + 1 + body.length]? = some (RAM.Instr.jmp o) := by
    have hi' : body.length + 1 < ((Seg.loop x body).code o).length := by
      simp [Seg.code]
    have := h (body.length + 1) hi'
    have e : o + 1 + body.length = o + (body.length + 1) := by omega
    rw [e, this]
    simp [Seg.code]
  induction n generalizing m with
  | zero =>
    have hz0 : m x = 0 := hz
    have := Reaches.single (step_jz p ⟨o, m⟩ x (o + body.length + 2) hj)
    simp only [hz0, ite_true] at this
    have e : loopCost x body 0 m + 1 = 1 + RAM.bits 0 := by simp [loopCost, RAM.bits]
    rw [e]
    exact this
  | succ n ih =>
    have hx : m x ≠ 0 := hne 0 (by omega)
    have r1 := Reaches.single (step_jz p ⟨o, m⟩ x (o + body.length + 2) hj)
    simp only [hx, ite_false] at r1
    have r2 := reaches_ops p body (o + 1) m hb
    have r3 := Reaches.single (step_jmp p ⟨o + 1 + body.length, execOps body m⟩ o hjmp)
    have r4 := ih (execOps body m) (fun i hi => hne (i + 1) (by omega)) hz
    have := r1.trans (r2.trans (r3.trans r4))
    have e : loopCost x body (n + 1) m + 1
        = 1 + RAM.bits (m x) + (costOps body m + (1 + (loopCost x body n (execOps body m) + 1))) := by
      simp only [loopCost]; omega
    rw [e]
    exact this

theorem reaches_seg (p : RAM.Program) (s : Seg) (o : ℕ) (m m' : Mem) (c : ℕ)
    (h : CodeAt p o (s.code o)) (hr : SegRuns s m m' c) :
    Reaches p ⟨o, m⟩ ⟨o + s.len, m'⟩ c := by
  cases hr with
  | ops l m =>
    exact reaches_ops p l o m h
  | loop x body m n hne hz =>
    have := reaches_loop p x body o m n h hne hz
    simpa [Seg.len, Nat.add_assoc] using this

theorem reaches_prog (p : RAM.Program) (P : List Seg) (o : ℕ) (m m' : Mem) (c : ℕ)
    (h : CodeAt p o (compileFrom o P)) (hr : ProgRuns P m m' c) :
    Reaches p ⟨o, m⟩ ⟨o + progLen P, m'⟩ c := by
  revert h
  induction hr generalizing o with
  | nil m => intro _; simpa [progLen] using Reaches.refl (p := p) (⟨o, m⟩ : RAM.State)
  | cons s ss m m1 m2 c c1 hs _ ih =>
    intro h
    have hlen := Seg.code_length o s
    have h1 : CodeAt p o (s.code o) := by
      intro i hi
      have hi' : i < (compileFrom o (s :: ss)).length := by
        simp only [compileFrom, List.length_append]; omega
      rw [h i hi']
      simp only [compileFrom]
      exact List.getElem?_append_left hi
    have h2 : CodeAt p (o + s.len) (compileFrom (o + s.len) ss) := by
      intro i hi
      have hi' : s.len + i < (compileFrom o (s :: ss)).length := by
        simp only [compileFrom, List.length_append]; omega
      have := h (s.len + i) hi'
      rw [Nat.add_assoc, this]
      simp only [compileFrom]
      rw [List.getElem?_append_right (by omega)]
      congr 1; omega
    have := (reaches_seg p s o m m1 c h1 hs).trans (ih (o + s.len) h2)
    simpa [progLen, Nat.add_assoc] using this

/-- **compiler correctness**: a run of the segments is a halting run of his machine on the compiled list, with
the same final memory and the same cost. -/
theorem compile_sound {P : List Seg} {m m' : Mem} {c : ℕ} (hr : ProgRuns P m m' c) :
    RAM.RunsTo (compile P) ⟨0, m⟩ ⟨progLen P, m'⟩ c := by
  have h : CodeAt (compile P) 0 (compileFrom 0 P) := by
    intro i _
    simp [compile]
  have := reaches_prog (compile P) P 0 m m' c h hr
  simp only [Nat.zero_add] at this
  refine runsTo_of_reaches this (step_end _ _ ?_)
  simp [compile, compileFrom_length]

end F6R
