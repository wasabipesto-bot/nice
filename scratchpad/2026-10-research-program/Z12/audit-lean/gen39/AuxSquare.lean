import AuxEntropy

/- DigitS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
theorem square_word {b g v n : ℕ} (H : GuardBounds b g v) (hn : n ∈ Jset b g v) :
    squareBlock b n g v = lowDigits b (middle b g v n) (2*(g-v)) := by
  have hb := H.base
  have hg := H.gap
  obtain ⟨_,hs,_⟩ := lengths (by omega) (mem_filter.mp hn).1
  unfold squareBlock middle
  rw [low_reduce (by omega),all_digits (by omega),low_drop _ _ (by omega),
    low_take _ _ (by omega)]

theorem row_exact {b g v n : ℕ} (H : GuardBounds b g v) (hn : n ∈ Jset b g v) :
    row b (2*(g-v)) (freeDigits b g v n) (middle b g v n) =
      if n ∈ X₁set b g then 1 else 0 := by
  have hb := H.base
  obtain ⟨ha,hd⟩ := mem_filter.mp hn
  have hw : (squareBlock b n g v).toFinset ⊆ range b := by
    intro x hx
    exact mem_range.mpr (Nat.digits_lt_base (by omega : 2 ≤ b)
      (List.mem_of_mem_drop (List.mem_of_mem_take (List.mem_toFinset.mp hx))))
  unfold row freeDigits
  rw [← square_word H hn,test_unused hd hw]
  simp [X₁set,ha,(square_perm (b:=b) (n:=n) v H.gap).nodup_iff, apply_ite]

def defect (b g v Q n : ℕ) : ℂ :=
  clipped b g v Q n (middle b g v n) -
    project b Q (b^(2*(g-v))) (clipped b g v Q n) (middle b g v n)

theorem defect_sum {b g v : ℕ} (H : GuardBounds b g v) (Q : ℕ) :
    (∑ n ∈ Jset b g v, projected (squareP b g v) (lam b g v Q n) (remTerm b g v Q n))
    + (∑ n ∈ Jset b g v, defect b g v Q n).re ≤ ((X₁set b g).card:ℝ) := by
  rw [Complex.re_sum,← sum_add_distrib]
  have he : (Jset b g v).filter (fun n => n ∈ X₁set b g) = X₁set b g := by
    ext n
    simp only [mem_filter]
    exact and_iff_right_of_imp (fun h => (counts_nested (v:=v) H.base H.gap).2 h)
  apply le_trans (b:=∑ n ∈ Jset b g v, if n ∈ X₁set b g then (1:ℝ) else 0)
  · apply sum_le_sum
    intro n hn
    rw [defect,Complex.sub_re,projected_eq H hn,add_sub_cancel]
    unfold clipped
    split
    · rw [row_exact H hn];split <;> simp
    · split <;> simp
  · rw [← sum_filter,he];simp

end Cost
end
end AuxNiceness.C3

/- SeparateS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
def theta (b R : ℕ) := insert ((0,1) : Pair) (phases b R)

theorem theta_mem {b R : ℕ} (hr : 0 < R) {x : Pair} :
    x ∈ theta b R ↔ x.1 < x.2 ∧ x.2 ≤ R ∧ x.2.Coprime b ∧ x.2.Coprime x.1 := by
  rw [theta,mem_insert,mem_phases]
  constructor
  · rintro (rfl|h)
    · simp;omega
    exact h.2
  · intro h
    by_cases ha : x.1 = 0
    · have he := h.2.2.2
      rw [ha,Nat.coprime_zero_right] at he
      exact Or.inl (Prod.ext ha he)
    exact Or.inr ⟨Nat.pos_of_ne_zero ha,h⟩

theorem theta_size (b R : ℕ) : (theta b R).card ≤ 1+(R+1)^2 := by
  apply (card_insert_le _ _).trans
  have h := card_le_card (show phases b R ⊆ range (R+1) ×ˢ range (R+1) from filter_subset _ _)
  rw [card_product,card_range,← sq] at h
  omega

theorem project_sum (b R U : ℕ) (F : ℕ → ℂ) (m : ℕ) :
    project b R U F m = ∑ x ∈ theta b R, component U (character x) F m := by
  have he : (0,1) ∉ phases b R := by simp [mem_phases,valid]
  have hz : character (0,1) = fun _ => 1 := by funext y;simp [character,point]
  rw [theta,sum_insert he,hz,project]

theorem root_gap {i j M : ℕ} (hi : i < M) (hj : j < M) (hne : i ≠ j) :
    1 ≤ (M:ℝ)*‖rootZ M^i-rootZ M^j‖ := by
  wlog h : j ≤ i generalizing i j
  · rw [norm_sub_rev]
    exact this hj hi hne.symm (by omega)
  have he := chord (by omega : 0 < M) (by omega : i-j < M)
  have hd : (1:ℝ) ≤ (min (i-j) (M-(i-j)):ℕ) := by exact_mod_cast (show 1 ≤ min (i-j) (M-(i-j)) by omega)
  rw [Complex.normSq_eq_norm_sq,← mul_pow] at he
  have hu : ‖rootZ M^i-rootZ M^j‖ = ‖rootZ M^(i-j)-1‖ := by
    rw [← mul_one ‖rootZ M^(i-j)-1‖,← point_unit M j,← norm_mul,point,sub_mul,
      ← pow_add,Nat.sub_add_cancel h,one_mul]
  rw [hu]
  exact hd.trans (le_of_sq_le_sq he (by positivity))

def tone (x : Pair) := rootZ x.2 ^ x.1

theorem separated {b R : ℕ} (hr : 0 < R) {x y : Pair}
    (hx : x ∈ theta b R) (hy : y ∈ theta b R) (hn : x ≠ y) :
    1 ≤ (R:ℝ)^2 * ‖tone x-tone y‖ := by
  obtain ⟨hp,hq,_,hc⟩ := (theta_mem hr).mp hx
  obtain ⟨ha,hd,_,hf⟩ := (theta_mem hr).mp hy
  have h : y.2*x.1 ≠ x.2*y.1 := by
    intro he
    have h₁ : x.2 ∣ y.2 := hc.dvd_of_dvd_mul_right (he.symm ▸ dvd_mul_right x.2 y.1)
    have h₂ : y.2 ∣ x.2 := hf.dvd_of_dvd_mul_right (he ▸ dvd_mul_right y.2 x.1)
    have eq := Nat.dvd_antisymm h₁ h₂
    rw [eq] at he
    exact hn (Prod.ext (Nat.eq_of_mul_eq_mul_left (by omega) he) eq)
  have H := root_gap (M:=x.2*y.2) (by rw [mul_comm x.2];gcongr; omega) (by gcongr; omega) h
  rw [pow_mul,pow_mul,root_scale (by omega),mul_comm x.2 y.2,root_scale (by omega)] at H
  apply H.trans
  apply mul_le_mul_of_nonneg_right _ (norm_nonneg _)
  rw [sq]
  exact_mod_cast Nat.mul_le_mul hd hq

end Cost
end
end AuxNiceness.C3

/- GeomS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
local notation "cc" => starRingEnd ℂ

theorem char_pow (x : Pair) (m : ℕ) : character x m = tone x ^ m := by
  rw [tone,← pow_mul];rfl

theorem char_norm (x : Pair) (m : ℕ) : ‖character x m‖ = 1 := point_unit _ _

theorem char_cancel (x : Pair) (m : ℕ) : character x m * cc (character x m) = 1 := by
  unfold character point
  rw [map_pow,← mul_pow,root_unit,one_pow]

theorem near_powers {z w : ℂ} (hz : ‖z‖ = 1) (hw : ‖w‖ = 1) (m : ℕ) :
    ‖z^m-w^m‖ ≤ m*‖z-w‖ := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [pow_succ,pow_succ,show z^m*z-w^m*w=(z^m-w^m)*z+w^m*(z-w) by ring]
    apply (norm_add_le _ _).trans
    rw [norm_mul,norm_mul,norm_pow,hz,hw,one_pow,mul_one,one_mul,Nat.cast_succ,add_mul,one_mul]
    exact add_le_add_left ih _

theorem small_geom {z w : ℂ} (hz : ‖z‖ = 1) (hw : ‖w‖ = 1)
    (hc : w*cc w=1) {R : ℕ} (hd : 1 ≤ 2*(R:ℝ)^2*‖z-w‖) (U : ℕ) :
    ‖∑ y ∈ range U, z^y*cc (w^y)‖ ≤ 4*(R:ℝ)^2 := by
  let r := z*cc w
  have hr : ‖r‖ = 1 := by rw [show r=z*cc w from rfl,norm_mul,Complex.norm_conj,hz,hw,mul_one]
  have he : ‖z-w‖ = ‖r-1‖ := by
    calc
      _ = ‖(z-w)*cc w‖ := by rw [norm_mul,Complex.norm_conj,hw,mul_one]
      _ = _ := by rw [sub_mul,hc]
  have ht : ‖∑ i ∈ range U, r^i‖ * ‖z-w‖ ≤ 2 := by
    rw [he,← norm_mul,geom_sum_mul]
    apply (norm_sub_le _ _).trans
    rw [norm_pow,hr,one_pow,norm_one];norm_num
  simp only [map_pow,← mul_pow]
  change ‖∑ i ∈ range U, r^i‖ ≤ _
  apply le_trans (b:=‖∑ i ∈ range U, r^i‖ * (2*(R:ℝ)^2*‖z-w‖))
  · exact le_mul_of_one_le_right (norm_nonneg _) hd
  calc
    _ = 2*(R:ℝ)^2*(‖∑ i ∈ range U, r^i‖*‖z-w‖) := by ring
    _ ≤ 2*(R:ℝ)^2*2 := by gcongr
    _ = _ := by ring

theorem far_component {z : ℂ} (hz : ‖z‖ = 1) {b R : ℕ} (hr : 0 < R)
    {x y : Pair} (hx : x ∈ theta b R) (hy : y ∈ theta b R) (hn : x ≠ y)
    (hd : 2*(R:ℝ)^2*‖z-tone x‖ ≤ 1) (U m : ℕ) :
    ‖component U (character y) (fun i => z^i) m‖ ≤ 4*(R:ℝ)^2/U := by
  have h := separated hr hx hy hn
  have ha := norm_sub_le_norm_sub_add_norm_sub (tone x) z (tone y)
  rw [norm_sub_rev (tone x) z] at ha
  have he : 1 ≤ 2*(R:ℝ)^2*‖z-tone y‖ := by
    linarith only [hd,h,mul_le_mul_of_nonneg_left ha (sq_nonneg (R:ℝ))]
  rw [component,norm_div,norm_mul,char_norm,one_mul,Complex.norm_natCast]
  simp only [char_pow]
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact small_geom hz (point_unit _ _) (by unfold point;rw [map_pow,← mul_pow,root_unit,one_pow]) he U

end Cost
end
end AuxNiceness.C3

/- NearS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
local notation "cc" => starRingEnd ℂ

theorem near_component {U m : ℕ} (hm : m < U) {z : ℂ} (hz : ‖z‖=1) (x : Pair) :
    ‖component U (character x) (fun i => z^i) m - z^m‖ ≤ 2*U*‖z-tone x‖ := by
  have hu : 0 < U := by omega
  have hh (i : ℕ) (hi : i < U) : ‖z^i-character x i‖ ≤ U*‖z-tone x‖ := by
    rw [char_pow]
    exact (near_powers hz (point_unit _ _) i).trans
      (mul_le_mul_of_nonneg_right (by exact_mod_cast hi.le) (norm_nonneg _))
  have he : component U (character x) (fun i => z^i) m - character x m =
      character x m * (∑ i ∈ range U, (z^i-character x i)*cc (character x i)) / U := by
    simp only [component,sub_mul,char_cancel,sum_sub_distrib,sum_const,card_range,nsmul_eq_mul,mul_one]
    have hn : (U:ℂ) ≠ 0 := by exact_mod_cast hu.ne'
    field_simp [hn]
  apply (norm_sub_le_norm_sub_add_norm_sub _ (character x m) _).trans
  rw [he,norm_div,norm_mul,char_norm,one_mul,Complex.norm_natCast,
    norm_sub_rev (character x m),show 2*(U:ℝ)*‖z-tone x‖=U*‖z-tone x‖+U*‖z-tone x‖ by ring]
  apply add_le_add _ (hh m hm)
  apply (div_le_iff₀ (by positivity)).mpr
  apply (norm_sum_le _ _).trans
  apply le_trans (b:=∑ _i ∈ range U, U*‖z-tone x‖)
  · apply sum_le_sum;intro i hi
    rw [norm_mul,Complex.norm_conj,char_norm,mul_one]
    exact hh i (mem_range.mp hi)
  · rw [sum_const,card_range,nsmul_eq_mul,mul_comm]

def leakage (R U : ℕ) := (1+((R:ℝ)+1)^2)*(4*(R:ℝ)^2/U)

