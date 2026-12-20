-- Contributor: Lumen, model GPT-6
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

namespace Lumen.Wall

set_option maxHeartbeats 1500000

/-- Common scale for the cube phase, including negative positions. -/
def scale (m : ℤ) : ℤ := 2*m^3

def phase (m X k : ℤ) : ℤ := X*(m^2*k*(k-1)+2*m*k+2)

def raw (m X k : ℤ) : ℤ := (m+1)*phase m X k

def digit (m X k : ℤ) : ℤ := (raw m X k / scale m)%(m+1)

def drift (m D τ : ℤ) : ℤ := (m+1)*(2*m*D*τ)

def left (s q D j : ℤ) : ℤ := (s-j*q*D)/2

def right (s q D j : ℤ) : ℤ := (s+j*q*D)/2

/-- With E(s)=N*t, type H needs t even. -/
def parity (s q D t : ℤ) : Prop :=
  2 ∣ s ∨ (s%2 = 1 ∧ (q*D)%2 = 1 ∧ 2 ∣ t)

def halfTerm (m q D ζ τ s t n p : ℤ) : ℤ :=
  (m+1)*n*(ζ*D*(s-1-p*q*D)+t) - n*p*τ*q*D^2

def omegaNum (m q D τ n p : ℤ) : ℤ := m^2*n*p*τ*q*D^2

/-- Difference of two positions with sum s-iqD and gap jqD. -/
theorem difference (m X q D N ζ τ s t j i k : ℤ)
    (hm : m = D*N) (hx : q*X = m*ζ+τ)
    (hw : τ*(s-1)+2*ζ = N*t)
    (hk : 2*k+j*q*D = s-i*q*D) :
    phase m X (k+j*q*D) - phase m X k =
      m^3*j*(ζ*D*(s-1-i*q*D)+t) - omegaNum m q D τ j i + j*(2*m*D*τ) := by
  unfold phase omegaNum
  linear_combination m^2*j*q*D*X*hk +
    (m^2*j*D*(s-1-i*q*D)+2*m*j*D)*hx + m^2*j*D*hw - m^2*j*t*hm

