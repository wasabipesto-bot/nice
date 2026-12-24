import AuxFourCorners

/- GridY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}

theorem periodic_blur (M H : ℕ) (f : ℕ → ℂ) (x : ℝ) (z : ℤ) :
    blurX M H f (x+z) = blurX M H f x := by
  have a (i j : ℕ) : turnZ (j*(i/(M:ℝ)-(x+z))) = turnZ (j*(i/(M:ℝ)-x)) := by
    rw [show j*(i/(M:ℝ)-(x+z)) = j*(i/(M:ℝ)-x) + ((-((j:ℤ)*z):ℤ):ℝ) by push_cast;ring,
      turn_add,turn_int,mul_one]
  simp only [blurX,weight,ray,a]

theorem exact_filter (hd : 0 < D) (H : ℕ) (f : ℕ → ℂ) (n : ℕ) :
    blurX D H f (n/(D:ℝ)) = filtered D H f n := by
  have e : (n:ℝ)/D = (↑(n%D:ℕ):ℝ)/D + ((↑(n/D:ℕ):ℤ):ℝ) := by
    rw [Int.cast_natCast]
    field_simp
    have t : (n:ℝ) = (↑(n%D:ℕ):ℝ)+D*(↑(n/D:ℕ):ℝ) := by exact_mod_cast (Nat.mod_add_div n D).symm
    linarith
  rw [e,periodic_blur,shifted_blur hd (Nat.mod_lt _ hd)]
  simp only [filtered,Nat.mod_add_mod]

def tableY (D K M : ℕ) (f : Test) : Test :=
  fun i j k => f (i/D%K) (j/D%M) (k/D%M)

theorem grid_error {M : ℕ} (hd : 0 < D) (hu : 0 < U) (hv : 0 < V)
    (hs : U ≤ D*K) (hm : V ≤ D*M) (hf : ∀ i j k, ‖F i j k‖ ≤ 1) (x y z R : ℕ) :
    ‖tableY D K M F x y z-smooth3 (D*K) (D*M) U V (tableY D K M F) x y z‖ ≤
      blur D M V R z + blur D M V R y + blur D K U R x := by
  let g := fun i j => filtered (D*M) V (liftStep D M (F i j)) z
  have hg (i j) : ‖g i j‖ ≤ 1 := filter_cap hm hv (fun _ => hf _ _ _) _
  let h := fun i => filtered (D*M) V (liftStep D M (g i)) y
  have hh (i) : ‖h i‖ ≤ 1 := filter_cap hm hv (fun _ => hg _ _) _
  apply (norm_sub_le_norm_sub_add_norm_sub _ (h (x/D%K)) _).trans
  apply add_le_add _ (blur_step hd hs hu hh x R)
  apply (norm_sub_le_norm_sub_add_norm_sub _ (g (x/D%K) (y/D%M)) _).trans
  exact add_le_add (blur_step hd hm hv (hf (x/D%K) (y/D%M)) z R)
    (blur_step hd hm hv (hg (x/D%K)) y R)

def coordsY (N B T : ℕ) (n : ℝ) : SpaceX :=
  (n^2/(N*T),n^3/(N*B),n^3/(N^2*T))

def spatialY (N B T U V : ℕ) (f : Test) :=
  smoothX (N^2*T^2) (N^2*(B*T)) U V (tableY (N^2) (T^2) (B*T) f)

def testY (P N B T : ℕ) (f : Test) (n : ℕ) :=
  f (sq P T n) (low P B T n) (top N B T n)

def lossY (N B T U V R n : ℕ) :=
  blur (N^2) (B*T) V R (B*n^3) + blur (N^2) (B*T) V R (N*T*n^3) +
  blur (N^2) (T^2) U R (N*T*n^2)

theorem readY (hn : N=P*T) (hp : 0 < P) (ht : 0 < T) (hb : 0 < B)
    (hu : 0 < U) (hv : 0 < V) (hs : U ≤ N^2*T^2) (hm : V ≤ N^2*(B*T))
    (hf : ∀ i j k, ‖F i j k‖ ≤ 1) (n R : ℕ) :
    ‖testY P N B T F n - spatialY N B T U V F (coordsY N B T n)‖ ≤ lossY N B T U V R n := by
  have np : 0 < N := hn.symm ▸ Nat.mul_pos hp ht
  have e (m) : N*T*m/N^2=m/P := by
    rw [show N^2=N*T*P by rw [hn];ring,Nat.mul_div_mul_left _ _ (by positivity)]
  have a : (n:ℝ)^2/(N*T) = (↑(N*T*n^2:ℕ):ℝ)/↑(N^2*T^2:ℕ) := by push_cast;field_simp
  have b : (n:ℝ)^3/(N*B) = (↑(N*T*n^3:ℕ):ℝ)/↑(N^2*(B*T):ℕ) := by push_cast;field_simp
  have c : (n:ℝ)^3/(N^2*T) = (↑(B*n^3:ℕ):ℝ)/↑(N^2*(B*T):ℕ) := by push_cast;field_simp
  have h := grid_error (by positivity : 0 < N^2) hu hv hs hm hf (N*T*n^2) (N*T*n^3) (B*n^3) R
  simp only [spatialY,coordsY,smoothX,a,b,c,exact_filter (hu.trans_le hs),exact_filter (hv.trans_le hm)]
  simpa only [tableY,e,smooth3,testY,sq,low,top,lossY] using h

end Mid
end Cost
end
end AuxNiceness.C3

/- RimY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}

