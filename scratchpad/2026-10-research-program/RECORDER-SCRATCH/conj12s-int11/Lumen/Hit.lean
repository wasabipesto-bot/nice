-- Contributor: Lumen, model GPT-6
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

-- Adapted from ../heavy-nine/Nine.lean, with a shorter sweep.
namespace Lumen.RankHit
set_option maxHeartbeats 1000000

/-- A signed phase on a lattice, in units of 1/D. -/
theorem hit (f : ℤ → ℤ) (D C w : ℤ)
    (hc : 0 < C) (hs : 512*C ≤ D)
    (step : ∀ i : ℤ, f (i+1) - f i ≡ w + i*C [ZMOD D]) :
    ∃ i : ℤ, 0 ≤ i ∧ i*C ≤ 2*D ∧ 0 < f i % D ∧ 8*(f i % D) ≤ D := by
  have hd : 0 < D := by omega
  let y := (D/16-w)%D
  have hy0 : 0 ≤ y := Int.emod_nonneg _ hd.ne'
  have hy1 : y < D := Int.emod_lt_of_pos _ hd
  have hy : y ≡ D/16-w [ZMOD D] := by
    unfold y Int.ModEq
    rw [Int.emod_emod]
  let n := y/C+1
  have hb : y < n*C ∧ n*C ≤ y+C := by
    dsimp [n]
    have := Int.ediv_mul_add_emod y C
    rw [add_mul, one_mul]
    have := Int.emod_lt_of_pos y hc
    have := Int.emod_nonneg y hc.ne'
    omega
  have hn : 0 ≤ n := by
    apply Int.le_of_mul_le_mul_right _ hc
    rw [zero_mul]
    omega
  let r (i : ℤ) := (f i - 1)%D
  have hr : ∀ i, 0 ≤ r i ∧ r i < D := fun i =>
    ⟨Int.emod_nonneg _ hd.ne', Int.emod_lt_of_pos _ hd⟩
  by_contra! bad
  have grows : ∀ j : ℕ, j ≤ 16 → (j : ℤ)*D ≤ 16*r (n+j) := by
    intro j
    induction j with
    | zero => simpa using mul_nonneg (show (0 : ℤ) ≤ 16 by decide) (hr n).1
    | succ j ih =>
      intro hj
      have hj' : (j : ℤ) < 16 := by omega
      have hi := ih (by omega)
      let i := n+j
      let v := D/16 + n*C - y + (j : ℤ)*C
      have hmul := Int.mul_le_mul_of_nonneg_right (show (j : ℤ) ≤ 16 by omega) hc.le
      have hpos := Int.mul_nonneg (show 0 ≤ (j : ℤ) by omega) hc.le
      have hv : D ≤ 16*v ∧ 8*v < D := by dsimp [v]; omega
      have hm : f (i+1) - f i ≡ v [ZMOD D] := by
        apply (step i).trans
        apply Int.modEq_iff_dvd.mpr
        convert hy.dvd using 1
        dsimp [i,v]
        ring
      have he : r (i+1) = (r i + v)%D := by
        have he₁ : f (i+1) - 1 ≡ (f i - 1) + v [ZMOD D] := by
          convert hm.add_left (f i - 1) using 1
          ring
        have he₂ : f i - 1 ≡ r i [ZMOD D] := by
          unfold r Int.ModEq
          rw [Int.emod_emod]
        exact he₁.trans (he₂.add_right v)
      have hlo : 0 ≤ i+1 := by dsimp [i]; omega
      have hup : (i+1)*C ≤ 2*D := by
        dsimp [i]
        rw [add_mul, add_mul, one_mul]
        omega
      have hbad : D < 8*(r (i+1)+1) := by
        by_contra! small
        have h0 := (hr (i+1)).1
        have hq : f (i+1) % D = r (i+1)+1 := by
          have hh : f (i+1) ≡ r (i+1)+1 [ZMOD D] := by
            have h' : f (i+1)-1 ≡ r (i+1) [ZMOD D] := by
              unfold r Int.ModEq
              rw [Int.emod_emod]
            simpa using h'.add_right 1
          unfold Int.ModEq at hh
          exact hh.trans (Int.emod_eq_of_lt (by omega) (by omega) : (r (i+1)+1)%D = _)
        have := bad _ hlo hup (by omega)
        omega
      have h0 := hr i
      have he' : r (i+1) = r i+v := by
        by_cases hh : r i + v < D
        · exact he.trans (Int.emod_eq_of_lt (by omega) hh)
        have he'' : r (i+1) = r i+v-D := by
          rw [he, ← Int.sub_emod_right, Int.emod_eq_of_lt (by omega) (by omega)]
        omega
      rw [Int.natCast_succ, ← add_assoc, add_mul, one_mul]
      change (j : ℤ)*D + D ≤ 16*r (i+1)
      change (j : ℤ)*D ≤ 16*r i at hi
      omega
  have := grows 16 (by decide)
  change 16*D ≤ 16*r (n+16) at this
  have := (hr (n+16)).2
  omega

