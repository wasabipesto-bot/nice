import AuxComparison

/- RootU -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
def rootU (b g n : ℕ) (U : Finset ℕ) :=
  diffC b g (U.toList ++ afterSquare b n g) (lowC b g n,highC b g n)

theorem passU {b : ℕ} {U : Finset ℕ} (hu : U ⊆ range b)
    {w : List ℕ} (hw : w.toFinset ⊆ range b) :
    pass (range b) (U.toList ++ w) = if w.Nodup ∧ U ⊆ unused b w then 1 else 0 := by
  rw [pass_perm _ (List.perm_append_comm)]
  have he : (w ++ U.toList).Nodup ↔ w.Nodup ∧ U ⊆ unused b w := by
    rw [List.nodup_append,and_iff_right U.nodup_toList]
    apply and_congr_right;intro _
    constructor
    · intro hd x hx
      exact mem_sdiff.mpr ⟨hu hx,fun hh => hd x (List.mem_toFinset.mp hh) x (mem_toList.mpr hx) rfl⟩
    intro hs x hx y hy e
    subst y
    exact (mem_sdiff.mp (hs (mem_toList.mp hy))).2 (List.mem_toFinset.mpr hx)
  simp [pass,test,hw,hu,he]

theorem root_exactU {b g n : ℕ} (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b) (ha : n ∈ A b)
    {U : Finset ℕ} (hu : U ⊆ range b) :
    (rootU b g n U).re = (if (cubeExterior b n).Nodup ∧ U ⊆ unused b (cubeExterior b n) then 1 else 0) -
      fill b (rootLen b+2*g-U.card) (2*g) *
      (if (afterSquare b n g).Nodup ∧ U ⊆ unused b (afterSquare b n g) then 1 else 0) := by
  have hp := cube_perm g hb ha
  have hv := exterior_valid (n:=n) (by omega : 1 < b)
  have hw := (split_valid hp hv).1
  have hl := (exterior_lengths (g:=g) (v:=0) hb ha hg).2.1
  have he : b-(U.toList ++ afterSquare b n g).length=rootLen b+2*g-U.card := by simp only [List.length_append,length_toList];omega
  rw [rootU,diffC,Complex.ofReal_re,projection_exact (by omega),he,rowC,
    ← cube_digits hb hg ha,List.append_assoc,← pass_perm _ (hp.append_left U.toList),passU hu hv,passU hu hw]

def countU (b g : ℕ) (U : Finset ℕ) :=
  ((avoiding b (Xset b) (cubeExterior b) U).card:ℝ) -
    fill b (rootLen b+2*g-U.card) (2*g) *
      (avoiding b (X₁set b g) (fun n => afterSquare b n g) U).card

theorem count_exactU {b g : ℕ} (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b)
    {U : Finset ℕ} (hu : U ⊆ range b) :
    (∑ n ∈ A b, rootU b g n U).re = countU b g U := by
  rw [Complex.re_sum,sum_congr rfl (fun n hn => root_exactU hb hg hn hu),sum_sub_distrib,← mul_sum]
  simp [countU,avoiding,Xset,X₁set,filter_filter]
end Cost
end
end AuxNiceness.C3

/- KeyU -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
def liftU (U : Finset ℕ) (k : Key) : Key := (U ∪ k.1,k.2)
def keysU (b : ℕ) (U : Finset ℕ) := (keys b).filter (fun k => Disjoint U k.1)

theorem sample_exactU {b g t n : ℕ} (hb : 18 ≤ b) (hd : g+t+3 ≤ rootLen b) (ha : n ∈ A b)
    {k : Key} (hm : matchesKey b (g+t) n k) {U : Finset ℕ} (hu : Disjoint U k.1) :
    sampleC b g t n (liftU U k) = rootU b g n U := by
  let w := lowDigits b (central b (g+t) n) (2*(g+t))
  have he : (U.toList ++ k.1.toList).Nodup := by
    rw [List.nodup_append]
    refine ⟨U.nodup_toList,k.1.nodup_toList,?_⟩
    intro x hx y hy e
    subst y
    exact disjoint_left.mp hu (mem_toList.mp hx) (mem_toList.mp hy)
  have hh : (U ∪ k.1).toList.Perm (U.toList ++ k.1.toList) := by
    apply (List.perm_ext_iff_of_nodup (nodup_toList _) he).mpr
    simp
  have hx : (w ++ ((U ∪ k.1).toList ++ k.2.toList)).Perm
      (U.toList ++ (w ++ (k.1.toList ++ k.2.toList))) := by
    apply ((hh.append_right k.2.toList).append_left w).trans
    simpa only [List.append_assoc] using
      (List.perm_append_comm (l₁:=w) (l₂:=U.toList)).append_right (k.1.toList ++ k.2.toList)
  have h := ((inventory_perm hm.1).append (inventory_perm hm.2)).append_left w
  have hy := (hx.trans ((h.trans (side_perm hb hd ha)).append_left U.toList)).append_right
    (retainC b g t (lowC b (g+t) n) (highC b (g+t) n))
  rw [List.append_assoc U.toList] at hy
  have hp := hy.trans ((retain_exact hb hd ha).append_left U.toList)
  unfold sampleC testC keptC sideList liftU rootU diffC
  dsimp only
  rw [free_exact (by omega),projection_exact (by omega),projection_exact (by omega),
    hp.length_eq,pass_perm _ hp,rowC,rowC,pass_perm _ (hp.append_right _)]

