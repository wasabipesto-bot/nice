-- Contributor: Lumen, model GPT-6
import Nine
import Wall

namespace Lumen.Translates
open Lumen.HeavyNine

set_option maxHeartbeats 1800000

/-- A nonzero quadratic residue divided by D cannot stay within 1/5 of
    an integer at all doublings. The elementary length bound is linear. -/
theorem escape (b : ℤ → ℤ) (R D C : ℤ) (hR : 144 ≤ R) (hd : 0 < D)
    (h0 : ¬ D ∣ C) (hc : D ∣ R*C)
    (h : ∀ n, D ∣ b n-C*n*n) :
    ∃ n : ℤ, 1 ≤ n ∧ 6*n ≤ R ∧ D ≤ 5*|b n| := by
  by_contra! small
  have hnz : b 1 ≠ 0 := by
    intro he
    have hh := h 1
    simp [he] at hh
    exact h0 hh
  have hsize : D ≤ R*|b 1| := by
    have h1 := h 1
    rw [mul_one, mul_one] at h1
    have hx : D ∣ R*b 1 := by
      rw [show R*b 1 = R*(b 1-C)+R*C by ring]
      exact Int.dvd_add (Int.dvd_mul_of_dvd_right h1) hc
    have hb : D ∣ R*|b 1| := by
      rcases le_total 0 (b 1) with hp|hp
      · rwa [abs_of_nonneg hp]
      · rw [abs_of_nonpos hp, mul_neg]
        exact Int.dvd_neg.mpr hx
    exact Int.le_of_dvd (mul_pos (by omega) (abs_pos.mpr hnz)) hb
  have step : ∀ k : ℕ, ∃ n : ℤ, (k:ℤ)+1 ≤ n ∧ 6*n ≤ R ∧ b n = n*n*b 1 := by
    intro k
    induction k with
    | zero => exact ⟨1,by omega,by omega,by ring⟩
    | succ k ih =>
      obtain ⟨n,hn,hs,he⟩ := ih
      have hp : 0 < n := by omega
      have ha := small n hp hs
      have hab : |b n| = n*n*|b 1| := by
        rw [he]
        rcases le_total 0 (b 1) with h₁|h₁
        · rw [abs_of_nonneg h₁, abs_of_nonneg (mul_nonneg (mul_nonneg hp.le hp.le) h₁)]
        · rw [abs_of_nonpos h₁,
            abs_of_nonpos (mul_nonpos_of_nonneg_of_nonpos (mul_nonneg hp.le hp.le) h₁), mul_neg]
      have hn2 : n*n < R := by
        apply Int.lt_of_mul_lt_mul_right _ (abs_pos.mpr hnz).le
        omega
      have hh : 6*(2*n) ≤ R := by
        by_cases hn' : n ≤ 12
        · omega
        · have := Int.mul_le_mul_of_nonneg_right (show 12 ≤ n by omega) hp.le
          omega
      have hb := small (2*n) (by omega) hh
      have hdv : D ∣ b (2*n)-4*b n := by
        rw [show b (2*n)-4*b n = (b (2*n)-C*(2*n)*(2*n))-4*(b n-C*n*n) by ring]
        exact Int.dvd_sub (h _) (Int.dvd_mul_of_dvd_right (h _))
      have hz : b (2*n)-4*b n = 0 := by
        have hv := abs_le.mp (le_refl |b n|)
        have hw := abs_le.mp (le_refl |b (2*n)|)
        exact Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hdv (by omega)
      refine ⟨2*n,by omega,hh,?_⟩
      linear_combination hz + 4*he
  obtain ⟨n,hn,hb,_⟩ := step R.toNat
  omega