theorem highY (s : SizeW P T L J) (hb : 0 < B) (hw : 24*(B:ℝ)*L^11 ≤ P*T) :
    WeylTest (meshC P T) J (2*(P*T)) L (fun n => B*n^3) := by
  intro v hv hu
  have hp := s.aux.1
  have ht := s.block
  have hv' : 1 ≤ (v:ℝ) := by exact_mod_cast hv
  have hb' : 1 ≤ (B:ℝ) := by exact_mod_cast hb
  have hu' : (v:ℝ) ≤ L := by exact_mod_cast hu
  have a (n : ℕ) : χ (meshC P T) v (B*n^3) =
      turnZ (v*(B:ℝ)/(P*T:ℝ)^2*n^3) := by
    rw [χ,root_turn,meshC];push_cast;congr 1;ring
  have h := high_cubic ((by decide : 12 ≤ 32).trans s.large) s.roomN s.length
    (a:=v*(B:ℝ)/(P*T:ℝ)^2)
    (by push_cast;field_simp;nlinarith)
    (by push_cast;field_simp;linarith only [hw,mul_le_mul_of_nonneg_right hu' (by positivity : 0 ≤ (B:ℝ)*L^10)]) 0 0 0
  simpa only [a,zero_mul,add_zero] using h

theorem blurY (s : SizeW P T L J) (hk : 0 < K)
    (hlow : K*L^2 ≤ H) (hhigh : H ≤ meshC P T*K)
    {x : ℕ → ℕ} (hx : WeylTest (meshC P T) J (2*(P*T)) L x) :
    ∑ n ∈ range J, blur (meshC P T) K H (radiusW (meshC P T) L) (x n) ≤
      38000*(P:ℝ)*T/L := by
  have hl := s.aux.2.1
  obtain ⟨hr,ht,hw,hd⟩ := radius_bounds s.large s.mesh
  have hp : 0 < meshC P T := (by positivity : 0 < L^2).trans_le s.mesh
  have hh : 0 < H := lt_of_lt_of_le (by positivity) hlow
  apply (blur_sum hp hk hhigh hh s.length hl ht hw hr hx).trans
  have hj : (J:ℝ) ≤ 2*(P*T:ℝ) := by exact_mod_cast s.length
  have e : 48*↑(meshC P T*K:ℕ)/(radiusW (meshC P T) L*(H:ℝ)) ≤ 3072/(L:ℝ) := by
    apply le_trans _ (tail_rate hl hr hk hd)
    apply div_le_div_of_nonneg_left (by positivity) (by positivity)
    exact mul_le_mul_of_nonneg_left (by exact_mod_cast hlow) (by positivity)
  apply (add_le_add le_rfl (mul_le_mul (mul_le_mul_of_nonneg_left hj
    (by norm_num : (0:ℝ) ≤ 6)) e (by positivity) (by positivity))).trans
  push_cast
  simp only [div_eq_mul_inv]
  linarith only [show 0 ≤ (P:ℝ)*T*(L:ℝ)⁻¹ by positivity]

end Mid
end Cost
end
end AuxNiceness.C3

/- ScaleY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}
variable {R W : ℕ}

def levelY (E : ℝ) := ⌊E^4⌋₊
theorem level_bounds (he : 32 ≤ E) : 32 ≤ levelY E ∧ (levelY E:ℝ) ≤ E^4 ∧ E^4 ≤ 2*levelY E := by
  have hp : 1 ≤ E := by linarith
  have a : (32:ℝ) ≤ E^4 := he.trans (le_self_pow₀ hp (by decide))
  have h : 32 ≤ levelY E := Nat.le_floor (by simpa using a)
  have hh : (32:ℝ) ≤ levelY E := by exact_mod_cast h
  refine ⟨h,Nat.floor_le (by positivity),?_⟩
  unfold levelY at *
  linarith [Nat.lt_floor_add_one (E^4)]

theorem sizeY (sc : Scale N B T R W E) (hn : N=P*T) (he : 32 ≤ E) (hj : J ≤ 2*N) :
    SizeW P T (levelY E) J ∧ 24*(B:ℝ)*(levelY E)^11 ≤ P*T := by
  obtain ⟨hl,ha,_⟩ := level_bounds he
  have e : 1 ≤ E := by linarith
  have hp : 0 < E := by linarith
  have t := sc.tp
  have w : (levelY E:ℝ)^16 ≤ W := by
    apply (pow_le_pow_left₀ (by positivity) ha 16).trans
    rw [← pow_mul]
    exact (pow_le_pow_right₀ e (by decide : 4*16 ≤ 100000)).trans sc.slack
  have h₁ : levelY E^16 ≤ W := by exact_mod_cast w
  have h₂ : W*W ≤ N := by simpa [pow_two] using sc.fit (i:=0) (j:=2) (by decide) (by decide)
  have h₃ : levelY E^16*T ≤ P*T := (Nat.mul_le_mul h₁ sc.t).trans (hn ▸ h₂)
  refine ⟨⟨hl,t,Nat.le_of_mul_le_mul_right h₃ t,by rwa [← hn]⟩,?_⟩
  have h₄ : 24*B*levelY E^11 ≤ P*T := by
    rw [← hn]
    apply le_trans _ (sc.fit (i:=2) (j:=2) (by decide) (by decide))
    calc
      _ ≤ W*R^2*W := Nat.mul_le_mul (Nat.mul_le_mul sc.wp sc.b)
        ((Nat.pow_le_pow_right (by omega : 0 < levelY E) (by decide : 11 ≤ 16)).trans h₁)
      _ = _ := by ring
  exact_mod_cast h₄

theorem degreesY (he : 32 ≤ E) :
    T^2*levelY E^2 ≤ degS T E ∧ B*T*levelY E^2 ≤ degC B T E := by
  have h := pow_le_pow_left₀ (by positivity) (level_bounds he).2.1 2
  rw [← pow_mul] at h
  constructor
  · apply Nat.le_floor
    push_cast
    exact mul_le_mul_of_nonneg_left h (by positivity)
  apply Nat.le_floor
  push_cast
  exact mul_le_mul_of_nonneg_left h (by positivity)

theorem meshY (_np : 0 < N) (ht : 0 < T) (hb : 0 < B) :
    N ≤ N^2*T^2 ∧ N ≤ N^2*(B*T) := by
  have h := Nat.le_self_pow (by decide : 2 ≠ 0) N
  exact ⟨h.trans (Nat.le_mul_of_pos_right _ (by positivity)),h.trans (Nat.le_mul_of_pos_right _ (by positivity))⟩

theorem lengthsY (sc : Scale N B T R W E) (ht : T^2 ≤ B) :
    0 < degS T E ∧ 0 < degC B T E ∧ degS T E ≤ N^2*T^2 ∧ degC B T E ≤ N^2*(B*T) := by
  have m := meshY sc.np sc.tp sc.bp
  have h := ScaleX_ready sc ht m.1 m.2 (u:=0) (v:=0) (F:=fun _ _ _ => 0)
    (by simp) (by simp) (by simp)
  exact ⟨h.up,h.vp,h.sizeS,h.sizeM⟩

end Mid
end Cost
end
end AuxNiceness.C3

/- LossY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}
variable {R W : ℕ}

def modelY (N B T : ℕ) (E : ℝ) := spatialY N B T (degS T E) (degC B T E)
def smoothedY (N B T : ℕ) (E : ℝ) (F : Test) (n : ℕ) :=
  modelY N B T E F (coordsY N B T n)
def edgeCostY (N : ℕ) (E : ℝ) := 228000*N/E^4

theorem loss_sumY (sc : Scale N B T R W E) (hn : N=P*T) (ht : T^2 ≤ B)
    (he : 32 ≤ E) (hj : J ≤ 2*N) :
    ∑ n ∈ range J, lossY N B T (degS T E) (degC B T E) (radiusW (N^2) (levelY E)) n ≤
      edgeCostY N E := by
  obtain ⟨s,hb⟩ := sizeY sc hn he hj
  obtain ⟨_,_,hs,hm⟩ := lengthsY sc ht
  have a := degreesY (T:=T) (B:=B) he
  have m : meshC P T=N^2 := by rw [meshC,hn]
  rw [← m] at hs hm
  have x := blurY s (Nat.mul_pos sc.bp sc.tp) a.2 hm (highY s sc.bp hb)
  have y := blurY s (Nat.mul_pos sc.bp sc.tp) a.2 hm (low_test s)
  have z := blurY s (pow_pos sc.tp 2) a.1 hs (square_test s)
  have w : strideC P T=N*T := by rw [strideC,hn];ring
  simp only [m,w] at x y z
  simp only [lossY,sum_add_distrib]
  apply (add_le_add (add_le_add x y) z).trans
  have h := (level_bounds he).2.2
  have e : 0 < E := by linarith
  have l := s.aux.2.1
  rw [edgeCostY,hn,Nat.cast_mul,← add_div,← add_div,div_le_div_iff₀ (by positivity) (by positivity)]
  linarith only [mul_le_mul_of_nonneg_left h (by positivity : 0 ≤ (P:ℝ)*T)]

theorem smooth_boundY (sc : Scale N B T R W E) (hn : N=P*T) (ht : T^2 ≤ B)
    (he : 32 ≤ E) (hj : J ≤ 2*N) (hf : ∀ i j k, ‖F i j k‖ ≤ 1) :
    ∑ n ∈ range J, ‖testY P N B T F n-smoothedY N B T E F n‖ ≤ edgeCostY N E := by
  obtain ⟨hu,hv,hs,hm⟩ := lengthsY sc ht
  have hp := (sizeY sc hn he hj).1.aux.1
  exact (sum_le_sum (fun n _ => readY hn hp sc.tp sc.bp hu hv hs hm hf n _)).trans
    (loss_sumY sc hn ht he hj)

theorem capY (sc : Scale N B T R W E) (ht : T^2 ≤ B) {C : ℝ}
    (hf : ∀ i j k, ‖F i j k‖ ≤ C) (z : SpaceX) : ‖modelY N B T E F z‖ ≤ C := by
  obtain ⟨hu,hv,hs,hm⟩ := lengthsY sc ht
  exact smoothX_cap hu hv hs hm (fun _ _ _ _ _ _ => hf _ _ _) z

theorem weightedY (sc : Scale N B T R W E) (hn : N=P*T) (ht : T^2 ≤ B)
    (he : 32 ≤ E) (hf : ∀ i j k, ‖F i j k‖ ≤ 1) (g : ℕ → ℂ) (hg : ∀ n, ‖g n‖ ≤ 1) :
    ‖(∑ n ∈ range N, g n*testY P N B T F n) -
      ∑ n ∈ range N, g n*smoothedY N B T E F n‖ ≤ edgeCostY N E := by
  rw [← sum_sub_distrib]
  apply (norm_sum_le _ _).trans
  apply le_trans _ (smooth_boundY sc hn ht he (by omega : N ≤ 2*N) hf)
  apply sum_le_sum
  intro n _
  rw [← mul_sub,norm_mul]
  exact mul_le_of_le_one_left (norm_nonneg _) (hg n)

end Mid
end Cost
end
end AuxNiceness.C3

/- FreezeY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}
variable {R W : ℕ}

def correctedY (B T A : ℕ) (κ : ℤ) (F : Test) : Test :=
  fun i j k => F i j k * turnZ (correction B T A κ j)

theorem corrected_capY (A : ℕ) (κ : ℤ) (hf : ∀ i j k, ‖F i j k‖ ≤ 1) (i j k : ℕ) :
    ‖correctedY B T A κ F i j k‖ ≤ 1 := by
  rw [correctedY,norm_mul,turn_norm,mul_one]
  exact hf _ _ _

