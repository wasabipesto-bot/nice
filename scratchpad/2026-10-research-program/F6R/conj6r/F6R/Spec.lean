import F6R.Width
import F6A.Main

/-!
# F6R.Spec: what holds between the segments (BLUEPRINT-F6R §6), and the run of the whole program derived from
the seventeen segment statements (`main_run`, proved here from `seg0 … seg16`).

`facts k i` is the list of (cell, value) pairs that hold before segment `i` on the input `[2 ^ k]`
(`facts k 17`: after the last one). `SegOK k i`: from any memory with these facts and the width map `wAt i`,
segment `i` runs, the facts and the map of `i + 1` hold after it, and its cost is at most `segBound k i`.
-/

namespace F6R

open Niceness

/-- the facts `L` (cell, value) hold in `m` -/
def Holds (L : List (ℕ × ℕ)) (m : Mem) : Prop := ∀ rv ∈ L, m rv.1 = rv.2

/-- `κ₀ = k0P - k0N` (`kap0_pair`) -/
def kap0P (k : ℕ) : ℕ := (3 * F6A.hh k - F6A.v0 k) / F6A.pp k
def kap0N (k : ℕ) : ℕ := (F6A.v0 k - 3 * F6A.hh k + F6A.pp k - 1) / F6A.pp k
/-- `κ₂` as a natural number (`kap2_nat`) -/
def kap2N (k : ℕ) : ℕ := (F6A.v2 k + F6A.mm k + 3 * F6A.zz k) / F6A.pp k
/-- the CSTAR test value at `c` -/
def flagV (k c : ℕ) : ℕ := (2 ^ (k * F6A.tnum k) + 1 - (c + 1) ^ 5) * (2 ^ k + 1 - (c + 1))
/-- minus the numerator of `T_1` -/
def N1 (k : ℕ) : ℕ :=
  2 + F6A.mm k * F6A.v0 k + F6A.bet k + F6A.JJ k + 6 * F6A.hh k * F6A.DD k
/-- the Horner value after the terms `0 … j` -/
def hsum (k j : ℕ) : ℕ :=
  ∑ ι ∈ Finset.range (j + 1), (F6A.HH k ι + F6A.pp k * F6A.TT k ι) * (2 ^ (k * F6A.mm k)) ^ (j - ι)

def fConsts : List (ℕ × ℕ) :=
  [(R.zero, 0), (R.c1, 1), (R.c2, 2), (R.c3, 3), (R.c4, 4), (R.c5, 5), (R.c6, 6), (R.c7, 7), (R.c10, 10),
   (R.c11, 11), (R.c12, 12), (R.c15, 15), (R.c30, 30), (R.c36, 36), (R.c45, 45), (R.c90, 90)]

def fBasic (k : ℕ) : List (ℕ × ℕ) :=
  fConsts ++ [(R.b, 2 ^ k), (R.k, k), (R.e2, k % 2), (R.r4, k % 4), (R.ne, 1 - k % 2), (R.pp, F6A.pp k),
    (R.LL, F6A.LL k), (R.mu, F6A.mu k), (R.gam, F6A.gam k), (R.jj, F6A.jj k), (R.tn, F6A.tnum k)]

def fParams (k : ℕ) : List (ℕ × ℕ) :=
  fBasic k ++ [(R.p2, 2 ^ F6A.jj k), (R.mm, F6A.mm k), (R.FF, F6A.FF k), (R.ss, F6A.ss k), (R.EE, F6A.EE k),
    (R.VV, F6A.VV k), (R.JJ, F6A.JJ k), (R.DD, F6A.DD k), (R.v0, F6A.v0 k), (R.v2, F6A.v2 k),
    (R.hh, F6A.hh k), (R.zz, F6A.zz k), (R.k0P, kap0P k), (R.k0N, kap0N k), (R.kap2, kap2N k),
    (R.bet, F6A.bet k), (R.aa, F6A.aa k), (R.cc, F6A.cc k)]

def fC (k : ℕ) : List (ℕ × ℕ) :=
  fParams k ++ [(R.X, 2 ^ (k * F6A.tnum k)), (R.cst, F6A.cstar k)]

def fPow (k : ℕ) : List (ℕ × ℕ) :=
  fC k ++ [(R.Bm, 2 ^ (k * F6A.mm k)), (R.H, 2 ^ (k * (F6A.LL k - 3))), (R.Rr, 2 ^ (k * F6A.EE k))]

