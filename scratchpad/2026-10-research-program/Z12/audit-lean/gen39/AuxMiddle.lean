import AuxWindows

/- HeightM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

def high (A : ℕ) (κ : ℤ) (H : ℝ) :=
  ∀ q : ℤ, q ≠ 0 → |(q:ℝ)| ≤ H → ∀ z : ℤ, H < |(q:ℝ)*κ - z*A|

theorem high_iff (A : ℕ) (κ : ℤ) (H : ℝ) :
    high A κ H ↔ ∀ q : ℕ, 0 < q → ∀ z : ℤ, H < max (q:ℝ) |(q:ℝ)*κ - z*A| := by
  constructor
  · intro h q hq z
    rcases lt_or_ge H (q:ℝ) with h'|h'
    · exact lt_max_of_lt_left h'
    apply lt_max_of_lt_right
    simpa using h q (by omega) (by simpa) z
  intro h q hq hu z
  have ht (w : ℤ) : H < |(q.natAbs:ℝ)*κ - w*A| := by
    have := h q.natAbs (by omega) w
    rw [lt_max_iff] at this
    exact this.resolve_left (not_lt.mpr (by simpa using hu))
  rcases le_total 0 q with e|e
  · simpa [abs_of_nonneg e] using ht z
  have h' := ht (-z)
  rw [show (q.natAbs:ℝ)=|(q:ℝ)| by simp,abs_of_nonpos (by exact_mod_cast e : (q:ℝ) ≤ 0),Int.cast_neg,
    neg_mul,neg_mul,neg_sub_neg,abs_sub_comm] at h'
  exact h'

theorem gap {A : ℕ} {κ q : ℤ} {H D δ : ℝ} (hh : high A κ H)
    (ha : 0 < A) (hd : 0 < D) (hq : q ≠ 0) (hu : |(q:ℝ)| ≤ H)
    (he : |δ| ≤ H/(2*(A*D))) (j : ℤ) (d : ℕ) (hd' : D=d) (z : ℤ) :
    H/(2*(A*D)) ≤ |(q:ℝ)*κ/(A*D) + j/D + δ - z| := by
  have h := hh q hq hu (z*d-j)
  push_cast at h
  rw [← hd'] at h
  have e : H/(A*D) ≤ |(q:ℝ)*κ/(A*D)+j/D-z| := by
    rw [show (q:ℝ)*κ/(A*D)+j/D-z = (q*κ-(z*D-j)*A)/(A*D) by field_simp;ring,
      abs_div,abs_of_pos (by positivity : 0 < (A:ℝ)*D)]
    exact div_le_div_of_nonneg_right h.le (by positivity)
  have h' := abs_sub ((q:ℝ)*κ/(A*D)+j/D+δ-z) δ
  rw [show (q:ℝ)*κ/(A*D)+j/D+δ-z-δ=q*κ/(A*D)+j/D-z by ring] at h'
  linarith only [e,he,h',show H/(A*D)=2*(H/(2*(A*D))) by ring]

theorem separated {a η : ℝ} (hp : 0 < η) (h : ∀ z : ℤ, η ≤ |a-z|)
    (J : ℕ) (c : ℝ) : ‖∑ i ∈ range J, turnZ (a*i+c)‖ ≤ 5/η := by
  let z := ⌊a⌋
  have hl : (z:ℝ)+η ≤ a := by
    have t := h z
    rw [abs_of_nonneg (sub_nonneg.mpr (Int.floor_le a))] at t
    linarith
  have hu : a ≤ (z:ℝ)+1-η := by
    have t := h (z+1)
    push_cast at t
    rw [abs_of_nonpos (by linarith [show a < (z:ℝ)+1 from Int.lt_floor_add_one a])] at t
    linarith
  cases J with
  | zero => simp;positivity
  | succ j =>
    rw [show range (j+1) = Icc 0 j by ext;simp]
    apply (first_difference (fun i => a*i+c) z hp (Nat.zero_le j)
      (fun i _ => by push_cast;constructor <;> linarith)
      (fun i _ => by push_cast;linarith)).trans
    have : 1 ≤ 1/η := (one_le_div hp).mpr (by linarith)
    linarith only [this,show 5/η = 1/η + 4/η by ring]

end Mid
end Cost
end
end AuxNiceness.C3

/- LinearM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

variable {A B T : ℕ} {κ : ℤ} {E : ℝ}

def slope (A B T : ℕ) (κ u v j m : ℤ) : ℝ :=
  ((6*u*v:ℤ):ℝ)*κ/(A*((B*T:ℕ):ℝ)) + j/((B*T:ℕ):ℝ) + m/(4*A*B^2)

theorem shifts (he : 2 ≤ E) (ht : (T:ℝ) ≤ E^8001) {u v : ℤ}
    (hu : |(u:ℝ)| ≤ T) (hv : |(v:ℝ)| ≤ T) :
    |((6*u*v:ℤ):ℝ)| ≤ E^50000 := by
  push_cast
  rw [abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<6)]
  have hp : 0 ≤ E := by linarith
  have h : (6:ℝ) ≤ E^3 := by
    have := pow_le_pow_left₀ (by norm_num) he 3
    norm_num at this
    linarith
  calc
    _ ≤ E^3 * E^8001 * E^8001 := by gcongr <;> exact le_trans (by assumption) ht
    _ ≤ _ := by rw [← pow_add,← pow_add];apply pow_le_pow_right₀ (by linarith);decide

theorem perturb (ha : 0 < A) (hb : 0 < B) (hp : 0 < T)
    (he : 2 ≤ E) (ht : (T:ℝ) ≤ E^8001) {m : ℤ} (hm : |(m:ℝ)| ≤ B*T*E^60) :
    |(m:ℝ)/(4*A*B^2)| ≤ E^50000/(2*(A*((B*T:ℕ):ℝ))) := by
  have h : 0 ≤ E := by linarith
  have hx : (T:ℝ)^2*E^60 ≤ E^50000 := by
    apply (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) ht 2) (by positivity)).trans
    rw [← pow_mul,← pow_add]
    exact pow_le_pow_right₀ (by linarith) (by decide)
  rw [abs_div,abs_of_pos (by positivity : 0 < (4:ℝ)*A*B^2),Nat.cast_mul]
  apply (div_le_div_of_nonneg_right hm (by positivity)).trans
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  linarith only [mul_le_mul_of_nonneg_left hx (by positivity : 0 ≤ (A:ℝ)*B^2),
    show (0:ℝ) ≤ E^50000*A*B^2 by positivity]

@[irreducible] def cutoff (E : ℝ) := E^50000

set_option linter.constructorNameAsVariable false in
theorem linear (ha : 0 < A) (hb : 0 < B) (hp : 0 < T)
    (he : 2 ≤ E) (ht : (T:ℝ) ≤ E^8001) (hh : high A κ (cutoff E))
    {u v : ℤ} (hu : |(u:ℝ)| ≤ T) (hv : |(v:ℝ)| ≤ T) (hz : u*v ≠ 0)
    (j m : ℤ) (hm : |(m:ℝ)| ≤ B*T*E^60) (J : ℕ) (c : ℝ) :
    ‖∑ i ∈ range J, turnZ (slope A B T κ u v j m*i+c)‖ ≤ 10*A*B*T/E^50000 := by
  have h : 0 < E := by linarith
  unfold cutoff at hh
  have hq : 6*u*v ≠ 0 := by rw [mul_assoc];exact mul_ne_zero (by decide) hz
  have h₁ := shifts he ht hu hv
  have h₂ := perturb ha hb hp he ht hm
  have h₃ : 0 < E^50000 := by positivity
  generalize E^50000 = H at hh h₁ h₂ h₃ ⊢
  have hg := @AuxNiceness.C3.Cost.Mid.gap A κ (6*u*v) H ((B*T:ℕ):ℝ) ((m:ℝ)/(4*A*B^2)) hh ha (by positivity) hq h₁ h₂ j (B*T) rfl
  apply (separated (by positivity) hg J c).trans_eq
  rw [Nat.cast_mul,div_div_eq_mul_div];ring