def rowsY (P : ℕ) (f : ℕ → ℂ) := fun w z => f (w+P*z)

theorem freezeY (hn : N=P*T) (hy : 0 < Y) (a Z f : ℕ → ℂ)
    (ha : ∀ i, ‖a i‖ ≤ 1) (hz : ∀ i, ‖Z i‖ ≤ 1) (hf : ∀ i, ‖f i‖ ≤ 1) :
    ‖∑ n ∈ range N, a (n%P)*Z n*f n‖ ≤
      cost P T Y (rowsY P Z)+‖slide P T Y a (rowsY P Z) (rowsY P f)‖/Y := by
  have h := translate P T Y a (rowsY P Z) (rowsY P f) ha (fun _ _ => hz _)
    (fun _ _ => (hf _).trans (by norm_num))
  rw [hn,complex_blocks T P,show (∑ j ∈ range T, ∑ i ∈ range P,
      a ((P*j+i)%P)*Z (P*j+i)*f (P*j+i)) = original P T a (rowsY P Z) (rowsY P f) by
    apply sum_congr rfl; intro j _
    apply sum_congr rfl; intro i hi
    simp [rowsY,Nat.add_mod,Nat.mod_eq_of_lt (mem_range.mp hi),add_comm,mul_assoc]]
  have b := (norm_le_norm_sub_add _ _).trans (add_le_add_left h (‖slide P T Y a (rowsY P Z) (rowsY P f)‖))
  rw [norm_mul,Complex.norm_natCast] at b
  have p : (0:ℝ) < Y := by positivity
  rw [← sub_le_iff_le_add',le_div_iff₀ p]
  linarith

theorem twist_freezeY (sc : Scale N B T R W E) (hn : N=P*T) (ht : T^2 ≤ B)
    (he : 32 ≤ E) (hf : ∀ i j k, ‖F i j k‖ ≤ 1)
    {A : ℕ} (ha : 0 < A) {κ : ℤ} (hk : 2*|(κ:ℝ)| ≤ A) (hy : 0 < Y)
    (a Z : ℕ → ℂ) (hu : ∀ i, ‖a i‖ ≤ 1) (hz : ∀ i, ‖Z i‖ ≤ 1) :
    ‖∑ n ∈ range N, a (n%P)*Z n*(testY P N B T F n*discrete N B A κ n)‖ ≤
      N*(8/((B:ℝ)*T)) + (edgeCostY N E + (cost P T Y (rowsY P Z)+
        ‖slide P T Y a (rowsY P Z) (rowsY P (modulated N B A κ
          (smoothedY N B T E (correctedY B T A κ F))))‖/Y)) := by
  let g := fun n => a (n%P)*Z n*turnZ (raw N B A κ n)
  have h n : ‖a (n%P)*Z n‖ ≤ 1 := by
    rw [norm_mul]; exact  (mul_le_of_le_one_left (norm_nonneg _) (hu _)).trans (hz _)
  have c := corrected_capY (B:=B) (T:=T) A κ hf
  have z := weightedY sc hn ht he c g (fun n => by unfold g; rw [norm_mul,turn_norm,mul_one];exact h n)
  refine (norm_le_norm_sub_add _ _).trans (add_le_add ?_ ((norm_le_norm_sub_add _ _).trans (add_le_add z ?_)))
  · rw [← sum_sub_distrib]
    apply (norm_sum_le _ _).trans
    apply le_trans _ (show ∑ _ ∈ range N, 8/((B:ℝ)*T) ≤ N*(8/((B:ℝ)*T)) by simp)
    apply sum_le_sum
    intro n _
    have t := twist_error (sizeY sc hn he (J:=0) (by omega)).1.aux.1 sc.tp sc.bp ha hn hk n
    simp only [g,testY,correctedY]
    rw [show ∀ x y z w : ℂ, x*(y*z)-x*turnZ (raw N B A κ n)*(y*w) =
      x*y*(z-turnZ (raw N B A κ n)*w) by intros;ring,norm_mul,norm_mul]
    exact (mul_le_of_le_one_left (norm_nonneg _) ((mul_le_of_le_one_left (norm_nonneg _) (h n)).trans (hf _ _ _))).trans t
  · have b := freezeY hn hy a Z (modulated N B A κ (smoothedY N B T E (correctedY B T A κ F))) hu hz (fun n => by
      rw [modulated,norm_mul,turn_norm,mul_one]; exact capY sc ht c _)
    convert b using 2
    apply sum_congr rfl; intro n _; unfold g modulated;ring
end Mid
end Cost
end
end AuxNiceness.C3

/- MoveY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}
variable {R W : ℕ}

def shiftY (x : SpaceX) (i j k : ℤ) : SpaceX := (x.1+i,x.2.1+j,x.2.2+k)
def chartY (N B T : ℕ) (n : ℝ) : SpaceX := (n^2/(N*B),n^3/(N*B),n^3/(N^2*T))

theorem shear_shiftY (b v u : ℤ) (d x : SpaceX) (i j k : ℤ) :
    shearX b v u d (shiftY x i j k) =
      shiftY (shearX b v u d x) (b*i) (j+v*i) (k+u*i) := by
  simp only [shiftY,shearX,Prod.mk.injEq];push_cast;constructor
  · ring
  constructor <;> ring

theorem periodY (x : SpaceX) (i j k : ℤ) :
    modelY N B T E F (shiftY x i j k) = modelY N B T E F x := by
  simp only [modelY,spatialY,smoothX,shiftY,periodic_blur]

theorem pair_periodY (v : ℤ) (a : ℝ) (x : SpaceX) (i j k : ℤ) :
    pairX B T v a (modelY N B T E F) (shiftY x i j k) =
      pairX B T v a (modelY N B T E F) x := by
  simp only [pairX,shear_shiftY,periodY]

theorem climbY (hp : 0 < P) (ht : 0 < T) (hb : 0 < B) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P) (n u : ℕ) :
    ((n+P*u:ℕ):ℝ)/N=n/(N:ℝ)+u/T ∧
    ∃ i j k : ℤ, chartY N B T (n+P*u:ℕ) =
      shiftY (shearX 1 0 (3*(u:ℤ)*((B/T^2:ℕ):ℤ)) (verticalX B T u (n%(B*T)))
        (chartY N B T n)) i j k := by
  obtain ⟨e,⟨i,hi⟩,⟨j,hj⟩,⟨k,hk⟩⟩ := vertical hp ht hn htb hpb n u
  simp only [Int.cast_natCast] at hi hj hk
  have hd : ((B/T^2:ℕ):ℝ) = B/(T:ℝ)^2 :=
    (eq_div_iff (by positivity)).mpr (by exact_mod_cast Nat.div_mul_cancel htb)
  refine ⟨by push_cast;exact e,i,j,k,?_⟩
  simp only [chartY,shiftY,shearX,verticalX,Prod.mk.injEq,Nat.cast_add,Nat.cast_mul,
    Int.cast_one,Int.cast_zero,Int.cast_mul,Int.cast_natCast,Int.cast_ofNat,hd]
  have m : 0 < N := by rw [hn];positivity
  constructor
  · rw [← div_div,hi]
    field_simp
  constructor
  · rw [← div_div,hj]
    field_simp;ring
  · rw [← div_div,hk]
    field_simp

end Mid
end Cost
end
end AuxNiceness.C3

/- TinyY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}
variable {R W : ℕ}

