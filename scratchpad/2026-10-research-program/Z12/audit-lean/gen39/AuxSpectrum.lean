import AuxReserved
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open scoped Classical
def rawF (b : ℕ) (D : Finset ℕ) (x : ℝ) : ℂ :=
  (∑ d ∈ D, turnZ (d*x)) - ((rootLen b:ℝ)/b : ℝ) *
    (∑ d ∈ range b, turnZ (d*x))

def spectrumF (b : ℕ) (D : Finset ℕ) (x : ℝ) : ℂ :=
  rawF b D x / ((b:ℝ)-rootLen b : ℝ)

def gridF (b j d : ℕ) : ℂ := turnZ ((d:ℝ)*(j/((b:ℝ)^2)))
def probeF (b i d : ℕ) : ℝ :=
  if i%2=0 then (gridF b (i/2) d).re else (gridF b (i/2) d).im

theorem probe_boundF (b i d : ℕ) : |probeF b i d| ≤ 1 := by
  unfold probeF gridF
  split
  · exact (Complex.abs_re_le_norm _).trans_eq (turn_norm _)
  · exact (Complex.abs_im_le_norm _).trans_eq (turn_norm _)

theorem grid_boundF {b n j : ℕ} {r : ℝ}
    (h : balancedR b (range (2*b^2)) (probeF b) r n) (hj : j < b^2) :
    ‖rawF b (unused b (cubeExterior b n)) ((j:ℝ)/b^2)‖ ≤ 8*b*r := by
  have a := h (2*j) (mem_range.mpr (by omega))
  have c := h (2*j+1) (mem_range.mpr (by omega))
  have ha : probeF b (2*j) = fun d => (gridF b j d).re := by funext d;simp [probeF]
  have hc : probeF b (2*j+1) = fun d => (gridF b j d).im := by
    funext d;simp [probeF,show (2*j+1)/2=j by omega,show (2*j+1)%2=1 by omega]
  rw [ha] at a
  rw [hc] at c
  apply (Complex.norm_le_abs_re_add_abs_im _).trans
  simp only [rawF,Complex.sub_re,Complex.sub_im,Complex.re_sum,Complex.im_sum,
    Complex.mul_re,Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero,add_zero]
  unfold gridF at a c
  linarith only [a,c]

theorem tick_sumF {b : ℕ} (hb : 0 < b) {x : ℝ} (hx : 0 ≤ x)
    {D : Finset ℕ} (hd : D ⊆ range b) :
    ‖(∑ d ∈ D, turnZ ((d:ℝ)*((tick (b^2) x:ℝ)/b^2))) -
      ∑ d ∈ D, turnZ (d*x)‖ ≤ 16 := by
  rw [← sum_sub_distrib]
  apply (norm_sum_le _ _).trans
  have hp : (0:ℝ) < b := by exact_mod_cast hb
  calc
    _ ≤ ∑ _d ∈ D, 16*((b:ℝ)/b^2) := by
      apply sum_le_sum
      intro d h
      apply (turn_lip _ _).trans
      have hu := tick_error (W:=b^2) (H:=b) (a:=(d:ℝ)) (by positivity) hx
        (by rw [abs_of_nonneg (by positivity)];exact_mod_cast (mem_range.mp (hd h)).le)
      push_cast at hu
      exact mul_le_mul_of_nonneg_left hu (by norm_num)
    _ ≤ 16 := by
      rw [sum_const,nsmul_eq_mul]
      have ha := card_le_card hd
      rw [card_range] at ha
      apply (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr ha) (by positivity : 0 ≤ 16*((b:ℝ)/b^2))).trans
      field_simp
      linarith

theorem raw_periodF (b : ℕ) (D : Finset ℕ) (x : ℝ) :
    rawF b D x = rawF b D (x-⌊x⌋) := by
  have h (d : ℕ) : turnZ (d*x) = turnZ (d*(x-⌊x⌋)) := by
    rw [show (d:ℝ)*(x-⌊x⌋) = d*x + ↑(-((d:ℤ)*⌊x⌋)) by push_cast;ring,
      turn_add,turn_int,mul_one]
  unfold rawF
  simp only [h]


theorem uniform_boundF {b n : ℕ} {r : ℝ} (hb : 18 ≤ b)
    (h : balancedR b (range (2*b^2)) (probeF b) r n) (x : ℝ) :
    ‖spectrumF b (unused b (cubeExterior b n)) x‖ ≤ 16*r+64/b := by
  let y := x-⌊x⌋
  let D := unused b (cubeExterior b n)
  let j := tick (b^2) y
  let z := (j:ℝ)/b^2
  have hy : 0 ≤ y := sub_nonneg.mpr (Int.floor_le _)
  have hy' : y < 1 := by unfold y;linarith only [Int.lt_floor_add_one x]
  have hp : 0 < b := by omega
  have hj : j < b^2 := by
    apply (Nat.floor_lt (by positivity)).mpr
    exact mul_lt_of_lt_one_right (by positivity) hy'
  have hd : D ⊆ range b := sdiff_subset
  have ha := tick_sumF hp hy hd
  have hc := tick_sumF hp hy (Subset.rfl : range b ⊆ range b)
  have hl : 2*(rootLen b:ℝ) ≤ b := by
    exact_mod_cast (show 2*rootLen b ≤ b by unfold rootLen;omega)
  have hu : (rootLen b:ℝ)/b ≤ 1 := by
    rw [div_le_iff₀ (by positivity)]
    linarith only [hl,Nat.cast_nonneg (α:=ℝ) b]
  have he : ‖rawF b D z - rawF b D y‖ ≤ 32 := by
    unfold rawF
    rw [sub_sub_sub_comm,← mul_sub]
    apply (norm_sub_le _ _).trans
    rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (by positivity)]
    exact (add_le_add ha (mul_le_of_le_one_left (norm_nonneg _) hu |>.trans hc)).trans (by norm_num)
  have hg : ‖rawF b D z‖ ≤ 8*b*r := grid_boundF h hj
  have hh : ‖rawF b D y‖ ≤ 8*b*r+32 := by
    rw [norm_sub_rev] at he
    linarith only [norm_le_norm_sub_add (rawF b D y) (rawF b D z),hg,he]
  have hq : (0:ℝ) < b-rootLen b := by linarith only [hl,show (0:ℝ)<b by positivity]
  unfold spectrumF
  rw [raw_periodF, norm_div,Complex.norm_real,Real.norm_eq_abs,abs_of_pos hq]
  apply (div_le_div_of_nonneg_right hh hq.le).trans
  have hm : (0:ℝ)< b/2 := by positivity
  apply (div_le_div_of_nonneg_left ((norm_nonneg _).trans hh) hm
    (show (b:ℝ)/2 ≤ b-rootLen b by linarith only [hl])).trans
  field_simp
  linarith