theorem packet {ι : Type} (S : Finset ι) (a f : ι → ℂ) {R C D : ℝ}
    (hr : 0 ≤ R) (hc : 0 ≤ C) (hd : 0 ≤ D)
    (hn : (S.card:ℝ) ≤ D^2) (h : ∑ i ∈ S, ‖a i‖^2 ≤ C^2)
    (hf : ∀ i ∈ S, ‖f i‖ ≤ R) : ‖∑ i ∈ S, a i*f i‖ ≤ D*C*R := by
  have e := sum_mul_sq_le_sq_mul_sq S (fun _ => (1:ℝ)) (fun i => ‖a i‖)
  simp only [one_pow,one_mul,sum_const,nsmul_eq_mul,mul_one] at e
  have h' : ∑ i ∈ S, ‖a i‖ ≤ D*C := by
    apply le_of_sq_le_sq _ (by positivity)
    rw [mul_pow]
    exact e.trans (mul_le_mul hn h (by positivity) (by positivity))
  apply (norm_sum_le _ _).trans
  apply le_trans _ (mul_le_mul_of_nonneg_right h' hr)
  rw [sum_mul]
  apply sum_le_sum
  intro i hi
  rw [norm_mul]
  exact mul_le_mul_of_nonneg_left (hf i hi) (norm_nonneg _)

end Mid
end Cost
end
end AuxNiceness.C3

/- PacketM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

theorem budget {E : ℝ} (he : 2 ≤ E) {T : ℕ} (ht : (T:ℝ) ≤ E^8001) (A B : ℕ) (C : ℝ) :
    0 ≤ C →
    2*B*T*E^30*C*(10*A*B*T/E^50000) ≤ 20*C*(A*B^2)/E^33968 := by
  intro hc
  have hp : 0 < E := by linarith
  have hx := pow_le_pow_left₀ (by positivity) ht 2
  rw [← pow_mul] at hx
  have eq : E^50000 = E^(8001*2)*E^30*E^33968 := by rw [← pow_add,← pow_add]
  rw [eq,← mul_div_assoc,div_le_div_iff₀ (by positivity) (by positivity)]
  linarith only [mul_le_mul_of_nonneg_right hx
    (by positivity : 0 ≤ 20*C*A*(B:ℝ)^2*E^30*E^33968)]

set_option linter.constructorNameAsVariable false in
theorem linear_packet {ι : Type} {A B T : ℕ} {κ u v : ℤ} {E C : ℝ}
    (ha : 0 < A) (hb : 0 < B) (hp : 0 < T) (he : 2 ≤ E) (ht : (T:ℝ) ≤ E^8001)
    (hh : high A κ (cutoff E)) (hu : |(u:ℝ)| ≤ T) (hv : |(v:ℝ)| ≤ T) (hz : u*v ≠ 0)
    (S : Finset ι) (j m : ι → ℤ) (a : ι → ℂ) (c : ι → ℝ)
    (hm : ∀ i ∈ S, |(m i:ℝ)| ≤ B*T*E^60)
    (hn : (S.card:ℝ) ≤ (2*B*T*E^30)^2) (hc : 0 ≤ C) (h : ∑ i ∈ S, ‖a i‖^2 ≤ C^2)
    (J : ℕ) :
    ‖∑ i ∈ S, a i * ∑ n ∈ range J, turnZ (slope A B T κ u v (j i) (m i)*n+c i)‖ ≤
      20*C*(A*B^2)/E^33968 := by
  have ep : 0 < E := by linarith
  apply le_trans _ (budget he ht A B C hc)
  apply packet S a _ (by positivity) hc (by positivity) hn h
  intro i hi
  exact linear (κ:=κ) (u:=u) (v:=v) (E:=E) ha hb hp he ht hh hu hv hz _ _ (hm i hi) J (c i)

end Mid
end Cost
end
end AuxNiceness.C3

/- CubicM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

variable {N B T J L : ℕ}

theorem upper_mode (hn : 0 < N) (ht : 0 < T) (hl : 0 < L) (hj : J ≤ N)
    (hd : 6*L^3 ≤ N) (he : 12*T*L^13 ≤ N) {l : ℝ} (hi : 1 ≤ |l|)
    (hu : 4*|l| *L^10 ≤ N) (a c d : ℝ) :
    phaseW J (l/((N:ℝ)^2*T)) a c d ≤ 11*N/(L:ℝ) := by
  let D := N/(6*L^3)
  have hD : D*(6*L^3) ≤ N := Nat.div_mul_le_self _ _
  have hD' : N ≤ 2*(D*(6*L^3)) := by
    have h : 1 ≤ D := (Nat.le_div_iff_mul_le (by positivity : 0 < 6*L^3)).mpr (by simpa)
    have hw := Nat.mul_le_mul_right (6*L^3) h
    have hv : N < (D+1)*(6*L^3) := (Nat.div_lt_iff_lt_mul (by positivity : 0 < 6*L^3)).mp (Nat.lt_succ_self D)
    rw [Nat.add_mul] at hv
    omega
  have p : (D:ℝ)*(6*L^3) ≤ N := by exact_mod_cast hD
  have q : (N:ℝ) ≤ 2*(D*(6*L^3)) := by exact_mod_cast hD'
  apply phase_abs
  intro x y z
  apply cubic_interval (D:=D) (E:=2*T*L^7) hn hl hj
  · rwa [show 6*D*L^3=D*(6*L^3) by ring]
  · rwa [show 6*(2*T*L^7)*(L^2)^3=12*T*L^13 by ring]
  · rw [abs_div,abs_of_pos (by positivity : 0 < (N:ℝ)^2*T)]
    push_cast
    field_simp
    linarith only [q, mul_le_mul_of_nonneg_right hi (by positivity : 0 ≤ (D:ℝ)*L^3)]
  rw [abs_div,abs_of_pos (by positivity : 0 < (N:ℝ)^2*T)]
  push_cast
  field_simp
  linarith only [mul_le_mul p hu (by positivity) (by positivity)]

theorem lower_mode (hn : 0 < N) (hb : 0 < B) (ht : 0 < T) (hl : 0 < L) (hj : J ≤ N)
    (hd : 6*(B*L^4)*L^3 ≤ N) (he : 6*(L^2)^3 ≤ N)
    {k l : ℝ} (hi : 1 ≤ |k|) (hs : 2*|l| *B ≤ (N:ℝ)*T)
    (hu : 24*|k| *L^10 ≤ N) (a c d : ℝ) :
    phaseW J (k/((N:ℝ)*B)+l/((N:ℝ)^2*T)) a c d ≤ 11*N/(L:ℝ) := by
  let w := l*B/((N:ℝ)*T)
  have hw : |w| ≤ 1/2 := by
    unfold w
    rw [abs_div,abs_mul,abs_of_pos (by positivity : (0:ℝ)<B),
      abs_of_pos (by positivity : 0 < (N:ℝ)*T),div_le_div_iff₀ (by positivity) (by positivity)]
    linarith
  have h₁ : 1 ≤ 2*|k+w| := by
    have e := abs_add_le (k+w) (-w)
    rw [add_neg_cancel_right,abs_neg] at e
    linarith
  have h₂ : |k+w| ≤ 2*|k| := by linarith [abs_add_le k w]
  rw [show k/((N:ℝ)*B)+l/((N:ℝ)^2*T) = (k+w)/(N*B) by unfold w;field_simp]
  apply phase_abs
  intro x y z
  apply cubic_interval (D:=B*L^4) (E:=1) hn hl hj hd (by simpa)
  · rw [abs_div,abs_of_pos (by positivity : 0 < (N:ℝ)*B)]
    push_cast
    field_simp
    linarith
  rw [abs_div,abs_of_pos (by positivity : 0 < (N:ℝ)*B)]
  push_cast
  field_simp
  linarith only [hu,mul_le_mul_of_nonneg_right h₂ (by positivity : 0 ≤ (L:ℝ)^10)]

theorem square_mode (hn : 0 < N) (hb : 0 < B) (hl : 0 < L) (hj : J ≤ N)
    (hd : 6*(B*L^2)*L^3 ≤ N) {a : ℝ} (hi : 1 ≤ |a|) (hu : 4*|a| *L^4 ≤ N)
    (c d : ℝ) : phaseW J 0 (a/((N:ℝ)*B)) c d ≤ 8*N/(L:ℝ) := by
  apply phase_quad
  intro x y
  simp only [phaseW,zero_mul,zero_add]
  apply quad_interval hn hl hj hd
  · rw [abs_div,abs_of_pos (by positivity : 0 < (N:ℝ)*B)]
    push_cast
    field_simp
    linarith
  rw [abs_div,abs_of_pos (by positivity : 0 < (N:ℝ)*B)]
  push_cast
  field_simp
  linarith

end Mid
end Cost
end
end AuxNiceness.C3

/- ScaleM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

structure Room (N B T V W : ℕ) : Prop where
  bp : 0 < B
  tp : 0 < T
  vp : 0 < V
  wp : 24 ≤ W
  b : B ≤ V^2
  t : T ≤ W
  room : V^65 * W^15 ≤ N

variable {N B T V W : ℕ}

theorem dyadic {n g : ℕ} (hn : 100000 ≤ n) (hg : 100*g ≤ 3*n)
    (ht : 0 < T) (ht' : T ≤ 2^(n/2000)) :
    Room (2^n) (2^g) T (2^((g+1)/2)) (2^(n/2000)) := by
  refine ⟨by positivity,ht,by positivity,?_,?_,ht',?_⟩
  · exact le_trans (by decide : 24 ≤ (2:ℕ)^5) (Nat.pow_le_pow_right (by decide) (by omega))
  · rw [← pow_mul];exact Nat.pow_le_pow_right (by decide) (by omega)
  rw [← pow_mul,← pow_mul,← pow_add]
  exact Nat.pow_le_pow_right (by decide) (by omega)

theorem Room.fit (h : Room N B T V W) {i j : ℕ} (hi : i ≤ 65) (hj : j ≤ 15) :
    V^i*W^j ≤ N := Nat.le_trans (Nat.mul_le_mul (Nat.pow_le_pow_right h.vp hi)
      (Nat.pow_le_pow_right (by have := h.wp;omega) hj)) h.room

theorem Room.realfit (h : Room N B T V W) {i j : ℕ} (hi : i ≤ 65) (hj : j ≤ 15) :
    (V:ℝ)^i*W^j ≤ N := by exact_mod_cast h.fit hi hj

theorem Room.np (h : Room N B T V W) : 0 < N := by change 1 ≤ N;simpa using h.fit (i:=0) (j:=0) (by decide) (by decide)

theorem Room.lower (h : Room N B T V W) {J : ℕ} (hj : J ≤ N) {k l : ℝ}
    (hi : 1 ≤ |k|) (hk : |k| ≤ (V:ℝ)^2*W) (hl : |l| ≤ (V:ℝ)^2*W) (a c d : ℝ) :
    phaseW J (k/((N:ℝ)*B)+l/((N:ℝ)^2*T)) a c d ≤ 11*N/((V^6*W:ℕ):ℝ) := by
  have vp := h.vp
  have wp : 0 < W := by have := h.wp;omega
  apply lower_mode h.np h.bp h.tp (by positivity) hj
  · apply le_trans _ (h.fit (i:=44) (j:=8) (by decide) (by decide))
    calc
      _ ≤ W*(V^2*(V^6*W)^4)*(V^6*W)^3 := by have := h.b;have := h.wp;gcongr;omega
      _ = _ := by ring
  · apply le_trans _ (h.fit (i:=36) (j:=7) (by decide) (by decide))
    calc
      _ ≤ W*((V^6*W)^2)^3 := by have := h.wp;gcongr;omega
      _ = _ := by ring
  · exact hi
  · apply le_trans _ (le_mul_of_one_le_right (Nat.cast_nonneg (α:=ℝ) N)
      (by exact_mod_cast (show 1 ≤ T from h.tp) : (1:ℝ) ≤ T))
    apply le_trans _ (h.realfit (i:=4) (j:=2) (by decide) (by decide))
    calc
      _ ≤ (W:ℝ)*(V^2*W)*V^2 := by
        have : (B:ℝ) ≤ (V:ℝ)^2 := by exact_mod_cast h.b
        have : (2:ℝ) ≤ W := by exact_mod_cast (show 2 ≤ W by have := h.wp;omega)
        gcongr
      _ = _ := by ring
  push_cast
  apply le_trans _ (h.realfit (i:=62) (j:=12) (by decide) (by decide))
  calc
    _ ≤ (W:ℝ)*(V^2*W)*(V^6*W)^10 := by
      have : (24:ℝ) ≤ W := by exact_mod_cast h.wp
      gcongr
    _ = _ := by ring

end Mid
end Cost
end
end AuxNiceness.C3

/- OtherM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N B T V W : ℕ}

theorem Room.upper (h : Room N B T V W) {J : ℕ} (hj : J ≤ N) {l : ℝ}
    (hi : 1 ≤ |l|) (hl : |l| ≤ (V:ℝ)^2*W) (a c d : ℝ) :
    phaseW J (l/((N:ℝ)^2*T)) a c d ≤ 11*N/((V^5*W:ℕ):ℝ) := by
  have vp := h.vp
  have wp : 0 < W := by have := h.wp;omega
  apply upper_mode h.np h.tp (by positivity) hj
  · apply le_trans _ (h.fit (i:=15) (j:=4) (by decide) (by decide))
    calc
      _ ≤ W*(V^5*W)^3 := by have := h.wp;gcongr;omega
      _ = _ := by ring
  · apply le_trans _ h.room
    calc
      _ ≤ W*W*(V^5*W)^13 := by have := h.wp;have := h.t;gcongr;omega
      _ = _ := by ring
  · exact hi
  push_cast
  apply le_trans _ (h.realfit (i:=52) (j:=12) (by decide) (by decide))
  calc
    _ ≤ (W:ℝ)*(V^2*W)*(V^5*W)^10 := by
      have : (4:ℝ) ≤ W := by exact_mod_cast (show 4 ≤ W by have := h.wp;omega)
      gcongr
    _ = _ := by ring

theorem Room.square (h : Room N B T V W) {J : ℕ} (hj : J ≤ N) {a : ℝ}
    (hi : 1 ≤ |a|) (hl : |a| ≤ (V:ℝ)^4*W) (c d : ℝ) :
    phaseW J 0 (a/((N:ℝ)*B)) c d ≤ 11*N/((V^4*W:ℕ):ℝ) := by
  have vp := h.vp
  have wp : 0 < W := by have := h.wp;omega
  apply le_trans (b:=8*N/((V^4*W:ℕ):ℝ)) _ (by gcongr;norm_num)
  apply square_mode h.np h.bp (by positivity) hj
  · apply le_trans _ (h.fit (i:=22) (j:=6) (by decide) (by decide))
    calc
      _ ≤ W*(V^2*(V^4*W)^2)*(V^4*W)^3 := by have := h.wp;have := h.b;gcongr;omega
      _ = _ := by ring
  · exact hi
  push_cast
  apply le_trans _ (h.realfit (i:=20) (j:=6) (by decide) (by decide))
  calc
    _ ≤ (W:ℝ)*(V^4*W)*(V^4*W)^4 := by
      have : (4:ℝ) ≤ W := by exact_mod_cast (show 4 ≤ W by have := h.wp;omega)
      gcongr
    _ = _ := by ring

theorem slack {n : ℕ} {E : ℝ} (hn : 100000 ≤ n) (he : 2 ≤ E)
    (h : E^1000000000 ≤ (2:ℝ)^n) : E^100000 ≤ (2:ℝ)^(n/2000) := by
  have ep : 0 < E := by linarith
  apply le_of_pow_le_pow_left₀ (n:=10000) (by positivity) (by positivity)
  rw [← pow_mul,← pow_mul]
  exact h.trans (pow_le_pow_right₀ (by norm_num) (by omega))

theorem nonlinear_packet {ι : Type} {E C : ℝ} {r : ℕ}
    (he : 2 ≤ E) (hw : E^100000 ≤ (W:ℝ)) (hv : 0 < V) (hc : 0 ≤ C)
    (S : Finset ι) (a f : ι → ℂ)
    (hn : (S.card:ℝ) ≤ ((V:ℝ)^r*E^27000)^2) (h : ∑ i ∈ S, ‖a i‖^2 ≤ C^2)
    (hf : ∀ i ∈ S, ‖f i‖ ≤ 11*N/((V^r*W:ℕ):ℝ)) :
    ‖∑ i ∈ S, a i*f i‖ ≤ 11*C*N/E^73000 := by
  have hp : 0 < E := by linarith
  have wp : (0:ℝ) < W := lt_of_lt_of_le (by positivity) hw
  apply (packet S a f (by positivity) hc (by positivity) hn h hf).trans
  push_cast
  rw [← mul_div_assoc,div_le_div_iff₀ (by positivity) (by positivity)]
  have h' : E^27000 * E^73000 ≤ (W:ℝ) := by rw [← pow_add];exact hw
  linarith only [mul_le_mul_of_nonneg_left h' (by positivity : 0 ≤ 11*C*N*(V:ℝ)^r)]

end Mid
end Cost
end
end AuxNiceness.C3

/- ModesM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N B T V W : ℕ}

structure Mode where
  j : ℕ
  m : ℤ
  a : ℤ
  k : ℤ
  l : ℤ

def width (x : ℝ) := Icc (- (⌊x⌋ : ℤ)) ⌊x⌋

theorem width_mem {x : ℝ} {j : ℤ} : j ∈ width x ↔ |(j:ℝ)| ≤ x := by
  rw [width,mem_Icc,neg_le,Int.le_floor,Int.le_floor,Int.cast_neg,abs_le]
  constructor <;> rintro ⟨h,k⟩ <;> exact ⟨by linarith,k⟩

theorem width_card {x : ℝ} (hx : 1 ≤ x) : ((width x).card:ℝ) ≤ 3*x := by
  rw [width,Int.card_Icc,← Int.cast_natCast,Int.toNat_of_nonneg (by have := Int.floor_nonneg.mpr (by linarith : 0 ≤ x);omega)]
  push_cast
  linarith [Int.floor_le x]

theorem count (S : Finset Mode) {F G H K : Finset ℤ}
    (h : ∀ p ∈ S, p.j < B*T ∧ p.m ∈ F ∧ p.a ∈ G ∧ p.k ∈ H ∧ p.l ∈ K) :
    (S.card:ℝ) ≤ (B:ℝ)*T*(F.card*(G.card*(H.card*(K.card:ℝ)))) := by
  have h' : S.card ≤ (range (B*T) ×ˢ F ×ˢ G ×ˢ H ×ˢ K).card := by
    apply card_le_card_of_injOn (fun p => (p.j,p.m,p.a,p.k,p.l))
    · intro p hp
      simpa only [Finset.mem_coe,mem_product,mem_range] using h p hp
    rintro ⟨j,m,a,k,l⟩ _ ⟨j',m',a',k',l'⟩ _ e
    simpa using e
  simp only [card_product,card_range] at h'
  exact_mod_cast h'

def supported (B T : ℕ) (E : ℝ) (p : Mode) :=
  p.j < B*T ∧ |(p.m:ℝ)| ≤ B*T*E^60 ∧ |(p.a:ℝ)| ≤ B^2*E^16 ∧
    |(p.k:ℝ)| ≤ B*T*E^16 ∧ |(p.l:ℝ)| ≤ B*T*E^16

structure Scale (N B T V W : ℕ) (E : ℝ) extends Room N B T V W where
  large : 2 ≤ E
  time : (T:ℝ) ≤ E^8001
  slack : E^100000 ≤ (W:ℝ)

variable {E : ℝ}

theorem bounds {p : Mode} (hp : supported B T E p) :
    p.j < B*T ∧ p.m ∈ width (B*T*E^60) ∧ p.a ∈ width (B^2*E^16) ∧
      p.k ∈ width (B*T*E^16) ∧ p.l ∈ width (B*T*E^16) := by
  simpa only [width_mem,supported] using hp

theorem Scale.costs (h : Scale N B T V W E) :
    (B:ℝ)*T ≤ V^2*E^9000 ∧
    ((width (B*T*E^60)).card:ℝ) ≤ V^2*E^9000 ∧
    ((width (B^2*E^16)).card:ℝ) ≤ V^4*E^9000 ∧
    ((width (B*T*E^16)).card:ℝ) ≤ V^2*E^9000 ∧
    (B:ℝ)*T*E^16 ≤ V^2*W ∧ (B:ℝ)^2*E^16 ≤ V^4*W := by
  have e : 1 ≤ E := by linarith [h.large]
  have bp : (1:ℝ) ≤ B := by exact_mod_cast (show 1 ≤ B from h.bp)
  have tp : (1:ℝ) ≤ T := by exact_mod_cast (show 1 ≤ T from h.tp)
  have b : (B:ℝ) ≤ V^2 := by exact_mod_cast h.b
  have t := h.time
  have ep : 0 < E := by linarith
  have e' : (3:ℝ) ≤ E^2 := by nlinarith [h.large]
  have x : (B:ℝ)*T*E^60 ≤ V^2*E^8061 := by
    rw [show E^8061 = E^8001 * E^60 by rw [← pow_add],← mul_assoc]
    gcongr
  have y : (B:ℝ)*T*E^16 ≤ V^2*E^8061 := by
    exact (mul_le_mul_of_nonneg_left (pow_le_pow_right₀ e (by decide : 16 ≤ 60)) (by positivity)).trans x
  have z : (B:ℝ)^2*E^16 ≤ V^4*E^8061 := by
    rw [show (V:ℝ)^4=(V^2)^2 by ring]
    exact mul_le_mul (pow_le_pow_left₀ (by positivity) b 2) (pow_le_pow_right₀ e (by decide)) (by positivity) (by positivity)
  have w : E^8061 ≤ (W:ℝ) := (pow_le_pow_right₀ e (by decide : 8061 ≤ 100000)).trans h.slack
  have aux {x y : ℝ} (hx : 1 ≤ x) (hy : 0 ≤ y) (hh : x ≤ y*E^8061) :
      ((width x).card:ℝ) ≤ y*E^9000 := by
    apply (width_card hx).trans
    apply (mul_le_mul e' hh (by linarith) (by positivity)).trans
    rw [mul_left_comm,← pow_add]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ e (by decide)) hy
  refine ⟨?_,aux ?_ (by positivity) x,aux ?_ (by positivity) z,aux ?_ (by positivity) y,
    y.trans (by gcongr),z.trans (by gcongr)⟩
  · exact mul_le_mul b (t.trans (pow_le_pow_right₀ e (by decide))) (by positivity) (by positivity)
  all_goals first | exact one_le_mul_of_one_le_of_one_le (one_le_mul_of_one_le_of_one_le bp tp) (one_le_pow₀ e)
                  | exact one_le_mul_of_one_le_of_one_le (one_le_pow₀ bp) (one_le_pow₀ e)

end Mid
end Cost
end
end AuxNiceness.C3

/- FreqM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N B T V W : ℕ}
variable {E C : ℝ}
def sumMode (N B T J : ℕ) (p : Mode) (c d : ℝ) :=
  ∑ i ∈ range J, turnZ (((p.k:ℝ)/(N*B)+p.l/((N:ℝ)^2*T))*i^3+
    p.a/((N:ℝ)*B)*i^2+c*i+d)

