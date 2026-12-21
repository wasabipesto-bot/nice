import Leading
import Mathlib.Data.Nat.Prime.Basic

/- Contributor: Lumen, model GPT-6. Injectivity after deleting the lower tails. -/
namespace Lumen.Leading
open Niceness

theorem size {b x k : ℕ} (hb : 64 ≤ b) (h5 : ¬ 5 ∣ b) (hl : rootLen b = k+1)
    (hx : x ∈ I b) : b^k ≤ x ∧ 4*x < b*b^k := by
  have lenx : (b.digits (x^2)).length + (b.digits (x^3)).length = b :=
    (Finset.mem_filter.mp hx).2
  have bp : 1 < b := by omega
  have xlt : x < b^(k+1) := by
    have z := Finset.mem_range.mp (Finset.mem_filter.mp hx).1
    unfold rootBound at z
    unfold rootLen at hl
    rwa [show k+1 = (b-2)/(2+3)+1 by omega]
  have h2' := (Nat.digits_length_le_iff bp _).mpr
    (show x^2 < b^((k+1)*2) by rw [pow_mul]; exact Nat.pow_lt_pow_left xlt (by decide))
  have h3' := (Nat.digits_length_le_iff bp _).mpr
    (show x^3 < b^((k+1)*3) by rw [pow_mul]; exact Nat.pow_lt_pow_left xlt (by decide))
  unfold rootLen at hl
  constructor
  · by_contra! h
    have h2 : x^2 < b^(2*k) := by
      rw [mul_comm 2 k, pow_mul]; exact Nat.pow_lt_pow_left h (by decide)
    have h3 : x^3 < b^(3*k) := by
      rw [mul_comm 3 k, pow_mul]; exact Nat.pow_lt_pow_left h (by decide)
    have := (Nat.digits_length_le_iff bp _).mpr h2
    have := (Nat.digits_length_le_iff bp _).mpr h3
    omega
  · by_contra! h
    have h2 : b^(2*k+1) ≤ x^2 := by
      apply Nat.le_of_mul_le_mul_left _ (show 0 < b by omega)
      calc b * b^(2*k+1) = (b*b^k)^2 := by rw [pow_succ, mul_comm 2 k, pow_mul]; ring
        _ ≤ (4*x)^2 := Nat.pow_le_pow_left h _
        _ ≤ b*x^2 := by rw [mul_pow]; gcongr; omega
    have h3 : b^(3*k+2) ≤ x^3 := by
      apply Nat.le_of_mul_le_mul_left _ (show 0 < b by omega)
      calc b * b^(3*k+2) = (b*b^k)^3 := by rw [pow_add, mul_comm 3 k, pow_mul]; ring
        _ ≤ (4*x)^3 := Nat.pow_le_pow_left h _
        _ ≤ b*x^3 := by rw [mul_pow]; gcongr; omega
    have := (Nat.lt_digits_length_iff bp _).mpr h2
    have := (Nat.lt_digits_length_iff bp _).mpr h3
    omega

theorem compare {b D x y : ℕ} (hd : D ≤ x) (h : x < y) (hu : 4*y < b*D) :
    x^2 + D ≤ y^2 ∧ x^3 + D^2 ≤ y^3 ∧
    3*D*y^2 + 2*x^3 ≤ 3*D*x^2 + 2*y^3 ∧
    2*y^3 + b*D*x^2 ≤ 2*x^3 + b*D*y^2 := by
  have h2 : x^2 + D ≤ y^2 := by nlinarith
  have h3 : x^3 + D^2 ≤ y^3 := by
    have := Nat.pow_le_pow_left (show x+1 ≤ y by omega) 3
    nlinarith [Nat.pow_le_pow_left hd 2]
  have lo : 3*D*(y+x) ≤ 2*(x^2+x*y+y^2) := by
    nlinarith [Nat.mul_le_mul_right (y+x) hd, Nat.mul_le_mul_left x h.le,
      Nat.mul_le_mul_left y h.le]
  have hi : 2*(x^2+x*y+y^2) ≤ b*D*(y+x) := by
    nlinarith [Nat.mul_le_mul_right (y+x) hu.le, Nat.mul_le_mul_left x h.le]
  refine ⟨h2,h3,?_,?_⟩
  · obtain ⟨u,he⟩ := Nat.exists_eq_add_of_le h.le
    rw [he] at lo ⊢
    nlinarith only [Nat.mul_le_mul_left u lo]
  · obtain ⟨u,he⟩ := Nat.exists_eq_add_of_le h.le
    rw [he] at hi ⊢
    nlinarith only [Nat.mul_le_mul_left u hi]
end Lumen.Leading

namespace Lumen.Leading
open Niceness