def raw (m X k : ℤ) : ℤ :=
  (m+1)*X*(m^2*k*(k-1)+2*m*k+2)

def Z (m X k : ℤ) : ℤ := (raw m X k/(2*m^3))%(m+1)

theorem step_phase (m X A e k H : ℤ)
    (hx : 2*X = 9*m*A+54*e) (he : e^2 = 1) :
    let f := fun i : ℤ => e * raw m X (k+2*H*i)
    ∀ i : ℤ, f (i+1) - f i ≡ f 1 - f 0 + i*(216*m^2*H^2) [ZMOD 2*m^3] := by
  intro f i
  apply Int.modEq_iff_dvd.mpr
  refine ⟨-i*(18*H^2*e*A*(m+1)+108*H^2), ?_⟩
  dsimp [f,raw]
  linear_combination -4*i*e*m^2*H^2*(m+1)*hx - 216*i*m^2*H^2*(m+1)*he

theorem gap (m X A e k H R B u : ℤ)
    (hx : 2*X = 9*m*A+54*e) (hm : m = 9*R*H)
    (hb : R*A = 2*B) (hu : 3*e*(2*k+2*R-1)+A = H*u) :
    raw m X (k+2*R) = raw m X k + e*(108*(m+1)*m*R) +
      2*m^3*((m+1)*(9*B*(2*k+2*R-1)+u)) := by
  unfold raw
  linear_combination
    (m+1)*R*(m^2*(2*k+2*R-1)+2*m)*hx +
    9*m^3*(m+1)*(2*k+2*R-1)*hb +
    18*m^2*(m+1)*R*hu - 2*m^2*(m+1)*u*hm

theorem floor_eq (a b D v c e : ℤ) (hd : 0 < D) (he : e = 1 ∨ e = -1)
    (hl : 0 < (e*a)%D) (hh : 8*((e*a)%D) ≤ D)
    (hn : 0 ≤ v) (hp : 8*v < 7*D) :
    ((a+e*v+D*(b*c))/D)%b = (a/D)%b := by
  have eq : a+e*v+D*(b*c) = a%D+e*v+D*(a/D+b*c) := by
    linarith only [Int.ediv_mul_add_emod a D]
  have hb : 0 ≤ a%D+e*v ∧ a%D+e*v < D := by
    rcases he with rfl|rfl
    · simp only [one_mul] at *
      omega
    · simp only [neg_one_mul] at *
      have h : a % D = D - (-a)%D := by
        have ht : a = D - (-a)%D + D*(-((-a)/D)-1) := by
          linarith only [Int.ediv_mul_add_emod (-a) D]
        conv => lhs; arg 1; rw [ht]
        rw [Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by omega) (by omega)]
      omega
  rw [eq, Int.add_mul_ediv_left _ _ hd.ne',
      Int.ediv_eq_zero_of_lt hb.1 hb.2, zero_add, Int.add_mul_emod_self_left]