def radiusF (b s : ℕ) := Real.sqrt (8*(s:ℝ)/b)

theorem scale_identityF {b : ℕ} (hb : 0 < b) (s : ℕ) :
    (b:ℝ)*radiusF b s ^ 2 = 8*s := by
  rw [radiusF,Real.sq_sqrt (by positivity)]
  field_simp

theorem reserve_roomF {b s : ℕ} (he : b=2^s) (hs : 200000000 ≤ s) :
    8*radiusF b s*b ≤ allowanceR b s := by
  let q : ℕ := 2^(s/4)
  have hp : 0 < q := by unfold q;positivity
  have hb : 0 < b := he.symm ▸ pow_pos (by decide) _
  have hq : 3276800*s ≤ q^2 := by
    have h : s/4 < q := Nat.lt_two_pow_self
    rw [sq]
    exact (show 3276800*s ≤ 13107200*q by omega).trans (Nat.mul_le_mul_right q (by omega))
  have h₁ : q^2*q^2 ≤ b := by
    rw [he,← pow_add,show q=2^(s/4) by rfl,← pow_mul]
    exact Nat.pow_le_pow_right (by decide) (by omega)
  have h₂ : 3276800*s*q^2 ≤ b := (Nat.mul_le_mul_right _ hq).trans h₁
  have h₃ : 40*q ≤ b := by
    have := (Nat.mul_le_mul_left (3276800*s) (Nat.le_self_pow (by decide : 2 ≠ 0) q)).trans h₂
    exact (Nat.mul_le_mul_right q (by omega : 40 ≤ 3276800*s)).trans this
  have h₄ : b ≤ 2*allowanceR b s*(40*q) := by
    let m := 40*q
    have ha : 1 ≤ b/m := Nat.div_pos h₃ (by unfold m;positivity)
    have hc := Nat.mul_le_mul_right m ha
    have hd := Nat.mod_add_div b m
    have hr := Nat.mod_lt b (show 0 < m by unfold m;positivity)
    change b ≤ 2*(b/m)*m
    rw [mul_assoc,mul_comm (b/m) m]
    rw [one_mul,mul_comm (b/m) m] at hc
    omega
  have hw : (3276800:ℝ)*s*(q:ℝ)^2 ≤ b := by exact_mod_cast h₂
  have hl : (640*(q:ℝ)*radiusF b s)^2 ≤ 1^2 := by
    apply le_of_mul_le_mul_left _ (show (0:ℝ)<b by positivity)
    rw [show (b:ℝ)*(640*q*radiusF b s)^2 = 409600*q^2*(b*radiusF b s^2) by ring,
      scale_identityF hb]
    linarith only [hw]
  have hh : 640*(q:ℝ)*radiusF b s ≤ 1 := le_of_sq_le_sq hl (by norm_num)
  have hv : (b:ℝ) ≤ 2*allowanceR b s*(40*q:ℝ) := by exact_mod_cast h₄
  apply le_of_mul_le_mul_right _ (show (0:ℝ)<80*q by positivity)
  linarith only [hv,mul_le_mul_of_nonneg_right hh (Nat.cast_nonneg (α:=ℝ) b)]

theorem grid_roomF {b s : ℕ} (he : b=2^s) (hs : 32*(2*exteriorConstantR+1) ≤ (s:ℝ)) :
    16*b^2*((range (2*b^2)).card:ℝ)*(2*exteriorConstantR+1) ≤ exp (b*radiusF b s^2) := by
  have hp : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 0 < b := by omega
  rw [scale_identityF hb,card_range]
  push_cast
  calc
    _ ≤ (b:ℝ)^5 := by
      have hu := hs.trans (Nat.cast_le.mpr hp.le)
      linarith only [mul_le_mul_of_nonneg_right hu (show (0:ℝ) ≤ (b:ℝ)^4 by positivity)]
    _ ≤ exp (8*s) := by
      have h : (2:ℝ) ≤ exp 1 := by linarith only [Real.add_one_le_exp (1:ℝ)]
      rw [he,Nat.cast_pow,Nat.cast_ofNat]
      apply (pow_le_pow_left₀ (by positivity) (pow_le_pow_left₀ (by norm_num) h s) 5).trans
      rw [← Real.exp_nat_mul,← Real.exp_nat_mul,exp_le_exp]
      push_cast
      linarith only [Nat.cast_nonneg (α:=ℝ) s]