/-- The failure windows for either sign force a small second difference. -/
theorem miss_three (f g : ℤ → ℤ) (B D v e n : ℤ)
    (hd : 0 < D) (he : e = 1 ∨ e = -1) (hv : 0 < v) (hs : 10*v ≤ D)
    (h : ∀ i : ℤ, 0 ≤ i → i ≤ 2*n →
      ∃ c : ℤ, g i = f i + e*v + D*(B*c)) (hn : 0 ≤ n)
    (hb : D ≤ 5*|(f (2*n))%D - 2*((f n)%D) + (f 0)%D|) :
    ∃ i : ℤ, 0 ≤ i ∧ i ≤ 2*n ∧ (f i/D)%B = (g i/D)%B := by
  by_contra! bad
  have hm (i : ℤ) (hi : 0 ≤ i) (hl : i ≤ 2*n) :=
    Wall.miss (f i) (g i) B D (e*v) hd (h i hi hl) (bad i hi hl)
  have h₀ := hm 0 (by omega) (by omega)
  have h₁ := hm n hn (by omega)
  have h₂ := hm (2*n) (by omega) (by omega)
  have hp : |(f (2*n))%D - 2*((f n)%D) + (f 0)%D| < 2*v := by
    rcases he with rfl|rfl
    · simp only [one_mul] at h₀ h₁ h₂
      have a := Int.emod_lt_of_pos (f 0) hd
      have b := Int.emod_lt_of_pos (f n) hd
      have c := Int.emod_lt_of_pos (f (2*n)) hd
      exact abs_lt.mpr ⟨by omega,by omega⟩
    · simp only [neg_one_mul] at h₀ h₁ h₂
      have a := Int.emod_nonneg (f 0) hd.ne'
      have b := Int.emod_nonneg (f n) hd.ne'
      have c := Int.emod_nonneg (f (2*n)) hd.ne'
      exact abs_lt.mpr ⟨by omega,by omega⟩
  omega

theorem curvature (m X A e k H n : ℤ) (hx : 2*X = 9*m*A+54*e) :
    let f := fun i : ℤ => raw m X (k+2*H*i)
    let D := 2*m^3
    D ∣ f (2*n)%D - 2*(f n%D) + f 0%D - (e*216*m^2*H^2)*n*n := by
  intro f D
  have hz (i : ℤ) : f i%D = f i - D*(f i/D) := by
    linarith only [Int.ediv_mul_add_emod (f i) D]
  rw [hz,hz,hz]
  refine ⟨(18*H^2*A*(m+1)+108*e*H^2)*n^2 -
    f (2*n)/D + 2*(f n/D) - f 0/D, ?_⟩
  dsimp [f, D, raw]
  linear_combination (4*m^2*H^2*n^2*(m+1))*hx