/-- Least nonnegative correction to the left endpoint. -/
theorem start (a A R H z w e : ℤ) (he : e^2 = 1) (hh : 0 < H)
    (hz : 6*z = 1+H*w) :
    ∃ k u : ℤ, a ≤ k ∧ k < a+H ∧ 3*e*(2*k+2*R-1)+A = H*u := by
  let P := 3*e*(2*a+2*R-1)+A
  let t := -e*z*P
  refine ⟨a+t%H, -w*P-6*e*(t/H), ?_, ?_, ?_⟩
  · have := Int.emod_nonneg t hh.ne'
    omega
  · have := Int.emod_lt_of_pos t hh
    omega
  have ht := Int.emod_add_mul_ediv t H
  have ht' : 6*e*t = -(1+H*w)*P := by
    unfold t
    linear_combination -6*z*P*he - P*hz
  change 3*e*(2*(a+t%H)+2*R-1)+A = H*(-w*P-6*e*(t/H))
  have hp : P = 3*e*(2*a+2*R-1)+A := rfl
  linear_combination 6*e*ht + ht' - hp

/-- Both positions fit in the first m/20 of any interval starting at a. -/
theorem collision (m X A e H R B z w a : ℤ)
    (hx : 2*X = 9*m*A+54*e) (hs : e = 1 ∨ e = -1)
    (hm : m = 9*R*H) (hb : R*A = 2*B)
    (hh : 7 ≤ H) (hz : 6*z = 1+H*w) (hr : 7000*H ≤ R) :
    ∃ l : ℤ, a ≤ l ∧ l < l+2*R ∧ 20*(l+2*R-a) < m ∧
      Z m X l = Z m X (l+2*R) := by
  have he : e^2 = 1 := by rcases hs with rfl | rfl <;> decide
  have hH : 0 < H := by omega
  have hR : 0 < R := by omega
  have hm' : 63*R ≤ m := by
    linarith only [hm, Int.mul_le_mul_of_nonneg_left hh hR.le]
  have hM : 0 < m := by omega
  have hm2 : 0 < m^2 := pow_pos hM _
  obtain ⟨k,u,hk,hku,hu⟩ := start a A R H z w e he hH hz
  let f := fun i : ℤ => e * raw m X (k+2*H*i)
  have hc : 0 < 216*m^2*H^2 :=
    mul_pos (mul_pos (by decide) hm2) (pow_pos hH _)
  have hsize : 512*(216*m^2*H^2) ≤ 2*m^3 := by
    have h1 : 63000*H^2 ≤ m := by
      linarith only [hm, Int.mul_le_mul_of_nonneg_right hr hH.le]
    have h2 : 55296*H^2 ≤ m := by omega
    linarith only [Int.mul_le_mul_of_nonneg_left h2 hm2.le]
  obtain ⟨i,hi,hi',hl,ht⟩ := hit f _ _ (f 1 - f 0) hc hsize (step_phase m X A e k H hx he)
  have hi₁ : 6*H*i ≤ R := by
    apply Int.le_of_mul_le_mul_right _ (mul_pos hm2 hH)
    linarith only [hi', congrArg (fun x : ℤ => x*m^2) hm]
  let l := k+2*H*i
  have h0 : 0 ≤ 2*H*i := mul_nonneg (by omega) hi
  have hmod : 3*e*(2*l+2*R-1)+A = H*(u+12*e*i) := by
    unfold l
    linear_combination hu
  have hv : 0 ≤ 108*(m+1)*m*R :=
    mul_nonneg (mul_nonneg (by omega) hM.le) hR.le
  have hv' : 8*(108*(m+1)*m*R) < 7*(2*m^3) := by
    have h1 : 864*(m+1) < 882*m := by omega
    have h2 : 864*(m+1)*R < 14*m^2 := by
      linarith only [Int.mul_lt_mul_of_pos_right h1 hR,
        Int.mul_le_mul_of_nonneg_left hm' hM.le]
    linarith only [Int.mul_lt_mul_of_pos_right h2 hM]
  refine ⟨l, by unfold l; omega, by omega, ?_, ?_⟩
  · unfold l
    linarith only [hku, hi₁, hm', hr, hH]
  · unfold Z
    rw [gap m X A e l H R B _ hx hm hb hmod]
    exact (floor_eq _ _ _ _ _ e (mul_pos (by decide) (pow_pos hM _)) hs hl ht hv hv').symm

theorem ninths (y : ℤ) : (y^3)%9 = 0 ∨ (y^3)%9 = 1 ∨ (y^3)%9 = 8 := by
  have h : y ≡ y%9 [ZMOD 9] := by unfold Int.ModEq; rw [Int.emod_emod]
  have h' : y^3 % 9 = (y%9)^3 % 9 := h.pow 3
  have hh : ∀ a : ℤ, 0 ≤ a → a < 9 → a^3%9 = 0 ∨ a^3%9 = 1 ∨ a^3%9 = 8 := by
    intro a h0 h9
    have ha : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 ∨ a=7 ∨ a=8 := by omega
    rcases ha with h|h|h|h|h|h|h|h|h <;> rw [h] <;> decide
  rw [h']
  exact hh _ (by omega) (by omega)

/-- Input after [S](a), writing X=(3y)^3. -/
def classes (m X A e : ℤ) : Prop :=
  X = 9*m*A+27*e ∨ X = 9*m*A+54*e ∨
  2*X = 9*m*A+27*e ∨ 2*X = 9*m*A+54*e ∨ 3*X = 9*m*A+27*e

theorem reduce (m X y A e H R z w : ℤ) (hc : classes m X A e)
    (hs : e = 1 ∨ e = -1) (hx : X = 27*y^3) (hm : m = 9*R*H)
    (hz : 6*z = 1+H*w) (hr : 2 ∣ R ∨ 3 ∣ R) (hp : 2 ∣ R → ¬2 ∣ X) :
    ∃ A' B : ℤ, 2*X = 9*m*A'+54*e ∧ R*A' = 2*B := by
  have hd : 81 ∣ 9*m*A := ⟨R*H*A, by rw [hm]; ring⟩
  have hbad : ¬(X = 9*m*A+54*e ∨ 2*X = 9*m*A+27*e) := by
    rcases hr with h|h
    · have := hp h
      obtain ⟨a,ha⟩ := h
      have h₂ : 2 ∣ 9*m*A := ⟨81*a*H*A, by rw [hm,ha]; ring⟩
      omega
    · obtain ⟨a,ha⟩ := h
      have h₃ : 243 ∣ 9*m*A := ⟨a*H*A, by rw [hm,ha]; ring⟩
      have := ninths y
      omega
  have hr' : X = 9*m*A+27*e ∨ 2*X = 9*m*A+54*e := by
    unfold classes at hc
    omega
  rcases hr' with h|h
  · exact ⟨2*A,R*A, by rw [h]; ring, by ring⟩
  · have h₂ : 2 ∣ R*H*A := by
      rw [show 9*m*A = 81*(R*H*A) by rw [hm]; ring] at h
      omega
    obtain ⟨t,ht⟩ := h₂
    refine ⟨A,3*z*R*A-t*w,h,?_⟩
    linear_combination -R*A*hz - w*ht

theorem nine (m X y A e H R z w a : ℤ) (hc : classes m X A e)
    (hs : e = 1 ∨ e = -1) (hx : X = 27*y^3) (hm : m = 9*R*H)
    (hh : 7 ≤ H) (hz : 6*z = 1+H*w) (hsize : 7000*H ≤ R)
    (hr : 2 ∣ R ∨ 3 ∣ R) (hp : 2 ∣ R → ¬2 ∣ X) :
    ∃ l : ℤ, a ≤ l ∧ l < l+2*R ∧ 20*(l+2*R-a) < m ∧
      Z m X l = Z m X (l+2*R) := by
  obtain ⟨A',B,h,hb⟩ := reduce m X y A e H R z w hc hs hx hm hz hr hp
  exact collision m X A' e H R B z w a h hs hm hb hh hz hsize

#print axioms hit
#print axioms collision
#print axioms nine
end Lumen.RankHit