theorem log_scaleF {b s : ℕ} (he : b=2^s) (hs : 2 ≤ s) :
    16*radiusF b s+64/b ≤ 128*Real.sqrt (log b/b) := by
  have hp : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : (1:ℝ) ≤ b := by exact_mod_cast (show 1 ≤ b by omega)
  have hbp : (0:ℝ) < b := by linarith
  have ht : (s:ℝ)/2 ≤ log b := by
    have h : exp (1/2) ≤ 2 := (exp_bound_div_one_sub_of_interval
      (by norm_num) (by norm_num)).trans (by norm_num)
    apply (le_log_iff_exp_le hbp).mpr
    rw [he,Nat.cast_pow,Nat.cast_ofNat,div_eq_mul_one_div,Real.exp_nat_mul]
    exact pow_le_pow_left₀ (exp_pos _).le h s
  have hl : 1 ≤ log b := by linarith only [ht,show (2:ℝ) ≤ s by exact_mod_cast hs]
  have heq := Real.sq_sqrt (show 0 ≤ log b/b from div_nonneg (by linarith) hbp.le)
  have ha : radiusF b s ≤ 4*Real.sqrt (log b/b) := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [mul_pow,heq,radiusF,Real.sq_sqrt (by positivity)]
    field_simp
    linarith
  have hc : 1/(b:ℝ) ≤ Real.sqrt (log b/b) := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [heq]
    field_simp
    nlinarith only [hl,hb]
  rw [show (64:ℝ)/b = 64*(1/b) by ring]
  linarith only [ha,hc]

theorem balanced_tailF :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b=2^s →
    ∀ (I : Finset ℕ) (f : ℕ → ℕ → ℝ) (r : ℝ),
    (∀ i ∈ I, ∀ d ∈ range b, |f i d| ≤ 1) → 0 < r →
    8*r*b ≤ allowanceR b s →
    16*b^2*I.card*(2*exteriorConstantR+1) ≤ exp (b*r^2) →
    (b:ℝ)^2 * (((Xset b).filter (fun n => ¬ balancedR b I f r n)).card:ℝ) ≤ (Xset b).card / (8:ℝ) := by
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

  have hp := grid_budgetR (N:=b^2*J.card) hk (by
    push_cast
    linarith only [hn,mul_le_mul_of_nonneg_right hj
      (show 0 ≤ (b:ℝ)^2*(2*exteriorConstantR+1) by positivity)])
  push_cast at hp
  have hu := (h s (by omega) ha b he).1
  let t := 2*(b:ℝ)*r^2
  let P := fun i n => ((rootLen b:ℝ)/b)*(∑ d ∈ range b, x i d) + t ≤
      ∑ d ∈ unused b (cubeExterior b n), x i d
  have h₀ := finite_union (Xset b) J P (fun i hi =>
    single_tail (by positivity : 0 ≤ 2*exteriorConstantR) (by omega : 0 < b)
      (by unfold rootLen; omega : rootLen b ≤ b) hu (x i) (hx i hi) hr' t)
  have he : (fun n => ¬ typical b J x t n) = (fun n => ∃ i ∈ J, P i n) := by
    funext n
    unfold typical P
    push Not
    rfl
  have hf : (Xset b).filter (fun n => ¬ typical b J x t n) = (Xset b).filter (fun n => ∃ i ∈ J, P i n) := by
    ext n
    simp only [mem_filter, congrFun he n]

  have ht : (b:ℝ)^2 * (((Xset b).filter (fun n => ¬ typical b J x t n)).card:ℝ) ≤
      (Xset b).card / (8:ℝ) := by
    rw [hf]
    apply (mul_le_mul_of_nonneg_left h₀ (sq_nonneg (b:ℝ))).trans
    unfold t
    linarith only [mul_le_mul_of_nonneg_left hp (Nat.cast_nonneg (α:=ℝ) (Xset b).card)]
  apply le_trans _ ht
  apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
  apply Nat.cast_le.mpr
  apply card_le_card
  intro n hn'
  obtain ⟨hm,hnn⟩ := mem_filter.mp hn'
  refine mem_filter.mpr ⟨hm,fun hh => hnn ?_⟩
  unfold t at hh
  obtain ⟨han,hd⟩ := mem_filter.mp hm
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

def quietF (b n : ℕ) : Prop :=
  ∀ x : ℝ, ‖spectrumF b (unused b (cubeExterior b n)) x‖ ≤
    128*Real.sqrt (log b/b)

set_option linter.constructorNameAsVariable false in
theorem fourier_tailF :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b=2^s →
      (b:ℝ)^2 * (((Xset b).filter (fun n => ¬ quietF b n)).card:ℝ) ≤
        (Xset b).card / (8:ℝ) := by
  obtain ⟨i,h⟩ := balanced_tailF
  obtain ⟨j,hj⟩ := exists_nat_gt (32*(2*exteriorConstantR+1))
  refine ⟨i+j+200000000,?_⟩
  intro s hs ha b he
  have hp : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hr : 0 < radiusF b s := by
    have : 0 < s := by omega
    have : 0 < b := by omega
    unfold radiusF
    positivity
  have hh := h s (by omega) ha b he _ (probeF b) _ (fun i _ d _ => probe_boundF b i d)
    hr (reserve_roomF he (by omega)) (grid_roomF he (hj.le.trans (Nat.cast_le.mpr (by omega))))
  apply le_trans _ hh
  apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
  apply Nat.cast_le.mpr
  apply card_le_card
  intro n hn
  obtain ⟨hm,hn'⟩ := mem_filter.mp hn
  exact mem_filter.mpr ⟨hm,fun hq => hn' (fun x =>
    (uniform_boundF (by omega) hq x).trans (log_scaleF he (by omega)))⟩