theorem one_abs {j : ℤ} (hj : j ≠ 0) : 1 ≤ |(j:ℝ)| := by
  exact_mod_cast (show (1:ℤ) ≤ |j| by rcases le_total 0 j with h|h;rw [abs_of_nonneg h];omega;rw [abs_of_nonpos h];omega)


theorem low_packet (h : Scale N B T V W E) {J : ℕ} (hj : J ≤ N)
    (S : Finset Mode) (hs : ∀ p ∈ S, supported B T E p)
    (hz : ∀ p ∈ S, p.k ≠ 0)
    (f : Mode → ℂ) (c d : Mode → ℝ) (hc : 0 ≤ C) (hf : ∑ p ∈ S, ‖f p‖^2 ≤ C^2) :
    ‖∑ p ∈ S, f p * sumMode N B T J p (c p) (d p)‖ ≤ 11*C*N/E^73000 := by
  have ep : 0 < E := by linarith [h.large]
  obtain ⟨hj',hm,ha,hk,hk',ha'⟩ := h.costs
  apply nonlinear_packet (r:=6) h.large h.slack h.vp hc S f _ _ hf
  · intro p hp
    obtain ⟨_,_,a,k,l⟩ := hs p hp
    exact h.lower hj (one_abs (hz p hp)) (k.trans hk') (l.trans hk') _ _ _
  have hx := count (B:=B) (T:=T) (F:=width (B*T*E^60)) (G:=width (B^2*E^16))
    (H:=width (B*T*E^16)) (K:=width (B*T*E^16)) S (by
      intro p hp
      obtain ⟨j,m,a,k,l⟩ := bounds (hs p hp)
      exact ⟨j,m,a,k,l⟩)
  
  apply hx.trans
  calc
    _ ≤ ((V:ℝ)^2*E^9000)*(V^2*E^9000*(V^4*E^9000*(V^2*E^9000*(V^2*E^9000)))) := by
      exact mul_le_mul hj' (mul_le_mul hm (mul_le_mul ha (mul_le_mul hk hk (by positivity) (by positivity)) (by positivity) (by positivity)) (by positivity) (by positivity)) (by positivity) (by positivity)
    _ = (V:ℝ)^12*E^45000 := by ring
    _ ≤ (V:ℝ)^12*E^54000 := by
      exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by linarith [h.large] : 1 ≤ E) (by decide)) (by positivity)
    _ = _ := by ring