/-- A repeated digit in less than m/12, for a nonintegral curvature. -/
theorem translate (m X A e H R B z w a : ℤ)
    (hx : 2*X = 9*m*A+54*e) (he : e = 1 ∨ e = -1)
    (hm : m = 9*R*H) (hb : R*A = 2*B)
    (hh : 61 ≤ H) (hz : 6*z = 1+H*w) (hr : 144 ≤ R) (hc : ¬ R ∣ 12*H) :
    ∃ l : ℤ, a ≤ l ∧ l < l+2*R ∧ 12*(l+2*R-a) < m ∧
      Z m X l = Z m X (l+2*R) := by
  have hH : 0 < H := by omega
  have hR : 0 < R := by omega
  have hm0 : 60 < m := by
    linarith only [hm, hr, Int.mul_le_mul_of_nonneg_left hh hR.le]
  have hm2 : 0 < m^2 := pow_pos (by omega) _
  let D := 2*m^3
  let C := e*216*m^2*H^2
  have hd : 0 < D := mul_pos (by decide) (pow_pos (by omega) _)
  have hrc : R*C = D*(e*(12*H)) := by dsimp [C,D]; rw [hm]; ring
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
  let f := fun i : ℤ => raw m X (k+2*H*i)
  let g := fun i : ℤ => raw m X (k+2*H*i+2*R)
  let b := fun n : ℤ => f (2*n)%D - 2*(f n%D) + f 0%D
  obtain ⟨n,hn,hs,hfar⟩ := escape b R D C hr hd hnot hdiv
    (fun n => curvature m X A e k H n hx)
  let v := 108*(m+1)*m*R
  have hv : 0 < v := mul_pos (mul_pos (mul_pos (by decide) (by omega)) (by omega)) hR
  have hsmall : 10*v ≤ D := by
    have h1 : 60*(m+1) ≤ m*H := by
      linarith only [hm0, Int.mul_le_mul_of_nonneg_left hh (show 0 ≤ m by omega)]
    dsimp [v, D]
    linarith only [Int.mul_le_mul_of_nonneg_right h1
      (mul_nonneg (show 0 ≤ m by omega) hR.le), congrArg (fun x : ℤ => x*m^2) hm]
  have hg (i : ℤ) (_ : 0 ≤ i) (_ : i ≤ 2*n) :
      ∃ c : ℤ, g i = f i + e*v + D*((m+1)*c) := by
    have hmod : 3*e*(2*(k+2*H*i)+2*R-1)+A = H*(u+12*e*i) := by
      linear_combination hu
    exact ⟨_, gap m X A e (k+2*H*i) H R B _ hx hm hb hmod⟩
  obtain ⟨i,hi,hi',hit⟩ :=
    miss_three f g (m+1) D v e n hd he hv hsmall hg (by omega) hfar
  refine ⟨k+2*H*i,?_,by omega,?_,hit⟩
  · linarith only [hk,mul_nonneg hH.le hi]
  · linarith only [hm,hku, Int.mul_le_mul_of_nonneg_left
        (show 3*i ≤ R by omega) hH.le,
      Int.mul_le_mul_of_nonneg_left hr hH.le,
      Int.mul_le_mul_of_nonneg_right hh hR.le, hH, hR]

#print axioms escape
#print axioms translate

-- Adaptations of the sweep and floor proof in heavy-nine/Nine.lean.
theorem shortHit (f : ℤ → ℤ) (D C w : ℤ)
    (hc : 0 < C) (hs : 40*C ≤ D)
    (step : ∀ i : ℤ, f (i+1) - f i ≡ w + i*C [ZMOD D]) :
    ∃ i : ℤ, 0 ≤ i ∧ i*C ≤ 2*D ∧ 0 < f i % D ∧ 16*(f i % D) ≤ D+256*C := by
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
      have hmul := Int.mul_le_mul_of_nonneg_right (show (j : ℤ) ≤ 15 by omega) hc.le
      have hpos := Int.mul_nonneg (show 0 ≤ (j : ℤ) by omega) hc.le
      have hv : D ≤ 16*v ∧ 16*v ≤ D+256*C := by dsimp [v]; omega
      have hvD : v < D := by omega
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
      have hbad : D+256*C < 16*(r (i+1)+1) := by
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

theorem shortFloor (a b D v c e : ℤ) (hd : 0 < D) (he : e = 1 ∨ e = -1)
    (hl : 0 < (e*a)%D) (hh : (e*a)%D + v < D)
    (hn : 0 ≤ v) :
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