theorem joint_fourierF :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b=2^s →
    ∀ T : ℕ → Prop,
    (((Xset b).filter (fun n => ¬ T n)).card:ℝ) ≤ (Xset b).card / (16:ℝ) →
    exteriorMass b * (A b).card / 2 ≤ ((good b (fun n => quietF b n ∧ T n)).card:ℝ) := by
  obtain ⟨i,h⟩ := fourier_tailF
  obtain ⟨j,hj⟩ := full_comparisons (G:=603536) (by decide)
  refine ⟨i+j+18,?_⟩
  intro s hs ha b he T ht
  have hp : s < b := he.symm ▸ Nat.lt_two_pow_self
  apply typical_count _ (by omega) (hj s (by omega) ha b he)
  let U := (Xset b).filter (fun n => ¬ quietF b n)
  let V := (Xset b).filter (fun n => ¬ T n)
  have hu : (2:ℝ)*U.card ≤ (Xset b).card/8 := by
    apply le_trans _ (h s (by omega) ha b he)
    apply mul_le_mul_of_nonneg_right _ (Nat.cast_nonneg _)
    have hh : (2:ℝ) ≤ b := by exact_mod_cast (show 2 ≤ b by omega)
    nlinarith
  apply le_trans (b := ((U.card+V.card:ℕ):ℝ))
  · apply Nat.cast_le.mpr
    apply le_trans _ (card_union_le U V)
    apply card_le_card
    intro n hn
    simp only [mem_filter] at hn
    obtain ⟨hm,hq⟩ := hn
    by_cases hf : quietF b n
    · exact mem_union_right _ (mem_filter.mpr ⟨hm,fun hh => hq ⟨hf,hh⟩⟩)
    exact mem_union_left _ (mem_filter.mpr ⟨hm,hf⟩)
  rw [Nat.cast_add]
  change (V.card:ℝ) ≤ _ at ht
  linarith only [hu,ht]

def digitF (D : Finset ℕ) (p : ℝ) (d : ℕ) : ℝ :=
  ((if d ∈ D then 1 else 0)-p)/(1-p)

theorem digit_unitF {p : ℝ} (_hp : 0 ≤ p) (hh : p ≤ 1/2) (D : Finset ℕ) (d : ℕ) :
    |digitF D p d| ≤ 1 := by
  rw [digitF,abs_div,abs_of_pos (by linarith : 0 < 1-p),div_le_iff₀ (by linarith)]
  split <;> rw [abs_le] <;> constructor <;> linarith

def mixedF (S : Finset ℕ) (D : ℕ → Finset ℕ) (p : ℝ) (A T : Finset ℕ) :=
  ∑ n ∈ S, if T ⊆ D n then ∏ d ∈ A, digitF (D n) p d else 0

theorem split_mixedF (S : Finset ℕ) (D : ℕ → Finset ℕ) (p : ℝ)
    (A T : Finset ℕ) {d : ℕ} (hd : d ∉ A) :
    mixedF S D p (insert d A) T =
      (mixedF S D p A (insert d T) - p*mixedF S D p A T)/(1-p) := by
  unfold mixedF
  rw [mul_sum,← sum_sub_distrib,div_eq_mul_inv,sum_mul]
  apply sum_congr rfl
  intro n hn
  rw [prod_insert hd,digitF]
  by_cases ht : T ⊆ D n <;> by_cases hm : d ∈ D n <;> simp [ht,hm,insert_subset_iff] <;> ring

