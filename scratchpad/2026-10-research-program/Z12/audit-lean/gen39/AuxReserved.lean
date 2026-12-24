import AuxAvoidance

/- RowR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
def chargeR (b t Q : ℕ) (D : Finset ℕ) :=
  ∑ x ∈ phases b Q, rationalMean b x.1 x.2 t D
def tailR (b t Q : ℕ) (D : Finset ℕ) (M : ℕ) :=
  ∑ x ∈ phases b Q, point x.2 (x.1*M) * (starRingEnd ℂ) (coeff b t D x)

theorem tailR_le (b t Q : ℕ) (D : Finset ℕ) (M : ℕ) :
    ‖tailR b t Q D M‖ ≤ chargeR b t Q D := by
  unfold tailR chargeR
  apply (norm_sum_le _ _).trans
  apply sum_le_sum;intro x _
  rw [norm_mul,point_unit,one_mul,Complex.norm_conj]
  simp [coeff,rationalMean]

theorem projectR {b t : ℕ} (hb : 0 < b) {D : Finset ℕ} (hs : D ⊆ range b)
    (ht : t ≤ D.card) (Q M : ℕ) :
    project b Q (b^t) (row b t D) M =
    (fill b D.card t:ℂ) * (1 + tailR b t Q D M) := by
  unfold project
  rw [main_component hb _ _ hs]
  simp only [other_component M ht,← mul_sum,mul_add,mul_one]
  rfl

def clippedR (b t Q : ℕ) (D : Finset ℕ) : ℕ → ℂ :=
  if t ≤ D.card ∧ fill b D.card t * chargeR b t Q D ≤ 1 then row b t D else fun _ => 0

theorem clip_boundR {b : ℕ} (hb : 0 < b) {D : Finset ℕ} (hs : D ⊆ range b)
    (t Q M : ℕ) : ‖project b Q (b^t) (clippedR b t Q D) M‖ ≤ 2 := by
  unfold clippedR
  split
  next h =>
    have hp := fill_nonneg b D.card t
    rw [projectR hb hs h.1,norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg hp]
    apply (mul_le_mul_of_nonneg_left (norm_add_le _ _) hp).trans
    rw [norm_one,mul_add,mul_one]
    have hl := (mul_le_mul_of_nonneg_left (tailR_le b t Q D M) hp).trans h.2
    linarith only [hl,fill_le_one t hb ((card_le_card hs).trans (card_range b).le)]
  next => simp [project,component]

def guardR (Z : Finset ℕ) (b g v Q : ℕ) (W : List ℕ) : ℕ → ℂ :=
  if W.Nodup ∧ Z ⊆ unused b W then clippedR b (2*(g-v)) Q (unused b W \ Z)
  else fun _ => 0

theorem guard_zeroR (Z : Finset ℕ) {b g v n : ℕ} (ha : n ∈ A b) (hn : n ∉ Jset b g v) (Q : ℕ) :
    guardR Z b g v Q (guards b n g v) = fun _ => 0 := by
  exact ite_eq_right (fun h => hn (mem_filter.mpr ⟨ha,h.1⟩))

theorem guard_permR (Z : Finset ℕ) {b g v n : ℕ} (_ha : n ∈ A b) (Q : ℕ)
    {W : List ℕ} (hw : W.Perm (guards b n g v)) :
    guardR Z b g v Q W = guardR Z b g v Q (guards b n g v) := by
  have he : W.toFinset = (guards b n g v).toFinset := by ext;simp only [List.mem_toFinset,hw.mem_iff]
  simp only [guardR,hw.nodup_iff,unused,he]
  by_cases hz : (guards b n g v).Nodup ∧ Z ⊆ range b \ (guards b n g v).toFinset <;> simp [hz]
end Cost
end
end AuxNiceness.C3


/- TableR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def tableR (Z : Finset ℕ) (b g v Q : ℕ) (lo hi tail : List ℕ) (i j : ℕ) :=
  guardR Z b g v Q (frame b v lo hi tail i j)

theorem table_unitR (Z : Finset ℕ) (b g v Q : ℕ) (lo hi tail : List ℕ) (i j m : ℕ) :
    ‖tableR Z b g v Q lo hi tail i j m‖ ≤ 1 := by
  unfold tableR guardR
  split
  · unfold clippedR
    split
    · unfold row test;split <;> simp
    · simp
  · simp

theorem table_boundR (Z : Finset ℕ) {b g v : ℕ} (H : GuardBounds b g v) (Q : ℕ)
    (lo hi tail : List ℕ) (i j m : ℕ) :
    ‖residual b Q (b^(2*(g-v))) (tableR Z b g v Q lo hi tail) i j m‖ ≤ 3 := by
  unfold residual
  apply (norm_sub_le _ _).trans
  rw [show (3:ℝ)=1+2 by norm_num]
  apply add_le_add (table_unitR Z _ _ _ _ _ _ _ _ _ _)
  unfold tableR guardR
  split
  · exact clip_boundR (by have := H.base;omega) (sdiff_subset.trans sdiff_subset) _ _ _
  · simp [project,component]

def sampleGridR (Z : Finset ℕ) (b g v Q n : ℕ) :=
  residual b Q (b^(2*(g-v))) (tableR Z b g v Q (lowerWord b g n) (upperWord b g n) (rest b n g))
    (lowerEnd b g v n) (upperEnd b g v n) (middle b g v n)

def sampleSetR (Z : Finset ℕ) (b g v Q n : ℕ) (L U : Finset ℕ) :=
  residual b Q (b^(2*(g-v))) (tableR Z b g v Q [] [] (L.toList ++ U.toList))
    (lowerEnd b g v n) (upperEnd b g v n) (middle b g v n)

theorem sample_eqR (Z : Finset ℕ) {b g v n : ℕ} (H : GuardBounds b g v) (ha : n ∈ A b)
    (Q : ℕ) {L U : Finset ℕ} (hl : inventory b (bottomSide b g n) L)
    (hu : inventory b (topSide b g n) U) :
    sampleSetR Z b g v Q n L U = sampleGridR Z b g v Q n := by
  have h := sides H ha
  have hp := ((inventory_perm hl).append (inventory_perm hu)).append_left
    (([]++lowDigits b (lowerEnd b g v n) v) ++ (lowDigits b (upperEnd b g v n) v++[]))
  unfold sampleSetR sampleGridR residual tableR
  rw [guard_permR Z (W:=frame b v [] [] (L.toList ++ U.toList) (lowerEnd b g v n) (upperEnd b g v n)) ha Q (hp.trans h),frame_eq H ha]

def groupSumR (Z : Finset ℕ) (b g v Q : ℕ) (k : Key) :=
  ∑ n ∈ (A b).filter (fun n => matchesKey b g n k), sampleSetR Z b g v Q n k.1 k.2

theorem inventory_groupsR (Z : Finset ℕ) {b g v : ℕ} (H : GuardBounds b g v) (Q : ℕ) :
    ∑ k ∈ keys b, groupSumR Z b g v Q k = ∑ n ∈ A b, sampleGridR Z b g v Q n := by
  unfold groupSumR
  simp only [sum_filter]
  rw [sum_comm]
  apply sum_congr rfl;intro n ha
  by_cases h : ∃ k ∈ keys b, matchesKey b g n k
  · obtain ⟨k,hk,hm⟩ := h
    rw [sum_eq_single_of_mem k hk,ite_eq_left hm,sample_eqR Z H ha Q hm.1 hm.2]
    intro j _ hj
    apply ite_eq_right
    intro ht
    exact hj (Prod.ext (ht.1.2.2.symm.trans hm.1.2.2) (ht.2.2.2.symm.trans hm.2.2.2))
  have he : n ∉ Jset b g v := fun hn => h (covers H hn)
  rw [sum_eq_zero (fun k hk => ite_eq_right (show ¬ matchesKey b g n k from fun ht => h ⟨k,hk,ht⟩))]
  unfold sampleGridR residual tableR
  rw [frame_eq H ha,guard_zeroR Z ha he]
  simp [project,component]

theorem square_by_inventoryR (Z : Finset ℕ) {b g v : ℕ} (H : GuardBounds b g v) (Q : ℕ)
    (h : ∀ k ∈ keys b, ‖groupSumR Z b g v Q k‖ ≤ (b:ℝ)*exp (-9*(b:ℝ))*(A b).card) :
    ‖∑ n ∈ A b, sampleGridR Z b g v Q n‖ ≤ err b := by
  rw [← inventory_groupsR Z H Q]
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

def valueSR (Z : Finset ℕ) (b g v Q : ℕ) (k : Key) (x z : ℕ) :=
  sampleSetR Z b g v Q (x+b^(rootLen b-g)*z) k.1 k.2

def termR (Z : Finset ℕ) (b g v Q : ℕ) (k : Key) (n : ℕ) : ℂ :=
  if len b (n^2)+len b (n^3)=b ∧ DigitSumOK b 2 3 n ∧ matchesKey b g n k
    then sampleSetR Z b g v Q n k.1 k.2 else 0

theorem term_eqR (Z : Finset ℕ) {b : ℕ} (hb : 1 < b) (g v Q : ℕ) (k : Key) (x z : ℕ) :
    termR Z b g v Q k (x+b^(rootLen b-g)*z) =
    ∑ r ∈ range (b-1), lw b g r k x * (uw b g r k x z * valueSR Z b g v Q k x z) := by
  rw [sum_eq_single_of_mem (x%(b-1)) (mem_range.mpr (Nat.mod_lt _ (by omega)))]
  · unfold termR matchesKey lw uw valueSR
    simp only [bottom_period hb,sum_period b x,true_and]
    split_ifs <;> simp_all
  intro r _ hr
  simp [lw,Ne.symm hr]

theorem weighted_sumR (Z : Finset ℕ) {b g v : ℕ} (H : GuardBounds b g v) (Q : ℕ) (k : Key) :
    groupSumR Z b g v Q k = ∑ r ∈ range (b-1),
      original (b^(rootLen b-g)) (b^g) (lw b g r k) (uw b g r k) (valueSR Z b g v Q k) := by
  have hb := H.base
  have hg := H.gap
  have he : groupSumR Z b g v Q k = ∑ n ∈ range (b^rootBound b 2 3), termR Z b g v Q k n := by
    unfold groupSumR A sieveRoots lengthRoots
    simp only [filter_filter,sum_filter,termR,and_assoc]
  rw [he,show rootBound b 2 3=rootLen b by unfold rootLen rootBound;omega,
    show b^rootLen b=b^(rootLen b-g)*b^g by rw [← pow_add,Nat.sub_add_cancel (by omega)],
    complex_blocks]
  unfold original
  rw [sum_comm (s:=range (b-1))]
  apply sum_congr rfl;intro z _
  rw [sum_comm (s:=range (b-1))]
  apply sum_congr rfl;intro x _
  rw [Nat.add_comm _ x,term_eqR Z (by omega)]

def momentTargetR (Z : Finset ℕ) (b g v Q Y : ℕ) (d : ℝ) :=
  let P := b^(rootLen b-g)
  let B := b^g
  ∀ k ∈ keys b, fourth P B Y (fun w y z => valueSR Z b g v Q k (w+y) z) ≤
    P*(B*B:ℝ)*Y^2*d^4

theorem square_of_momentR (Z : Finset ℕ) {b g v Q Y : ℕ} (H : GuardBounds b g v) (hy : 0 < Y)
    (hu : Y ≤ b^(rootLen b-g)) {d : ℝ} (hd : 0 ≤ d)
    (hm : momentTargetR Z b g v Q Y d)
    (hs : (b:ℝ)^(rootLen b-g)*b^g*d + shiftLoss b g Y ≤ exp (-9*(b:ℝ))*(A b).card) :
    ‖∑ n ∈ A b, sampleGridR Z b g v Q n‖ ≤ err b := by
  apply square_by_inventoryR Z H
  intro k hk
  rw [weighted_sumR Z H]
  apply le_trans (sum_cap _ _ (C:=exp (-9*(b:ℝ))*(A b).card) ?_) ?_
  swap
  · rw [card_range,mul_assoc]
    exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.sub_le _ _)) (by positivity)
  intro r _
  have ha : ∀ x, ‖lw b g r k x‖ ≤ 1 := by intro x;unfold lw;split <;> simp
  have hz : ∀ x z, ‖uw b g r k x z‖ ≤ 1 := by intro x z;unfold uw;dsimp only;split <;> simp
  have hf : ∀ x z, ‖valueSR Z b g v Q k x z‖ ≤ 3 := by
    intro x z
    unfold valueSR sampleSetR
    exact table_boundR Z H Q _ _ _ _ _ _
  apply (comparison_reduction _ _ _ _ _ _ ha hz hf hy hd (hm k hk)).trans
  rw [Nat.cast_pow,Nat.cast_pow]
  exact (add_le_add le_rfl (shift_bound H hu r k)).trans hs

theorem actual_majorR (Z : Finset ℕ) {s b G : ℕ} (he : b=2^s) (hs : 20 ≤ s) (hg : 48000 ≤ G)
    (k : Key) :
    let g := gapFor b s G
    let v := extraFor b s
    let R := cutoff b 10
    let U := b^(2*(g-v))
    let F := tableR Z b g v R [] [] (k.1.toList ++ k.2.toList)
    ∑ h ∈ majors (b^(2*g)) R, ‖gridCoeff (b^v) U (b^(2*g)) h (residual b R U F)‖ ≤
      exp (-180*(b:ℝ)) := by
  have hv : extraFor b s ≤ gapFor b s G := Nat.mul_le_mul_right _ (by omega : 2000 ≤ G)
  have eq : b^(2*gapFor b s G) =
      b^extraFor b s*b^extraFor b s*b^(2*(gapFor b s G-extraFor b s)) := by
    rw [← pow_add,← pow_add];congr 1;omega
  dsimp only
  rw [eq]
  apply major_exponential he hs hg
  exact fun _ _ _ _ _ _ => table_unitR Z _ _ _ _ _ _ _ _ _ _