theorem tinyY (sc : Scale N B T R W E) {n v : ℕ} (hn : n ≤ 2*N) (hv : v ≤ T) :
    64*degS T E*((v:ℝ)^2/(N*T)) +
      (64*degC B T E*((v:ℝ)^3/(N*B))+
       64*degC B T E*((3*(n:ℝ)*v^2+v^3)/((N:ℝ)^2*T))) ≤ 1/E^50 := by
  have e : 1 ≤ E := by linarith [sc.large]
  have ep : 0 < E := by linarith
  have w : (24:ℝ) ≤ W := by exact_mod_cast sc.wp
  have w1 : (1:ℝ) ≤ W := by linarith
  have n1 : (1:ℝ) ≤ N := by exact_mod_cast sc.np
  have t : (1:ℝ) ≤ T := by exact_mod_cast sc.tp
  have b : (1:ℝ) ≤ B := by exact_mod_cast sc.bp
  have r : (1:ℝ) ≤ R := by exact_mod_cast sc.vp
  have rb : (B:ℝ) ≤ (R:ℝ)^2 := by exact_mod_cast sc.b
  have tw : (T:ℝ) ≤ W := by exact_mod_cast sc.t
  have vw : (v:ℝ) ≤ W := by exact_mod_cast hv.trans sc.t
  have nn : (n:ℝ) ≤ 2*N := by exact_mod_cast hn
  have slack (d : ℕ) (hd : d ≤ 100000) : E^d ≤ W :=
    (pow_le_pow_right₀ e hd).trans sc.slack
  have ds : (degS T E:ℝ) ≤ (R:ℝ)^2*W^3 := by
    apply (Nat.floor_le (by positivity : 0 ≤ (T:ℝ)^2*E^8)).trans
    have q := slack 8 (by decide)
    calc
      _ ≤ (W:ℝ)^2*W := by gcongr
      _ = 1^2*(W:ℝ)^3 := by ring
      _ ≤ _ := by gcongr
  have dc : (degC B T E:ℝ) ≤ (R:ℝ)^2*W^3 := by
    apply (Nat.floor_le (by positivity : 0 ≤ (B:ℝ)*T*E^8)).trans
    have q := slack 8 (by decide)
    calc
      _ ≤ (R:ℝ)^2*W*W := by gcongr
      _ = (R:ℝ)^2*W^2 := by ring
      _ ≤ _ := by gcongr ; norm_num
  have v2 : (v:ℝ)^2 ≤ (W:ℝ)^3 :=
    (pow_le_pow_left₀ (by positivity) vw 2).trans (pow_le_pow_right₀ w1 (by decide))
  have v3 := pow_le_pow_left₀ (by positivity) vw 3
  have top : 3*(n:ℝ)*v^2+v^3 ≤ 7*(N:ℝ)*W^3 := by
    calc
      _ ≤ 3*(2*(N:ℝ))*W^3+N*(W:ℝ)^3 := by
        apply add_le_add
        · gcongr
        exact v3.trans (le_mul_of_one_le_left (by positivity) n1)
      _ = _ := by ring
  have np : 0 < N := sc.np
  calc
    _ ≤ 64*((R:ℝ)^2*W^3)*(W^3/(N*1:ℝ)) +
      (64*((R:ℝ)^2*W^3)*(W^3/(N*1:ℝ))+64*((R:ℝ)^2*W^3)*(7*N*W^3/((N:ℝ)^2*1))) := by
        gcongr
    _ = 576*(R:ℝ)^2*W^6/N := by field_simp;ring
    _ ≤ _ := by
      rw [div_le_div_iff₀ (by positivity) (by positivity),one_mul]
      have q := slack 50 (by decide)
      have a : (576:ℝ) ≤ (W:ℝ)^2 := by nlinarith
      apply le_trans _ (sc.realfit (i:=2) (j:=9) (by decide) (by decide))
      calc
        _ ≤ (W:ℝ)^2*(R:ℝ)^2*W^6*W := by gcongr
        _ = _ := by ring

end Mid
end Cost
end
end AuxNiceness.C3

/- PairY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}
variable {R W : ℕ}

def actualPairY (f : ℕ → ℂ) (n v : ℕ) := f n*(starRingEnd ℂ) (f (n+v))

theorem pair_errorY (sc : Scale N B T R W E) (htb : T^2 ∣ B)
    (hf : ∀ i j k, ‖F i j k‖ ≤ 1) {n v : ℕ} (hn : n ≤ 2*N) (hv : v ≤ T) :
    ‖actualPairY (smoothedY N B T E F) n v -
      pairX B T v (n/(N:ℝ)) (modelY N B T E F) (chartY N B T n)‖ ≤ 1/E^50 := by
  have m := sc.np
  have t := sc.tp
  have b := sc.bp
  have ht := Nat.le_of_dvd b htb
  have hd : ((B/T:ℕ):ℝ) = B/(T:ℝ) :=
    (eq_div_iff (by positivity)).mpr (by exact_mod_cast Nat.div_mul_cancel (dvd_trans (dvd_pow_self T (by decide : 2 ≠ 0)) htb))
  have first : shearX (B/T:ℕ) 0 0 (0,0,0) (chartY N B T n) = coordsY N B T n := by
    simp only [shearX,chartY,coordsY,Int.cast_natCast,hd];simp;field_simp
  let x := coordsY N B T (n+v:ℕ)
  let y := shearX (B/T:ℕ) (3*(v:ℤ)) 0 (horizontalX B T v (n/(N:ℝ))) (chartY N B T n)
  have hx : x.1-y.1 = (v:ℝ)^2/(N*T) := by
    simp only [x,y,shearX,chartY,coordsY,Int.cast_natCast,hd,horizontalX];simp;field_simp;ring
  have hy : x.2.1-y.2.1 = (v:ℝ)^3/(N*B) := by
    simp [x,y,shearX,chartY,coordsY,horizontalX];field_simp;ring
  have hz : x.2.2-y.2.2 = (3*(n:ℝ)*v^2+v^3)/((N:ℝ)^2*T) := by
    simp [x,y,shearX,chartY,coordsY,horizontalX];field_simp;ring
  obtain ⟨hu,hv',hs,hm⟩ := lengthsY sc ht
  have l := smooth_lip hu hv' hs hm (F:=tableY (N^2) (T^2) (B*T) F)
    (fun _ _ _ _ _ _ => (hf _ _ _).trans (by norm_num)) x y
  rw [hx,hy,hz,abs_of_nonneg (by positivity),abs_of_nonneg (by positivity),abs_of_nonneg (by positivity)] at l
  rw [actualPairY,pairX,first]
  unfold smoothedY
  rw [← mul_sub,← map_sub,norm_mul,Complex.norm_conj]
  exact (mul_le_of_le_one_left (norm_nonneg _) (capY sc ht hf _)).trans (l.trans (tinyY sc hn hv))

end Mid
end Cost
end
end AuxNiceness.C3

/- CornerY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}
variable {R W : ℕ}

variable {n u v x y s A : ℕ} {κ : ℤ}
def blockY (P u v : ℕ) (f : ℕ → ℂ) (n : ℕ) := corners P f n 0 0 v u
def targetY (N B T : ℕ) (E : ℝ) (u v : ℕ) (F : Test) :=
  targetX B T u v (modelY N B T E F)

theorem factorY (P u v : ℕ) (f : ℕ → ℂ) (n : ℕ) :
    blockY P u v f n = actualPairY f n v*(starRingEnd ℂ) (actualPairY f (n+P*u) v) := by
  simp [blockY,corners,actualPairY,add_right_comm n v (P*u)]
  ring

theorem corner_errorY (sc : Scale N B T R W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (hf : ∀ i j k, ‖F i j k‖ ≤ 1) (hu : u ≤ T) (hv : v ≤ T) (h : n ≤ N) :
    ‖blockY P u v (smoothedY N B T E F) n -
      targetY N B T E u v F (pathX N B T n)‖ ≤ 2/E^50 := by
  have np := sc.np
  have hp : 0 < P := Nat.pos_of_ne_zero (by intro hz;rw [hz,zero_mul] at hn;omega)
  have ht := Nat.le_of_dvd sc.bp htb
  obtain ⟨e,i,j,k,c⟩ := climbY hp sc.tp sc.bp hn htb hpb n u
  have hm := Nat.mul_le_mul_left P hu
  have b := pair_errorY sc htb hf (by omega : n+P*u ≤ 2*N) hv
  rw [e,c,pair_periodY] at b
  have a := pair_errorY sc htb hf (by omega : n ≤ 2*N) hv
  have cap (l r : SpaceX) : ‖modelY N B T E F l * (starRingEnd ℂ) (modelY N B T E F r)‖ ≤ 1 := by
    rw [norm_mul,Complex.norm_conj]
    exact (mul_le_of_le_one_left (norm_nonneg _) (capY sc ht hf _)).trans (capY sc ht hf _)
  rw [factorY]
  simp only [targetY,targetX,pathX,fourX,Int.cast_natCast,
    show 4*((n:ℝ)/(4*N)) = n/(N:ℝ) by ring]
  refine (conjugate_product (cap _ _) (cap _ _)).trans ?_
  rw [one_mul,mul_one]
  exact (add_le_add b a).trans (by right;ring)

end Mid
end Cost
end
end AuxNiceness.C3

/- ApplyY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}
variable {R W : ℕ}

