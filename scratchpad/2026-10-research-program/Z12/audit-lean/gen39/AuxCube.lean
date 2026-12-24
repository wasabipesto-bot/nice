import AuxIntercept

/- LayoutC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def lowC (b d n : ℕ) := n^3 / b^(rootLen b-d) % b^d
def highC (b d n : ℕ) := n^3 / b^(2*rootLen b) % b^d

theorem high_repr (b n : ℕ) :
    high b n = lowDigits b (n^3/b^(2*rootLen b)) (len b (n^3)-2*rootLen b) := by
  simpa using high_all b n 0

theorem cube_digits {b g n : ℕ} (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b) (ha : n ∈ A b) :
    cubeBlock b n g = paired b g (lowC b g n,highC b g n) := by
  obtain ⟨_,_,hc⟩ := lengths (by omega) ha
  unfold cubeBlock paired lowC highC
  change (lowDigits b (n^3) (rootLen b)).drop _ ++ _ = _
  rw [low_drop _ _ (by omega),show rootLen b-(rootLen b-g)=g by omega,
    high_repr,low_take _ _ (by omega),low_reduce (by omega),low_reduce (by omega)]

theorem square_layout {b d n : ℕ} (hb : 18 ≤ b) (hd : d+3 ≤ rootLen b) (ha : n ∈ A b) :
    Nat.digits b (n^2) = lowerWord b d n ++ lowDigits b (central b d n) (2*d) ++
      upperWord b d n := by
  obtain ⟨_,hs,_⟩ := lengths (by omega) ha
  rw [all_digits (by omega),central,low_reduce (by omega)]
  have h := low_cat b (n^2) (rootLen b-d) (2*d)
  rw [show rootLen b-d+2*d=rootLen b+d by omega] at h
  unfold lowerWord upperWord
  rw [← h,← low_cat,Nat.add_sub_of_le (by omega)]

def sideList (b d a : ℕ) (l u : List ℕ) := lowDigits b a (2*d) ++ (l ++ u)

theorem side_perm {b d n : ℕ} (hb : 18 ≤ b) (hd : d+3 ≤ rootLen b) (ha : n ∈ A b) :
    (sideList b d (central b d n) (bottomSide b d n) (topSide b d n)).Perm
      (afterSquare b n d) := by
  rw [afterSquare,square_layout hb hd ha]
  have h := rearrange (lowerWord b d n) (lowDigits b (central b d n) (2*d)) []
    (upperWord b d n) ((low b n).take (rootLen b-d)) ((high b n).drop d)
  simpa only [List.append_nil,List.nil_append,sideList,bottomSide,topSide,rest] using h
end Cost
end
end AuxNiceness.C3

/- FrameC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def retainC (b g t c h : ℕ) := paired b t (c%b^t,h/b^g)
def freeC (b g t c h : ℕ) := (c/b^t,h%b^g)

theorem free_exact {b g t : ℕ} (hd : g+t ≤ rootLen b) (n : ℕ) :
    freeC b g t (lowC b (g+t) n) (highC b (g+t) n) = (lowC b g n,highC b g n) := by
  unfold freeC lowC highC
  rw [pow_add b g t, Nat.mod_mul_right_mod, mul_comm (b^g), Nat.mod_mul_right_div_self,
    Nat.div_div_eq_div_mul,← pow_add,show rootLen b-(g+t)+t=rootLen b-g by omega]

theorem retain_exact {b g t n : ℕ} (hb : 18 ≤ b) (hd : g+t+3 ≤ rootLen b) (ha : n ∈ A b) :
    (afterSquare b n (g+t) ++ retainC b g t (lowC b (g+t) n) (highC b (g+t) n)).Perm
      (afterSquare b n g) := by
  obtain ⟨_,_,hc⟩ := lengths (by omega) ha
  have hl : (low b n).take (rootLen b-g) = (low b n).take (rootLen b-(g+t)) ++
      lowDigits b (lowC b (g+t) n % b^t) t := by
    change (lowDigits b (n^3) (rootLen b)).take _ = (lowDigits b (n^3) (rootLen b)).take _ ++ _
    rw [low_take _ _ (by omega),low_take _ _ (by omega),lowC,pow_add b g t,mul_comm (b^g),
      Nat.mod_mul_right_mod,low_reduce (by omega),← low_cat,show rootLen b-(g+t)+t=rootLen b-g by omega]
  have hu : (high b n).drop g = lowDigits b (highC b (g+t) n / b^g) t ++
      (high b n).drop (g+t) := by
    rw [high_all,high_all,highC,pow_add b g t,Nat.mod_mul_right_div_self,
      Nat.div_div_eq_div_mul,← pow_add,low_reduce (by omega),
      show len b (n^3)-(2*rootLen b+g)=t+(len b (n^3)-(2*rootLen b+(g+t))) by omega,
      low_cat b _ t,Nat.div_div_eq_div_mul,← pow_add,add_assoc]
  unfold afterSquare rest retainC paired
  rw [hl,hu]
  simp only [List.append_assoc]
  apply List.Perm.append_left
  apply List.Perm.append_left
  simpa only [List.append_assoc] using List.perm_append_comm (l₁ := (high b n).drop (g+t))
    (l₂ := lowDigits b (lowC b (g+t) n % b^t) t ++ lowDigits b (highC b (g+t) n / b^g) t)
end Cost
end
end AuxNiceness.C3

/- MeanC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def meanC (M : ℕ) (F : ℕ → ℝ) := (∑ i ∈ range M, F i) / M
def rowC (b g : ℕ) (v : List ℕ) (i j : ℕ) := pass (range b) (v ++ paired b g (i,j))
def midC (b g : ℕ) (v : List ℕ) (j : ℕ) := meanC (b^g) (fun i => rowC b g v i j)
def projC (b g : ℕ) (v : List ℕ) := meanC (b^g) (midC b g v)

theorem mean_range {M : ℕ} (hm : 0 < M) (F : ℕ → ℝ) (h : ∀ i, 0 ≤ F i ∧ F i ≤ 1) :
    0 ≤ meanC M F ∧ meanC M F ≤ 1 := by
  unfold meanC
  refine ⟨div_nonneg (sum_nonneg fun i _ => (h i).1) (by positivity),?_⟩
  rw [div_le_iff₀ (by positivity : (0:ℝ) < M)]
  simpa using (sum_le_sum (s:=range M) fun i _ => (h i).2)

theorem centered_sum {M : ℕ} (hm : 0 < M) (F : ℕ → ℝ) :
    ∑ i ∈ range M, (F i - meanC M F) = 0 := by
  rw [sum_sub_distrib,sum_const,card_range,nsmul_eq_mul,meanC,mul_div_cancel₀ _ (by positivity),sub_self]

theorem projection_exact {b : ℕ} (hb : 0 < b) (g : ℕ) (v : List ℕ) :
    projC b g v = fill b (b-v.length) (2*g) * pass (range b) v := by
  have h := pair_average hb (range b) (by exact fun _ h => h) v g
  rw [lattice,sum_product,card_range] at h
  unfold projC midC meanC rowC
  simp only [div_eq_mul_inv]
  rw [← sum_mul,sum_comm,h]
  field_simp

def diffC (b g : ℕ) (v : List ℕ) (ij : Pair) : ℂ :=
  ((rowC b g v ij.1 ij.2 - projC b g v : ℝ) : ℂ)

theorem diff_bound {b : ℕ} (hb : 0 < b) (g : ℕ) (v : List ℕ) (p : Pair) :
    ‖diffC b g v p‖ ≤ 1 := by
  have h := mean_range (pow_pos hb g) (midC b g v)
    (fun j => mean_range (pow_pos hb g) _ fun i => pass_bounds _ _)
  change 0 ≤ projC b g v ∧ projC b g v ≤ 1 at h
  have h' : 0 ≤ rowC b g v p.1 p.2 ∧ rowC b g v p.1 p.2 ≤ 1 := pass_bounds _ _
  rw [diffC,Complex.norm_real,Real.norm_eq_abs,abs_le]
  constructor <;> linarith
end Cost
end
end AuxNiceness.C3

/- CountC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def rootDiff (b g n : ℕ) :=
  diffC b g (afterSquare b n g) (lowC b g n,highC b g n)

def cubeComparison (b g : ℕ) :=
  cubeP b g * (X₁set b g).card - err b ≤ ((Xset b).card:ℝ)

theorem root_exact {b g n : ℕ} (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b) (ha : n ∈ A b) :
    (rootDiff b g n).re = (if (cubeExterior b n).Nodup then 1 else 0) -
      cubeP b g * (if (afterSquare b n g).Nodup then 1 else 0) := by
  have hp := cube_perm g hb ha
  have hv := exterior_valid (n:=n) (by omega : 1 < b)
  have hw := (split_valid hp hv).1
  have hl := (exterior_lengths (g:=g) (v:=0) hb ha hg).2.1
  have he : b-(afterSquare b n g).length=rootLen b+2*g := by omega
  rw [rootDiff,diffC,Complex.ofReal_re,projection_exact (by omega),he,rowC,
    ← cube_digits hb hg ha,← pass_perm _ hp,cubeP]
  simp [pass,test,hv,hw]

theorem count_exact {b g : ℕ} (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b) :
    (∑ n ∈ A b, rootDiff b g n).re =
      ((Xset b).card:ℝ) - cubeP b g * (X₁set b g).card := by
  rw [Complex.re_sum,sum_congr rfl (fun n hn => root_exact hb hg hn),sum_sub_distrib,← mul_sum]
  simp [Xset,X₁set]

theorem cube_from_sum {b g : ℕ} (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b)
    (hs : ‖∑ n ∈ A b, rootDiff b g n‖ ≤ err b) : cubeComparison b g := by
  have h := (abs_le.mp ((Complex.abs_re_le_norm _).trans hs)).1
  rw [count_exact hb hg] at h
  unfold cubeComparison
  linarith

theorem invalid_zero {b g n : ℕ} (hb : 18 ≤ b) (hg : g+3 ≤ rootLen b) (ha : n ∈ A b)
    (hd : ¬(afterSquare b n g).Nodup) : rootDiff b g n = 0 := by
  have h : ¬(cubeExterior b n).Nodup := fun hn =>
    hd (List.nodup_append.mp ((cube_perm g hb ha).nodup_iff.mp hn)).1
  apply Complex.ext
  · simp [root_exact hb hg ha,h,hd]
  · simp [rootDiff,diffC]
end Cost
end
end AuxNiceness.C3

/- KeyC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def keptC (b g t : ℕ) (k : Key) (a c h : ℕ) :=
  sideList b (g+t) a k.1.toList k.2.toList ++ retainC b g t c h

def testC (b g t : ℕ) (k : Key) (a c h : ℕ) :=
  diffC b g (keptC b g t k a c h) (freeC b g t c h)

def sampleC (b g t n : ℕ) (k : Key) :=
  testC b g t k (central b (g+t) n) (lowC b (g+t) n) (highC b (g+t) n)

