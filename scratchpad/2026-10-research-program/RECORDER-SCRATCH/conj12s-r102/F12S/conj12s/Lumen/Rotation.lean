import MixedCheck

/- Contributor: Lumen, model GPT-6. A run of failed repeats confines the
   remainders to one interval. Five small steps then contradict its width. -/
namespace Lumen.Mixed
open Lumen.Wall

theorem failRange (T b a a' D : ℤ) (ht : 0 < T)
    (h : ∃ z, a' = a+D+T*(b*z)) (hne : (a/T)%b ≠ (a'/T)%b) :
    (0 ≤ D → T-D ≤ a%T) ∧ (D ≤ 0 → a%T < -D) := by
  obtain ⟨z,rfl⟩ := h
  have h0 := Int.emod_nonneg a ht.ne'
  have h1 := Int.emod_lt_of_pos a ht
  have hh : ¬ (0 ≤ a%T+D ∧ a%T+D < T) := by
    rintro ⟨hl,hu⟩
    apply hne
    have he : a+D+T*(b*z) = a%T+D+T*(a/T+b*z) := by
      linarith only [Int.ediv_mul_add_emod a T]
    rw [he, Int.add_mul_ediv_left _ _ ht.ne', Int.ediv_eq_zero_of_lt hl hu,
      zero_add, Int.add_mul_emod_self_left]
  omega