theorem coversU {b g t n : ℕ} (hb : 18 ≤ b) (hd : g+t+3 ≤ rootLen b) (ha : n ∈ A b)
    {U : Finset ℕ} (hn : (afterSquare b n g).Nodup) (hs : U ⊆ unused b (afterSquare b n g)) :
    ∃ k ∈ keysU b U, matchesKey b (g+t) n k := by
  obtain ⟨k,hk,hm⟩ := coversC hb hd ha hn
  refine ⟨k,mem_filter.mpr ⟨hk,disjoint_left.mpr ?_⟩,hm⟩
  intro x hx hy
  apply (mem_sdiff.mp (hs hx)).2
  rw [← hm.1.2.2] at hy
  apply List.mem_toFinset.mpr
  apply (retain_exact hb hd ha).mem_iff.mp
  apply List.mem_append_left
  apply (side_perm hb hd ha).mem_iff.mp
  exact List.mem_append_right _ (List.mem_append_left _ (List.mem_toFinset.mp hy))
end Cost
end
end AuxNiceness.C3

/- GroupsU -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
variable {ι : Type}
theorem zeroU {b g n : ℕ} (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b) (ha : n ∈ A b)
    {U : Finset ℕ} (hu : U ⊆ range b)
    (hd : ¬ ((afterSquare b n g).Nodup ∧ U ⊆ unused b (afterSquare b n g))) : rootU b g n U = 0 := by
  have h : ¬ ((cubeExterior b n).Nodup ∧ U ⊆ unused b (cubeExterior b n)) := by
    intro he
    have hp := cube_perm g hb ha
    apply hd
    refine ⟨(List.nodup_append.mp (hp.nodup_iff.mp he.1)).1,?_⟩
    intro x hx
    exact mem_sdiff.mpr ⟨hu hx,fun hm => (mem_sdiff.mp (he.2 hx)).2
      (List.mem_toFinset.mpr (hp.mem_iff.mpr (List.mem_append_left _ (List.mem_toFinset.mp hm))))⟩
  apply Complex.ext
  · rw [root_exactU hb hg ha hu,ite_eq_right h,ite_eq_right hd];simp
  · simp [rootU,diffC]

def groupU (b g t : ℕ) (k j : Key) :=
  ∑ n ∈ (A b).filter (fun n => matchesKey b (g+t) n k), sampleC b g t n j

theorem groupsU {b g t : ℕ} (hb : 18 ≤ b) (hd : g+t+3 ≤ rootLen b)
    {U : Finset ℕ} (hu : U ⊆ range b) :
    ∑ k ∈ keysU b U, groupU b g t k (liftU U k) = ∑ n ∈ A b, rootU b g n U := by
  unfold groupU
  simp only [sum_filter]
  rw [sum_comm]
  apply sum_congr rfl;intro n ha
  by_cases h : ∃ k ∈ keysU b U, matchesKey b (g+t) n k
  · obtain ⟨k,hk,hm⟩ := h
    rw [sum_eq_single_of_mem k hk,ite_eq_left hm,sample_exactU hb hd ha hm (mem_filter.mp hk).2]
    intro j _ hj
    apply ite_eq_right
    intro ht
    exact hj (Prod.ext (ht.1.2.2.symm.trans hm.1.2.2) (ht.2.2.2.symm.trans hm.2.2.2))
  rw [sum_eq_zero (fun k hk => ite_eq_right (show ¬ matchesKey b (g+t) n k from fun ht => h ⟨k,hk,ht⟩))]
  exact (zeroU hb (by omega) ha hu (fun hn => h (coversU hb hd ha hn.1 hn.2))).symm
end Cost
end
end AuxNiceness.C3

/- WeightedU -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def termU (b g t : ℕ) (k j : Key) (n : ℕ) : ℂ :=
  if len b (n^2)+len b (n^3)=b ∧ DigitSumOK b 2 3 n ∧ matchesKey b (g+t) n k
    then sampleC b g t n j else 0