theorem sample_exact {b g t n : ℕ} (hb : 18 ≤ b) (hd : g+t+3 ≤ rootLen b) (ha : n ∈ A b)
    {k : Key} (hm : matchesKey b (g+t) n k) : sampleC b g t n k = rootDiff b g n := by
  have h := ((inventory_perm hm.1).append (inventory_perm hm.2)).append_left
    (lowDigits b (central b (g+t) n) (2*(g+t)))
  have hp := ((h.trans (side_perm hb hd ha)).append_right _).trans (retain_exact hb hd ha)
  unfold sampleC testC keptC sideList rootDiff diffC
  rw [free_exact (by omega),projection_exact (by omega),projection_exact (by omega),
    hp.length_eq,pass_perm _ hp,rowC,rowC,pass_perm _ (hp.append_right _)]

theorem coversC {b g t n : ℕ} (hb : 18 ≤ b) (hd : g+t+3 ≤ rootLen b) (ha : n ∈ A b)
    (hn : (afterSquare b n g).Nodup) : ∃ k ∈ keys b, matchesKey b (g+t) n k := by
  have h := (retain_exact hb hd ha).symm
  have hh := (List.nodup_append.mp (h.nodup_iff.mp hn)).1
  have hp := (side_perm hb hd ha).symm
  have hs := (List.nodup_append.mp (hp.nodup_iff.mp hh)).2.1
  have hv := (split_valid hp (split_valid (cube_perm (g+t) hb ha)
    (exterior_valid (by omega))).1).2
  obtain ⟨hl,hu,_⟩ := List.nodup_append.mp hs
  rw [List.toFinset_append,union_subset_iff] at hv
  exact ⟨(_, _),mem_product.mpr ⟨mem_powerset.mpr hv.1,mem_powerset.mpr hv.2⟩,
    ⟨hl,hv.1,rfl⟩,hu,hv.2,rfl⟩

def groupC (b g t : ℕ) (k : Key) :=
  ∑ n ∈ (A b).filter (fun n => matchesKey b (g+t) n k), sampleC b g t n k

theorem groupsC {b g t : ℕ} (hb : 18 ≤ b) (hd : g+t+3 ≤ rootLen b) :
    ∑ k ∈ keys b, groupC b g t k = ∑ n ∈ A b, rootDiff b g n := by
  unfold groupC
  simp only [sum_filter]
  rw [sum_comm]
  apply sum_congr rfl;intro n ha
  by_cases h : ∃ k ∈ keys b, matchesKey b (g+t) n k
  · obtain ⟨k,hk,hm⟩ := h
    rw [sum_eq_single_of_mem k hk,ite_eq_left hm,sample_exact hb hd ha hm]
    intro j _ hj
    apply ite_eq_right
    intro ht
    exact hj (Prod.ext (ht.1.2.2.symm.trans hm.1.2.2) (ht.2.2.2.symm.trans hm.2.2.2))
  rw [sum_eq_zero (fun k hk => ite_eq_right (show ¬ matchesKey b (g+t) n k from fun ht => h ⟨k,hk,ht⟩))]
  exact (invalid_zero hb (by omega) ha (fun hn => h (coversC hb hd ha hn))).symm
end Cost
end
end AuxNiceness.C3

/- WeightC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def valueC (b g t : ℕ) (k : Key) (x z : ℕ) :=
  sampleC b g t (x+b^(rootLen b-(g+t))*z) k

def termC (b g t : ℕ) (k : Key) (n : ℕ) : ℂ :=
  if len b (n^2)+len b (n^3)=b ∧ DigitSumOK b 2 3 n ∧ matchesKey b (g+t) n k
    then sampleC b g t n k else 0

theorem termC_eq {b : ℕ} (hb : 1 < b) (g t : ℕ) (k : Key) (x z : ℕ) :
    termC b g t k (x+b^(rootLen b-(g+t))*z) =
    ∑ r ∈ range (b-1), lw b (g+t) r k x * (uw b (g+t) r k x z * valueC b g t k x z) := by
  rw [sum_eq_single_of_mem (x%(b-1)) (mem_range.mpr (Nat.mod_lt _ (by omega)))]
  · unfold termC matchesKey lw uw valueC
    simp only [bottom_period hb,sum_period b x,true_and]
    split_ifs <;> simp_all
  intro r _ hr
  simp [lw,Ne.symm hr]

theorem weightedC {b g t v : ℕ} (H : GuardBounds b (g+t) v) (k : Key) :
    groupC b g t k = ∑ r ∈ range (b-1),
      original (b^(rootLen b-(g+t))) (b^(g+t)) (lw b (g+t) r k) (uw b (g+t) r k) (valueC b g t k) := by
  have hb := H.base
  have hg := H.gap
  have he : groupC b g t k = ∑ n ∈ range (b^rootBound b 2 3), termC b g t k n := by
    unfold groupC A sieveRoots lengthRoots
    simp only [filter_filter,sum_filter,termC,and_assoc]
  rw [he,show rootBound b 2 3=rootLen b by unfold rootLen rootBound;omega,
    show b^rootLen b=b^(rootLen b-(g+t))*b^(g+t) by rw [← pow_add,Nat.sub_add_cancel (by omega)],
    complex_blocks]
  unfold original
  rw [sum_comm (s:=range (b-1))]
  apply sum_congr rfl;intro z _
  rw [sum_comm (s:=range (b-1))]
  apply sum_congr rfl;intro x _
  rw [Nat.add_comm _ x,termC_eq (by omega)]


theorem cube_by_inventory {b g t : ℕ} (hb : 18 ≤ b) (hd : g+t+3 ≤ rootLen b)
    (h : ∀ k ∈ keys b, ‖groupC b g t k‖ ≤ (b:ℝ)*exp (-9*(b:ℝ))*(A b).card) :
    cubeComparison b g := by
  apply cube_from_sum hb (by omega)
  rw [← groupsC hb hd]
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

/- SplitC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def modeC (hi : Bool) (b g t : ℕ) (k : Key) (a c h : ℕ) : ℝ :=
  let v := keptC b g t k a c h
  let j := h%b^g
  if hi then midC b g v j - projC b g v
  else rowC b g v (c/b^t) j - midC b g v j

theorem mode_bound {b : ℕ} (hb : 0 < b) (hi : Bool) (g t : ℕ) (k : Key) (a c h : ℕ) :
    |modeC hi b g t k a c h| ≤ 1 := by
  let v := keptC b g t k a c h
  have hm (j) : 0 ≤ midC b g v j ∧ midC b g v j ≤ 1 :=
    mean_range (pow_pos hb g) _ fun _ => pass_bounds _ _
  have hp : 0 ≤ projC b g v ∧ projC b g v ≤ 1 := mean_range (pow_pos hb g) _ hm
  have hr : 0 ≤ rowC b g v (c/b^t) (h%b^g) ∧ rowC b g v (c/b^t) (h%b^g) ≤ 1 := pass_bounds _ _
  rw [abs_le]
  have hh := hm (h%b^g)
  unfold modeC
  dsimp only
  split <;> constructor <;> linarith only [hp,hr,hh]

theorem center_low {b : ℕ} (hb : 0 < b) (g t : ℕ) (k : Key) (a r h : ℕ) (hr : r < b^t) :
    ∑ i ∈ range (b^g), modeC false b g t k a (r+b^t*i) h = 0 := by
  simp only [modeC,keptC,retainC,Nat.add_mul_mod_self_left,Nat.add_mul_div_left _ _ (pow_pos hb t),
    Nat.div_eq_of_lt hr,zero_add,Bool.false_eq_true,ite_false]
  exact centered_sum (pow_pos hb g) (fun i => rowC b g _ i (h%b^g))

theorem center_high {b : ℕ} (hb : 0 < b) (g t : ℕ) (k : Key) (a c q : ℕ) :
    ∑ j ∈ range (b^g), modeC true b g t k a c (j+b^g*q) = 0 := by
  refine (sum_congr rfl ?_).trans (centered_sum (pow_pos hb g)
    (midC b g (sideList b (g+t) a k.1.toList k.2.toList ++ paired b t (c%b^t,q))))
  intro j hj
  simp only [modeC,keptC,retainC,Nat.add_mul_mod_self_left,Nat.add_mul_div_left _ _ (pow_pos hb g),
    Nat.div_eq_of_lt (mem_range.mp hj),Nat.mod_eq_of_lt (mem_range.mp hj),zero_add,ite_true]
  rfl

def readC (b d : ℕ) (F : ℕ → ℕ → ℕ → ℝ) (x z : ℕ) : ℂ :=
  let n := x+b^(rootLen b-d)*z
  (F (central b d n) (lowC b d n) (highC b d n) : ℂ)

theorem mode_split (b g t : ℕ) (k : Key) (x z : ℕ) :
    valueC b g t k x z = readC b (g+t) (modeC false b g t k) x z +
      readC b (g+t) (modeC true b g t k) x z := by
  simp only [valueC,sampleC,testC,diffC,freeC,readC,modeC,Bool.false_eq_true,ite_false,ite_true,
    ← Complex.ofReal_add,sub_add_sub_cancel]
end Cost
end
end AuxNiceness.C3

/- BoxC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def cubeWindow (b d : ℕ) := ⌊(b:ℝ)^d * exp (-10000*(b:ℝ))⌋₊
def boxTarget (b d Y : ℕ) (F : ℕ → ℕ → ℕ → ℝ) :=
  let P := b^(rootLen b-d)
  let B := b^d
  fourth P B Y (fun w y z => readC b d F (w+y) z) ≤
    P*(B*B:ℝ)*Y^2*(exp (-10*(b:ℝ))/2)^4

def cubeMoment (b g t : ℕ) :=
  ∀ k ∈ keys b, ∀ hi, boxTarget b (g+t) (cubeWindow b (g+t)) (modeC hi b g t k)

theorem sum_modes (b g t r : ℕ) (k : Key) :
    let d := g+t
    let W := original (b^(rootLen b-d)) (b^d) (lw b d r k) (uw b d r k)
    W (valueC b g t k) = W (readC b d (modeC false b g t k)) +
      W (readC b d (modeC true b g t k)) := by
  simp only [original,mode_split,mul_add,sum_add_distrib]

theorem half_cost {b d Y : ℕ} (hy : 2*Y ≤ shiftWindow b d) :
    shiftLoss b d Y + shiftLoss b d Y ≤ shiftLoss b d (shiftWindow b d) := by
  have hh : 2*(Y:ℝ) ≤ shiftWindow b d := by exact_mod_cast hy
  unfold shiftLoss
  rw [← two_mul]
  calc
    _ = (b:ℝ)^d*(6*(2*Y))+3*(2*Y)*(2*(5*((rootLen b:ℝ)+1)+12*b^(rootLen b-d))) := by ring
    _ ≤ _ := by gcongr