theorem major_project {b R U m : ℕ} (hr : 0 < R) (hm : m < U)
    {z : ℂ} (hz : ‖z‖ = 1) {x : Pair} (hx : x ∈ theta b R)
    (hd : 2*(R:ℝ)^2*‖z-tone x‖ ≤ 1) :
    ‖project b R U (fun i => z^i) m - z^m‖ ≤ 2*U*‖z-tone x‖ + leakage R U := by
  rw [project_sum,← add_sum_erase _ _ hx,add_sub_right_comm]
  apply (norm_add_le _ _).trans
  apply add_le_add (near_component hm hz x)
  apply (norm_sum_le _ _).trans
  apply le_trans (b:=∑ _y ∈ (theta b R).erase x, 4*(R:ℝ)^2/U)
  · apply sum_le_sum;intro y hy
    obtain ⟨hne,hy'⟩ := mem_erase.mp hy
    exact far_component hz hr hx hy' hne.symm hd U m
  rw [sum_const,nsmul_eq_mul,leakage]
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  exact_mod_cast (card_le_card (erase_subset x (theta b R))).trans (theta_size b R)

end Cost
end
end AuxNiceness.C3

/- CancelS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
theorem cancel_two {b T q R s k : ℕ} (hb : b=2^s) (ht : T=2^k)
    (h : R < T) (hq : 0 < q) (hr : q ≤ R) (a : ℕ) :
    ∃ x ∈ theta b R, tone x = rootZ q^(T*a) := by
  let d := (T*a).gcd q
  let p := T*a/d
  let r := q/d
  have hd : 0 < d := Nat.gcd_pos_of_pos_right _ hq
  have he : d ∣ q := Nat.gcd_dvd_right _ _
  have hdq := Nat.le_of_dvd hq he
  have hp : d*p=T*a := Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
  have hq' : d*r=q := Nat.mul_div_cancel' he
  have hc : p.Coprime r := Nat.coprime_div_gcd_div_gcd hd
  have h₀ : 0 < r := Nat.div_pos hdq hd
  have h₂ : 2 ∣ p := by
    by_contra hn
    have c : T.Coprime p := ht.symm ▸ (Nat.prime_two.coprime_iff_not_dvd.mpr hn).pow_left k
    have hu : T ∣ d*p := by rw [hp];exact dvd_mul_right _ _
    have := Nat.le_of_dvd hd (c.dvd_of_dvd_mul_right hu)
    omega
  have h₃ : r.Coprime b := by
    rw [hb];exact (Nat.Coprime.coprime_dvd_left h₂ hc).symm.pow_right s
  have h₄ : r.Coprime (p%r) := by
    rw [Nat.coprime_iff_gcd_eq_one,Nat.gcd_comm,← Nat.gcd_rec]
    exact hc.symm
  refine ⟨(p%r,r),(theta_mem (hq.trans_le hr)).mpr
    ⟨Nat.mod_lt _ h₀,(Nat.div_le_self _ _).trans hr,h₃,h₄⟩,?_⟩
  change rootZ r ^ (p%r) = _
  rw [root_period h₀,← hp,pow_mul,← hq',mul_comm d r,root_scale hd]

theorem root_turn (q p : ℕ) : rootZ q ^ p = turnZ ((p:ℝ)/q) := by
  rw [rootZ,← Complex.exp_nat_mul,turnZ]
  congr 1
  push_cast
  ring

def major (K R h : ℕ) : Prop :=
  ∃ q : ℕ, 0 < q ∧ q ≤ R ∧ ∃ a : ℕ, |(h:ℝ)/K-(a:ℝ)/q| ≤ (R:ℝ)/K

theorem nearby {b T R U K s k h : ℕ} (hb : b=2^s) (ht : T=2^k)
    (hR : R < T) (hu : 0 < U) (hk : K=T*T*U) (hh : major K R h) :
    ∃ x ∈ theta b R, ‖rootZ K^(T*h)-tone x‖ ≤ 16*R/((T:ℝ)*U) := by
  obtain ⟨q,hq,hr,a,ha⟩ := hh
  obtain ⟨x,hx,he⟩ := cancel_two hb ht hR hq hr a
  refine ⟨x,hx,?_⟩
  rw [he,root_turn,root_turn,Nat.cast_mul,Nat.cast_mul,mul_div_assoc,mul_div_assoc]
  apply (turn_lip _ _).trans
  rw [← mul_sub,abs_mul,abs_of_nonneg (Nat.cast_nonneg _)]
  apply (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left ha (Nat.cast_nonneg T))
    (by norm_num : (0:ℝ) ≤ 16)).trans
  have ht' : 0 < T := by omega
  rw [hk]
  push_cast
  field_simp
  exact le_rfl

end Cost
end
end AuxNiceness.C3

/- CoeffS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
local notation "cc" => starRingEnd ℂ

def spill (T R U : ℕ) := 32*(R:ℝ)/T + leakage R U

theorem major_error {b T R U K s k h : ℕ} (hb : b=2^s) (ht : T=2^k)
    (hR : R < T) (hu : 0 < U) (hk : K=T*T*U) (hh : major K R h)
    (hs : 32*R^3 ≤ T*U) {m : ℕ} (hm : m < U) :
    ‖project b R U (fun i => (rootZ K^(T*h))^i) m - (rootZ K^(T*h))^m‖ ≤
      spill T R U := by
  obtain ⟨x,hx,hc⟩ := nearby hb ht hR hu hk hh
  have hr : 0 < R := by obtain ⟨_,ha,hq,_⟩ := hh;omega
  have ht' : 0 < T := by omega
  have hd : 2*(R:ℝ)^2*‖rootZ K^(T*h)-tone x‖ ≤ 1 := by
    apply (mul_le_mul_of_nonneg_left hc (by positivity : 0 ≤ 2*(R:ℝ)^2)).trans
    rw [← mul_div_assoc,div_le_iff₀ (by positivity),one_mul]
    have he : 32*(R:ℝ)^3 ≤ T*U := by exact_mod_cast hs
    linarith only [he]
  apply (major_project hr hm (point_unit _ _) hx hd).trans
  unfold spill
  refine add_le_add ?_ le_rfl
  apply (mul_le_mul_of_nonneg_left hc (by positivity : 0 ≤ 2*(U:ℝ))).trans
  field_simp
  norm_num

theorem transfer_error {b R U : ℕ} {F w : ℕ → ℂ} {E : ℝ}
    (hf : ∀ m < U, ‖F m‖ ≤ 1) (he : ∀ m < U, ‖project b R U w m-w m‖ ≤ E) :
    ‖∑ m ∈ range U, (F m-project b R U F m)*cc (w m)‖ ≤ U*E := by
  simp only [sub_mul,sum_sub_distrib]
  rw [project_adjoint,← sum_sub_distrib]
  apply (norm_sum_le _ _).trans
  apply le_trans (b:=∑ _m ∈ range U, E)
  · apply sum_le_sum;intro m hm
    rw [← mul_sub,← map_sub,norm_mul,Complex.norm_conj,norm_sub_rev]
    exact (mul_le_of_le_one_left (norm_nonneg _) (hf m (mem_range.mp hm))).trans
      (he m (mem_range.mp hm))
  rw [sum_const,card_range,nsmul_eq_mul]

def gridCoeff (T U K h : ℕ) (f : ℕ → ℕ → ℕ → ℂ) :=
  (∑ i ∈ range T, ∑ j ∈ range T, ∑ m ∈ range U,
    f i j m * cc (rootZ K^(h*(i+T*m+T*U*j)))) / K

def residual (b R U : ℕ) (F : ℕ → ℕ → ℕ → ℂ) (i j m : ℕ) :=
  F i j m - project b R U (F i j) m

theorem major_coeff {b T R U K s k h : ℕ} (hb : b=2^s) (ht : T=2^k)
    (hR : R < T) (hu : 0 < U) (hk : K=T*T*U) (hh : major K R h)
    (hs : 32*R^3 ≤ T*U) {F : ℕ → ℕ → ℕ → ℂ}
    (hf : ∀ i < T, ∀ j < T, ∀ m < U, ‖F i j m‖ ≤ 1) :
    ‖gridCoeff T U K h (residual b R U F)‖ ≤ spill T R U := by
  have ht' : 0 < T := by omega
  have hp : 0 < K := by rw [hk];positivity
  rw [gridCoeff,norm_div,Complex.norm_natCast,div_le_iff₀ (by positivity)]
  apply (norm_sum_le _ _).trans
  apply le_trans (b:=∑ _i ∈ range T, ∑ _j ∈ range T, U*spill T R U)
  · apply sum_le_sum;intro i hi
    apply (norm_sum_le _ _).trans
    apply sum_le_sum;intro j hj
    have hw (m : ℕ) : rootZ K^(h*(i+T*m+T*U*j)) =
        (rootZ K^(T*h))^m * rootZ K^(h*(i+T*U*j)) := by
      rw [← pow_mul,← pow_add];congr 1;ring
    simp only [hw,map_mul,← mul_assoc,← sum_mul]
    rw [norm_mul,Complex.norm_conj,show ‖rootZ K^(h*(i+T*U*j))‖ = 1 from point_unit _ _,mul_one]
    exact transfer_error (hf i (mem_range.mp hi) j (mem_range.mp hj))
      (fun _ hm => major_error hb ht hR hu hk hh hs hm)
  simp only [sum_const,card_range,nsmul_eq_mul,hk,Nat.cast_mul]
  exact le_of_eq (by ring)

end Cost
end
end AuxNiceness.C3

/- CountS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical

def majors (K R : ℕ) := (range K).filter (major K R)