theorem noWrap (T a a' S : ℤ) (ht : 0 < T)
    (h : ∃ z, a'-a = S+T*z)
    (ha : -76*T ≤ 100*(a'%T-a%T)) (hb : 100*(a'%T-a%T) ≤ 76*T)
    (hs : -21*T ≤ 100*S) (hs' : 100*S ≤ 21*T) : a'%T-a%T = S := by
  obtain ⟨z,hz⟩ := h
  let w := z+a/T-a'/T
  have he : a'%T-a%T = S+T*w := by
    unfold w
    linarith only [hz,Int.ediv_mul_add_emod a T,Int.ediv_mul_add_emod a' T]
  rcases lt_trichotomy w 0 with h|h|h
  · have := mul_le_mul_of_nonneg_left (show w ≤ -1 by omega) ht.le
    omega
  · rw [he,h]; ring
  · have := mul_le_mul_of_nonneg_left (show 1 ≤ w by omega) ht.le
    omega

theorem rotation (a b : ℕ → ℤ) (T B D s : ℤ) (ht : 0 < T) (hs : s = 1 ∨ s = -1)
    (hd : -76*T ≤ 100*D ∧ 100*D ≤ 76*T)
    (gap : ∀ n, n ≤ 5 → ∃ z, b n = a n+D+T*(B*z))
    (step : ∀ n, n < 5 → ∃ S z : ℤ, a (n+1)-a n = S+T*z ∧
       19*T ≤ 100*s*S ∧ 100*s*S ≤ 21*T) :
    ∃ n, n ≤ 5 ∧ (a n/T)%B = (b n/T)%B := by
  by_contra! hn
  have bound (i j : ℕ) (hi : i ≤ 5) (hj : j ≤ 5) :
      -76*T ≤ 100*(a i%T-a j%T) ∧ 100*(a i%T-a j%T) ≤ 76*T := by
    have h1 := failRange _ _ _ _ _ ht (gap i hi) (hn i hi)
    have h2 := failRange _ _ _ _ _ ht (gap j hj) (hn j hj)
    have h3 := Int.emod_nonneg (a i) ht.ne'
    have h4 := Int.emod_lt_of_pos (a i) ht
    have h5 := Int.emod_nonneg (a j) ht.ne'
    have h6 := Int.emod_lt_of_pos (a j) ht
    omega
  have inc (n : ℕ) (h : n < 5) : 19*T ≤ 100*s*(a (n+1)%T-a n%T) := by
    obtain ⟨S,z,he,hl,hu⟩ := step n h
    obtain ⟨ha,hb⟩ := bound (n+1) n h (by omega)
    rw [noWrap _ _ _ S ht ⟨z,he⟩ ha hb (by rcases hs with rfl|rfl <;> linarith)
      (by rcases hs with rfl|rfl <;> linarith)]
    exact hl
  have h := bound 5 0 (by decide) (by decide)
  rcases hs with rfl|rfl <;>
    linarith [inc 0 (by decide),inc 1 (by decide),inc 2 (by decide),inc 3 (by decide),
      inc 4 (by decide)]


def jump (m g v l : ℤ) := (m+1)*(2*m*l*g*v)
def moveBy (m v c l k : ℤ) :=
  m^2*(v*82944*(2*k+82944-l) + l*82944*(2*v+c)) + 2*m*l*82944*v

theorem pairGap {m X A v l g H k : ℤ} (hl : l = 1 ∨ l = -1)
    (hm : m = g*H) (hx : 2*X = m*A+2*v)
    (hk : 2*H ∣ X*(l*(2*k+g)-1)+A) :
    ∃ z, raw m X (l*(k+g)) = raw m X (l*k) + jump m g v l + scale m*((m+1)*z) := by
  obtain ⟨z,hz⟩ := hk
  refine ⟨l*z,?_⟩
  unfold raw phase scale jump
  rcases hl with rfl|rfl <;>
    first | linear_combination (m+1)*m*g*hx + (m+1)*m^2*g*hz - 2*(m+1)*m^2*z*hm
          | linear_combination -(m+1)*m*g*hx - (m+1)*m^2*g*hz + 2*(m+1)*m^2*z*hm

theorem pairStep {m X A v c l : ℤ} (hl : l = 1 ∨ l = -1)
    (hx : 2*X = m*A+2*v) (hc : ∃ B, 6*(A-c) = m*B) (k : ℤ) :
    ∃ z, raw m X (l*(k+82944))-raw m X (l*k) = moveBy m v c l k + scale m*z := by
  obtain ⟨B,hB⟩ := hc
  refine ⟨(41472*X+20736*A)*(2*k+82944-l)+41472*l*A+6912*l*B,?_⟩
  unfold raw phase moveBy scale
  rcases hl with rfl|rfl
  · linear_combination (41472*m^2*(2*k+82944-1)+82944*m*(m+1))*hx + 13824*m^2*hB
  · linear_combination (41472*m^2*(2*k+82944+1)-82944*m*(m+1))*hx - 13824*m^2*hB

theorem smallStep {m v c l k s : ℤ} (hm : 10^16 ≤ m) (hl : l = 1 ∨ l = -1)
    (hs : s = 1 ∨ s = -1) (hv : 1 ≤ s*v ∧ s*v ≤ 64) (hc : 0 ≤ c ∧ c ≤ 96)
    (hk : 199*m ≤ 1000*(s*v)*82944*k ∧ 1000*(s*v)*82944*k ≤ 201*m) :
    19*scale m ≤ 100*s*moveBy m v c l k ∧ 100*s*moveBy m v c l k ≤ 21*scale m := by
  let Y := s*v*82944*(2*k+82944-l) + l*82944*(2*(s*v)+s*c)
  have hy : 39*m ≤ 100*Y ∧ 100*Y ≤ 41*m := by
    have hsc : -96 ≤ s*c ∧ s*c ≤ 96 := by rcases hs with rfl|rfl <;> constructor <;> linarith only [hc]
    unfold Y
    rcases hl with rfl|rfl <;> constructor <;> linarith only [hm,hv,hk,hsc]
  have hr : -(10^10) ≤ 200*l*82944*(s*v) ∧ 200*l*82944*(s*v) ≤ 10^10 := by
    rcases hl with rfl|rfl <;> constructor <;> linarith only [hv]
  have he : 100*s*moveBy m v c l k = (100*Y)*m^2 + (200*l*82944*(s*v))*m := by
    unfold moveBy Y
    ring
  have h0 : 0 ≤ m := by omega
  have h1 : (10:ℤ)^10 ≤ m^2 := by nlinarith
  rw [he]
  unfold scale
  constructor
  · linarith only [mul_le_mul_of_nonneg_right hy.1 (sq_nonneg m),
      mul_le_mul_of_nonneg_right hr.1 h0, mul_le_mul_of_nonneg_right h1 h0]
  · linarith only [mul_le_mul_of_nonneg_right hy.2 (sq_nonneg m),
      mul_le_mul_of_nonneg_right hr.2 h0, mul_le_mul_of_nonneg_right h1 h0]

end Lumen.Mixed