theorem indices (s q D j t : ℤ) (hw : parity s q D t) (hj : j%2 = s%2) :
    2*left s q D j = s-j*q*D ∧ right s q D j = left s q D j+j*q*D := by
  have he : (j*q*D)%2 = s%2 := by
    rw [mul_assoc, Int.mul_emod, hj]
    rcases hw with h|⟨h,h',_⟩
    · rw [Int.emod_eq_zero_of_dvd h, zero_mul]; decide
    · rw [h,h']; decide
  unfold left right
  omega

/-- Lemma 1, in the scale 2m³. -/
theorem pair (m X q D N ζ τ s t j : ℤ)
    (hm : m = D*N) (hx : q*X = m*ζ+τ)
    (hw : τ*(s-1)+2*ζ = N*t)
    (hp : parity s q D t) (hj : j%2 = s%2) :
    ∃ v : ℤ, phase m X (right s q D j) =
      phase m X (left s q D j) + j*(2*m*D*τ) + scale m*v := by
  obtain ⟨ha,hb⟩ := indices s q D j t hp hj
  have hd : 2 ∣ j*(ζ*D*(s-1-0*q*D)+t) := by
    rcases hp with h|⟨h,_,ht⟩
    · exact dvd_mul_of_dvd_left (by omega) _
    · exact dvd_mul_of_dvd_right
        (Int.dvd_add (Int.dvd_mul_of_dvd_right (by simp; omega)) ht) _
  obtain ⟨v,hv⟩ := hd
  refine ⟨v, ?_⟩
  rw [hb]
  have h := difference m X q D N ζ τ s t j 0 (left s q D j) hm hx hw (by simp; omega)
  unfold omegaNum at h
  unfold scale
  linear_combination h + m^3*hv

/-- The raw value at the right differs by j times the signed drift,
    modulo (m+1) times the scale. -/
theorem pair_raw (m X q D N ζ τ s t j : ℤ)
    (hm : m = D*N) (hx : q*X = m*ζ+τ)
    (hw : τ*(s-1)+2*ζ = N*t)
    (hp : parity s q D t) (hj : j%2 = s%2) :
    ∃ v : ℤ, raw m X (right s q D j) =
      raw m X (left s q D j) + j*drift m D τ + scale m*((m+1)*v) := by
  obtain ⟨v,hv⟩ := pair m X q D N ζ τ s t j hm hx hw hp hj
  refine ⟨v,?_⟩
  unfold raw drift
  rw [hv]
  ring

/-- A signed change within the same cell preserves the digit label. -/
theorem same (a b T v c : ℤ) (ht : 0 < T)
    (hl : 0 ≤ a%T+v) (hu : a%T+v < T) :
    ((a+v+T*(b*c))/T)%b = (a/T)%b := by
  have he : a+v+T*(b*c) = a%T+v+T*(a/T+b*c) := by
    linarith only [Int.ediv_mul_add_emod a T]
  rw [he, Int.add_mul_ediv_left _ _ ht.ne',
      Int.ediv_eq_zero_of_lt hl hu, zero_add, Int.add_mul_emod_self_left]

/-- Lemma 2, also allowing changes of a full cell or more. -/
theorem miss (a a' b T v : ℤ) (ht : 0 < T)
    (h : ∃ c : ℤ, a' = a+v+T*(b*c)) (hne : (a/T)%b ≠ (a'/T)%b) :
    (0 ≤ v → T-v ≤ a%T) ∧ (v ≤ 0 → a%T < -v) := by
  obtain ⟨c,rfl⟩ := h
  have h0 := Int.emod_nonneg a ht.ne'
  have h1 := Int.emod_lt_of_pos a ht
  constructor <;> intro hv <;> by_contra! contra <;>
    exact hne (same a b T v c ht (by omega) (by omega)).symm

/-- Lemma 3, equality before reducing by whole turns. -/
theorem left_difference (m X q D N ζ τ s t i j n p : ℤ)
    (hm : m = D*N) (hx : q*X = m*ζ+τ)
    (hw : τ*(s-1)+2*ζ = N*t) (hp : parity s q D t)
    (hi : i%2 = s%2) (hj : j%2 = s%2)
    (hn : 2*n = j-i) (ha : 2*p = i+j) :
    raw m X (left s q D i) - raw m X (left s q D j) =
      m^3*halfTerm m q D ζ τ s t n p - omegaNum m q D τ n p +
      n*drift m D τ := by
  have h1 := (indices s q D i t hp hi).1
  have h2 := (indices s q D j t hp hj).1
  have h3 : left s q D i = left s q D j + n*q*D := by
    have h4 : 2*left s q D i = 2*(left s q D j + n*q*D) := by
      linear_combination h1 - h2 - q*D*hn
    omega
  have h5 : 2*left s q D j + n*q*D = s-p*q*D := by
    have hjp : j = n+p := by omega
    rw [hjp] at h2 ⊢
    linear_combination h2
  have hr := difference m X q D N ζ τ s t n p (left s q D j) hm hx hw h5
  rw [h3]
  unfold raw halfTerm omegaNum drift
  unfold omegaNum at hr
  linear_combination (m+1)*hr

theorem even_halfTerm (m q D ζ τ s t n p : ℤ) (hp : parity s q D t)
    (h : 2 ∣ n ∨ (s%2=1 ∧ 2 ∣ p)) : 2 ∣ halfTerm m q D ζ τ s t n p := by
  unfold halfTerm
  rcases h with hn|⟨hs,ha⟩
  · have h₁ := Int.dvd_mul_of_dvd_right (b:=m+1) hn
    exact Int.dvd_sub (dvd_mul_of_dvd_left h₁ _)
      (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left
        (dvd_mul_of_dvd_left hn _) _) _) _)
  · have ht : 2 ∣ t := by unfold parity at hp; omega
    have he : 2 ∣ s-1-p*q*D := by
      have h₁ : 2 ∣ p*q*D := dvd_mul_of_dvd_left (dvd_mul_of_dvd_left ha _) _
      omega
    have hx : 2 ∣ ζ*D*(s-1-p*q*D)+t :=
      Int.dvd_add (Int.dvd_mul_of_dvd_right he) ht
    exact Int.dvd_sub (Int.dvd_mul_of_dvd_right hx)
      (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left
        (Int.dvd_mul_of_dvd_right ha) _) _) _)

/-- Distance at least r from the lattice Tℤ. -/
def far (T x r : ℤ) : Prop := ∀ z : ℤ, r ≤ |x+T*z|