theorem high_packet (h : Scale N B T V W E) {J : ℕ} (hj : J ≤ N)
    (S : Finset Mode) (hs : ∀ p ∈ S, supported B T E p)
    (hz : ∀ p ∈ S, p.k = 0 ∧ p.l ≠ 0)
    (f : Mode → ℂ) (c d : Mode → ℝ) (hc : 0 ≤ C) (hf : ∑ p ∈ S, ‖f p‖^2 ≤ C^2) :
    ‖∑ p ∈ S, f p * sumMode N B T J p (c p) (d p)‖ ≤ 11*C*N/E^73000 := by
  have ep : 0 < E := by linarith [h.large]
  obtain ⟨hj',hm,ha,hk,hk',ha'⟩ := h.costs
  apply nonlinear_packet (r:=5) h.large h.slack h.vp hc S f _ _ hf
  · intro p hp
    obtain ⟨_,_,a,k,l⟩ := hs p hp
    obtain ⟨e,hi⟩ := hz p hp
    simp only [sumMode,e,Int.cast_zero,zero_div,zero_add]
    exact h.upper hj (one_abs hi) (l.trans hk') _ _ _
  have hx := count (B:=B) (T:=T) (F:=width (B*T*E^60)) (G:=width (B^2*E^16))
    (H:=({0} : Finset ℤ)) (K:=width (B*T*E^16)) S (by
      intro p hp
      obtain ⟨j,m,a,k,l⟩ := bounds (hs p hp)
      exact ⟨j,m,a,mem_singleton.mpr (hz p hp).1,l⟩)
  simp only [card_singleton,Nat.cast_one,one_mul] at hx
  apply hx.trans
  calc
    _ ≤ ((V:ℝ)^2*E^9000)*(V^2*E^9000*(V^4*E^9000*(V^2*E^9000))) := by
      exact mul_le_mul hj' (mul_le_mul hm (mul_le_mul ha hk (by positivity) (by positivity)) (by positivity) (by positivity)) (by positivity) (by positivity)
    _ = (V:ℝ)^10*E^36000 := by ring
    _ ≤ (V:ℝ)^10*E^54000 := by
      exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by linarith [h.large] : 1 ≤ E) (by decide)) (by positivity)
    _ = _ := by ring

theorem quad_packet (h : Scale N B T V W E) {J : ℕ} (hj : J ≤ N)
    (S : Finset Mode) (hs : ∀ p ∈ S, supported B T E p)
    (hz : ∀ p ∈ S, p.k = 0 ∧ p.l = 0 ∧ p.a ≠ 0)
    (f : Mode → ℂ) (c d : Mode → ℝ) (hc : 0 ≤ C) (hf : ∑ p ∈ S, ‖f p‖^2 ≤ C^2) :
    ‖∑ p ∈ S, f p * sumMode N B T J p (c p) (d p)‖ ≤ 11*C*N/E^73000 := by
  have ep : 0 < E := by linarith [h.large]
  obtain ⟨hj',hm,ha,hk,hk',ha'⟩ := h.costs
  apply nonlinear_packet (r:=4) h.large h.slack h.vp hc S f _ _ hf
  · intro p hp
    obtain ⟨_,_,a,k,l⟩ := hs p hp
    obtain ⟨e,g,hi⟩ := hz p hp
    have hh := h.square hj (one_abs hi) (a.trans ha') (c p) (d p)
    simpa only [sumMode,phaseW,e,g,Int.cast_zero,zero_div,zero_add] using hh
  have hx := count (B:=B) (T:=T) (F:=width (B*T*E^60)) (G:=width (B^2*E^16))
    (H:=({0} : Finset ℤ)) (K:=({0} : Finset ℤ)) S (by
      intro p hp
      obtain ⟨j,m,a,k,l⟩ := bounds (hs p hp)
      exact ⟨j,m,a,mem_singleton.mpr (hz p hp).1,mem_singleton.mpr (hz p hp).2.1⟩)
  simp only [card_singleton,Nat.cast_one,mul_one] at hx
  apply hx.trans
  calc
    _ ≤ ((V:ℝ)^2*E^9000)*(V^2*E^9000*(V^4*E^9000)) := by
      exact mul_le_mul hj' (mul_le_mul hm ha (by positivity) (by positivity)) (by positivity) (by positivity)
    _ = (V:ℝ)^8*E^27000 := by ring
    _ ≤ (V:ℝ)^8*E^54000 := by
      exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by linarith [h.large] : 1 ≤ E) (by decide)) (by positivity)
    _ = _ := by ring

