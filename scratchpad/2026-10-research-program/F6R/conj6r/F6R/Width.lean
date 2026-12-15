import F6R.Prog

/-!
# F6R.Width: the cost of a straight block from a syntactic width analysis (BLUEPRINT-F6R §5)

His cost of an operation is `1 + bits x + bits y + bits r`. A *width map* `w : List ℕ` (indexed by cell) records
that cell `r` holds at most `w[r] * u` bits, `u ≥ 1` a unit fixed for the whole run (`U k = k * 2 ^ k`). The maps
are propagated through a block by `wOps` (sum for `mul`, `max + 1` for `add`, the first operand for `sub`, `div`,
`mod`, the bit length for `const`); `wcostOps` is the cost of the block in units. Both are numerals for the
program's blocks, evaluated by `decide`. In a loop the cells whose width would grow (`acc`: the accumulators)
get their width from the invariant instead.
-/

namespace F6R

open Niceness

/-- cell `r` holds at most `w[r] * u` bits (cells beyond the list hold 0) -/
def WB (w : List ℕ) (u : ℕ) (m : Mem) : Prop := ∀ r, RAM.bits (m r) ≤ w.getD r 0 * u

/-- the width, in units, of the value an operation writes -/
def Op.wd (w : List ℕ) : Op → ℕ
  | .const _ v => Nat.log2 v + 1
  | .add _ x y => max (w.getD x 0) (w.getD y 0) + 1
  | .sub _ x _ => w.getD x 0
  | .mul _ x y => w.getD x 0 + w.getD y 0
  | .div _ x _ => w.getD x 0
  | .mod _ x _ => w.getD x 0

/-- the cost, in units, of an operation -/
def Op.wcost (w : List ℕ) : Op → ℕ
  | .const _ v => 1 + (Nat.log2 v + 1)
  | .add _ x y => 1 + w.getD x 0 + w.getD y 0 + (max (w.getD x 0) (w.getD y 0) + 1)
  | .sub _ x y => 1 + w.getD x 0 + w.getD y 0 + w.getD x 0
  | .mul _ x y => 1 + w.getD x 0 + w.getD y 0 + (w.getD x 0 + w.getD y 0)
  | .div _ x y => 1 + w.getD x 0 + w.getD y 0 + w.getD x 0
  | .mod _ x y => 1 + w.getD x 0 + w.getD y 0 + w.getD x 0

def wOps : List Op → List ℕ → List ℕ
  | [], w => w
  | o :: os, w => wOps os (w.set o.dest (o.wd w))

def wcostOps : List Op → List ℕ → ℕ
  | [], _ => 0
  | o :: os, w => o.wcost w + wcostOps os (w.set o.dest (o.wd w))

def setAll (w : List ℕ) (acc : List ℕ) (c : ℕ) : List ℕ := acc.foldl (fun w r => w.set r c) w

def wJoin (a b : List ℕ) : List ℕ := List.zipWith max a b

/-- the width map at the head and at the exit of a loop whose accumulators `acc` hold at most one unit -/
def wLoop (body : List Op) (acc : List ℕ) (w : List ℕ) : List ℕ :=
  setAll (wJoin w (wOps body (setAll w acc 1))) acc 1

/-- one more pass widens no cell outside `acc` -/
def wStable (body : List Op) (acc : List ℕ) (w : List ℕ) : Bool :=
  (List.range w.length).all (fun r => acc.contains r || decide ((wOps body w).getD r 0 ≤ w.getD r 0))

/-- every destination is a cell of the map -/
def destsBelow (l : List Op) (n : ℕ) : Bool := l.all (fun o => decide (o.dest < n))

theorem bits_const_le (v : ℕ) : RAM.bits v ≤ Nat.log2 v + 1 := by
  exact Nat.size_le.2 Nat.lt_log2_self

