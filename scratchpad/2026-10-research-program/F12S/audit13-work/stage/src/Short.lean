-- Contributor: Lumen, model GPT-6
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

namespace Lumen.SixClasses
set_option maxHeartbeats 1000000

/-- Four steps in place of the 32 of HeavyNine.hit. A signed phase on a lattice, in units of 1/D. -/
theorem hit (f : ℤ → ℤ) (D C w : ℤ)
    (hc : 0 < C) (hs : 30*C ≤ D)
    (step : ∀ i : ℤ, f (i+1) - f i ≡ w + i*C [ZMOD D]) :
    ∃ i : ℤ, 0 ≤ i ∧ 6*(i*C) ≤ 7*D ∧ 0 < f i % D ∧ 5*(f i % D) ≤ 2*D := by
  have hd : 0 < D := by omega
  let y := (D/4-w)%D
  have hy0 : 0 ≤ y := Int.emod_nonneg _ hd.ne'
  have hy1 : y < D := Int.emod_lt_of_pos _ hd
  have hy : y ≡ D/4-w [ZMOD D] := by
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
  have grows : ∀ j : ℕ, j ≤ 4 → (j : ℤ)*D ≤ 4*r (n+j) := by
    intro j
    induction j with
    | zero => simpa using mul_nonneg (show (0 : ℤ) ≤ 4 by decide) (hr n).1
    | succ j ih =>
      intro hj
      have hj' : (j : ℤ) < 4 := by omega
      have hi := ih (by omega)
      let i := n+j
      let v := D/4 + n*C - y + (j : ℤ)*C
      have hmul := Int.mul_le_mul_of_nonneg_right (show (j : ℤ) ≤ 3 by omega) hc.le
      have hpos := Int.mul_nonneg (show 0 ≤ (j : ℤ) by omega) hc.le
      have hv : D ≤ 4*v ∧ 5*v ≤ 2*D := by dsimp [v]; omega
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
      have hup : 6*((i+1)*C) ≤ 7*D := by
        dsimp [i]
        rw [add_mul, add_mul, one_mul]
        omega
      have hbad : 2*D < 5*(r (i+1)+1) := by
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
      change (j : ℤ)*D + D ≤ 4*r (i+1)
      change (j : ℤ)*D ≤ 4*r i at hi
      omega
  have := grows 4 (by decide)
  change 4*D ≤ 4*r (n+4) at this
  have := (hr (n+4)).2
  omega


def raw (m X k : ℤ) : ℤ :=
  (m+1)*X*(m^2*k*(k-1)+2*m*k+2)

def Z (m X k : ℤ) : ℤ := (raw m X k/(2*m^3))%(m+1)

theorem floor_eq (a b D v c e : ℤ) (hd : 0 < D) (he : e = 1 ∨ e = -1)
    (hl : 0 < (e*a)%D) (hh : 5*((e*a)%D) ≤ 2*D)
    (hn : 0 ≤ v) (hp : 5*v < 3*D) :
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
    (hz : 4*z = 1+H*w) :
    ∃ k u : ℤ, a ≤ k ∧ k < a+H ∧ 2*e*(2*k+2*R-1)+A = H*u := by
  let P := 2*e*(2*a+2*R-1)+A
  let t := -e*z*P
  refine ⟨a+t%H, -w*P-4*e*(t/H), ?_, ?_, ?_⟩
  · have := Int.emod_nonneg t hh.ne'
    omega
  · have := Int.emod_lt_of_pos t hh
    omega
  have ht := Int.emod_add_mul_ediv t H
  have ht' : 4*e*t = -(1+H*w)*P := by
    unfold t
    linear_combination -4*z*P*he - P*hz
  change 2*e*(2*(a+t%H)+2*R-1)+A = H*(-w*P-4*e*(t/H))
  have hp : P = 2*e*(2*a+2*R-1)+A := rfl
  linear_combination 4*e*ht + ht' - hp

theorem step_phase (m X A e k H : ℤ)
    (hx : X = 2*m*A+8*e) (he : e^2 = 1) :
    let f := fun i : ℤ => e * raw m X (k+H*i)
    ∀ i : ℤ, f (i+1) - f i ≡ f 1 - f 0 + i*(16*m^2*H^2) [ZMOD 2*m^3] := by
  intro f i
  apply Int.modEq_iff_dvd.mpr
  refine ⟨-i*H^2*(2*e*A*(m+1)+8), ?_⟩
  dsimp [f,raw]
  linear_combination -2*i*e*m^2*H^2*(m+1)*hx - 16*i*m^2*H^2*(m+1)*he