end Mid
end Cost
end
end AuxNiceness.C3

/- GatherM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N B T V W : ℕ}

variable {A : ℕ} {E C : ℝ}

theorem Scale.of_band {n g : ℕ} (hn : 100000 ≤ n) (hg : 100*g ≤ 3*n)
    (he : 2 ≤ E) (he' : E^1000000000 ≤ (2:ℝ)^n) (ht : 0 < T) (ht' : (T:ℝ) ≤ E^8001) :
    Scale (2^n) (2^g) T (2^((g+1)/2)) (2^(n/2000)) E := by
  have hw := Mid.slack hn he he'
  have ht'' := ht'.trans ((pow_le_pow_right₀ (by linarith : 1 ≤ E) (by decide : 8001 ≤ 100000)).trans hw)
  exact ⟨dyadic hn hg ht (by exact_mod_cast ht''),he,ht',by exact_mod_cast hw⟩

theorem flat_count (h : Scale N B T V W E) (S : Finset Mode)
    (hs : ∀ p ∈ S, supported B T E p)
    (hz : ∀ p ∈ S, p.k=0 ∧ p.l=0 ∧ p.a=0) :
    (S.card:ℝ) ≤ (2*B*T*E^30)^2 := by
  have hx := count (B:=B) (T:=T) (F:=width (B*T*E^60)) (G:={0}) (H:={0}) (K:={0}) S (by
    intro p hp
    obtain ⟨j,m,_⟩ := bounds (hs p hp)
    obtain ⟨k,l,a⟩ := hz p hp
    exact ⟨j,m,by simp [a],by simp [k],by simp [l]⟩)
  simp only [card_singleton,Nat.cast_one,mul_one] at hx
  have bp : (1:ℝ) ≤ B := by exact_mod_cast (show 1 ≤ B from h.bp)
  have tp : (1:ℝ) ≤ T := by exact_mod_cast (show 1 ≤ T from h.tp)
  have ep : (1:ℝ) ≤ E := by linarith [h.large]
  have hw := width_card (one_le_mul_of_one_le_of_one_le
    (one_le_mul_of_one_le_of_one_le bp tp) (one_le_pow₀ ep (n:=60)))
  apply hx.trans
  apply (mul_le_mul_of_nonneg_left hw (by positivity : 0 ≤ (B:ℝ)*T)).trans
  linarith only [show (0:ℝ) ≤ (B:ℝ)^2*T^2*E^60 by positivity]

theorem split_sum (S : Finset Mode) (P : Mode → Prop) (F : Mode → ℂ) (X Y : ℝ)
    (l : ∀ U ⊆ S, (∀ p ∈ U, P p) → ‖∑ p ∈ U, F p‖ ≤ X)
    (r : ∀ U ⊆ S, (∀ p ∈ U, ¬ P p) → ‖∑ p ∈ U, F p‖ ≤ Y) :
    ‖∑ p ∈ S, F p‖ ≤ X+Y := by
  rw [← sum_filter_add_sum_filter_not S P]
  exact (norm_add_le _ _).trans (add_le_add
    (l _ (filter_subset _ _) (fun _ hp => (mem_filter.mp hp).2))
    (r _ (filter_subset _ _) (fun _ hp => (mem_filter.mp hp).2)))

theorem triple (C N E R : ℝ) : 11*C*N/E+(11*C*N/E+(11*C*N/E+R)) ≤ 33*C*N/E+R := by apply le_of_eq;ring

theorem gather (S : Finset Mode) (F : Mode → ℂ) (X R : ℝ)
    (a : ∀ U ⊆ S, (∀ p ∈ U, p.k ≠ 0) → ‖∑ p ∈ U, F p‖ ≤ X)
    (b : ∀ U ⊆ S, (∀ p ∈ U, p.k=0 ∧ p.l ≠ 0) → ‖∑ p ∈ U, F p‖ ≤ X)
    (c : ∀ U ⊆ S, (∀ p ∈ U, p.k=0 ∧ p.l=0 ∧ p.a ≠ 0) → ‖∑ p ∈ U, F p‖ ≤ X)
    (d : ∀ U ⊆ S, (∀ p ∈ U, p.k=0 ∧ p.l=0 ∧ p.a=0) → ‖∑ p ∈ U, F p‖ ≤ R) :
    ‖∑ p ∈ S, F p‖ ≤ X+(X+(X+R)) := by
  refine split_sum S (fun p => p.k ≠ 0) F _ _ a ?_
  intro U hu hk
  simp only [not_not] at hk
  refine split_sum U (fun p => p.l ≠ 0) F _ _ ?_ ?_
  · intro L hl hz
    exact b L (hl.trans hu) (fun p hp => ⟨hk p (hl hp),hz p hp⟩)
  intro L hl hz
  simp only [not_not] at hz
  refine split_sum L (fun p => p.a ≠ 0) F _ _ ?_ ?_
  · intro Q hq ha
    exact c Q ((hq.trans hl).trans hu) (fun p hp => ⟨hk p (hl (hq hp)),hz p (hq hp),ha p hp⟩)
  intro Q hq ha
  simp only [not_not] at ha
  exact d Q ((hq.trans hl).trans hu) (fun p hp => ⟨hk p (hl (hq hp)),hz p (hq hp),ha p hp⟩)
end Mid
end Cost
end
end AuxNiceness.C3

/- FinalM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N B T V W : ℕ}

variable {A : ℕ} {E C : ℝ}
set_option linter.constructorNameAsVariable false in
theorem combined (h : Scale N B T V W E) {J : ℕ} (hj : J ≤ N)
    (S : Finset Mode) (hs : ∀ p ∈ S, supported B T E p) (f : Mode → ℂ)
    (c d : Mode → ℝ) (hc : 0 ≤ C) (hf : ∑ p ∈ S, ‖f p‖^2 ≤ C^2) {R : ℝ}
    (flat : ∀ U ⊆ S, (∀ p ∈ U, p.k=0 ∧ p.l=0 ∧ p.a=0) →
      ‖∑ p ∈ U, f p * ∑ i ∈ range J, turnZ (c p*i+d p)‖ ≤ R) :
    ‖∑ p ∈ S, f p * sumMode N B T J p (c p) (d p)‖ ≤ 33*C*N/E^73000 + R := by
  have hh (U) (hu : U ⊆ S) : ∑ p ∈ U, ‖f p‖^2 ≤ C^2 :=
    (sum_le_sum_of_subset_of_nonneg hu (fun _ _ _ => sq_nonneg _)).trans hf
  refine le_trans (b:=(11*C*N/E^73000)+((11*C*N/E^73000)+((11*C*N/E^73000)+R))) ?_ (triple C N (E^73000) R)
  refine gather S (fun p => f p * sumMode N B T J p (c p) (d p)) (11*C*N/E^73000) R ?_ ?_ ?_ ?_
  · intro U hu hz
    exact low_packet h hj U (fun p hp => hs p (hu hp)) hz f c d hc (hh U hu)
  · intro U hu hz
    exact high_packet h hj U (fun p hp => hs p (hu hp)) hz f c d hc (hh U hu)
  · intro U hu hz
    exact quad_packet h hj U (fun p hp => hs p (hu hp)) hz f c d hc (hh U hu)
  intro U hu hz
  have eq : (∑ p ∈ U, f p * sumMode N B T J p (c p) (d p)) =
      ∑ p ∈ U, f p * ∑ i ∈ range J, turnZ (c p*i+d p) := by
    refine sum_congr rfl ?_
    intro p hp
    obtain ⟨k,l,a⟩ := hz p hp
    simp only [sumMode,k,l,a,Int.cast_zero,zero_div,zero_add,zero_mul]
  rw [eq]
  exact flat U hu hz
end Mid
end Cost
end
end AuxNiceness.C3

/- PlainM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N B T V W : ℕ}

variable {E : ℝ}

def plain (N B T : ℕ) (p : Mode) : ℝ := p.j/((B*T:ℕ):ℝ) + p.m/(4*(N:ℝ))