theorem shortTranslate (m X A e H R B z w a : ℤ)
    (hx : 2*X = 9*m*A+54*e) (hs : e = 1 ∨ e = -1)
    (hm : m = 9*R*H) (hb : R*A = 2*B)
    (hh : 7 ≤ H) (hz : 6*z = 1+H*w) (hr : 144 ≤ R)
    (hup : H ≤ 60) (hbase : 16000000 < m) :
    ∃ l : ℤ, a ≤ l ∧ l < l+2*R ∧ 12*(l+2*R-a) < m ∧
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
  have hsize : 40*(216*m^2*H^2) ≤ 2*m^3 := by
    have h2 : 4320*H^2 ≤ m := by
      linarith only [hbase, mul_le_mul hup hup hH.le (by decide)]
    linarith only [Int.mul_le_mul_of_nonneg_left h2 hm2.le]
  obtain ⟨i,hi,hi',hl,ht⟩ := shortHit f _ _ (f 1 - f 0) hc hsize (step_phase m X A e k H hx he)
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
  have ht' : f i % (2*m^3) + 108*(m+1)*m*R < 2*m^3 := by
    by_cases h : H ≤ 17
    · have h2 : 55296*H^2 ≤ m := by
        linarith only [hbase, mul_le_mul h h hH.le (by decide)]
      have hs' : 512*(216*m^2*H^2) ≤ 2*m^3 := by
        linarith only [Int.mul_le_mul_of_nonneg_left h2 hm2.le]
      have h1 : 864*(m+1) < 882*m := by omega
      have h3 : 864*(m+1)*R < 14*m^2 := by
        linarith only [Int.mul_lt_mul_of_pos_right h1 hR,
          Int.mul_le_mul_of_nonneg_left hm' hM.le]
      linarith only [ht,hs',pow_pos hM 3,Int.mul_lt_mul_of_pos_right h3 hM]
    · have h1 : 108*(m+1) < 162*m := by omega
      have h3 : 108*(m+1)*R < m^2 := by
        linarith only [congrArg (fun x : ℤ => x*m) hm, Int.mul_lt_mul_of_pos_right h1 hR,
          Int.mul_le_mul_of_nonneg_left (Int.mul_le_mul_of_nonneg_left (show 18 ≤ H by omega) hR.le) hM.le]
      linarith only [ht,hsize,pow_pos hM 3,Int.mul_lt_mul_of_pos_right h3 hM]
  refine ⟨l, by unfold l; omega, by omega, ?_, ?_⟩
  · unfold l
    linarith only [hku, hi₁, hm', hr, hH, hup]
  · unfold Z
    rw [gap m X A e l H R B _ hx hm hb hmod]
    exact (shortFloor _ _ _ _ _ e (mul_pos (by decide) (pow_pos hM _)) hs hl ht' hv).symm

/-- The entire small-H branch. Bézout certificates express the two
    coprimalities. The bounds force R ≥ 144. -/
theorem small_cofactor (m X y A e H R z w u v a : ℤ) (hc : classes m X A e)
    (hs : e = 1 ∨ e = -1) (hx : X = 27*y^3) (hm : m = 9*R*H)
    (hh : 7 ≤ H) (hz : 6*z = 1+H*w) (hcop : H*u = 1+R*v)
    (hr : 2 ∣ R ∨ 3 ∣ R) (hp : 2 ∣ R → ¬2 ∣ X)
    (hup : H ≤ 1333) (hbase : 16000000 < m) :
    ∃ l : ℤ, a ≤ l ∧ l < l+2*R ∧ 12*(l+2*R-a) < m ∧
      Z m X l = Z m X (l+2*R) := by
  obtain ⟨A',B,ha,hb⟩ := reduce m X y A e H R z w hc hs hx hm hz hr hp
  have hR : 144 ≤ R := by
    by_contra! h
    linarith only [hm, hbase, hup, Int.mul_le_mul_of_nonneg_right h (by omega : 0 ≤ H)]
  by_cases h : H ≤ 60
  · exact shortTranslate _ _ _ _ _ _ _ _ _ _ ha hs hm hb hh hz hR h hbase
  have hn : ¬R ∣ 12*H := by
    rintro ⟨t,ht⟩
    have hd : R ∣ 12 := by
      refine ⟨t*u-12*v,?_⟩
      linear_combination -12*hcop + u*ht
    have := Int.le_of_dvd (by decide) hd
    omega
  exact translate _ _ _ _ _ _ _ _ _ _ ha hs hm hb (by omega) hz hR hn

#print axioms small_cofactor

end Lumen.Translates