theorem cube_of_moment {b g t v : ℕ} (H : GuardBounds b (g+t) v)
    (hy : 0 < cubeWindow b (g+t)) (hu : shiftWindow b (g+t) ≤ b^(rootLen b-(g+t)))
    (hh : 2*cubeWindow b (g+t) ≤ shiftWindow b (g+t))
    (hm : cubeMoment b g t)
    (hs : (b:ℝ)^(rootLen b-(g+t))*b^(g+t)*exp (-10*(b:ℝ)) +
      shiftLoss b (g+t) (shiftWindow b (g+t)) ≤ exp (-9*(b:ℝ))*(A b).card) :
    cubeComparison b g := by
  apply cube_by_inventory H.base H.gap
  intro k hk
  rw [weightedC H]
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
        (readC b d (modeC i b g t k))‖ ≤
      (b:ℝ)^(rootLen b-d)*b^d*(exp (-10*(b:ℝ))/2) + shiftLoss b d Y := by
    have hf : ∀ x z, ‖readC b d (modeC i b g t k) x z‖ ≤ 3 := by
      intro x z
      simp only [readC,Complex.norm_real,Real.norm_eq_abs]
      exact (mode_bound (by omega : 0 < b) i _ _ _ _ _ _).trans (by norm_num)
    apply (comparison_reduction _ _ _ _ _ _ ha hz hf hy (by positivity) (hm k hk i)).trans
    rw [Nat.cast_pow,Nat.cast_pow]
    exact add_le_add le_rfl (shift_bound H (by omega : cubeWindow b (g+t) ≤ _) r k)
  rw [sum_modes]
  apply (norm_add_le _ _).trans
  apply (add_le_add (hw false) (hw true)).trans
  apply le_trans _ hs
  unfold d Y
  linarith only [half_cost hh]
end Cost
end
end AuxNiceness.C3

/- ScaleC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def collar (b s : ℕ) := gapFor b s 100000

theorem collar_power {s b : ℕ} (he : b=2^s) (hs : 20 ≤ s) :
    exp (60000*(b:ℝ)) ≤ (b:ℝ)^collar b s := by
  have h := (window_growth (G:=48000) he hs le_rfl).1
  have hp : (cutoff b 10:ℝ)^5 ≤ (b:ℝ)^extraFor b s := by exact_mod_cast h
  rw [show collar b s = extraFor b s * 50 by unfold collar extraFor gapFor;ring,pow_mul]
  apply le_trans _ (pow_le_pow_left₀ (by positivity) hp 50)
  apply le_trans _ (pow_le_pow_left₀ (by positivity)
    (pow_le_pow_left₀ (exp_pos _).le (cutoff_bottom b) 5) 50)
  rw [← exp_nat_mul,← exp_nat_mul]
  apply exp_le_exp.mpr
  push_cast
  linarith

theorem cube_window_bounds {s b : ℕ} (he : b=2^s) (hs : 20 ≤ s) (g : ℕ) :
    0 < cubeWindow b (g+collar b s) ∧
    2*cubeWindow b (g+collar b s) ≤ shiftWindow b (g+collar b s) := by
  have hb : 0 < b := by rw [he];positivity
  have hb' : (1:ℝ) ≤ b := by exact_mod_cast hb
  let B := (b:ℝ)^(g+collar b s)
  have h : exp (10000*(b:ℝ)) ≤ B := by
    apply le_trans (b:=exp (60000*(b:ℝ))) (exp_le_exp.mpr (by linarith))
    exact (collar_power he hs).trans (pow_le_pow_right₀ hb' (by omega))
  constructor
  · apply Nat.floor_pos.mpr
    rw [neg_mul,exp_neg,← div_eq_mul_inv]
    exact (one_le_div (exp_pos _)).mpr h
  apply Nat.le_floor
  rw [Nat.cast_mul,Nat.cast_ofNat]
  apply le_trans (mul_le_mul_of_nonneg_left
    (Nat.floor_le (by positivity : 0 ≤ B*exp (-10000*(b:ℝ)))) (by norm_num : (0:ℝ) ≤ 2))
  rw [mul_left_comm]
  apply mul_le_mul_of_nonneg_left _ (by unfold B;positivity)
  apply le_trans (mul_le_mul_of_nonneg_right
    (show (2:ℝ) ≤ exp (9960*(b:ℝ)) by linarith [add_one_le_exp (9960*(b:ℝ))]) (exp_pos _).le)
  rw [← exp_add]
  exact exp_le_exp.mpr (by linarith)

theorem cube_reduction {s b G : ℕ} (he : b=2^s) (hs : 10*(G+100000) ≤ s)
    (ha : ¬ 4 ∣ s) (hm : cubeMoment b (gapFor b s G) (collar b s)) :
    cubeComparison b (gapFor b s G) := by
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hg : 48000 ≤ G+100000 := (by decide : 48000 ≤ 100000).trans (Nat.le_add_left _ _)
  obtain ⟨hy,hh⟩ := cube_window_bounds he (by omega) (gapFor b s G)
  have h := guard_bounds he hs hg ha
  have hw := (window_size he hs hg).2
  have hu := shift_budget (by omega : 300 ≤ b) (parameter_room he hs hg).2 (root_population he hs hg ha)
  rw [show gapFor b s (G+100000) = gapFor b s G + collar b s by unfold collar gapFor;ring] at h hw hu
  exact cube_of_moment h hy hw hh hm hu

theorem comparisons_of_moment {G : ℕ} (hg : 603536 ≤ G) :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
      let g := gapFor b s G
      let v := extraFor b s
      cubeMoment b g (collar b s) →
      Comparisons b g v (lam b g v (cutoff b 10)) (remTerm b g v (cutoff b 10)) := by
  obtain ⟨i,hi⟩ := comparisons_of_cube hg
  refine ⟨i+10*(G+100000),?_⟩
  intro s hs ha b he g v hm
  exact hi s (by omega) ha b he (cube_reduction (G:=G) he ((Nat.le_add_left _ i).trans hs) ha hm)
end Cost
end
end AuxNiceness.C3

/- TriC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem tri_sum (N : ℕ) (f : ℕ → ℕ → ℝ) (hs : ∀ i j, f i j = f j i)
    (hd : ∀ i, 0 ≤ f i i) :
    ∑ i ∈ range N, ∑ j ∈ range N, f i j ≤
      2*∑ u ∈ range N, ∑ i ∈ range (N-u), f i (i+u) := by
  induction N generalizing f with
  | zero => simp
  | succ N ih =>
    have h := ih (fun i j => f (i+1) (j+1)) (fun i j => hs _ _) (fun i => hd _)
    have he : ∑ u ∈ range (N+1), ∑ i ∈ range (N+1-u), f i (i+u) =
        (∑ u ∈ range N, ∑ i ∈ range (N-u), f (i+1) (i+u+1)) +
        ∑ j ∈ range (N+1), f 0 j := by
      rw [sum_range_succ _ N,sum_range_succ (fun j => f 0 j) N,← add_assoc,← sum_add_distrib]
      congr 1
      · apply sum_congr rfl
        intro u hu
        have := mem_range.mp hu
        rw [show N+1-u=N-u+1 by omega,sum_range_succ']
        simp only [zero_add,add_right_comm _ 1 u]
      · simp
    rw [he,sum_range_succ',sum_range_succ' (fun j => f 0 j) N]
    have hx : ∀ i, (∑ j ∈ range (N+1), f (i+1) j) =
        (∑ j ∈ range N, f (i+1) (j+1)) + f 0 (i+1) :=
      fun i => by rw [sum_range_succ',hs (i+1) 0]
    simp only [hx,sum_add_distrib]
    linarith only [h,hd 0]

def corner (P : ℕ) (f : ℕ → ℝ) (v u n : ℕ) :=
  f n * f (n+P*u) * (f (n+v) * f (n+P*u+v))

def rect (P B Y : ℕ) (f : ℕ → ℝ) :=
  fourth P B Y (fun w y z => (f (w+y+P*z) : ℂ))

theorem rect_real (P B Y : ℕ) (f : ℕ → ℝ) :
    rect P B Y f = ∑ w ∈ range P, ∑ z ∈ range B, ∑ u ∈ range B,
      (∑ y ∈ range Y, f (w+y+P*z)*f (w+y+P*u))^2 := by
  simp only [rect,fourth,corr,Complex.conj_ofReal,← Complex.ofReal_mul,← Complex.ofReal_sum,
    Complex.norm_real,Real.norm_eq_abs,sq_abs]
end Cost
end
end AuxNiceness.C3

/- RectC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem rect_bound (P B Y : ℕ) (f : ℕ → ℝ) :
    rect P B Y f ≤ 4*∑ v ∈ range Y, ∑ u ∈ range B, ∑ y ∈ range (Y-v),
      ∑ n ∈ range (P*(B-u)), corner P f v u (n+y) := by
  let L := fun w z j => (∑ y ∈ range Y, f (w+y+P*z)*f (w+y+P*j))^2
  have ht (w z u : ℕ) : L w z (z+u) ≤ 2*∑ v ∈ range Y, ∑ y ∈ range (Y-v),
      corner P f v u (P*z+w+y) := by
    let a := fun y => f (w+y+P*z)*f (w+y+P*(z+u))
    have h := tri_sum Y (fun i j => a i*a j) (fun i j => mul_comm _ _)
      (fun i => mul_self_nonneg _)
    rw [show L w z (z+u) = (∑ y ∈ range Y, a y)^2 from rfl,sq,sum_mul_sum]
    apply h.trans
    apply le_of_eq
    congr 1
    apply sum_congr rfl;intro v _
    apply sum_congr rfl;intro y _
    unfold a corner
    simp only [mul_add,add_assoc,add_comm,add_left_comm]
  have hw (w : ℕ) : ∑ z ∈ range B, ∑ j ∈ range B, L w z j ≤
      4*∑ u ∈ range B, ∑ z ∈ range (B-u), ∑ v ∈ range Y, ∑ y ∈ range (Y-v),
        corner P f v u (P*z+w+y) := by
    apply (tri_sum B (L w) (fun i j => by unfold L;simp only [mul_comm]) (fun i => sq_nonneg _)).trans
    apply (mul_le_mul_of_nonneg_left (sum_le_sum fun u _ => sum_le_sum fun z _ => ht w z u)
      (by norm_num : (0:ℝ) ≤ 2)).trans
    simp only [← mul_sum,← mul_assoc]
    norm_num
  rw [rect_real]
  apply (sum_le_sum fun w _ => hw w).trans
  rw [← mul_sum,sum_comm (s:=range P),sum_comm (s:=range Y)]
  apply le_of_eq
  congr 1
  apply sum_congr rfl;intro u _
  rw [sum_comm (s:=range P)]
  simp only [real_blocks]
  conv => rhs; arg 2; ext v; rw [sum_comm]
  rw [sum_comm (s:=range Y)]
  apply sum_congr rfl;intro z _
  rw [sum_comm (s:=range P)]
  apply sum_congr rfl;intro v _
  rw [sum_comm]
end Cost
end
end AuxNiceness.C3

/- EdgeC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem interval_edge (N y : ℕ) (f : ℕ → ℝ) (hf : ∀ n, |f n| ≤ 1) :
    ∑ n ∈ range N, f (n+y) ≤ |∑ n ∈ range N, f n| + 2*y := by
  have h (g : ℕ → ℝ) (hg : ∀ i, |g i| ≤ 1) : |∑ i ∈ range y, g i| ≤ (y:ℝ) := by
    apply (abs_sum_le_sum_abs _ _).trans
    simpa using (sum_le_sum (s:=range y) fun i _ => hg i)
  have he := (sum_range_add f y N).symm.trans ((congrArg (fun n => ∑ i ∈ range n, f i)
    (Nat.add_comm y N)).trans (sum_range_add f N y))
  simp only [add_comm y] at he
  linarith only [he,(abs_le.mp (h f hf)).1,
    (abs_le.mp (h (fun i => f (N+i)) (fun _ => hf _))).2,le_abs_self (∑ i ∈ range N, f i)]

def massC (P B : ℕ) (f : ℕ → ℝ) (v : ℕ) :=
  ∑ u ∈ range B, |∑ n ∈ range (P*(B-u)), corner P f v u n|

theorem corner_unit {f : ℕ → ℝ} (hf : ∀ n, |f n| ≤ 1) (P v u n : ℕ) :
    |corner P f v u n| ≤ 1 := by
  simp only [corner,abs_mul]
  have h (x y : ℕ) := mul_le_mul (hf x) (hf y) (abs_nonneg _) (by norm_num)
  simpa using mul_le_mul (h n (n+P*u)) (h (n+v) (n+P*u+v)) (by positivity) (by norm_num)

theorem rect_edge (P B Y : ℕ) {f : ℕ → ℝ} (hf : ∀ n, |f n| ≤ 1) :
    rect P B Y f ≤ 4*((Y:ℝ)*(∑ v ∈ range Y, massC P B f v) + 2*B*Y^3) := by
  have h (v u : ℕ) : (∑ y ∈ range (Y-v), ∑ n ∈ range (P*(B-u)), corner P f v u (n+y)) ≤
      Y*(|∑ n ∈ range (P*(B-u)), corner P f v u n| + 2*(Y:ℝ)) := by
    apply le_trans (b:=∑ _y ∈ range (Y-v), (|∑ n ∈ range (P*(B-u)), corner P f v u n| + 2*(Y:ℝ)))
    · apply sum_le_sum;intro y hy
      apply (interval_edge _ y _ (corner_unit hf P v u)).trans
      have : (y:ℝ) ≤ Y := Nat.cast_le.mpr (mem_range.mp hy |>.le.trans (Nat.sub_le _ _))
      gcongr
    rw [sum_const,card_range,nsmul_eq_mul]
    exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.sub_le _ _)) (by positivity)
  apply (rect_bound P B Y f).trans
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  apply (sum_le_sum fun v _ => sum_le_sum fun u _ => h v u).trans
  simp only [← mul_sum,sum_add_distrib,sum_const,card_range,nsmul_eq_mul,massC]
  exact le_of_eq (by ring)
end Cost
end
end AuxNiceness.C3

/- ShortC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def longMass (P B Y V : ℕ) (f : ℕ → ℝ) :=
  ∑ v ∈ (range Y).filter (V ≤ ·), massC P B f v

theorem mass_max (P B v : ℕ) {f : ℕ → ℝ} (hf : ∀ n, |f n| ≤ 1) :
    massC P B f v ≤ (P:ℝ)*B^2 := by
  apply le_trans (b:=∑ _u ∈ range B, (P:ℝ)*B)
  · apply sum_le_sum;intro u _
    apply (abs_sum_le_sum_abs _ _).trans
    apply (sum_le_sum fun n _ => corner_unit hf P v u n).trans
    simp only [sum_const,card_range,nsmul_eq_mul,mul_one,Nat.cast_mul]
    exact mul_le_mul_of_nonneg_left (Nat.cast_le.mpr (Nat.sub_le _ _)) (by positivity)
  rw [sum_const,card_range,nsmul_eq_mul];exact le_of_eq (by ring)

theorem short_mass (P B Y V : ℕ) {f : ℕ → ℝ} (hf : ∀ n, |f n| ≤ 1) :
    (∑ v ∈ range Y, massC P B f v) ≤ longMass P B Y V f + V*(P:ℝ)*B^2 := by
  rw [← sum_filter_add_sum_filter_not (range Y) (V ≤ ·)]
  apply add_le_add le_rfl
  have hh : ((range Y).filter (fun v => ¬ V ≤ v)).card ≤ V := by
    apply le_trans (b:=(range V).card) _ (card_range _).le
    apply card_le_card;intro v hv
    exact mem_range.mpr (lt_of_not_ge (mem_filter.mp hv).2)
  apply (sum_le_sum fun v _ => mass_max P B v hf).trans
  rw [sum_const,nsmul_eq_mul,mul_assoc (V:ℝ)]
  exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hh) (by positivity)