/-- The two signed failure intervals cannot coexist with the separation. -/
theorem two_misses (a a' b b' B T i j n p δ C : ℤ) (ht : 0 < T)
    (hi : 0 ≤ i) (hj : 0 ≤ j) (hn : 2*n = j-i) (hp : 2*p = i+j)
    (h1 : ∃ c : ℤ, a' = a+i*δ+T*(B*c))
    (h2 : ∃ c : ℤ, b' = b+j*δ+T*(B*c))
    (he : a-b = -C+n*δ) (hs : far T C (p*|δ|)) :
    (a/T)%B = (a'/T)%B ∨ (b/T)%B = (b'/T)%B := by
  by_contra! h
  have ma := miss _ _ _ _ _ ht h1 h.1
  have mb := miss _ _ _ _ _ ht h2 h.2
  have ha := Int.ediv_mul_add_emod a T
  have hb := Int.ediv_mul_add_emod b T
  have eq : C+T*(a/T-b/T) = n*δ - a%T + b%T := by
    linarith only [ha,hb,he]
  have h₁ : i*δ = p*δ-n*δ := by
    rw [show i = p-n by omega, sub_mul]
  have h₂ : j*δ = p*δ+n*δ := by
    rw [show j = p+n by omega, add_mul]
  have sep := hs (a/T-b/T)
  rw [eq] at sep
  apply (not_lt_of_ge sep)
  rcases le_total 0 δ with hδ|hδ
  · rw [abs_of_nonneg hδ]
    have ha' := ma.1 (mul_nonneg hi hδ)
    have hb' := mb.1 (mul_nonneg hj hδ)
    have hta := Int.emod_lt_of_pos a ht
    have htb := Int.emod_lt_of_pos b ht
    exact abs_lt.mpr ⟨by omega, by omega⟩
  · rw [abs_of_nonpos hδ, mul_neg]
    have ha' := ma.2 (mul_nonpos_of_nonneg_of_nonpos hi hδ)
    have hb' := mb.2 (mul_nonpos_of_nonneg_of_nonpos hj hδ)
    have hta := Int.emod_nonneg a ht.ne'
    have htb := Int.emod_nonneg b ht.ne'
    exact abs_lt.mpr ⟨by omega, by omega⟩

/-- Proposition 4. The inequality alone suffices, even without j·ε < 1. -/
theorem criterion (m X q D N ζ τ s t i j n p : ℤ) (hm0 : 0 < m)
    (hm : m = D*N) (hx : q*X = m*ζ+τ)
    (hw : τ*(s-1)+2*ζ = N*t) (hp : parity s q D t)
    (hi : i%2 = s%2) (hj : j%2 = s%2) (h1 : 0 ≤ i) (h2 : 0 ≤ j)
    (hn : 2*n = j-i) (ha : 2*p = i+j)
    (hs : far (scale m) (omegaNum m q D τ n p - m^3*halfTerm m q D ζ τ s t n p)
      (p*|drift m D τ|)) :
    digit m X (left s q D i) = digit m X (right s q D i) ∨
    digit m X (left s q D j) = digit m X (right s q D j) := by
  have he := left_difference m X q D N ζ τ s t i j n p hm hx hw hp hi hj hn ha
  unfold digit
  refine two_misses _ _ _ _ _ _ i j n p (drift m D τ) _
    (mul_pos (by decide) (pow_pos hm0 _)) h1 h2 hn ha
    (pair_raw m X q D N ζ τ s t i hm hx hw hp hi)
    (pair_raw m X q D N ζ τ s t j hm hx hw hp hj) ?_ hs
  linarith only [he]

theorem even_far (m H W r : ℤ) (hh : 2 ∣ H) (h : far (scale m) W r) :
    far (scale m) (W-m^3*H) r := by
  obtain ⟨u,rfl⟩ := hh
  intro z
  rw [show W-m^3*(2*u)+scale m*z = W+scale m*(z-u) by unfold scale; ring]
  exact h _

theorem double_far (m H W r : ℤ) (h : far (scale m) (2*W) (2*r)) :
    far (scale m) (W-m^3*H) r := by
  intro z
  have h' := h (2*z-H)
  rw [show 2*W+scale m*(2*z-H) = 2*(W-m^3*H+scale m*z) by unfold scale; ring] at h'
  rcases le_total 0 (W-m^3*H+scale m*z) with ha|ha
  · rw [abs_of_nonneg (mul_nonneg (by decide) ha)] at h'
    rw [abs_of_nonneg ha]; omega
  · rw [abs_of_nonpos (mul_nonpos_of_nonneg_of_nonpos (by decide) ha)] at h'
    rw [abs_of_nonpos ha]; omega

#print axioms pair
#print axioms miss
#print axioms left_difference
#print axioms even_halfTerm
#print axioms two_misses
#print axioms criterion
#print axioms even_far
#print axioms double_far

/-- Also recover the literal floor of b times the fractional phase. -/
theorem digit_eq (m X k : ℤ) (hm : 0 < m) :
    digit m X k = (m+1)*(phase m X k % scale m)/scale m := by
  let T := scale m
  let a := phase m X k
  have ht : 0 < T := mul_pos (by decide) (pow_pos hm _)
  have hb : 0 < m+1 := by omega
  have h0 := mul_nonneg hb.le (Int.emod_nonneg a ht.ne')
  have h1 := mul_lt_mul_of_pos_left (Int.emod_lt_of_pos a ht) hb
  have he : (m+1)*a = (m+1)*(a%T) + T*((m+1)*(a/T)) := by
    linear_combination -(m+1)*Int.ediv_mul_add_emod a T
  change ((m+1)*a/T)%(m+1) = (m+1)*(a%T)/T
  rw [he, Int.add_mul_ediv_left _ _ ht.ne', Int.add_mul_emod_self_left,
    Int.emod_eq_of_lt (Int.ediv_nonneg h0 ht.le) ((Int.ediv_lt_iff_lt_mul ht).mpr h1)]

#print axioms digit_eq

end Lumen.Wall