def squareMomentR (Z : Finset ℕ) (b g v : ℕ) :=
  momentTargetR Z b g v (cutoff b 10) (shiftWindow b g) (exp (-10*(b:ℝ)))

def squareComparisonR (Z : Finset ℕ) (b g v : ℕ) :=
  ‖∑ n ∈ A b, sampleGridR Z b g v (cutoff b 10) n‖ ≤ err b

theorem square_reductionR (Z : Finset ℕ) {s b G : ℕ} (he : b=2^s) (hs : 10*G ≤ s)
    (hg : 48000 ≤ G) (ha : ¬ 4 ∣ s)
    (hm : squareMomentR Z b (gapFor b s G) (extraFor b s)) :
    squareComparisonR Z b (gapFor b s G) (extraFor b s) := by
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  obtain ⟨hy,hu⟩ := window_size he hs hg
  exact square_of_momentR Z (guard_bounds he hs hg ha) hy hu (exp_pos _).le hm
    (shift_budget (by omega) (parameter_room he hs hg).2 (root_population he hs hg ha))
end Cost
end
end AuxNiceness.C3

/- ArithmeticR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def profileR (Z : Finset ℕ) (b g v Q : ℕ) (k : Key) (n : ℕ) :=
  residual b Q (b^(2*(g-v))) (tableR Z b g v Q [] [] (k.1.toList ++ k.2.toList))
    (n%b^v) (n/b^(v+2*(g-v))) (n/b^v%b^(2*(g-v)))

theorem profile_actualR (Z : Finset ℕ) {b g v : ℕ} (H : GuardBounds b g v) (Q : ℕ) (k : Key) (x z : ℕ) :
    valueSR Z b g v Q k x z =
      profileR Z b g v Q k ((x+b^(rootLen b-g)*z)^2/b^(rootLen b-g)%b^(2*g)) := by
  have hv := H.shift
  have hg := H.gap
  have he (n : ℕ) : middle b g v n = central b g n / b^v % b^(2*(g-v)) := by
    rw [middle,central,show rootLen b-(g-v) = rootLen b-g+v by omega,
      pow_add,← Nat.div_div_eq_div_mul,show 2*g=v+(2*(g-v)+v) by omega,
      pow_add b v,Nat.mod_mul_right_div_self,pow_add,Nat.mod_mul_right_mod]
  rw [valueSR,sampleSetR,he];rfl

def gridMomentR (Z : Finset ℕ) (b g v : ℕ) :=
  let B := b^g
  let K := b^(2*g)
  let Y := shiftWindow b g
  ∀ k ∈ keys b, avgGrid K (K^6) B Y (profileR Z b g v (cutoff b 10) k) ≤
    (B:ℝ)*B*(Y^2 * Real.exp (-10*(b:ℝ))^4/2)

theorem moment_from_gridR (Z : Finset ℕ) {s b G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s) (hg : 48000 ≤ G)
    (ha : ¬ 4 ∣ s) (h : gridMomentR Z b (gapFor b s G) (extraFor b s)) :
    squareMomentR Z b (gapFor b s G) (extraFor b s) := by
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have H := guard_bounds he (by omega) hg ha
  obtain ⟨hk,hw,hp,hy,ht⟩ := mesh_scales he hs hg
  let g := gapFor b s G
  let v := extraFor b s
  let K := b^(2*g)
  let B := b^g
  let Y := shiftWindow b g
  let W := b^(rootLen b-15*g)
  intro k hkey
  let f := profileR Z b g v (cutoff b 10) k
  have hf : ∀ i, ‖f i‖ ≤ 3 := fun _ => table_boundR Z H _ _ _ _ _ _ _
  have hh := fourth_transfer hk hw hy B f hf
  dsimp only at hh
  rw [← hp] at hh
  simp only [profile_actualR Z H]
  apply hh.trans

  have hl := loss_budget (by omega : 300 ≤ b) ht Y
  have h₁ := add_le_add (h k hkey) (mul_le_mul_of_nonneg_left hl (by positivity : 0 ≤ (B:ℝ)*B))
  apply (mul_le_mul_of_nonneg_left h₁ (by positivity : (0:ℝ) ≤ (b^(rootLen b-g):ℕ))).trans
  apply le_of_eq
  unfold Y B g
  ring

theorem square_from_independent_gridR (Z : Finset ℕ) {s b G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s)
    (hg : 48000 ≤ G) (ha : ¬ 4 ∣ s)
    (h : gridMomentR Z b (gapFor b s G) (extraFor b s)) :
    squareComparisonR Z b (gapFor b s G) (extraFor b s) :=
  square_reductionR Z he (by omega) hg ha (moment_from_gridR Z he hs hg ha h)

theorem profile_coeffR (Z : Finset ℕ) {b g v : ℕ} (hb : 0 < b) (hv : v ≤ g) (Q h : ℕ) (k : Key) :
    dft (b^(2*g)) (profileR Z b g v Q k) h =
    gridCoeff (b^v) (b^(2*(g-v))) (b^(2*g)) h
      (residual b Q (b^(2*(g-v))) (tableR Z b g v Q [] [] (k.1.toList ++ k.2.toList))) := by
  rw [← dft_unpack (by positivity) (by positivity) (by rw [← pow_add,← pow_add];congr 1;omega)]
  unfold profileR unpack
  simp only [pow_add]

theorem actual_trimR (Z : Finset ℕ) {s b G D E : ℕ} (he : b=2^s) (hs : 20 ≤ s) (hg : 48000 ≤ G)
    (hd : 0 < D) (hp : 0 < E) (hl : E < D) (k : Key) (x : ℕ) :
    let K := b^(2*gapFor b s G)
    let R := cutoff b 10
    let f := profileR Z b (gapFor b s G) (extraFor b s) R k
    ‖filtered (D*K) (K*E) (liftStep D K f) x - minorPoly D K (K*E) R f x‖ ≤
      (2*(E:ℝ)+1)*Real.exp (-180*(b:ℝ)) := by
  have hb : 0 < b := he.symm ▸ pow_pos (by decide : 0 < (2:ℕ)) _
  have hv : extraFor b s ≤ gapFor b s G := Nat.mul_le_mul_right _ (by omega : 2000 ≤ G)
  apply (trim_error (by positivity) hd (by rw [mul_comm D];gcongr)
    (by positivity) _ _ _).trans
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  simp only [profile_coeffR Z hb hv]
  exact actual_majorR Z he hs hg k

def cleanR (Z : Finset ℕ) (b g v : ℕ) (k : Key) :=
  let K := b^(2*g)
  minorPoly (K^6) K (K*(widthI b)^2) (cutoff b 10) (profileR Z b g v (cutoff b 10) k)

def minorMomentR (Z : Finset ℕ) (b g v : ℕ) :=
  let B := b^g
  let K := b^(2*g)
  let Y := shiftWindow b g
  ∀ k ∈ keys b, spectralGrid K (K^6) B Y (cleanR Z b g v k) ≤
    (B:ℝ)*B*(Y^2 * Real.exp (-10*(b:ℝ))^4/4)

theorem clean_approxR (Z : Finset ℕ) {s b G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s) (hg : 48000 ≤ G)
    (ha : ¬ 4 ∣ s) (k : Key) :
    let g := gapFor b s G
    let v := extraFor b s
    let K := b^(2*g)
    Approx (K^6*K) (liftStep (K^6) K (profileR Z b g v (cutoff b 10) k))
      (cleanR Z b g v k) (589/(widthI b:ℝ)) := by
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  have H := guard_bounds he (by omega) hg ha
  obtain ⟨hk,_,_,_,hd⟩ := mesh_scales he hs hg
  let K := b^(2*gapFor b s G)
  have hk' : 1 ≤ K := by unfold K;omega
  have hu : Real.exp (240*(b:ℝ)) ≤ (K^6:ℕ) := by
    apply hd.trans
    exact_mod_cast (show K ≤ K^6 by simpa using Nat.pow_le_pow_right hk' (by decide : 1 ≤ 6))
  obtain ⟨hp,hl,hr⟩ := width_room (by omega : 300 ≤ b) hu
  exact approx_trim (by omega : 0 < K) hp hl _ (fun _ => table_boundR Z H _ _ _ _ _ _ _)
    (fun x => (actual_trimR Z he (by omega) hg (by omega : 0 < K^6) (by positivity) hl k x).trans hr)

theorem grid_from_minorR (Z : Finset ℕ) {s b G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s) (hg : 48000 ≤ G)
    (ha : ¬ 4 ∣ s) (h : minorMomentR Z b (gapFor b s G) (extraFor b s)) :
    gridMomentR Z b (gapFor b s G) (extraFor b s) := by
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 0 < b := by omega
  intro k hk
  let B := b^gapFor b s G
  have he' := perturb_budget (by omega : 300 ≤ b) (shiftWindow b (gapFor b s G))
  apply (grid_transfer (by positivity) (by positivity) (clean_approxR Z he hs hg ha k) _ _).trans
  apply (add_le_add (h k hk) (mul_le_mul_of_nonneg_left he'
    (by positivity : 0 ≤ (B:ℝ)*B))).trans
  exact le_of_eq (by unfold B;ring)

theorem square_from_minorR (Z : Finset ℕ) {s b G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s)
    (hg : 48000 ≤ G) (ha : ¬ 4 ∣ s)
    (h : minorMomentR Z b (gapFor b s G) (extraFor b s)) :
    squareComparisonR Z b (gapFor b s G) (extraFor b s) :=
  square_from_independent_gridR Z he hs hg ha (grid_from_minorR Z he hs hg ha h)

theorem minor_from_costR (Z : Finset ℕ) {s b G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s) (hg : 48000 ≤ G)
    (ha : ¬ 4 ∣ s) (h : minorTarget b (gapFor b s G)) :
    minorMomentR Z b (gapFor b s G) (extraFor b s) := by
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 300 ≤ b := by omega
  have hp : 0 < b := by omega
  have H := guard_bounds he (by omega) hg ha
  obtain ⟨hk,_,_,_,hd⟩ := mesh_scales he hs hg
  obtain ⟨h₁,h₂⟩ := grid_room hb hk hd
  have h₃ := divisor_rate he hb (parameter_room he (by omega) hg).2
  have hB : exp (55*(b:ℝ)) ≤ (b^gapFor b s G:ℕ) := by
    have hv : extraFor b s ≤ gapFor b s G := H.shift
    have hl : 1 ≤ cutoff b 10 := by
      exact_mod_cast (one_le_exp (by positivity : 0 ≤ 240*(b:ℝ))).trans (cutoff_bottom b)
    have hh : cutoff b 10 ≤ cutoff b 10 ^ 5 := by
      simpa using (Nat.pow_le_pow_right hl (by decide : 1 ≤ 5))
    apply le_trans (b:=exp (240*(b:ℝ))) (exp_le_exp.mpr (by linarith))
    exact (cutoff_bottom b).trans (Nat.cast_le.mpr
      (hh.trans ((window_growth he (by omega) hg).1.trans (Nat.pow_le_pow_right hp hv))))
  intro k _
  exact spectral_bound hb (by positivity) (by positivity) hB h₃ h₁ h₂ h
    (f:=profileR Z b (gapFor b s G) (extraFor b s) (cutoff b 10) k)
    (fun _ => table_boundR Z H _ _ _ _ _ _ _) (clean_approxR Z he hs hg ha k).bounded

theorem square_from_costR (Z : Finset ℕ) {s b G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s)
    (hg : 48000 ≤ G) (ha : ¬ 4 ∣ s)
    (h : minorTarget b (gapFor b s G)) :
    squareComparisonR Z b (gapFor b s G) (extraFor b s) :=
  square_from_minorR Z he hs hg ha (minor_from_costR Z he hs hg ha h)

theorem square_arithmeticR (Z : Finset ℕ) {s b G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s)
    (hg : 48000 ≤ G) (ha : ¬ 4 ∣ s) :
    squareComparisonR Z b (gapFor b s G) (extraFor b s) :=
  square_from_costR Z he hs hg ha (minor_estimate he hs hg)
end Cost
end
end AuxNiceness.C3

/- LocalR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
def sqKept (b g : ℕ) (Z : Finset ℕ) :=
  avoiding b (X₁set b g) (fun n => afterSquare b n g) Z

theorem nestedR {b g v n : ℕ} (H : GuardBounds b g v) {Z : Finset ℕ}
    (hn : n ∈ sqKept b g Z) : n ∈ kept b g v Z := by
  obtain ⟨hx,hz⟩ := mem_filter.mp hn
  refine mem_filter.mpr ⟨(counts_nested (v:=v) H.base H.gap).2 hx,?_⟩
  intro d hd
  obtain ⟨ha,hb⟩ := mem_sdiff.mp (hz hd)
  refine mem_sdiff.mpr ⟨ha,fun hm => hb (List.mem_toFinset.mpr ?_)⟩
  exact (square_perm v H.gap).mem_iff.mpr (List.mem_append_left _ (List.mem_toFinset.mp hm))

theorem row_successR {b g v n : ℕ} (H : GuardBounds b g v) {Z : Finset ℕ}
    (hn : n ∈ sqKept b g Z) :
    row b (2*(g-v)) (freeDigits b g v n \ Z) (middle b g v n) = 1 := by
  have hj := (mem_filter.mp (nestedR H hn)).1
  have h := row_exact H hj
  rw [ite_eq_left (mem_filter.mp hn).1] at h
  unfold row test at h ⊢
  split at h
  next he =>
    rw [ite_eq_left (show (lowDigits b (middle b g v n) (2*(g-v))).Nodup ∧
        (lowDigits b (middle b g v n) (2*(g-v))).toFinset ⊆ freeDigits b g v n \ Z from
        ⟨he.1,fun d hd => mem_sdiff.mpr ⟨he.2 hd,fun hz => (mem_sdiff.mp ((mem_filter.mp hn).2 hz)).2
          (List.mem_toFinset.mpr ((square_perm v H.gap).mem_iff.mpr
            (List.mem_append_right _ (by rw [square_word H hj];exact List.mem_toFinset.mp hd))))⟩⟩)]
    simp
  next => simp at h

theorem row_upperR {b t : ℕ} (hb : 0 < b) {D : Finset ℕ} (hs : D ⊆ range b)
    (ht : t ≤ D.card) (Q M : ℕ) :
    (row b t D M).re ≤
      (clippedR b t Q D M - project b Q (b^t) (clippedR b t Q D) M).re +
        fill b D.card t * (1+chargeR b t Q D) := by
  have hp := fill_nonneg b D.card t
  unfold clippedR
  split
  next h =>
    rw [Complex.sub_re,projectR hb hs ht]
    have he := Complex.re_le_norm ((fill b D.card t:ℂ)*(1+tailR b t Q D M))
    rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg hp] at he
    have hh := norm_add_le (1:ℂ) (tailR b t Q D M)
    rw [norm_one] at hh
    have hu := he.trans (mul_le_mul_of_nonneg_left
      (hh.trans (add_le_add le_rfl (tailR_le _ _ _ _ _))) hp)
    linarith
  next h =>
    have he : 1 < fill b D.card t * chargeR b t Q D := lt_of_not_ge (fun a => h ⟨ht,a⟩)
    have hw : (row b t D M).re ≤ 1 := by unfold row test;split <;> simp
    simp [project,component]
    linarith