theorem long_to_rect {P B Y V : ℕ} {f : ℕ → ℝ} (hf : ∀ n, |f n| ≤ 1)
    {e d : ℝ} (_he : 0 ≤ e) (hv : (V:ℝ) ≤ 2*Y*e) (hy : (Y:ℝ) ≤ P*B*e)
    (hd : 20*e ≤ d^4) (hm : longMass P B Y V f ≤ (P:ℝ)*B^2*Y*e) :
    rect P B Y f ≤ (P:ℝ)*(B*B:ℝ)*Y^2*d^4 := by
  have hs := (short_mass P B Y V hf).trans (add_le_add hm
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hv
      (Nat.cast_nonneg P)) (sq_nonneg (B:ℝ))))
  apply (rect_edge P B Y hf).trans
  apply le_trans _ (mul_le_mul_of_nonneg_left hd (by positivity : 0 ≤ (P:ℝ)*(B*B:ℝ)*Y^2))
  have ht := mul_le_mul_of_nonneg_left hy (by positivity : 0 ≤ (B:ℝ)*Y^2)
  linarith only [mul_le_mul_of_nonneg_left hs (Nat.cast_nonneg Y),ht]
end Cost
end
end AuxNiceness.C3

/- LongC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def firstLong (b d : ℕ) := ⌊(b:ℝ)^d * exp (-10080*(b:ℝ))⌋₊
def rootC (b d : ℕ) (F : ℕ → ℕ → ℕ → ℝ) (n : ℕ) :=
  F (central b d n) (lowC b d n) (highC b d n)

def longTarget (b d : ℕ) (F : ℕ → ℕ → ℕ → ℝ) :=
  let P := b^(rootLen b-d)
  let B := b^d
  let Y := cubeWindow b d
  longMass P B Y (firstLong b d) (rootC b d F) ≤ (P:ℝ)*B^2*Y*exp (-80*(b:ℝ))

theorem cost_room {b : ℕ} (hb : 18 ≤ b) :
    20*exp (-80*(b:ℝ)) ≤ (exp (-10*(b:ℝ))/2)^4 := by
  have h : (18:ℝ) ≤ b := by exact_mod_cast hb
  rw [div_pow,← exp_nat_mul,le_div_iff₀ (by norm_num : (0:ℝ) < 2^4)]
  push_cast
  have he : (320:ℝ) ≤ exp (40*(b:ℝ)) := by linarith [add_one_le_exp (40*(b:ℝ))]
  have ht := mul_le_mul_of_nonneg_right he (exp_pos (-80*(b:ℝ))).le
  rw [← exp_add,show 40*(b:ℝ)+ -80*b=4*(-10*b) by ring] at ht
  linarith only [ht]

theorem long_start {b d : ℕ} (hy : 0 < cubeWindow b d) :
    (firstLong b d:ℝ) ≤ 2*cubeWindow b d*exp (-80*(b:ℝ)) := by
  have h : 1 ≤ (b:ℝ)^d*exp (-10000*(b:ℝ)) := Nat.floor_pos.mp hy
  apply (Nat.floor_le (by positivity : 0 ≤ (b:ℝ)^d * exp (-10080*(b:ℝ)))).trans
  apply le_trans _ (mul_le_mul_of_nonneg_right (floor_half h) (exp_pos _).le)
  rw [mul_assoc,← exp_add,show -10000*(b:ℝ)+ -80*b= -10080*b by ring]

theorem long_implies_box {b d : ℕ} (hb : 18 ≤ b) (hy : 0 < cubeWindow b d)
    {F : ℕ → ℕ → ℕ → ℝ} (hf : ∀ a c h, |F a c h| ≤ 1)
    (hm : longTarget b d F) : boxTarget b d (cubeWindow b d) F := by
  have hp : (1:ℝ) ≤ (b^(rootLen b-d):ℕ) := by
    exact_mod_cast (show 1 ≤ b^(rootLen b-d) from Nat.one_le_iff_ne_zero.mpr (by positivity))
  have hw : (cubeWindow b d:ℝ) ≤ (b^(rootLen b-d):ℕ)*(b^d:ℕ)*exp (-80*(b:ℝ)) := by
    apply (Nat.floor_le (by positivity : 0 ≤ (b:ℝ)^d*exp (-10000*(b:ℝ)))).trans
    apply mul_le_mul _ (exp_le_exp.mpr (by linarith)) (exp_pos _).le (by positivity)
    rw [Nat.cast_pow b d]
    exact le_mul_of_one_le_left (by positivity) hp
  exact long_to_rect (f:=rootC b d F) (fun n => hf _ _ _) (exp_pos _).le
    (long_start hy) hw (cost_room hb) hm

def cubeLong (b g t : ℕ) :=
  ∀ k ∈ keys b, ∀ hi, longTarget b (g+t) (modeC hi b g t k)

theorem cube_from_long {s b G : ℕ} (he : b=2^s) (hs : 10*(G+100000) ≤ s)
    (ha : ¬ 4 ∣ s) (hm : cubeLong b (gapFor b s G) (collar b s)) :
    cubeComparison b (gapFor b s G) := by
  apply cube_reduction he hs ha
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hy := (cube_window_bounds he (by omega) (gapFor b s G)).1
  intro k hk hi
  exact long_implies_box (by omega) hy (mode_bound (by omega) hi _ _ k) (hm k hk hi)
end Cost
end
end AuxNiceness.C3

/- VertC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
structure TorusC where
  sq : ℕ
  lo : ℕ
  up : ℕ

def placeC (P B n : ℕ) : TorusC :=
  ⟨n^2 % (P*B^3), n^3 % (P*B), n^3 % (P^2*B^3)⟩

def liftC (P B r u : ℕ) (p : TorusC) : TorusC :=
  ⟨(p.sq + 2*r*(P*u)) % (P*B^3),
   (p.lo + 3*r^2*(P*u)) % (P*B),
   (p.up + 3*p.sq*(P*u) + 3*r*(P*u)^2) % (P^2*B^3)⟩

theorem extend_mod {M x y : ℕ} (h : Nat.ModEq M x y) (p u : ℕ) :
    Nat.ModEq (p*M) (x*(p*u)) (y*(p*u)) := by
  rw [mul_left_comm x,mul_left_comm y]
  exact (h.mul_right u).mul_left' p