theorem termU_eq {b : ℕ} (hb : 1 < b) (g t : ℕ) (k j : Key) (x z : ℕ) :
    termU b g t k j (x+b^(rootLen b-(g+t))*z) =
    ∑ r ∈ range (b-1), lw b (g+t) r k x * (uw b (g+t) r k x z * valueC b g t j x z) := by
  rw [sum_eq_single_of_mem (x%(b-1)) (mem_range.mpr (Nat.mod_lt _ (by omega)))]
  · unfold termU matchesKey lw uw valueC
    simp only [bottom_period hb,sum_period b x,true_and]
    split_ifs <;> simp_all
  intro r _ hr
  simp [lw,Ne.symm hr]

theorem weightedU {b g t v : ℕ} (H : GuardBounds b (g+t) v) (k j : Key) :
    groupU b g t k j = ∑ r ∈ range (b-1),
      original (b^(rootLen b-(g+t))) (b^(g+t)) (lw b (g+t) r k) (uw b (g+t) r k) (valueC b g t j) := by
  have hb := H.base
  have hg := H.gap
  have he : groupU b g t k j = ∑ n ∈ range (b^rootBound b 2 3), termU b g t k j n := by
    unfold groupU A sieveRoots lengthRoots
    simp only [filter_filter,sum_filter,termU,and_assoc]
  rw [he,show rootBound b 2 3=rootLen b by unfold rootLen rootBound;omega,
    show b^rootLen b=b^(rootLen b-(g+t))*b^(g+t) by rw [← pow_add,Nat.sub_add_cancel (by omega)],
    complex_blocks]
  unfold original
  rw [sum_comm (s:=range (b-1))]
  apply sum_congr rfl;intro z _
  rw [sum_comm (s:=range (b-1))]
  apply sum_congr rfl;intro x _
  rw [Nat.add_comm _ x,termU_eq (by omega)]


theorem sum_modesU (b g t r : ℕ) (k j : Key) :
    let d := g+t
    let W := original (b^(rootLen b-d)) (b^d) (lw b d r k) (uw b d r k)
    W (valueC b g t j) = W (readC b d (modeC false b g t j)) +
      W (readC b d (modeC true b g t j)) := by
  simp only [original,mode_split,mul_add,sum_add_distrib]


end Cost
end
end AuxNiceness.C3

/- MomentU -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem by_inventoryU {b g t : ℕ} (hb : 18 ≤ b) (hd : g+t+3 ≤ rootLen b)
    {U : Finset ℕ} (hu : U ⊆ range b)
    (h : ∀ k ∈ keysU b U, ‖groupU b g t k (liftU U k)‖ ≤ (b:ℝ)*exp (-9*(b:ℝ))*(A b).card) :
    |countU b g U| ≤ err b := by
  rw [← count_exactU hb (by omega) hu,← groupsU hb hd hu]
  apply (Complex.abs_re_le_norm _).trans
  apply (sum_cap _ _ h).trans
  apply le_trans (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr
    (show (keysU b U).card ≤ (keys b).card from card_filter_le _ _)) (by positivity))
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

theorem momentU {b g t v : ℕ} (H : GuardBounds b (g+t) v)
    (hy : 0 < cubeWindow b (g+t)) (hu : shiftWindow b (g+t) ≤ b^(rootLen b-(g+t)))
    (hh : 2*cubeWindow b (g+t) ≤ shiftWindow b (g+t))
    (hm : cubeMoment b g t)
    (hs : (b:ℝ)^(rootLen b-(g+t))*b^(g+t)*exp (-10*(b:ℝ)) +
      shiftLoss b (g+t) (shiftWindow b (g+t)) ≤ exp (-9*(b:ℝ))*(A b).card) :
    ∀ U ⊆ range b, |countU b g U| ≤ err b := by
  intro U hU
  apply by_inventoryU H.base H.gap hU
  intro k hk
  have hj : liftU U k ∈ keys b := by
    obtain ⟨h₁,h₂⟩ := mem_product.mp (mem_filter.mp hk).1
    exact mem_product.mpr ⟨mem_powerset.mpr (union_subset hU (mem_powerset.mp h₁)),h₂⟩
  rw [weightedU H]
  apply le_trans (sum_cap _ _ (C:=exp (-9*(b:ℝ))*(A b).card) ?_) ?_
  swap
  · rw [card_range,mul_assoc]
    exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.sub_le _ _)) (by positivity)
  intro r _
  let d := g+t
  let Y := cubeWindow b d
  have hb := H.base
  have ha : ∀ x, ‖lw b d r k x‖ ≤ 1 := by intro x;unfold lw;split <;> simp
  have hz : ∀ x z, ‖uw b d r k x z‖ ≤ 1 := by intro x z;unfold uw;dsimp only;split <;> simp
  have hw (i : Bool) :
      ‖original (b^(rootLen b-d)) (b^d) (lw b d r k) (uw b d r k)
        (readC b d (modeC i b g t (liftU U k)))‖ ≤
      (b:ℝ)^(rootLen b-d)*b^d*(exp (-10*(b:ℝ))/2) + shiftLoss b d Y := by
    have hf : ∀ x z, ‖readC b d (modeC i b g t (liftU U k)) x z‖ ≤ 3 := by
      intro x z
      simp only [readC,Complex.norm_real,Real.norm_eq_abs]
      exact (mode_bound (by omega : 0 < b) i _ _ _ _ _ _).trans (by norm_num)
    apply (comparison_reduction _ _ _ _ _ _ ha hz hf hy (by positivity) (hm _ hj i)).trans
    rw [Nat.cast_pow,Nat.cast_pow]
    exact add_le_add le_rfl (shift_bound H (by omega : cubeWindow b (g+t) ≤ _) r k)
  rw [sum_modesU]
  apply (norm_add_le _ _).trans
  apply (add_le_add (hw false) (hw true)).trans
  apply le_trans _ hs
  unfold d Y
  linarith only [half_cost hh]