theorem bits_add_le (x y : ℕ) : RAM.bits (x + y) ≤ max (RAM.bits x) (RAM.bits y) + 1 := by
  apply Nat.size_le.2
  have hx : x < 2 ^ RAM.bits x := Nat.lt_size_self x
  have hy : y < 2 ^ RAM.bits y := Nat.lt_size_self y
  have h1 : 2 ^ RAM.bits x ≤ 2 ^ max (RAM.bits x) (RAM.bits y) :=
    Nat.pow_le_pow_right (by norm_num) (le_max_left _ _)
  have h2 : 2 ^ RAM.bits y ≤ 2 ^ max (RAM.bits x) (RAM.bits y) :=
    Nat.pow_le_pow_right (by norm_num) (le_max_right _ _)
  rw [pow_succ]
  omega

theorem bits_mul_le (x y : ℕ) : RAM.bits (x * y) ≤ RAM.bits x + RAM.bits y := by
  apply Nat.size_le.2
  have hx : x < 2 ^ RAM.bits x := Nat.lt_size_self x
  have hy : y < 2 ^ RAM.bits y := Nat.lt_size_self y
  rw [pow_add]
  exact mul_lt_mul'' hx hy (Nat.zero_le _) (Nat.zero_le _)

theorem bits_mono {x y : ℕ} (h : x ≤ y) : RAM.bits x ≤ RAM.bits y := Nat.size_le_size h

theorem bits_le_of_lt {x n : ℕ} (h : x < 2 ^ n) : RAM.bits x ≤ n := Nat.size_le.2 h

private theorem ra_getD_set_self (w : List ℕ) (d a : ℕ) (hd : d < w.length) :
    (w.set d a).getD d 0 = a := by
  simp [List.getD_eq_getElem?_getD, hd]

private theorem ra_getD_set_ne (w : List ℕ) (d a r : ℕ) (h : d ≠ r) :
    (w.set d a).getD r 0 = w.getD r 0 := by
  simp [List.getD_eq_getElem?_getD, List.getElem?_set_ne h]

private theorem ra_le_mul (a u : ℕ) (hu : 1 ≤ u) : a ≤ a * u := by
  simpa using Nat.mul_le_mul_left a hu

/-- the value an operation writes has at most `o.wd w * u` bits -/
private theorem ra_val_bits (o : Op) (w : List ℕ) (u : ℕ) (m : Mem) (hu : 1 ≤ u) (h : WB w u m) :
    RAM.bits (o.val m) ≤ o.wd w * u := by
  cases o with
  | const d v =>
    exact le_trans (bits_const_le v) (ra_le_mul _ u hu)
  | add d x y =>
    have hx := h x
    have hy := h y
    have h1 : w.getD x 0 * u ≤ max (w.getD x 0) (w.getD y 0) * u :=
      Nat.mul_le_mul_right u (le_max_left _ _)
    have h2 : w.getD y 0 * u ≤ max (w.getD x 0) (w.getD y 0) * u :=
      Nat.mul_le_mul_right u (le_max_right _ _)
    have := bits_add_le (m x) (m y)
    simp only [Op.val, Op.wd, add_mul, one_mul]
    omega
  | sub d x y =>
    exact le_trans (bits_mono (Nat.sub_le _ _)) (h x)
  | mul d x y =>
    have := bits_mul_le (m x) (m y)
    have hx := h x
    have hy := h y
    simp only [Op.val, Op.wd, add_mul]
    omega
  | div d x y =>
    exact le_trans (bits_mono (Nat.div_le_self _ _)) (h x)
  | mod d x y =>
    exact le_trans (bits_mono (Nat.mod_le _ _)) (h x)