variable {u v x y s A : ℕ} {κ : ℤ}
theorem sum_cornerY (sc : Scale N B T R W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (hf : ∀ i j k, ‖F i j k‖ ≤ 1) (hu : u ≤ T) (hv : v ≤ T)
    (_hx : x ≤ y) (hy : y ≤ N) (θ : ℝ) :
    ‖(∑ n ∈ Ico x y, blockY P u v (smoothedY N B T E F) n * turnZ (θ*n)) -
      ∑ n ∈ Ico x y, targetY N B T E u v F (pathX N B T n) * turnZ (θ*n)‖ ≤
        N*(2/E^50) := by
  apply range_error hy _ _ (by positivity)
  intro n h
  rw [← sub_mul,norm_mul,turn_norm,mul_one]
  exact corner_errorY sc hn htb hpb hf hu hv h

theorem plainY (sc : Scale N B T R W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (hf : ∀ i j k, ‖F i j k‖ ≤ 1) (hu : u ≤ T) (hv : v ≤ T)
    (he : 2228224 ≤ E) (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E) :
    ∃ L : ℕ, 0 < L ∧ ∀ x y : ℕ, x ≤ y → y ≤ N →
      ‖(∑ n ∈ Ico x y, blockY P u v (smoothedY N B T E F) n) -
        ∑ n ∈ Ico x y, mixX (B*T) L (targetY N B T E u v F) (n/(4*(N:ℝ)))‖ ≤
        5*N/E^50 := by
  obtain ⟨a,b⟩ := meshY sc.np sc.tp sc.bp
  obtain ⟨L,l,d⟩ := short_plainX sc (Nat.le_of_dvd sc.bp htb) he hs hw
    (u:=u) (v:=v) (by simpa using hu) (by simpa using hv) a b
    (F:=tableY (N^2) (T^2) (B*T) F) (fun _ _ _ _ _ _ => (hf _ _ _).trans (by norm_num))
  refine ⟨L,l,?_⟩
  intro x y hx hy
  have z := sum_cornerY sc hn htb hpb hf hu hv hx hy 0
  simp only [zero_mul,show turnZ 0 = 1 by simp [turnZ],mul_one] at z
  have r := d x y hx hy
  change ‖(∑ n ∈ Ico x y, targetY N B T E u v F (pathX N B T n)) - ∑ n ∈ Ico x y, mixX (B*T) L (targetY N B T E u v F) (n/(4*(N:ℝ)))‖ ≤ 3*N/E^50 at r
  exact ((norm_sub_le_norm_sub_add_norm_sub _ _ _).trans (add_le_add z r)).trans (by right;ring)

theorem twistedY (sc : Scale N B T R W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (hf : ∀ i j k, ‖F i j k‖ ≤ 1) (hu : u ≤ T) (hv : v ≤ T)
    (he : 2228224 ≤ E) (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E)
    (ha : 0 < A) (hm : N=A*B^2) (hh : high A κ (cutoff E))
    (hz : u*v ≠ 0) (hx : x ≤ y) (hy : y ≤ N) :
    ‖∑ n ∈ Ico x y, blockY P u v (modulated N B A κ (smoothedY N B T E F)) n‖ ≤
      4*N/E^50 := by
  obtain ⟨a,b⟩ := meshY sc.np sc.tp sc.bp
  have hp : 0 < P := Nat.pos_of_ne_zero (by intro h;rw [h,zero_mul] at hn;have := sc.np;omega)
  have d := short_twistX sc (Nat.le_of_dvd sc.bp htb) he hs hw ha hm hh
    (u:=u) (v:=v) (by simpa using hu) (by simpa using hv) (by exact_mod_cast hz) a b
    (F:=tableY (N^2) (T^2) (B*T) F) (fun _ _ _ _ _ _ => (hf _ _ _).trans (by norm_num)) hx hy
  have z := sum_cornerY sc hn htb hpb hf hu hv hx hy (twistX A B T κ u v)
  simp only [blockY,corners_raw hn hp sc.tp ha sc.bp,Nat.cast_zero,sub_zero,mul_zero,
    add_zero,slope,Int.cast_zero,zero_div,turn_add,← mul_assoc,← sum_mul,norm_mul,turn_norm,mul_one]
  exact ((norm_le_norm_sub_add _ _).trans (add_le_add z d)).trans (by right;ring)

end Mid
end Cost
end
end AuxNiceness.C3

/- RectY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}
variable {R W : ℕ}

theorem triangleY (Y : ℕ) (a : ℕ → ℂ) :
    ‖∑ y ∈ range Y, a y‖^2 ≤
      2*∑ v ∈ range Y, ∑ y ∈ range (Y-v), (a y*(starRingEnd ℂ) (a (y+v))).re := by
  have h := tri_sum Y (fun i j => (a i*(starRingEnd ℂ) (a j)).re)
    (fun i j => by simp [Complex.mul_re];ring)
    (fun i => by simp [Complex.mul_re];nlinarith)
  rw [← Complex.normSq_eq_norm_sq,← Complex.ofReal_re (Complex.normSq _),← Complex.mul_conj,map_sum,sum_mul_sum]
  simpa only [Complex.re_sum] using h

theorem rectY (P B Y : ℕ) (f : ℕ → ℂ) :
    fourth P B Y (fun w y z => f (w+y+P*z)) ≤
      4*∑ v ∈ range Y, ∑ u ∈ range B, ∑ y ∈ range (Y-v),
      ∑ n ∈ range (P*(B-u)), (blockY P u v f (n+y)).re := by
  let L := fun w z j => ‖corr Y (fun w y z => f (w+y+P*z)) w z j‖^2
  have ht (w z u : ℕ) : L w z (z+u) ≤ 2*∑ v ∈ range Y, ∑ y ∈ range (Y-v),
      (blockY P u v f (P*z+w+y)).re := by
    apply (triangleY Y (fun y => f (w+y+P*z)*(starRingEnd ℂ) (f (w+y+P*(z+u))))).trans
    apply le_of_eq
    congr 1
    apply sum_congr rfl;intro v _
    apply sum_congr rfl;intro y _
    simp only [blockY,corners,map_mul,starRingEnd_self_apply,mul_zero,add_zero,
      mul_add,add_assoc,add_comm,add_left_comm,mul_assoc]
  have sym (w i j : ℕ) : L w i j = L w j i := by
    unfold L corr
    rw [← Complex.norm_conj (∑ y ∈ range Y, f (w+y+P*i)*(starRingEnd ℂ) (f (w+y+P*j)))]
    simp only [map_sum,map_mul,starRingEnd_self_apply,mul_comm]
  have hw (w : ℕ) : ∑ z ∈ range B, ∑ j ∈ range B, L w z j ≤
      4*∑ u ∈ range B, ∑ z ∈ range (B-u), ∑ v ∈ range Y, ∑ y ∈ range (Y-v),
        (blockY P u v f (P*z+w+y)).re := by
    apply (tri_sum B (L w) (sym w) (fun i => sq_nonneg _)).trans
    apply (mul_le_mul_of_nonneg_left (sum_le_sum fun u _ => sum_le_sum fun z _ => ht w z u)
      (by norm_num : (0:ℝ) ≤ 2)).trans
    simp only [← mul_sum,← mul_assoc]
    norm_num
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

end Mid
end Cost
end
end AuxNiceness.C3

/- SumY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}
variable {R W : ℕ}

def cancelsY (P T Y N : ℕ) (f : ℕ → ℂ) (D : ℝ) :=
  ∀ u < T, ∀ v < Y, u*v ≠ 0 → ∀ x y : ℕ, x ≤ y → y ≤ N →
    ‖∑ n ∈ Ico x y, blockY P u v f n‖ ≤ D

theorem block_capY {f : ℕ → ℂ} (hf : ∀ n, ‖f n‖ ≤ 1) (P u v n : ℕ) :
    ‖blockY P u v f n‖ ≤ 1 := by
  simp only [blockY,corners,norm_mul,Complex.norm_conj]
  calc
    _ ≤ (1:ℝ)*1*1*1 := by gcongr <;> apply hf
    _ = _ := by norm_num

theorem collectY {f : ℕ → ℂ} (hf : ∀ n, ‖f n‖ ≤ 1) (hn : N=P*T)
    (hp : Y ≤ P) (hy : 0 < Y) (ht : 0 < T) {d : ℝ} (hd : 0 ≤ d)
    (h : cancelsY P T Y N f d) :
    fourth P T Y (fun w y z => f (w+y+P*z)) ≤
      4*Y*(Y*(T*d+N)+T*(N:ℝ)) := by
  have r (v : ℕ) (hv : v ∈ range Y) (u : ℕ) (hu : u ∈ range T) (y : ℕ) (hy' : y ∈ range (Y-v)) :
      (∑ n ∈ range (P*(T-u)), (blockY P u v f (n+y)).re) ≤
        d + (if u=0 then (N:ℝ) else 0) + (if v=0 then (N:ℝ) else 0) := by
    have b : (∑ n ∈ range (P*(T-u)), (blockY P u v f (n+y)).re) ≤ (N:ℝ) := by
      apply (sum_le_sum (g:=fun _ => (1:ℝ)) fun n _ =>
        (Complex.re_le_norm _).trans (block_capY hf P u v (n+y))).trans
      simp only [sum_const,card_range,nsmul_eq_mul,mul_one]
      exact Nat.cast_le.mpr (hn ▸ Nat.mul_le_mul_left P (Nat.sub_le T u))
    by_cases a : u=0
    · rw [ite_eq_left a];split <;> linarith
    by_cases c : v=0
    · rw [ite_eq_left c,ite_eq_right a];linarith
    rw [ite_eq_right a,ite_eq_right c,add_zero,add_zero]
    have hy0 := mem_range.mp hy'
    have m : y+P*(T-u) ≤ N := by
      rw [hn]
      have k := Nat.mul_le_mul_left P (show 1+(T-u) ≤ T by omega)
      rw [mul_add,mul_one] at k
      omega
    have z := h u (mem_range.mp hu) v (mem_range.mp hv) (mul_ne_zero a c) y _ (Nat.le_add_right _ _) m
    rw [sum_Ico_eq_sub _ (Nat.le_add_right _ _),sum_range_add,add_sub_cancel_left] at z
    rw [← Complex.re_sum]
    simpa only [add_comm y] using (Complex.re_le_norm _).trans z
  apply (rectY P T Y f).trans
  calc
    _ ≤ 4*∑ v ∈ range Y, ∑ u ∈ range T,
        Y*(d + (if u=0 then (N:ℝ) else 0) + (if v=0 then (N:ℝ) else 0)) := by
      apply mul_le_mul_of_nonneg_left _ (by norm_num)
      apply sum_le_sum;intro v hv
      apply sum_le_sum;intro u hu
      apply (sum_le_sum (r v hv u hu)).trans
      rw [sum_const,card_range,nsmul_eq_mul]
      apply mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.sub_le _ _))
      split_ifs <;> positivity
    _ = _ := by
      simp [← mul_sum,sum_add_distrib,ht,hy]
      ring