end Cost
end
end AuxNiceness.C3

/- FinalU -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem reductionU {s b G : ℕ} (he : b=2^s) (hs : 10*(G+100000) ≤ s)
    (ha : ¬ 4 ∣ s) (hm : cubeMoment b (gapFor b s G) (collar b s)) :
    ∀ U ⊆ range b, |countU b (gapFor b s G) U| ≤ err b := by
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hg : 48000 ≤ G+100000 := (by decide : 48000 ≤ 100000).trans (Nat.le_add_left _ _)
  obtain ⟨hy,hh⟩ := cube_window_bounds he (by omega) (gapFor b s G)
  have h := guard_bounds he hs hg ha
  have hw := (window_size he hs hg).2
  have hu := shift_budget (by omega : 300 ≤ b) (parameter_room he hs hg).2 (root_population he hs hg ha)
  rw [show gapFor b s (G+100000) = gapFor b s G + collar b s by unfold collar gapFor;ring] at h hw hu
  exact momentU h hy hw hh hm hu


theorem cube_avoidance {s b G : ℕ} (he : b=2^s) (hs : 6320*(G+100000) ≤ s) (ha : ¬ 4 ∣ s) :
    ∀ U ⊆ range b, |countU b (gapFor b s G) U| ≤ err b := by
  have hs' : 10*(G+100000) ≤ s := (Nat.mul_le_mul_right _ (by decide : 10 ≤ 6320)).trans hs
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hd := wide_room he hs'
  have hi := ideal_of_retained he hs (retained_low he hs) (retained_high he hs)
  obtain ⟨_,_,_,h⟩ := waves_of_oscillation he (by omega) (by omega) hd (ideal_to_oscillation he hs hi)
  have hm := wave_to_long (by omega) (by omega) h
  apply reductionU he hs' ha
  have hy := (cube_window_bounds he (by omega) (gapFor b s G)).1
  intro k hk i
  exact long_implies_box (by omega) hy (mode_bound (by omega) i _ _ k) (hm k hk i)

theorem inclusion_from_square {G : ℕ} (hg : 603536 ≤ G) :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
      let g := gapFor b s G
      let v := extraFor b s
      ∀ U ⊆ range b, U.card < rootLen b → ∀ C : ℝ, 0 ≤ C →
      ((avoiding b (X₁set b g) (fun n => afterSquare b n g) U).card:ℝ) ≤
        C * initial b g v * inclusion b (rootLen b+2*g+2*(g-v)) U.card *
          fill b (rootLen b+2*g+2*(g-v)-U.card) (2*(g-v)) * (A b).card + err b →
      ((avoiding b (Xset b) (cubeExterior b) U).card:ℝ) ≤
        2*(C+2)*inclusion b (rootLen b) U.card*(Xset b).card := by
  obtain ⟨i,h⟩ := full_comparisons hg
  refine ⟨i+6320*(G+100000),?_⟩
  intro s hs ha b he g v U hU hu C hc hx
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 18 ≤ b := by omega
  have H := h s (by omega) ha b he
  apply final_inclusion U hb H hu.le (by positivity)
  apply avoided_upper U H.width hu.le (by unfold err;positivity) (avoided_error hb hu) hx
  have hh := (abs_le.mp (cube_avoidance (G:=G) he ((Nat.le_add_left _ i).trans hs) ha U hU)).2
  unfold countU at hh
  exact (sub_le_iff_le_add.mp hh).trans_eq (add_comm _ _)

end Cost
end
end AuxNiceness.C3
