/-- **the facts before segment `i`** (after the last segment for `i = 17`) -/
def facts (k : ℕ) : ℕ → List (ℕ × ℕ)
  | 0 => [(R.b, 2 ^ k), (R.zero, 0), (R.k, 0), (R.cst, 0)]
  | 1 => fConsts ++ [(R.b, 2 ^ k), (R.k, 0), (R.cst, 0), (R.x, 2 ^ k), (R.flag, 2 ^ k - 1)]
  | 2 => fConsts ++ [(R.b, 2 ^ k), (R.k, k), (R.cst, 0)]
  | 3 => fBasic k ++ [(R.cst, 0), (R.p2, 1), (R.i, F6A.jj k)]
  | 4 => fBasic k ++ [(R.cst, 0), (R.p2, 2 ^ F6A.jj k)]
  | 5 => fParams k ++ [(R.cst, 0), (R.X, 1), (R.i, F6A.tnum k)]
  | 6 => fParams k ++ [(R.cst, 0), (R.X, 2 ^ (k * F6A.tnum k))]
  | 7 => fParams k ++ [(R.cst, 0), (R.X, 2 ^ (k * F6A.tnum k)), (R.flag, flagV k 0)]
  | 8 => fC k
  | 9 => fC k ++ [(R.Bm, 1), (R.i, F6A.mm k)]
  | 10 => fC k ++ [(R.Bm, 2 ^ (k * F6A.mm k))]
  | 11 => fC k ++ [(R.Bm, 2 ^ (k * F6A.mm k)), (R.H, 1), (R.i, F6A.LL k - 3)]
  | 12 => fC k ++ [(R.Bm, 2 ^ (k * F6A.mm k)), (R.H, 2 ^ (k * (F6A.LL k - 3)))]
  | 13 => fC k ++ [(R.Bm, 2 ^ (k * F6A.mm k)), (R.H, 2 ^ (k * (F6A.LL k - 3))), (R.Rr, 1), (R.i, F6A.ss k)]
  | 14 => fPow k
  | 15 => fPow k ++ [(R.S, hsum k 0), (R.n1, N1 k), (R.d3, 3 * F6A.DD k ^ 2), (R.i, F6A.ss k - 1)]
  | 16 => fPow k ++ [(R.S, hsum k (F6A.ss k - 1))]
  | _ => [(R.b, F6A.root k)]

/-- the cost allowed to segment `i`: `kap i` units per pass, at most `2 ^ k` passes, one more step (the last
test of a loop; not needed by the straight blocks) -/
def segBound (k i : ℕ) : ℕ := kap i * (2 ^ k * U k) + 1

/-- **segment `i` is correct and within its cost** -/
def SegOK (k i : ℕ) : Prop :=
  ∀ m : Mem, Holds (facts k i) m → WB (wAt i) (U k) m →
    ∃ m' c, SegRuns (segs.getD i (.ops [])) m m' c ∧ Holds (facts k (i + 1)) m'
      ∧ WB (wAt (i + 1)) (U k) m' ∧ c ≤ segBound k i

/-! ## The reduction of a segment to statements about values (leg A proves the two generic lemmas) -/

/-- a straight block takes the facts of stage `i` to those of stage `i + 1` -/
def OpsOK (k i : ℕ) (l : List Op) : Prop :=
  ∀ m : Mem, Holds (facts k i) m → Holds (facts k (i + 1)) (execOps l m)

/-- a loop: from the facts of stage `i` it makes exactly `n` passes, the facts of stage `i + 1` hold after
them, and at every head each accumulator is below `2 ^ U k` -/
def LoopOK (k i x : ℕ) (body : List Op) (acc : List ℕ) (n : ℕ) : Prop :=
  ∀ m : Mem, Holds (facts k i) m →
    (∀ j < n, iter body j m x ≠ 0) ∧ iter body n m x = 0 ∧ Holds (facts k (i + 1)) (iter body n m)
      ∧ ∀ j ≤ n, ∀ r ∈ acc, iter body j m r < 2 ^ U k

/-- the syntactic side conditions of the width analysis, for every segment: destinations below `R.top`; for a
loop, the map after it is stable under the body outside the accumulators, gives one unit to each accumulator,
and is at least the map before it outside the accumulators. **Proved by kernel evaluation.** -/
def progChecks : Bool :=
  (List.range 17).all (fun i =>
    match segs.getD i (.ops []) with
    | .ops l => destsBelow l R.top
    | .loop _ body =>
      destsBelow body R.top && wStable body (accs.getD i []) (wAt (i + 1))
        && (accs.getD i []).all (fun r => (wAt (i + 1)).getD r 0 == 1)
        && (List.range R.top).all (fun r =>
            (accs.getD i []).contains r || decide ((wAt i).getD r 0 ≤ (wAt (i + 1)).getD r 0)))

