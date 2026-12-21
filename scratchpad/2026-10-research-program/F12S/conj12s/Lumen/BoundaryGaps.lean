import ShortStep

/- Contributor: Lumen, model GPT-6. The gaps m/18 and m/36. -/
namespace Lumen.FourThree
open Lumen.Mixed

theorem evenD {m X A v l : ℤ} (hl : l = 1 ∨ l = -1)
    (hm : 108 ∣ m) (hx : 2*X = m*A+2*v) (ha : 4 ∣ A)
    (hv : v = 8 ∨ v = -8) : Gap m X A v l := by
  obtain ⟨t,ht⟩ := hm
  have hX : X = 54*(t*A)+v := by rw [ht] at hx; linarith
  have h4 : 4 ∣ X := by
    obtain ⟨w,hw⟩ := ha
    rw [hw] at hX
    have : X = 216*(t*w)+v := by linarith
    omega
  have h3 : IsCoprime (2*X) 3 := by
    obtain ⟨q,hq⟩ : ∃ q : ℤ, 2*X = 3*q+1 ∨ 2*X = 3*q-1 := by
      refine ⟨(2*X+1)/3,?_⟩
      omega
    rcases hq with h|h
    · exact ⟨1,-q,by linarith⟩
    · exact ⟨-1,q,by linarith⟩
  obtain ⟨z,hz⟩ := solveOdd (a := A) (g := 6*t) hl (show IsCoprime (2*X) (3^2) from h3.pow_right)
  refine ⟨18,6*t,z,by decide,by linarith,by decide,by omega,by omega,?_⟩
  have h : 4 ∣ X*(l*(2*z+6*t)-1)+A := dvd_add (dvd_mul_of_dvd_left h4 _) ha
  exact (show IsCoprime (4 : ℤ) (3^2) from ⟨-2,1,by decide⟩).mul_dvd h hz

theorem evenR {m X A v l : ℤ} (hl : l = 1 ∨ l = -1)
    (hm : 108 ∣ m) (hD : ∃ g, m = 36*g ∧ g%2 = 1)
    (hx : 2*X = m*A+2*v) (ha : 18 ∣ A)
    (hv : v = 27 ∨ v = -27) : Gap m X A v l := by
  obtain ⟨t,ht⟩ := hm
  obtain ⟨g,hg,hg'⟩ := hD
  have hX : X = 54*(t*A)+v := by rw [ht] at hx; linarith
  obtain ⟨U,hU⟩ : 9 ∣ X := by omega
  obtain ⟨a,ha'⟩ : 9 ∣ A := by omega
  have h2 : IsCoprime U 2 := ⟨1,-(U/2),by omega⟩
  have he : 2 ∣ U*(l*g-1)+a := by
    have h1 : 2 ∣ l*g-1 := by rcases hl with rfl|rfl <;> simp only [one_mul,neg_one_mul] <;> omega
    exact dvd_add (dvd_mul_of_dvd_right h1 _) (by omega)
  obtain ⟨z,w,hw⟩ := solveEven hl (show IsCoprime U (2^2) from h2.pow_right) he
  refine ⟨36,g,z,by decide,by linarith,by decide,by omega,by omega,w,?_⟩
  rw [hU,ha']
  linear_combination 9*hw

theorem cubic (t r d : ℤ) :
    let m := 108*t
    let A := 108*t^2*r^3+18*t*r^2*d+r*d^2
    2*(m/6*r+d)^3 = m*A+2*d^3 ∧ ∃ B, 6*(A-r*d^2) = m*B := by
  intro m A
  refine ⟨?_,6*t*r^3+r^2*d,?_⟩ <;> unfold m A
  · rw [show 108*t/6 = 18*t by omega]; ring
  · ring

theorem repeats (t r d : ℤ) (ht : 19000000 ≤ 108*t) (ho : t%2 = 1)
    (hr : 0 ≤ r ∧ r ≤ 6)
    (hd : (d = 2 ∨ d = -2) ∨ ((d = 3 ∨ d = -3) ∧ 2 ∣ r)) :
    ∃ w, Seven.hit (108*t) (108*t/6*r+d) w := by
  let m := 108*t
  let x := m/6*r+d
  let A := 108*t^2*r^3+18*t*r^2*d+r*d^2
  obtain ⟨hx,hB⟩ := cubic t r d
  have h : ∀ l, l = 1 ∨ l = -1 → Gap m (x^3) A (d^3) l := by
    intro l hl
    rcases hd with hd|⟨hd,he⟩
    · apply evenD hl ⟨t,rfl⟩ hx
      · rcases hd with rfl|rfl
        · exact ⟨27*t^2*r^3+9*t*r^2+r,by ring⟩
        · exact ⟨27*t^2*r^3-9*t*r^2+r,by ring⟩
      · rcases hd with rfl|rfl <;> norm_num
    · apply evenR hl ⟨t,rfl⟩ ⟨3*t,by ring,by omega⟩ hx
      · obtain ⟨w,hw⟩ := he
        refine ⟨6*t^2*r^3+t*r^2*d+w,?_⟩
        rcases hd with rfl|rfl <;> rw [hw] <;> ring
      · rcases hd with rfl|rfl <;> norm_num
  have hc : 0 ≤ r*d^2 ∧ r*d^2 ≤ 96 := by
    rcases hd with (rfl|rfl)|⟨(rfl|rfl),_⟩ <;> norm_num <;> omega
  obtain ⟨s,hs,hv⟩ : ∃ s : ℤ, (s = 1 ∨ s = -1) ∧ 1 ≤ s*d^3 ∧ s*d^3 ≤ 27 := by
    rcases hd with (rfl|rfl)|⟨(rfl|rfl),_⟩
    · exact ⟨1,by decide⟩
    · exact ⟨-1,by decide⟩
    · exact ⟨1,by decide⟩
    · exact ⟨-1,by decide⟩
  obtain ⟨p,q,hp,hq,he,hu⟩ := collide ht (Or.inl rfl) hs hv hc hx hB (h 1 (Or.inl rfl))
  obtain ⟨a,b,ha,hb,hf,hl⟩ := collide ht (Or.inr rfl) hs hv hc hx hB (h (-1) (Or.inr rfl))
  simp only [one_mul] at hu
  simp only [neg_one_mul] at hl
  refine ⟨(-p,q,-b,-a),Or.inr ?_,Or.inr ?_⟩
  · simp only [neg_neg]
    exact ⟨hp,hq,he,hu⟩
  · change -m ≤ 10*(-b) ∧ -b < -a ∧ -a ≤ -1 ∧
      Dyadic.cu m x (-b) = Dyadic.cu m x (-a)
    exact ⟨by unfold m; omega,by omega,by omega,hl.symm⟩

#print axioms repeats
end Lumen.FourThree