end Cost
end
end AuxNiceness.C3


/- CountR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
def reserveP (b g v : ℕ) (Z : Finset ℕ) :=
  fill b (freeSize b g v - Z.card) (2*(g-v))
def reserveMass (b g v Q : ℕ) (Z : Finset ℕ) (n : ℕ) :=
  chargeR b (2*(g-v)) Q (freeDigits b g v n \ Z)

theorem individualR {b g v n : ℕ} (H : GuardBounds b g v) {Z : Finset ℕ}
    (hz : Z.card ≤ rootLen b) (ha : n ∈ A b) (Q : ℕ) :
    (if n ∈ sqKept b g Z then (1:ℝ) else 0) ≤ (sampleGridR Z b g v Q n).re +
      (if n ∈ kept b g v Z then reserveP b g v Z * (1+reserveMass b g v Q Z n) else 0) := by
  unfold sampleGridR residual tableR
  rw [frame_eq H ha]
  by_cases h : n ∈ kept b g v Z
  · obtain ⟨hn,hu⟩ := mem_filter.mp h
    have hd : Z ⊆ freeDigits b g v n := hu
    let D := freeDigits b g v n \ Z
    have hc : D.card = freeSize b g v - Z.card := by
      unfold D;rw [card_sdiff_of_subset hd,H.free_count hn]
    have ht : 2*(g-v) ≤ D.card := by rw [hc];unfold freeSize;omega
    have hb := H.base
    have hs : D ⊆ range b := sdiff_subset.trans sdiff_subset
    have hh := row_upperR (by omega : 0 < b) hs ht Q (middle b g v n)
    rw [hc] at hh
    rw [guardR,ite_eq_left (And.intro (mem_filter.mp hn).2 hu),ite_eq_left h]
    apply le_trans _ hh
    split
    next he => unfold D;rw [row_successR H he];simp
    next => unfold row test;split <;> simp
  have hn : n ∉ sqKept b g Z := fun he => h (nestedR H he)
  have hx : ¬ ((guards b n g v).Nodup ∧ Z ⊆ unused b (guards b n g v)) :=
    fun he => h (mem_filter.mpr ⟨mem_filter.mpr ⟨ha,he.1⟩,he.2⟩)
  rw [guardR,ite_eq_right hx,ite_eq_right hn,ite_eq_right h]
  simp [project,component]

theorem countR {b g v Q : ℕ} (H : GuardBounds b g v) {Z : Finset ℕ}
    (hz : Z.card ≤ rootLen b) (ha : ‖∑ n ∈ A b, sampleGridR Z b g v Q n‖ ≤ err b) :
    ((sqKept b g Z).card:ℝ) ≤ reserveP b g v Z *
      (((kept b g v Z).card:ℝ) + ∑ n ∈ kept b g v Z, reserveMass b g v Q Z n) + err b := by
  have h := sum_le_sum (s:=A b) fun n hn => individualR H hz hn Q
  have hs : (A b).filter (fun n => n ∈ sqKept b g Z) = sqKept b g Z :=
    filter_mem_eq_inter.trans (inter_eq_right.mpr (fun _ hn => (mem_filter.mp (mem_filter.mp hn).1).1))
  have hk : (A b).filter (fun n => n ∈ kept b g v Z) = kept b g v Z :=
    filter_mem_eq_inter.trans (inter_eq_right.mpr (fun _ hn => (mem_filter.mp (mem_filter.mp hn).1).1))
  rw [← sum_filter,hs,sum_const,nsmul_eq_mul,mul_one,sum_add_distrib,← Complex.re_sum,
    ← sum_filter,hk,← mul_sum,sum_add_distrib,sum_const,nsmul_eq_mul,mul_one,add_comm] at h
  exact h.trans (add_le_add le_rfl ((Complex.re_le_norm _).trans ha))
end Cost
end
end AuxNiceness.C3


/- DrawR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
def budgetR (b g v : ℕ) (Z : Finset ℕ) :=
  guardConstant * fill b (b-Z.card) (tested b g v) * (A b).card

theorem budget_nonnegR (b g v) (Z : Finset ℕ) : 0 ≤ budgetR b g v Z :=
  mul_nonneg (mul_nonneg constant_nonneg (fill_nonneg _ _ _)) (Nat.cast_nonneg _)

def rowsR (b g v k : ℕ) (Z : Finset ℕ) :=
  avoiding b (Draw.rows b g v k) (Draw.history b g v k) Z
def alphabetR (b g v k : ℕ) (Z : Finset ℕ) (z : ℕ) :=
  unused b (Draw.history b g v k z) \ Z
def scaleR (b g v k : ℕ) (Z : Finset ℕ) :=
  budgetR b g v Z * (freeSize b g v-Z.card).descFactorial k

theorem exactR {b g v k z : ℕ} (H : GuardBounds b g v) {Z : Finset ℕ}
    (hz : z ∈ rowsR b g v k Z) :
    (alphabetR b g v k Z z).card = freeSize b g v-Z.card-k := by
  obtain ⟨ha,hb⟩ := mem_filter.mp hz
  rw [alphabetR,card_sdiff_of_subset hb,Draw.exact_size H ha];omega

theorem baseR {b g v k : ℕ} (H : GuardBounds b g v)
    {Z : Finset ℕ} (hz : Z ⊆ range b) (hu : 20*Z.card ≤ b) :
    ((rowsR b g v k Z).card:ℝ) ≤ scaleR b g v k Z := by
  rw [rowsR,Draw.count H,Nat.cast_mul]
  exact mul_le_mul_of_nonneg_right (H.avoid Z hz hu) (by positivity)