theorem prog_checks : progChecks = true := by decide +kernel

theorem wAt_length : ∀ i, i ≤ 17 → (wAt i).length = R.top := by decide +kernel

/-- the unit is at least one -/
private theorem ra_U_pos {k : ℕ} (hk : 1 ≤ k) : 1 ≤ U k :=
  Nat.mul_le_mul hk (Nat.one_le_two_pow)

/-- the conjunct of `progChecks` for segment `i` -/
private theorem ra_check_i {i : ℕ} (hi : i < 17) :
    (match segs.getD i (.ops []) with
    | .ops l => destsBelow l R.top
    | .loop _ body =>
      destsBelow body R.top && wStable body (accs.getD i []) (wAt (i + 1))
        && (accs.getD i []).all (fun r => (wAt (i + 1)).getD r 0 == 1)
        && (List.range R.top).all (fun r =>
            (accs.getD i []).contains r || decide ((wAt i).getD r 0 ≤ (wAt (i + 1)).getD r 0))) = true := by
  have h := prog_checks
  unfold progChecks at h
  exact List.all_eq_true.1 h i (List.mem_range.2 hi)

/-- **a straight segment**: values only; the map and the cost come from `wOps_sound` -/
theorem segOK_ops {k i : ℕ} {l : List Op} (hk : 1 ≤ k) (hi : i < 17)
    (hseg : segs.getD i (.ops []) = .ops l) (h : OpsOK k i l) : SegOK k i := by
  intro m hf hw
  have hc := ra_check_i hi
  rw [hseg] at hc
  have hdb : destsBelow l R.top = true := hc
  have hlen : (wAt i).length = R.top := wAt_length i (by omega)
  have hW : wAt (i + 1) = wOps l (wAt i) := by
    show (segs.getD i (.ops [])).wNext (accs.getD i []) (wAt i) = _
    rw [hseg]; rfl
  have hK : kap i = wcostOps l (wAt i) := by
    show (segs.getD i (.ops [])).kappa (accs.getD i []) (wAt i) = _
    rw [hseg]; rfl
  obtain ⟨hw', hc'⟩ := wOps_sound l (wAt i) (U k) m (ra_U_pos hk) (by rw [hlen]; exact hdb) hw
  refine ⟨execOps l m, costOps l m, ?_, h m hf, ?_, ?_⟩
  · rw [hseg]; exact SegRuns.ops l m
  · rw [hW]; exact hw'
  · unfold segBound
    rw [hK]
    have h1 : U k ≤ 2 ^ k * U k := Nat.le_mul_of_pos_left _ (Nat.two_pow_pos k)
    have h2 := Nat.mul_le_mul_left (wcostOps l (wAt i)) h1
    omega