theorem plain_line (h : Scale N B T V W E) (p : Mode) (hp : supported B T E p)
    (hj : p.j ≠ 0) (J : ℕ) (d : ℝ) :
    ‖∑ i ∈ range J, turnZ (plain N B T p*i+d)‖ ≤ 10*(B:ℝ)*T := by
  let D := B*T
  have hn := h.np
  have hd : 0 < D := Nat.mul_pos h.bp h.tp
  have wp : 0 < W := by have := h.wp;omega
  have ep : 1 ≤ E := by linarith [h.large]
  have he : E^60 ≤ (W:ℝ) := (pow_le_pow_right₀ ep (by decide : 60 ≤ 100000)).trans h.slack
  have hD : (D:ℝ) ≤ V^2*W := by
    unfold D;rw [Nat.cast_mul]
    exact mul_le_mul (by exact_mod_cast h.b) (by exact_mod_cast h.t) (by positivity) (by positivity)
  have small : |(p.m:ℝ)| *D ≤ N := by
    have hm : |(p.m:ℝ)| ≤ D*E^60 := by simpa [D] using hp.2.1
    apply le_trans _ (h.realfit (i:=4) (j:=3) (by decide) (by decide))
    apply (mul_le_mul (hm.trans (mul_le_mul hD he (by positivity) (by positivity))) hD
      (by positivity) (by positivity)).trans_eq
    ring
  have he' : |(p.m:ℝ)/(4*N)| ≤ 1/(2*D) := by
    rw [abs_div,abs_of_pos (by positivity : 0 < (4:ℝ)*N),div_le_div_iff₀ (by positivity) (by positivity)]
    linarith
  have hg (z : ℤ) : 1/(2*(D:ℝ)) ≤ |plain N B T p - z| := by
    have e : 1 ≤ |(p.j:ℝ) - z*D| := by
      have ne : (p.j:ℤ)-z*D ≠ 0 := by
        have ht : (p.j:ℤ) < D := by exact_mod_cast hp.1
        rcases lt_or_ge z 1 with h'|h'
        · have := mul_nonpos_of_nonpos_of_nonneg (show z ≤ 0 by omega) (Int.natCast_nonneg D)
          omega
        have := le_mul_of_one_le_left (Int.natCast_nonneg D) h'
        omega
      simpa using one_abs ne
    have e' : 1/(D:ℝ) ≤ |(p.j:ℝ)/D-z| := by
      rw [show (p.j:ℝ)/D-z = (p.j-z*D)/D by field_simp,abs_div,abs_of_pos (by positivity : (0:ℝ)<D)]
      exact div_le_div_of_nonneg_right e (by positivity)
    have u := abs_sub (plain N B T p-z) ((p.m:ℝ)/(4*N))
    rw [show plain N B T p-z-(p.m:ℝ)/(4*N)=p.j/(D:ℝ)-z by unfold plain D;ring] at u
    linarith only [u,e',he',show 1/(D:ℝ)=2*(1/(2*D)) by ring]
  apply (separated (by positivity) hg J d).trans_eq
  rw [div_div_eq_mul_div,div_one]
  unfold D;push_cast;ring

end Mid
end Cost
end
end AuxNiceness.C3

/- WordsM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

def sq (P T n : ℕ) := n^2 / P % (T^2)
def low (P B T n : ℕ) := n^3 / P % (B*T)
def top (N B T n : ℕ) := (B*n^3) / (N^2) % (B*T)
def core (N B A n : ℕ) := n^3 / (N*B) % A

theorem block (x a b : ℕ) : x % (a*b) = x%a + a*(x/a%b) := by
  have h := Nat.mod_add_div (x/a) b
  have e := Nat.mod_add_div x (a*b)
  rw [← Nat.div_div_eq_div_mul] at e
  have u := Nat.mod_add_div x a
  have t := congrArg (fun y => x%a+a*y) h
  exact Nat.add_right_cancel (e.trans ((t.trans u).symm.trans (by ring)))

theorem words {P T N B A : ℕ} (ht : 0 < T) (hb : 0 < B)
    (hn : N=P*T) (ha : N=A*B^2) (n : ℕ) :
    low P B T n % T = n^3/P%T ∧ low P B T n / T = n^3/N%B ∧
    top N B T n % B = n^3/(N*B*A)%B ∧ top N B T n / B = n^3/N^2%T ∧
    core N B A n = n^3/P/(B*T)%A := by
  have hx : N^2 = B*(N*B*A) := by rw [ha];ring
  have hy : B*n^3 / N^2 = n^3/(N*B*A) := by
    conv_lhs => rw [hx,Nat.mul_div_mul_left _ _ hb]
  have hw (x a b : ℕ) (h : 0 < a) : x%(a*b)/a = x/a%b := by
    rw [block,Nat.add_mul_div_left _ _ h,Nat.div_eq_of_lt (Nat.mod_lt _ h),zero_add]
  unfold low top core
  rw [hy]
  refine ⟨Nat.mod_mod_of_dvd _ (dvd_mul_left _ _),?_,Nat.mod_mod_of_dvd _ (dvd_mul_right _ _),?_,?_⟩
  · rw [Nat.mul_comm B T,hw _ _ _ ht,Nat.div_div_eq_div_mul,hn]
  · rw [hw _ _ _ hb,Nat.div_div_eq_div_mul,← show N^2 = N*B*A*B by rw [hx];ring]
  rw [Nat.div_div_eq_div_mul,hn,show P*T*B=P*(B*T) by ring]

theorem decomposition {P T N B : ℕ} (hn : N=P*T) (A n : ℕ) :
    n^3 = n^3%P + P*low P B T n + N*B*core N B A n + N*B*A*(n^3/(N*B)/A) := by
  have h := Nat.mod_add_div (n^3) P
  have e := Nat.mod_add_div (n^3/P) (B*T)
  rw [Nat.div_div_eq_div_mul,show P*(B*T)=N*B by rw [hn];ring] at e
  unfold low core
  conv_rhs => rw [mul_assoc (N*B) A,add_assoc,← mul_add,Nat.mod_add_div]
  rw [← show P*(B*T)=N*B by rw [hn];ring] at e ⊢
  rw [mul_assoc P (B*T),add_assoc,← mul_add,e,h]

end Mid
end Cost
end
end AuxNiceness.C3

/- TwistM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

def raw (N B A : ℕ) (κ : ℤ) (n : ℝ) := (κ:ℝ)*n^3/(N*B*A)
def correction (B T A : ℕ) (κ : ℤ) (c : ℕ) := -(κ:ℝ)*c/(A*B*T)
def discrete (N B A : ℕ) (κ : ℤ) (n : ℕ) := turnZ ((κ:ℝ)*core N B A n/A)

theorem twist_error {P T N B A : ℕ} (hp : 0 < P) (ht : 0 < T) (hb : 0 < B)
    (ha : 0 < A) (hn : N=P*T) {κ : ℤ} (hk : 2*|(κ:ℝ)| ≤ A) (n : ℕ) :
    ‖discrete N B A κ n -
      turnZ (raw N B A κ n)*turnZ (correction B T A κ (low P B T n))‖ ≤ 8/((B:ℝ)*T) := by
  let y := n^3/(N*B)/A
  let r := n^3%P
  have h : (n:ℝ)^3 = r + (P:ℝ)*low P B T n + (N:ℝ)*B*core N B A n + (N:ℝ)*B*A*y := by
    exact_mod_cast decomposition hn A n
  have hN : (N:ℝ) = P*(T:ℝ) := by exact_mod_cast hn
  have he : raw N B A κ n + correction B T A κ (low P B T n) =
      (κ:ℝ)*core N B A n/A + (κ*(y:ℤ):ℤ) + (κ:ℝ)*r/(P*T*B*A) := by
    unfold raw correction
    rw [h,hN]
    push_cast
    field_simp
    ring
  have h' := turn_lip ((κ:ℝ)*core N B A n/A + (κ*(y:ℤ):ℤ))
    ((κ:ℝ)*core N B A n/A + (κ*(y:ℤ):ℤ) + (κ:ℝ)*r/(P*T*B*A))
  rw [discrete,← turn_add,he]
  rw [sub_add_cancel_left,abs_neg,turn_add,turn_int,mul_one] at h'
  apply h'.trans
  rw [abs_div,abs_mul,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) r),abs_of_pos (by positivity : 0 < (P:ℝ)*T*B*A),
    ← mul_div_assoc,div_le_div_iff₀ (by positivity) (by positivity)]
  have hr : (r:ℝ) ≤ P := by exact_mod_cast (Nat.mod_lt (n^3) hp).le
  linarith only [mul_le_mul_of_nonneg_right
    (mul_le_mul hk hr (by positivity) (by positivity)) (by positivity : 0 ≤ (B:ℝ)*T)]

theorem mixed_difference {P T N B A : ℕ} (hn : N=P*T) (hp : 0 < P) (ht : 0 < T)
    (ha : 0 < A) (hb : 0 < B) (κ u v : ℤ) (x : ℝ) :
    raw N B A κ (x+v+P*u) - raw N B A κ (x+v) - raw N B A κ (x+P*u) + raw N B A κ x =
      ((6*u*v:ℤ):ℝ)*κ/(A*((B*T:ℕ):ℝ))*x + 3*(κ:ℝ)*v*u*(v+P*u)/(T*B*A) := by
  unfold raw
  rw [hn]
  push_cast
  field_simp
  ring

end Mid
end Cost
end
end AuxNiceness.C3

/- ShearM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

def congruent (M : ℕ) (x y : ℝ) := ∃ z : ℤ, x=y+M*z