end Mid
end Cost
end
end AuxNiceness.C3

/- CutY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}
variable {R W : ℕ}

def jumpsY (M : ℕ) (Z : ℕ → ℂ) := (range M).filter (fun i => Z (i+1) ≠ Z i)

theorem cutY (hp : Y ≤ P) (Z : ℕ → ℂ) (hz : ∀ i, ‖Z i‖ ≤ 1) :
    cost P T Y (rowsY P Z) ≤
      6*(Y:ℝ)*T + 12*Y*(jumpsY (P*(T+1)) Z).card := by
  let g := fun i => ‖Z (i+1)-Z i‖
  let V := fun z => ∑ i ∈ range (P*z), g i
  have mono : Monotone V := fun _ _ h => sum_le_sum_of_subset_of_nonneg
    (range_mono (Nat.mul_le_mul_left _ h)) (fun _ _ _ => norm_nonneg _)
  have hv (z : ℕ) : variation P Y (fun w => rowsY P Z w z) ≤ V (z+2)-V z := by
    rw [le_sub_iff_add_le']
    unfold V
    rw [mul_add P z 2,sum_range_add]
    apply add_le_add le_rfl
    have e := sum_le_sum_of_subset_of_nonneg (f:=fun i => g (P*z+i)) (range_mono (by omega : P+Y ≤ P*2))
      (fun _ _ _ => norm_nonneg _)
    simpa only [variation,rowsY,g,add_comm _ (P*z),add_assoc] using e
  have a := sum_le_sum (s:=range T) (fun z _ => hv z)
  have he (z : ℕ) : V (z+2)-V z = (V (z+1+1)-V (z+1))+(V (z+1)-V z) := by ring
  simp only [he,sum_add_distrib] at a
  rw [sum_range_sub (fun i => V (i+1)),sum_range_sub V] at a
  have b : V (T+1) ≤ 2*(jumpsY (P*(T+1)) Z).card := by
    rw [jumpsY,mul_comm,← nsmul_eq_mul,← sum_const,sum_filter]
    apply sum_le_sum;intro i _
    split
    · exact (norm_sub_le _ _).trans (by linarith [hz (i+1),hz i])
    · rename_i h; simp [g,not_ne_iff.mp h]
  have p (i) : 0 ≤ V i := sum_nonneg (fun _ _ => norm_nonneg _)
  have m := mono (Nat.le_succ T)
  have c := mul_le_mul_of_nonneg_left (a.trans (by
    linarith only [b,m,p 0,p 1] : _ ≤ (4:ℝ)*(jumpsY (P*(T+1)) Z).card)) (Nat.cast_nonneg (α:=ℝ) Y)
  simp only [cost,sum_add_distrib,sum_const,card_range,nsmul_eq_mul,← mul_sum]
  linarith only [c]

end Mid
end Cost
end
end AuxNiceness.C3

/- SlideY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}
variable {R W : ℕ}

theorem numericY {p t n y e : ℝ} (hp : 0 ≤ p) (ht : 0 ≤ t) (hn : n=p*t)
    (he : 32 ≤ e) (hy : e^12 ≤ y) (hyt : y ≤ t) :
    (p*y)^2 * (p*(t*t)*(4*y*(y*(t*(4*n/e^50)+n)+t*n))) ≤ (n*y/e^2)^4 := by
  have ep : 0 < e := by linarith
  have e1 : 1 ≤ e := by linarith
  have yp : 0 ≤ y := le_trans (by positivity) hy
  have np : 0 ≤ n := hn.symm ▸ mul_nonneg hp ht
  have a : 4*n/e^50 ≤ 4*n/e^12 := by gcongr ; norm_num
  have b : n ≤ t*n/e^12 := by
    rw [le_div_iff₀ (by positivity),mul_comm t];gcongr; exact hy.trans hyt
  have c : t*n ≤ t*n*y/e^12 := by
    rw [le_div_iff₀ (by positivity)];gcongr
  calc
    _ ≤ (p*y)^2 * (p*(t*t)*(4*y*(y*(t*(4*n/e^12)+t*n/e^12)+t*n*y/e^12))) := by
      gcongr
    _ = (n*y)^4 * 24/e^12 := by rw [hn]; ring
    _ ≤ _ := by
      rw [div_pow,← pow_mul,div_le_div_iff₀ (by positivity) (by positivity)]
      rw [mul_assoc]
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      have d : 24 ≤ e^4 := by linarith [pow_le_pow_right₀ e1 (by decide : 1 ≤ 4)]
      exact (mul_le_mul_of_nonneg_right d (by positivity : 0 ≤ e^(2*4))).trans (by rw [← pow_add])

theorem slideY {f : ℕ → ℂ} (hf : ∀ n, ‖f n‖ ≤ 1) (hn : N=P*T)
    (hp : Y ≤ P) (hy : 0 < Y) (ht : 0 < T) (he : 32 ≤ E)
    (hl : E^12 ≤ Y) (hyt : Y ≤ T)
    (h : cancelsY P T Y N f (4*N/E^50))
    (a Z : ℕ → ℂ) (ha : ∀ i, ‖a i‖ ≤ 1) (hz : ∀ i, ‖Z i‖ ≤ 1) :
    ‖slide P T Y a (rowsY P Z) (rowsY P f)‖/Y ≤ N/E^2 := by
  have ep : 0 < E := by linarith
  have d := double_cauchy P T Y (fun w y => a (w+y)) (rowsY P Z) (fun w y z => f (w+y+P*z))
    (fun _ _ _ _ => ha _) (fun _ _ _ _ => hz _)
  have q := collectY hf hn hp hy ht (by positivity) h
  rw [div_le_iff₀ (by positivity),div_mul_eq_mul_div]
  apply le_of_pow_le_pow_left₀ (by decide : 4 ≠ 0) (by positivity)
  apply d.trans
  apply le_trans _ (numericY (Nat.cast_nonneg P) (Nat.cast_nonneg T) (by exact_mod_cast hn)
    he hl (by exact_mod_cast hyt))
  gcongr

end Mid
end Cost
end
end AuxNiceness.C3

/- BudgetY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}
variable {R W : ℕ}

