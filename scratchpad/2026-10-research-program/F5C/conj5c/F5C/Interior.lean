import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Range
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/- The numerical part of the modified Definition 5.2. Everything
   is over the rationals, as in F5/conj5/Conj5/Design.lean. -/

namespace Lumen.Interior

/-- If a digit bin has at most r elements, its probability times p-1
    is at most one. For the zero bin the count is at least r-2h-1
    with h = floor(r/(p+1)). -/
theorem binBounds {p r h n z : ℚ} (hp : 19 ≤ p) (hr : p ≤ 3*r)
    (hh : h = 0 ∨ 1 ≤ h) (hq : (p+1)*h ≤ r)
    (hn : n ≤ r) (hz : r - 2*h - 1 ≤ z) :
    (p-1) * (n / ((p-1)*r)) ≤ 1 ∧
    p-3 ≤ p * ((p-1) * (z / ((p-1)*r))) := by
  have hp' : 0 < p-1 := by linarith
  have hr' : 0 < r := by linarith
  have simpBin (x : ℚ) : (p-1)*(x / ((p-1)*r)) = x / r := by field_simp
  rw [simpBin, simpBin, ← mul_div_assoc]
  refine ⟨(div_le_iff₀ hr').2 (by linarith), (le_div_iff₀ hr').2 ?_⟩
  have hv : p * (2*h+1) ≤ 3*r := by
    rcases hh with he | he
    · rw [he]
      linarith
    · nlinarith [mul_nonneg (show 0 ≤ p by linarith) (sub_nonneg.mpr he)]
  nlinarith [mul_le_mul_of_nonneg_left hz (show 0 ≤ p by linarith)]

/-- Scaled lower bound, for any digit including zero. -/
theorem mass {p u : ℚ} (hp : 19 ≤ p) (hu : (p-1)*u ≤ 1) :
    3/2 ≤ (p-1)*(5/(p+1)-3*u) := by
  have h : 9/2 ≤ (p-1)*(5/(p+1)) := by
    rw [← mul_div_assoc, le_div_iff₀ (by linarith : 0 < p+1)]
    linarith
  linarith

/-- Upper bound specific to the zero digit. -/
theorem endpoint {p u : ℚ} (hp : 19 ≤ p) (hu : p-3 ≤ p*((p-1)*u)) :
    5/(p+1)-3*u ≤ 11/100 := by
  have h : 0 < p*(p-1) := mul_pos (by linarith) (by linarith)
  have hv : 5/(p+1) ≤ 11/100 + 3*u := by
    rw [div_le_iff₀ (by linarith : 0 < p+1)]
    apply le_of_mul_le_mul_left _ h
    have ha := mul_le_mul_of_nonneg_right hu (show 0 ≤ p+1 by linarith)
    have hb : 0 ≤ (p-19)^3 := pow_nonneg (by linarith) _
    linarith [sq_nonneg (p-19)]
  linarith

/-- X is the endpoint state's mass at residue zero. Y is the central
    state's mass there before the sum-zero perturbation. -/
theorem zeroBounds {p s Q X Y : ℚ} (hp : 19 ≤ p) (hs : 237/2000 ≤ s)
    (lo : 3/2 ≤ (p-1)*Q) (hi : Q ≤ 11/100)
    (hx : 17*X = 10*Q) (hy : (1-s)*X + s*Y = Q) :
    1/2 ≤ (p-1)*X ∧ X ≤ 1/2 ∧ 553/1000 ≤ (p-1)*Y ∧ Y ≤ 447/1000 := by
  have hX : 15/17 ≤ (p-1)*X := by
    linarith [congrArg (fun a : ℚ => (p-1)*a) hx]
  have hx0 : 0 < X := by
    by_contra! h
    nlinarith
  have hx1 : X ≤ 11/170 := by linarith
  have hxy : X ≤ Y := by
    by_contra! h
    nlinarith
  refine ⟨by linarith, by linarith, ?_, ?_⟩
  · nlinarith
  · by_contra! h
    nlinarith [mul_nonneg (show 0 ≤ s-237/2000 by linarith)
      (show 0 ≤ Y-X-(447/1000-11/170) by linarith)]