theorem vertical {P T B N : ℕ} (hp : 0 < P) (ht : 0 < T) (hn : N=P*T)
    (htb : T^2 ∣ B) (hpb : B*T^2 ∣ P)
    (n : ℕ) (u : ℤ) :
    let x := (n:ℝ)+P*u
    let r := ((n%(B*T):ℕ):ℝ)
    x/N=n/(N:ℝ)+u/T ∧
    congruent B (x^2/N) ((n:ℝ)^2/N+2*r*u/T) ∧
    congruent B (x^3/N) ((n:ℝ)^3/N+3*r^2*u/T) ∧
    congruent T (x^3/N^2) ((n:ℝ)^3/N^2+3*((n:ℝ)^2/N)*u/T+3*r*u^2/T^2) := by
  obtain ⟨D,hD⟩ := htb
  obtain ⟨Q,hQ⟩ := hpb
  let w := n/(B*T)
  let r := n%(B*T)
  have eq : (n:ℝ) = r+(B:ℝ)*T*w := by
    exact_mod_cast (show n = r+B*T*w from (Nat.mod_add_div n (B*T)).symm)
  have ep : (P:ℝ) = B*(T:ℝ)^2*Q := by exact_mod_cast hQ
  have eb : (B:ℝ) = T^2*(D:ℝ) := by exact_mod_cast hD
  dsimp only
  rw [hn,Nat.cast_mul]
  refine ⟨?_,⟨2*w*u+T*Q*u^2,?_⟩,
    ⟨3*(w:ℤ)*((n:ℤ)+r)*u+3*n*T*Q*u^2+P*T*Q*u^3,?_⟩,
    ⟨3*D*w*u^2+T*D*Q*u^3,?_⟩⟩
  · field_simp
  all_goals
    push_cast
    field_simp
    rw [eq,ep,eb]
    unfold r w
    ring

theorem horizontal (n v N : ℝ) (hn : 0 < N) :
    (n+v)^2/N = n^2/N+2*(n/N)*v+v^2/N ∧
    (n+v)^3/N = n^3/N+3*v*(n^2/N)+3*v^2*(n/N)+v^3/N ∧
    (n+v)^3/N^2 = n^3/N^2+3*(n/N)^2*v+(3*n*v^2+v^3)/N^2 := by
  constructor
  · field_simp;ring
  constructor <;> field_simp <;> ring

end Mid
end Cost
end
end AuxNiceness.C3

/- CenterM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

abbrev Test := ℕ → ℕ → ℕ → ℂ

def avg (B : ℕ) (f : ℕ → ℂ) := (∑ i ∈ range B, f i)/(B:ℂ)
def retainLow (B T : ℕ) (f : Test) : Test := fun s c h =>
  avg B (fun i => f s (c%T+T*i) h)
def retain (B T : ℕ) (f : Test) : Test := fun s c h =>
  avg B (fun i => retainLow B T f s c (B*(h/B)+i))
def lowPart (B T : ℕ) (f : Test) : Test := fun s c h => f s c h-retainLow B T f s c h
def topPart (B T : ℕ) (f : Test) : Test := fun s c h =>
  retainLow B T f s c h-retain B T f s c h

theorem split_test (B T : ℕ) (f : Test) (s c h : ℕ) :
    f s c h - retain B T f s c h = lowPart B T f s c h + topPart B T f s c h := by
  unfold lowPart topPart;ring

theorem avg_norm {B : ℕ} (f : ℕ → ℂ) (hf : ∀ i < B, ‖f i‖ ≤ 1) :
    ‖avg B f‖ ≤ 1 := by
  by_cases h : B=0
  · simp [avg,h]
  rw [avg,norm_div,Complex.norm_natCast,div_le_iff₀ (by positivity),one_mul]
  apply (norm_sum_le _ _).trans
  simpa using sum_le_sum (s:=range B) (fun i hi => hf i (mem_range.mp hi))