/-- **one operation** -/
theorem wd_sound (o : Op) (w : List ℕ) (u : ℕ) (m : Mem) (hu : 1 ≤ u) (hd : o.dest < w.length)
    (h : WB w u m) : WB (w.set o.dest (o.wd w)) u (o.exec m) ∧ o.cost m ≤ o.wcost w * u := by
  have hv := ra_val_bits o w u m hu h
  refine ⟨?_, ?_⟩
  · intro r
    by_cases hr : o.dest = r
    · subst hr
      rw [Op.exec, Function.update_self, ra_getD_set_self _ _ _ hd]
      exact hv
    · rw [Op.exec, Function.update_of_ne (Ne.symm hr), ra_getD_set_ne _ _ _ _ hr]
      exact h r
  · cases o with
    | const d v =>
      have : RAM.bits v ≤ (Nat.log2 v + 1) * u := hv
      simp only [Op.cost, Op.wcost, add_mul, one_mul] at this ⊢
      omega
    | add d x y =>
      have hx := h x
      have hy := h y
      have : RAM.bits (m x + m y) ≤ (max (w.getD x 0) (w.getD y 0) + 1) * u := hv
      simp only [Op.cost, Op.wcost, add_mul, one_mul] at this ⊢
      omega
    | sub d x y =>
      have hx := h x
      have hy := h y
      have : RAM.bits (m x - m y) ≤ w.getD x 0 * u := hv
      simp only [Op.cost, Op.wcost, add_mul, one_mul]
      omega
    | mul d x y =>
      have hx := h x
      have hy := h y
      have : RAM.bits (m x * m y) ≤ (w.getD x 0 + w.getD y 0) * u := hv
      simp only [Op.cost, Op.wcost, add_mul, one_mul] at this ⊢
      omega
    | div d x y =>
      have hx := h x
      have hy := h y
      have : RAM.bits (m x / m y) ≤ w.getD x 0 * u := hv
      simp only [Op.cost, Op.wcost, add_mul, one_mul]
      omega
    | mod d x y =>
      have hx := h x
      have hy := h y
      have : RAM.bits (m x % m y) ≤ w.getD x 0 * u := hv
      simp only [Op.cost, Op.wcost, add_mul, one_mul]
      omega