theorem diameter {b x y k r : ℕ} (hb : 64 ≤ b) (h5 : ¬ 5 ∣ b) (hl : rootLen b = k+1)
    (hx : x ∈ I b) (hy : y ∈ I b) (h : x < y)
    (s : Same b (k-1+r) (x^2) (y^2)) (t : Same b (2*k-1+r) (x^3) (y^3)) :
    y < x + b^r := by
  by_contra! wide
  have hk : 1 ≤ k := by unfold rootLen at hl; omega
  have bot := (size hb h5 hl hx).1
  obtain ⟨_,_,lo,hi⟩ := compare bot h (size hb h5 hl hy).2
  have h2 : x^2 + b^k*b^r ≤ y^2 := by
    nlinarith only [Nat.pow_le_pow_left wide 2, Nat.mul_le_mul_right (b^r) bot,
      Nat.zero_le (x*b^r), Nat.zero_le ((b^r)^2)]
  have h3 : x^3 + (b^k)^2*b^r ≤ y^3 := by
    nlinarith only [Nat.pow_le_pow_left wide 3,
      Nat.mul_le_mul_right (b^r) (Nat.pow_le_pow_left bot 2),
      Nat.zero_le (x^2*b^r), Nat.zero_le (x*(b^r)^2), Nat.zero_le ((b^r)^3)]
  have thin (j : ℕ) (hj : 1 ≤ j) : 2*b^(j-1) < b^j := by
    have he := pow_succ b (j-1)
    rw [Nat.sub_add_cancel hj] at he
    rw [he, mul_comm]
    exact Nat.mul_lt_mul_of_pos_left (by omega) (by positivity)
  have small := Nat.mul_lt_mul_of_pos_right (thin k hk) (by positivity : 0 < b^r)
  have small' := Nat.mul_lt_mul_of_pos_right (thin (2*k) (by omega)) (by positivity : 0 < b^r)
  rw [mul_comm 2 k, pow_mul] at small'
  obtain ⟨p,hp,hp'⟩ := gap (by omega : 16 ≤ b) (show x^2+2*b^(k-1+r)<y^2 by
    rw [pow_add, ← mul_assoc]; omega) s
  obtain ⟨q,hq,hq'⟩ := gap (by omega : 16 ≤ b) (show x^3+2*b^(2*k-1+r)<y^3 by
    rw [pow_add, ← mul_assoc,mul_comm 2 k]; omega) t
  by_cases he : q ≤ k+p
  · have hqle := Nat.pow_le_pow_right (by omega : 0 < b) he
    rw [pow_add] at hqle
    have pp : 0 < b^k*b^p := by positivity
    nlinarith only [pp, hqle, lo, hq', Nat.mul_le_mul_left (b^k) hp]
  · have hqge := Nat.pow_le_pow_right (by omega : 0 < b) (show k+p+1 ≤ q by omega)
    rw [pow_succ, pow_add] at hqge
    have pp : 0 < b*b^k*b^p := by positivity
    nlinarith only [pp, hqge, hi, hq, Nat.mul_le_mul_left (b*b^k) hp']

theorem rigid {b x y : ℕ} (hb : 64 ≤ b) (h5 : ¬ 5 ∣ b)
    (hx : x ∈ I b) (hy : y ∈ I b)
    (s : Same b (rootLen b-2) (x^2) (y^2))
    (t : Same b (2*rootLen b-3) (x^3) (y^3)) : x = y := by
  have hl : rootLen b = (rootLen b - 1)+1 := by unfold rootLen; omega
  have eq : 2*rootLen b-3 = 2*(rootLen b-1)-1 := by omega
  rw [eq] at t
  rw [show rootLen b-2 = rootLen b-1-1 by omega] at s
  rcases lt_trichotomy x y with h|h|h
  · have bound := diameter (r := 0) hb h5 hl hx hy h s t
    rw [pow_zero] at bound
    omega
  · exact h
  · have bound := diameter (r := 0) hb h5 hl hy hx h (fun i hi => (s i hi).symm)
      (fun i hi => (t i hi).symm)
    rw [pow_zero] at bound
    omega

theorem family {b x y : ℕ} (hb : 64 ≤ b) (hf : b ∈ powTwoFamily)
    (hx : x ∈ A b) (hy : y ∈ A b)
    (s : Same b (rootLen b-2) (x^2) (y^2))
    (t : Same b (2*rootLen b-3) (x^3) (y^3)) : x = y := by
  apply rigid hb _ (Finset.mem_filter.mp hx).1 (Finset.mem_filter.mp hy).1 s t
  obtain ⟨k,_,_,he⟩ := hf
  rw [he]
  intro h
  exact (by decide : ¬ 5 ∣ 2) ((by decide : Nat.Prime 5).dvd_of_dvd_pow h)

#print axioms diameter
#print axioms rigid
#print axioms family
end Lumen.Leading