theorem gap (m X A e k H D u : ℤ)
    (hx : X = 2*m*A+8*e) (hm : m = 4*D*H)
    (hu : 2*e*(2*k+2*D-1)+A = H*u) :
    raw m X (k+2*D) = raw m X k + e*(32*(m+1)*m*D) +
      2*m^3*((m+1)*(2*D*A*(2*k+2*D-1)+u)) := by
  unfold raw
  linear_combination
    2*(m+1)*D*(m^2*(2*k+2*D-1)+2*m)*hx +
    8*m^2*(m+1)*D*hu - 2*m^2*(m+1)*u*hm

theorem small_four (m X A e H D z w a : ℤ)
    (hx : X = 2*m*A+8*e) (hs : e = 1 ∨ e = -1)
    (hm : m = 4*D*H) (hh : 7 ≤ H) (hz : 4*z = 1+H*w)
    (hup : H ≤ 255) (hbase : 16000000 < m) :
    ∃ l : ℤ, a ≤ l ∧ l < l+2*D ∧ 500*(l+2*D-a) < 49*m ∧
      Z m X l = Z m X (l+2*D) := by
  have he : e^2 = 1 := by rcases hs with rfl | rfl <;> decide
  have hH : 0 < H := by omega
  have hD' : 15000 ≤ D := by
    by_contra! h
    linarith only [hm,hbase,hup,Int.mul_le_mul_of_nonneg_right h hH.le]
  have hD : 0 < D := by omega
  have hm' : 28*D ≤ m := by
    linarith only [hm, Int.mul_le_mul_of_nonneg_left hh hD.le]
  have hM : 0 < m := by omega
  have hm2 : 0 < m^2 := pow_pos hM _
  obtain ⟨k,u,hk,hku,hu⟩ := start a A D H z w e he hH hz
  let f := fun i : ℤ => e * raw m X (k+H*i)
  have hc : 0 < 16*m^2*H^2 :=
    mul_pos (mul_pos (by decide) hm2) (pow_pos hH _)
  have hsize : 30*(16*m^2*H^2) ≤ 2*m^3 := by
    have h2 : 240*H^2 ≤ m := by
      linarith only [hbase, mul_le_mul hup hup hH.le (by decide)]
    linarith only [Int.mul_le_mul_of_nonneg_left h2 hm2.le]
  obtain ⟨i,hi,hi',hl,ht⟩ := hit f _ _ (f 1 - f 0) hc hsize (step_phase m X A e k H hx he)
  have hi₁ : 12*(H*i) ≤ 7*D := by
    apply Int.le_of_mul_le_mul_right _ (mul_pos hm2 hH)
    linarith only [hi', congrArg (fun x : ℤ => x*m^2) hm]
  let l := k+H*i
  have h0 : 0 ≤ H*i := mul_nonneg hH.le hi
  have hmod : 2*e*(2*l+2*D-1)+A = H*(u+4*e*i) := by
    unfold l
    linear_combination hu
  have hv : 0 ≤ 32*(m+1)*m*D :=
    mul_nonneg (mul_nonneg (by omega) hM.le) hD.le
  have hv' : 5*(32*(m+1)*m*D) < 3*(2*m^3) := by
    have h1 : 160*(m+1) < 168*m := by omega
    have h2 : 160*(m+1)*D < 6*m^2 := by
      linarith only [Int.mul_lt_mul_of_pos_right h1 hD,
        Int.mul_le_mul_of_nonneg_left hm' hM.le]
    linarith only [Int.mul_lt_mul_of_pos_right h2 hM]
  refine ⟨l, by unfold l; omega, by omega, ?_, ?_⟩
  · unfold l
    linarith only [hku, hi₁, hm', hD', hup]
  · unfold Z
    rw [gap m X A e l H D _ hx hm hmod]
    exact (floor_eq _ _ _ _ _ e (mul_pos (by decide) (pow_pos hM _)) hs hl ht hv hv').symm

#print axioms small_four
end Lumen.SixClasses