/-- **a straight block**: the map after the block, and its cost in units -/
theorem wOps_sound (l : List Op) (w : List ℕ) (u : ℕ) (m : Mem) (hu : 1 ≤ u)
    (hd : destsBelow l w.length = true) (h : WB w u m) :
    WB (wOps l w) u (execOps l m) ∧ costOps l m ≤ wcostOps l w * u := by
  induction l generalizing w m with
  | nil => exact ⟨h, by simp [costOps]⟩
  | cons o os ih =>
    have hd' : destsBelow (o :: os) w.length = (decide (o.dest < w.length) && destsBelow os w.length) := rfl
    rw [hd', Bool.and_eq_true, decide_eq_true_iff] at hd
    obtain ⟨h1, c1⟩ := wd_sound o w u m hu hd.1 h
    obtain ⟨h2, c2⟩ := ih (w.set o.dest (o.wd w)) (o.exec m) (by rw [List.length_set]; exact hd.2) h1
    refine ⟨h2, ?_⟩
    show o.cost m + costOps os (o.exec m) ≤ (o.wcost w + wcostOps os (w.set o.dest (o.wd w))) * u
    rw [add_mul]
    omega

theorem wOps_length (l : List Op) (w : List ℕ) : (wOps l w).length = w.length := by
  induction l generalizing w with
  | nil => rfl
  | cons o os ih => simp [wOps, ih]

/-- a weaker map -/
theorem WB.mono {w w' : List ℕ} {u : ℕ} {m : Mem} (h : WB w u m)
    (hle : ∀ r, w.getD r 0 ≤ w'.getD r 0) : WB w' u m :=
  fun r => le_trans (h r) (Nat.mul_le_mul_right u (hle r))

/-- **a loop**: if the map `w` is stable under the body outside `acc`, holds at the entry outside `acc`, and
the invariant bounds the accumulators at every head, then `w` holds at every head and each pass costs at most
`(2 + w[x] + wcostOps body w) * u` (test, body, jump back). -/
theorem loop_cost (x : ℕ) (body : List Op) (acc : List ℕ) (w : List ℕ) (u n : ℕ) (m : Mem) (hu : 1 ≤ u)
    (hd : destsBelow body w.length = true) (hstab : wStable body acc w = true)
    (h0 : ∀ r, r ∉ acc → RAM.bits (m r) ≤ w.getD r 0 * u)
    (hacc : ∀ i ≤ n, ∀ r ∈ acc, RAM.bits (iter body i m r) ≤ w.getD r 0 * u) :
    WB w u (iter body n m)
      ∧ loopCost x body n m ≤ n * ((2 + w.getD x 0 + wcostOps body w) * u) := by
  -- outside `acc` one pass does not widen the map
  have hst : ∀ r, r ∉ acc → (wOps body w).getD r 0 ≤ w.getD r 0 := by
    intro r hr
    by_cases hlt : r < w.length
    · have := List.all_eq_true.1 hstab r (List.mem_range.2 hlt)
      simp only [Bool.or_eq_true, decide_eq_true_eq, List.contains_iff_mem] at this
      rcases this with h' | h'
      · exact absurd h' hr
      · exact h'
    · rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none (by rw [wOps_length]; omega)]
      simp
  induction n generalizing m with
  | zero =>
    refine ⟨?_, by simp [loopCost]⟩
    intro r
    by_cases hr : r ∈ acc
    · exact hacc 0 (Nat.zero_le _) r hr
    · exact h0 r hr
  | succ n ih =>
    have hW : WB w u m := by
      intro r
      by_cases hr : r ∈ acc
      · exact hacc 0 (Nat.zero_le _) r hr
      · exact h0 r hr
    obtain ⟨hW1, hc1⟩ := wOps_sound body w u m hu hd hW
    have h0' : ∀ r, r ∉ acc → RAM.bits (execOps body m r) ≤ w.getD r 0 * u := fun r hr =>
      le_trans (hW1 r) (Nat.mul_le_mul_right u (hst r hr))
    have hacc' : ∀ i ≤ n, ∀ r ∈ acc, RAM.bits (iter body i (execOps body m) r) ≤ w.getD r 0 * u :=
      fun i hi r hr => hacc (i + 1) (by omega) r hr
    obtain ⟨hWn, hcn⟩ := ih (execOps body m) h0' hacc'
    refine ⟨hWn, ?_⟩
    have hx := hW x
    show (1 + RAM.bits (m x)) + costOps body m + 1 + loopCost x body n (execOps body m)
      ≤ (n + 1) * ((2 + w.getD x 0 + wcostOps body w) * u)
    have e : (n + 1) * ((2 + w.getD x 0 + wcostOps body w) * u)
        = n * ((2 + w.getD x 0 + wcostOps body w) * u) + 2 * u + w.getD x 0 * u + wcostOps body w * u := by
      ring
    rw [e]
    omega

/-! ## The maps of the program -/

/-- the accumulators of the segments (empty for straight blocks) -/
def accs : List (List ℕ) :=
  [[], [R.k], [], [R.p2], [], [R.X], [], [R.cst], [], [R.Bm], [], [R.H], [], [R.Rr], [], [R.S, R.n1], []]

/-- the map at the start: one unit in cell 0 -/
def w0 : List ℕ := 1 :: List.replicate (R.top - 1) 0

/-- the map after a segment -/
def Seg.wNext (acc : List ℕ) (w : List ℕ) : Seg → List ℕ
  | .ops l => wOps l w
  | .loop _ body => wLoop body acc w

/-- the cost coefficient of a segment: the whole block, resp. one pass of the loop -/
def Seg.kappa (acc : List ℕ) (w : List ℕ) : Seg → ℕ
  | .ops l => wcostOps l w
  | .loop x body => 2 + (wLoop body acc w).getD x 0 + wcostOps body (wLoop body acc w)

/-- the map before segment `i` -/
def wAt : ℕ → List ℕ
  | 0 => w0
  | i + 1 => (segs.getD i (.ops [])).wNext (accs.getD i []) (wAt i)

/-- the cost coefficient of segment `i` -/
def kap (i : ℕ) : ℕ := (segs.getD i (.ops [])).kappa (accs.getD i []) (wAt i)

/-- **the constant of the cost bound**: every coefficient, plus one step per segment (the last test of a loop) -/
def K0 : ℕ := ((List.range 17).map kap).sum + 17

/-- the unit: every cell holds at most `k 2^k` bits at every loop head (values below `b ^ b`) -/
def U (k : ℕ) : ℕ := k * 2 ^ k

end F6R
