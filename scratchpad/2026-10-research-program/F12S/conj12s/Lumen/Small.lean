-- Contributor: Lumen, model GPT-6
-- Adapted from ../nine-translates/Translate.lean and ../six-classes/Short.lean.
import Translate

namespace Lumen.ThreeResiduals
open Lumen.HeavyNine
open Lumen.Translates
set_option maxHeartbeats 1800000

theorem step8 (m X A e k H : ℤ)
    (hx : X = 4*m*A+24*e) (he : e^2 = 1) :
    let f := fun i : ℤ => e * raw m X (k+H*i)
    ∀ i : ℤ, f (i+1) - f i ≡ f 1 - f 0 + i*(48*m^2*H^2) [ZMOD 2*m^3] := by
  intro f i
  apply Int.modEq_iff_dvd.mpr
  refine ⟨-i*H^2*(4*e*A*(m+1)+24), ?_⟩
  dsimp [f,raw]
  linear_combination -2*i*e*m^2*H^2*(m+1)*hx - 48*i*m^2*H^2*(m+1)*he

theorem gap8 (m X A e k H R u : ℤ)
    (hx : X = 4*m*A+24*e) (hm : m = 8*R*H)
    (hu : 3*e*(2*k+2*R-1)+A = H*u) :
    raw m X (k+2*R) = raw m X k + e*(96*(m+1)*m*R) +
      2*m^3*((m+1)*(4*R*A*(2*k+2*R-1)+u)) := by
  unfold raw
  linear_combination
    2*(m+1)*R*(m^2*(2*k+2*R-1)+2*m)*hx +
    16*m^2*(m+1)*R*hu - 2*m^2*(m+1)*u*hm

theorem curvature8 (m X A e k H n : ℤ) (hx : X = 4*m*A+24*e) :
    let f := fun i : ℤ => raw m X (k+H*i)
    let D := 2*m^3
    D ∣ f (2*n)%D - 2*(f n%D) + f 0%D - (e*48*m^2*H^2)*n*n := by
  intro f D
  have hz (i : ℤ) : f i%D = f i - D*(f i/D) := by
    linarith only [Int.ediv_mul_add_emod (f i) D]
  rw [hz,hz,hz]
  refine ⟨(4*H^2*A*(m+1)+24*e*H^2)*n^2 -
    f (2*n)/D + 2*(f n/D) - f 0/D, ?_⟩
  dsimp [f, D, raw]
  linear_combination (2*m^2*H^2*n^2*(m+1))*hx

/-- A repeated digit in less than m/12, for a nonintegral curvature. -/
theorem translate8 (m X A e H R z w a : ℤ)
    (hx : X = 4*m*A+24*e) (he : e = 1 ∨ e = -1)
    (hm : m = 8*R*H)
    (hh : 61 ≤ H) (hz : 6*z = 1+H*w) (hr : 144 ≤ R) (hc : ¬ R ∣ 3*H) :
    ∃ l : ℤ, a ≤ l ∧ l < l+2*R ∧ 12*(l+2*R-a) < m ∧
      Z m X l = Z m X (l+2*R) := by
  have hH : 0 < H := by omega
  have hR : 0 < R := by omega
  have hm0 : 60 < m := by
    linarith only [hm, hr, Int.mul_le_mul_of_nonneg_left hh hR.le]
  have hm2 : 0 < m^2 := pow_pos (by omega) _
  let D := 2*m^3
  let C := e*48*m^2*H^2
  have hd : 0 < D := mul_pos (by decide) (pow_pos (by omega) _)
  have hrc : R*C = D*(e*(3*H)) := by dsimp [C,D]; rw [hm]; ring
  have hnot : ¬ D ∣ C := by
    rintro ⟨t,ht⟩
    rw [ht, mul_left_comm] at hrc
    have eq := mul_left_cancel₀ hd.ne' hrc
    rcases he with rfl|rfl
    · exact hc ⟨t, by linarith only [eq]⟩
    · exact hc ⟨-t, by linarith only [eq]⟩
  have hdiv : D ∣ R*C := ⟨_,hrc⟩
  have he' : e^2 = 1 := by rcases he with rfl|rfl <;> decide
  obtain ⟨k,u,hk,hku,hu⟩ := start a A R H z w e he' hH hz
  let f := fun i : ℤ => raw m X (k+H*i)
  let g := fun i : ℤ => raw m X (k+H*i+2*R)
  let b := fun n : ℤ => f (2*n)%D - 2*(f n%D) + f 0%D
  obtain ⟨n,hn,hs,hfar⟩ := escape b R D C hr hd hnot hdiv
    (fun n => curvature8 m X A e k H n hx)
  let v := 96*(m+1)*m*R
  have hv : 0 < v := mul_pos (mul_pos (mul_pos (by decide) (by omega)) (by omega)) hR
  have hsmall : 10*v ≤ D := by
    have h1 : 60*(m+1) ≤ m*H := by
      linarith only [hm0, Int.mul_le_mul_of_nonneg_left hh (show 0 ≤ m by omega)]
    dsimp [v, D]
    linarith only [Int.mul_le_mul_of_nonneg_right h1
      (mul_nonneg (show 0 ≤ m by omega) hR.le), congrArg (fun x : ℤ => x*m^2) hm]
  have hg (i : ℤ) (_ : 0 ≤ i) (_ : i ≤ 2*n) :
      ∃ c : ℤ, g i = f i + e*v + D*((m+1)*c) := by
    have hmod : 3*e*(2*(k+H*i)+2*R-1)+A = H*(u+6*e*i) := by
      linear_combination hu
    exact ⟨_, gap8 m X A e (k+H*i) H R _ hx hm hmod⟩
  obtain ⟨i,hi,hi',hit⟩ :=
    miss_three f g (m+1) D v e n hd he hv hsmall hg (by omega) hfar
  refine ⟨k+H*i,?_,by omega,?_,hit⟩
  · linarith only [hk,mul_nonneg hH.le hi]
  · linarith only [hm,hku, Int.mul_le_mul_of_nonneg_left
        (show 3*i ≤ R by omega) hH.le,
      Int.mul_le_mul_of_nonneg_left hr hH.le,
      Int.mul_le_mul_of_nonneg_right hh hR.le, hH, hR]