theorem spendY {p t n b y j e : ℝ} (he : 2228224 ≤ e) (hp : t ≤ p)
    (ht : e^16 ≤ t) (hb : 1 ≤ b) (hn : n=p*t) (hy : 0 ≤ y) (hs : y*e^3 ≤ t)
    (hj : j ≤ p*e) :
    n*(8/(b*t)) + (228000*n/e^4 + (6*y*t+12*y*j+n/e^2)) ≤ n/e := by
  have ep : 0 < e := by linarith
  have e1 : 1 ≤ e := by linarith
  have tp : 0 < t := lt_of_lt_of_le (by positivity) ht
  have pp : 0 < p := tp.trans_le hp
  have np : 0 ≤ n := by rw [hn];positivity
  have et : e^2 ≤ b*t := (pow_le_pow_right₀ e1 (by decide : 2 ≤ 16)).trans
    (ht.trans (le_mul_of_one_le_left tp.le hb))
  have a : n*(8/(b*t)) ≤ 8*n/e^2 := by rw [← mul_div_assoc,mul_comm n];gcongr
  have c : 228000*n/e^4 ≤ 228000*n/e^2 := by gcongr;norm_num
  have k : y*(p*e) ≤ n/e^2 := by
    rw [le_div_iff₀ (by positivity),hn,show y*(p*e)*e^2 = p*(y*e^3) by ring];gcongr
  have q : t ≤ p*e := hp.trans (le_mul_of_one_le_right pp.le e1)
  have d := (mul_le_mul_of_nonneg_left q hy).trans k
  have f := (mul_le_mul_of_nonneg_left hj hy).trans k
  have l : 228027*n/e^2 ≤ n/e := by
    rw [div_le_div_iff₀ (by positivity) ep]
    have m := mul_le_mul_of_nonneg_right (show 228027 ≤ e by linarith) (by positivity : 0 ≤ n*e)
    linarith only [m]
  apply le_trans _ l
  simp only [div_eq_mul_inv] at a c d f ⊢
  linarith only [a,c,d,f]

def extendY (N : ℕ) (Z : ℕ → ℂ) (i : ℕ) := Z (min i (N-1))

theorem countY (N M : ℕ) (Z : ℕ → ℂ) :
    (jumpsY M (extendY N Z)).card ≤ (jumpsY (N-1) Z).card := by
  apply card_le_card;intro i hi
  obtain ⟨_,h⟩ := mem_filter.mp hi
  unfold extendY at h
  have m : i < N-1 := by
    by_contra! b
    rw [min_eq_right b,min_eq_right (by omega : N-1 ≤ i+1)] at h
    contradiction
  rw [min_eq_left m.le,min_eq_left m] at h
  exact mem_filter.mpr ⟨mem_range.mpr m,h⟩

end Mid
end Cost
end
end AuxNiceness.C3

/- FinalY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}
variable {R W : ℕ}