theorem lift_place {P B : ℕ} (hd : B^3 ∣ P) (n u : ℕ) :
    placeC P B (n+P*u) = liftC P B (n%B^3) u (placeC P B n) := by
  have hr : Nat.ModEq (B^3) n (n%B^3) := (Nat.mod_mod _ _).symm
  have hb : B ∣ B^3 := dvd_pow_self _ (by decide)
  have hh : P*B^3 ∣ (P*u)^2 := by
    rw [mul_pow,sq P]
    exact dvd_mul_of_dvd_left (Nat.mul_dvd_mul_left P hd) _
  have hh' : P*B ∣ (P*u)^2 := (Nat.mul_dvd_mul_left P hb).trans hh
  have hc : P^2*B^3 ∣ (P*u)^3 := by
    rw [mul_pow,pow_succ P 2]
    exact dvd_mul_of_dvd_left (Nat.mul_dvd_mul_left _ hd) _
  have hs : Nat.ModEq (P*B^3) (n^2) (n^2%(P*B^3)) := (Nat.mod_mod _ _).symm
  have hl : Nat.ModEq (P*B) (n^3) (n^3%(P*B)) := (Nat.mod_mod _ _).symm
  have hu : Nat.ModEq (P^2*B^3) (n^3) (n^3%(P^2*B^3)) := (Nat.mod_mod _ _).symm
  unfold liftC placeC
  dsimp only
  congr 1
  · rw [show (n+P*u)^2=n^2+2*n*(P*u)+(P*u)^2 by ring]
    have h := (hs.add (extend_mod (hr.mul_left 2) P u)).add (Nat.modEq_zero_iff_dvd.mpr hh)
    rw [add_zero] at h
    exact h
  · rw [show (n+P*u)^3=n^3+3*n^2*(P*u)+(3*n+P*u)*(P*u)^2 by ring]
    have h := (hl.add (extend_mod (((hr.of_dvd hb).pow 2).mul_left 3) P u)).add
      (Nat.modEq_zero_iff_dvd.mpr (dvd_mul_of_dvd_right hh' (3*n+P*u)))
    rw [add_zero] at h
    exact h
  · rw [show (n+P*u)^3=n^3+3*n^2*(P*u)+3*n*(P*u)^2+(P*u)^3 by ring,mul_pow P u 2]
    have hm := extend_mod (hs.mul_left 3) P u
    rw [← mul_assoc,← sq] at hm
    have h := ((hu.add hm).add (extend_mod (hr.mul_left 3) (P^2) (u^2))).add
      (Nat.modEq_zero_iff_dvd.mpr hc)
    rw [add_zero] at h
    exact h
end Cost
end
end AuxNiceness.C3

/- MoveC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def slideC (P B n v : ℕ) (p : TorusC) : TorusC :=
  ⟨(p.sq + 2*n*v + v^2) % (P*B^3),
   (p.lo + 3*p.sq*v + 3*n*v^2 + v^3) % (P*B),
   (p.up + 3*n^2*v + 3*n*v^2 + v^3) % (P^2*B^3)⟩

theorem slide_place (P B n v : ℕ) :
    placeC P B (n+v) = slideC P B n v (placeC P B n) := by
  have hs : Nat.ModEq (P*B^3) (n^2) (n^2%(P*B^3)) := (Nat.mod_mod _ _).symm
  have hl : Nat.ModEq (P*B) (n^3) (n^3%(P*B)) := (Nat.mod_mod _ _).symm
  have hu : Nat.ModEq (P^2*B^3) (n^3) (n^3%(P^2*B^3)) := (Nat.mod_mod _ _).symm
  have hm := hs.of_dvd (Nat.mul_dvd_mul_left P (dvd_pow_self B (by decide : 3 ≠ 0)))
  unfold placeC slideC
  dsimp only
  rw [show (n+v)^2=n^2+2*n*v+v^2 by ring,show (n+v)^3=n^3+3*n^2*v+3*n*v^2+v^3 by ring]
  congr 1
  · exact (hs.add_right _).add_right _
  · exact ((hl.add ((hm.mul_left 3).mul_right v)).add_right _).add_right _
  · exact ((hu.add_right _).add_right _).add_right _

def evalC (P B : ℕ) (F : ℕ → ℕ → ℕ → ℝ) (p : TorusC) :=
  F (p.sq/P%B^2) (p.lo/P) (p.up/(P^2*B^2))

theorem eval_place {b d : ℕ} (hd : d ≤ rootLen b) (n : ℕ) (F : ℕ → ℕ → ℕ → ℝ) :
    evalC (b^(rootLen b-d)) (b^d) F (placeC (b^(rootLen b-d)) (b^d) n) = rootC b d F n := by
  let P := b^(rootLen b-d)
  let B := b^d
  have h : P^2*B^2 = b^(2*rootLen b) := by
    unfold P B
    rw [← mul_pow,← pow_add,Nat.sub_add_cancel hd,← pow_mul,Nat.mul_comm]
  have h' : B^2=b^(2*d) := by unfold B;rw [← pow_mul,Nat.mul_comm]
  change F (n^2%(P*B^3)/P%B^2) (n^3%(P*B)/P) (n^3%(P^2*B^3)/(P^2*B^2)) = _
  rw [Nat.mod_mul_right_div_self,Nat.mod_mul_right_div_self,pow_succ B 2,Nat.mod_mul_right_mod,
    ← mul_assoc,h,Nat.mod_mul_right_div_self,h']
  rfl

def horizontal (P B : ℕ) (F : ℕ → ℕ → ℕ → ℝ) (n v : ℕ) (p : TorusC) :=
  evalC P B F p * evalC P B F (slideC P B n v p)

theorem exact_corner {b d : ℕ} (hd : 4*d ≤ rootLen b) (F : ℕ → ℕ → ℕ → ℝ) (n v u : ℕ) :
    let P := b^(rootLen b-d)
    let B := b^d
    let p := placeC P B n
    corner P (rootC b d F) v u n = horizontal P B F n v p *
      horizontal P B F (n+P*u) v (liftC P B (n%B^3) u p) := by
  intro P B p
  have h : B^3 ∣ P := by
    unfold B P;rw [← pow_mul];exact pow_dvd_pow b (by omega)
  unfold horizontal p
  rw [← lift_place h,← slide_place,← slide_place]
  unfold P B
  simp only [eval_place (by omega : d ≤ rootLen b),corner]
  ring
end Cost
end
end AuxNiceness.C3

/- FreqC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
local notation "cc" => starRingEnd ℂ

theorem low_free {b D : ℕ} (hb : 0 < b) (hd : 0 < D) (g t : ℕ) (k : Key)
    (a h : ℕ) :
    dft (D*b^(g+t)) (liftStep D (b^(g+t)) (fun c => (modeC false b g t k a c h : ℂ))) 0 = 0 := by
  rw [alias_factor hd (by positivity),Nat.zero_mod]
  suffices h₀ : dft (b^(g+t)) (fun c => (modeC false b g t k a c h : ℂ)) 0 = 0 by
    rw [h₀,zero_mul]
  simp only [dft,χ,zero_mul,pow_zero,map_one,mul_one]
  rw [pow_add,mul_comm (b^g),complex_blocks,sum_comm]
  have he : ∀ r ∈ range (b^t), ∑ j ∈ range (b^g), (modeC false b g t k a (b^t*j+r) h:ℂ) = 0 := by
    intro r hr
    simp only [add_comm _ r,← Complex.ofReal_sum,center_low hb g t k a r h (mem_range.mp hr),
      Complex.ofReal_zero]
  rw [sum_eq_zero he,zero_div]

theorem high_block {b D : ℕ} (hb : 0 < b) (hd : 0 < D) (g t : ℕ) (k : Key)
    (a c : ℕ) {q : ℕ} (hq : q < b^t) :
    ∑ j ∈ range (D*b^g), liftStep D (b^(g+t)) (fun h => (modeC true b g t k a c h:ℂ))
      (D*b^g*q+j) = 0 := by
  rw [complex_blocks]
  have he (i : ℕ) (hi : i ∈ range (b^g)) (j : ℕ) (hj : j ∈ range D) :
      (D*b^g*q+(D*i+j))/D%b^(g+t)=i+b^g*q := by
    have ht : i+b^g*q < b^(g+t) := by
      rw [pow_add]
      have hx := Nat.mul_le_mul_left (b^g) hq
      rw [Nat.mul_succ] at hx
      have := mem_range.mp hi
      omega
    rw [mul_assoc,← add_assoc,← mul_add,add_comm _ j,Nat.add_mul_div_left _ _ hd,
      Nat.div_eq_of_lt (mem_range.mp hj),zero_add,add_comm,Nat.mod_eq_of_lt ht]
  unfold liftStep
  rw [sum_congr rfl (fun i hi => sum_congr rfl (fun j hj =>
    congrArg (fun h => (modeC true b g t k a c h:ℂ)) (he i hi j hj)))]
  simp only [sum_const,card_range,nsmul_eq_mul,← mul_sum,← Complex.ofReal_sum,
    center_high hb g t k a c q,Complex.ofReal_zero,mul_zero]
end Cost
end
end AuxNiceness.C3

/- WaveC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
local notation "cc" => starRingEnd ℂ
theorem centered_wave {W T M : ℕ} (hw : 0 < W) (ht : 0 < T) (hm : M=W*T)
    (f : ℕ → ℂ) (hf : ∀ n, ‖f n‖ ≤ 1)
    (hz : ∀ q < T, ∑ j ∈ range W, f (W*q+j) = 0) (h : ℕ)
    {l : ℝ} (hl : rootZ M ^ h = turnZ (l/M)) :
    ‖dft M f h‖ ≤ 16*|l|/T := by
  subst M
  let M := W*T
  have hn : 0 < M := by unfold M;positivity
  have he (j : ℕ) (hj : j < W) : ‖χ M h j - 1‖ ≤ 16*|l|/T := by
    have h₀ : turnZ 0 = 1 := by simp [turnZ]
    have h₁ := near_powers (turn_norm (l/M)) (turn_norm 0) j
    have h₂ := h₁.trans (mul_le_mul_of_nonneg_left (turn_lip (l/M) 0) (Nat.cast_nonneg _))
    rw [h₀,one_pow,sub_zero,abs_div,abs_of_pos (by positivity : (0:ℝ)<M)] at h₂
    rw [χ,pow_mul,hl]
    apply h₂.trans
    unfold M
    rw [Nat.cast_mul]
    have hj' : (j:ℝ) ≤ W := Nat.cast_le.mpr hj.le
    apply le_trans (mul_le_mul_of_nonneg_right hj' (by positivity))
    exact le_of_eq (by field_simp)
  have hx (q : ℕ) (hq : q < T) :
      ‖∑ j ∈ range W, f (W*q+j)*cc (χ M h (W*q+j))‖ ≤ W*(16*|l|/(T:ℝ)) := by
    rw [← sub_zero (∑ j ∈ range W, _),← zero_mul (cc (χ M h (W*q))),← hz q hq,
      sum_mul,← sum_sub_distrib]
    apply le_trans (sum_cap _ _ (C:=16*|l|/T) ?_) (by rw [card_range])
    intro j hj
    rw [← mul_sub,← map_sub,norm_mul,Complex.norm_conj]
    apply (mul_le_of_le_one_left (norm_nonneg _) (hf _)).trans
    rw [show χ M h (W*q+j) - χ M h (W*q) = χ M h (W*q)*(χ M h j - 1) by
      simp only [χ,mul_add,pow_add,mul_sub,mul_one],norm_mul,show ‖χ M h (W*q)‖ = 1
        from point_unit _ _,one_mul]
    exact he _ (mem_range.mp hj)
  rw [dft,norm_div,Complex.norm_natCast,div_le_iff₀ (by positivity : (0:ℝ)<↑(W*T:ℕ)),complex_blocks]
  apply (sum_cap _ _ (fun q hq => hx q (mem_range.mp hq))).trans
  rw [card_range,Nat.cast_mul]
  exact le_of_eq (by ring)
end Cost
end
end AuxNiceness.C3

/- EnergyC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem taper_le {M H : ℕ} (hh : H ≤ M) (hp : 0 < H) (f : ℕ → ℂ) (h : ℕ) :
    ‖spectrum M H f h‖ ≤ ‖dft M f h‖ := by
  have hs := symbol_bound (hp.trans_le hh) hh hp h
  rw [Complex.normSq_eq_norm_sq] at hs
  rw [spectrum,norm_mul]
  exact mul_le_of_le_one_right (norm_nonneg _)
    (le_of_sq_le_sq (by simpa using hs) (by norm_num : (0:ℝ) ≤ 1))

theorem taper_energy {M H : ℕ} (hh : H ≤ M) (hp : 0 < H)
    (f : ℕ → ℂ) : (M:ℝ)*(∑ i ∈ range M, ‖spectrum M H f i‖^2) ≤
      ∑ x ∈ range M, ‖f x‖^2 := by
  have hm := hp.trans_le hh
  apply le_trans (b:=(M:ℝ)*∑ i ∈ range M, ‖dft M f i‖^2)
  · apply mul_le_mul_of_nonneg_left _ (by positivity)
    exact sum_le_sum fun i _ => pow_le_pow_left₀ (norm_nonneg _) (taper_le hh hp f i) 2
  rw [← parse hm]
  apply sum_le_sum;intro x hx
  rw [dft_inverse hm,Nat.mod_eq_of_lt (mem_range.mp hx)]

def twoTaper (S C U V : ℕ) (f : ℕ → ℕ → ℂ) (a k : ℕ) :=
  spectrum S U (fun s => spectrum C V (f s) k) a

theorem two_energy {S C U V : ℕ} (hu : 0 < U) (hv : 0 < V) (hs : U ≤ S) (hc : V ≤ C)
    (f : ℕ → ℕ → ℂ) :
    (S:ℝ)*C*(∑ a ∈ range S, ∑ k ∈ range C, ‖twoTaper S C U V f a k‖^2) ≤
    ∑ s ∈ range S, ∑ c ∈ range C, ‖f s c‖^2 := by
  unfold twoTaper
  rw [sum_comm,mul_comm (S:ℝ),mul_assoc,mul_sum (range C) _ (S:ℝ)]
  apply le_trans (mul_le_mul_of_nonneg_left (sum_le_sum fun k _ =>
    taper_energy hs hu (fun s => spectrum C V (f s) k)) (Nat.cast_nonneg C))
  rw [sum_comm,mul_sum]
  exact sum_le_sum fun s _ => taper_energy hc hv _

theorem two_cap {S C U V : ℕ} (hu : 0 < U) (hv : 0 < V) (hs : U ≤ S) (hc : V ≤ C)
    {f : ℕ → ℕ → ℂ} {r : ℝ} (hf : ∀ s c, ‖f s c‖ ≤ r) :
    ∑ a ∈ range S, ∑ k ∈ range C, ‖twoTaper S C U V f a k‖^2 ≤ r^2 := by
  have h₁ := hu.trans_le hs
  have h₂ := hv.trans_le hc
  apply le_of_mul_le_mul_left _ (by positivity : 0 < (S:ℝ)*C)
  apply (two_energy hu hv hs hc f).trans
  apply (sum_le_sum fun s _ => sum_le_sum fun c _ =>
    pow_le_pow_left₀ (norm_nonneg _) (hf s c) 2).trans
  rw [sum_const,card_range,nsmul_eq_mul,sum_const,card_range,nsmul_eq_mul,mul_assoc]
end Cost
end
end AuxNiceness.C3

/- SliceC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def gridC (D b g t : ℕ) (F : ℕ → ℕ → ℕ → ℝ) (s c : ℕ) :=
  liftStep D (b^(g+t)) (fun h => (F s (c/D%b^(g+t)) h:ℂ))

def coeffC (S D b g t U V : ℕ) (A : ℕ → ℕ) (F : ℕ → ℕ → ℕ → ℝ) (a k l : ℕ) :=
  let M := D*b^(g+t)
  twoTaper S M U V (fun s c => spectrum M V (gridC D b g t F (A s) c) l) a k

theorem high_slice {b D S g t U V : ℕ} (hb : 0 < b) (hd : 0 < D)
    (hu : 0 < U) (hv : 0 < V) (hs : U ≤ S) (hc : V ≤ D*b^(g+t))
    (A : ℕ → ℕ) (k : Key) (l : ℕ) {r : ℝ}
    (hr : rootZ (D*b^(g+t)) ^ l = turnZ (r/↑(D*b^(g+t):ℕ))) :
    ∑ a ∈ range S, ∑ j ∈ range (D*b^(g+t)),
      ‖coeffC S D b g t U V A (modeC true b g t k) a j l‖^2 ≤ (16*|r|/↑(b^t:ℕ))^2 := by
  apply two_cap hu hv hs hc
  intro s c
  apply (taper_le hc hv _ _).trans
  apply centered_wave (W:=D*b^g) (by positivity) (by positivity) (by rw [pow_add,mul_assoc]) _ _ _ _ hr
  · intro n
    simp only [gridC,liftStep,Complex.norm_real,Real.norm_eq_abs]
    exact mode_bound hb _ _ _ _ _ _ _
  · intro q hq
    exact high_block hb hd g t k _ _ hq

theorem spectrum_swap (M V : ℕ) (f : ℕ → ℕ → ℂ) (i j : ℕ) :
    spectrum M V (fun x => spectrum M V (f x) j) i =
    spectrum M V (fun y => spectrum M V (fun x => f x y) i) j := by
  simp only [spectrum,dft,div_eq_mul_inv,sum_mul]
  rw [sum_comm]
  apply sum_congr rfl;intro y _
  apply sum_congr rfl;intro x _
  ring

theorem low_slice {b D : ℕ} (hb : 0 < b) (hd : 0 < D)
    (S g t U V : ℕ) (A : ℕ → ℕ) (k : Key) (a l : ℕ) :
    coeffC S D b g t U V A (modeC false b g t k) a 0 l = 0 := by
  let M := D*b^(g+t)
  have h (s : ℕ) : spectrum M V (fun c =>
      spectrum M V (gridC D b g t (modeC false b g t k) (A s) c) l) 0 = 0 := by
    rw [spectrum_swap]
    have he (y : ℕ) : spectrum M V (fun x =>
        gridC D b g t (modeC false b g t k) (A s) x y) 0 = 0 := by
      change spectrum M V (liftStep D (b^(g+t)) (fun c =>
        (modeC false b g t k (A s) c (y/D%b^(g+t)):ℂ))) 0 = 0
      rw [spectrum,low_free hb hd,zero_mul]
    simp only [he]
    simp [spectrum,dft]
  unfold coeffC twoTaper
  unfold M at h
  simp only [h]
  simp [spectrum,dft]
end Cost
end
end AuxNiceness.C3

/- BandC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem coeff_energy {b D S g t U V : ℕ} (hb : 0 < b) (hd : 0 < D)
    (hu : 0 < U) (hv : 0 < V) (hs : U ≤ S) (hc : V ≤ D*b^(g+t))
    (A : ℕ → ℕ) (k : Key) (hi : Bool) :
    let M := D*b^(g+t)
    ∑ l ∈ range M, ∑ a ∈ range S, ∑ j ∈ range M,
      ‖coeffC S D b g t U V A (modeC hi b g t k) a j l‖^2 ≤ 1 := by
  intro M
  let f := fun s => gridC D b g t (modeC hi b g t k) (A s)
  have h₁ := hu.trans_le hs
  have h₂ : 0 < M := by unfold M;positivity
  have h (s c : ℕ) : ∑ l ∈ range M, ‖spectrum M V (f s c) l‖^2 ≤ 1 := by
    apply le_of_mul_le_mul_left _ (by positivity : 0 < (M:ℝ))
    apply (taper_energy hc hv _).trans
    have he (n : ℕ) : ‖f s c n‖^2 ≤ 1 := by
      simp only [f,gridC,liftStep,Complex.norm_real,Real.norm_eq_abs]
      exact (pow_le_pow_left₀ (abs_nonneg _) (mode_bound hb _ _ _ _ _ _ _) 2).trans (by norm_num)
    simpa using sum_le_sum (s:=range M) fun n _ => he n
  apply le_of_mul_le_mul_left _ (by positivity : 0 < (S:ℝ)*M)
  rw [mul_sum]
  apply (sum_le_sum fun l _ => two_energy hu hv hs hc
    (fun s c => spectrum M V (f s c) l)).trans
  rw [sum_comm]
  apply le_trans (b:=∑ _s ∈ range S, (M:ℝ))
  · apply sum_le_sum;intro s _
    rw [sum_comm]
    simpa using sum_le_sum (s:=range M) fun c _ => h s c
  simp

theorem band_rate {b : ℕ} (hb : 18 ≤ b) :
    3*exp (30000*(b:ℝ))*(16*exp (30000*(b:ℝ))/exp (60000*(b:ℝ)))^2 ≤ exp (-10000*(b:ℝ)) := by
  have hh : (18:ℝ) ≤ b := by exact_mod_cast hb
  have h : (768:ℝ) ≤ exp (20000*(b:ℝ)) := by linarith [add_one_le_exp (20000*(b:ℝ))]
  rw [div_eq_mul_inv,← exp_neg,mul_assoc (16:ℝ),← exp_add,mul_pow,← exp_nat_mul]
  push_cast
  rw [show 3*exp (30000*(b:ℝ))*(16^2 * exp (2*(30000*b + -(60000*b)))) =
    768*(exp (30000*b)*exp (2*(30000*b + -(60000*b)))) by ring,← exp_add]
  apply (mul_le_mul_of_nonneg_right h (exp_pos _).le).trans
  rw [← exp_add]
  exact exp_le_exp.mpr (by linarith)

theorem high_removal {b D S g t U V : ℕ} (hb : 18 ≤ b) (hd : 0 < D)
    (hu : 0 < U) (hv : 0 < V) (hs : U ≤ S) (hc : V ≤ D*b^(g+t))
    (ht : exp (60000*(b:ℝ)) ≤ (b:ℝ)^t)
    (A : ℕ → ℕ) (k : Key) (L : Finset ℕ) (hl : (L.card:ℝ) ≤ 3*exp (30000*(b:ℝ)))
    (hr : ∀ l ∈ L, ∃ r : ℝ, |r| ≤ exp (30000*(b:ℝ)) ∧
      rootZ (D*b^(g+t)) ^ l = turnZ (r/↑(D*b^(g+t):ℕ))) :
    ∑ l ∈ L, ∑ a ∈ range S, ∑ j ∈ range (D*b^(g+t)),
      ‖coeffC S D b g t U V A (modeC true b g t k) a j l‖^2 ≤ exp (-10000*(b:ℝ)) := by
  apply le_trans (b:=∑ _l ∈ L, (16*exp (30000*(b:ℝ))/exp (60000*(b:ℝ)))^2)
  · apply sum_le_sum;intro l h
    obtain ⟨r,hr',he⟩ := hr l h
    apply (high_slice (by omega) hd hu hv hs hc A k l he).trans
    rw [Nat.cast_pow]
    gcongr
  rw [sum_const,nsmul_eq_mul]
  exact (mul_le_mul_of_nonneg_right hl (sq_nonneg _)).trans (band_rate hb)
end Cost
end
end AuxNiceness.C3

/- FinalC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def lowHeights (b M : ℕ) := insert 0 (signedBand M ⌊exp (30000*(b:ℝ))⌋₊)

theorem height_truncation {s b D S g U V : ℕ} (he : b=2^s) (hs : 20 ≤ s)
    (hd : 0 < D) (hu : 0 < U) (hv : 0 < V) (hS : U ≤ S)
    (hc : V ≤ D*b^(g+collar b s)) (A : ℕ → ℕ) (k : Key) :
    let M := D*b^(g+collar b s)
    ∑ l ∈ lowHeights b M, ∑ a ∈ range S, ∑ j ∈ range M,
      ‖coeffC S D b g (collar b s) U V A (modeC true b g (collar b s) k) a j l‖^2 ≤
      exp (-10000*(b:ℝ)) := by
  intro M
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 18 ≤ b := by omega
  have hb' : (18:ℝ) ≤ b := by exact_mod_cast hb
  let H := ⌊exp (30000*(b:ℝ))⌋₊
  have hh : (H:ℝ) ≤ exp (30000*(b:ℝ)) := Nat.floor_le (exp_pos _).le
  have ha : 2 < exp (30000*(b:ℝ)) := by linarith [add_one_le_exp (30000*(b:ℝ))]
  have hm : 2*H < M := by
    have ht : exp (60000*(b:ℝ)) ≤ M := by
      apply (collar_power he hs).trans
      exact_mod_cast (Nat.pow_le_pow_right (by omega : 0 < b) (Nat.le_add_left (collar b s) g)).trans
        (Nat.le_mul_of_pos_left _ hd)
    have hu' : 2*(H:ℝ) < M := by
      apply lt_of_lt_of_le _ ht
      rw [show 60000*(b:ℝ)=30000*b+30000*b by ring,exp_add]
      exact (mul_le_mul_of_nonneg_left hh (by norm_num : (0:ℝ) ≤ 2)).trans_lt
        (mul_lt_mul_of_pos_right ha (exp_pos _))
    exact_mod_cast hu'
  apply high_removal hb hd hu hv hS hc (collar_power he hs)
  · have h : (signedBand M H).card ≤ H+H := by
      unfold signedBand
      exact (card_union_le _ _).trans (add_le_add (card_image_le.trans (card_range H).le)
        (card_image_le.trans (card_range H).le))
    have hn : (lowHeights b M).card ≤ H+H+1 :=
      (card_insert_le _ _).trans (Nat.add_le_add_right h _)
    apply (Nat.cast_le.mpr hn).trans
    push_cast
    linarith
  intro l hl
  refine ⟨freq M H l,?_,?_⟩
  · rcases mem_insert.mp hl with h|h
    · rw [h,freq,ite_eq_left (Nat.zero_le _),Nat.cast_zero,abs_zero]
      exact (exp_pos _).le
    exact (freq_bounds hm h).2.1.trans hh
  simpa only [mul_one,Nat.cast_one,mul_one_div] using turn_tick (by omega : 0 < M) H l 1

theorem comparisons_of_long {G : ℕ} (hg : 603536 ≤ G) :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
      let g := gapFor b s G
      let v := extraFor b s
      cubeLong b g (collar b s) →
      Comparisons b g v (lam b g v (cutoff b 10)) (remTerm b g v (cutoff b 10)) := by
  obtain ⟨i,hi⟩ := comparisons_of_cube hg
  refine ⟨i+10*(G+100000),?_⟩
  intro s hs ha b he g v hm
  exact hi s (by omega) ha b he (cube_from_long (G:=G) he ((Nat.le_add_left _ i).trans hs) ha hm)
end Cost
end
end AuxNiceness.C3

/- PolyC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem filter_cap {M H : ℕ} (hh : H ≤ M) (hp : 0 < H)
    {f : ℕ → ℂ} {r : ℝ} (hf : ∀ i, ‖f i‖ ≤ r) (x : ℕ) : ‖filtered M H f x‖ ≤ r := by
  apply (norm_sum_le _ _).trans
  apply le_trans (b:=∑ i ∈ range M, kernel M H i*r)
  · apply sum_le_sum;intro i _
    rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (kernel_pos _ _ _)]
    exact mul_le_mul_of_nonneg_left (hf _) (kernel_pos _ _ _)
  rw [← sum_mul,kernel_sum (by omega) hh hp,one_mul]

theorem filter_sum (M H N : ℕ) (f : ℕ → ℕ → ℂ) (c : ℕ → ℂ) (x : ℕ) :
    filtered M H (fun i => ∑ j ∈ range N, f j i*c j) x =
    ∑ j ∈ range N, filtered M H (f j) x*c j := by
  simp only [filtered,mul_sum,sum_mul,mul_assoc]
  rw [sum_comm]

def smooth3 (S M U V : ℕ) (f : ℕ → ℕ → ℕ → ℂ) (x y z : ℕ) :=
  filtered S U (fun i => filtered M V (fun j => filtered M V (f i j) z) y) x

theorem smooth_unit {S M U V : ℕ} (hu : 0 < U) (hv : 0 < V) (hs : U ≤ S) (hm : V ≤ M)
    {f : ℕ → ℕ → ℕ → ℂ} (hf : ∀ i j k, ‖f i j k‖ ≤ 1) (x y z : ℕ) :
    ‖smooth3 S M U V f x y z‖ ≤ 1 :=
  filter_cap hs hu (fun i => filter_cap hm hv (fun j => filter_cap hm hv (hf i j) z) y) x

theorem smooth_series {S D b g t : ℕ} (hs : 0 < S) (hm : 0 < D*b^(g+t))
    (U V : ℕ) (A : ℕ → ℕ) (F : ℕ → ℕ → ℕ → ℝ) (x y z : ℕ) :
    let M := D*b^(g+t)
    smooth3 S M U V (fun i => gridC D b g t F (A i)) x y z =
      ∑ l ∈ range M, (∑ k ∈ range M, (∑ a ∈ range S,
        coeffC S D b g t U V A F a k l * χ S a x) * χ M k y) * χ M l z := by
  intro M
  change 0 < M at hm
  let f := fun i => gridC D b g t F (A i)
  have h (i : ℕ) : filtered M V (fun j => filtered M V (f i j) z) y =
      ∑ l ∈ range M, filtered M V (fun j => spectrum M V (f i j) l) y * χ M l z := by
    simp only [filtered_eq hm V (f i _) z]
    exact filter_sum M V M (fun l j => spectrum M V (f i j) l) (fun l => χ M l z) y
  change filtered S U (fun i => filtered M V (fun j => filtered M V (f i j) z) y) x = _
  simp only [h]
  rw [filter_sum S U M (fun l i => filtered M V (fun j => spectrum M V (f i j) l) y)
    (fun l => χ M l z)]
  apply sum_congr rfl;intro l _
  congr 1
  simp only [filtered_eq hm V _ y]
  rw [filter_sum S U M (fun k i => spectrum M V (fun j => spectrum M V (f i j) l) k)
    (fun k => χ M k y)]
  simp only [filtered_eq hs,coeffC,twoTaper,f,M]
end Cost
end
end AuxNiceness.C3

/- BlurC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def blur (D K H R x : ℕ) :=
  ∑ i ∈ range (D*K), (kernel (D*K) H i*(6*rim D R (x+i)) + 6*farK (D*K) H R i)

theorem blur_step {D K H : ℕ} (hd : 0 < D) (hh : H ≤ D*K) (hp : 0 < H)
    {f : ℕ → ℂ} (hf : ∀ i, ‖f i‖ ≤ 1) (x R : ℕ) :
    ‖liftStep D K f x-filtered (D*K) H (liftStep D K f) x‖ ≤ blur D K H R x := by
  have he : (∑ i ∈ range (D*K), (kernel (D*K) H i:ℂ)) = 1 := by
    rw [← Complex.ofReal_sum,kernel_sum (hp.trans_le hh) hh hp,Complex.ofReal_one]
  have eq : liftStep D K f x =
      ∑ i ∈ range (D*K), (kernel (D*K) H i:ℂ)*liftStep D K f x := by rw [← sum_mul,he,one_mul]
  rw [eq,filtered,← sum_sub_distrib]
  apply (norm_sum_le _ _).trans
  apply sum_le_sum;intro i hi
  rw [← mul_sub]
  exact noise_cell hd (mem_range.mp hi) (fun j => (hf j).trans (by norm_num)) _

def blockC (D K B : ℕ) (F : ℕ → ℕ → ℕ → ℝ) (x y z : ℕ) : ℂ :=
  F (x/D%K) (y/D%B) (z/D%B)

theorem block_boundC {D K B U V : ℕ} (hd : 0 < D)
    (hu : 0 < U) (hv : 0 < V) (hs : U ≤ D*K) (hm : V ≤ D*B)
    {F : ℕ → ℕ → ℕ → ℝ} (hf : ∀ i j k, |F i j k| ≤ 1) (x y z R : ℕ) :
    ‖blockC D K B F x y z-smooth3 (D*K) (D*B) U V (blockC D K B F) x y z‖ ≤
      blur D B V R z + blur D B V R y + blur D K U R x := by
  let f := fun i j k => (F i j k:ℂ)
  have he (i j k) : ‖f i j k‖ ≤ 1 := by rw [show f i j k=(F i j k:ℂ) by rfl,
    Complex.norm_real,Real.norm_eq_abs];exact hf _ _ _
  let g := fun i j => filtered (D*B) V (liftStep D B (f i j)) z
  have hg (i j) : ‖g i j‖ ≤ 1 := filter_cap hm hv (fun _ => he _ _ _) _
  let h := fun i => filtered (D*B) V (liftStep D B (g i)) y
  have hh (i) : ‖h i‖ ≤ 1 := filter_cap hm hv (fun _ => hg _ _) _
  apply (norm_sub_le_norm_sub_add_norm_sub _ (h (x/D%K)) _).trans
  apply add_le_add _ (blur_step hd hs hu hh x R)
  apply (norm_sub_le_norm_sub_add_norm_sub _ (g (x/D%K) (y/D%B)) _).trans
  exact add_le_add (blur_step hd hm hv (he (x/D%K) (y/D%B)) z R)
    (blur_step hd hm hv (hg (x/D%K)) y R)
end Cost
end
end AuxNiceness.C3

/- RootC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def meshC (P B : ℕ) := (P*B)^2
def strideC (P B : ℕ) := P*B^2

theorem mesh_read {b d : ℕ} (hb : 0 < b) (hd : d ≤ rootLen b) (n : ℕ)
    (F : ℕ → ℕ → ℕ → ℝ) :
    let P := b^(rootLen b-d)
    let B := b^d
    let W := strideC P B
    blockC (meshC P B) (B^2) B F (W*n^2) (W*n^3) (n^3) = (rootC b d F n:ℂ) := by
  intro P B W
  have hw : 0 < W := by unfold W strideC P B;positivity
  have h (m : ℕ) : W*m / meshC P B = m/P := by
    rw [show meshC P B = W*P by unfold W meshC strideC;ring,Nat.mul_div_mul_left _ _ hw]
  have ht : meshC P B = b^(2*rootLen b) := by
    unfold meshC P B
    rw [← pow_add,Nat.sub_add_cancel hd,← pow_mul,Nat.mul_comm]
  rw [blockC,h,h,ht,show B^2=b^(2*d) by unfold B;rw [← pow_mul,Nat.mul_comm]]
  rfl

def polyC (P B U V : ℕ) (F : ℕ → ℕ → ℕ → ℝ) (n : ℕ) :=
  let D := meshC P B
  let W := strideC P B
  smooth3 (D*B^2) (D*B) U V (blockC D (B^2) B F) (W*n^2) (W*n^3) (n^3)

def errorC (P B U V R n : ℕ) :=
  let D := meshC P B
  let W := strideC P B
  blur D B V R (n^3) + blur D B V R (W*n^3) + blur D (B^2) U R (W*n^2)

theorem poly_root {b d : ℕ} (hb : 0 < b) (hd : d ≤ rootLen b)
    {F : ℕ → ℕ → ℕ → ℝ} (hf : ∀ i j k, |F i j k| ≤ 1) (U V R : ℕ) :
    let P := b^(rootLen b-d)
    let B := b^d
    let D := meshC P B
    0 < U → 0 < V → U ≤ D*B^2 → V ≤ D*B →
      ∀ n, ‖polyC P B U V F n‖ ≤ 1 ∧
        ‖(rootC b d F n:ℂ)-polyC P B U V F n‖ ≤ errorC P B U V R n := by
  intro P B D hu hv hs hm n
  constructor
  · apply smooth_unit hu hv hs hm
    intro i j k
    rw [blockC,Complex.norm_real,Real.norm_eq_abs]
    exact hf _ _ _
  rw [← mesh_read hb hd]
  exact block_boundC (by unfold D meshC P B;positivity) hu hv hs hm hf _ _ _ _

theorem poly_expansion {P b g t : ℕ} (hp : 0 < P) (hb : 0 < b)
    (U V : ℕ) (F : ℕ → ℕ → ℕ → ℝ) (n : ℕ) :
    let B := b^(g+t)
    let D := meshC P B
    let W := strideC P B
    let M := D*B
    let S := D*B^2
    polyC P B U V F n =
      ∑ l ∈ range M, (∑ k ∈ range M, (∑ a ∈ range S,
        coeffC S D b g t U V (fun i => i/D%B^2) F a k l * χ S a (W*n^2)) *
          χ M k (W*n^3)) * χ M l (n^3) := by
  intro B D W M S
  exact smooth_series (S:=S) (D:=D) (b:=b) (g:=g) (t:=t) (by unfold S D meshC B;positivity)
    (by unfold D meshC B;positivity) U V (fun i => i/D%B^2) F _ _ _
end Cost
end
end AuxNiceness.C3

/- ChangeC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
theorem unit_product {x y z w : ℂ} (hx : ‖x‖ ≤ 1) (hw : ‖w‖ ≤ 1) :
    ‖x*y-z*w‖ ≤ ‖x-z‖ + ‖y-w‖ := by
  rw [show x*y-z*w = (x-z)*w + x*(y-w) by ring]
  apply (norm_add_le _ _).trans
  rw [norm_mul,norm_mul]
  exact add_le_add (mul_le_of_le_one_right (norm_nonneg _) hw)
    (mul_le_of_le_one_left (norm_nonneg _) hx)

def prodC (P v u n : ℕ) (f : ℕ → ℂ) :=
  f n*f (n+P*u)*(f (n+v)*f (n+P*u+v))

theorem product_error {f : ℕ → ℝ} {p : ℕ → ℂ} {e : ℕ → ℝ}
    (hf : ∀ i, |f i| ≤ 1) (hp : ∀ i, ‖p i‖ ≤ 1 ∧ ‖(f i:ℂ)-p i‖ ≤ e i)
    (P v u n : ℕ) :
    ‖(corner P f v u n:ℂ)-prodC P v u n p‖ ≤
      e n+e (n+P*u)+(e (n+v)+e (n+P*u+v)) := by
  have hx (i) : ‖(f i:ℂ)‖ ≤ 1 := by rw [Complex.norm_real,Real.norm_eq_abs];exact hf _
  have ht (i j) : ‖(f i:ℂ)*f j-p i*p j‖ ≤ e i + e j :=
    (unit_product (hx _) (hp _).1).trans (add_le_add (hp _).2 (hp _).2)
  simp only [corner,Complex.ofReal_mul,prodC]
  apply le_trans _ (add_le_add (ht n (n+P*u)) (ht (n+v) (n+P*u+v)))
  apply unit_product
  · rw [norm_mul];exact (mul_le_of_le_one_right (norm_nonneg _) (hx _)).trans (hx _)
  rw [norm_mul];exact (mul_le_of_le_one_right (norm_nonneg _) (hp _).1).trans (hp _).1

theorem interval_cap {N t L : ℕ} {e : ℕ → ℝ} (he : ∀ i, 0 ≤ e i) (h : t+N ≤ L) :
    ∑ i ∈ range N, e (i+t) ≤ ∑ i ∈ range L, e i := by
  apply le_trans _ (sum_le_sum_of_subset_of_nonneg (range_mono h) (fun i _ _ => he i))
  rw [sum_range_add]
  simp only [add_comm t]
  exact le_add_of_nonneg_left (sum_nonneg fun _ _ => he _)

theorem change_interval {f : ℕ → ℝ} {p : ℕ → ℂ} {e : ℕ → ℝ}
    (hf : ∀ i, |f i| ≤ 1) (hp : ∀ i, ‖p i‖ ≤ 1 ∧ ‖(f i:ℂ)-p i‖ ≤ e i)
    (P B Y v u : ℕ) (hu : u < B) (hv : v < Y) :
    |∑ n ∈ range (P*(B-u)), corner P f v u n| ≤
    ‖∑ n ∈ range (P*(B-u)), prodC P v u n p‖ + 4*∑ n ∈ range (P*B+Y), e n := by
  have he (i) := (norm_nonneg _).trans (hp i).2
  have ha (t : ℕ) (h : t ≤ P*u+v) :
      ∑ i ∈ range (P*(B-u)), e (i+t) ≤ ∑ i ∈ range (P*B+Y), e i :=
    interval_cap he (by rw [Nat.mul_sub];have := Nat.mul_le_mul_left P hu.le;omega)
  rw [← Real.norm_eq_abs,← Complex.norm_real,Complex.ofReal_sum,add_comm]
  apply (norm_le_norm_sub_add _ _).trans
  apply add_le_add _ le_rfl
  rw [← sum_sub_distrib]
  apply (norm_sum_le _ _).trans
  apply (sum_le_sum fun n _ => product_error hf hp P v u n).trans
  simp only [sum_add_distrib,add_assoc _ (P*u) v]
  have h₀ := ha 0 (by omega)
  simp only [add_zero] at h₀
  linarith only [h₀,ha (P*u) (by omega),ha v (by omega),ha (P*u+v) le_rfl]
end Cost
end
end AuxNiceness.C3

/- FinishC -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open InjectiveSample
open scoped Classical
def waveMass (P B Y V : ℕ) (p : ℕ → ℂ) :=
  ∑ v ∈ (range Y).filter (V ≤ ·), ∑ u ∈ range B,
    ‖∑ n ∈ range (P*(B-u)), prodC P v u n p‖

theorem long_change {f : ℕ → ℝ} {p : ℕ → ℂ} {e : ℕ → ℝ}
    (hf : ∀ i, |f i| ≤ 1) (hp : ∀ i, ‖p i‖ ≤ 1 ∧ ‖(f i:ℂ)-p i‖ ≤ e i)
    (P B Y V : ℕ) :
    longMass P B Y V f ≤ waveMass P B Y V p +
      Y*(B:ℝ)*(4*∑ n ∈ range (P*B+Y), e n) := by
  apply (sum_le_sum fun v hv => sum_le_sum fun u hu =>
    change_interval hf hp P B Y v u (mem_range.mp hu) (mem_range.mp (mem_filter.mp hv).1)).trans
  simp only [sum_add_distrib,sum_const,card_range,nsmul_eq_mul,waveMass,mul_assoc]
  apply add_le_add le_rfl
  have he : 0 ≤ ∑ n ∈ range (P*B+Y), e n :=
    sum_nonneg fun n _ => (norm_nonneg _).trans (hp n).2
  exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr
    ((card_filter_le _ _).trans (card_range Y).le)) (by positivity)

structure WaveBounds (b g t U V R : ℕ) : Prop where
  widthS : 0 < U ∧ U ≤ meshC (b^(rootLen b-(g+t))) (b^(g+t))*(b^(g+t))^2
  widthC : 0 < V ∧ V ≤ meshC (b^(rootLen b-(g+t))) (b^(g+t))*b^(g+t)
  boundary :
    let P := b^(rootLen b-(g+t))
    let B := b^(g+t)
    let Y := cubeWindow b (g+t)
    ∑ n ∈ range (P*B+Y), errorC P B U V R n ≤ (P:ℝ)*B*exp (-80*(b:ℝ))/8
  oscillation :
    let P := b^(rootLen b-(g+t))
    let B := b^(g+t)
    let Y := cubeWindow b (g+t)
    ∀ k ∈ keys b, ∀ hi, waveMass P B Y (firstLong b (g+t))
      (polyC P B U V (modeC hi b g t k)) ≤ (P:ℝ)*B^2*Y*exp (-80*(b:ℝ))/2

theorem wave_to_long {b g t U V R : ℕ} (hb : 0 < b) (hd : g+t ≤ rootLen b)
    (h : WaveBounds b g t U V R) : cubeLong b g t := by
  intro k hk hi
  let P := b^(rootLen b-(g+t))
  let B := b^(g+t)
  let Y := cubeWindow b (g+t)
  have hf := mode_bound hb hi g t k
  have hp := poly_root hb hd hf U V R h.widthS.1 h.widthC.1 h.widthS.2 h.widthC.2
  apply (long_change (f:=rootC b (g+t) (modeC hi b g t k)) (fun i => hf _ _ _) hp P B Y _).trans
  apply (add_le_add (h.oscillation k hk hi) (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left h.boundary (by norm_num : (0:ℝ) ≤ 4))
    (by positivity : 0 ≤ (Y:ℝ)*B))).trans
  unfold B Y
  exact le_of_eq (by ring)

theorem comparisons_of_waves {G : ℕ} (hg : 603536 ≤ G) :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b = 2^s →
      let g := gapFor b s G
      let v := extraFor b s
      (∃ U V R, WaveBounds b g (collar b s) U V R) →
      Comparisons b g v (lam b g v (cutoff b 10)) (remTerm b g v (cutoff b 10)) := by
  obtain ⟨i,hi⟩ := comparisons_of_long hg
  refine ⟨i+10*(G+100000),?_⟩
  intro s hs ha b he g v hw
  obtain ⟨U,V,R,h⟩ := hw
  have hs' : 10*(G+100000) ≤ s := (Nat.le_add_left _ i).trans hs
  have ht : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hh := (guard_bounds he hs'
    ((by decide : 48000 ≤ 100000).trans (Nat.le_add_left _ _)) ha).gap
  rw [show gapFor b s (G+100000) = g + collar b s by unfold g collar gapFor;ring] at hh
  exact hi s (by omega) ha b he (wave_to_long (by omega) (by omega) h)
end Cost
end
end AuxNiceness.C3

















































