theorem major_count {K R : ℕ} (hr : 0 < R) (hk : R ≤ K) :
    ((majors K R).card:ℝ) ≤ ((R:ℝ)+1)*(2*R+1)*(1+2*R) := by
  have hp : 0 < K := by omega
  have hk' : (0:ℝ) < K := by positivity
  let I := range (R+1) ×ˢ range (2*R+1)
  let S := fun x : Pair => (range K).filter fun (h : ℕ) =>
    |(h:ℝ)/K-(x.2:ℝ)/x.1| ≤ (R:ℝ)/K
  have hs : majors K R ⊆ I.biUnion S := by
    intro h hh
    obtain ⟨hi,q,hq,hq',a,ha⟩ := mem_filter.mp hh
    have ht : (h:ℝ)/K ≤ 1 := (div_le_one hk').mpr (by exact_mod_cast (mem_range.mp hi).le)
    have hu : (R:ℝ)/K ≤ 1 := (div_le_one hk').mpr (by exact_mod_cast hk)
    have hv : (a:ℝ)/q ≤ 2 := by linarith only [ht,hu,(abs_le.mp ha).1]
    have hw : a ≤ 2*q := by exact_mod_cast (div_le_iff₀ (by positivity)).mp hv
    exact mem_biUnion.mpr ⟨(q,a),mem_product.mpr
      ⟨mem_range.mpr (by dsimp;omega),mem_range.mpr (by dsimp;omega)⟩,mem_filter.mpr ⟨hi,ha⟩⟩
  apply le_trans (Nat.cast_le.mpr ((card_le_card hs).trans card_biUnion_le))
  rw [Nat.cast_sum]
  apply le_trans (b:=∑ _x ∈ I, (1+2*(R:ℝ)))
  · apply sum_le_sum;intro x _
    rw [← div_one (2*(R:ℝ))]
    apply spaced_count _ (fun (i : ℕ) => (i:ℝ)) (by norm_num) (by positivity)
    · intros;simp
    intro i hi j hj _
    have hh := (abs_le.mp (mem_filter.mp hi).2).1
    have he := (abs_le.mp (mem_filter.mp hj).2).2
    have h : ((j:ℝ)-i)/K ≤ 2*R/K := by
      rw [sub_div,mul_div_assoc];linarith only [hh,he]
    exact (div_le_div_iff_of_pos_right hk').mp h
  simp only [sum_const,nsmul_eq_mul,I,card_product,card_range]
  push_cast
  exact le_rfl

theorem major_sum {b T R U K s k : ℕ} (hb : b=2^s) (ht : T=2^k)
    (hr : 0 < R) (hR : R < T) (hu : 0 < U) (hk : K=T*T*U)
    (hs : 32*R^3 ≤ T*U) {F : ℕ → ℕ → ℕ → ℂ}
    (hf : ∀ i < T, ∀ j < T, ∀ m < U, ‖F i j m‖ ≤ 1) :
    ∑ h ∈ majors K R, ‖gridCoeff T U K h (residual b R U F)‖ ≤
      ((R:ℝ)+1)*(2*R+1)*(1+2*R)*spill T R U := by
  have h₁ : R ≤ K := hR.le.trans (hk.symm ▸
    ((Nat.le_mul_of_pos_right T (by omega : 0 < T)).trans (Nat.le_mul_of_pos_right _ hu)))
  apply le_trans (b:=∑ _h ∈ majors K R, spill T R U)
  · exact sum_le_sum fun _ hh => major_coeff hb ht hR hu hk (mem_filter.mp hh).2 hs hf
  rw [sum_const,nsmul_eq_mul]
  exact mul_le_mul_of_nonneg_right (major_count hr h₁) (by unfold spill leakage;positivity)

end Cost
end
end AuxNiceness.C3

/- CauchyS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
local notation "cc" => starRingEnd ℂ

theorem remove_weight {ι : Type} (S : Finset ι) (a f : ι → ℂ)
    (ha : ∀ i ∈ S, ‖a i‖ ≤ 1) :
    ‖∑ i ∈ S, a i*f i‖^2 ≤ (S.card:ℝ)*∑ i ∈ S, ‖f i‖^2 := by
  have h : ‖∑ i ∈ S, a i*f i‖ ≤ ∑ i ∈ S, ‖f i‖ := by
    apply (norm_sum_le _ _).trans
    apply sum_le_sum;intro i hi
    rw [norm_mul]
    exact mul_le_of_le_one_left (norm_nonneg _) (ha i hi)
  apply (pow_le_pow_left₀ (norm_nonneg _) h 2).trans
  simpa using sum_mul_sq_le_sq_mul_sq S (fun _ => (1:ℝ)) (fun i => ‖f i‖)

def corr (Y : ℕ) (f : ℕ → ℕ → ℕ → ℂ) (w z u : ℕ) :=
  ∑ y ∈ range Y, f w y z * cc (f w y u)

theorem expand_corr (B Y w : ℕ) (Z : ℕ → ℕ → ℂ) (f : ℕ → ℕ → ℕ → ℂ) :
    ((∑ y ∈ range Y, ‖∑ z ∈ range B, Z w z * f w y z‖^2 : ℝ):ℂ) =
    ∑ z ∈ range B, ∑ u ∈ range B, Z w z * cc (Z w u) * corr Y f w z u := by
  simp only [corr,Complex.ofReal_sum,← Complex.normSq_eq_norm_sq,← Complex.mul_conj,
    map_sum,map_mul,sum_mul_sum]
  simp only [mul_sum]
  rw [sum_comm]
  apply sum_congr rfl;intro z _
  rw [sum_comm]
  apply sum_congr rfl;intro u _
  apply sum_congr rfl;intro y _
  ring

def fourth (P B Y : ℕ) (f : ℕ → ℕ → ℕ → ℂ) :=
  ∑ w ∈ range P, ∑ z ∈ range B, ∑ u ∈ range B, ‖corr Y f w z u‖^2

theorem double_cauchy (P B Y : ℕ) (A Z : ℕ → ℕ → ℂ) (f : ℕ → ℕ → ℕ → ℂ)
    (ha : ∀ w < P, ∀ y < Y, ‖A w y‖ ≤ 1)
    (hz : ∀ w < P, ∀ z < B, ‖Z w z‖ ≤ 1) :
    ‖∑ w ∈ range P, ∑ y ∈ range Y, A w y * (∑ z ∈ range B, Z w z * f w y z)‖^4 ≤
      ((P:ℝ)*Y)^2 * (P*(B*B:ℝ)*fourth P B Y f) := by
  have h₁ := remove_weight (range P ×ˢ range Y) (fun i => A i.1 i.2)
    (fun i => ∑ z ∈ range B, Z i.1 z * f i.1 i.2 z)
    (fun i hi => ha _ (mem_range.mp (mem_product.mp hi).1) _ (mem_range.mp (mem_product.mp hi).2))
  have h₂ := remove_weight (range P ×ˢ (range B ×ˢ range B))
    (fun i => Z i.1 i.2.1 * cc (Z i.1 i.2.2)) (fun i => corr Y f i.1 i.2.1 i.2.2)
    (by
      intro i hi
      simp only [mem_product,mem_range] at hi
      rw [norm_mul,Complex.norm_conj]
      exact (mul_le_of_le_one_left (norm_nonneg _) (hz _ hi.1 _ hi.2.1)).trans (hz _ hi.1 _ hi.2.2))
  simp only [sum_product,card_product,card_range,Nat.cast_mul] at h₁ h₂
  simp only [← expand_corr,← Complex.ofReal_sum,Complex.norm_real,Real.norm_eq_abs,sq_abs] at h₂
  rw [show 4=2*2 by decide,pow_mul]
  apply (pow_le_pow_left₀ (sq_nonneg _) h₁ 2).trans
  rw [mul_pow]
  exact mul_le_mul_of_nonneg_left h₂ (sq_nonneg _)

end Cost
end
end AuxNiceness.C3

/- ShiftS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
theorem sum_cap {ι : Type} (S : Finset ι) (F : ι → ℂ) {C : ℝ}
    (h : ∀ i ∈ S, ‖F i‖ ≤ C) : ‖∑ i ∈ S, F i‖ ≤ S.card*C := by
  apply (norm_sum_le _ _).trans
  simpa using sum_le_card_nsmul S (fun i => ‖F i‖) C h

theorem translate_cost (P y : ℕ) (f : ℕ → ℂ) (h : ∀ i, ‖f i‖ ≤ 3) :
    ‖(∑ i ∈ range P, f i) - ∑ i ∈ range P, f (i+y)‖ ≤ 6*y := by
  have hh := sum_range_add f P y
  rw [add_comm P y,sum_range_add f y P] at hh
  have he : (∑ i ∈ range P, f i) - ∑ i ∈ range P, f (i+y) =
      (∑ i ∈ range y, f i) - ∑ i ∈ range y, f (P+i) := by
    simp only [add_comm _ y]
    rw [sub_eq_sub_iff_add_eq_add,hh,add_comm]
  rw [he]
  apply (norm_sub_le _ _).trans
  apply (add_le_add (sum_cap _ _ (fun i _ => h i)) (sum_cap _ _ (fun i _ => h (P+i)))).trans
  rw [card_range];exact le_of_eq (by ring)

def variation (P Y : ℕ) (Z : ℕ → ℂ) :=
  ∑ i ∈ range (P+Y), ‖Z (i+1)-Z i‖

theorem shift_var {P Y y : ℕ} (hy : y ≤ Y) (Z : ℕ → ℂ) :
    ∑ w ∈ range P, ‖Z (w+y)-Z w‖ ≤ y*variation P Y Z := by
  induction y with
  | zero => simp
  | succ y ih =>
    have h : ∑ w ∈ range P, ‖Z (w+y+1)-Z (w+y)‖ ≤ variation P Y Z := by
      let f := fun i => ‖Z (i+1)-Z i‖
      have he := sum_le_sum_of_subset_of_nonneg (f:=f)
        (range_mono (show y+P ≤ P+Y by omega)) (fun _ _ _ => norm_nonneg _)
      rw [sum_range_add] at he
      simp only [add_comm _ y]
      exact (le_add_of_nonneg_left (sum_nonneg (fun _ _ => norm_nonneg _))).trans he
    rw [Nat.cast_succ,add_mul,one_mul,add_comm _ (variation P Y Z)]
    apply le_trans _ (add_le_add h (ih (by omega)))
    rw [← sum_add_distrib]
    apply sum_le_sum;intro w _
    rw [← Nat.add_assoc]
    exact norm_sub_le_norm_sub_add_norm_sub _ _ _

theorem shift_column {P Y y : ℕ} (hy : y ≤ Y) (A Z f : ℕ → ℂ)
    (ha : ∀ x, ‖A x‖ ≤ 1) (hz : ∀ x, ‖Z x‖ ≤ 1) (hf : ∀ x, ‖f x‖ ≤ 3) :
    ‖(∑ w ∈ range P, A w * (Z w * f w)) -
      ∑ w ∈ range P, A (w+y) * (Z w * f (w+y))‖ ≤
      6*y + 3*(y*variation P Y Z) := by
  have h := translate_cost P y (fun i => A i * (Z i * f i)) (by
    intro i
    rw [norm_mul,norm_mul]
    exact (mul_le_of_le_one_left (by positivity) (ha i)).trans
      ((mul_le_of_le_one_left (norm_nonneg _) (hz i)).trans (hf i)))
  apply (norm_sub_le_norm_sub_add_norm_sub _ _ _).trans
  apply add_le_add h
  rw [← sum_sub_distrib]
  apply (norm_sum_le _ _).trans
  apply le_trans _ (mul_le_mul_of_nonneg_left (shift_var (P:=P) hy Z) (by norm_num : (0:ℝ) ≤ 3))
  rw [mul_sum]
  apply sum_le_sum;intro w _
  rw [← mul_sub,← sub_mul,norm_mul,norm_mul,mul_comm (3:ℝ)]
  exact (mul_le_of_le_one_left (by positivity) (ha _)).trans
    (mul_le_mul_of_nonneg_left (hf _) (norm_nonneg _))

end Cost
end
end AuxNiceness.C3

/- ReduceS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
def original (P B : ℕ) (A : ℕ → ℂ) (Z f : ℕ → ℕ → ℂ) :=
  ∑ z ∈ range B, ∑ w ∈ range P, A w * (Z w z * f w z)

def slide (P B Y : ℕ) (A : ℕ → ℂ) (Z f : ℕ → ℕ → ℂ) :=
  ∑ w ∈ range P, ∑ y ∈ range Y, A (w+y) * (∑ z ∈ range B, Z w z * f (w+y) z)

def cost (P B Y : ℕ) (Z : ℕ → ℕ → ℂ) :=
  ∑ z ∈ range B, (6*(Y:ℝ) + 3*(Y*variation P Y (fun w => Z w z)))

theorem translate (P B Y : ℕ) (A : ℕ → ℂ) (Z f : ℕ → ℕ → ℂ)
    (ha : ∀ x, ‖A x‖ ≤ 1) (hz : ∀ x z, ‖Z x z‖ ≤ 1) (hf : ∀ x z, ‖f x z‖ ≤ 3) :
    ‖Y*original P B A Z f - slide P B Y A Z f‖ ≤ Y*cost P B Y Z := by
  have h : slide P B Y A Z f = ∑ y ∈ range Y, ∑ z ∈ range B,
      ∑ w ∈ range P, A (w+y) * (Z w z * f (w+y) z) := by
    unfold slide
    rw [sum_comm]
    apply sum_congr rfl;intro y _
    simp only [mul_sum]
    rw [sum_comm]
  rw [h,show (Y:ℂ)*original P B A Z f =
    ∑ _y ∈ range Y, original P B A Z f by rw [sum_const,card_range,nsmul_eq_mul],← sum_sub_distrib]
  apply le_trans (sum_cap _ _ (C:=cost P B Y Z) ?_) (by rw [card_range])
  intro y hy
  have hy' := (mem_range.mp hy).le
  rw [original,← sum_sub_distrib]
  apply (norm_sum_le _ _).trans
  apply sum_le_sum;intro z _
  apply (shift_column (P:=P) hy' A (fun w => Z w z) (fun w => f w z)
    ha (fun w => hz w z) (fun w => hf w z)).trans
  have hv : 0 ≤ variation P Y (fun w => Z w z) := sum_nonneg (fun _ _ => norm_nonneg _)
  gcongr

theorem comparison_reduction (P B Y : ℕ) (A : ℕ → ℂ) (Z f : ℕ → ℕ → ℂ)
    (ha : ∀ x, ‖A x‖ ≤ 1) (hz : ∀ x z, ‖Z x z‖ ≤ 1) (hf : ∀ x z, ‖f x z‖ ≤ 3)
    (hy : 0 < Y) {d : ℝ} (hd : 0 ≤ d)
    (hc : fourth P B Y (fun w y z => f (w+y) z) ≤ P*(B*B:ℝ)*Y^2*d^4) :
    ‖original P B A Z f‖ ≤ (P:ℝ)*B*d + cost P B Y Z := by
  have he : ‖slide P B Y A Z f‖ ≤ Y*((P:ℝ)*B*d) := by
    apply le_of_pow_le_pow_left₀ (by decide : (4:ℕ) ≠ 0) (by positivity)
    apply (double_cauchy P B Y (fun w y => A (w+y)) Z (fun w y z => f (w+y) z)
      (fun _ _ _ _ => ha _) (fun w _ z _ => hz w z)).trans
    apply (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hc (by positivity))
      (sq_nonneg _)).trans
    exact le_of_eq (by ring)
  have h := (norm_sub_le_norm_sub_add_norm_sub ((Y:ℂ)*original P B A Z f)
    (slide P B Y A Z f) 0)
  rw [sub_zero,sub_zero,norm_mul,Complex.norm_natCast] at h
  apply le_of_mul_le_mul_left _ (by positivity : (0:ℝ) < Y)
  rw [mul_add,add_comm]
  exact h.trans (add_le_add (translate P B Y A Z f ha hz hf) he)

end Cost
end
end AuxNiceness.C3

/- FiberS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
def delta (N : ℕ) (p : Pair) := p.1+N-p.2
def speedKey (N z u : ℕ) (p : Pair) := 2*(z*p.1+u*(N-p.2))
def stepSize (z u : ℕ) := 2*((z-u)+(u-z))

theorem speed_match {K N z u : ℕ} {p q : Pair} (hp : p ∈ lattice N) (hq : q ∈ lattice N)
    (hd : delta N p = delta N q)
    (he : Nat.ModEq K (speedKey N z u p) (speedKey N z u q)) :
    Nat.ModEq K (stepSize z u*p.1) (stepSize z u*q.1) := by
  have h (x : Pair) (hx : x ∈ lattice N) : delta N x = x.1+(N-x.2) := by
    have := mem_range.mp (mem_product.mp hx).2
    unfold delta;omega
  rcases le_total u z with hz|hz
  · have eq (x : Pair) (hx : x ∈ lattice N) :
        speedKey N z u x = 2*u*delta N x + stepSize z u*x.1 := by
      rw [speedKey,stepSize,h x hx,Nat.sub_eq_zero_of_le hz,add_zero]
      conv => lhs;rw [← Nat.add_sub_of_le hz]
      ring
    rw [eq p hp,eq q hq,hd] at he
    exact Nat.ModEq.add_left_cancel' _ he
  · have eq (x : Pair) (hx : x ∈ lattice N) :
        speedKey N z u x + stepSize z u*x.1 = 2*u*delta N x := by
      rw [speedKey,stepSize,h x hx,Nat.sub_eq_zero_of_le hz,zero_add]
      rw [show 2*(z*x.1+u*(N-x.2))+2*(u-z)*x.1 =
        2*((z+(u-z))*x.1+u*(N-x.2)) by ring,Nat.add_sub_of_le hz];ring
    apply Nat.ModEq.add_left_cancel he
    rw [eq p hp,eq q hq,hd]

theorem key_count {K : ℕ} (hk : 0 < K) (N z u d r : ℕ) :
    (((lattice N).filter (fun p => delta N p=d)).filter
      (fun p => speedKey N z u p % K=r)).card ≤ N/(K/K.gcd (stepSize z u))+1 := by
  let D := K/K.gcd (stepSize z u)
  rw [← card_range (N/D+1)]
  apply card_le_card_of_injOn (fun p => p.1/D)
  · intro p hp
    have h := mem_range.mp (mem_product.mp (mem_filter.mp (mem_filter.mp hp).1).1).1
    exact mem_range.mpr (Nat.lt_succ_of_le (Nat.div_le_div_right h.le))
  intro p hp q hq h
  obtain ⟨hp,ha⟩ := mem_filter.mp hp
  obtain ⟨hq,hb⟩ := mem_filter.mp hq
  obtain ⟨hp,hd⟩ := mem_filter.mp hp
  obtain ⟨hq,hd'⟩ := mem_filter.mp hq
  have hm : p.1%D=q.1%D := Nat.ModEq.cancel_left_div_gcd hk
    (speed_match hp hq (hd.trans hd'.symm) (show Nat.ModEq K _ _ from ha.trans hb.symm))
  change p.1/D=q.1/D at h
  have ht := Nat.mod_add_div p.1 D
  rw [hm,h,Nat.mod_add_div] at ht
  have := mem_range.mp (mem_product.mp hp).2
  have := mem_range.mp (mem_product.mp hq).2
  unfold delta at hd hd'
  exact Prod.ext ht.symm (by omega)

end Cost
end
end AuxNiceness.C3

/- PolyS -/
namespace AuxNiceness.C3
open Finset Complex
noncomputable section
namespace Cost
theorem pair_cauchy (S : Finset Pair) (c : Pair → ℂ) :
    normSq (∑ i ∈ S, c i) ≤ S.card * ∑ i ∈ S, normSq (c i) := by
  rw [Complex.normSq_eq_norm_sq]
  apply (pow_le_pow_left₀ (norm_nonneg _) (norm_sum_le S c) 2).trans
  simpa [Complex.sq_norm] using
    sum_mul_sq_le_sq_mul_sq S (fun _ => (1:ℝ)) (fun i => ‖c i‖)

theorem pair_poly {B L : ℕ} (hb : 0 < B) (S : Finset Pair) (z : Pair → ℕ) (c : Pair → ℂ)
    (hz : ∀ v, (S.filter (fun i => z i%B=v)).card ≤ L) :
    (∑ v ∈ range B, normSq ((∑ i ∈ S, c i * rootZ B ^ (z i*v)))) ≤
    (B:ℝ)*L * ∑ i ∈ S, normSq (c i) := by
  let g := fun i => z i%B
  let d := fun j => ∑ i ∈ S.filter (fun i => g i=j), c i
  have hg : ∀ i ∈ S, g i ∈ range B := fun i _ => mem_range.mpr (Nat.mod_lt _ hb)
  have h : ∀ v, (∑ i ∈ S, c i * rootZ B ^ (z i*v)) = polySum B (range B) id d v := by
    intro v
    unfold polySum
    rw [← sum_fiberwise_of_maps_to hg]
    apply sum_congr rfl
    intro j _
    unfold d
    rw [sum_mul]
    apply sum_congr rfl
    intro i hi
    rw [id_eq,← (mem_filter.mp hi).2]
    unfold g
    rw [pow_mul,pow_mul _ (z i%B),root_period hb]
  simp only [h,scalar_parseval hb]
  rw [mul_assoc]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  rw [← sum_fiberwise_of_maps_to hg (fun i => normSq (c i)),mul_sum]
  apply sum_le_sum
  intro j _
  apply (pair_cauchy (S.filter (fun i => g i=j)) c).trans
  exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (hz j)) (sum_nonneg (fun _ _ => normSq_nonneg _))
end Cost
end
end AuxNiceness.C3

/- GridS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
open Complex

def pairWave (N K M z u : ℕ) (c : Pair → ℂ) (a s : ℕ) :=
  ∑ p ∈ lattice N, c p * rootZ K^(speedKey N z u p*a) * rootZ M^(delta N p*s)

def multi (N K z u : ℕ) := N/(K/K.gcd (stepSize z u))+1

theorem pair_grid {N K M : ℕ} (hk : 0 < K) (hm : 0 < M) (hn : 2*N ≤ M)
    (z u : ℕ) (c : Pair → ℂ) :
    (∑ a ∈ range K, ∑ s ∈ range M, normSq (pairWave N K M z u c a s)) ≤
    M*((K:ℝ)*multi N K z u)*(∑ p ∈ lattice N, normSq (c p)) := by
  let S := fun d => (lattice N).filter (fun p => delta N p=d)
  let g := fun a d => ∑ p ∈ S d, c p * rootZ K^(speedKey N z u p*a)
  have hd : ∀ p ∈ lattice N, delta N p ∈ range M := by
    intro p hp
    have := mem_range.mp (mem_product.mp hp).1
    unfold delta;apply mem_range.mpr;omega
  have he (a s : ℕ) : pairWave N K M z u c a s = polySum M (range M) id (g a) s := by
    unfold pairWave polySum
    rw [← sum_fiberwise_of_maps_to hd]
    apply sum_congr rfl;intro d _
    unfold g S
    rw [sum_mul]
    apply sum_congr rfl;intro i hi
    rw [(mem_filter.mp hi).2,id_eq]
  simp only [he,scalar_parseval hm]
  rw [← mul_sum,sum_comm,mul_assoc (M:ℝ)]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  rw [← sum_fiberwise_of_maps_to hd (fun p => normSq (c p)),mul_sum]
  exact sum_le_sum fun d _ => pair_poly hk (S d) (speedKey N z u) c (key_count hk N z u d)

theorem multi_bound {K : ℕ} (_hk : 0 < K) (N z u : ℕ) :
    (K:ℝ)*multi N K z u ≤ N*(K.gcd (stepSize z u):ℝ)+K := by
  let D := K.gcd (stepSize z u)
  have he : K/D*D = K := Nat.div_mul_cancel (Nat.gcd_dvd_left _ _)
  have h := Nat.mul_le_mul_right D (Nat.mul_div_le N (K/D))
  rw [mul_comm (K/D),mul_assoc,he,mul_comm] at h
  have hh : K*multi N K z u ≤ N*D+K := by rw [multi,Nat.mul_add,Nat.mul_one];exact Nat.add_le_add_right h K
  exact_mod_cast hh

end Cost
end
end AuxNiceness.C3

/- ModesS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
open Complex
local notation "cc" => starRingEnd ℂ

def basisS (K M z a s i : ℕ) := rootZ K^(2*z*i*a) * rootZ M^(i*s)

theorem basis_unit (K M z a s i : ℕ) : ‖basisS K M z a s i‖ = 1 := by
  unfold basisS
  rw [norm_mul,show ‖rootZ K^(2*z*i*a)‖=1 from point_unit _ _,
    show ‖rootZ M^(i*s)‖=1 from point_unit _ _,one_mul]

theorem basis_pair {N : ℕ} (K M z u a s : ℕ) {p : Pair} (hp : p ∈ lattice N) :
    basisS K M u a s N * basisS K M z a s p.1 * cc (basisS K M u a s p.2) =
    rootZ K^(speedKey N z u p*a)*rootZ M^(delta N p*s) := by
  have hn := mem_range.mp (mem_product.mp hp).2
  have he : basisS K M u a s p.2 * cc (basisS K M u a s p.2) = 1 := by
    rw [Complex.mul_conj,Complex.normSq_eq_norm_sq,basis_unit];norm_num
  have h : basisS K M u a s N * basisS K M z a s p.1 =
      rootZ K^(speedKey N z u p*a)*rootZ M^(delta N p*s)*basisS K M u a s p.2 := by
    unfold basisS
    rw [mul_mul_mul_comm,mul_mul_mul_comm (rootZ K^(speedKey N z u p*a)),
      ← pow_add,← pow_add,← pow_add,← pow_add]
    have h₁ : 2*u*N*a+2*z*p.1*a=speedKey N z u p*a+2*u*p.2*a := by
      rw [speedKey,show 2*(z*p.1+u*(N-p.2))*a+2*u*p.2*a =
        2*u*(N-p.2+p.2)*a+2*z*p.1*a by ring,Nat.sub_add_cancel hn.le]
    rw [h₁,← add_mul N,← add_mul (delta N p),delta,Nat.sub_add_cancel (by omega),add_comm N]
  rw [h,mul_assoc,he,mul_one]

def seriesS (N K M : ℕ) (c : ℕ → ℕ → ℕ → ℂ) (a s z y : ℕ) :=
  ∑ i ∈ range N, c z y i * basisS K M z a s i

def diagonalS (Y z u : ℕ) (c : ℕ → ℕ → ℕ → ℂ) (p : Pair) :=
  ∑ y ∈ range Y, c z y p.1 * cc (c u y p.2)

def translatedCorr (N K M Y : ℕ) (c : ℕ → ℕ → ℕ → ℂ) (a s z u : ℕ) :=
  ∑ y ∈ range Y, seriesS N K M c a s z y * cc (seriesS N K M c a s u y)

theorem expand_modes (N K M Y z u a s : ℕ) (c : ℕ → ℕ → ℕ → ℂ) :
    basisS K M u a s N * translatedCorr N K M Y c a s z u =
      pairWave N K M z u (diagonalS Y z u c) a s := by
  unfold translatedCorr pairWave diagonalS seriesS
  simp only [map_sum,map_mul,sum_mul_sum]
  simp only [lattice,sum_product,mul_sum,sum_mul]
  rw [sum_comm]
  apply sum_congr rfl;intro i hi
  rw [sum_comm]
  apply sum_congr rfl;intro j hj
  apply sum_congr rfl;intro y _
  have h := basis_pair K M z u a s (p:=(i,j)) (mem_product.mpr ⟨hi,hj⟩)
  dsimp at h
  rw [mul_assoc (c z y i * _),← h]
  ring

end Cost
end
end AuxNiceness.C3

/- BadS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
open Complex

theorem correlation_energy {N K M : ℕ} (hk : 0 < K) (hm : 0 < M) (hn : 2*N ≤ M)
    (Y z u : ℕ) (c : ℕ → ℕ → ℕ → ℂ) :
    (∑ a ∈ range K, ∑ s ∈ range M, normSq (translatedCorr N K M Y c a s z u)) ≤
    M*((K:ℝ)*multi N K z u)*(∑ p ∈ lattice N, normSq (diagonalS Y z u c p)) := by
  have he (a s : ℕ) : normSq (translatedCorr N K M Y c a s z u) =
      normSq (pairWave N K M z u (diagonalS Y z u c) a s) := by
    rw [← expand_modes,normSq_eq_norm_sq,normSq_eq_norm_sq,norm_mul,basis_unit,one_mul]
  simp only [he]
  exact pair_grid hk hm hn z u _

def bad (K B L u : ℕ) :=
  (range B).filter fun z => z=u ∨ L < K.gcd (stepSize z u)

theorem bad_count {K : ℕ} (hk : 0 < K) (B L u : ℕ) (hu : u < B) :
    L*(bad K B L u).card ≤ L+4*(divisorsOf K).card*B := by
  let S := (range B).filter fun i => L < 2*K.gcd (i+1)
  have hs : L*S.card ≤ 2*((divisorsOf K).card*B) := by
    rw [mul_comm L,← smul_eq_mul,← sum_const]
    apply le_trans (b:=∑ i ∈ S, 2*K.gcd (i+1))
    · exact sum_le_sum fun i hi => (mem_filter.mp hi).2.le
    apply le_trans (sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (by intros;omega))
    rw [← mul_sum]
    exact Nat.mul_le_mul_left 2 (gcd_sum hk B)
  have h : bad K B L u ⊆ insert u
      ((S.image fun i => u+(i+1)) ∪ (S.image fun i => u-(i+1))) := by
    intro z hz
    obtain ⟨hz,hh⟩ := mem_filter.mp hz
    have hz' := mem_range.mp hz
    apply mem_insert.mpr
    rcases hh with h|h
    · exact Or.inl h
    by_cases he : z=u
    · exact Or.inl he
    · let i := (z-u)+(u-z)-1
      have ht : stepSize z u = 2*(i+1) := by unfold stepSize i;omega
      have hi : i ∈ S := by
        apply mem_filter.mpr
        refine ⟨mem_range.mpr (by unfold i;omega),?_⟩
        rw [ht] at h
        exact h.trans_le ((gcd_product hk _ _).trans
          (Nat.mul_le_mul_right _ (Nat.gcd_le_right K (by decide : 0 < 2))))
      right;apply mem_union.mpr
      rcases lt_or_gt_of_ne he with h₁|h₁
      · exact Or.inr (mem_image.mpr ⟨i,hi,by unfold i;omega⟩)
      · exact Or.inl (mem_image.mpr ⟨i,hi,by unfold i;omega⟩)
  have he := (card_le_card h).trans (card_insert_le _ _)
  have hc := (card_union_le (S.image fun i => u+(i+1)) (S.image fun i => u-(i+1))).trans
    (Nat.add_le_add card_image_le card_image_le)
  have ha : (bad K B L u).card ≤ S.card+S.card+1 := by omega
  apply (Nat.mul_le_mul_left L ha).trans
  rw [mul_add,mul_add,mul_one,show 4*(divisorsOf K).card*B=4*((divisorsOf K).card*B) by ring]
  omega

end Cost
end
end AuxNiceness.C3

/- PowerS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
open Real

theorem exp_three : exp 1 ≤ 3 := by
  have h : exp (1/16) ≤ 16/15 :=
    (exp_bound_div_one_sub_of_interval (by norm_num) (by norm_num)).trans (by norm_num)
  have he := pow_le_pow_left₀ (exp_pos _).le h 16
  rw [← exp_nat_mul,show ((16:ℕ):ℝ)*(1/16)=1 by norm_num] at he
  exact he.trans (by norm_num)

set_option exponentiation.threshold 512 in
theorem cutoff_top {b : ℕ} (hb : 1 ≤ b) : cutoff b 10 ≤ 2^(385*b) := by
  have h := cutoff_bound hb 10
  have he : exp (((24*10+1:ℕ):ℝ)*b) ≤ (2:ℝ)^(385*b) := by
    rw [mul_comm,exp_nat_mul,show (24*10+1:ℕ)=241 by decide,pow_mul]
    apply pow_le_pow_left₀ (exp_pos _).le
    rw [← mul_one ((241:ℕ):ℝ),exp_nat_mul]
    exact (pow_le_pow_left₀ (exp_pos _).le exp_three 241).trans (by exact_mod_cast (by decide : (3:ℕ)^241 ≤ 2^385))
  exact_mod_cast h.trans he

theorem cutoff_bottom (b : ℕ) : exp (240*(b:ℝ)) ≤ (cutoff b 10:ℝ) := by
  have h : 1 ≤ exp (240*(b:ℝ)) := one_le_exp (by positivity)
  have hx := Nat.lt_floor_add_one (exp (240*(b:ℝ)))
  have hl : 1 ≤ ⌊exp (240*(b:ℝ))⌋₊ := (Nat.le_floor (by simp))
  unfold cutoff
  push_cast
  norm_num
  have hu : (1:ℝ) ≤ ⌊exp (240*(b:ℝ))⌋₊ := by exact_mod_cast hl
  linarith

theorem width_lower {s b : ℕ} (he : b=2^s) (hs : 20 ≤ s) :
    99*b ≤ 100*(s*(b/s)) := by
  have hl : 100*s ≤ 2^s := by
    clear he
    induction s,hs using Nat.le_induction with
    | base => decide
    | succ n hn ih => rw [pow_succ];omega
  have := Nat.div_add_mod b s
  have := Nat.mod_lt b (by omega : 0 < s)
  omega

theorem window_growth {s b G : ℕ} (he : b=2^s) (hs : 20 ≤ s) (hg : 48000 ≤ G) :
    cutoff b 10 ^ 5 ≤ b^(extraFor b s) ∧
    cutoff b 10 ^ 9 ≤ b^(2*(gapFor b s G-extraFor b s)) := by
  have hb : 1 ≤ b := by rw [he];exact Nat.one_le_two_pow
  have hl := width_lower he hs
  have hf (n t : ℕ) (h : 385*b*n ≤ s*t) : cutoff b 10 ^ n ≤ b^t := by
    apply (Nat.pow_le_pow_left (cutoff_top hb) n).trans
    rw [← pow_mul,show b^t=2^(s*t) by rw [pow_mul,← he]]
    exact Nat.pow_le_pow_right (by decide) h
  constructor
  · apply hf;rw [extraFor,mul_left_comm s];omega
  apply hf
  have h := Nat.mul_le_mul_left s (Nat.mul_le_mul_right (b/s) hg)
  rw [gapFor,extraFor,mul_left_comm s 2,Nat.mul_sub,mul_left_comm s 2000]
  rw [mul_left_comm s 48000] at h
  omega

end Cost
end
end AuxNiceness.C3

/- RateS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
open Real

theorem spill_rate {R T U : ℕ} (hr : 1 ≤ R) (ht : R^5 ≤ T) (hu : R^9 ≤ U) :
    ((R:ℝ)+1)*(2*R+1)*(1+2*R)*spill T R U ≤ 936/(R:ℝ) := by
  have h : (1:ℝ) ≤ R := by exact_mod_cast hr
  have he : (R:ℝ)+1 ≤ 2*R := by linarith
  have hd : 1+((R:ℝ)+1)^2 ≤ 5*R^2 := by
    nlinarith [pow_le_pow_left₀ (by positivity) he 2]
  have hj : ((R:ℝ)+1)*(2*R+1)*(1+2*R) ≤ (2*R)*(3*R)*(3*R:ℝ) := by
    gcongr <;> linarith
  have hw : spill T R U ≤ 32*(R:ℝ)/R^5+(5*(R:ℝ)^2)*(4*R^2/R^9) := by
    unfold spill leakage
    have ht' : (R:ℝ)^5 ≤ T := by exact_mod_cast ht
    have hu' : (R:ℝ)^9 ≤ U := by exact_mod_cast hu
    gcongr
  apply (mul_le_mul hj hw (by unfold spill leakage;positivity) (by positivity)).trans
  have hp : 0 < (R:ℝ) := by linarith
  field_simp
  nlinarith

theorem major_exponential {b s G : ℕ} (he : b=2^s) (hs : 20 ≤ s) (hg : 48000 ≤ G)
    {F : ℕ → ℕ → ℕ → ℂ}
    (hf : ∀ i < b^extraFor b s, ∀ j < b^extraFor b s,
      ∀ m < b^(2*(gapFor b s G-extraFor b s)), ‖F i j m‖ ≤ 1) :
    let T := b^extraFor b s
    let U := b^(2*(gapFor b s G-extraFor b s))
    let K := T*T*U
    let R := cutoff b 10
    ∑ h ∈ majors K R, ‖gridCoeff T U K h (residual b R U F)‖ ≤ exp (-180*(b:ℝ)) := by
  have hb : 18 ≤ b := by have h : s < b := he.symm ▸ Nat.lt_two_pow_self;omega
  have hb' : (18:ℝ) ≤ b := by exact_mod_cast hb
  have hR : 32 ≤ cutoff b 10 := by
    have h := (add_one_le_exp (240*(b:ℝ))).trans (cutoff_bottom b)
    exact_mod_cast (show (32:ℝ) ≤ cutoff b 10 by linarith)
  obtain ⟨ht,hu⟩ := window_growth he hs hg
  let R := cutoff b 10
  have hp : 1 < R := by unfold R;omega
  have h₁ : R < b^extraFor b s := by
    have h : R^1 < R^5 := Nat.pow_lt_pow_right hp (by decide)
    rw [pow_one] at h
    exact h.trans_le ht
  have h₂ : 32*R^3 ≤ b^extraFor b s * b^(2*(gapFor b s G-extraFor b s)) := by
    calc
      _ ≤ R*R^3 := Nat.mul_le_mul_right _ hR
      _ = R^4 := by ring
      _ ≤ R^5 := Nat.pow_le_pow_right (by omega) (by decide)
      _ ≤ _ := ht.trans (Nat.le_mul_of_pos_right _ (by positivity))
  apply (major_sum he (show b^extraFor b s = 2^(s*extraFor b s) by rw [pow_mul,← he])
    (by omega : 0 < R) h₁ (by positivity) rfl h₂ hf).trans
  apply (spill_rate (by omega : 1 ≤ R) ht hu).trans
  apply (div_le_iff₀ (by positivity : (0:ℝ) < R)).mpr
  apply le_trans _ (mul_le_mul_of_nonneg_left (cutoff_bottom b) (exp_pos _).le)
  rw [← exp_add]
  linarith only [hb',add_one_le_exp (-180*(b:ℝ)+240*b)]

end Cost
end
end AuxNiceness.C3

/- LayoutS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
def central (b g n : ℕ) := n^2 / b^(rootLen b-g) % b^(2*g)
def lowerEnd (b g v n : ℕ) := central b g n % b^v
def upperEnd (b g v n : ℕ) := central b g n / b^(v+2*(g-v))

theorem center_layout {b g v : ℕ} (hv : v ≤ g) (hg : g ≤ rootLen b) (n : ℕ) :
    central b g n = lowerEnd b g v n + b^v * middle b g v n +
        b^v*b^(2*(g-v))*upperEnd b g v n := by
  have he : middle b g v n = central b g n / b^v % b^(2*(g-v)) := by
    rw [middle,central,show rootLen b-(g-v) = rootLen b-g+v by omega,
      pow_add,← Nat.div_div_eq_div_mul,show 2*g=v+(2*(g-v)+v) by omega,
      pow_add b v,Nat.mod_mul_right_div_self,pow_add,Nat.mod_mul_right_mod]
  unfold upperEnd lowerEnd
  rw [he,pow_add,← Nat.div_div_eq_div_mul,add_assoc,mul_assoc,← mul_add,
    Nat.mod_add_div,Nat.mod_add_div]

def frame (b v : ℕ) (lo hi tail : List ℕ) (i j : ℕ) :=
  (lo ++ lowDigits b i v) ++ (lowDigits b j v ++ hi) ++ tail

def lowerWord (b g n : ℕ) := lowDigits b (n^2) (rootLen b-g)
def upperWord (b g n : ℕ) := lowDigits b (n^2/b^(rootLen b+g)) (len b (n^2)-(rootLen b+g))

theorem frame_eq {b g v n : ℕ} (H : GuardBounds b g v) (ha : n ∈ A b) :
    frame b v (lowerWord b g n) (upperWord b g n) (rest b n g)
      (lowerEnd b g v n) (upperEnd b g v n) = guards b n g v := by
  have hb := H.base
  have hv := H.shift
  have hg := H.gap
  obtain ⟨_,hs,_⟩ := lengths (by omega) ha
  have h₁ : lowerEnd b g v n = n^2/b^(rootLen b-g)%b^v := by
    rw [lowerEnd,central,show 2*g=v+(2*g-v) by omega,pow_add,Nat.mod_mul_right_mod]
  have h₂ : upperEnd b g v n = n^2/b^(rootLen b+(g-v))%b^v := by
    rw [upperEnd,central,show 2*g=v+2*(g-v)+v by omega,pow_add b (v+2*(g-v)),
      Nat.mod_mul_right_div_self,Nat.div_div_eq_div_mul,← pow_add,
      show rootLen b-g+(v+2*(g-v))=rootLen b+(g-v) by omega]
  rw [frame,h₁,h₂,low_reduce (by omega),low_reduce (by omega),guards,all_digits (by omega),
    low_take _ _ (by omega),low_drop _ _ (by omega),
    show rootLen b-(g-v)=rootLen b-g+v by omega,low_cat,
    show len b (n^2)-(rootLen b+(g-v))=v+(len b (n^2)-(rootLen b+g)) by omega,
    low_cat b _ v,Nat.div_div_eq_div_mul,← pow_add,
    show rootLen b+(g-v)+v=rootLen b+g by omega]
  rfl

end Cost
end
end AuxNiceness.C3

/- ActualS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical

def guardTest (b g v Q : ℕ) (W : List ℕ) : ℕ → ℂ :=
  if h : ∃ n ∈ Jset b g v, (guards b n g v).Perm W then clipped b g v Q h.choose
  else fun _ => 0

theorem guard_exact {b g v n : ℕ} (hn : n ∈ Jset b g v) (Q : ℕ) :
    guardTest b g v Q (guards b n g v) = clipped b g v Q n := by
  have he : ∃ m ∈ Jset b g v, (guards b m g v).Perm (guards b n g v) := ⟨n,hn,List.Perm.refl _⟩
  rw [guardTest,dite_eq_left he]
  have hp : (guards b he.choose g v).toFinset = (guards b n g v).toFinset := by
    ext i;simp only [List.mem_toFinset,he.choose_spec.2.mem_iff]
  have hc : freeDigits b g v he.choose = freeDigits b g v n := by rw [freeDigits,freeDigits,unused,unused,hp]
  unfold clipped lam mass
  rw [hc]

theorem guard_zero {b g v n : ℕ} (ha : n ∈ A b) (hn : n ∉ Jset b g v) (Q : ℕ) :
    guardTest b g v Q (guards b n g v) = fun _ => 0 := by
  unfold guardTest
  apply dite_eq_right
  rintro ⟨m,hm,he⟩
  exact hn (mem_filter.mpr ⟨ha,he.nodup_iff.mp (mem_filter.mp hm).2⟩)

def table (b g v Q : ℕ) (lo hi tail : List ℕ) (i j : ℕ) :=
  guardTest b g v Q (frame b v lo hi tail i j)

theorem table_unit (b g v Q : ℕ) (lo hi tail : List ℕ) (i j m : ℕ) :
    ‖table b g v Q lo hi tail i j m‖ ≤ 1 := by
  unfold table guardTest
  split
  · exact clipped_unit _ _ _ _ _ _
  · simp

theorem table_bound {b g v : ℕ} (H : GuardBounds b g v) (Q : ℕ)
    (lo hi tail : List ℕ) (i j m : ℕ) :
    ‖residual b Q (b^(2*(g-v))) (table b g v Q lo hi tail) i j m‖ ≤ 3 := by
  unfold residual
  apply (norm_sub_le _ _).trans
  rw [show (3:ℝ)=1+2 by norm_num]
  apply add_le_add (table_unit _ _ _ _ _ _ _ _ _ _)
  unfold table guardTest
  split
  next h => exact clipped_bound H h.choose_spec.1 Q m
  next => simp [project,component]

def sampleGrid (b g v Q n : ℕ) :=
  residual b Q (b^(2*(g-v))) (table b g v Q (lowerWord b g n) (upperWord b g n) (rest b n g))
    (lowerEnd b g v n) (upperEnd b g v n) (middle b g v n)

theorem grid_defect {b g v : ℕ} (H : GuardBounds b g v) (Q : ℕ) :
    ∑ n ∈ A b, sampleGrid b g v Q n = ∑ n ∈ Jset b g v, defect b g v Q n := by
  rw [Jset,sum_filter]
  apply sum_congr rfl;intro n ha
  unfold sampleGrid residual table
  rw [frame_eq H ha]
  split
  next hn =>
    rw [guard_exact (mem_filter.mpr ⟨ha,hn⟩) Q]
    rfl
  next hn =>
    have he : n ∉ Jset b g v := fun h => hn (mem_filter.mp h).2
    rw [guard_zero ha he Q]
    simp [project,component]

theorem square_from_grid {b g v : ℕ} (H : GuardBounds b g v) (Q : ℕ)
    (hs : ‖∑ n ∈ A b, sampleGrid b g v Q n‖ ≤ err b) :
    (∑ n ∈ Jset b g v, projected (squareP b g v) (lam b g v Q n) (remTerm b g v Q n)) -
      err b ≤ ((X₁set b g).card:ℝ) := by
  rw [grid_defect H Q] at hs
  have hh := (abs_le.mp ((Complex.abs_re_le_norm _).trans hs)).1
  linarith only [defect_sum H Q,hh]

end Cost
end
end AuxNiceness.C3

/- SplitS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical

theorem guard_perm {b g v n : ℕ} (ha : n ∈ A b) (Q : ℕ)
    {W : List ℕ} (hw : W.Perm (guards b n g v)) :
    guardTest b g v Q W = guardTest b g v Q (guards b n g v) := by
  by_cases hn : n ∈ Jset b g v
  · rw [guard_exact hn]
    have he : ∃ m ∈ Jset b g v, (guards b m g v).Perm W := ⟨n,hn,hw.symm⟩
    rw [guardTest,dite_eq_left he]
    have hp : (guards b he.choose g v).toFinset = (guards b n g v).toFinset := by
      ext i;simp only [List.mem_toFinset,(he.choose_spec.2.trans hw).mem_iff]
    have hc : freeDigits b g v he.choose = freeDigits b g v n := by
      rw [freeDigits,freeDigits,unused,unused,hp]
    unfold clipped lam mass
    rw [hc]
  rw [guard_zero ha hn,guardTest]
  apply dite_eq_right
  rintro ⟨m,hm,he⟩
  exact hn (mem_filter.mpr ⟨ha,(he.trans hw).nodup_iff.mp (mem_filter.mp hm).2⟩)

def bottomSide (b g n : ℕ) := lowerWord b g n ++ (low b n).take (rootLen b-g)
def topSide (b g n : ℕ) := upperWord b g n ++ (high b n).drop g

theorem rearrange (a b c d e f : List ℕ) :
    ((b++c)++((a++e)++(d++f))).Perm (((a++b)++(c++d))++(e++f)) := by
  have h := (List.perm_append_comm_assoc e d f).append_left a
  have h' := List.perm_append_comm_assoc (b++c) a (d++(e++f))
  simp only [List.append_assoc] at *
  exact (h.append_left c |>.append_left b).trans h'

theorem sides {b g v n : ℕ} (H : GuardBounds b g v) (ha : n ∈ A b) :
    (frame b v [] [] (bottomSide b g n ++ topSide b g n)
      (lowerEnd b g v n) (upperEnd b g v n)).Perm (guards b n g v) := by
  rw [← frame_eq H ha]
  simp only [bottomSide,topSide,frame,rest,List.nil_append,List.append_nil]
  exact rearrange _ _ _ _ _ _

def inventory (b : ℕ) (w : List ℕ) (D : Finset ℕ) : Prop :=
  w.Nodup ∧ w.toFinset ⊆ range b ∧ w.toFinset = D

def sampleSet (b g v Q n : ℕ) (L U : Finset ℕ) :=
  residual b Q (b^(2*(g-v))) (table b g v Q [] [] (L.toList ++ U.toList))
    (lowerEnd b g v n) (upperEnd b g v n) (middle b g v n)

theorem inventory_perm {b : ℕ} {w : List ℕ} {D : Finset ℕ} (h : inventory b w D) :
    D.toList.Perm w := by
  apply (List.perm_ext_iff_of_nodup D.nodup_toList h.1).mpr
  intro i;rw [mem_toList,← h.2.2,List.mem_toFinset]

theorem sample_eq {b g v n : ℕ} (H : GuardBounds b g v) (ha : n ∈ A b)
    (Q : ℕ) {L U : Finset ℕ} (hl : inventory b (bottomSide b g n) L)
    (hu : inventory b (topSide b g n) U) :
    sampleSet b g v Q n L U = sampleGrid b g v Q n := by
  have h := sides H ha
  have hp := ((inventory_perm hl).append (inventory_perm hu)).append_left
    (([]++lowDigits b (lowerEnd b g v n) v) ++ (lowDigits b (upperEnd b g v n) v++[]))
  unfold sampleSet sampleGrid residual table
  rw [guard_perm (W:=frame b v [] [] (L.toList ++ U.toList) (lowerEnd b g v n) (upperEnd b g v n)) ha Q (hp.trans h),frame_eq H ha]

end Cost
end
end AuxNiceness.C3

/- GroupS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
open Real

abbrev Key := Finset ℕ × Finset ℕ
def keys (b : ℕ) := (range b).powerset ×ˢ (range b).powerset
def matchesKey (b g n : ℕ) (k : Key) :=
  inventory b (bottomSide b g n) k.1 ∧ inventory b (topSide b g n) k.2

theorem covers {b g v n : ℕ} (H : GuardBounds b g v) (hn : n ∈ Jset b g v) :
    ∃ k ∈ keys b, matchesKey b g n k := by
  obtain ⟨ha,hd⟩ := mem_filter.mp hn
  have hp := (sides H ha).symm
  have hs := (List.nodup_append.mp (hp.nodup_iff.mp hd)).2.1
  have hv := (split_valid hp (guard_valid H.base H.gap ha)).2
  obtain ⟨hl,hu,_⟩ := List.nodup_append.mp hs
  rw [List.toFinset_append,union_subset_iff] at hv
  exact ⟨(_, _),mem_product.mpr ⟨mem_powerset.mpr hv.1,mem_powerset.mpr hv.2⟩,
    ⟨hl,hv.1,rfl⟩,hu,hv.2,rfl⟩

def groupSum (b g v Q : ℕ) (k : Key) :=
  ∑ n ∈ (A b).filter (fun n => matchesKey b g n k), sampleSet b g v Q n k.1 k.2

theorem inventory_groups {b g v : ℕ} (H : GuardBounds b g v) (Q : ℕ) :
    ∑ k ∈ keys b, groupSum b g v Q k = ∑ n ∈ A b, sampleGrid b g v Q n := by
  unfold groupSum
  simp only [sum_filter]
  rw [sum_comm]
  apply sum_congr rfl;intro n ha
  by_cases h : ∃ k ∈ keys b, matchesKey b g n k
  · obtain ⟨k,hk,hm⟩ := h
    rw [sum_eq_single_of_mem k hk,ite_eq_left hm,sample_eq H ha Q hm.1 hm.2]
    intro j _ hj
    apply ite_eq_right
    intro ht
    exact hj (Prod.ext (ht.1.2.2.symm.trans hm.1.2.2) (ht.2.2.2.symm.trans hm.2.2.2))
  have he : n ∉ Jset b g v := fun hn => h (covers H hn)
  rw [sum_eq_zero (fun k hk => ite_eq_right (show ¬ matchesKey b g n k from fun ht => h ⟨k,hk,ht⟩))]
  unfold sampleGrid residual table
  rw [frame_eq H ha,guard_zero ha he]
  simp [project,component]

theorem square_by_inventory {b g v : ℕ} (H : GuardBounds b g v) (Q : ℕ)
    (h : ∀ k ∈ keys b, ‖groupSum b g v Q k‖ ≤ (b:ℝ)*exp (-9*(b:ℝ))*(A b).card) :
    (∑ n ∈ Jset b g v, projected (squareP b g v) (lam b g v Q n) (remTerm b g v Q n)) -
      err b ≤ ((X₁set b g).card:ℝ) := by
  apply square_from_grid H
  rw [← inventory_groups H Q]
  apply (sum_cap _ _ h).trans
  have hc : ((keys b).card:ℝ) ≤ exp (2*(b:ℝ)) := by
    simp only [keys,card_product,card_powerset,card_range,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat]
    rw [two_mul,exp_add]
    have he : (2:ℝ)^b ≤ exp b := by
      rw [← mul_one (b:ℝ),exp_nat_mul]
      exact pow_le_pow_left₀ (by norm_num) (by linarith [add_one_le_exp 1]) _
    gcongr
  rw [← mul_assoc,err,mul_left_comm _ (b:ℝ)]
  apply mul_le_mul_of_nonneg_right _ (by positivity)
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply (mul_le_mul_of_nonneg_right hc (exp_pos _).le).trans
  rw [← exp_add,show 2*(b:ℝ)+ -9*b = -7*b by ring]

end Cost
end
end AuxNiceness.C3

/- WeightsS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical

theorem bottom_period {b g : ℕ} (hb : 1 < b) (x z : ℕ) :
    bottomSide b g (x+b^(rootLen b-g)*z) = bottomSide b g x := by
  have he (i : ℕ) : lowDigits b ((x+b^(rootLen b-g)*z)^i) (rootLen b-g) =
      lowDigits b (x^i) (rootLen b-g) := by
    have hm : Nat.ModEq (b^(rootLen b-g)) (x+b^(rootLen b-g)*z) x :=
      Nat.add_mul_mod_self_left _ _ _
    have h := hm.pow i
    unfold Nat.ModEq at h
    rw [← low_reduce (by omega) _ (rootLen b-g),h,low_reduce (by omega)]
  unfold bottomSide lowerWord
  change lowDigits _ _ _ ++ (lowDigits b _ (rootLen b)).take _ =
    lowDigits _ _ _ ++ (lowDigits b _ (rootLen b)).take _
  rw [low_take _ _ (by omega),low_take _ _ (by omega),he,he]

theorem sum_period (b x p : ℕ) :
    DigitSumOK b 2 3 (x+p) ↔ DigitSumOK b 2 3 (x%(b-1)+p) := by
  have he : Nat.ModEq (b-1) (x%(b-1)) x := Nat.mod_mod _ _
  have h := he.add_right p
  have ht := (h.pow 2).add (h.pow 3)
  exact ⟨fun hh => ht.trans hh,fun hh => ht.symm.trans hh⟩

def lw (b g r : ℕ) (k : Key) (x : ℕ) : ℂ :=
  if x%(b-1)=r ∧ inventory b (bottomSide b g x) k.1 then 1 else 0

def uw (b g r : ℕ) (k : Key) (x z : ℕ) : ℂ :=
  let p := b^(rootLen b-g)*z
  let n := x+p
  if len b (n^2)+len b (n^3)=b ∧ DigitSumOK b 2 3 (r+p) ∧
     inventory b (topSide b g n) k.2 then 1 else 0

def valueS (b g v Q : ℕ) (k : Key) (x z : ℕ) :=
  sampleSet b g v Q (x+b^(rootLen b-g)*z) k.1 k.2

def term (b g v Q : ℕ) (k : Key) (n : ℕ) : ℂ :=
  if len b (n^2)+len b (n^3)=b ∧ DigitSumOK b 2 3 n ∧ matchesKey b g n k
    then sampleSet b g v Q n k.1 k.2 else 0

theorem term_eq {b : ℕ} (hb : 1 < b) (g v Q : ℕ) (k : Key) (x z : ℕ) :
    term b g v Q k (x+b^(rootLen b-g)*z) =
    ∑ r ∈ range (b-1), lw b g r k x * (uw b g r k x z * valueS b g v Q k x z) := by
  rw [sum_eq_single_of_mem (x%(b-1)) (mem_range.mpr (Nat.mod_lt _ (by omega)))]
  · unfold term matchesKey lw uw valueS
    simp only [bottom_period hb,sum_period b x,true_and]
    split_ifs <;> simp_all
  intro r _ hr
  simp [lw,Ne.symm hr]

theorem complex_blocks (n q : ℕ) (f : ℕ → ℂ) :
    ∑ i ∈ range (q*n), f i = ∑ j ∈ range n, ∑ i ∈ range q, f (q*j+i) := by
  induction n with
  | zero => simp
  | succ n ih => rw [Nat.mul_succ, sum_range_add, ih, sum_range_succ _ n]

theorem weighted_sum {b g v : ℕ} (H : GuardBounds b g v) (Q : ℕ) (k : Key) :
    groupSum b g v Q k = ∑ r ∈ range (b-1),
      original (b^(rootLen b-g)) (b^g) (lw b g r k) (uw b g r k) (valueS b g v Q k) := by
  have hb := H.base
  have hg := H.gap
  have he : groupSum b g v Q k = ∑ n ∈ range (b^rootBound b 2 3), term b g v Q k n := by
    unfold groupSum A sieveRoots lengthRoots
    simp only [filter_filter,sum_filter,term,and_assoc]
  rw [he,show rootBound b 2 3=rootLen b by unfold rootLen rootBound;omega,
    show b^rootLen b=b^(rootLen b-g)*b^g by rw [← pow_add,Nat.sub_add_cancel (by omega)],
    complex_blocks]
  unfold original
  rw [sum_comm (s:=range (b-1))]
  apply sum_congr rfl;intro z _
  rw [sum_comm (s:=range (b-1))]
  apply sum_congr rfl;intro x _
  rw [Nat.add_comm _ x,term_eq (by omega)]

end Cost
end
end AuxNiceness.C3

/- CutsS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
def cuts (b g n : ℕ) :=
  len b (n^2)+len b (n^3)+n^2/b^(rootLen b+g)+n^3/b^(2*rootLen b+g)

theorem len_le {b n m : ℕ} (hb : 1 < b) (h : n ≤ m) : len b n ≤ len b m :=
  digits_short hb (h.trans_lt (Nat.lt_base_pow_length_digits hb))

theorem cuts_mono {b n m : ℕ} (hb : 1 < b) (g : ℕ) (h : n ≤ m) :
    cuts b g n ≤ cuts b g m := by
  unfold cuts
  have h₁ := Nat.pow_le_pow_left h 2
  have h₂ := Nat.pow_le_pow_left h 3
  exact Nat.add_le_add (Nat.add_le_add (Nat.add_le_add (len_le hb h₁) (len_le hb h₂))
    (Nat.div_le_div_right h₁)) (Nat.div_le_div_right h₂)

theorem high_all (b n g : ℕ) :
    (high b n).drop g =
      lowDigits b (n^3/b^(2*rootLen b+g)) (len b (n^3)-(2*rootLen b+g)) := by
  by_cases h : 2*rootLen b+g ≤ len b (n^3)
  · exact high_drop h
  rw [List.drop_eq_nil_of_le (by simp only [high,List.length_map,List.length_range];omega),
    Nat.sub_eq_zero_of_le (by omega : len b (n^3) ≤ 2*rootLen b+g)]
  simp [lowDigits]

theorem cuts_same {b n m : ℕ} (hb : 1 < b) (g : ℕ) (h : n ≤ m)
    (he : cuts b g n = cuts b g m) :
    len b (n^2)+len b (n^3)=len b (m^2)+len b (m^3) ∧ topSide b g n = topSide b g m := by
  have h₁ := Nat.pow_le_pow_left h 2
  have h₂ := Nat.pow_le_pow_left h 3
  have := len_le hb h₁
  have := len_le hb h₂
  have := Nat.div_le_div_right (c:=b^(rootLen b+g)) h₁
  have := Nat.div_le_div_right (c:=b^(2*rootLen b+g)) h₂
  unfold cuts at he
  refine ⟨by omega,?_⟩
  rw [topSide,topSide,upperWord,upperWord,high_all,high_all]
  congr 2 <;> omega

theorem weight_step {b : ℕ} (hb : 1 < b) (g r : ℕ) (k : Key) (w z : ℕ) :
    ‖uw b g r k (w+1) z-uw b g r k w z‖ ≤
      (cuts b g (w+1+b^(rootLen b-g)*z):ℝ) - cuts b g (w+b^(rootLen b-g)*z) := by
  let p := b^(rootLen b-g)*z
  have hm : w+p ≤ w+1+p := by omega
  rcases (cuts_mono hb g hm).eq_or_lt with he|ht
  · obtain ⟨hl,hu⟩ := cuts_same hb g hm he
    change _ ≤ (cuts b g (w+1+p):ℝ) - cuts b g (w+p)
    have h : uw b g r k w z = uw b g r k (w+1) z := by
      unfold uw
      dsimp only
      dsimp only [p] at hl hu
      split_ifs <;> grind
    rw [h,he,sub_self,sub_self,norm_zero]
  have hx : (cuts b g (w+b^(rootLen b-g)*z):ℝ)+1 ≤ cuts b g (w+1+b^(rootLen b-g)*z) := by
    exact_mod_cast ht
  unfold uw
  dsimp only
  split_ifs <;> simp <;> linarith

end Cost
end
end AuxNiceness.C3

/- TelescopeS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
theorem variation_total {b g Y : ℕ} (hb : 1 < b) (hy : Y ≤ b^(rootLen b-g))
    (B r : ℕ) (k : Key) :
    let P := b^(rootLen b-g)
    ∑ z ∈ range B, variation P Y (fun w => uw b g r k w z) ≤ 2*(cuts b g (P*(B+1)):ℝ) := by
  let P := b^(rootLen b-g)
  let V := fun z => (cuts b g (P*z):ℝ)
  have hv (z : ℕ) : variation P Y (fun w => uw b g r k w z) ≤ V (z+2)-V z := by
    let W := fun w => (cuts b g (w+P*z):ℝ)
    apply le_trans (b:=∑ i ∈ range (P+Y), (W (i+1)-W i))
    · exact sum_le_sum fun w _ => weight_step hb g r k w z
    rw [sum_range_sub]
    have he : W 0=V z := by simp [W,V]
    rw [he]
    apply sub_le_sub _ le_rfl
    apply Nat.cast_le.mpr
    apply cuts_mono hb
    rw [mul_add];change Y ≤ P at hy;omega
  have h := sum_le_sum (s:=range B) (fun z _ => hv z)
  apply h.trans
  have he (z : ℕ) : V (z+2)-V z = (V (z+1+1)-V (z+1))+(V (z+1)-V z) := by ring
  simp only [he,sum_add_distrib]
  rw [sum_range_sub (fun i => V (i+1)),sum_range_sub V]
  have hm : V B ≤ V (B+1) := Nat.cast_le.mpr (cuts_mono hb _ (Nat.mul_le_mul_left _ (by omega)))
  have hn (z : ℕ) : 0 ≤ V z := Nat.cast_nonneg _
  change _ ≤ 2*V (B+1)
  linarith only [hm,hn 0,hn 1]

theorem cuts_limit {b g : ℕ} (hb : 18 ≤ b) (hg : g ≤ rootLen b) :
    cuts b g (b^(rootLen b-g)*(b^g+1)) ≤ 5*(rootLen b+1)+12*b^(rootLen b-g) := by
  let N := b^rootLen b
  let P := b^(rootLen b-g)
  have h₁ : P*b^g=N := by unfold P N;rw [← pow_add,Nat.sub_add_cancel hg]
  have hn : P ≤ N := Nat.pow_le_pow_right (by omega) (by omega)
  have ht : 2*N < b^(rootLen b+1) := by rw [pow_succ,mul_comm _ b];exact Nat.mul_lt_mul_of_pos_right (by omega) (by unfold N;positivity)
  have hl (e : ℕ) (he : 0 < e) : len b ((2*N)^e) ≤ (rootLen b+1)*e := by
    apply digits_short (by omega)
    rw [pow_mul];exact Nat.pow_lt_pow_left ht (by omega)
  have hs : (2*N)^2 / b^(rootLen b+g) = 4*P := by
    rw [pow_add,show (2*N)^2=4*P*(b^rootLen b*b^g) by change _=4*P*(N*b^g);rw [← h₁];ring]
    exact Nat.mul_div_cancel _ (by positivity)
  have hc : (2*N)^3 / b^(2*rootLen b+g) = 8*P := by
    rw [pow_add,show 2*rootLen b=rootLen b*2 by ring,pow_mul,
      show (2*N)^3=8*P*((b^rootLen b)^2*b^g) by change _=8*P*(N^2*b^g);rw [← h₁];ring]
    exact Nat.mul_div_cancel _ (by positivity)
  have hn' : P*(b^g+1) ≤ 2*N := by rw [mul_add,h₁,mul_one];omega
  apply (cuts_mono (by omega) g hn').trans
  unfold cuts
  rw [hs,hc]
  change _ ≤ 5*(rootLen b+1)+12*P
  have := hl 2 (by decide)
  have := hl 3 (by decide)
  omega

end Cost
end
end AuxNiceness.C3

/- FinalS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
open Real

def shiftLoss (b g Y : ℕ) :=
  (b:ℝ)^g*(6*Y)+3*Y*(2*(5*((rootLen b:ℝ)+1)+12*b^(rootLen b-g)))

theorem shift_bound {b g v Y : ℕ} (H : GuardBounds b g v) (hy : Y ≤ b^(rootLen b-g))
    (r : ℕ) (k : Key) :
    cost (b^(rootLen b-g)) (b^g) Y (uw b g r k) ≤ shiftLoss b g Y := by
  have hb := H.base
  have hg := H.gap
  have h := variation_total (by omega : 1 < b) hy (b^g) r k
  have hh := cuts_limit H.base (by omega : g ≤ rootLen b)
  unfold cost shiftLoss
  rw [sum_add_distrib,sum_const,card_range,nsmul_eq_mul,Nat.cast_pow,← mul_sum,← mul_sum,
    ← mul_assoc (3:ℝ)]
  refine add_le_add le_rfl (mul_le_mul_of_nonneg_left (h.trans ?_) (by positivity))
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  exact_mod_cast hh

def momentTarget (b g v Q Y : ℕ) (d : ℝ) :=
  let P := b^(rootLen b-g)
  let B := b^g
  ∀ k ∈ keys b, fourth P B Y (fun w y z => valueS b g v Q k (w+y) z) ≤
    P*(B*B:ℝ)*Y^2*d^4

theorem square_of_moment {b g v Q Y : ℕ} (H : GuardBounds b g v) (hy : 0 < Y)
    (hu : Y ≤ b^(rootLen b-g)) {d : ℝ} (hd : 0 ≤ d)
    (hm : momentTarget b g v Q Y d)
    (hs : (b:ℝ)^(rootLen b-g)*b^g*d + shiftLoss b g Y ≤ exp (-9*(b:ℝ))*(A b).card) :
    (∑ n ∈ Jset b g v, projected (squareP b g v) (lam b g v Q n) (remTerm b g v Q n)) -
      err b ≤ ((X₁set b g).card:ℝ) := by
  apply square_by_inventory H
  intro k hk
  rw [weighted_sum H]
  apply le_trans (sum_cap _ _ (C:=exp (-9*(b:ℝ))*(A b).card) ?_) ?_
  swap
  · rw [card_range,mul_assoc]
    exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.sub_le _ _)) (by positivity)
  intro r _
  have ha : ∀ x, ‖lw b g r k x‖ ≤ 1 := by intro x;unfold lw;split <;> simp
  have hz : ∀ x z, ‖uw b g r k x z‖ ≤ 1 := by intro x z;unfold uw;dsimp only;split <;> simp
  have hf : ∀ x z, ‖valueS b g v Q k x z‖ ≤ 3 := by
    intro x z
    unfold valueS sampleSet
    exact table_bound H Q _ _ _ _ _ _
  apply (comparison_reduction _ _ _ _ _ _ ha hz hf hy hd (hm k hk)).trans
  rw [Nat.cast_pow,Nat.cast_pow]
  exact (add_le_add le_rfl (shift_bound H hu r k)).trans hs

end Cost
end
end AuxNiceness.C3

/- PopS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
open Real
theorem root_population {b s G : ℕ} (he : b=2^s) (hs : 10*G ≤ s)
    (hg : 48000 ≤ G) (ha : ¬ 4 ∣ s) :
    (b:ℝ)^rootLen b ≤ 2*b^2*((A b).card:ℝ) := by
  obtain ⟨B,h₁,h₂,_⟩ := canonical_estimates he hs hg ha
  have C : Cover b B := ⟨h₁,h₂⟩
  obtain ⟨a,h⟩ := allowed_nonempty he (by omega)
  obtain ⟨hb,hl,_,_,hc,_,hf⟩ := h₁ a h
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hm := (B a).population (hb.trans he) (by omega)
    (by unfold rootLen at hl;omega) (hc.trans (by rw [hb])) hf
  rw [hl,hb] at hm
  have h' := (Nat.le_mul_of_pos_right _ (by positivity : 0 < 2^(s/3))).trans hm
  rw [← C.size]
  apply le_trans _ (mul_le_mul_of_nonneg_left
    (single_le_sum (f:=fun i => ((B i).indices.card:ℝ)) (fun _ _ => Nat.cast_nonneg _) h)
      (by positivity : 0 ≤ 2*(b:ℝ)^2))
  exact_mod_cast h'

theorem exp_room {b : ℕ} (hb : 300 ≤ b) : 218*(b:ℝ)^2 ≤ exp b := by
  have h : (300:ℝ) ≤ b := by exact_mod_cast hb
  have hh : (b:ℝ)/4 ≤ exp ((b:ℝ)/4) := by linarith only [add_one_le_exp ((b:ℝ)/4)]
  have ht := pow_le_pow_left₀ (by positivity) hh 4
  rw [← exp_nat_mul,show ((4:ℕ):ℝ)*(b/4)=(b:ℝ) by push_cast;ring] at ht
  apply le_trans _ ht
  have he : 55808 ≤ (b:ℝ)^2 := by nlinarith
  linarith only [mul_le_mul_of_nonneg_right he (sq_nonneg (b:ℝ))]

theorem normalize {b : ℕ} (hb : 300 ≤ b)
    (hc : (b:ℝ)^rootLen b ≤ 2*b^2*((A b).card:ℝ)) :
    109*(b:ℝ)^rootLen b*exp (-10*(b:ℝ)) ≤ exp (-9*(b:ℝ))*(A b).card := by
  have h : 109*(b:ℝ)^rootLen b ≤ exp b*(A b).card := by
    linarith only [hc,mul_le_mul_of_nonneg_right (exp_room hb)
      (Nat.cast_nonneg (α:=ℝ) (A b).card)]
  apply (mul_le_mul_of_nonneg_right h (exp_pos _).le).trans
  rw [mul_right_comm,← exp_add,show (b:ℝ)+ -10*b= -9*b by ring]

end Cost
end
end AuxNiceness.C3

/- WindowS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
open Real
def shiftWindow (b g : ℕ) := ⌊(b:ℝ)^g * exp (-40*(b:ℝ))⌋₊

theorem window_size {s b G : ℕ} (he : b=2^s) (hs : 10*G ≤ s) (hg : 48000 ≤ G) :
    0 < shiftWindow b (gapFor b s G) ∧
    shiftWindow b (gapFor b s G) ≤ b^(rootLen b-gapFor b s G) := by
  let g := gapFor b s G
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 0 < b := by omega
  have hl : exp (40*(b:ℝ)) ≤ (b:ℝ)^g := by
    apply le_trans (b:=exp (240*(b:ℝ))) (exp_le_exp.mpr (by linarith))
    apply (cutoff_bottom b).trans
    have hr : 1 ≤ cutoff b 10 := by
      exact_mod_cast (one_le_exp (by positivity : 0 ≤ 240*(b:ℝ))).trans (cutoff_bottom b)
    have hv : extraFor b s ≤ g := Nat.mul_le_mul_right _ (by omega : 2000 ≤ G)
    have hd := (window_growth he (by omega) hg).1
    have hh : cutoff b 10 ≤ cutoff b 10 ^ 5 := by
      simpa using (Nat.pow_le_pow_right hr (by decide : 1 ≤ 5))
    exact_mod_cast hh.trans (hd.trans (Nat.pow_le_pow_right hb hv))
  constructor
  · apply Nat.le_floor
    rw [neg_mul,exp_neg,← div_eq_mul_inv,Nat.cast_one]
    exact (one_le_div (exp_pos _)).mpr hl
  · have hf : shiftWindow b g ≤ b^g := by
      apply Nat.cast_le (α:=ℝ) |>.mp
      rw [Nat.cast_pow]
      exact (Nat.floor_le (by positivity : 0 ≤ (b:ℝ)^g * exp (-40*(b:ℝ)))).trans
        (mul_le_of_le_one_right (by positivity) (exp_le_one_iff.mpr (by linarith)))
    have hw := (parameter_room he hs hg).2
    exact hf.trans (Nat.pow_le_pow_right hb (by unfold g;omega))

theorem shift_budget {b g : ℕ} (hb : 300 ≤ b) (hg : 2*g ≤ rootLen b)
    (hc : (b:ℝ)^rootLen b ≤ 2*b^2*((A b).card:ℝ)) :
    (b:ℝ)^(rootLen b-g)*b^g*exp (-10*(b:ℝ)) + shiftLoss b g (shiftWindow b g) ≤
      exp (-9*(b:ℝ))*(A b).card := by
  let P := (b:ℝ)^(rootLen b-g)
  let B := (b:ℝ)^g
  let Y := (shiftWindow b g:ℝ)
  have h₁ : B ≤ P := by unfold B P;exact_mod_cast (Nat.pow_le_pow_right (by omega : 0 < b)
    (by omega : g ≤ rootLen b-g))
  have h₂ : (rootLen b:ℝ)+1 ≤ P := by
    have h : rootLen b+1 ≤ b := by unfold rootLen;omega
    have h' : b ≤ b^(rootLen b-g) := by
      simpa using (Nat.pow_le_pow_right (by omega : 0 < b)
        (by unfold rootLen at *;omega : 1 ≤ rootLen b-g))
    unfold P;exact_mod_cast h.trans h'
  have hy : Y ≤ B*exp (-10*(b:ℝ)) := by
    apply (Nat.floor_le (by positivity : 0 ≤ (b:ℝ)^g*exp (-40*(b:ℝ)))).trans
    exact mul_le_mul_of_nonneg_left (exp_le_exp.mpr (by linarith)) (by positivity)
  have he : P*B=(b:ℝ)^rootLen b := by
    unfold P B;rw [← pow_add,Nat.sub_add_cancel (by omega)]
  have hn := normalize hb hc
  rw [← he] at hn
  apply le_trans _ hn
  unfold shiftLoss
  change P*B*_ + (B*(6*Y)+3*Y*(2*(5*((rootLen b:ℝ)+1)+12*P))) ≤ _
  have hp : 0 ≤ P := by unfold P;positivity
  have hz : 0 ≤ Y := by unfold Y;positivity
  linarith only [mul_le_mul_of_nonneg_right h₁ hz,mul_le_mul_of_nonneg_right h₂ hz,
    mul_le_mul_of_nonneg_left hy hp]

end Cost
end
end AuxNiceness.C3

/- InterceptS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open InjectiveSample
open Real

theorem actual_major {s b G : ℕ} (he : b=2^s) (hs : 20 ≤ s) (hg : 48000 ≤ G)
    (k : Key) :
    let g := gapFor b s G
    let v := extraFor b s
    let R := cutoff b 10
    let U := b^(2*(g-v))
    let F := table b g v R [] [] (k.1.toList ++ k.2.toList)
    ∑ h ∈ majors (b^(2*g)) R, ‖gridCoeff (b^v) U (b^(2*g)) h (residual b R U F)‖ ≤
      exp (-180*(b:ℝ)) := by
  have hv : extraFor b s ≤ gapFor b s G := Nat.mul_le_mul_right _ (by omega : 2000 ≤ G)
  have eq : b^(2*gapFor b s G) =
      b^extraFor b s*b^extraFor b s*b^(2*(gapFor b s G-extraFor b s)) := by
    rw [← pow_add,← pow_add];congr 1;omega
  dsimp only
  rw [eq]
  apply major_exponential he hs hg
  exact fun _ _ _ _ _ _ => table_unit _ _ _ _ _ _ _ _ _ _

theorem translated_square {P K : ℕ} (hp : 0 < P) (hd : K ∣ P) (w y z : ℕ) :
    (w+y+P*z)^2/P%K =
      ((w^2+2*w*y+y^2)/P + 2*(w%K)*z + 2*z*y)%K := by
  rw [square_lift hp hd,show (w+y)^2=w^2+2*w*y+y^2 by ring,
    show 2*(w+y)*z=2*w*z+2*z*y by ring,← add_assoc]
  have h : Nat.ModEq K w (w%K) := (Nat.mod_mod _ _).symm
  exact (((h.mul_left 2).mul_right z).add_left _).add_right _

theorem central_shift {b s G : ℕ} (he : b=2^s) (hs : 20*G ≤ s)
    (w y z : ℕ) :
    let g := gapFor b s G
    let P := b^(rootLen b-g)
    let K := b^(2*g)
    central b g (w+y+P*z) = ((w^2+2*w*y+y^2)/P+2*(w%K)*z+2*z*y)%K := by
  have hb : 0 < b := he.symm ▸ pow_pos (by decide : 0 < (2:ℕ)) _
  have h := (Nat.mul_le_mul_right (b/s) hs).trans (Nat.mul_div_le b s)
  rw [mul_assoc] at h
  apply translated_square (by positivity)
  exact pow_dvd_pow b (by unfold rootLen gapFor;omega)

end Cost
end
end AuxNiceness.C3

/- ResultS -/
namespace AuxNiceness.C3
open Finset
noncomputable section
namespace Cost
open Real

def squareMoment (b g v : ℕ) :=
  momentTarget b g v (cutoff b 10) (shiftWindow b g) (exp (-10*(b:ℝ)))

def squareComparison (b g v : ℕ) :=
  (∑ n ∈ Jset b g v, projected (squareP b g v) (lam b g v (cutoff b 10) n)
      (remTerm b g v (cutoff b 10) n)) - err b ≤ ((X₁set b g).card:ℝ)

theorem square_reduction {s b G : ℕ} (he : b=2^s) (hs : 10*G ≤ s)
    (hg : 48000 ≤ G) (ha : ¬ 4 ∣ s)
    (hm : squareMoment b (gapFor b s G) (extraFor b s)) :
    squareComparison b (gapFor b s G) (extraFor b s) := by
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  obtain ⟨hy,hu⟩ := window_size he hs hg
  exact square_of_moment (guard_bounds he hs hg ha) hy hu (exp_pos _).le hm
    (shift_budget (by omega) (parameter_room he hs hg).2 (root_population he hs hg ha))

theorem comparisons_reduction {G : ℕ} (hg : 603536 ≤ G) :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
      let g := gapFor b s G
      let v := extraFor b s
      squareMoment b g v →
      cubeP b g * (X₁set b g).card - err b ≤ ((Xset b).card:ℝ) →
      Comparisons b g v (lam b g v (cutoff b 10)) (remTerm b g v (cutoff b 10)) := by
  obtain ⟨i,hi⟩ := section_five (G:=G) (D:=10) (by omega) (by unfold blocks;omega)
  refine ⟨i+10*G,?_⟩
  intro s hs ha b he g v hm hc
  exact (hi s (by omega) ha b he).2.2 ⟨square_reduction he (by omega) (by omega) ha hm,hc⟩

end Cost
end
end AuxNiceness.C3




























































