variable {s A : ℕ} {κ : ℤ}
theorem centered_twistY (sc : Scale N B T R W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (he : 2228224 ≤ E) (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E) (ht : E^16 ≤ T)
    (ha : 0 < A) (hm : N=A*B^2) (hh : high A κ (cutoff E)) (hk : 2*|(κ:ℝ)| ≤ A)
    (hf : ∀ i j k, ‖F i j k‖ ≤ 1)
    (a Z : ℕ → ℂ) (hu : ∀ i, ‖a i‖ ≤ 1) (hz : ∀ i, ‖Z i‖ ≤ 1)
    (hj : ((jumpsY (N-1) Z).card:ℝ) ≤ P*E) :
    ‖∑ n ∈ range N, a (n%P)*Z n*(testY P N B T F n*discrete N B A κ n)‖ ≤ N/E := by
  let Y := ⌈E^12⌉₊
  have ep : 0 < E := by linarith
  have e1 : 1 ≤ E := by linarith
  have yl : E^12 ≤ Y := Nat.le_ceil _
  have yp : 0 < Y := Nat.ceil_pos.mpr (by positivity)
  have ys : Y*E^3 ≤ (T:ℝ) := by
    have ym : (Y:ℝ) ≤ E^12+1 := (Nat.ceil_lt_add_one (by positivity)).le
    have k : E^12+1 ≤ E^12*E := by nlinarith [one_le_pow₀ e1 (n:=12)]
    apply le_trans _ ht
    exact (mul_le_mul_of_nonneg_right (ym.trans k) (by positivity : 0 ≤ E^3)).trans (by right;ring)
  have yt : Y ≤ T := Nat.cast_le.mp ((le_mul_of_one_le_right (Nat.cast_nonneg Y) (one_le_pow₀ e1)).trans ys)
  have hp : 0 < P := Nat.pos_of_ne_zero (by intro h;rw [h,zero_mul] at hn;have := sc.np;omega)
  have tp : T ≤ P := Nat.le_of_dvd hp (dvd_trans (dvd_mul_of_dvd_right
    (dvd_pow_self T (by decide : 2 ≠ 0)) B) hpb)
  have htb' := Nat.le_of_dvd sc.bp htb
  let G := correctedY B T A κ F
  let f := modulated N B A κ (smoothedY N B T E G)
  have cg : ∀ i j k, ‖G i j k‖ ≤ 1 := corrected_capY A κ hf
  have cf (i) : ‖f i‖ ≤ 1 := by
    unfold f;rw [modulated,norm_mul,turn_norm,mul_one];exact capY sc htb' cg _
  have hc : cancelsY P T Y N f (4*N/E^50) := by
    intro u h v j z x y hx hy
    exact twistedY sc hn htb hpb cg h.le (j.le.trans yt) he hs hw ha hm hh z hx hy
  let Z' := extendY N Z
  have hz' (i) : ‖Z' i‖ ≤ 1 := hz _
  have eq : (∑ n ∈ range N, a (n%P)*Z n*(testY P N B T F n*discrete N B A κ n)) =
      ∑ n ∈ range N, a (n%P)*Z' n*(testY P N B T F n*discrete N B A κ n) := by
    apply sum_congr rfl;intro i hi
    have := mem_range.mp hi
    simp [Z',extendY,min_eq_left (by omega : i ≤ N-1)]
  rw [eq]
  apply (twist_freezeY sc hn htb' (by linarith) hf ha hk yp a Z' hu hz').trans
  have d := slideY cf hn (yt.trans tp) yp sc.tp (by linarith) yl yt hc a Z' hu hz'
  have j : ((jumpsY (P*(T+1)) Z').card:ℝ) ≤ P*E :=
    (Nat.cast_le.mpr (countY _ _ _)).trans hj
  apply le_trans _ (spendY he (Nat.cast_le.mpr tp) ht (by exact_mod_cast sc.bp : (1:ℝ) ≤ B)
    (by exact_mod_cast hn : (N:ℝ) = P*T) (Nat.cast_nonneg Y) ys j)
  exact add_le_add le_rfl (add_le_add le_rfl (add_le_add (cutY (yt.trans tp) Z' hz') d))

end Mid
end Cost
end
end AuxNiceness.C3

/- RepY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}
variable {R W : ℕ}

variable {s A : ℕ} {κ : ℤ}
theorem comparison_twistY (sc : Scale N B T R W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (he : 2228224 ≤ E) (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E) (ht : E^16 ≤ T)
    (ha : 0 < A) (hm : N=A*B^2) (hh : high A κ (cutoff E))
    (hf : ∀ i j k, ‖F i j k‖ ≤ 1)
    (a Z : ℕ → ℂ) (hu : ∀ i, ‖a i‖ ≤ 1) (hz : ∀ i, ‖Z i‖ ≤ 1)
    (hj : ((jumpsY (N-1) Z).card:ℝ) ≤ P*E) :
    ‖∑ n ∈ range N, a (n%P)*Z n*(testY P N B T F n*discrete N B A κ n)‖ ≤ N/E := by

  let q := (κ+(A:ℤ)/2)/A
  let k := κ-q*A
  have kp : 2*|(k:ℝ)| ≤ A := by
    have p : (0:ℤ) < A := by exact_mod_cast ha
    have z : (κ+(A:ℤ)/2)%A + q*A = κ+(A:ℤ)/2 := by
      rw [mul_comm q];exact Int.emod_add_mul_ediv _ _
    have m := Int.emod_nonneg (κ+(A:ℤ)/2) p.ne'
    have l := Int.emod_lt_of_pos (κ+(A:ℤ)/2) p
    have b : 2*|k| ≤ (A:ℤ) := by
      unfold k
      rcases le_total 0 (κ-q*(A:ℤ)) with h|h
      · rw [abs_of_nonneg h];omega
      · rw [abs_of_nonpos h];omega
    exact_mod_cast b
  have h : high A k (cutoff E) := by
    intro d hd he' z
    have r := hh d hd he' (z+d*q)
    unfold k
    push_cast at r ⊢
    convert r using 2
    ring
  have eq (n) : discrete N B A κ n = discrete N B A k n := by
    have m : (κ:ℝ)*core N B A n/A =
        (k:ℝ)*core N B A n/A + ((q*(core N B A n:ℤ):ℤ):ℝ) := by
      unfold k;push_cast;field_simp;ring
    rw [discrete,discrete,m,turn_add,turn_int,mul_one]
  simp only [eq]
  exact centered_twistY sc hn htb hpb he hs hw ht ha hm h kp hf a Z hu hz hj

end Mid
end Cost
end
end AuxNiceness.C3

/- SignedY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}
variable {R W : ℕ}

theorem signed_edgeY (N y : ℕ) (f : ℕ → ℝ) (hf : ∀ n, |f n| ≤ 1) :
    ∑ n ∈ range N, f (n+y) ≤ (∑ n ∈ range N, f n) + 2*y := by
  have h (g : ℕ → ℝ) (hg : ∀ i, |g i| ≤ 1) : |∑ i ∈ range y, g i| ≤ (y:ℝ) := by
    apply (abs_sum_le_sum_abs _ _).trans
    simpa using (sum_le_sum (s:=range y) fun i _ => hg i)
  have he := (sum_range_add f y N).symm.trans ((congrArg (fun n => ∑ i ∈ range n, f i)
    (Nat.add_comm y N)).trans (sum_range_add f N y))
  simp only [add_comm y] at he
  linarith only [he,(abs_le.mp (h f hf)).1,
    (abs_le.mp (h (fun i => f (N+i)) (fun _ => hf _))).2]

def gridMeanY (P N B T : ℕ) (E : ℝ) (F : Test) (u v L : ℕ) :=
  (∑ n ∈ range (P*(T-u)), mixX (B*T) L (targetY N B T E u v F) (n/(4*(N:ℝ)))).re

def aggregateY (P N B T Y : ℕ) (E : ℝ) (F : Test) (L : ℕ → ℕ → ℕ) :=
  ∑ v ∈ range Y, ∑ u ∈ range T, ((Y-v:ℕ):ℝ) * gridMeanY P N B T E F u v (L u v)

theorem signedY {s : ℕ} (sc : Scale N B T R W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (hf : ∀ i j k, ‖F i j k‖ ≤ 1) (hy : Y ≤ T)
    (he : 2228224 ≤ E) (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E) :
    ∃ L : ℕ → ℕ → ℕ, (∀ u v, 0 < L u v) ∧
    fourth P T Y (fun w y z => smoothedY N B T E F (w+y+P*z)) ≤
      4*(aggregateY P N B T Y E F L + Y*(T:ℝ)*Y*(5*N/E^50+2*Y)) := by
  have ex (u v : ℕ) := plainY sc hn htb hpb hf (min_le_right u T) (min_le_right v T) he hs hw
  choose L hl h using ex
  refine ⟨L,hl,?_⟩
  let f := smoothedY N B T E F
  have cf (i) : ‖f i‖ ≤ 1 := capY sc (Nat.le_of_dvd sc.bp htb) hf _
  have r (v : ℕ) (hv : v ∈ range Y) (u : ℕ) (hu : u ∈ range T) :
      (∑ y ∈ range (Y-v), ∑ n ∈ range (P*(T-u)), (blockY P u v f (n+y)).re) ≤
        ((Y-v:ℕ):ℝ)*gridMeanY P N B T E F u v (L u v) + Y*(5*N/E^50+2*Y) := by
    have b := h u v 0 (P*(T-u)) (by omega) (by rw [hn];exact Nat.mul_le_mul_left P (Nat.sub_le _ _))
    rw [min_eq_left (mem_range.mp hu).le,min_eq_left ((mem_range.mp hv).le.trans hy),
      Nat.Ico_zero_eq_range] at b
    have d := (Complex.re_le_norm _).trans b
    rw [Complex.sub_re] at d
    let G := gridMeanY P N B T E F u v (L u v)
    have z : (∑ n ∈ range (P*(T-u)), (blockY P u v f n).re) ≤ G + 5*N/E^50 := by
      rw [← Complex.re_sum,add_comm]
      exact sub_le_iff_le_add.mp d
    apply le_trans (b:=∑ _ ∈ range (Y-v), (G + (5*N/E^50+2*Y)))
    · apply sum_le_sum;intro y yy
      apply (signed_edgeY _ _ (fun i => (blockY P u v f i).re)
        (fun i => (Complex.abs_re_le_norm _).trans (block_capY cf _ _ _ _))).trans
      rw [← add_assoc]
      exact add_le_add z (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr
        ((mem_range.mp yy).le.trans (Nat.sub_le _ _))) (by norm_num))
    rw [sum_const,card_range,nsmul_eq_mul,mul_add]
    exact add_le_add le_rfl (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.sub_le _ _)) (by positivity))
  apply (rectY P T Y f).trans
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  apply (sum_le_sum fun v hv => sum_le_sum fun u hu => r v hv u hu).trans
  simp only [aggregateY,sum_add_distrib,sum_const,card_range,nsmul_eq_mul]
  right;ring

end Mid
end Cost
end
end AuxNiceness.C3

/- PlainY -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N P B T U V L J K D H Y : ℕ} {E : ℝ} {F : Test}
variable {R W : ℕ}

def lossFreeY (P N B T Y : ℕ) (E : ℝ) (F : Test) (a Z : ℕ → ℂ) :=
  max 0 (‖∑ n ∈ range N, a (n%P)*Z n*testY P N B T F n‖ -
    (edgeCostY N E + (6*(Y:ℝ)*T+12*Y*(jumpsY (N-1) Z).card)))

theorem comparison_plainY {s : ℕ} (sc : Scale N B T R W E) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (hf : ∀ i j k, ‖F i j k‖ ≤ 1) (hy : Y ≤ T) (yp : 0 < Y) (hp : Y ≤ P)
    (he : 2228224 ≤ E) (hs : 4*N ≤ 2^s) (hw : (s:ℝ)+1 ≤ E)
    (a Z : ℕ → ℂ) (ha : ∀ i, ‖a i‖ ≤ 1) (hz : ∀ i, ‖Z i‖ ≤ 1) :
    ∃ L : ℕ → ℕ → ℕ, (∀ u v, 0 < L u v) ∧
      (lossFreeY P N B T Y E F a Z*Y)^4 ≤
        ((P:ℝ)*Y)^2 * (P*(T*T:ℝ)*
          (4*(aggregateY P N B T Y E F L + Y*(T:ℝ)*Y*(5*N/E^50+2*Y)))) := by
  obtain ⟨L,hL,q⟩ := signedY sc hn htb hpb hf hy he hs hw
  refine ⟨L,hL,?_⟩
  let Z' := extendY N Z
  let f := smoothedY N B T E F
  have hz' (i) : ‖Z' i‖ ≤ 1 := hz _
  have t := Nat.le_of_dvd sc.bp htb
  have cf (i) : ‖f i‖ ≤ 1 := capY sc t hf _
  have eq : (∑ n ∈ range N, a (n%P)*Z n*testY P N B T F n) =
      ∑ n ∈ range N, a (n%P)*Z' n*testY P N B T F n := by
    apply sum_congr rfl;intro i hi
    have := mem_range.mp hi
    simp [Z',extendY,min_eq_left (by omega : i ≤ N-1)]
  have b := weightedY sc hn t (by linarith) hf (fun i => a (i%P)*Z' i) (fun i => by
    rw [norm_mul];exact (mul_le_of_le_one_left (norm_nonneg _) (ha _)).trans (hz' _))
  have m := (norm_le_norm_sub_add _ _).trans (add_le_add b (freezeY hn yp a Z' f ha hz' cf))
  have c := cutY (T:=T) hp Z' hz'
  have j : ((jumpsY (P*(T+1)) Z').card:ℝ) ≤ (jumpsY (N-1) Z).card := Nat.cast_le.mpr (countY _ _ _)
  have l : lossFreeY P N B T Y E F a Z*Y ≤ ‖slide P T Y a (rowsY P Z') (rowsY P f)‖ := by
    rw [← le_div_iff₀ (by positivity),lossFreeY,eq]
    apply max_le (by positivity)
    rw [sub_le_iff_le_add',add_assoc]
    apply m.trans
    exact add_le_add le_rfl (add_le_add (c.trans (add_le_add le_rfl
      (mul_le_mul_of_nonneg_left j (by positivity)))) le_rfl)
  apply (pow_le_pow_left₀ (mul_nonneg (le_max_left _ _) (Nat.cast_nonneg Y)) l 4).trans
  apply (double_cauchy P T Y (fun w y => a (w+y)) (rowsY P Z') (fun w y z => f (w+y+P*z))
    (fun _ _ _ _ => ha _) (fun _ _ _ _ => hz' _)).trans
  exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left q (by positivity)) (by positivity)

end Mid
end Cost
end
end AuxNiceness.C3












































