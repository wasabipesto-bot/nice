import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Range
import Mathlib.Data.Finset.Filter

/- Kernel verification of the finite output condition in conj6constructive.
   The root bound and digit definitions are written out in diverse. The
   check script also elaborates the statements against the pinned Basic. -/

namespace Lumen.Small

def expand (b : ℕ) : ℕ → ℕ → List ℕ
  | 0, _ => []
  | t+1, n => if n = 0 then [] else n%b :: expand b t (n/b)

theorem expand_eq {b : ℕ} (hb : 2 ≤ b) (t n : ℕ) (hn : n < b^t) :
    expand b t n = Nat.digits b n := by
  induction t generalizing n with
  | zero =>
    rw [pow_zero] at hn
    have : n = 0 := by omega
    simp [this, expand]
  | succ t ih =>
    by_cases hz : n = 0
    · simp [hz, expand]
    rw [pow_succ] at hn
    rw [expand, ite_eq_right hz, Nat.digits_of_two_le_of_pos hb (by omega : 0 < n),
        ih _ ((Nat.div_lt_iff_lt_mul (by omega : 0 < b)).mpr hn)]

def tally : List ℕ → ℕ → ℕ → ℕ
  | [], _, c => c
  | x::xs, m, c => tally xs (m ||| 2^x) (if m.testBit x then c else c+1)

theorem tally_correct (xs : List ℕ) (m : ℕ) (s : Finset ℕ)
    (hs : ∀ i, m.testBit i = true ↔ i ∈ s) :
    tally xs m s.card = (s ∪ xs.toFinset).card := by
  induction xs generalizing m s with
  | nil => simp [tally]
  | cons x xs ih =>
    have hnew : ∀ i, (m ||| 2^x).testBit i = true ↔ i ∈ insert x s := by
      intro i
      simp only [Nat.testBit_or, Nat.testBit_two_pow, Bool.or_eq_true,
        decide_eq_true_eq, hs, Finset.mem_insert]
      rw [or_comm, eq_comm (a := x)]
    have hcard : (if m.testBit x then s.card else s.card+1) = (insert x s).card := by
      by_cases h : x ∈ s
      · rw [ite_eq_left ((hs x).mpr h), Finset.insert_eq_of_mem h]
      rw [ite_eq_right (mt (hs x).mp h), Finset.card_insert_of_notMem h]
    rw [tally, hcard, ih _ _ hnew, List.toFinset_cons, Finset.union_insert, Finset.insert_union]

def diverse (b n D : ℕ) : Prop :=
  n ∈ (Finset.range (b ^ ((b-2)/5+1))).filter
      (fun x => (Nat.digits b (x^2)).length + (Nat.digits b (x^3)).length = b) ∧
  (Nat.digits b (n^2) ++ Nat.digits b (n^3)).toFinset.card = D ∧ 3*b ≤ 4*D

theorem certify {b n D j k : ℕ} (hb : 2 ≤ b) (hn : n < b ^ ((b-2)/5+1))
    (hs : n^2 < b^j) (hc : n^3 < b^k)
    (hl : (expand b j (n^2)).length + (expand b k (n^3)).length = b)
    (ht : tally (expand b j (n^2) ++ expand b k (n^3)) 0 0 = D)
    (hd : 3*b ≤ 4*D) : diverse b n D := by
  rw [expand_eq hb j _ hs, expand_eq hb k _ hc] at ht hl
  refine ⟨Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hn, hl⟩, ?_, hd⟩
  have t := tally_correct (Nat.digits b (n^2) ++ Nat.digits b (n^3)) 0 ∅ (by simp)
  simpa only [Finset.empty_union, Finset.card_empty, ht] using t.symm

def n9 : ℕ :=
  6 * ((512^103-1) / 511) - 182 + 511^2 * (4*512^59-512^57-468)

set_option maxRecDepth 5000
set_option maxHeartbeats 3000000
set_option exponentiation.threshold 2048

theorem witness9 : diverse 512 n9 388 := by
  apply certify (j := 205) (k := 307) <;> decide +kernel

#print axioms witness9

def n10 : ℕ :=
  (1236*1024^204-13378)/23 + 529 * (973*1024^120+9*1024^175)
    - 529 * (5*1024^110 + 6*1024^119 + 1024^121 + 5*1024^108 + 5*1024^176)

theorem witness10 : diverse 1024 n10 769 := by
  apply certify (j := 410) (k := 614) <;> decide +kernel

#print axioms witness10

/-- A second root from the version of the beam with a visited set. -/
def second9 : ℕ :=
  6 * ((512^103-1) / 511) - 182 + 511^2 * (10*512^58+2*512^2-468)

theorem second_witness9 : diverse 512 second9 388 := by
  apply certify (j := 205) (k := 307) <;> decide +kernel

#print axioms second_witness9

/-- A lower bound at k=11, short of the required 1536. -/
def n11 : ℕ :=
  let b := 2048
  let plus := 1629*b^355 + 3*b^357 + 15*b^358 + 3*b^359 + 6*b^360 + 6*b^361 +
    4*b^363 + 5*b^364 + 2*b^365 + 9*b^369
  let minus := b^163 + 5*b^209 + 2*b^362 + 17*b^366 + 3*b^367 + 5*b^368 +
    5*b^371 + b^372
  (1364*b^409+26476)/37 + 37^2*plus - 37^2*minus

theorem lower11 :
    (Nat.digits 2048 (n11^2) ++ Nat.digits 2048 (n11^3)).toFinset.card = 1500 ∧
    (Nat.digits 2048 (n11^2)).length + (Nat.digits 2048 (n11^3)).length = 2048 ∧
    n11 < 2048^410 := by
  have hs : n11^2 < 2048^819 := by decide +kernel
  have hc : n11^3 < 2048^1229 := by decide +kernel
  have e₁ := expand_eq (by decide : 2 ≤ 2048) 819 _ hs
  have e₂ := expand_eq (by decide : 2 ≤ 2048) 1229 _ hc
  rw [← e₁, ← e₂]
  refine ⟨?_, by decide +kernel, by decide +kernel⟩
  have t := tally_correct (expand 2048 819 (n11^2) ++ expand 2048 1229 (n11^3)) 0 ∅ (by simp)
  rw [Finset.empty_union, Finset.card_empty] at t
  rw [← t]
  decide +kernel

#print axioms lower11
end Lumen.Small