theorem transferR {b g v k : ℕ} (H : GuardBounds b g v)
    {Z W : Finset ℕ} (hz : Z ⊆ range b) (hw : W ⊆ range b)
    (hs : 20*(Z.card+W.card) ≤ b) :
    (((rowsR b g v k Z).filter (fun z => W ⊆ alphabetR b g v k Z z)).card:ℝ) ≤
      inclusion (b-Z.card) (freeSize b g v-Z.card-k) W.card * scaleR b g v k Z := by
  by_cases hd : Disjoint Z W
  · have he : (rowsR b g v k Z).filter (fun z => W ⊆ alphabetR b g v k Z z) =
        rowsR b g v k (Z ∪ W) := by
      ext z
      simp only [rowsR,avoiding,mem_filter,alphabetR,subset_iff,mem_sdiff]
      rw [disjoint_left] at hd
      grind
    rw [he]
    have hc := card_union_of_disjoint hd
    apply (baseR H (union_subset hz hw) (by omega)).trans
    have hg := H.gap
    have ha : tested b g v + W.card ≤ b-Z.card := by unfold tested rootLen;unfold rootLen at hg;omega
    have hh : b-Z.card-tested b g v = freeSize b g v-Z.card := by
      unfold tested freeSize rootLen;unfold rootLen at hg;omega
    have hx : fill b (b-Z.card-W.card) (tested b g v) =
        fill b (b-Z.card) (tested b g v) * inclusion (b-Z.card) (b-Z.card-tested b g v) W.card := by
      have h := Draw.inclusion_draw (b-Z.card) (b-Z.card) W.card (tested b g v)
      have h₁ : inclusion (b-Z.card) (b-Z.card) W.card = 1 := by
        unfold inclusion
        exact div_self (by exact_mod_cast (Nat.descFactorial_pos.mpr (by omega : W.card ≤ b-Z.card)).ne')
      rw [h₁,one_mul] at h
      unfold fill
      rw [h];ring
    unfold scaleR budgetR
    rw [hc,← Nat.sub_sub,← Nat.sub_sub,hx,hh]
    have h := Draw.inclusion_draw (b-Z.card) (freeSize b g v-Z.card) W.card k
    apply le_of_eq
    calc
      _ = guardConstant * fill b (b-Z.card) (tested b g v) * (A b).card *
          (inclusion (b-Z.card) (freeSize b g v-Z.card) W.card * ↑((freeSize b g v-Z.card-W.card).descFactorial k)) := by ring
      _ = _ := by rw [h];ring
  have he : (rowsR b g v k Z).filter (fun z => W ⊆ alphabetR b g v k Z z) = ∅ := by
    apply filter_eq_empty_iff.mpr;intro z _ h
    exact hd (disjoint_left.mpr fun _ hx hy => (mem_sdiff.mp (h hy)).2 hx)
  rw [he,card_empty,Nat.cast_zero]
  exact mul_nonneg (inclusion_nonneg _ _ _) (mul_nonneg (budget_nonnegR _ _ _ _) (by positivity))
end Cost
end
end AuxNiceness.C3


/- BridgeR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
def lowChargeR (b g v : ℕ) (Z : Finset ℕ) :=
  ∑ n ∈ kept b g v Z, reserveMass b g v (cutoff b 10) Z n ≤ budgetR b g v Z

theorem square_avoidanceR {b s G : ℕ} (he : b=2^s) (hs : 1000*G ≤ s)
    (hg : 48000 ≤ G) (ha : ¬ 4 ∣ s) {Z : Finset ℕ} (hz : Z ⊆ range b) (hu : 20*Z.card ≤ b)
    (hc : lowChargeR b (gapFor b s G) (extraFor b s) Z) :
    let g := gapFor b s G
    let v := extraFor b s
    ((sqKept b g Z).card:ℝ) ≤
      2*guardConstant * initial b g v * inclusion b (freeSize b g v) Z.card *
        reserveP b g v Z * (A b).card + err b := by
  intro g v
  have H := guard_bounds he (by omega) hg ha
  have hp := H.gap
  have h₀ := H.base
  have ht : Z.card ≤ rootLen b := by unfold rootLen;omega
  have hx := square_arithmeticR Z he hs hg ha
  apply (countR H ht hx).trans
  apply add_le_add_left
  apply (mul_le_mul_of_nonneg_left (add_le_add (H.avoid Z hz hu) hc)
    (show 0 ≤ reserveP b g v Z from fill_nonneg _ _ _)).trans
  have h : tested b g v + Z.card ≤ b := by unfold tested;omega
  have h' : b-tested b g v = freeSize b g v := by
    change g+3 ≤ rootLen b at hp
    unfold tested freeSize rootLen;unfold rootLen at hp;omega
  unfold budgetR
  change reserveP b g v Z * (guardConstant * fill b (b-Z.card) (tested b g v) * (A b).card +
    guardConstant * fill b (b-Z.card) (tested b g v) * (A b).card) ≤ _
  rw [avoided_fill h,h']
  unfold initial tested
  exact le_of_eq (by ring)

theorem inclusion_from_chargeR {G : ℕ} (hg : 603536 ≤ G) :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
      ∀ Z ⊆ range b, 20*Z.card ≤ b →
      lowChargeR b (gapFor b s G) (extraFor b s) Z →
      ((avoiding b (Xset b) (cubeExterior b) Z).card:ℝ) ≤
        2*(2*guardConstant+2)*inclusion b (rootLen b) Z.card*(Xset b).card := by
  obtain ⟨i,h⟩ := inclusion_from_square hg
  refine ⟨i+1000*G,?_⟩
  intro s hs ha b he Z hz hu hc
  have hh : s < b := he.symm ▸ Nat.lt_two_pow_self
  exact h s (by omega) ha b he Z hz (by unfold rootLen;omega) _
    (mul_nonneg (by norm_num) constant_nonneg)
    (square_avoidanceR he ((Nat.le_add_left _ i).trans hs) (by omega) ha hz hu hc)
end Cost
end
end AuxNiceness.C3


/- RowsR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
open Draw
def freeR (b g v : ℕ) (Z : Finset ℕ) (n : ℕ) := freeDigits b g v n \ Z

theorem free_countR {b g v n : ℕ} (H : GuardBounds b g v) {Z : Finset ℕ}
    (hn : n ∈ kept b g v Z) :
    (freeR b g v Z n).card = freeSize b g v-Z.card := by
  have hh : Z ⊆ freeDigits b g v n := (mem_filter.mp hn).2
  rw [freeR,card_sdiff_of_subset hh,H.free_count (mem_filter.mp hn).1]

theorem rows_sumR (b g v k : ℕ) (Z : Finset ℕ) (f : Finset ℕ → ℝ) :
    (∑ z ∈ rowsR b g v k Z, f (alphabetR b g v k Z z)) =
    ∑ n ∈ kept b g v Z, ∑ x ∈ range (b^k), pass (freeR b g v Z n) (lowDigits b x k) *
      f (freeR b g v Z n \ (lowDigits b x k).toFinset) := by
  unfold rowsR avoiding rows
  rw [filter_filter,sum_filter,sum_image Draw.inject.injOn,sum_product,kept,avoiding,sum_filter]
  apply sum_congr rfl;intro n _
  by_cases hu : Z ⊆ unused b (guards b n g v)
  swap
  · simp only [Draw.encode,history,Nat.unpair_pair,freeDigits,extend_test,hu,false_and,ite_false,sum_const_zero]
  rw [ite_eq_left hu]
  apply sum_congr rfl;intro x _
  have he : alphabetR b g v k Z (Draw.encode (n,x)) =
      freeR b g v Z n \ (lowDigits b x k).toFinset := by
    ext d;simp [alphabetR,history,Draw.encode,unused,freeDigits,freeR];tauto
  rw [he]
  simp only [Draw.encode,history,Nat.unpair_pair,freeR,freeDigits,extend_test,pass,test]
  by_cases hx : (lowDigits b x k).Nodup ∧ (lowDigits b x k).toFinset ⊆ unused b (guards b n g v) \ Z <;> simp [hu,hx]

theorem reduce_rowsR {b g v t : ℕ} (H : GuardBounds b g v) (Z : Finset ℕ) {I : Finset ℕ}
    (hi : I ⊆ range t) (F : ℕ → ℕ → ℂ) (hf : ∀ i d, ‖F i d‖ = 1) :
    (∑ n ∈ kept b g v Z, ‖coefficient F (fun _ => 1) (List.range t) (freeR b g v Z n)‖) ≤
    ∑ z ∈ rowsR b g v (t-I.card) Z,
      ‖coefficient F (fun _ => 1) I.toList (alphabetR b g v (t-I.card) Z z)‖ := by
  rw [rows_sumR _ _ _ _ _ (fun D => ‖coefficient F (fun _ => 1) I.toList D‖)]
  apply sum_le_sum;intro n _
  have hb := H.base
  rw [exchange _ _ _ (order_split hi)]
  have h := expose (by omega : 0 < b) F hf ((range t \ I).toList) I.toList
    (freeR b g v Z n) (sdiff_subset.trans sdiff_subset)
  rwa [length_toList,card_sdiff_of_subset hi,card_range] at h
end Cost
end
end AuxNiceness.C3


/- NormR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
open Draw
def testNormR (Z : Finset ℕ) (b g v k p q : ℕ) (I : Finset ℕ) (z : ℕ) :=
  meanNorm (alphabetR b g v k Z z) (fun j d => PhaseCode.freq b p q j ^ d) I.toList

theorem normalizeR (Z : Finset ℕ) {b g v t p q : ℕ} (H : GuardBounds b g v)
    {I : Finset ℕ} (hi : I ⊆ range t) (ht : t ≤ freeSize b g v-Z.card) (M : ℝ)
    (h : (∑ z ∈ rowsR b g v (t-I.card) Z, testNormR Z b g v (t-I.card) p q I z) ≤
      scaleR b g v (t-I.card) Z*M) :
    (∑ n ∈ kept b g v Z, meanNorm (freeR b g v Z n) (fun j d => PhaseCode.freq b p q j ^ d)
        (List.range t)) ≤ budgetR b g v Z*M := by
  let F := fun j d : ℕ => PhaseCode.freq b p q j ^ d
  let k := t-I.card
  let D := freeSize b g v-Z.card
  let J := kept b g v Z
  let S := rowsR b g v k Z
  let U := fun z => alphabetR b g v k Z z
  have hc : I.card ≤ t := by simpa using card_le_card hi
  have hk : k+I.card = t := Nat.sub_add_cancel hc
  have hn : I.card ≤ D-k := by unfold D;omega
  have hd : (0:ℝ) < D.descFactorial t := by exact_mod_cast Nat.descFactorial_pos.mpr ht
  have hr : (0:ℝ) < (D-k).descFactorial I.card := by exact_mod_cast Nat.descFactorial_pos.mpr hn
  have eq₁ : (∑ n ∈ J, meanNorm (freeR b g v Z n) F (List.range t)) =
      (∑ n ∈ J, ‖coefficient F (fun _ => 1) (List.range t) (freeR b g v Z n)‖) /
      D.descFactorial t := by
    rw [div_eq_mul_inv,sum_mul]
    apply sum_congr rfl
    intro n hn'
    rw [meanNorm,free_countR H hn',List.length_range,div_eq_mul_inv]
  have eq₂ : (∑ z ∈ S, testNormR Z b g v k p q I z) =
      (∑ z ∈ S, ‖coefficient F (fun _ => 1) I.toList (U z)‖) / (D-k).descFactorial I.card := by
    rw [div_eq_mul_inv,sum_mul]
    apply sum_congr rfl
    intro z hz
    rw [testNormR,meanNorm,exactR H hz,length_toList,div_eq_mul_inv]
  change (∑ z ∈ S, testNormR Z b g v k p q I z) ≤ scaleR b g v k Z*M at h
  rw [eq₂,div_le_iff₀ hr] at h
  change (∑ n ∈ J, meanNorm (freeR b g v Z n) F (List.range t)) ≤ budgetR b g v Z*M
  rw [eq₁,div_le_iff₀ hd]
  apply (reduce_rowsR H Z hi F (fun j d => PhaseCode.phase_norm _ _ _ _ _)).trans
  apply h.trans

  have he : (D.descFactorial k:ℝ)*(D-k).descFactorial I.card=D.descFactorial t := by
    rw [← Nat.cast_mul,join_desc (by omega : k+I.card ≤ D),hk]
  rw [← he];unfold scaleR D
  exact le_of_eq (by ring)
end Cost
end
end AuxNiceness.C3

/- EntropyR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
open Draw
def phaseMeanR (Z : Finset ℕ) (b g v p q t : ℕ) :=
  (∑ n ∈ kept b g v Z, rationalMean b p q t (freeR b g v Z n)) / budgetR b g v Z

attribute [local irreducible] budgetR
theorem entropyR {b g v p q t : ℕ} {Z : Finset ℕ} (hz : Z ⊆ range b) (H : GuardBounds b g v) (hu : 20*Z.card ≤ b) (hq : 0 < q)
    (ht : t ≤ b) (hd : b ≤ 10*(freeSize b g v-Z.card-t)) (I : Finset ℕ) (hi : I ⊆ range t) :
    gain b I (code b p q)*phaseMeanR Z b g v p q t ≤ exp (150*I.card) := by
  have hb := H.base
  have hk := (card_le_card hi).trans (card_range t).le
  have hp := gain_pos (by omega : 0 < b) I (code b p q)
  rcases eq_or_lt_of_le (budget_nonnegR b g v Z) with hz₀|hbu
  · simp [phaseMeanR,← hz₀];positivity
  rw [mul_comm,← le_div_iff₀ hp,phaseMeanR,div_le_iff₀ hbu,mul_comm _ (budgetR b g v Z)]
  let k := t-I.card
  have h : ∑ z ∈ rowsR b g v k Z, testNormR Z b g v k p q I z ≤
      scaleR b g v k Z * (exp (150*I.card)/gain b I (code b p q)) := by
    apply le_trans _ (mul_le_mul_of_nonneg_right (baseR (k:=k) H hz hu) (by positivity))
    rw [← nsmul_eq_mul,← sum_const]
    apply sum_le_sum
    intro z hz
    let R := alphabetR b g v k Z z
    have hh : R.card = freeSize b g v-Z.card-k := exactR H hz
    have hw : b ≤ 10*(R.card-I.card) := by unfold k at hh;omega
    have hn : (0:ℝ) < R.card.descFactorial I.card := by
      exact_mod_cast Nat.descFactorial_pos.mpr (by omega : I.card ≤ R.card)
    have hf : ((b:ℝ)/10)^I.card ≤ R.card.descFactorial I.card := by
      have h₁ := fill_floor (by omega : 0 < b) hw
      rw [fill,le_div_iff₀ (by positivity),← mul_pow,div_mul_eq_mul_div,one_mul] at h₁
      exact h₁
    unfold testNormR meanNorm
    rw [length_toList,div_le_div_iff₀ hn hp]
    have hw' := weighted (p:=p) (by omega : 2 ≤ b) hq R I (sdiff_subset.trans sdiff_subset) (hk.trans ht)
    rw [gain,← mul_assoc,mul_comm _ (∏ i ∈ I, radius b I (code b p q) i)]
    exact mul_le_mul hw' hf (by positivity) (exp_pos _).le
  apply le_trans _ (normalizeR Z H hi (by omega) _ h)
  apply sum_le_sum;intro n _
  exact (literal_mean (by omega : 0 < b) p q t (freeR b g v Z _) (sdiff_subset.trans sdiff_subset)).symm.le
end Cost
end
end AuxNiceness.C3

/- SumR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode
attribute [local irreducible] budgetR
def decayR (Z : Finset ℕ) (b g v Q t : ℕ) :=
  ∀ x : Pair, valid b Q x →
    phaseMeanR Z b g v x.1 x.2 t ^ 24 ≤
      (((support b x.1 x.2 t).card:ℝ)/b)^(support b x.1 x.2 t).card

theorem combinedR {b s G p q t : ℕ} (he : b=2^s) (hs : 10*G ≤ s)
    (hg : 48000 ≤ G) (he' : ¬ 4 ∣ s)
    (hpq : p < q) (hsize : 2*t ≤ rootLen b)
    {Z : Finset ℕ} (hz : Z ⊆ range b) (hZ : 20*Z.card ≤ b)
    (hd : b ≤ 10*(freeSize b (gapFor b s G) (extraFor b s)-Z.card-t))
    (hdec : phaseMeanR Z b (gapFor b s G) (extraFor b s) p q t ^ 24 ≤
      (((support b p q t).card:ℝ)/b)^(support b p q t).card)
    :
    let I := support b p q t
    phaseMeanR Z b (gapFor b s G) (extraFor b s) p q t ^ 26 ≤
      loss^I.card * weight b I (code b p q) := by
  intro I
  have hh := guard_bounds he hs hg he'
  have hb : 0 < b := by have := hh.base;omega
  have hx : I ⊆ range t := filter_subset _ _
  have hu := hdec
  have he₁ := entropyR (p:=p) hz hh hZ (by omega : 0 < q) (by unfold rootLen at hsize;omega : t ≤ b) hd I hx
  let x := phaseMeanR Z b (gapFor b s G) (extraFor b s) p q t
  have hz : 0 ≤ x := by
    unfold x phaseMeanR
    exact div_nonneg (sum_nonneg fun _ _ => by unfold InjectiveSample.rationalMean;positivity)
      (budget_nonnegR _ _ _ _)
  have h₁ := gain_pos hb I (code b p q)
  have h₂ := pow_le_pow_left₀ (mul_nonneg h₁.le hz) he₁ 2
  apply le_of_mul_le_mul_left _ (pow_pos h₁ 2)
  change _ * x^26 ≤ _
  rw [show 26=2+24 by decide,pow_add,← mul_assoc,← mul_pow]
  apply (mul_le_mul h₂ hu (by positivity) (by positivity)).trans
  unfold loss
  rw [← gain_eq hb I (code b p q),mul_pow (exp 300),← exp_nat_mul 300 I.card,pow_two (exp _),
    ← exp_add,show 150*(I.card:ℝ)+150*I.card=I.card*300 by ring]
  exact le_of_eq (by ring)

theorem sum_boundR {b s G t m Q A : ℕ} (he : b=2^s) (hs : 10*G ≤ s)
    (hg : 48000 ≤ G) (he' : ¬ 4 ∣ s)
    (hq : Q*Q ≤ b^m) (hm : 0 < m) (ht : blocks A*m ≤ t) (hl : 2*t ≤ rootLen b)
    (h₂ : budget (blocks A)*t ≤ (b:ℝ))
    (h₃ : blocks A * exp 2 ≤ (b:ℝ))
    {Z : Finset ℕ} (hz' : Z ⊆ range b) (hZ : 20*Z.card ≤ b)
    (hd : b ≤ 10*(freeSize b (gapFor b s G) (extraFor b s)-Z.card-t))
    (dec : decayR Z b (gapFor b s G) (extraFor b s) Q t)
    (P : Finset Pair) (hp : ∀ x ∈ P, valid b Q x) :
    ∑ x ∈ P, phaseMeanR Z b (gapFor b s G) (extraFor b s) x.1 x.2 t ≤ 1/(b:ℝ)^A := by
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 2 ≤ b := by omega
  have hT : 3 ≤ blocks A := by unfold blocks;omega
  have hmt := (Nat.mul_le_mul_right m hT).trans ht
  have hmb : 4*m ≤ b := by unfold rootLen at hl;omega
  have hj (j : ℕ) (h : j ∈ range (blocks A)) : (j+1)*m ≤ t :=
    (Nat.mul_le_mul_right m (mem_range.mp h)).trans ht
  let F := fun x : Pair => phaseMeanR Z b (gapFor b s G) (extraFor b s) x.1 x.2 t
  have main (x : Pair) (hx : x ∈ P) :
      F x ≤ ∑ j ∈ range (blocks A), score b t m j x^3*(1/(b:ℝ))^(A+1) := by
    have h := hp x hx
    have hc := combinedR he hs hg he' h.2.1 hl hz' hZ hd (dec x h)
    let I := support b x.1 x.2 t
    have hk : I.card ≤ t := (card_le_card (filter_subset _ _)).trans (card_range t).le
    have bk : budget (blocks A)*I.card ≤ (b:ℝ) :=
      (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hk) (by unfold budget loss;positivity)).trans h₂
    have hh := phase_prod (m:=m) (T:=blocks A) (by omega : 0 < b) I (label b x)
      (fun i _ => (code_range hb (h.1.trans h.2.1) x.1 i).1)
      (by unfold rootLen at hl;omega) bk hc
    obtain ⟨j,hj',hw⟩ := best_block I (label b x) (by omega : 0 < b)
      (by omega : 0 < blocks A) (r:=A+4) rfl hh
    have hn (i : ℕ) : 0 ≤ score b t m i x := wn _ _ _
    apply le_trans _ (single_le_sum (f:=fun i => score b t m i x^3*(1/(b:ℝ))^(A+1))
      (fun i _ => mul_nonneg (pow_nonneg (hn i) _) (by positivity)) hj')
    apply hw.trans
    change score b t m j x^(A+4) ≤ _
    rw [show A+4=3+(A+1) by omega,pow_add]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (hn j)
      (score_cap hq hm hmb (hj j hj') h) _) (pow_nonneg (hn j) _)
  apply (sum_le_sum main).trans
  rw [sum_comm]
  apply le_trans (b:=∑ _j ∈ range (blocks A), exp 2*(1/(b:ℝ))^(A+1))
  · apply sum_le_sum;intro j h
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (score_sum hb hq hm hmb (hj j h) P hp) (by positivity)
  rw [sum_const,nsmul_eq_mul,card_range,← mul_assoc]
  apply (mul_le_mul_of_nonneg_right h₃ (by positivity : 0 ≤ (1/(b:ℝ))^(A+1))).trans
  rw [div_pow,one_pow,pow_succ]
  field_simp
  exact le_rfl
end Cost
end
end AuxNiceness.C3

/- UniformR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode
theorem kept_budgetR {b g v : ℕ} (H : GuardBounds b g v) {Z : Finset ℕ} (hz : Z ⊆ range b) (hu : 20*Z.card ≤ b) :
    ((kept b g v Z).card:ℝ) ≤ budgetR b g v Z := H.avoid Z hz hu

attribute [local irreducible] budgetR
theorem uniformR {G A C : ℕ} (hg : 48000 ≤ G) (hc : 0 < C)
    (hx : 8*C*blocks A + 2000 ≤ G) :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
    ∀ Q : ℕ, (Q:ℝ) ≤ exp (C*b) → ∀ t : ℕ,
    gapFor b s G - extraFor b s ≤ t → t ≤ 2*gapFor b s G →
    ∀ Z ⊆ range b, 20*Z.card ≤ b →
    b ≤ 10*(freeSize b (gapFor b s G) (extraFor b s)-Z.card-t) →
    decayR Z b (gapFor b s G) (extraFor b s) Q t →
    ∑ x ∈ phases b Q, phaseMeanR Z b (gapFor b s G) (extraFor b s) x.1 x.2 t ≤ 1/(b:ℝ)^A := by
  obtain ⟨j,hj⟩ := exists_nat_gt (2*(G:ℝ)*budget (blocks A))
  obtain ⟨k,hk⟩ := exists_nat_gt ((blocks A:ℝ)*exp 2)
  refine ⟨20*G+j+k,?_⟩
  intro s hs he' b he Q hQ t ht hu Z hz' hZ hf dec
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hp : 0 < s := by omega
  have hd : 1 ≤ b/s := (Nat.le_div_iff_mul_le hp).mpr (by omega)
  apply sum_boundR he (by omega) hg he' (identifies he hp hQ) (by positivity)
    _ _ _ _ hz' hZ hf dec _ (fun _ h => mem_phases.mp h)
  · apply le_trans _ ht
    unfold gapFor extraFor
    have h := Nat.mul_le_mul_right (b/s) hx
    rw [add_mul,mul_comm (8*C) (blocks A),mul_assoc] at h
    omega
  · unfold rootLen
    unfold gapFor at hu
    have h := (Nat.mul_le_mul_right (b/s) (show 20*G ≤ s by omega)).trans (Nat.mul_div_le b s)
    rw [mul_assoc] at h
    omega
  · exact scaled (by unfold budget loss;positivity)
      (hj.le.trans (Nat.cast_le.mpr (by omega))) hu
  · exact hk.le.trans (Nat.cast_le.mpr (by omega))

theorem charge_decayR {b g v Q : ℕ} (H : GuardBounds b g v)
    {Z : Finset ℕ} (hz : Z ⊆ range b) (hu : 20*Z.card ≤ b)
    (h : ∑ x ∈ phases b Q, phaseMeanR Z b g v x.1 x.2 (2*(g-v)) ≤ 1/(b:ℝ)^2) :
    ∑ n ∈ kept b g v Z, reserveMass b g v Q Z n ≤ budgetR b g v Z := by
  rcases eq_or_lt_of_le (budget_nonnegR b g v Z) with he|hp
  · have h₁ := (kept_budgetR H hz hu).trans_eq he.symm
    have h₂ : (kept b g v Z).card ≤ 0 := by exact_mod_cast h₁
    rw [card_eq_zero.mp (Nat.eq_zero_of_le_zero h₂),sum_empty,he]
  simp only [phaseMeanR,div_eq_mul_inv,← sum_mul] at h
  rw [← div_eq_mul_inv,div_le_iff₀ hp,sum_comm] at h
  have hb := H.base
  exact h.trans (mul_le_of_le_one_left hp.le (by
    rw [one_mul];exact inv_le_one_of_one_le₀ (one_le_pow₀ (by exact_mod_cast (show 1 ≤ b by omega)))))

theorem inclusion_from_decayR {G : ℕ} (hg : 603536 ≤ G) :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
      let g := gapFor b s G
      let v := extraFor b s
      ∀ Z ⊆ range b, 20*Z.card ≤ b →
      decayR Z b g v (cutoff b 10) (2*(g-v)) →
      ((avoiding b (Xset b) (cubeExterior b) Z).card:ℝ) ≤
        2*(2*guardConstant+2)*inclusion b (rootLen b) Z.card*(Xset b).card := by
  obtain ⟨i,h⟩ := inclusion_from_chargeR hg
  have hg' : 48000 ≤ G := by omega
  obtain ⟨j,hj⟩ := uniformR (A:=2) (C:=24*10+1) hg' (by decide) (by unfold blocks;omega)
  refine ⟨i+j+10*G,?_⟩
  intro s hs ha b he g v Z hz hu hd
  have H := guard_bounds he (by omega) hg' ha
  have hb := H.base
  apply h s (by omega) ha b he Z hz hu
  apply charge_decayR H hz hu
  apply hj s (by omega) ha b he _ (cutoff_bound (by omega) 10) _ (by omega) (by omega) Z hz hu _ hd
  unfold freeSize rootLen;omega
end Cost
end
end AuxNiceness.C3

/- MomentR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample Draw
open scoped Classical
attribute [local irreducible] budgetR scaleR
theorem productR {b l K : ℕ} {S : Finset ℕ} {w : ℕ → List ℕ}
    {C M : ℝ} (hM : 0 ≤ M) (hm : (S.card:ℝ) ≤ M) (hc : 0 ≤ C) (_hl : l ≤ b)
    (h : ∀ U ⊆ range b, U.card ≤ K →
      ((avoiding b S w U).card:ℝ) ≤ C*((l:ℝ)/b)^U.card*M)
    (f : ℕ → ℝ) (hf : ∀ d ∈ range b, 0 ≤ f d) :
    (∑ n ∈ S, ∏ d ∈ unused b (w n), (1+f d)) ≤
    M * (C * (∏ d ∈ range b, (1+((l:ℝ)/b)*f d)) +
      (∏ d ∈ range b, (1+2*f d)) / 2^K) := by
  rw [alphabet_expand, prod_one_add, prod_one_add, mul_sum, div_eq_mul_inv _ ((2:ℝ)^K), sum_mul, ← sum_add_distrib, mul_sum]
  apply sum_le_sum
  intro U hu
  have hs := mem_powerset.mp hu
  have hp : 0 ≤ ∏ d ∈ U, f d := prod_nonneg (fun d hd => hf d (hs hd))
  rw [prod_mul_distrib, prod_mul_distrib, prod_const, prod_const]
  by_cases hk : U.card ≤ K
  · have h₁ := h U hs hk
    apply (mul_le_mul_of_nonneg_right h₁ hp).trans
    rw [mul_add]
    apply le_add_of_le_of_nonneg _ (by positivity)
    exact le_of_eq (by ring)
  · have h₁ : ((avoiding b S w U).card:ℝ) ≤ M := by
      apply le_trans _ hm
      exact_mod_cast card_filter_le S (fun n => U ⊆ unused b (w n))
    apply (mul_le_mul_of_nonneg_right h₁ hp).trans
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    apply le_add_of_nonneg_of_le (by positivity)
    rw [← div_eq_mul_inv, le_div_iff₀ (by positivity), mul_comm]
    exact mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num) (by omega)) hp

theorem momentR {b l K : ℕ} {S : Finset ℕ} {w : ℕ → List ℕ}
    {C r M : ℝ} (hM : 0 ≤ M) (hm : (S.card:ℝ) ≤ M) (hc : 0 ≤ C) (hb : 0 < b) (hl : l ≤ b)
    (h : ∀ U ⊆ range b, U.card ≤ K →
      ((avoiding b S w U).card:ℝ) ≤ C*((l:ℝ)/b)^U.card*M)
    (x : ℕ → ℝ) (hx : ∀ d ∈ range b, 0 ≤ x d ∧ x d ≤ r) (hr : r ≤ 1) :
    (∑ n ∈ S, exp (∑ d ∈ unused b (w n), x d)) ≤
    M * (C * exp (((l:ℝ)/b)*(∑ d ∈ range b, x d) + l*r^2) +
      exp (4*r*b) / 2^K) := by
  let f := fun i => exp (x i)-1
  have hf : ∀ i ∈ range b, 0 ≤ f i := by
    intro i hi
    exact sub_nonneg.mpr (one_le_exp (hx i hi).1)
  have hu : ∀ i ∈ range b, f i ≤ x i+r^2 ∧ 2*f i ≤ 4*r := by
    intro i hi
    obtain ⟨h₁,h₂⟩ := hx i hi
    have ha : |x i| ≤ 1 := by rw [abs_of_nonneg h₁]; exact h₂.trans hr
    have h₃ := (abs_le.mp (abs_exp_sub_one_sub_id_le ha)).2
    have h₄ := (abs_le.mp (abs_exp_sub_one_le ha)).2
    rw [abs_of_nonneg h₁] at h₄
    unfold f
    constructor <;> nlinarith
  have h₁ := productR hM hm hc hl h f hf
  simp only [f, show ∀ a : ℝ, 1+(a-1) = a by intro a; ring, ← exp_sum] at h₁
  apply h₁.trans
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply add_le_add
  · apply mul_le_mul_of_nonneg_left _ hc
    apply (product_exp (range b) (fun i => ((l:ℝ)/b)*f i)
      (fun i hi => mul_nonneg (by positivity) (hf i hi))).trans
    apply exp_le_exp.mpr
    rw [← mul_sum]
    apply (mul_le_mul_of_nonneg_left (sum_le_sum (s:=range b)
      (fun i hi => (hu i hi).1)) (by positivity : 0 ≤ (l:ℝ)/b)).trans
    rw [sum_add_distrib, sum_const, nsmul_eq_mul, card_range]
    exact le_of_eq (by field_simp)
  · apply div_le_div_of_nonneg_right _ (by positivity)
    apply (product_exp (range b) (fun i => 2*f i)
      (fun i hi => mul_nonneg (by norm_num) (hf i hi))).trans
    apply exp_le_exp.mpr
    apply (sum_le_sum (s:=range b) (fun i hi => (hu i hi).2)).trans
    rw [sum_const, nsmul_eq_mul, card_range, mul_comm]
end Cost
end
end AuxNiceness.C3

/- CapR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
open Draw
theorem scale_nnR (b g v k) (Z) : 0 ≤ scaleR b g v k Z :=
  mul_nonneg (budget_nonnegR _ _ _ _) (by positivity)

def historyR (b g v k : ℕ) (Z : Finset ℕ) (z : ℕ) := history b g v k z ++ Z.toList

theorem histR (b g v k : ℕ) (Z) (z) :
    unused b (historyR b g v k Z z) = alphabetR b g v k Z z := by
  ext;simp [historyR,alphabetR,unused];tauto

theorem powerR {b g v k : ℕ} (H : GuardBounds b g v)
    {Z : Finset ℕ} (hz : Z ⊆ range b) (hu : 40*Z.card ≤ b) (hk : k+Z.card ≤ freeSize b g v)
    (W : Finset ℕ) (hw : W ⊆ range b) (hs : W.card ≤ b/40) :
    ((avoiding b (rowsR b g v k Z) (historyR b g v k Z) W).card:ℝ) ≤
      2*guardConstant*(((freeSize b g v-k:ℕ):ℝ)/b)^W.card*scaleR b g v k Z := by
  simp only [avoiding,histR]
  have hb := H.base
  have hg := H.gap
  have hd : freeSize b g v ≤ b := by unfold freeSize rootLen;unfold rootLen at hg;omega
  have hl : ((freeSize b g v-Z.card-k:ℕ):ℝ)/↑(b-Z.card:ℕ) ≤ ((freeSize b g v-k:ℕ):ℝ)/b := by
    rw [div_le_div_iff₀ (by exact_mod_cast (show 0 < b-Z.card by omega)) (by positivity)]
    rw [show freeSize b g v-Z.card-k=freeSize b g v-k-Z.card by omega,
      Nat.cast_sub (by omega : Z.card ≤ freeSize b g v-k),Nat.cast_sub (by omega : Z.card ≤ b)]
    have he : ((freeSize b g v-k:ℕ):ℝ) ≤ b := by exact_mod_cast (by omega : freeSize b g v-k ≤ b)
    linarith only [mul_le_mul_of_nonneg_right he (Nat.cast_nonneg (α:=ℝ) Z.card)]
  have hc : 1 ≤ 2*guardConstant := by
    have h₁ : (1:ℝ) ≤ 20^9984 := one_le_pow₀ (by norm_num)
    unfold guardConstant
    exact (h₁.trans (le_add_of_nonneg_right (by unfold classCost;positivity : 0 ≤ classCost))).trans (le_mul_of_one_le_left (by unfold classCost;positivity : 0 ≤ (20:ℝ)^9984+classCost) (by norm_num))
  apply (transferR H hz hw (by omega) (k:=k)).trans
  apply mul_le_mul_of_nonneg_right _ (scale_nnR _ _ _ _ _)
  apply le_trans _ (le_mul_of_one_le_left (by positivity) hc)
  exact (inclusion_power (by omega) _).trans (pow_le_pow_left₀ (by positivity) hl _)
end Cost
end
end AuxNiceness.C3


/- SignedR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample Draw
open scoped Classical
attribute [local irreducible] budgetR scaleR
theorem signed_expR {b g v k : ℕ} (H : GuardBounds b g v) (hb : 160 ≤ b)
    {Z : Finset ℕ} (hz : Z ⊆ range b) (hZ : 40*Z.card ≤ b) (hk : k+Z.card ≤ freeSize b g v)
    {L a : ℝ} (hl : 0 ≤ L) (hu : L ≤ 1/1024)
    (ha₀ : a ≤ 32) (hbias : 40*(Z.card:ℝ) ≤ ((freeSize b g v-Z.card-k:ℕ):ℝ)*a)
    (f : ℕ → ℝ) (hf : ∀ x ∈ range b, |f x| ≤ 1) (ha : (∑ d ∈ range b, f d) ≤ b*(a/2)) :
    let N : ℝ := (freeSize b g v-Z.card-k:ℕ)
    (∑ z ∈ rowsR b g v k Z, exp (L*(∑ d ∈ alphabetR b g v k Z z, f d))) ≤
      scaleR b g v k Z * (prefactor*exp (N*L*(a+4*L))) := by
  intro N
  let x := fun i => L*(f i+1)
  have hx : ∀ i ∈ range b, 0 ≤ x i ∧ x i ≤ 2*L := by
    intro i hi
    have h := abs_le.mp (hf i hi)
    unfold x; constructor <;> nlinarith
  have hn : 0 ≤ N := by unfold N;positivity
  have hw := H.gap
  have hd : freeSize b g v-k ≤ b := by unfold freeSize rootLen;unfold rootLen at hw;omega
  have hp := scale_nnR b g v k Z
  have ht := momentR hp (baseR H hz (by omega)) (mul_nonneg (by norm_num) constant_nonneg)
    (by omega : 0 < b) hd (powerR H hz hZ hk) x hx (by linarith)
  simp only [histR] at ht
  let D : ℝ := (freeSize b g v-k:ℕ)
  have hd' : D=N+Z.card := by
    unfold D N
    exact_mod_cast (show freeSize b g v-k = freeSize b g v-Z.card-k+Z.card by omega)
  apply (mul_le_mul_iff_left₀ (exp_pos (L*N))).mp
  rw [sum_mul,mul_assoc, mul_assoc prefactor,← exp_add]
  apply le_trans _ (le_trans ht _)
  · apply sum_le_sum
    intro z hz
    rw [← exp_add,exp_le_exp]
    simp only [x,← mul_sum,sum_add_distrib,sum_const,nsmul_eq_mul,mul_one,exactR H hz]
    unfold N;exact le_of_eq (by ring)
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  have hc : 0 ≤ D/b * (∑ i ∈ range b, x i) + D*(2*L)^2 :=
    add_nonneg (mul_nonneg (by positivity) (sum_nonneg fun i hi => (hx i hi).1)) (by positivity)
  have bound : D/b * (∑ i ∈ range b, x i) + D*(2*L)^2 ≤ N*L*(a+4*L)+L*N := by
    simp only [x,← mul_sum,sum_add_distrib,sum_const,nsmul_eq_mul,mul_one,card_range]
    apply le_trans (add_le_add (mul_le_mul_of_nonneg_left
      (mul_le_mul_of_nonneg_left (add_le_add ha (le_refl (b:ℝ))) hl)
      (by positivity : 0 ≤ D/b)) le_rfl)
    rw [show D / b * (L * ((b:ℝ) * (a/2) + b)) = D*L*(a/2+1) by field_simp,hd']
    have h₁ := mul_le_mul_of_nonneg_right ha₀ (Nat.cast_nonneg (α:=ℝ) Z.card)
    have h₂ := mul_le_mul_of_nonneg_right hu (Nat.cast_nonneg (α:=ℝ) Z.card)
    linarith only [mul_le_mul_of_nonneg_left h₁ hl,mul_le_mul_of_nonneg_left h₂ hl,
      mul_le_mul_of_nonneg_left hbias hl,show 0 ≤ (Z.card:ℝ)*L by positivity]
  unfold prefactor
  rw [add_mul,one_mul]
  apply add_le_add (mul_le_mul_of_nonneg_left (exp_le_exp.mpr bound)
    (mul_nonneg (by norm_num) constant_nonneg))
  have he : exp (4*(2*L)*b) ≤ (2:ℝ)^(b/40) := by
    have h₁ : exp (1/2) ≤ 2 := by
      apply (Real.exp_bound_div_one_sub_of_interval (by norm_num : 0 ≤ (1:ℝ)/2) (by norm_num)).trans
      norm_num
    apply le_trans _ (pow_le_pow_left₀ (exp_pos _).le h₁ (b/40))
    rw [← exp_nat_mul,exp_le_exp]
    have h₂ : (b:ℝ) ≤ 60*((b/40:ℕ):ℝ) := by exact_mod_cast (by omega : b ≤ 60*(b/40))
    linarith only [h₂,mul_le_mul_of_nonneg_right hu (Nat.cast_nonneg (α:=ℝ) b)]
  exact ((div_le_one (by positivity)).mpr he).trans (one_le_exp (hc.trans bound))

end Cost
end
end AuxNiceness.C3

/- PowerR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample Draw
open scoped Classical
attribute [local irreducible] budgetR scaleR
theorem abs_expR {b g v k : ℕ} (H : GuardBounds b g v) (hb : 160 ≤ b)
    {Z : Finset ℕ} (hz : Z ⊆ range b) (hZ : 40*Z.card ≤ b) (hk : k+Z.card ≤ freeSize b g v)
    {L a : ℝ} (hl : 0 ≤ L) (hu : L ≤ 1/1024)
    (ha₀ : a ≤ 32) (hbias : 40*(Z.card:ℝ) ≤ ((freeSize b g v-Z.card-k:ℕ):ℝ)*a)
    (f : ℕ → ℝ) (hf : ∀ x ∈ range b, |f x| ≤ 1) (ha : |∑ d ∈ range b, f d| ≤ b*(a/2)) :
    let N : ℝ := (freeSize b g v-Z.card-k:ℕ)
    (∑ z ∈ rowsR b g v k Z, exp (L*|∑ d ∈ alphabetR b g v k Z z, f d|)) ≤
      2*(scaleR b g v k Z * (prefactor*exp (N*L*(a+4*L)))) := by
  intro N
  rw [two_mul]
  have h : (∑ d ∈ range b, -f d) ≤ b*(a/2) := by rw [sum_neg_distrib];exact (neg_le_abs _).trans ha
  apply le_trans _ (add_le_add (signed_expR (k:=k) H hb hz hZ hk hl hu ha₀ hbias f hf ((le_abs_self _).trans ha))
    (signed_expR (k:=k) H hb hz hZ hk hl hu ha₀ hbias (fun d => -f d) (fun d hd => by rw [abs_neg];exact hf d hd) h))
  rw [← sum_add_distrib]
  apply sum_le_sum
  intro z _
  rw [sum_neg_distrib]
  rcases le_total 0 (∑ d ∈ alphabetR b g v k Z z, f d) with e|e
  · rw [abs_of_nonneg e];exact le_add_of_nonneg_right (exp_pos _).le
  · rw [abs_of_nonpos e];exact le_add_of_nonneg_left (exp_pos _).le

theorem norm_expR {b g v k : ℕ} (H : GuardBounds b g v) (hb : 160 ≤ b)
    {Z : Finset ℕ} (hz : Z ⊆ range b) (hZ : 40*Z.card ≤ b) (hk : k+Z.card ≤ freeSize b g v)
    {L a : ℝ} (hl : 0 ≤ L) (hu : L ≤ 1/1024)
    (ha₀ : a ≤ 32) (hbias : 40*(Z.card:ℝ) ≤ ((freeSize b g v-Z.card-k:ℕ):ℝ)*a)
    (F : ℕ → ℂ) (hf : ∀ x ∈ range b, ‖F x‖ ≤ 1) (ha : ‖∑ d ∈ range b, F d‖ ≤ b*(a/2)) :
    let N : ℝ := (freeSize b g v-Z.card-k:ℕ)
    (∑ z ∈ rowsR b g v k Z, exp (L*(‖∑ d ∈ alphabetR b g v k Z z, F d‖/2))) ≤
      4*(scaleR b g v k Z * (prefactor*exp (N*L*(a+4*L)))) := by
  intro N
  have h₁ := (Complex.abs_re_le_norm _).trans ha
  have h₂ := (Complex.abs_im_le_norm _).trans ha
  rw [Complex.re_sum] at h₁
  rw [Complex.im_sum] at h₂
  have c := abs_expR (k:=k) H hb hz hZ hk hl hu ha₀ hbias (fun d => (F d).re)
    (fun d hd => (Complex.abs_re_le_norm _).trans (hf d hd)) h₁
  have e := abs_expR (k:=k) H hb hz hZ hk hl hu ha₀ hbias (fun d => (F d).im)
    (fun d hd => (Complex.abs_im_le_norm _).trans (hf d hd)) h₂
  rw [show ∀ x : ℝ, 4*x=2*x+2*x by intro x;ring]
  apply le_trans _ (add_le_add c e)
  rw [← sum_add_distrib]
  apply sum_le_sum
  intro z _
  rw [← Complex.re_sum,← Complex.im_sum]
  let w := ∑ d ∈ alphabetR b g v k Z z, F d
  have h := Complex.norm_le_abs_re_add_abs_im w
  rcases le_total |w.re| |w.im| with t|t
  · exact le_add_of_nonneg_of_le (exp_pos _).le
      (exp_le_exp.mpr (mul_le_mul_of_nonneg_left (by linarith : ‖w‖/2 ≤ |w.im|) hl))
  · exact le_add_of_le_of_nonneg
      (exp_le_exp.mpr (mul_le_mul_of_nonneg_left (by linarith : ‖w‖/2 ≤ |w.re|) hl)) (exp_pos _).le

theorem mean_powerR {b g v k s : ℕ} (H : GuardBounds b g v) (hb : 160 ≤ b)
    {Z : Finset ℕ} (hz : Z ⊆ range b) (hZ : 40*Z.card ≤ b) (hk : k+Z.card ≤ freeSize b g v)
    (hs : 0 < s) (hn : s ≤ freeSize b g v-Z.card-k) {a : ℝ} (ha : 0 ≤ a)
    (ha₀ : a ≤ 32) (hbias : 40*(Z.card:ℝ) ≤ ((freeSize b g v-Z.card-k:ℕ):ℝ)*a)
    (F : ℕ → ℂ) (hf : ∀ x ∈ range b, ‖F x‖ ≤ 1) (hm : ‖∑ d ∈ range b, F d‖ ≤ b*(a/2)) :
    let N : ℝ := (freeSize b g v-Z.card-k:ℕ)
    (∑ z ∈ rowsR b g v k Z, (‖∑ d ∈ alphabetR b g v k Z z, F d‖/N)^s) ≤
      scaleR b g v k Z * (4*prefactor*scalePower a N s ^ s) := by
  intro N
  have hn' : (s:ℝ) ≤ N := by unfold N;exact_mod_cast hn
  have hp : 0 < N := lt_of_lt_of_le (by positivity) hn'
  let X := a+1024*√((s:ℝ)/N)
  let L := (s:ℝ)/(N*X)
  obtain ⟨hx,hl,hu,he,hc⟩ := tilt hs hn' ha
  have ht := norm_expR (k:=k) H hb hz hZ hk hl hu ha₀ hbias F hf hm
  apply le_trans _ (le_trans (mul_le_mul_of_nonneg_left ht (by positivity : 0 ≤ (2*X)^s)) _)
  · rw [mul_sum]
    exact sum_le_sum fun i _ => power_exp hp hx (norm_nonneg _) he
  have hf' : 0 ≤ prefactor := by
    have := constant_nonneg
    unfold prefactor;positivity
  have h' : exp (N*L*(a+4*L)) ≤ exp 1 ^ s := by
    rw [← exp_nat_mul,mul_one]
    exact exp_le_exp.mpr hc
  change (2*X)^s * (4*(scaleR b g v k Z * (prefactor * exp (N*L*(a+4*L))))) ≤
    scaleR b g v k Z * (4*prefactor*(2*exp 1*X)^s)
  rw [show 2*exp 1*X=2*X*exp 1 by ring,mul_pow (2*X)]
  apply le_trans (b:=(2*X)^s * (4*(scaleR b g v k Z * (prefactor * exp 1 ^ s))))
  · have := scale_nnR b g v k Z;gcongr
  · exact le_of_eq (by ring)
end Cost
end
end AuxNiceness.C3

/- ActiveR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample Draw
open scoped Classical
attribute [local irreducible] budgetR scaleR
def magnitudeR (Z : Finset ℕ) (b g v k p q z j : ℕ) :=
  ‖∑ d ∈ alphabetR b g v k Z z, PhaseCode.freq b p q j ^ d‖ /
    ((freeSize b g v-Z.card-k:ℕ):ℝ)

theorem maximum_powerR {b g v k p q t : ℕ} {R : ℤ} (H : GuardBounds b g v)
    (hb : 160 ≤ b)
    {Z : Finset ℕ} (hz : Z ⊆ range b) (hZ : 40*Z.card ≤ b) (hk : k+Z.card ≤ freeSize b g v) (hq : 0 < q) (hr : 1 ≤ R)
    (hbias : 40*(Z.card:ℝ) ≤ ((freeSize b g v-Z.card-k:ℕ):ℝ)*(32/R))
    (hI : (active b p q t (2*R)).Nonempty)
    (hn : (active b p q t (2*R)).card ≤ freeSize b g v-Z.card-k) :
    let N : ℝ := (freeSize b g v-Z.card-k:ℕ)
    let I := active b p q t (2*R)
    (∑ z ∈ rowsR b g v k Z, (I.sup' hI (magnitudeR Z b g v k p q z))^I.card) ≤
      scaleR b g v k Z * (I.card * (4*prefactor*scalePower (32/R) N I.card ^ I.card)) := by
  intro N I
  have hr' : (0:ℝ) < R := by exact_mod_cast (by omega : (0:ℤ) < R)
  have bound : ∀ j ∈ I,
      (∑ z ∈ rowsR b g v k Z, (magnitudeR Z b g v k p q z j)^I.card) ≤
        scaleR b g v k Z * (4*prefactor*scalePower (32/R) N I.card ^ I.card) := by
    intro j hj
    have hu := alphabet_sum hq (by omega : 1 ≤ 2*R) hj
    have he : ‖∑ d ∈ range b, PhaseCode.freq b p q j ^ d‖ ≤ b*(32/(R:ℝ)/2) := by
      push_cast at hu
      field_simp
      linarith only [hu]
    have hr₁ : (1:ℝ) ≤ R := by exact_mod_cast hr
    exact mean_powerR H hb hz hZ hk (card_pos.mpr hI) hn (by positivity)
      (div_le_self (by norm_num) hr₁) hbias _
      (fun d _ => (PhaseCode.phase_norm _ _ _ _ _).le) he
  have h := sum_le_sum bound
  rw [sum_const,nsmul_eq_mul,sum_comm] at h
  rw [mul_left_comm (scaleR b g v k Z:ℝ)]
  apply le_trans _ h
  apply sum_le_sum
  intro z _
  obtain ⟨j,hj,hz⟩ := exists_mem_eq_sup' hI (magnitudeR Z b g v k p q z)
  rw [hz]
  exact single_le_sum (f:=fun i => magnitudeR Z b g v k p q z i ^ I.card) (fun i _ => by unfold magnitudeR;positivity) hj

theorem row_boundR {Z : Finset ℕ} {b g v k p q z : ℕ} {I : Finset ℕ} (H : GuardBounds b g v)
    (hi : I.Nonempty) (hn : 2*I.card ≤ freeSize b g v-Z.card-k) (hz : z ∈ rowsR b g v k Z) :
    let N : ℝ := (freeSize b g v-Z.card-k:ℕ)
    let μ := I.sup' hi (magnitudeR Z b g v k p q z)
    testNormR Z b g v k p q I z ≤
      (2*exp 2)^I.card * (μ^I.card + (√(I.card/N))^I.card) := by
  intro N μ
  have he := exactR H hz
  have hp := card_pos.mpr hi
  have hN : 0 < N := by unfold N;exact_mod_cast (by omega : 0 < freeSize b g v-Z.card-k)
  let y := √(I.card/N)
  have hy : 0 < y := by unfold y;positivity
  have hm : 0 ≤ μ := by
    obtain ⟨j,_,hj⟩ := exists_mem_eq_sup' hi (magnitudeR Z b g v k p q z)
    unfold μ;rw [hj];unfold magnitudeR;positivity
  let η := max μ y
  have hη : 0 < η := hy.trans_le (le_max_right _ _)
  unfold testNormR
  apply le_trans (injective_bound _ _ _ I.nodup_toList (by omega)
    (by rw [length_toList];omega) hη (fun j _ d _ => (PhaseCode.phase_norm _ _ _ _ _).le) _ _)
  · rw [length_toList,mul_pow]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    change η^I.card ≤ μ^I.card + y^I.card
    unfold η;rcases max_choice μ y with e|e <;> rw [e] <;> simp [pow_nonneg hm,pow_nonneg hy.le]
  · intro i h
    have hi' := mem_toList.mp h
    have hh : magnitudeR Z b g v k p q z i ≤ η :=
      (le_sup' (magnitudeR Z b g v k p q z) hi').trans (le_max_left _ _)
    rw [he,mul_comm]
    exact (div_le_iff₀ hN).mp hh
  · rw [he,length_toList]
    have h := pow_le_pow_left₀ hy.le (le_max_right μ y) 2
    rw [show y^2 = I.card/N from Real.sq_sqrt (by positivity)] at h
    rw [mul_comm]
    exact (div_le_iff₀ hN).mp h

theorem active_averageR {b g v k p q t : ℕ} {R : ℤ} (H : GuardBounds b g v)
    (hb : 160 ≤ b)
    {Z : Finset ℕ} (hz : Z ⊆ range b) (hZ : 40*Z.card ≤ b) (hk : k+Z.card ≤ freeSize b g v) (hq : 0 < q) (hr : 1 ≤ R)
    (hbias : 40*(Z.card:ℝ) ≤ ((freeSize b g v-Z.card-k:ℕ):ℝ)*(32/R))
    (hi : (active b p q t (2*R)).Nonempty)
    (hn : 2*(active b p q t (2*R)).card ≤ freeSize b g v-Z.card-k) :
    let N : ℝ := (freeSize b g v-Z.card-k:ℕ)
    let I := active b p q t (2*R)
    (∑ z ∈ rowsR b g v k Z, testNormR Z b g v k p q I z) ≤
      scaleR b g v k Z * ((2*exp 2)^I.card *
        (I.card * (4*prefactor*scalePower (32/R) N I.card ^ I.card) + (√(I.card/N))^I.card)) := by
  intro N I
  have h := maximum_powerR H hb hz hZ hk hq hr hbias hi (by omega : (active b p q t (2*R)).card ≤ freeSize b g v-Z.card-k)
  apply le_trans (sum_le_sum fun z hz => row_boundR (p:=p) (q:=q) H hi hn hz)
  simp only [← mul_sum,sum_add_distrib,sum_const,nsmul_eq_mul]
  rw [mul_left_comm (scaleR b g v k Z),mul_add (scaleR b g v k Z)]
  exact mul_le_mul_of_nonneg_left (add_le_add h (mul_le_mul_of_nonneg_right (baseR H hz (by omega)) (by positivity))) (by positivity)
end Cost
end
end AuxNiceness.C3

/- DecayR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
open Draw
attribute [local irreducible] budgetR scaleR

theorem decay_oneR {b s g v p q t m : ℕ} (H : GuardBounds b g v)
    (he : b=2^s) (hb : 160 ≤ b) (hs : 8 ≤ s)
    {Z : Finset ℕ} (hz : Z ⊆ range b) (hu : 40*Z.card*2^(s/4) ≤ b)
    (hp : 0 < p) (hpq : p < q) (hc : q.Coprime b) (hm : q ≤ b^m) (ht : 3*m ≤ t)
    (hsize : 2*t ≤ rootLen b) (hwidth : t ≤ 2*(g-v))
    (budget : phaseConstant^8*(t:ℝ) ≤ b) :
    let k := (support b p q t).card
    phaseMeanR Z b g v p q t ^ 24 ≤ ((k:ℝ)/b)^k := by
  intro k
  let R := (2:ℤ)^(s/4)
  let I := active b p q t (2*R)
  let a := I.card
  let N := freeSize b g v-Z.card-(t-a)
  have hr : 1 ≤ R := one_le_pow₀ (by norm_num)
  have hR : 2*(2*R)^2 ≤ (b:ℤ) := by
    unfold R
    rw [he,Nat.cast_pow,Nat.cast_ofNat,← pow_succ',← pow_mul,← pow_succ']
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  obtain ⟨hI,hi⟩ := active_nonempty hp hpq hc (by omega : 1 ≤ 2*R) hR hm ht
  have h₁ : a ≤ k := card_le_card (filter_subset _ _)
  have h₂ : k ≤ t := (card_le_card (filter_subset _ _)).trans (card_range t).le
  have ha : 1 ≤ a := card_pos.mpr hI
  have hZ : 40*Z.card ≤ b := (Nat.le_mul_of_pos_right _ (by positivity : 0 < 2^(s/4))).trans hu
  have hn : b ≤ 16*N := by unfold N freeSize rootLen;unfold rootLen at hsize;omega
  have hn' : (b:ℝ) ≤ 16*(N:ℝ) := by exact_mod_cast hn
  have hx : 40*(Z.card:ℝ) ≤ (N:ℝ)*(32/R) := by
    have h : 40*(Z.card:ℝ)*R ≤ b := by unfold R;push_cast;exact_mod_cast hu
    rw [← mul_div_assoc,le_div_iff₀ (by positivity)]
    linarith only [h,hn',Nat.cast_nonneg (α:=ℝ) N]
  have hw : 2*a ≤ N := by unfold N freeSize rootLen;unfold rootLen at hsize;omega
  have ht' : t ≤ freeSize b g v-Z.card := by unfold freeSize rootLen;unfold rootLen at hsize;omega
  have hm' := active_averageR (k:=t-a) H hb hz hZ (by omega) (hp.trans hpq) hr hx hI hw
  have hf : I ⊆ range t := fun _ h => (mem_filter.mp (mem_filter.mp h).1).1
  have hd := normalizeR Z (p:=p) (q:=q) H hf ht' (repeatedBound N R a) hm'
  have h₀ : 0 ≤ phaseMeanR Z b g v p q t := by
    unfold phaseMeanR
    exact div_nonneg (sum_nonneg fun _ _ => by unfold rationalMean;positivity) (budget_nonnegR _ _ _ _)
  rcases eq_or_lt_of_le (budget_nonnegR b g v Z) with hz₀|hbu
  · simp [phaseMeanR,← hz₀];positivity
  have hh : phaseMeanR Z b g v p q t ≤ repeatedBound N R a := by
    rw [phaseMeanR,div_le_iff₀ hbu,mul_comm]
    apply le_trans _ hd
    apply sum_le_sum;intro n _
    exact (literal_mean (by omega : 0 < b) p q t (freeR b g v Z n) (sdiff_subset.trans sdiff_subset)).symm.le
  apply (pow_le_pow_left₀ h₀ hh 24).trans
  have hR' : (b:ℝ) ≤ 16*(R:ℝ)^4 := by
    unfold R
    rw [he,Nat.cast_pow,Nat.cast_ofNat,Int.cast_pow,Int.cast_ofNat,← pow_mul,
      show (16:ℝ)=2^4 by norm_num,← pow_add]
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  exact bound_decay ha h₁ hi hr (by positivity) hR' hn'
    ((mul_le_mul_of_nonneg_left (Nat.cast_le.mpr h₂) (by positivity : (0:ℝ) ≤ phaseConstant^8)).trans budget)
end Cost
end
end AuxNiceness.C3


/- ScaleR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
def allowanceR (b s : ℕ) := b/(40*2^(s/4))
theorem allowance_sizeR {b s : ℕ} : 40*allowanceR b s ≤ b := by
  have h := Nat.div_mul_le_self b (40*2^(s/4))
  rw [← mul_assoc,mul_comm _ 40] at h
  exact (Nat.le_mul_of_pos_right _ (by positivity : 0 < 2^(s/4))).trans h

set_option linter.constructorNameAsVariable false in
theorem all_decayR {G : ℕ} (hg : 603536 ≤ G) :
    ∃ i : ℕ, ∀ s ≥ i, ¬ 4 ∣ s → ∀ b : ℕ, b=2^s →
      let g := gapFor b s G
      let v := extraFor b s
      ∀ Z ⊆ range b, Z.card ≤ allowanceR b s →
        decayR Z b g v (cutoff b 10) (2*(g-v)) := by
  obtain ⟨i,hi⟩ := exists_nat_gt (2*(G:ℝ)*phaseConstant^8)
  refine ⟨i+100*G,?_⟩
  intro s hs ha b he g v Z hz hu x hx
  have hb : s < b := he.symm ▸ Nat.lt_two_pow_self
  have H := guard_bounds (G:=G) he (by omega) (by omega) ha
  have hz' : 40*Z.card*2^(s/4) ≤ b := by
    rw [mul_comm 40,mul_assoc]
    exact (Nat.le_div_iff_mul_le (by positivity : 0 < 40*2^(s/4))).mp hu
  let m := 8*(24*10+1)*(b/s)
  have hq := identifies he (by omega) (cutoff_bound (by omega) 10)
  have hm : x.2 ≤ b^m := hx.2.2.1.trans ((Nat.le_mul_of_pos_left _
    (hx.1.trans_le (hx.2.1.le.trans hx.2.2.1))).trans hq)
  have ht : 3*m ≤ 2*(g-v) := by
    have hh := Nat.mul_le_mul_right (b/s) hg
    unfold m g v gapFor extraFor;omega
  have hl : 2*(2*(g-v)) ≤ rootLen b := by
    have hh := (Nat.mul_le_mul_right (b/s) (show 100*G ≤ s by omega)).trans (Nat.mul_div_le b s)
    rw [mul_assoc] at hh
    unfold g gapFor rootLen;omega
  apply decay_oneR H he (by omega) (by omega) hz hz' hx.1 hx.2.1 hx.2.2.2.1 hm ht hl le_rfl
  exact scaled (G:=G) (s:=s) (pow_nonneg (by linarith only [phase_constant_large]) _)
    (hi.le.trans (Nat.cast_le.mpr (by omega))) (by unfold g;omega)
end Cost
end
end AuxNiceness.C3


/- FinishR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
def exteriorConstantR : ℝ := 2*guardConstant+2
theorem exterior_constant_nn : 0 ≤ exteriorConstantR := by
  unfold exteriorConstantR;linarith only [constant_nonneg]

theorem upperR {G : ℕ} (hg : 603536 ≤ G) :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
      ∀ Z ⊆ range b, Z.card ≤ allowanceR b s →
      ((avoiding b (Xset b) (cubeExterior b) Z).card:ℝ) ≤
        exteriorConstantR * fill b (b-Z.card) (b-rootLen b) * (A b).card := by
  obtain ⟨i,h⟩ := all_decayR hg
  have hg' : 48000 ≤ G := by omega
  obtain ⟨j,hj⟩ := uniformR (A:=2) (C:=24*10+1) hg' (by decide) (by unfold blocks;omega)
  refine ⟨i+j+6320*(G+100000),?_⟩
  intro s hs ha b he Z hz hu
  have H := guard_bounds (G:=G) he (by omega) hg' ha
  have hb := H.base
  have hh := (Nat.mul_le_mul_left 40 hu).trans allowance_sizeR
  have hd := h s (by omega) ha b he Z hz hu
  have hc : lowChargeR b (gapFor b s G) (extraFor b s) Z := by
    apply charge_decayR H hz (by omega)
    apply hj s (by omega) ha b he _ (cutoff_bound (by omega) 10) _ (by omega) (by omega) Z hz (by omega) _ hd
    unfold freeSize rootLen;omega
  have hx := square_avoidanceR (G:=G) he (by omega) hg' ha hz (by omega) hc
  have ht : Z.card < rootLen b := by unfold rootLen;omega
  unfold exteriorConstantR
  apply avoided_upper (v:=extraFor b s) Z H.gap ht.le (by unfold err;positivity) (avoided_error hb ht) hx
  have hh' := (abs_le.mp (cube_avoidance (G:=G) he ((Nat.le_add_left _ (i+j)).trans hs) ha Z hz)).2
  unfold countU at hh'
  exact (sub_le_iff_le_add.mp hh').trans_eq (add_comm _ _)

theorem exterior_inclusionR :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b=2^s →
      (∀ Z ⊆ range b, Z.card ≤ allowanceR b s →
       ((avoiding b (Xset b) (cubeExterior b) Z).card:ℝ) ≤
         2*exteriorConstantR*inclusion b (rootLen b) Z.card*(Xset b).card) ∧
      ∀ (I : Finset ℕ) (x : ℕ → ℕ → ℝ) (r t : ℝ),
      (∀ i ∈ I, ∀ d ∈ range b, 0 ≤ x i d ∧ x i d ≤ r) → r ≤ 1 →
      I.card * (2*exteriorConstantR*exp (rootLen b*r^2-t) + exp (4*r*b-t)/2^(allowanceR b s)) ≤ (1:ℝ)/8 →
      exteriorMass b * (A b).card / 2 ≤ ((good b (typical b I x t)).card:ℝ) := by
  obtain ⟨i,h⟩ := upperR (G:=603536) (by decide)
  obtain ⟨j,hj⟩ := full_comparisons (G:=603536) (by decide)
  refine ⟨i+j+18,?_⟩
  intro s hs ha b he
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 18 ≤ b := by omega
  have H := hj s (by omega) ha b he
  have hu := h s (by omega) ha b he
  have hk : allowanceR b s ≤ rootLen b := by
    have := allowance_sizeR (b:=b) (s:=s)
    unfold rootLen;omega
  constructor
  · intro Z hz hn
    exact final_inclusion Z hb H (hn.trans hk) exterior_constant_nn (hu Z hz hn)
  intro I x r t hx hr hq
  exact grid_exterior hb H hk exterior_constant_nn hu I x hx hr hq
end Cost
end
end AuxNiceness.C3


/- BudgetR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
theorem grid_budgetR {b K N : ℕ} {r : ℝ} (hs : 8*r*b ≤ K)
    (hn : 8*(N:ℝ)*(2*exteriorConstantR+1) ≤ exp (b*r^2)) :
    N * (2*exteriorConstantR*exp (rootLen b*r^2-2*b*r^2) +
      exp (4*r*b-2*b*r^2)/2^K) ≤ (1:ℝ)/8 := by
  have hc := exterior_constant_nn
  have hl : (rootLen b:ℝ) ≤ b := by exact_mod_cast (show rootLen b ≤ b by unfold rootLen;omega)
  have hp : exp ((K:ℝ)*(1/2)) ≤ 2^K := by
    rw [Real.exp_nat_mul]
    exact pow_le_pow_left₀ (exp_pos _).le
      ((exp_bound_div_one_sub_of_interval (by norm_num) (by norm_num)).trans (by norm_num)) _
  have ha : exp (rootLen b*r^2-2*b*r^2) ≤ exp (-(b*r^2)) := by
    apply exp_le_exp.mpr
    linarith only [mul_le_mul_of_nonneg_right hl (sq_nonneg r)]
  have hd : exp (4*r*b-2*b*r^2)/2^K ≤ exp (-(b*r^2)) := by
    rw [div_le_iff₀ (by positivity)]
    apply le_trans _ (mul_le_mul_of_nonneg_left hp (exp_pos _).le)
    rw [← exp_add,exp_le_exp]
    linarith only [hs,mul_nonneg (Nat.cast_nonneg (α:=ℝ) b) (sq_nonneg r)]
  apply (mul_le_mul_of_nonneg_left
    (add_le_add (mul_le_mul_of_nonneg_left ha (by positivity : 0 ≤ 2*exteriorConstantR)) hd)
    (Nat.cast_nonneg N)).trans
  rw [← add_one_mul,← mul_assoc,exp_neg,← div_eq_mul_inv,div_le_iff₀ (exp_pos _)]
  linarith only [hn]
end Cost
end
end AuxNiceness.C3


/- GridR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
def balancedR (b : ℕ) (I : Finset ℕ) (f : ℕ → ℕ → ℝ) (r : ℝ) (n : ℕ) :=
  ∀ i ∈ I, |(∑ d ∈ unused b (cubeExterior b n), f i d) -
    ((rootLen b:ℝ)/b)*(∑ d ∈ range b, f i d)| < 4*b*r

theorem balanced_countR :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b=2^s →
    ∀ (I : Finset ℕ) (f : ℕ → ℕ → ℝ) (r : ℝ),
    (∀ i ∈ I, ∀ d ∈ range b, |f i d| ≤ 1) → 0 < r →
    8*r*b ≤ allowanceR b s →
    16*I.card*(2*exteriorConstantR+1) ≤ exp (b*r^2) →
    exteriorMass b * (A b).card / 2 ≤ ((good b (balancedR b I f r)).card:ℝ) := by
  obtain ⟨j,h⟩ := exterior_inclusionR
  refine ⟨j+18,?_⟩
  intro s hs ha b he I f r hf hr hk hn
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 18 ≤ b := by omega
  have hc := exterior_constant_nn
  have hr' : r ≤ 1 := by
    have hu : (allowanceR b s:ℝ) ≤ b := by
      exact_mod_cast (show allowanceR b s ≤ b from Nat.div_le_self _ _)
    have hh : (0:ℝ) < b := by exact_mod_cast (show 0 < b by omega)
    apply le_of_mul_le_mul_right _ hh
    linarith only [hk,hu,hh]
  let J := I.image (fun i => 2*i) ∪ I.image (fun i => 2*i+1)
  let F := fun (j d : ℕ) => if j%2=0 then f (j/2) d else -f (j/2) d
  let x := fun j d => r/2*(1+F j d)
  have hx : ∀ j ∈ J, ∀ d ∈ range b, 0 ≤ x j d ∧ x j d ≤ r := by
    intro k hk' d hd
    have hi : k/2 ∈ I := by
      rcases mem_union.mp hk' with h'|h' <;>
        obtain ⟨i,hi,rfl⟩ := mem_image.mp h' <;>
        convert hi using 1 <;> omega
    have hu := abs_le.mp (hf _ hi d hd)
    have hw : -1 ≤ F k d ∧ F k d ≤ 1 := by
      unfold F;split <;> constructor <;> linarith only [hu.1,hu.2]
    unfold x
    constructor
    · exact mul_nonneg (by positivity) (by linarith only [hw.1])
    · nlinarith only [mul_le_mul_of_nonneg_left hw.2 hr.le]
  have hj : (J.card:ℝ) ≤ 2*I.card := by
    have hu : J.card ≤ I.card+I.card := (card_union_le _ _).trans (Nat.add_le_add card_image_le card_image_le)
    rw [two_mul];exact_mod_cast hu
  have hp := grid_budgetR (N:=J.card) hk (by
    linarith only [hn,mul_le_mul_of_nonneg_right hj (show 0 ≤ 2*exteriorConstantR+1 by positivity)])
  apply ((h s (by omega) ha b he).2 J x r _ hx hr' hp).trans
  apply Nat.cast_le.mpr
  apply card_le_card
  intro n hn'
  obtain ⟨han,hd,hh⟩ := mem_filter.mp hn'
  refine mem_filter.mpr ⟨han,hd,?_⟩
  intro i hi
  have aux (k) (hm : k ∈ J) :
      (∑ d ∈ unused b (cubeExterior b n), F k d) -
        ((rootLen b:ℝ)/b)*(∑ d ∈ range b, F k d) < 4*b*r := by
    have hu := sub_lt_iff_lt_add'.mpr (hh k hm)
    unfold x at hu
    rw [centered_test hb (mem_filter.mpr ⟨han,hd⟩)] at hu
    apply lt_of_mul_lt_mul_left _ (by positivity : 0 ≤ r/2)
    linarith only [hu]
  have h₁ := aux (2*i) (mem_union_left _ (mem_image_of_mem _ hi))
  have h₂ := aux (2*i+1) (mem_union_right _ (mem_image_of_mem _ hi))
  have ep : F (2*i) = f i := by funext d;simp [F]
  have em : F (2*i+1) = fun d => -f i d := by
    funext d;simp [F,show (2*i+1)/2=i by omega,show (2*i+1)%2=1 by omega]
  rw [ep] at h₁
  simp only [em,sum_neg_distrib,mul_neg] at h₂
  exact abs_lt.mpr ⟨by linarith only [h₂],h₁⟩
end Cost
end
end AuxNiceness.C3


/- EndR -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
/-- A sufficient middle estimate. The test family may depend on the base. -/
theorem conj3_of_balanced_middleR (S : ℕ)
    (mid : ∀ s ≥ S, ¬ 4 ∣ s → ∀ b : ℕ, b=2^s →
      ∃ (I : Finset ℕ) (f : ℕ → ℕ → ℝ) (r : ℝ),
        (∀ i ∈ I, ∀ d ∈ range b, |f i d| ≤ 1) ∧ 0 < r ∧
        8*r*b ≤ allowanceR b s ∧
        16*I.card*(2*exteriorConstantR+1) ≤ exp (b*r^2) ∧
        let T := good b (balancedR b I f r)
        middleMass b * T.card / 2 ≤
          ∑ n ∈ T, ∏ i ∈ range (rootLen b), mask b n i) : conj3 := by
  obtain ⟨j,h⟩ := balanced_countR
  refine ⟨max 100 (2^(S+j)),?_⟩
  intro b hf hb
  obtain ⟨s,_,ha,he⟩ := hf
  have hs : S+j ≤ s := by
    by_contra! hc
    have hp : (2:ℕ)^s < 2^(S+j) := Nat.pow_lt_pow_right (by decide) hc
    omega
  obtain ⟨I,f,r,hf',hr,hk,hn,hm⟩ := mid s (by omega) ha b he
  have hx := h s (by omega) ha b he I f r hf' hr hk hn
  dsimp only at hm
  rw [count_eq] at hm
  have hn : 0 ≤ middleMass b := by unfold middleMass; positivity
  calc
    _ ≤ benchmark b / 4 * (A b).card :=
      mul_le_mul_of_nonneg_right (rate b (by omega)) (by positivity)
    _ = middleMass b * (exteriorMass b * (A b).card / 2) / 2 := by
      rw [← factorization]; ring
    _ ≤ middleMass b * (good b (balancedR b I f r)).card / 2 :=
      div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hx hn) (by norm_num)
    _ ≤ _ := hm
    _ ≤ _ := by
      apply Nat.cast_le.mpr
      apply card_le_card
      intro n hn'
      obtain ⟨hg,hm'⟩ := mem_filter.mp hn'
      exact mem_filter.mpr ⟨(mem_filter.mp hg).1,hm'⟩
end Cost
end
end AuxNiceness.C3







































