theorem shortTranslate8 (m X A e H R z w a : ℤ)
    (hx : X = 4*m*A+24*e) (hs : e = 1 ∨ e = -1)
    (hm : m = 8*R*H)
    (hh : 7 ≤ H) (hz : 6*z = 1+H*w) (hr : 144 ≤ R)
    (hup : H ≤ 60) (hbase : 16000000 < m) :
    ∃ l : ℤ, a ≤ l ∧ l < l+2*R ∧ 12*(l+2*R-a) < m ∧
      Z m X l = Z m X (l+2*R) := by
  have he : e^2 = 1 := by rcases hs with rfl | rfl <;> decide
  have hH : 0 < H := by omega
  have hR : 0 < R := by omega
  have hm' : 56*R ≤ m := by
    linarith only [hm, Int.mul_le_mul_of_nonneg_left hh hR.le]
  have hM : 0 < m := by omega
  have hm2 : 0 < m^2 := pow_pos hM _
  obtain ⟨k,u,hk,hku,hu⟩ := start a A R H z w e he hH hz
  let f := fun i : ℤ => e * raw m X (k+H*i)
  have hc : 0 < 48*m^2*H^2 :=
    mul_pos (mul_pos (by decide) hm2) (pow_pos hH _)
  have hsize : 40*(48*m^2*H^2) ≤ 2*m^3 := by
    have h2 : 960*H^2 ≤ m := by
      linarith only [hbase, mul_le_mul hup hup hH.le (by decide)]
    linarith only [Int.mul_le_mul_of_nonneg_left h2 hm2.le]
  obtain ⟨i,hi,hi',hl,ht⟩ := shortHit f _ _ (f 1 - f 0) hc hsize (step8 m X A e k H hx he)
  have hi₁ : 3*H*i ≤ 2*R := by
    apply Int.le_of_mul_le_mul_right _ (mul_pos hm2 hH)
    linarith only [hi', congrArg (fun x : ℤ => x*m^2) hm]
  let l := k+H*i
  have h0 : 0 ≤ H*i := mul_nonneg (by omega) hi
  have hmod : 3*e*(2*l+2*R-1)+A = H*(u+6*e*i) := by
    unfold l
    linear_combination hu
  have hv : 0 ≤ 96*(m+1)*m*R :=
    mul_nonneg (mul_nonneg (by omega) hM.le) hR.le
  have ht' : f i % (2*m^3) + 96*(m+1)*m*R < 2*m^3 := by
    by_cases h : H ≤ 17
    · have h2 : 12288*H^2 ≤ m := by
        linarith only [hbase, mul_le_mul h h hH.le (by decide)]
      have hs' : 512*(48*m^2*H^2) ≤ 2*m^3 := by
        linarith only [Int.mul_le_mul_of_nonneg_left h2 hm2.le]
      have h1 : 768*(m+1) < 784*m := by omega
      have h3 : 768*(m+1)*R < 14*m^2 := by
        linarith only [Int.mul_lt_mul_of_pos_right h1 hR,
          Int.mul_le_mul_of_nonneg_left hm' hM.le]
      linarith only [ht,hs',pow_pos hM 3,Int.mul_lt_mul_of_pos_right h3 hM]
    · have h1 : 96*(m+1) < 144*m := by omega
      have h3 : 96*(m+1)*R < m^2 := by
        linarith only [congrArg (fun x : ℤ => x*m) hm, Int.mul_lt_mul_of_pos_right h1 hR,
          Int.mul_le_mul_of_nonneg_left (Int.mul_le_mul_of_nonneg_left (show 18 ≤ H by omega) hR.le) hM.le]
      linarith only [ht,hsize,pow_pos hM 3,Int.mul_lt_mul_of_pos_right h3 hM]
  refine ⟨l, by unfold l; omega, by omega, ?_, ?_⟩
  · unfold l
    linarith only [hku, hi₁, hm', hr, hH, hup]
  · unfold Z
    rw [gap8 m X A e l H R _ hx hm hmod]
    exact (shortFloor _ _ _ _ _ e (mul_pos (by decide) (pow_pos hM _)) hs hl ht' hv).symm

#print axioms translate8
#print axioms shortTranslate8
end Lumen.ThreeResiduals