theorem mixed_boundF {S : Finset ℕ} {D : ℕ → Finset ℕ} {p E : ℝ}
    (hp : 0 ≤ p) (hh : p ≤ 1/2) (he : 0 ≤ E)
    (A T : Finset ℕ) (hd : Disjoint A T)
    (h : ∀ U ⊆ A ∪ T, |((S.filter fun n => U ⊆ D n).card:ℝ)-S.card*p^U.card| ≤ E) :
    |mixedF S D p A T - (if A = ∅ then S.card*p^T.card else 0)| ≤ 4^A.card * E := by
  induction A using Finset.induction_on generalizing T with
  | empty =>
    have hu := h T (by simp)
    simpa [mixedF,← sum_filter] using hu
  | @insert d A ha ih =>
    obtain ⟨ht,hd'⟩ := disjoint_insert_left.mp hd
    have hi := ih (insert d T) (disjoint_insert_right.mpr ⟨ha,hd'⟩)
      (fun U hu => h U (hu.trans (by simp [union_insert])))
    have hj := ih T hd' (fun U hu => h U (hu.trans (union_subset_union (subset_insert _ _) Subset.rfl)))
    let X : ℝ := if A = ∅ then S.card*p^T.card else 0
    have hx : (if A = ∅ then (S.card:ℝ)*p^(insert d T).card else 0) = p*X := by
      unfold X
      rw [card_insert_of_notMem ht,pow_succ]
      split <;> ring
    rw [hx] at hi
    change |mixedF S D p A T-X| ≤ _ at hj
    rw [split_mixedF _ _ _ _ _ ha,ite_eq_right (insert_nonempty _ _).ne_empty,sub_zero,
      abs_div,abs_of_pos (by linarith : 0 < 1-p),div_le_iff₀ (by linarith),
      card_insert_of_notMem ha,pow_succ]
    rw [show mixedF S D p A (insert d T) - p*mixedF S D p A T =
      (mixedF S D p A (insert d T)-p*X)-p*(mixedF S D p A T-X) by ring]
    apply (abs_sub _ _).trans
    rw [abs_mul,abs_of_nonneg hp]
    apply (add_le_add hi (mul_le_mul_of_nonneg_left hj hp)).trans
    linarith only [mul_le_mul_of_nonneg_right hh (show 0 ≤ (4:ℝ)^A.card*E by positivity),
      show 0 ≤ (4:ℝ)^A.card*E by positivity]

theorem distinct_verticesF {ι : Type*} {S : Finset ℕ} {D : ℕ → Finset ℕ}
    {p E : ℝ} (hp : 0 ≤ p) (hh : p ≤ 1/2) (he : 0 ≤ E)
    {V : Finset ι} (hv : V.Nonempty) {v : ι → ℕ} (hi : Set.InjOn v V)
    (h : ∀ U ⊆ V.image v, |((S.filter fun n => U ⊆ D n).card:ℝ)-S.card*p^U.card| ≤ E) :
    |∑ n ∈ S, ∏ i ∈ V, digitF (D n) p (v i)| ≤ 4^V.card*E := by
  have hm := mixed_boundF hp hh he (V.image v) ∅ (by simp) (by simpa using h)
  rw [ite_eq_right (hv.image v).ne_empty,sub_zero,card_image_of_injOn hi] at hm
  simpa only [mixedF,empty_subset,ite_true,prod_image hi] using hm

def vertexSumF {ι κ : Type*} (V : Finset ι) (W : Finset κ) (v : κ → ι → ℕ)
    (p : ℝ) (D : Finset ℕ) := ∑ w ∈ W, ∏ i ∈ V, digitF D p (v w i)

theorem cube_averageF {ι κ : Type*} {S : Finset ℕ} {D : ℕ → Finset ℕ}
    {p E : ℝ} (hp : 0 ≤ p) (hh : p ≤ 1/2) (he : 0 ≤ E)
    {V : Finset ι} (hv : V.Nonempty) (W : Finset κ) (v : κ → ι → ℕ)
    (h : ∀ w ∈ W, Set.InjOn (v w) V → ∀ U ⊆ V.image (v w),
      |((S.filter fun n => U ⊆ D n).card:ℝ)-S.card*p^U.card| ≤ E) :
    |∑ n ∈ S, vertexSumF V W v p (D n)| ≤
      W.card*(4^V.card*E) + (W.filter (fun w => ¬ Set.InjOn (v w) V)).card*(S.card:ℝ) := by
  unfold vertexSumF
  rw [sum_comm]
  apply (abs_sum_le_sum_abs _ _).trans
  calc
    _ ≤ ∑ w ∈ W, (4^V.card*E + if ¬ Set.InjOn (v w) V then (S.card:ℝ) else 0) := by
      apply sum_le_sum
      intro w hw
      by_cases hi : Set.InjOn (v w) V
      · simpa [hi] using distinct_verticesF hp hh he hv hi (h w hw hi)
      rw [ite_eq_left hi]
      apply le_add_of_nonneg_of_le (by positivity)
      apply (abs_sum_le_sum_abs _ _).trans
      calc
        _ ≤ ∑ _n ∈ S, (1:ℝ) := by
          apply sum_le_sum
          intro n hn
          rw [← Real.norm_eq_abs,norm_prod]
          exact prod_le_one₀ (fun _ _ => norm_nonneg _) (fun i _ => by
            rw [Real.norm_eq_abs];exact digit_unitF hp hh _ _)
        _ = _ := by simp
    _ = _ := by rw [sum_add_distrib,← sum_filter,sum_const,sum_const,nsmul_eq_mul,nsmul_eq_mul]

theorem spectrum_digitF {b : ℕ} (hb : 18 ≤ b) {D : Finset ℕ} (hd : D ⊆ range b) (x : ℝ) :
    spectrumF b D x = (∑ d ∈ range b, (digitF D ((rootLen b:ℝ)/b) d:ℂ)*turnZ (d*x)) / b := by
  have hp : (b:ℂ) ≠ 0 := by exact_mod_cast (show b ≠ 0 by omega)
  have hl : (b:ℂ) - rootLen b ≠ 0 :=
    sub_ne_zero.mpr (by exact_mod_cast (show b ≠ rootLen b by unfold rootLen;omega))
  have h (d : ℕ) : (digitF D ((rootLen b:ℝ)/b) d:ℂ)*turnZ (d*x) =
      ((if d ∈ D then turnZ (d*x) else 0) - (rootLen b:ℂ)/b*turnZ (d*x))*
        ((b:ℂ)/(b-rootLen b)) := by
    unfold digitF
    split <;> push_cast <;>
      rw [show (1:ℂ) - rootLen b / b = (b-rootLen b)/b by field_simp] <;>
      field_simp
    ring
  have he : (range b).filter (fun d => d ∈ D) = D := by
    ext d
    exact mem_filter.trans ⟨And.right,fun hm => ⟨hd hm,hm⟩⟩
  simp only [h,← sum_mul,sum_sub_distrib,← sum_filter,he,← mul_sum,spectrumF,rawF]
  push_cast
  field_simp
  simp only [mul_comm]

theorem cube_tailF {ι κ : Type*} {S : Finset ℕ} {D : ℕ → Finset ℕ}
    {p E : ℝ} (hp : 0 ≤ p) (hh : p ≤ 1/2) (he : 0 ≤ E)
    {V : Finset ι} (hv : V.Nonempty) (W : Finset κ) (v : κ → ι → ℕ)
    (h : ∀ w ∈ W, Set.InjOn (v w) V → ∀ U ⊆ V.image (v w),
      |((S.filter fun n => U ⊆ D n).card:ℝ)-S.card*p^U.card| ≤ E)
    (hn : ∀ n ∈ S, 0 ≤ vertexSumF V W v p (D n)) (t : ℝ) :
    ((S.filter fun n => t ≤ vertexSumF V W v p (D n)).card:ℝ)*t ≤
      W.card*(4^V.card*E) + (W.filter (fun w => ¬ Set.InjOn (v w) V)).card*(S.card:ℝ) := by
  apply le_trans _ (cube_averageF hp hh he hv W v h)
  apply le_trans _ (le_abs_self _)
  rw [← nsmul_eq_mul,← sum_const]
  apply le_trans _ (sum_le_sum_of_subset_of_nonneg (filter_subset (fun n => t ≤ vertexSumF V W v p (D n)) S) (fun n hn' _ => hn n hn'))
  exact sum_le_sum fun _ hm => (mem_filter.mp hm).2

theorem conj3_of_quiet_middleF (B : ℕ) (T : ℕ → ℕ → Prop)
    (rare : ∀ b ∈ powTwoFamily, B ≤ b →
      (((Xset b).filter fun n => ¬ T b n).card:ℝ) ≤ (Xset b).card / (16:ℝ))
    (mid : ∀ b ∈ powTwoFamily, B ≤ b →
      let S := good b (fun n => quietF b n ∧ T b n)
      middleMass b * S.card / 2 ≤ ∑ n ∈ S, ∏ i ∈ range (rootLen b), mask b n i) : conj3 := by
  obtain ⟨j,h⟩ := joint_fourierF
  apply conj3_of_estimates (fun b n => quietF b n ∧ T b n) (max B (2^j)) B _ mid
  intro b hf hb
  have hr := rare b hf (by omega)
  obtain ⟨s,_,ha,he⟩ := hf
  have hs : j ≤ s := by
    by_contra! hc
    have hp : (2:ℕ)^s < 2^j := Nat.pow_lt_pow_right (by decide) hc
    omega
  exact h s hs ha b he _ hr

section
variable {ι G : Type*} [DecidableEq ι] [Fintype ι] [AddCommGroup G] [Fintype G] [DecidableEq G]

def pointF (w : G × (ι → G)) (A : Finset ι) := w.1 + ∑ i ∈ A, w.2 i

theorem pair_collisionF {A B : Finset ι} (h : ¬ A ⊆ B) :
    (univ.filter (fun w : G × (ι → G) => pointF w A = pointF w B)).card *
       Fintype.card G ≤ Fintype.card (G × (ι → G)) := by
  obtain ⟨i,ha,hb⟩ := not_subset.mp h
  rw [← card_univ,← card_univ,← card_product]
  apply card_le_card_of_injOn (fun p => (p.1.1,Function.update p.1.2 i p.2))
    (fun _ _ => mem_univ _)
  rintro ⟨⟨x,u⟩,a⟩ hu ⟨⟨y,v⟩,c⟩ hv he
  have h₁ := (mem_filter.mp (mem_product.mp hu).1).2
  have h₂ := (mem_filter.mp (mem_product.mp hv).1).2
  simp only [pointF,add_right_inj] at h₁ h₂
  obtain ⟨rfl,he'⟩ := Prod.mk.inj he
  have hac := congrFun he' i
  simp only [Function.update_self] at hac
  have same (j) (hj : j ≠ i) : u j = v j := by
    simpa only [Function.update_of_ne hj] using congrFun he' j
  have h₃ : ∑ j ∈ B, u j = ∑ j ∈ B, v j :=
    sum_congr rfl (fun j hj => same j (by rintro rfl;contradiction))
  have h₄ : ∑ j ∈ A.erase i, u j = ∑ j ∈ A.erase i, v j :=
    sum_congr rfl (fun j hj => same j (mem_erase.mp hj).1)
  have huv : u = v := by
    funext j
    by_cases hj : j = i
    · subst j
      apply add_left_cancel (a:=∑ j ∈ A.erase i, u j)
      calc
        _ = ∑ j ∈ A, u j := sum_erase_add A u ha
        _ = ∑ j ∈ A, v j := h₁.trans (h₃.trans h₂.symm)
        _ = _ := by rw [h₄,sum_erase_add A v ha]
    exact same j hj
  rw [huv,hac]

theorem collisionsF (V : Finset (Finset ι)) (label : G → ℕ) (hl : Function.Injective label) :
    (univ.filter (fun w : G × (ι → G) => ¬ Set.InjOn (label ∘ pointF w) V)).card *
      Fintype.card G ≤ V.card^2 * Fintype.card (G × (ι → G)) := by
  let P := (V ×ˢ V).filter (fun z => ¬ z.1 ⊆ z.2)
  let C := fun z : Finset ι × Finset ι =>
    univ.filter (fun w : G × (ι → G) => pointF w z.1 = pointF w z.2)
  have hp : P.card ≤ V.card^2 := by
    rw [sq,← card_product]
    exact card_filter_le _ _
  have ht : (univ.filter (fun w : G × (ι → G) => ¬ Set.InjOn (label ∘ pointF w) V)) ⊆
      P.biUnion C := by
    intro w hw
    by_contra hn
    apply (mem_filter.mp hw).2
    intro A ha B hb he
    have eq : pointF w A = pointF w B := hl he
    apply Subset.antisymm
    · by_contra h
      exact hn (mem_biUnion.mpr ⟨(A,B),mem_filter.mpr ⟨mem_product.mpr ⟨ha,hb⟩,h⟩,
        mem_filter.mpr ⟨mem_univ _,eq⟩⟩)
    · by_contra h
      exact hn (mem_biUnion.mpr ⟨(B,A),mem_filter.mpr ⟨mem_product.mpr ⟨hb,ha⟩,h⟩,
        mem_filter.mpr ⟨mem_univ _,eq.symm⟩⟩)
  apply (Nat.mul_le_mul_right _ ((card_le_card ht).trans card_biUnion_le)).trans
  rw [sum_mul]
  apply le_trans _ (Nat.mul_le_mul_right _ hp)
  rw [← smul_eq_mul,← sum_const]
  exact sum_le_sum fun z hz => pair_collisionF (mem_filter.mp hz).2
end

section
variable {ι G : Type*} [DecidableEq ι] [Fintype ι] [AddCommGroup G] [Fintype G]

def facesF (i : ι) (G : Type*) [AddCommGroup G] :
    ((ι → G) × G × G) ≃ ((G × (ι → G)) × G) where
  toFun z := ((z.2.1,Function.update z.1 i (z.2.2-z.2.1)),z.1 i)
  invFun w := (Function.update w.1.2 i w.2,w.1.1,w.1.2 i+w.1.1)
  left_inv := by rintro ⟨u,x,y⟩;simp
  right_inv := by rintro ⟨⟨x,u⟩,y⟩;simp

def faceF (i : ι) (f : G → ℝ) (u : ι → G) (x : G) :=
  ∏ A : Finset ι with i ∉ A, f (pointF (x,u) A)

omit [Fintype G] in
theorem product_facesF (i : ι) (f : G → ℝ) (u : ι → G) (x y : G) :
    (∏ A : Finset ι, f (pointF ((facesF i G (u,x,y)).1) A)) =
      faceF i f u x * faceF i f u y := by
  let z := Function.update u i (y-x)
  have hz (A : Finset ι) (ha : i ∉ A) : ∑ j ∈ A, z j = ∑ j ∈ A, u j :=
    sum_congr rfl fun j hj => Function.update_of_ne (by rintro rfl;contradiction) _ _
  change (∏ A : Finset ι, f (pointF (x,z) A)) = _
  rw [← prod_filter_mul_prod_filter_not univ (fun A : Finset ι => i ∈ A),mul_comm]
  congr 1
  · apply prod_congr rfl
    intro A ha
    simp only [pointF,hz A (mem_filter.mp ha).2]
  symm
  apply prod_bij (fun A _ => insert i A)
  · intro A ha;simp
  · intro A ha B hb he
    simpa only [erase_insert (mem_filter.mp ha).2,erase_insert (mem_filter.mp hb).2]
      using congrArg (fun T : Finset ι => T.erase i) he
  · intro A ha
    exact ⟨A.erase i,by simp,insert_erase (mem_filter.mp ha).2⟩
  · intro A ha
    have hi := (mem_filter.mp ha).2
    simp only [pointF,sum_insert hi,hz A hi,show z i=y-x by simp [z],← add_assoc,add_sub_cancel]

theorem cube_positiveF (i : ι) (f : G → ℝ) :
    0 ≤ ∑ w : G × (ι → G), ∏ A : Finset ι, f (pointF w A) := by
  let H := fun w : (G × (ι → G)) × G => ∏ A : Finset ι, f (pointF w.1 A)
  have he : (∑ z, H (facesF i G z)) = ∑ u : ι → G, (∑ x, faceF i f u x)^2 := by
    rw [Fintype.sum_prod_type]
    apply sum_congr rfl
    intro u _
    rw [Fintype.sum_prod_type,sq,sum_mul_sum]
    exact sum_congr rfl fun x _ => sum_congr rfl fun y _ => product_facesF i f u x y
  rw [Equiv.sum_comp,Fintype.sum_prod_type] at he
  simp only [H,sum_const,card_univ,nsmul_eq_mul,← mul_sum] at he
  apply nonneg_of_mul_nonneg_right _ (show (0:ℝ) < Fintype.card G by positivity)
  rw [he]
  exact sum_nonneg fun _ _ => sq_nonneg _
end

def energyF (ι : Type*) [Fintype ι] [DecidableEq ι]
    {G : Type*} [AddCommGroup G] [Fintype G] (label : G → ℕ)
    (p : ℝ) (D : Finset ℕ) : ℝ :=
  vertexSumF (univ : Finset (Finset ι)) (univ : Finset (G × (ι → G)))
    (fun w => label ∘ pointF w) p D / Fintype.card (G × (ι → G))

theorem uniformity_tailF {ι G : Type*} [DecidableEq ι] [Fintype ι]
    [AddCommGroup G] [Fintype G] [DecidableEq G] (i : ι)
    (label : G → ℕ) (hl : Function.Injective label)
    {b : ℕ} (hb : 18 ≤ b) (hg : Fintype.card G = b)
    (hr : ∀ g, label g < b) {E : ℝ} (he : 0 ≤ E)
    (inc : ∀ U ⊆ range b, U.card ≤ 2^Fintype.card ι →
      |((avoiding b (Xset b) (cubeExterior b) U).card:ℝ) -
        (Xset b).card*((rootLen b:ℝ)/b)^U.card| ≤ E*(Xset b).card)
    (t : ℝ) :
    (((Xset b).filter fun n => t ≤ energyF ι label ((rootLen b:ℝ)/b)
      (unused b (cubeExterior b n))).card:ℝ)*t ≤
        (Xset b).card*(4^(2^Fintype.card ι)*E + ((2:ℝ)^Fintype.card ι)^2/b) := by
  let V := (univ : Finset (Finset ι))
  let W := (univ : Finset (G × (ι → G)))
  let v := fun w : G × (ι → G) => label ∘ pointF w
  let D := fun n => unused b (cubeExterior b n)
  let p := (rootLen b:ℝ)/b
  let C := W.filter fun w => ¬ Set.InjOn (v w) V
  have hv : V.card = 2^Fintype.card ι := by simp [V,Fintype.card_finset]
  have hw : (0:ℝ) < W.card := by simp only [W,card_univ];positivity
  have hp : 0 ≤ p := by unfold p;positivity
  have hbp : (0:ℝ) < b := by positivity
  have hh : p ≤ 1/2 := by
    unfold p
    rw [div_le_div_iff₀ hbp (by norm_num),one_mul]
    exact_mod_cast (show rootLen b*2 ≤ b by unfold rootLen;omega)
  have hu (w) (_ : w ∈ W) (_ : Set.InjOn (v w) V) (U : Finset ℕ) (h : U ⊆ V.image (v w)) :
      |(((Xset b).filter fun n => U ⊆ D n).card:ℝ)-(Xset b).card*p^U.card| ≤ E*(Xset b).card := by
    apply inc
    · intro d hd
      obtain ⟨A,_,rfl⟩ := mem_image.mp (h hd)
      exact mem_range.mpr (hr _)
    exact (card_le_card h).trans (card_image_le.trans_eq hv)
  have hn (n) (_ : n ∈ Xset b) : 0 ≤ vertexSumF V W v p (D n) :=
    cube_positiveF i (fun g => digitF (D n) p (label g))
  have ht := cube_tailF hp hh (mul_nonneg he (Nat.cast_nonneg _))
    (show V.Nonempty from univ_nonempty) W v hu hn (t*W.card)
  have hc : (C.card:ℝ)*b ≤ ((2:ℝ)^Fintype.card ι)^2 * W.card := by
    have ha := collisionsF V label hl
    rw [hg,hv] at ha
    simp only [W,card_univ]
    exact_mod_cast ha
  have hz : (C.card:ℝ) ≤ ((2:ℝ)^Fintype.card ι)^2/b * W.card := by
    rw [div_mul_eq_mul_div,le_div_iff₀ hbp]
    exact hc
  have eq (n) : t ≤ energyF ι label p (D n) ↔ t*W.card ≤ vertexSumF V W v p (D n) := by
    change t ≤ vertexSumF V W v p (D n) / (Fintype.card (G × (ι → G)):ℝ) ↔ _
    simp only [W,card_univ,le_div_iff₀ (show (0:ℝ) < Fintype.card (G × (ι → G)) by positivity)]
  apply le_of_mul_le_mul_right _ hw
  rw [mul_assoc]
  have heq : ((Xset b).filter fun n => t ≤ energyF ι label p (D n)) =
      ((Xset b).filter fun n => t*W.card ≤ vertexSumF V W v p (D n)) := filter_congr fun n _ => eq n
  rw [heq]
  apply ht.trans
  rw [hv]
  change _ + (C.card:ℝ)*(Xset b).card ≤ _
  linarith only [mul_le_mul_of_nonneg_right hz (Nat.cast_nonneg (α:=ℝ) (Xset b).card)]

theorem fourier_gowersF :
    ∃ s₀ : ℕ, ∀ s ≥ s₀, ¬ 4 ∣ s → ∀ b : ℕ, b=2^s →
    ∀ (G : Type) [AddCommGroup G] [Fintype G] [DecidableEq G] (label : G → ℕ),
    Function.Injective label → Fintype.card G = b → (∀ g, label g < b) →
    ∀ (k : ℕ) (E t : ℝ), 0 ≤ E → 0 < t →
    (∀ U ⊆ range b, U.card ≤ 2^k →
      |((avoiding b (Xset b) (cubeExterior b) U).card:ℝ) -
        (Xset b).card*((rootLen b:ℝ)/b)^U.card| ≤ E*(Xset b).card) →
    16*(k+1:ℝ)*(4^(2^k)*E + ((2:ℝ)^k)^2/b) ≤ t →
    exteriorMass b * (A b).card / 2 ≤
      ((good b (fun n => quietF b n ∧ ∀ j ∈ Icc 2 k,
        energyF (Fin j) label ((rootLen b:ℝ)/b) (unused b (cubeExterior b n)) < t)).card:ℝ) := by
  obtain ⟨i,h⟩ := joint_fourierF
  refine ⟨i+18,?_⟩
  intro s hs ha b he G _ _ _ label hl hg hr k E t hE ht inc budget
  have hz : s < b := he.symm ▸ Nat.lt_two_pow_self
  have hb : 18 ≤ b := by omega
  apply h s (by omega) ha b he
  let P := fun j n => t ≤ energyF (Fin j) label ((rootLen b:ℝ)/b) (unused b (cubeExterior b n))
  let M := 4^(2^k)*E + ((2:ℝ)^k)^2/b
  have hm : 0 ≤ M := by unfold M;positivity
  have hu (j) (hj : j ∈ Icc 2 k) : (((Xset b).filter (P j)).card:ℝ) ≤ (Xset b).card*M/t := by
    obtain ⟨h₁,h₂⟩ := mem_Icc.mp hj
    have h₃ : 2^Fintype.card (Fin j) ≤ (2:ℕ)^k := by
      rw [Fintype.card_fin]
      exact Nat.pow_le_pow_right (by decide) h₂
    rw [le_div_iff₀ ht]
    apply (uniformity_tailF (⟨0,by omega⟩ : Fin j) label hl hb hg hr hE
      (fun U hU hsize => inc U hU (hsize.trans h₃)) t).trans
    apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
    apply add_le_add
    · exact mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num) h₃) hE
    · exact div_le_div_of_nonneg_right
        (pow_le_pow_left₀ (by positivity) (by exact_mod_cast h₃) _) (by positivity)
  have hh := finite_union (Xset b) (Icc 2 k) P hu
  have hh' : ((Icc 2 k).card:ℝ) ≤ (k:ℝ)+1 := by
    exact_mod_cast (show (Icc 2 k).card ≤ k+1 by
      apply le_trans _ (card_range (k+1)).le
      exact card_le_card (fun j hj => mem_range.mpr (Nat.lt_succ_of_le (mem_Icc.mp hj).2)))
  apply le_trans _ (hh.trans (le_trans (mul_le_mul_of_nonneg_right hh'
    (by positivity : 0 ≤ (Xset b).card*M/t)) (show ((k:ℝ)+1)*((Xset b).card*M/t) ≤ (Xset b).card/16 by
      rw [← mul_div_assoc,div_le_iff₀ ht]
      unfold M
      linarith only [mul_le_mul_of_nonneg_left budget (Nat.cast_nonneg (α:=ℝ) (Xset b).card)])))
  apply Nat.cast_le.mpr
  apply card_le_card
  intro n hn
  simp only [mem_filter] at hn ⊢
  obtain ⟨hm',hf⟩ := hn
  push Not at hf
  exact ⟨hm',hf⟩

end Cost
end
end AuxNiceness.C3



