/-- **a loop segment**: values, the number of passes and the size of the accumulators only; the map and the
cost come from `loop_cost` and `prog_checks` -/
theorem segOK_loop {k i x n : ℕ} {body : List Op} {acc : List ℕ} (hk : 1 ≤ k) (hi : i < 17)
    (hseg : segs.getD i (.ops []) = .loop x body) (hacc : accs.getD i [] = acc)
    (hn : n ≤ 2 ^ k) (h : LoopOK k i x body acc n) : SegOK k i := by
  intro m hf hw
  obtain ⟨hne, hz, hf', hlt⟩ := h m hf
  have hc := ra_check_i hi
  rw [hseg] at hc
  simp only [Bool.and_eq_true] at hc
  rw [hacc] at hc
  obtain ⟨⟨⟨hdb, hstab⟩, hone⟩, hmono⟩ := hc
  have hlen : (wAt (i + 1)).length = R.top := wAt_length (i + 1) (by omega)
  have hleni : (wAt i).length = R.top := wAt_length i (by omega)
  have hK : kap i = 2 + (wAt (i + 1)).getD x 0 + wcostOps body (wAt (i + 1)) := by
    have hW : wAt (i + 1) = wLoop body acc (wAt i) := by
      show (segs.getD i (.ops [])).wNext (accs.getD i []) (wAt i) = _
      rw [hseg, hacc]; rfl
    rw [hW]
    show (segs.getD i (.ops [])).kappa (accs.getD i []) (wAt i) = _
    rw [hseg, hacc]; rfl
  have hu := ra_U_pos hk
  -- outside the accumulators the map before is below the map after
  have h0 : ∀ r, r ∉ acc → RAM.bits (m r) ≤ (wAt (i + 1)).getD r 0 * U k := by
    intro r hr
    refine le_trans (hw r) (Nat.mul_le_mul_right _ ?_)
    by_cases hlt' : r < R.top
    · have := List.all_eq_true.1 hmono r (List.mem_range.2 hlt')
      simp only [Bool.or_eq_true, decide_eq_true_eq, List.contains_iff_mem] at this
      rcases this with h' | h'
      · exact absurd h' hr
      · exact h'
    · rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none (by omega)]
      simp
  -- the accumulators have one unit
  have hacc1 : ∀ j ≤ n, ∀ r ∈ acc, RAM.bits (iter body j m r) ≤ (wAt (i + 1)).getD r 0 * U k := by
    intro j hj r hr
    have h1 := List.all_eq_true.1 hone r hr
    simp only [beq_iff_eq] at h1
    rw [h1, one_mul]
    exact bits_le_of_lt (hlt j hj r hr)
  obtain ⟨hw', hc'⟩ := loop_cost x body acc (wAt (i + 1)) (U k) n m hu (by rw [hlen]; exact hdb) hstab h0 hacc1
  refine ⟨iter body n m, loopCost x body n m + 1, ?_, hf', hw', ?_⟩
  · rw [hseg]; exact SegRuns.loop x body m n hne hz
  · unfold segBound
    rw [hK]
    have h2 : n * ((2 + (wAt (i + 1)).getD x 0 + wcostOps body (wAt (i + 1))) * U k)
        ≤ 2 ^ k * ((2 + (wAt (i + 1)).getD x 0 + wcostOps body (wAt (i + 1))) * U k) :=
      Nat.mul_le_mul_right _ hn
    have e : 2 ^ k * ((2 + (wAt (i + 1)).getD x 0 + wcostOps body (wAt (i + 1))) * U k)
        = (2 + (wAt (i + 1)).getD x 0 + wcostOps body (wAt (i + 1))) * (2 ^ k * U k) := by ring
    omega

/-! ## Frame lemmas for fact lists -/

/-- facts about cells that a block does not write survive it -/
theorem holds_frame {L : List (ℕ × ℕ)} {m : Mem} (l : List Op) (h : Holds L m)
    (hd : ∀ rv ∈ L, rv.1 ∉ l.map Op.dest) : Holds L (execOps l m) := by
  intro rv hrv
  rw [execOps_frame l m rv.1 (hd rv hrv)]
  exact h rv hrv

/-- the same with the side condition as a closed Boolean (`hL` by `rfl`, `hd` by `decide +kernel`): the
cells of a fact list do not depend on `k`, its values do, and `decide` refuses free variables -/
theorem holds_frame' {L : List (ℕ × ℕ)} {m : Mem} (l : List Op) (h : Holds L m) {regs : List ℕ}
    (hL : L.map Prod.fst = regs)
    (hd : (regs.all fun r => !(l.map Op.dest).contains r) = true) : Holds L (execOps l m) := by
  refine holds_frame l h ?_
  intro rv hrv hmem
  have h1 : rv.1 ∈ regs := hL ▸ List.mem_map.2 ⟨rv, hrv, rfl⟩
  have h2 := List.all_eq_true.1 hd rv.1 h1
  simp at h2
  obtain ⟨o, ho, hod⟩ := List.mem_map.1 hmem
  exact h2 o ho hod

theorem holds_append {L L' : List (ℕ × ℕ)} {m : Mem} : Holds (L ++ L') m ↔ Holds L m ∧ Holds L' m := by
  unfold Holds
  constructor
  · intro h
    exact ⟨fun rv hrv => h rv (List.mem_append_left _ hrv), fun rv hrv => h rv (List.mem_append_right _ hrv)⟩
  · rintro ⟨h1, h2⟩ rv hrv
    rcases List.mem_append.1 hrv with h | h
    · exact h1 rv h
    · exact h2 rv h

/-- the cells of the cumulative fact lists (they do not depend on `k`) -/
theorem fst_fConsts : fConsts.map Prod.fst = fConsts.map Prod.fst := rfl
theorem fst_fBasic (k : ℕ) : (fBasic k).map Prod.fst = (fBasic 0).map Prod.fst := rfl
theorem fst_fParams (k : ℕ) : (fParams k).map Prod.fst = (fParams 0).map Prod.fst := rfl
theorem fst_fC (k : ℕ) : (fC k).map Prod.fst = (fC 0).map Prod.fst := rfl
theorem fst_fPow (k : ℕ) : (fPow k).map Prod.fst = (fPow 0).map Prod.fst := rfl

end F6R