/-- Scaled bounds for a nonzero coordinate of A* and A'. -/
theorem interiorBounds {p s a x y Y : ℚ}
    (hs : 237/2000 ≤ s) (hs' : s ≤ 1/8)
    (ha : 3/4 ≤ (p-1)*a) (hY : 0 ≤ Y) (hY' : Y ≤ 447/1000)
    (hy : (p-1)*y = 1-Y) (hx : (1-s)*x + s*y = a) :
    1/2 ≤ (p-1)*x ∧ 553/1000 ≤ (p-1)*y := by
  refine ⟨?_, by linarith⟩
  by_contra! h
  have h1 := mul_le_mul_of_nonneg_left h.le (show 0 ≤ 1-s by linarith)
  have h2 := mul_le_mul_of_nonneg_left (show (p-1)*y ≤ 1 by linarith)
    (show 0 ≤ s by linarith)
  linarith [congrArg (fun v : ℚ => (p-1)*v) hx]

/-- Either choice of the indicator in an intermediate state. -/
theorem perturb {p y w i : ℚ} (hp : 19 ≤ p) (hy : 553/1000 ≤ (p-1)*y)
    (hw : (p-1)*w ≤ 67/64) (hi : 0 ≤ i) :
    1/(2*(p-1)) ≤ y + (1/20)*(i-w) := by
  rw [div_le_iff₀ (by linarith : 0 < 2*(p-1))]
  nlinarith

open Finset

def bin (p r c : ℕ) : Finset ℕ :=
  (range (p*r)).filter fun i => ¬p ∣ i ∧ (p+1)*i / (p*r) = c

/-- Each bin is contained in an interval of r consecutive integers. -/
theorem upper {p r : ℕ} (hp : 0 < p) (hr : 0 < r) (c : ℕ) :
    (bin p r c).card ≤ r := by
  have hd := Nat.mul_pos hp hr
  by_cases h : (bin p r c).Nonempty
  · let a := (bin p r c).min' h
    have hleft : c * (p*r) ≤ (p+1)*a := by
      rw [← (mem_filter.mp ((bin p r c).min'_mem h)).2.2]
      exact Nat.div_mul_le_self _ _
    have sub : bin p r c ⊆ (range r).image (fun j => a+j) := by
      intro i hi
      have hal : a ≤ i := min'_le _ _ hi
      have hright : (p+1)*i < (c+1)*(p*r) := by
        rw [← (mem_filter.mp hi).2.2, ← Nat.div_lt_iff_lt_mul hd]
        omega
      have hit : i < a+r := by
        by_contra! hm
        nlinarith [Nat.mul_le_mul_left (p+1) hm]
      exact mem_image.mpr ⟨i-a, mem_range.mpr (by omega), by omega⟩
    exact (card_le_card sub).trans (card_image_le.trans (card_range r).le)
  · simp [not_nonempty_iff_eq_empty.mp h]

/-- Of the first r-h integers, only multiples of p can miss the
    zero bin, and these belong to p times the range up to h. -/
theorem lower {p r : ℕ} (hp : 0 < p) :
    r ≤ (bin p r 0).card + 2*(r/(p+1)) + 1 := by
  let h := r / (p+1)
  have hlt : r < (p+1)*(h+1) := Nat.lt_mul_div_succ _ (by omega)
  have sub : range (r-h) ⊆ bin p r 0 ∪ (range (h+1)).image (fun j => p*j) := by
    intro i hi
    have hi' := mem_range.mp hi
    have hsmall : (p+1)*i < p*r := by
      have hle : i+h+1 ≤ r := by omega
      nlinarith [Nat.mul_le_mul_left (p+1) hle]
    apply mem_union.mpr
    by_cases hc : p ∣ i
    · obtain ⟨j,rfl⟩ := hc
      right
      refine mem_image.mpr ⟨j, mem_range.mpr ?_, rfl⟩
      have ha : (p+1)*j < r := by
        apply lt_of_mul_lt_mul_left' (a := p)
        nlinarith
      by_contra! hj
      nlinarith [Nat.mul_le_mul_left (p+1) hj]
    · exact Or.inl (mem_filter.mpr ⟨mem_range.mpr (by nlinarith), hc, Nat.div_eq_of_lt hsmall⟩)
  have hc := (card_le_card sub).trans (card_union_le _ _)
  have hd : ((range (h+1)).image (fun j => p*j)).card ≤ h+1 :=
    card_image_le.trans (card_range _).le
  rw [card_range] at hc
  unfold h at *
  omega

def band (p r c : ℕ) : ℚ := (bin p r c).card / (((p : ℚ)-1)*r)

/-- The two bounds from the actual floor-digit formula. -/
theorem bandBounds {p r : ℕ} (hp : 19 ≤ p) (hr : p ≤ 3*r) (c : ℕ) :
    ((p : ℚ)-1)*band p r c ≤ 1 ∧
    (p : ℚ)-3 ≤ p * (((p : ℚ)-1)*band p r 0) := by
  apply binBounds (h := (↑(r/(p+1) : ℕ) : ℚ)) (by exact_mod_cast hp) (by exact_mod_cast hr)
  · rcases Nat.eq_zero_or_pos (r/(p+1)) with he | he
    · left
      simp [he]
    · right
      exact_mod_cast he
  · exact_mod_cast Nat.mul_div_le r (p+1)
  · exact_mod_cast upper (by omega : 0 < p) (by omega : 0 < r) c
  · have h := lower (r := r) (by omega : 0 < p)
    have h' : (r : ℚ) ≤ (bin p r 0).card + 2*(↑(r/(p+1) : ℕ) : ℚ) + 1 := by
      exact_mod_cast h
    linarith

def cube (p r t c : ℕ) := (2*band p r c + band p t c)/3

theorem cubeBounds {p r t : ℕ} (hp : 19 ≤ p) (hr : p ≤ 3*r) (ht : p ≤ 3*t) (c : ℕ) :
    ((p : ℚ)-1)*cube p r t c ≤ 1 ∧
    (p : ℚ)-3 ≤ p * (((p : ℚ)-1)*cube p r t 0) := by
  obtain ⟨h1,h2⟩ := bandBounds hp hr c
  obtain ⟨h3,h4⟩ := bandBounds hp ht c
  unfold cube
  constructor <;> linarith

/-- The modified endpoint and central marginals, coordinate by coordinate.
    Here s is z-t₁ and the two moduli of the digit law are p*r, p*t. -/
def target (p r t : ℕ) := 5/((p : ℚ)+1) - 3*cube p r t 0

def X (p r t : ℕ) := 10*target p r t/17
def Y (p r t : ℕ) (s : ℚ) := (target p r t - (1-s)*X p r t)/s

def central (p r t : ℕ) (s : ℚ) (c : ℕ) :=
  if c = 0 then Y p r t s else (1-Y p r t s)/((p : ℚ)-1)

def outer (p r t : ℕ) (s : ℚ) (c : ℕ) :=
  if c = 0 then X p r t else
    ((5/((p : ℚ)+1) - 3*cube p r t c)/2 - s*central p r t s c)/(1-s)

/-- Uniform modified interior condition. Set i to the indicator of
    c = l-1. The final identity is the nominal mean before splitting
    residue zero into the two endpoint digits. -/
theorem modified {p r t : ℕ} (hp : 19 ≤ p) (hr : p ≤ 3*r) (ht : p ≤ 3*t)
    {s w i : ℚ} (hs : 237/2000 ≤ s) (hs' : s ≤ 1/8)
    (hw : ((p : ℚ)-1)*w ≤ 67/64) (hi : 0 ≤ i) (c : ℕ) :
    1/(2*((p : ℚ)-1)) ≤ outer p r t s c ∧
    1/(2*((p : ℚ)-1)) ≤ central p r t s c + (1/20)*(i-w) ∧
    (1-s)*outer p r t s c + s*central p r t s c =
      if c = 0 then target p r t else (5/((p : ℚ)+1) - 3*cube p r t c)/2 := by
  have h : (19 : ℚ) ≤ p := by exact_mod_cast hp
  have h1 : 0 < (p : ℚ)-1 := by linarith
  have h2 : 0 < s := by linarith
  have h3 : 0 < 1-s := by linarith
  have hy : (1-s)*X p r t + s*Y p r t s = target p r t := by
    unfold Y
    rw [mul_div_cancel₀ _ h2.ne']
    ring
  obtain ⟨hx0,_,hy0,hy1⟩ := zeroBounds h hs
    (mass h (cubeBounds hp hr ht 0).1) (endpoint h (cubeBounds hp hr ht 0).2)
    (X := X p r t) (Y := Y p r t s) (by unfold X target; ring) hy
  have hb : 0 ≤ Y p r t s := by
    by_contra! he
    nlinarith
  rw [div_le_iff₀ (by linarith : 0 < 2*((p : ℚ)-1))]
  by_cases hc : c = 0
  · simp only [outer, central, hc, ite_true]
    exact ⟨by linarith, perturb h hy0 hw hi, hy⟩
  · have eq : (1-s)*outer p r t s c + s*central p r t s c =
        (5/((p : ℚ)+1) - 3*cube p r t c)/2 := by
      rw [outer, ite_eq_right hc, mul_div_cancel₀ _ h3.ne']
      ring
    have eq' : ((p : ℚ)-1)*central p r t s c = 1-Y p r t s := by
      rw [central, ite_eq_right hc, mul_div_cancel₀ _ h1.ne']
    obtain ⟨hx,hy'⟩ := interiorBounds hs hs' (by linarith [mass h (cubeBounds hp hr ht c).1])
      hb hy1 eq' eq
    rw [ite_eq_right hc]
    exact ⟨by linarith, perturb h hy' hw hi, eq⟩

#print axioms bandBounds
#print axioms modified
end Lumen.Interior