theorem avg_center {B : ℕ} (hb : 0 < B) (f : ℕ → ℂ) :
    ∑ i ∈ range B, (f i-avg B f) = 0 := by
  rw [sum_sub_distrib,sum_const,card_range,nsmul_eq_mul,avg,mul_div_cancel₀ _ (by exact_mod_cast hb.ne' : (B:ℂ) ≠ 0),sub_self]

theorem low_center {B T : ℕ} (hb : 0 < B) (f : Test) (s h r : ℕ) (hr : r < T) :
    ∑ i ∈ range B, lowPart B T f s (r+T*i) h = 0 := by
  simpa only [lowPart,retainLow,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hr]
    using avg_center hb (fun i => f s (r+T*i) h)

theorem top_center {B T : ℕ} (hb : 0 < B) (f : Test) (s c q : ℕ) :
    ∑ i ∈ range B, topPart B T f s c (B*q+i) = 0 := by
  have e (i) (hi : i ∈ range B) : (B*q+i)/B=q := by
    rw [Nat.add_comm,Nat.add_mul_div_left _ _ hb,Nat.div_eq_of_lt (mem_range.mp hi),zero_add]
  apply Eq.trans _ (avg_center hb (fun i => retainLow B T f s c (B*q+i)))
  apply sum_congr rfl
  intro i hi
  rw [topPart,retain,e i hi]

end Mid
end Cost
end
end AuxNiceness.C3

/- EndM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N B T V W : ℕ}

variable {A : ℕ} {E C : ℝ}

theorem twisted (h : Scale N B T V W E) {J : ℕ} (hj : J ≤ N)
    (ha : 0 < A) (hn : N=A*B^2) {κ u v : ℤ} (hh : high A κ (cutoff E))
    (hu : |(u:ℝ)| ≤ T) (hv : |(v:ℝ)| ≤ T) (hz : u*v ≠ 0)
    (S : Finset Mode) (hs : ∀ p ∈ S, supported B T E p) (f : Mode → ℂ)
    (d : Mode → ℝ) (hc : 0 ≤ C) (hf : ∑ p ∈ S, ‖f p‖^2 ≤ C^2) :
    ‖∑ p ∈ S, f p * sumMode N B T J p (slope A B T κ u v p.j p.m) (d p)‖ ≤
      33*C*N/E^73000 + 20*C*N/E^33968 := by
  refine combined h hj S hs f (fun p => slope A B T κ u v p.j p.m) d hc hf ?_
  intro U hU he
  have su (p) (hp : p ∈ U) := hs p (hU hp)
  have e : (N:ℝ) = A*(B:ℝ)^2 := by exact_mod_cast hn
  rw [e]
  exact linear_packet ha h.bp h.tp h.large h.time hh hu hv hz U
    (fun p => p.j) (fun p => p.m) f d (fun p hp => (su p hp).2.1)
    (flat_count h U su he) hc
    ((sum_le_sum_of_subset_of_nonneg hU (fun _ _ _ => sq_nonneg _)).trans hf) J

theorem plain_budget (h : Scale N B T V W E) (hc : 0 ≤ C) :
    2*B*T*E^30*C*(10*B*T) ≤ 20*C*N/E^73000 := by
  have ep : 1 ≤ E := by linarith [h.large]
  have wp : 0 < W := by have := h.wp;omega
  have e : E^73030 ≤ (W:ℝ) := (pow_le_pow_right₀ ep (by decide : 73030 ≤ 100000)).trans h.slack
  have b : (B:ℝ) ≤ V^2 := by exact_mod_cast h.b
  have t : (T:ℝ) ≤ W := by exact_mod_cast h.t
  have h' : (B:ℝ)^2*T^2*E^73030 ≤ N := by
    apply le_trans _ (h.realfit (i:=4) (j:=3) (by decide) (by decide))
    calc
      _ ≤ ((V:ℝ)^2)^2*W^2*W := by gcongr
      _ = _ := by ring
  rw [le_div_iff₀ (by positivity)]
  linarith only [mul_le_mul_of_nonneg_left h' (by positivity : 0 ≤ 20*C)]

theorem untwisted (h : Scale N B T V W E) {J : ℕ} (hj : J ≤ N)
    (S : Finset Mode) (hs : ∀ p ∈ S, supported B T E p)
    (hz : ∀ p ∈ S, p.k=0 → p.l=0 → p.a=0 → p.j ≠ 0)
    (f : Mode → ℂ) (d : Mode → ℝ) (hc : 0 ≤ C) (hf : ∑ p ∈ S, ‖f p‖^2 ≤ C^2) :
    ‖∑ p ∈ S, f p * sumMode N B T J p (plain N B T p) (d p)‖ ≤ 53*C*N/E^73000 := by
  have ep : 0 < E := by linarith [h.large]
  rw [show 53*C*N/E^73000=33*C*N/E^73000 + 20*C*N/E^73000 by ring]
  refine combined h hj S hs f (plain N B T) d hc hf ?_
  intro U hU he
  have su (p) (hp : p ∈ U) := hs p (hU hp)
  apply le_trans _ (plain_budget h hc)
  refine packet U f _ (by positivity) hc (by positivity) (flat_count h U su he)
    ((sum_le_sum_of_subset_of_nonneg hU (fun _ _ _ => sq_nonneg _)).trans hf) ?_
  intro p hp
  obtain ⟨k,l,a⟩ := he p hp
  exact plain_line h p (su p hp) (hz p (hU hp) k l a) J (d p)

end Mid
end Cost
end
end AuxNiceness.C3

/- IntervalM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid
variable {N B T V W : ℕ}

variable {A : ℕ} {E C : ℝ}

def intervalMode (N B T x y : ℕ) (p : Mode) (c d : ℝ) :=
  ∑ i ∈ Ico x y, turnZ (((p.k:ℝ)/(N*B)+p.l/((N:ℝ)^2*T))*i^3+
    p.a/((N:ℝ)*B)*i^2+c*i+d)

theorem interval {x y : ℕ} (hx : x ≤ y) (hy : y ≤ N) (S : Finset Mode)
    (f : Mode → ℂ) (c d : Mode → ℝ) {R : ℝ}
    (h : ∀ J ≤ N, ‖∑ p ∈ S, f p * sumMode N B T J p (c p) (d p)‖ ≤ R) :
    ‖∑ p ∈ S, f p * intervalMode N B T x y p (c p) (d p)‖ ≤ 2*R := by
  simp only [intervalMode,sum_Ico_eq_sub _ hx,mul_sub,sum_sub_distrib,two_mul]
  exact (norm_sub_le _ _).trans (add_le_add (h y hy) (h x (hx.trans hy)))

theorem twisted_interval (h : Scale N B T V W E) {x y : ℕ} (hx : x ≤ y) (hy : y ≤ N)
    (ha : 0 < A) (hn : N=A*B^2) {κ u v : ℤ} (hh : high A κ (cutoff E))
    (hu : |(u:ℝ)| ≤ T) (hv : |(v:ℝ)| ≤ T) (hz : u*v ≠ 0)
    (S : Finset Mode) (hs : ∀ p ∈ S, supported B T E p) (f : Mode → ℂ)
    (d : Mode → ℝ) (hc : 0 ≤ C) (hf : ∑ p ∈ S, ‖f p‖^2 ≤ C^2) :
    ‖∑ p ∈ S, f p * intervalMode N B T x y p (slope A B T κ u v p.j p.m) (d p)‖ ≤
      2*(33*C*N/E^73000 + 20*C*N/E^33968) :=
  interval hx hy S f (fun p => slope A B T κ u v p.j p.m) d
    (fun _ hj => twisted h hj ha hn hh hu hv hz S hs f d hc hf)

def retained (p : Mode) := p.k=0 ∧ p.l=0 ∧ p.a=0 ∧ p.j=0

theorem replace_interval (h : Scale N B T V W E) {x y : ℕ} (hx : x ≤ y) (hy : y ≤ N)
    (S : Finset Mode) (hs : ∀ p ∈ S, supported B T E p)
    (f : Mode → ℂ) (d : Mode → ℝ) (hc : 0 ≤ C) (hf : ∑ p ∈ S, ‖f p‖^2 ≤ C^2) :
    ‖(∑ p ∈ S, f p * intervalMode N B T x y p (plain N B T p) (d p)) -
      ∑ p ∈ S with retained p, f p * intervalMode N B T x y p (plain N B T p) (d p)‖ ≤
      2*(53*C*N/E^73000) := by
  let F := fun p => f p * intervalMode N B T x y p (plain N B T p) (d p)
  have eq := sum_filter_add_sum_filter_not S retained F
  have e : (∑ p ∈ S, F p) - (∑ p ∈ S with retained p, F p) =
      ∑ p ∈ S with ¬retained p, F p := by rw [← eq,add_sub_cancel_left]
  change ‖(∑ p ∈ S, F p) - (∑ p ∈ S with retained p, F p)‖ ≤ _
  rw [e]
  refine interval hx hy _ f (plain N B T) d ?_
  intro J hj
  exact untwisted h hj (S.filter (fun p => ¬ retained p)) (fun p hp => hs p (mem_filter.mp hp).1)
    (fun _ hp k l a j => (mem_filter.mp hp).2 ⟨k,l,a,j⟩) f d hc
    ((sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (fun _ _ _ => sq_nonneg _)).trans hf)

end Mid
end Cost
end
end AuxNiceness.C3

/- CornerM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

def corners (P : ℕ) (f : ℕ → ℂ) (w y z y' z' : ℕ) :=
  f (w+y+P*z) * (starRingEnd ℂ) (f (w+y+P*z')) *
    (starRingEnd ℂ) (f (w+y'+P*z)) * f (w+y'+P*z')

def modulated (N B A : ℕ) (κ : ℤ) (f : ℕ → ℂ) (n : ℕ) :=
  f n * turnZ (raw N B A κ n)

def offset (P T B A : ℕ) (κ u v : ℤ) :=
  3*(κ:ℝ)*v*u*(v+P*u)/(T*B*A)

theorem corners_raw {P T N B A : ℕ} (hn : N=P*T) (hp : 0 < P) (ht : 0 < T)
    (ha : 0 < A) (hb : 0 < B) (κ : ℤ) (f : ℕ → ℂ) (w y z y' z' : ℕ) :
    let u := (z':ℤ)-z
    let v := (y':ℤ)-y
    corners P (modulated N B A κ f) w y z y' z' =
      corners P f w y z y' z' *
        turnZ (slope A B T κ u v 0 0 * ((w+y+P*z:ℕ):ℝ)+offset P T B A κ u v) := by
  dsimp only
  let u := (z':ℤ)-z
  let v := (y':ℤ)-y
  let x := ((w+y+P*z:ℕ):ℝ)
  have e := mixed_difference hn hp ht ha hb κ u v x
  have h₁ : x+v+P*u = ((w+y'+P*z':ℕ):ℝ) := by unfold x v u;push_cast;ring
  have h₂ : x+v = ((w+y'+P*z:ℕ):ℝ) := by unfold x v;push_cast;ring
  have h₃ : x+P*u = ((w+y+P*z':ℕ):ℝ) := by unfold x u;push_cast;ring
  rw [h₁,h₂,h₃] at e
  simp only [slope,Int.cast_zero,zero_div,add_zero,offset]
  rw [← e]
  unfold x
  simp only [corners,modulated,map_mul,sub_eq_add_neg,turn_add,turn_neg]
  ring

theorem fourth_expand (P T Y : ℕ) (f : ℕ → ℂ) :
    (fourth P T Y (fun w y z => f (w+y+P*z)) : ℂ) =
      ∑ w ∈ range P, ∑ z ∈ range T, ∑ z' ∈ range T,
        ∑ y ∈ range Y, ∑ y' ∈ range Y, corners P f w y z y' z' := by
  simp only [fourth,corr,Complex.ofReal_sum,← Complex.normSq_eq_norm_sq,← Complex.mul_conj,
    map_sum,map_mul,sum_mul_sum,corners,starRingEnd_self_apply,mul_assoc]

end Mid
end Cost
end
end AuxNiceness.C3

/- CauchyM -/
namespace AuxNiceness.C3
open Finset Real
noncomputable section
namespace Cost
open PhaseCode InjectiveSample
open scoped Classical
namespace Mid

theorem four_corners {P T N B A : ℕ} (hn : N=P*T) (hp : 0 < P) (ht : 0 < T)
    (ha : 0 < A) (hb : 0 < B) (κ : ℤ) (Y : ℕ) (f : ℕ → ℂ) (U Z : ℕ → ℕ → ℂ)
    (hu : ∀ w < P, ∀ y < Y, ‖U w y‖ ≤ 1)
    (hz : ∀ w < P, ∀ z < T, ‖Z w z‖ ≤ 1) :
    ‖∑ w ∈ range P, ∑ y ∈ range Y, U w y *
      ∑ z ∈ range T, Z w z * modulated N B A κ f (w+y+P*z)‖^4 ≤
    ((P:ℝ)*Y)^2 * (P*(T*T:ℝ)*
      (∑ w ∈ range P, ∑ z ∈ range T, ∑ z' ∈ range T, ∑ y ∈ range Y, ∑ y' ∈ range Y,
        corners P f w y z y' z' *
        turnZ (slope A B T κ ((z':ℤ)-z) ((y':ℤ)-y) 0 0 * ((w+y+P*z:ℕ):ℝ) +
          offset P T B A κ ((z':ℤ)-z) ((y':ℤ)-y))).re) := by
  have e := fourth_expand P T Y (modulated N B A κ f)
  simp only [corners_raw hn hp ht ha hb] at e
  rw [← e,Complex.ofReal_re]
  exact double_cauchy P T Y U Z (fun w y z => modulated N B A κ f (w+y+P*z)) hu hz

theorem retain_words {P T N B A : ℕ} (ht : 0 < T) (hb : 0 < B)
    (hn : N=P*T) (ha : N=A*B^2) (n : ℕ) (F : Test) :
    retain B T F (sq P T n) (low P B T n) (top N B T n) =
      avg B (fun j => avg B (fun i =>
        F (sq P T n) (n^3/P%T + T*i) (B*(n^3/N^2%T)+j))) := by
  obtain ⟨h₁,_,_,h₂,_⟩ := words ht hb hn ha n
  unfold retain retainLow
  rw [h₁,h₂]

theorem centered_bounds (B T : ℕ) (F : Test) (hf : ∀ s c h, ‖F s c h‖ ≤ 1)
    (s c h : ℕ) : ‖lowPart B T F s c h‖ ≤ 2 ∧ ‖topPart B T F s c h‖ ≤ 2 := by
  have e (x) : ‖retainLow B T F s c x‖ ≤ 1 := avg_norm _ (fun _ _ => hf _ _ _)
  have a : ‖retain B T F s c h‖ ≤ 1 := avg_norm _ (fun _ _ => e _)
  constructor
  · exact (norm_sub_le _ _).trans (by linarith [hf s c h,e h])
  exact (norm_sub_le _ _).trans (by linarith [e h])

end Mid
end Cost
end
end AuxNiceness.C3





























































