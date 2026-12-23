import Arc

/-!
# Round 9, leg L5: D2 `unit_arcs` (C12.60, `contrib/lumen/unit-arcs/NOTES.md` §§1–3)

Units `x = Z + aN`, `Z = ±1`, `m = hN ≥ 2048(h² + 2)²`, `h ≥ 2`, `1 ≤ a < h`, `gcd(a, h) = 1`, have no long end.

* §1 (square addresses): the identities of the text, `l5_T_eq` (`F − εx²/m = J₀ + τ + σ`, scaled by `m²`) and
  `l5_addr_eq` (equation (2), scaled by `60·W·m³`), proved by `ring` after substitution.
* §2 (selection): the contributed `select` (ported below, `l5_select`).
* §3 (sweep): the contributed `period` (ported, `l5_period`), the discrete hit `l5_hit`, the size bounds
  `l5_sizes`.
* The collision: XII15 Lemmas A and B at `g = 1` are the compiled `Lumen.Address.lemmaA` and
  `Lumen.Address.high`/`low` (modules `Address`, `Windows` in the shared `build/`), used in `l5_collide`.

The contributed `Arcs.lean` (namespace `Lumen.UnitArcs`) is NOT compiled in the shared `build/`: its
declarations are ported verbatim below under the prefix `l5_` (proofs unchanged except for the names).
-/

namespace F12S.R9

open F12S

set_option maxHeartbeats 1800000

/-! ## Port of the contributed `Arcs.lean` (Lumen, `contrib/lumen/unit-arcs/Arcs.lean`), names prefixed `l5_` -/

/-- In units of 1/(60 W), a contiguous piece of length at least 1/30
of the arc starting at A, on the specified side of the cut. -/
def l5_fits (W A L R : ℤ) : Prop :=
  ∃ y : ℤ, y ≡ A [ZMOD 60*W] ∧ L+2*W ≤ R ∧ y+2*W ≤ R ∧ L+2*W ≤ y+6*W

theorem l5_fits_iff (W A L R : ℤ) (hw : 0 < W) :
    l5_fits W A L R ↔ ∃ y z : ℤ, y ≡ A [ZMOD 60*W] ∧
      L ≤ z ∧ z+2*W ≤ R ∧ y ≤ z ∧ z+2*W ≤ y+6*W := by
  constructor
  · rintro ⟨y,h,a,b,c⟩
    exact ⟨y,max L y,h,by omega,by omega,by omega,by omega⟩
  · rintro ⟨y,z,h,a,b,c,d⟩
    exact ⟨y,h,by omega,by omega,by omega⟩

/-- A wrap and one cut leave at most three pieces. -/
theorem l5_shared (W A B C : ℤ) (hw : 0 < W)
    (he : A ≡ B [ZMOD 60*W]) :
    l5_fits W A 0 C ∨ l5_fits W B C (60*W) := by
  let y := A % (60*W)
  have hy : y ≡ A [ZMOD 60*W] := by unfold y Int.ModEq; rw [Int.emod_emod]
  have hz : y-60*W ≡ A [ZMOD 60*W] := by
    unfold Int.ModEq
    rw [Int.sub_emod_right]
    exact hy
  have hp : 0 ≤ y := Int.emod_nonneg _ (by omega)
  have hq : y < 60*W := Int.emod_lt_of_pos _ (by omega)
  by_contra! bad
  have ha : ∀ t : ℤ, t ≡ A [ZMOD 60*W] → ¬ (0+2*W ≤ C ∧ t+2*W ≤ C ∧ 0+2*W ≤ t+6*W) :=
    fun t h h' => bad.1 ⟨t,h,h'⟩
  have hb : ∀ t : ℤ, t ≡ A [ZMOD 60*W] →
      ¬ (C+2*W ≤ 60*W ∧ t+2*W ≤ 60*W ∧ C+2*W ≤ t+6*W) :=
    fun t h h' => bad.2 ⟨t,h.trans he,h'⟩
  have := ha y hy
  have := ha _ hz
  have := hb y hy
  have := hb _ hz
  omega

/-- A nonconstant orbit of starts meets every half circle. -/
theorem l5_orbit (W A d L R : ℤ) (hw : 0 < W) (hl : L+30*W ≤ R)
    (hd : ¬ 60*W ∣ d) (f : ℤ → ℤ)
    (hf : ∀ n, f n ≡ A+d*n [ZMOD 60*W]) :
    ∃ n, l5_fits W (f n) L R := by
  let T := 60*W
  let a := (d+30*W)/T
  let v := d-T*a
  have ht : 0 < T := by unfold T; omega
  have hv : -30*W ≤ v ∧ v ≤ 30*W := by
    have h : v = (d+30*W)%T-30*W := by
      dsimp [v,a]
      linarith only [Int.ediv_mul_add_emod (d+30*W) T]
    have := Int.emod_lt_of_pos (d+30*W) ht
    have := Int.emod_nonneg (d+30*W) ht.ne'
    unfold T at *
    omega
  have hn : v ≠ 0 := fun h => hd ⟨a,sub_eq_zero.mp h⟩
  obtain ⟨u,e,hu,he⟩ : ∃ u e : ℤ, 0 < u ∧ u ≤ 30*W ∧ u = v*e := by
    rcases lt_or_gt_of_ne hn with h|h
    · exact ⟨-v,-1,by omega,by omega,by ring⟩
    · exact ⟨v,1,h,hv.2,by ring⟩
  let j := (A+3*W-L)/u
  let n := -e*j
  let y := A+v*n
  have hy : y+3*W-L = (A+3*W-L)%u := by
    have h : v*n = -u*j := by dsimp [n]; linear_combination j*he.2
    unfold y
    unfold j at *
    linarith only [h,Int.ediv_mul_add_emod (A+3*W-L) u]
  have hy' : y ≡ f n [ZMOD T] := by
    apply Int.ModEq.trans _ (hf n).symm
    apply Int.modEq_iff_dvd.mpr
    exact ⟨a*n,by dsimp [y,v]; ring⟩
  have := Int.emod_nonneg (A+3*W-L) hu.ne'
  have := Int.emod_lt_of_pos (A+3*W-L) hu
  have := he.1
  exact ⟨n,y,hy',by omega,by omega,by omega⟩

def l5_tri (k : ℤ) := k*(k-1)/2
def l5_index (h e X P k : ℤ) := X*l5_tri k + (P+h*e*k)/(h^2)
def l5_cut (h e P k : ℤ) := 60*(h^2-(P+h*e*k)%(h^2))
def l5_loc (h e X P A u k bit : ℤ) := A-60*h*u*(l5_index h e X P k+bit)

theorem l5_twice (k : ℤ) : 2*l5_tri k = k*(k-1) := by
  have h : (k*(k-1))%2 = 0 := by
    rw [Int.mul_emod]
    rcases show k%2 = 0 ∨ k%2 = 1 by omega with hle|hge
    · simp [hle]
    · rw [show (k-1)%2 = 0 by omega,mul_zero]; decide
  unfold l5_tri
  omega

theorem l5_shift (h e X P k d v : ℤ) (hh : 0 < h) (hd : e*d = h*v) :
    l5_cut h e P (k+d) = l5_cut h e P k ∧
    l5_index h e X P (k+d) = l5_index h e X P k + X*(k*d+l5_tri d)+v := by
  have h₀ := pow_pos hh 2
  have ht : l5_tri (k+d) = l5_tri k + k*d + l5_tri d := by
    linarith only [l5_twice (k+d),l5_twice k,l5_twice d]
  have he : P+h*e*(k+d) = P+h*e*k+h^2*v := by linear_combination h*hd
  unfold l5_cut l5_index
  rw [he,ht,Int.add_mul_emod_self_left,Int.add_mul_ediv_left _ _ h₀.ne']
  exact ⟨rfl,by ring⟩

/-- P is the constant in Ψ, A absorbs the constant square terms.
u represents the coefficient of N in the inverse square, chosen even. -/
theorem l5_select (h e X P A a u z w j : ℤ) (hh : 0 < h)
    (ha : a*z = 1+h*w) (hu : 2 ∣ u) (hx : u*X = a-e+h*j) :
    ∃ k, l5_fits (h^2) (l5_loc h e X P A u k 0) 0 (l5_cut h e P k) ∨
         l5_fits (h^2) (l5_loc h e X P A u k 1) (l5_cut h e P k) (60*h^2) := by
  have hw := pow_pos hh 2
  by_cases hb : h ∣ e*u
  · obtain ⟨v,hv⟩ := hb
    let B := 1-X*l5_tri u-v
    let k := z*B
    have hk : a*k = B+h*(w*B) := by dsimp [k]; linear_combination B*ha
    obtain ⟨ht,hi⟩ := l5_shift h e X P k u v hh hv
    have he : l5_loc h e X P A u (k+u) 0 ≡ l5_loc h e X P A u k 1 [ZMOD 60*h^2] := by
      apply Int.modEq_iff_dvd.mpr
      refine ⟨u*w*B-k*v+k*u*j,?_⟩
      unfold l5_loc
      rw [hi]
      dsimp [B] at *
      linear_combination 60*h*u*k*hx + 60*h*u*hk - 60*h*k*hv
    rcases l5_shared _ _ _ (l5_cut h e P k) hw he with h₁|h₂
    · exact ⟨k+u,Or.inl (by rw [ht]; exact h₁)⟩
    · exact ⟨k,Or.inr h₂⟩
  · obtain ⟨r,hr⟩ := hu
    let D := -(60*h)*(e*u)
    have hn : ¬ 60*h^2 ∣ D := by
      rintro ⟨b,hb'⟩
      apply hb
      refine ⟨-b,?_⟩
      apply mul_left_cancel₀ (show (60:ℤ)*h ≠ 0 by omega)
      unfold D at hb'
      linear_combination -hb'
    have hs (n : ℤ) := l5_shift h e X P 0 (h*n) (e*n) hh (by ring)
    have hp (n : ℤ) : l5_cut h e P (h*n) = l5_cut h e P 0 := by simpa using (hs n).1
    have hl (bit n : ℤ) : l5_loc h e X P A u (h*n) bit ≡
        l5_loc h e X P A u 0 bit + D*n [ZMOD 60*h^2] := by
      have hi := (hs n).2
      rw [zero_add,zero_mul,zero_add] at hi
      apply Int.modEq_iff_dvd.mpr
      refine ⟨r*X*n*(h*n-1),?_⟩
      unfold l5_loc D
      rw [hi,hr]
      linear_combination 60*h*r*X*l5_twice (h*n)
    rcases le_total (30*h^2) (l5_cut h e P 0) with hle|hge
    · obtain ⟨n,hy⟩ := l5_orbit _ _ D 0 (l5_cut h e P 0) hw (by omega) hn _ (hl 0)
      exact ⟨h*n,Or.inl (by rw [hp]; exact hy)⟩
    · obtain ⟨n,hy⟩ := l5_orbit _ _ D (l5_cut h e P 0) (60*h^2) hw (by omega) hn _ (hl 1)
      exact ⟨h*n,Or.inr (by rw [hp]; exact hy)⟩

def l5_phase (m X k : ℤ) := X*(m^2*k*(k-1)+2*m*k+2)

/-- The h²-step simultaneously preserves cut and starting arcs,
and sweeps the actual phase by the indicated rational quadratic. -/
theorem l5_period (h N m e X P A u k bit l Z a ψ : ℤ) (hh : 0 < h)
    (hm : m = h*N) (hx : X = Z+N*e) (he : e = 3*a+N*ψ) :
    let d := h^2*l
    l5_cut h e P (k+d) = l5_cut h e P k ∧
    l5_loc h e X P A u (k+d) bit ≡ l5_loc h e X P A u k bit [ZMOD 60*h^2] ∧
    l5_phase m X (k+d) ≡ l5_phase m X k +
      2*m^2*(Z*(d*k+l5_tri d)+3*a*h*l)+2*m*Z*d [ZMOD 2*m^3] := by
  intro d
  have ht : ∃ t, l5_tri d = h*t := by
    have hv : 2 ∣ h*l*(d-1) := by
      have hw : d = h*(h*l) := by unfold d; ring
      by_cases hd : 2 ∣ h*l
      · exact dvd_mul_of_dvd_left hd _
      have h₂ : h%2 = 1 := by
        by_contra hn
        exact hd (dvd_mul_of_dvd_left (by omega) _)
      have h₃ : d%2 = 1 := by
        rw [hw, Int.mul_emod,h₂,show h*l%2 = 1 by omega]
        decide
      exact dvd_mul_of_dvd_right (by omega) _
    obtain ⟨t,ht⟩ := hv
    refine ⟨t,?_⟩
    have hu : 2*l5_tri d = 2*(h*t) := by
      have h₁ := l5_twice d
      dsimp [d] at *
      linear_combination h₁ + h*ht
    omega
  obtain ⟨r,hr⟩ := ht
  obtain ⟨htau,hj⟩ := l5_shift h e X P k d (e*h*l) hh (by unfold d; ring)
  refine ⟨htau,?_,?_⟩
  · apply Int.modEq_iff_dvd.mpr
    refine ⟨u*(X*(k*h*l+r)+e*l),?_⟩
    unfold l5_loc
    rw [hj,hr]
    unfold d
    ring
  · apply Int.modEq_iff_dvd.mpr
    refine ⟨-(e*(h*l*k+r)+ψ*l),?_⟩
    have hq : d*k+l5_tri d = h*(h*l*k+r) := by rw [hr]; unfold d; ring
    have h₁ : l5_phase m X (k+d)-l5_phase m X k =
        2*m^2*X*(d*k+l5_tri d)+2*m*X*d := by
      unfold l5_phase
      linear_combination -m^2*X*l5_twice d
    rw [hq] at h₁ ⊢
    rw [show l5_phase m X (k+d) = _ from sub_eq_iff_eq_add.mp h₁,hx,hm]
    unfold d
    linear_combination -2*h^3*N^2*l*he


set_option maxHeartbeats 400000

/-! ## The discrete sweep: a walk with bounded steps from `0` past `M` hits every residue window of width `S` -/

theorem l5_ivt (f : ℕ → ℤ) (n : ℕ) (S v : ℤ) (hS : 0 < S) (h0 : f 0 = 0) (hv : 0 ≤ v)
    (hstep : ∀ l, l < n → f (l + 1) ≤ f l + S) (hn : v ≤ f n) :
    ∃ l, l ≤ n ∧ v ≤ f l ∧ f l < v + S := by
  classical
  have hex : ∃ l, v ≤ f l := ⟨n, hn⟩
  obtain ⟨l0, hl0, hmin⟩ : ∃ l0, v ≤ f l0 ∧ ∀ l, l < l0 → ¬ v ≤ f l :=
    ⟨Nat.find hex, Nat.find_spec hex, fun l hl => Nat.find_min hex hl⟩
  have hle : l0 ≤ n := by
    by_contra hc
    exact hmin n (by omega) hn
  refine ⟨l0, hle, hl0, ?_⟩
  rcases Nat.eq_zero_or_pos l0 with h | h
  · subst h
    omega
  · obtain ⟨l1, rfl⟩ : ∃ l1, l0 = l1 + 1 := ⟨l0 - 1, by omega⟩
    have hlt := hmin l1 (by omega)
    have := hstep l1 (by omega)
    omega

theorem l5_hit (M S p lo hi Z : ℤ) (f : ℕ → ℤ) (n : ℕ) (hZ : Z = 1 ∨ Z = -1)
    (hS : 0 < S) (h0 : f 0 = 0) (hstep : ∀ l, l < n → f (l + 1) ≤ f l + S) (hn : M ≤ f n)
    (hlo : 0 ≤ lo) (hhi : hi < M) (hlh : S ≤ hi - lo + 1) :
    ∃ l, l ≤ n ∧ lo ≤ (p + Z * f l) % M ∧ (p + Z * f l) % M ≤ hi := by
  have hM : 0 < M := by omega
  rcases hZ with rfl | rfl
  · have hv0 : 0 ≤ (lo - p) % M := Int.emod_nonneg _ hM.ne'
    have hv1 : (lo - p) % M < M := Int.emod_lt_of_pos _ hM
    obtain ⟨l, hl, h1, h2⟩ := l5_ivt f n S ((lo - p) % M) hS h0 hv0 hstep (by omega)
    refine ⟨l, hl, ?_⟩
    have hq := Int.ediv_mul_add_emod (lo - p) M
    have hmod : (p + 1 * f l) % M = (lo + (f l - (lo - p) % M)) % M := by
      apply Int.ModEq.eq
      apply Int.modEq_iff_dvd.mpr
      exact ⟨(lo - p) / M, by linarith [mul_comm ((lo - p) / M) M]⟩
    rw [hmod, Int.emod_eq_of_lt (by omega) (by omega)]
    omega
  · have hv0 : 0 ≤ (p - hi) % M := Int.emod_nonneg _ hM.ne'
    have hv1 : (p - hi) % M < M := Int.emod_lt_of_pos _ hM
    obtain ⟨l, hl, h1, h2⟩ := l5_ivt f n S ((p - hi) % M) hS h0 hv0 hstep (by omega)
    refine ⟨l, hl, ?_⟩
    have hq := Int.ediv_mul_add_emod (p - hi) M
    have hmod : (p + -1 * f l) % M = (hi - (f l - (p - hi) % M)) % M := by
      apply Int.ModEq.eq
      apply Int.modEq_iff_dvd.mpr
      exact ⟨-((p - hi) / M), by linarith [mul_comm ((p - hi) / M) M]⟩
    rw [hmod, Int.emod_eq_of_lt (by omega) (by omega)]
    omega

/-! ## The collision (XII15 Lemmas A and B at `g = 1`, compiled in `Address`, `Windows`) in integer form -/

theorem l5_fract_div (N : ℤ) (q : ℕ) (hq : 0 < q) :
    Int.fract ((N : ℝ) / q) = ((N % (q : ℤ) : ℤ) : ℝ) / q := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  unfold Int.fract
  rw [Int.floor_div_natCast, Int.floor_intCast, Int.emod_def]
  push_cast
  field_simp

theorem l5_tri_real (k : ℤ) : ((l5_tri k : ℤ) : ℝ) = (k : ℝ) * ((k : ℝ) - 1) / 2 := by
  have h := l5_twice k
  have h2 : (2 : ℝ) * (l5_tri k : ℝ) = (k : ℝ) * ((k : ℝ) - 1) := by exact_mod_cast h
  linarith

/-- With `Φ = m²·F(k) = x³(m²·C(k) + mk + 1)`, `z′·m³ = Zp`, `t·m² = T`: the window position `k`, an address `a`
in the window with `a ≡ R·j`, and `1/m ≤ z′ ≤ 1 − 1/m`, `0 ≤ z′ + t < 1` contradict a long end. -/
theorem l5_collide {m x E : ℕ} {ε A lo hi : ℤ} (w : Lumen.Address.Window m x E ε A lo hi)
    (hm : 0 < m) (hg : gN m x = 1) {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)])
    {k j a : ℤ} (hk : lo ≤ k) (hk' : k ≤ hi) (ha : A ≤ a) (ha' : a ≤ A + E - 5)
    (haj : a ≡ R * j [ZMOD (m : ℤ)]) {Φ Zp T : ℤ}
    (hΦ : Φ = (x : ℤ) ^ 3 * ((m : ℤ) ^ 2 * l5_tri k + m * k + 1))
    (hZp : Zp = (Φ + ε * (x : ℤ) ^ 2 * (m : ℤ) ^ 2) % (m : ℤ) ^ 3)
    (hT : T = Φ - ε * (x : ℤ) ^ 2 * m - j * (m : ℤ) ^ 2)
    (h1 : (m : ℤ) ^ 2 ≤ Zp) (h2 : Zp + (m : ℤ) ^ 2 ≤ (m : ℤ) ^ 3) (h3 : 0 ≤ Zp + m * T)
    (h4 : Zp + m * T < (m : ℤ) ^ 3) : False := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have hF : Lumen.Address.phase m x k = (Φ : ℝ) / (m : ℝ) ^ 2 := by
    unfold Lumen.Address.phase
    rw [hΦ]
    push_cast
    rw [l5_tri_real]
    field_simp
  have hsh : Lumen.Address.shifted m x ε (Lumen.Address.phase m x k) = (Zp : ℝ) / (m : ℝ) ^ 3 := by
    unfold Lumen.Address.shifted
    have e1 : Lumen.Address.phase m x k / m = (Φ : ℝ) / ((m ^ 3 : ℕ) : ℝ) := by
      rw [hF]; push_cast; field_simp
    rw [e1]
    have e2 : Int.fract ((Φ : ℝ) / ((m ^ 3 : ℕ) : ℝ)) + (ε : ℝ) * (x : ℝ) ^ 2 / m =
        (((Φ + ε * (x : ℤ) ^ 2 * (m : ℤ) ^ 2 : ℤ) : ℝ) / ((m ^ 3 : ℕ) : ℝ)) -
          ((⌊(Φ : ℝ) / ((m ^ 3 : ℕ) : ℝ)⌋ : ℤ) : ℝ) := by
      unfold Int.fract
      push_cast
      field_simp
      ring
    rw [e2, Int.fract_sub_intCast, l5_fract_div _ _ (by positivity), hZp]
    push_cast
    rfl
  have hga : (m : ℤ) ∣ a * (x : ℤ) ^ 2 - (gN m x : ℤ) * j := by
    rw [hg]
    have d1 := dvd_mul_of_dvd_left (Int.ModEq.dvd haj) ((x : ℤ) ^ 2)
    have d2 := dvd_mul_of_dvd_left (Int.ModEq.dvd hR) j
    have d3 := dvd_neg.mpr (dvd_add d1 d2)
    convert d3 using 1
    push_cast
    ring
  set t : ℝ := (T : ℝ) / (m : ℝ) ^ 2 with ht
  have he : Lumen.Address.phase m x k - ε * (x : ℝ) ^ 2 / m = t + gN m x * (j : ℝ) := by
    rw [hF, ht, hg, hT]
    push_cast
    field_simp
    ring
  have hzt : (Zp : ℝ) / (m : ℝ) ^ 3 + t = ((Zp + m * T : ℤ) : ℝ) / (m : ℝ) ^ 3 := by
    rw [ht]; push_cast; field_simp
  have h3' : (0 : ℝ) ≤ ((Zp + m * T : ℤ) : ℝ) / (m : ℝ) ^ 3 := by
    apply div_nonneg _ (by positivity); exact_mod_cast h3
  have h4' : ((Zp + m * T : ℤ) : ℝ) / (m : ℝ) ^ 3 < 1 := by
    rw [div_lt_one (by positivity)]; exact_mod_cast h4
  have h1' : ((m : ℝ)) ^ 2 ≤ Zp := by exact_mod_cast h1
  have h2' : (Zp : ℝ) + (m : ℝ) ^ 2 ≤ (m : ℝ) ^ 3 := by exact_mod_cast h2
  have hl0 : 1 / ((m : ℝ) + 1) ≤ (Zp : ℝ) / (m : ℝ) ^ 3 := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  have hl1 : (Zp : ℝ) / (m : ℝ) ^ 3 < 1 - 1 / ((m : ℝ) + 1) := by
    rw [show 1 - 1 / ((m : ℝ) + 1) = (m : ℝ) / ((m : ℝ) + 1) by field_simp; ring]
    rw [div_lt_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  have key := Lumen.Address.lemmaA hm ε a j (Lumen.Address.phase m x k) t hga he
    (by rw [hsh]; linarith) (by rw [hsh]; linarith) (by rw [hsh]; exact hl0) (by rw [hsh]; exact hl1)
  exact w.disjoint a k ha ha' hk hk' key

/-! ## §1: the identities of the text (scaled to integers) -/

/-- `F(k) − εx²/m = J₀(k) + τ(k) + σ(k)` times `m²`, with `j = J₀ + i` (`J₀ = index − εB`) -/
theorem l5_T_eq {h N a Z ε c B x m P e ψ X k fl τn bit : ℤ}
    (hZ : Z = 1 ∨ Z = -1) (hε : ε = 1 ∨ ε = -1)
    (hm : m = h * N) (hx : x = Z + a * N) (hcB : 2 * Z * a + a ^ 2 * N = c + h * B)
    (hψ : ψ = 3 * Z * a ^ 2 + a ^ 3 * N) (he : e = 3 * a + N * ψ) (hX : X = x ^ 3)
    (hP : P = ψ - ε * c * h) (hΨ : P + h * e * k = h ^ 2 * fl + τn) :
    X * (m ^ 2 * l5_tri k + m * k + 1) - ε * x ^ 2 * m - (X * l5_tri k + fl - ε * B + bit) * m ^ 2 =
      N ^ 2 * τn + m * (Z * k - ε) + 3 * a * N + Z - m ^ 2 * bit := by
  have hc : c = 2 * Z * a + a ^ 2 * N - h * B := by linarith
  have hτ : τn = P + h * e * k - h ^ 2 * fl := by linarith
  subst hc hτ hm hx hX hP he hψ
  rcases hZ with rfl | rfl <;> rcases hε with rfl | rfl <;> ring

/-- equation (2) times `60·W·m³`: `60Wm²·Rj + m³·loc + Uδ = 60W(Φ + εx²m²) − 60εWm³B` -/
theorem l5_addr_eq {h N a Z ε c B x m u R j T Φ : ℤ}
    (hZ : Z = 1 ∨ Z = -1) (hε : ε = 1 ∨ ε = -1)
    (hm : m = h * N) (hx : x = Z + a * N) (hcB : 2 * Z * a + a ^ 2 * N = c + h * B)
    (hR : R = 1 + u * N) (hT : T = Φ - ε * x ^ 2 * m - j * m ^ 2) :
    60 * h ^ 2 * m ^ 2 * (R * j) + m ^ 3 * (60 * ε * (c * h + a ^ 2) - 60 * h * u * j) +
      (60 * h ^ 2 * (T + ε * m ^ 2 + ε * m) + 120 * h * a * Z * ε * m ^ 2) =
    60 * h ^ 2 * (Φ + ε * x ^ 2 * m ^ 2) - 60 * ε * h ^ 2 * m ^ 3 * B := by
  have hc : c = 2 * Z * a + a ^ 2 * N - h * B := by linarith
  subst hc hm hx hR hT
  rcases hZ with rfl | rfl <;> rcases hε with rfl | rfl <;> ring

/-! ## §3: the sweep with step `W = h²` (via the ported `period`) -/

theorem l5_sweep {h N m a Z ε β X e ψ P A' u k₀ bit x : ℤ} (q : ℤ) (hh : 0 < h)
    (hZ : Z = 1 ∨ Z = -1) (hεβ : (ε = 1 ∧ β = 0) ∨ (ε = -1 ∧ β = 1))
    (hm : m = h * N) (hx : x = Z + a * N) (hX : X = x ^ 3) (hψ : ψ = 3 * Z * a ^ 2 + a ^ 3 * N)
    (he : e = 3 * a + N * ψ) :
    l5_cut h e P (k₀ + ε * h ^ 2 * q) = l5_cut h e P k₀ ∧
    l5_loc h e X P A' u (k₀ + ε * h ^ 2 * q) bit ≡ l5_loc h e X P A' u k₀ bit [ZMOD 60 * h ^ 2] ∧
    m ^ 3 ∣ X * (m ^ 2 * l5_tri (k₀ + ε * h ^ 2 * q) + m * (k₀ + ε * h ^ 2 * q) + 1) -
      X * (m ^ 2 * l5_tri k₀ + m * k₀ + 1) -
      Z * m * (m * (h ^ 2) ^ 2 * l5_tri q +
        q * (m * (h ^ 2) ^ 2 * β + ε * (m * (h ^ 2 * k₀ + l5_tri (h ^ 2) + 3 * a * h * Z) + h ^ 2))) := by
  have hXe : X = Z + N * e := by
    subst hX hx he hψ; rcases hZ with rfl | rfl <;> ring
  have hp := l5_period h N m e X P A' u k₀ bit (ε * q) Z a ψ hh hm hXe he
  dsimp only at hp
  obtain ⟨hc, hl, hph⟩ := hp
  have hk : k₀ + ε * h ^ 2 * q = k₀ + h ^ 2 * (ε * q) := by ring
  rw [hk]
  refine ⟨hc, hl, ?_⟩
  have e1 : l5_phase m X (k₀ + h ^ 2 * (ε * q)) =
      2 * (X * (m ^ 2 * l5_tri (k₀ + h ^ 2 * (ε * q)) + m * (k₀ + h ^ 2 * (ε * q)) + 1)) := by
    unfold l5_phase; linear_combination (-(X * m ^ 2)) * l5_twice (k₀ + h ^ 2 * (ε * q))
  have e0 : l5_phase m X k₀ = 2 * (X * (m ^ 2 * l5_tri k₀ + m * k₀ + 1)) := by
    unfold l5_phase; linear_combination (-(X * m ^ 2)) * l5_twice k₀
  rw [e1, e0] at hph
  have hd := Int.ModEq.dvd hph
  have t2 := l5_twice q
  have t3 := l5_twice (h ^ 2)
  have t3q : q * (2 * l5_tri (h ^ 2)) = q * (h ^ 2 * (h ^ 2 - 1)) := by rw [t3]
  have t2h : (h ^ 2) ^ 2 * (2 * l5_tri q) = (h ^ 2) ^ 2 * (q * (q - 1)) := by rw [t2]
  rcases hεβ with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · have t1 := l5_twice (h ^ 2 * (1 * q))
    have htd : l5_tri (h ^ 2 * (1 * q)) = (h ^ 2) ^ 2 * l5_tri q + q * l5_tri (h ^ 2) := by linarith
    rw [htd] at hd
    have h2 : (2 : ℤ) * m ^ 3 ∣ 2 * -(X * (m ^ 2 * l5_tri (k₀ + h ^ 2 * (1 * q)) + m * (k₀ + h ^ 2 * (1 * q)) + 1) -
        X * (m ^ 2 * l5_tri k₀ + m * k₀ + 1) -
        Z * m * (m * (h ^ 2) ^ 2 * l5_tri q +
          q * (m * (h ^ 2) ^ 2 * 0 + 1 * (m * (h ^ 2 * k₀ + l5_tri (h ^ 2) + 3 * a * h * Z) + h ^ 2)))) := by
      convert hd using 1
      rcases hZ with rfl | rfl <;> ring
    have h3 := (mul_dvd_mul_iff_left (two_ne_zero : (2 : ℤ) ≠ 0)).mp h2
    exact (dvd_neg).mp h3
  · have t1 := l5_twice (h ^ 2 * (-1 * q))
    have htd : l5_tri (h ^ 2 * (-1 * q)) = (h ^ 2) ^ 2 * (l5_tri q + q) - q * l5_tri (h ^ 2) := by linarith
    rw [htd] at hd
    have h2 : (2 : ℤ) * m ^ 3 ∣ 2 * -(X * (m ^ 2 * l5_tri (k₀ + h ^ 2 * (-1 * q)) + m * (k₀ + h ^ 2 * (-1 * q)) + 1) -
        X * (m ^ 2 * l5_tri k₀ + m * k₀ + 1) -
        Z * m * (m * (h ^ 2) ^ 2 * l5_tri q +
          q * (m * (h ^ 2) ^ 2 * 1 + -1 * (m * (h ^ 2 * k₀ + l5_tri (h ^ 2) + 3 * a * h * Z) + h ^ 2)))) := by
      convert hd using 1
      rcases hZ with rfl | rfl <;> ring
    have h3 := (mul_dvd_mul_iff_left (two_ne_zero : (2 : ℤ) ≠ 0)).mp h2
    exact (dvd_neg).mp h3

/-- the step constant `κ` of the sweep (text: `0 < κ < 2W² + 1` at high, `−W² < κ < W²` at low), in the unified
form `κ'' = mW²β + ε(m(Wk₀ + C(W) + 3ahZ) + W)` -/
theorem l5_kappa {h a Z ε β m k₀ : ℤ} (hh : 2 ≤ h) (ha1 : 1 ≤ a) (hah : a < h)
    (hZ : Z = 1 ∨ Z = -1) (hm : 0 < m)
    (hk : (ε = 1 ∧ β = 0 ∧ 2 ≤ k₀ ∧ k₀ ≤ h ^ 2 + 1) ∨ (ε = -1 ∧ β = 1 ∧ -(h ^ 2) ≤ k₀ ∧ k₀ ≤ -1)) :
    1 ≤ m * (h ^ 2) ^ 2 * β + ε * (m * (h ^ 2 * k₀ + l5_tri (h ^ 2) + 3 * a * h * Z) + h ^ 2) ∧
    m * (h ^ 2) ^ 2 * β + ε * (m * (h ^ 2 * k₀ + l5_tri (h ^ 2) + 3 * a * h * Z) + h ^ 2) ≤
      2 * (h ^ 2) ^ 2 * m + h ^ 2 := by
  have t := l5_twice (h ^ 2)
  have hh0 : 0 ≤ h * (h - 1) := by nlinarith
  have h6 : 0 ≤ h * (h + 1) - 6 := by nlinarith
  have hbig : 6 * (h * (h - 1)) ≤ h ^ 2 * (h ^ 2 - 1) := by
    have := mul_nonneg hh0 h6
    nlinarith
  have h3a : 3 * a * h ≤ 3 * (h * (h - 1)) := by nlinarith
  have hT : 3 * (h * (h - 1)) ≤ l5_tri (h ^ 2) := by linarith
  have hZa : -(3 * a * h) ≤ 3 * a * h * Z ∧ 3 * a * h * Z ≤ 3 * a * h := by
    rcases hZ with rfl | rfl <;> constructor <;> nlinarith
  have hsq : 0 ≤ h ^ 2 := sq_nonneg h
  have hm1 : h ^ 2 ≤ m * h ^ 2 := by nlinarith
  rcases hk with ⟨rfl, rfl, hk1, hk2⟩ | ⟨rfl, rfl, hk1, hk2⟩
  · have p1 := mul_le_mul_of_nonneg_left hk1 hsq
    have p2 := mul_le_mul_of_nonneg_left hk2 hsq
    have g1 : 2 * h ^ 2 ≤ h ^ 2 * k₀ + l5_tri (h ^ 2) + 3 * a * h * Z := by linarith
    have g2 : h ^ 2 * k₀ + l5_tri (h ^ 2) + 3 * a * h * Z ≤ 2 * (h ^ 2) ^ 2 := by linarith
    have m1 := mul_le_mul_of_nonneg_left g1 hm.le
    have m2 := mul_le_mul_of_nonneg_left g2 hm.le
    constructor <;> linarith
  · have p1 := mul_le_mul_of_nonneg_left hk1 hsq
    have p2 := mul_le_mul_of_nonneg_left hk2 hsq
    have g1 : -((h ^ 2) ^ 2) ≤ h ^ 2 * k₀ + l5_tri (h ^ 2) + 3 * a * h * Z := by linarith
    have g2 : h ^ 2 * k₀ + l5_tri (h ^ 2) + 3 * a * h * Z ≤ (h ^ 2) ^ 2 - 2 * h ^ 2 := by linarith
    have m1 := mul_le_mul_of_nonneg_left g1 hm.le
    have m2 := mul_le_mul_of_nonneg_left g2 hm.le
    constructor <;> linarith

/-- the sizes of §3: `n = ⌊q/W⌋ + 2` with `q = ⌊√(2m)⌋` gives `W²C(n) ≥ m` and the placement budget
`30·(W²(n + 2) + 2(K + 12)) ≤ m`, `K = W(n + 1) + 1` (text: `η + 2(K* + 12)/m < 1/30`) -/
theorem l5_sizes {h m q : ℤ} (hh : 2 ≤ h) (hsize : 2048 * (h ^ 2 + 2) ^ 2 ≤ m) (hq0 : 0 ≤ q)
    (hq1 : q ^ 2 ≤ 2 * m) (hq2 : 2 * m < (q + 1) ^ 2) :
    2 ≤ q / h ^ 2 + 2 ∧ m ≤ (h ^ 2) ^ 2 * l5_tri (q / h ^ 2 + 2) ∧
    30 * ((h ^ 2) ^ 2 * (q / h ^ 2 + 2 + 2) + 2 * (h ^ 2 * (q / h ^ 2 + 2 + 1) + 1 + 12)) ≤ m := by
  have hW : 4 ≤ h ^ 2 := by nlinarith
  have hd := Int.ediv_mul_add_emod q (h ^ 2)
  have hr0 := Int.emod_nonneg q (by positivity : h ^ 2 ≠ 0)
  have hr1 := Int.emod_lt_of_pos q (by positivity : 0 < h ^ 2)
  set p := q / h ^ 2 with hp
  set r := q % h ^ 2 with hr
  have hp0 : 0 ≤ p := Int.ediv_nonneg hq0 (by positivity)
  refine ⟨by omega, ?_, ?_⟩
  · have t := l5_twice (p + 2)
    have h1 : q + 1 ≤ h ^ 2 * (p + 1) := by linarith
    have h2 : (q + 1) ^ 2 ≤ (h ^ 2 * (p + 1)) ^ 2 := pow_le_pow_left₀ (by omega) h1 2
    have h3 : (h ^ 2) ^ 2 * ((p + 1) * (p + 1)) ≤ (h ^ 2) ^ 2 * ((p + 2) * (p + 2 - 1)) := by
      apply mul_le_mul_of_nonneg_left _ (by positivity); nlinarith
    have t' : (h ^ 2) ^ 2 * (2 * l5_tri (p + 2)) = (h ^ 2) ^ 2 * ((p + 2) * (p + 2 - 1)) := by rw [t]
    linarith
  · have hm0 : 0 ≤ m := by nlinarith
    have k1 : 32 * (h ^ 2 + 2) * q ≤ m := by
      by_contra hc
      rw [not_le] at hc
      have e1 : m * m < (32 * (h ^ 2 + 2) * q) * (32 * (h ^ 2 + 2) * q) := mul_self_lt_mul_self hm0 hc
      have e2 := mul_le_mul_of_nonneg_left hq1 (by positivity : (0 : ℤ) ≤ 1024 * (h ^ 2 + 2) ^ 2)
      have e3 := mul_le_mul_of_nonneg_right hsize hm0
      linarith
    have hWp : h ^ 2 * p ≤ q := by linarith
    have k2 : (h ^ 2) ^ 2 * (p + 2 + 2) ≤ h ^ 2 * q + 4 * (h ^ 2) ^ 2 := by
      have := mul_le_mul_of_nonneg_left hWp (by positivity : (0 : ℤ) ≤ h ^ 2)
      linarith
    linarith

/-! ## The choices of §1: `c` even for even `h`, an even `u ≡ −c·s⁻¹ (mod h)` -/

theorem l5_c_even {h N a Z x m c B : ℤ} (hZ : Z = 1 ∨ Z = -1) (hm : m = h * N) (hx : x = Z + a * N)
    (hcop : IsCoprime a h) (hco : IsCoprime x m) (hcB : 2 * Z * a + a ^ 2 * N = c + h * B)
    (hev : Even h) : Even c := by
  have two_nu : ¬ IsUnit (2 : ℤ) := by
    rw [Int.isUnit_iff]; omega
  have ha : ¬ Even a := by
    intro hae
    exact two_nu (hcop.isUnit_of_dvd' (even_iff_two_dvd.mp hae) (even_iff_two_dvd.mp hev))
  have hmev : Even m := by rw [hm]; exact hev.mul_right N
  have hxo : ¬ Even x := by
    intro hxe
    exact two_nu (hco.isUnit_of_dvd' (even_iff_two_dvd.mp hxe) (even_iff_two_dvd.mp hmev))
  have hZo : Odd Z := by
    rcases hZ with rfl | rfl
    · exact ⟨0, by norm_num⟩
    · exact ⟨-1, by norm_num⟩
  have haN : Even (a * N) := by
    have hxo' : Odd x := Int.not_even_iff_odd.mp hxo
    have : a * N = x - Z := by rw [hx]; ring
    rw [this]; exact hxo'.sub_odd hZo
  have hN : Even N := by
    rcases Int.even_mul.mp haN with h1 | h1
    · exact absurd h1 ha
    · exact h1
  have hsum : Even (2 * Z * a + a ^ 2 * N) := by
    apply Even.add
    · exact (even_two_mul Z).mul_right a
    · exact hN.mul_left _
  have hc : c = (2 * Z * a + a ^ 2 * N) - h * B := by linarith
  rw [hc]
  exact hsum.sub (hev.mul_right B)

theorem l5_u {h s c : ℤ} (hs : IsCoprime s h) (hceven : Even h → Even c) :
    ∃ u : ℤ, h ∣ u * s + c ∧ 2 ∣ u := by
  obtain ⟨σ, τ, hστ⟩ := hs
  have h0 : h ∣ (-c * σ) * s + c := ⟨c * τ, by linear_combination (-c) * hστ⟩
  by_cases hu : Even (-c * σ)
  · exact ⟨-c * σ, h0, even_iff_two_dvd.mp hu⟩
  · by_cases hhe : Even h
    · exact absurd (((hceven hhe).neg.mul_right σ)) hu
    · refine ⟨-c * σ + h, ?_, ?_⟩
      · have : (-c * σ + h) * s + c = ((-c * σ) * s + c) + h * s := by ring
        rw [this]; exact dvd_add h0 (dvd_mul_right h s)
      · exact even_iff_two_dvd.mp ((Int.not_even_iff_odd.mp hu).add_odd (Int.not_even_iff_odd.mp hhe))

/-! ## The placement inequalities of §3 ("Shorten the interval of §2 by (K* + 12)/m …") -/

theorem l5_final {m W N K τn bit Zp T Sg Lp Rp y r δU : ℤ}
    (hm : 0 < m) (hW : 0 < W) (hK : 0 ≤ K) (hτ0 : 0 ≤ τn) (hτ1 : τn < W)
    (hLR : (bit = 0 ∧ Lp = 0 ∧ Rp = 60 * (W - τn)) ∨ (bit = 1 ∧ Lp = 60 * (W - τn) ∧ Rp = 60 * W))
    (hZp0 : 0 ≤ Zp) (hZp1 : Zp < m ^ 3)
    (hlo1 : Lp * m ^ 3 + 60 * W * m ^ 2 * (K + 12) ≤ 60 * W * Zp)
    (hlo2 : y * m ^ 3 + 60 * W * m ^ 2 * (K + 12) ≤ 60 * W * Zp)
    (hhi1 : 60 * W * Zp ≤ Rp * m ^ 3 - 60 * W * m ^ 2 * (K + 12))
    (hhi2 : 60 * W * Zp ≤ (y + 6 * W) * m ^ 3 - 60 * W * m ^ 2 * (K + 12))
    (hWN : W * N ^ 2 = m ^ 2) (hT : T = N ^ 2 * τn + Sg - m ^ 2 * bit)
    (hSg : |Sg| < m * (K + 5))
    (hδ : |T| < m ^ 2 → |δU| < 5 * (60 * W * m ^ 2))
    (hr0 : 0 ≤ r) (hr1 : r < m)
    (haddr : ∃ c : ℤ, 60 * W * m ^ 2 * r = 60 * W * Zp - m ^ 3 * y - δU + 60 * W * m ^ 3 * c) :
    m ^ 2 ≤ Zp ∧ Zp + m ^ 2 ≤ m ^ 3 ∧ 0 ≤ Zp + m * T ∧ Zp + m * T < m ^ 3 ∧ 7 ≤ r ∧ 10 * r + 70 ≤ m := by
  set Q := 60 * W * m ^ 2 with hQ
  have hQ0 : 0 < Q := by positivity
  have hQK : 0 ≤ Q * K := mul_nonneg hQ0.le hK
  have hτm : 0 ≤ τn * m ^ 3 := by positivity
  have hτm' : τn * m ^ 3 ≤ (W - 1) * m ^ 3 := mul_le_mul_of_nonneg_right (by omega) (by positivity)
  -- the two sides of the cut, in one form
  have hV : Q * (K + 12) ≤ 60 * W * Zp ∧ 60 * W * Zp ≤ 60 * W * m ^ 3 - Q * (K + 12) ∧
      Q * (K + 12) ≤ 60 * W * Zp + 60 * τn * m ^ 3 - 60 * W * m ^ 3 * bit ∧
      60 * W * Zp + 60 * τn * m ^ 3 - 60 * W * m ^ 3 * bit ≤ 60 * W * m ^ 3 - Q * (K + 12) := by
    rcases hLR with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
    · refine ⟨by linarith, ?_, by linarith, by linarith⟩
      linarith
    · have : 0 ≤ (W - τn) * m ^ 3 := mul_nonneg (by omega) (by positivity)
      refine ⟨by linarith, by linarith, by linarith, by linarith⟩
  obtain ⟨hV1, hV2, hV3, hV4⟩ := hV
  have hQm : 60 * W * m ^ 3 = Q * m := by rw [hQ]; ring
  -- (i)
  have c1 : m ^ 2 ≤ Zp := by
    have : 60 * W * m ^ 2 ≤ 60 * W * Zp := by linarith
    exact le_of_mul_le_mul_left this (by positivity)
  have c2 : Zp + m ^ 2 ≤ m ^ 3 := by
    have : 60 * W * (Zp + m ^ 2) ≤ 60 * W * m ^ 3 := by linarith
    exact le_of_mul_le_mul_left this (by positivity)
  -- (ii)
  have hS1 : 60 * W * m * Sg < Q * (K + 5) := by
    have := mul_lt_mul_of_pos_left (lt_of_le_of_lt (le_abs_self Sg) hSg) (by positivity : (0 : ℤ) < 60 * W * m)
    rw [hQ]; linarith
  have hS2 : -(Q * (K + 5)) < 60 * W * m * Sg := by
    have := mul_lt_mul_of_pos_left (lt_of_le_of_lt (neg_le_abs Sg) hSg) (by positivity : (0 : ℤ) < 60 * W * m)
    rw [hQ]; linarith
  have hzt : 60 * W * (Zp + m * T) = 60 * W * Zp + 60 * τn * m ^ 3 - 60 * W * m ^ 3 * bit +
      60 * W * m * Sg := by
    rw [hT]; linear_combination (60 * m * τn) * hWN
  have c3 : 0 < Zp + m * T := by
    have : 60 * W * 0 < 60 * W * (Zp + m * T) := by linarith
    exact lt_of_mul_lt_mul_left this (by positivity)
  have c4 : Zp + m * T < m ^ 3 := by
    have : 60 * W * (Zp + m * T) < 60 * W * m ^ 3 := by linarith
    exact lt_of_mul_lt_mul_left this (by positivity)
  have hTb : |T| < m ^ 2 := by
    rw [abs_lt]; constructor
    · have : m * (-(m ^ 2)) < m * T := by linarith
      exact lt_of_mul_lt_mul_left this hm.le
    · have : m * T < m * m ^ 2 := by linarith
      exact lt_of_mul_lt_mul_left this hm.le
  -- the address
  have hd := hδ hTb
  have hd1 := lt_of_le_of_lt (le_abs_self δU) hd
  have hd2 := lt_of_le_of_lt (neg_le_abs δU) hd
  obtain ⟨c, hc⟩ := haddr
  have hr0' : 0 ≤ Q * r := mul_nonneg hQ0.le hr0
  have hr1' : Q * r < Q * m := mul_lt_mul_of_pos_left hr1 hQ0
  have hc0 : c = 0 := by
    have u1 : Q * m * c < Q * m * 1 := by linarith
    have u2 : Q * m * (-1) < Q * m * c := by linarith
    have v1 := lt_of_mul_lt_mul_left u1 (by positivity)
    have v2 := lt_of_mul_lt_mul_left u2 (by positivity)
    omega
  subst hc0
  refine ⟨c1, c2, c3.le, c4, ?_, ?_⟩
  · have : Q * 7 < Q * r := by linarith
    exact (lt_of_mul_lt_mul_left this hQ0.le).le
  · have : Q * (10 * r) < Q * (m - 70) := by linarith
    have := lt_of_mul_lt_mul_left this hQ0.le
    omega

/-! ## Assembly: §§1–3 against a concrete long end -/

theorem l5_core {m x E : ℕ} {ε A lo hi : ℤ} (w : Lumen.Address.Window m x E ε A lo hi)
    (hcase : (ε = 1 ∧ A = 1 ∧ lo = 2 ∧ hi = (E : ℤ) - 5) ∨ (ε = -1 ∧ A = 3 ∧ lo = -(E : ℤ) ∧ hi = -1))
    (hE : (m : ℤ) ≤ 10 * E) (hg : gN m x = 1)
    {h N a Z : ℤ} (hh : 2 ≤ h) (hmN : (m : ℤ) = h * N) (hsize : 2048 * (h ^ 2 + 2) ^ 2 ≤ (m : ℤ))
    (ha1 : 1 ≤ a) (hah : a < h) (hcop : IsCoprime a h) (hZ : Z = 1 ∨ Z = -1)
    (hx : (x : ℤ) = Z + a * N) (hco : IsCoprime (x : ℤ) (m : ℤ)) : False := by
  have hε : ε = 1 ∨ ε = -1 := by
    rcases hcase with ⟨h1, -⟩ | ⟨h1, -⟩
    · exact Or.inl h1
    · exact Or.inr h1
  have hh0 : 0 < h := by omega
  have hW0 : 0 < h ^ 2 := by positivity
  have hm0 : (0 : ℤ) < m := by
    have : (0 : ℤ) < (h ^ 2 + 2) ^ 2 := by positivity
    linarith only [this, hsize]
  have hmN' : 0 < m := by exact_mod_cast hm0
  have hN0 : 0 < N := by
    by_contra hc
    rw [not_lt] at hc
    nlinarith only [hc, hh0, hmN, hm0]
  -- §1: c, B, ψ, e, X = x³, s = 1 + cN
  obtain ⟨c, B, hcB, hc0, hch⟩ : ∃ c B : ℤ, 2 * Z * a + a ^ 2 * N = c + h * B ∧ 0 ≤ c ∧ c < h :=
    ⟨(2 * Z * a + a ^ 2 * N) % h, (2 * Z * a + a ^ 2 * N) / h,
      by have := Int.ediv_mul_add_emod (2 * Z * a + a ^ 2 * N) h; linarith only [this],
      Int.emod_nonneg _ (by omega), Int.emod_lt_of_pos _ hh0⟩
  obtain ⟨ψ, hψ⟩ : ∃ ψ : ℤ, ψ = 3 * Z * a ^ 2 + a ^ 3 * N := ⟨_, rfl⟩
  obtain ⟨e, he⟩ : ∃ e : ℤ, e = 3 * a + N * ψ := ⟨_, rfl⟩
  obtain ⟨X, hX⟩ : ∃ X : ℤ, X = (x : ℤ) ^ 3 := ⟨_, rfl⟩
  have hxs : (x : ℤ) ^ 2 = (1 + c * N) + (m : ℤ) * B := by
    rw [hx, hmN]
    rcases hZ with rfl | rfl
    · linear_combination N * hcB
    · linear_combination N * hcB
  have hxh : IsCoprime (x : ℤ) h := by
    rw [hmN] at hco; exact hco.of_mul_right_left
  have hsc : IsCoprime (1 + c * N) h := by
    have := (hxh.pow_left (m := 2)).add_mul_left_left (-(N * B))
    convert this using 1
    rw [hxs, hmN]; ring
  have hcev : Even h → Even c := l5_c_even hZ hmN hx hcop hco hcB
  obtain ⟨u, ⟨q₂, hq₂⟩, hu2⟩ := l5_u hsc hcev
  obtain ⟨R, hRdef⟩ : ∃ R : ℤ, R = 1 + u * N := ⟨_, rfl⟩
  have hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] := by
    apply Int.modEq_iff_dvd.mpr
    refine ⟨-(q₂ + B * R), ?_⟩
    rw [hxs, hRdef, hmN]
    linear_combination (-N) * hq₂
  have hX' : X = Z + N * e := by
    rw [hX, hx, he, hψ]; rcases hZ with rfl | rfl <;> ring
  have hsel1 : u * X = a - e + h * ((x : ℤ) * q₂ + B * x + u * x * N * B) := by
    rw [hX, he, hψ, hx]
    rcases hZ with rfl | rfl
    · linear_combination (1 + a * N) * hq₂ + (1 + a * N) * (1 + u * N) * hcB
    · linear_combination (-1 + a * N) * hq₂ + (-1 + a * N) * (1 + u * N) * hcB
  obtain ⟨αa, βa, hαβ⟩ := hcop
  -- §2: the selection
  obtain ⟨P, hP⟩ : ∃ P : ℤ, P = ψ - ε * c * h := ⟨_, rfl⟩
  obtain ⟨A', hA'⟩ : ∃ A' : ℤ, A' = 60 * ε * (c * h + a ^ 2) + 60 * h * u * ε * B := ⟨_, rfl⟩
  obtain ⟨ks, hsel⟩ := l5_select h e X P A' a u αa (-βa) ((x : ℤ) * q₂ + B * x + u * x * N * B) hh0
    (by linear_combination hαβ) hu2 hsel1
  obtain ⟨bit, Lp, Rp, hLR, y, hy, hf1, hf2, hf3⟩ : ∃ bit Lp Rp : ℤ,
      ((bit = 0 ∧ Lp = 0 ∧ Rp = l5_cut h e P ks) ∨ (bit = 1 ∧ Lp = l5_cut h e P ks ∧ Rp = 60 * h ^ 2)) ∧
      ∃ y : ℤ, y ≡ l5_loc h e X P A' u ks bit [ZMOD 60 * h ^ 2] ∧ Lp + 2 * h ^ 2 ≤ Rp ∧
        y + 2 * h ^ 2 ≤ Rp ∧ Lp + 2 * h ^ 2 ≤ y + 6 * h ^ 2 := by
    rcases hsel with hs | hs
    · exact ⟨0, 0, _, Or.inl ⟨rfl, rfl, rfl⟩, hs⟩
    · exact ⟨1, _, _, Or.inr ⟨rfl, rfl, rfl⟩, hs⟩
  -- the representative k₀ of the selected class
  obtain ⟨β, k₀, l₁, hk₀, hεk⟩ : ∃ β k₀ l₁ : ℤ, ks + h ^ 2 * l₁ = k₀ ∧
      ((ε = 1 ∧ β = 0 ∧ 2 ≤ k₀ ∧ k₀ ≤ h ^ 2 + 1) ∨ (ε = -1 ∧ β = 1 ∧ -(h ^ 2) ≤ k₀ ∧ k₀ ≤ -1)) := by
    rcases hε with rfl | rfl
    · refine ⟨0, 2 + (ks - 2) % h ^ 2, -((ks - 2) / h ^ 2), ?_, Or.inl ⟨rfl, rfl, ?_, ?_⟩⟩
      · have := Int.ediv_mul_add_emod (ks - 2) (h ^ 2); linarith only [this]
      · have := Int.emod_nonneg (ks - 2) hW0.ne'; linarith only [this]
      · have := Int.emod_lt_of_pos (ks - 2) hW0; linarith only [this]
    · refine ⟨1, -(h ^ 2) + (ks + h ^ 2) % h ^ 2, -((ks + h ^ 2) / h ^ 2), ?_, Or.inr ⟨rfl, rfl, ?_, ?_⟩⟩
      · have := Int.ediv_mul_add_emod (ks + h ^ 2) (h ^ 2); linarith only [this]
      · have := Int.emod_nonneg (ks + h ^ 2) hW0.ne'; linarith only [this]
      · have := Int.emod_lt_of_pos (ks + h ^ 2) hW0; linarith only [this]
  have hεβ : (ε = 1 ∧ β = 0) ∨ (ε = -1 ∧ β = 1) := by
    rcases hεk with ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩
    · exact Or.inl ⟨h1, h2⟩
    · exact Or.inr ⟨h1, h2⟩
  have hp1 := l5_period h N m e X P A' u ks bit l₁ Z a ψ hh0 hmN hX' he
  dsimp only at hp1
  rw [hk₀] at hp1
  obtain ⟨hcut0, hloc0, -⟩ := hp1
  -- §3: the sizes
  obtain ⟨q, hq0, hq1, hq2⟩ : ∃ q : ℤ, 0 ≤ q ∧ q ^ 2 ≤ 2 * m ∧ 2 * (m : ℤ) < (q + 1) ^ 2 :=
    ⟨(Nat.sqrt (2 * m) : ℤ), by positivity, by exact_mod_cast Nat.sqrt_le' (2 * m),
      by exact_mod_cast Nat.lt_succ_sqrt' (2 * m)⟩
  obtain ⟨hn2, hnm, hbudget⟩ := l5_sizes hh hsize hq0 hq1 hq2
  obtain ⟨n, hn⟩ : ∃ n : ℤ, n = q / h ^ 2 + 2 := ⟨_, rfl⟩
  rw [← hn] at hn2 hnm hbudget
  obtain ⟨K, hK⟩ : ∃ K : ℤ, K = h ^ 2 * (n + 1) + 1 := ⟨_, rfl⟩
  have hbud : 30 * ((h ^ 2) ^ 2 * (n + 2) + 2 * (K + 12)) ≤ m := by rw [hK]; linarith only [hbudget]
  have hK0 : 0 ≤ K := by
    have : 0 ≤ h ^ 2 * (n + 1) := mul_nonneg (sq_nonneg h) (by linarith only [hn2])
    rw [hK]; linarith only [this]
  -- the sweep
  obtain ⟨κ, hκ⟩ : ∃ κ : ℤ, κ = (m : ℤ) * (h ^ 2) ^ 2 * β +
      ε * ((m : ℤ) * (h ^ 2 * k₀ + l5_tri (h ^ 2) + 3 * a * h * Z) + h ^ 2) := ⟨_, rfl⟩
  have hκb := l5_kappa (m := (m : ℤ)) hh ha1 hah hZ hm0 hεk
  rw [← hκ] at hκb
  obtain ⟨hκ1, hκ2⟩ := hκb
  set f : ℕ → ℤ := fun t => 60 * h ^ 2 * m * ((m : ℤ) * (h ^ 2) ^ 2 * l5_tri t + t * κ) with hfdef
  have hf0 : f 0 = 0 := by simp [f, l5_tri]
  have hfstep : ∀ t : ℕ, f (t + 1) = f t + 60 * h ^ 2 * m * ((m : ℤ) * (h ^ 2) ^ 2 * t + κ) := by
    intro t
    have t1 := l5_twice ((t : ℤ) + 1)
    have t0 := l5_twice (t : ℤ)
    have htt : l5_tri ((t : ℤ) + 1) = l5_tri t + t := by linarith only [t1, t0]
    simp only [f]; push_cast; rw [htt]; ring
  obtain ⟨nN, hnN⟩ : ∃ nN : ℕ, (nN : ℤ) = n := ⟨n.toNat, Int.toNat_of_nonneg (by omega)⟩
  set S : ℤ := 60 * h ^ 2 * m * ((m : ℤ) * (h ^ 2) ^ 2 * (n + 2)) with hSdef
  have hmh : 0 ≤ (m : ℤ) * (h ^ 2) ^ 2 := by positivity
  have hstep : ∀ t, t < nN → f (t + 1) ≤ f t + S := by
    intro t ht
    rw [hfstep t]
    have ht0 : (t : ℤ) < nN := by exact_mod_cast ht
    have ht' : (t : ℤ) ≤ n - 1 := by linarith only [ht0, hnN]
    have i1 := mul_le_mul_of_nonneg_left ht' hmh
    have i2a : h ^ 2 ≤ (h ^ 2) ^ 2 := by
      have h1 : 1 ≤ h ^ 2 := by linarith only [hW0]
      have := mul_le_mul_of_nonneg_left h1 (sq_nonneg h)
      linarith only [this]
    have i2b := mul_le_mul_of_nonneg_right (show (1 : ℤ) ≤ m by omega) (sq_nonneg (h ^ 2))
    have i3 : (m : ℤ) * (h ^ 2) ^ 2 * t + κ ≤ (m : ℤ) * (h ^ 2) ^ 2 * (n + 2) := by
      linarith only [i1, i2a, i2b, hκ2]
    have := mul_le_mul_of_nonneg_left i3 (by positivity : (0 : ℤ) ≤ 60 * h ^ 2 * m)
    rw [hSdef]; linarith only [this]
  have hfn : 60 * h ^ 2 * (m : ℤ) ^ 3 ≤ f nN := by
    simp only [f]
    rw [hnN]
    have i1 := mul_le_mul_of_nonneg_left hnm hm0.le
    have i2 : 0 ≤ n * κ := mul_nonneg (by linarith only [hn2]) (by linarith only [hκ1])
    have i3 : (m : ℤ) * m ≤ (m : ℤ) * (h ^ 2) ^ 2 * l5_tri n + n * κ := by linarith only [i1, i2]
    have := mul_le_mul_of_nonneg_left i3 (by positivity : (0 : ℤ) ≤ 60 * h ^ 2 * m)
    linarith only [this]
  -- the target interval of §2, shortened by (K + 12)/m
  have hcutks : l5_cut h e P ks = 60 * (h ^ 2 - (P + h * e * ks) % h ^ 2) := rfl
  have hτks0 := Int.emod_nonneg (P + h * e * ks) hW0.ne'
  have hτks1 := Int.emod_lt_of_pos (P + h * e * ks) hW0
  have hLp0 : 0 ≤ Lp := by
    rcases hLR with ⟨-, rfl, -⟩ | ⟨-, rfl, -⟩
    · exact le_rfl
    · rw [hcutks]; linarith only [hτks1]
  have hRp1 : Rp ≤ 60 * h ^ 2 := by
    rcases hLR with ⟨-, -, rfl⟩ | ⟨-, -, rfl⟩
    · rw [hcutks]; linarith only [hτks0]
    · exact le_rfl
  have hm3 : (0 : ℤ) < (m : ℤ) ^ 3 := by positivity
  set μU : ℤ := 60 * h ^ 2 * (m : ℤ) ^ 2 * (K + 12) with hμU
  have hμ0 : 0 < μU := by positivity
  have hlh : 2 * h ^ 2 ≤ min Rp (y + 6 * h ^ 2) - max Lp y := by
    have hmx : max Lp y ≤ min (Rp - 2 * h ^ 2) (y + 6 * h ^ 2 - 2 * h ^ 2) :=
      max_le (le_min (by linarith only [hf1]) (by linarith only [hf3]))
        (le_min (by linarith only [hf2]) (by linarith only [hW0]))
    rw [min_sub_sub_right] at hmx
    linarith only [hmx]
  have hS0 : 0 < S := by
    have : 0 < n + 2 := by linarith only [hn2]
    positivity
  have htlo : 0 ≤ max Lp y * (m : ℤ) ^ 3 + μU := by
    have := mul_nonneg (le_trans hLp0 (le_max_left Lp y)) hm3.le
    linarith only [this, hμ0]
  have hthi : min Rp (y + 6 * h ^ 2) * (m : ℤ) ^ 3 - μU < 60 * h ^ 2 * (m : ℤ) ^ 3 := by
    have := mul_le_mul_of_nonneg_right (le_trans (min_le_left Rp (y + 6 * h ^ 2)) hRp1) hm3.le
    linarith only [this, hμ0]
  have hSle : S ≤ (min Rp (y + 6 * h ^ 2) * (m : ℤ) ^ 3 - μU) - (max Lp y * (m : ℤ) ^ 3 + μU) + 1 := by
    have i1 := mul_le_mul_of_nonneg_right hlh hm3.le
    have i2 := mul_le_mul_of_nonneg_left hbud (by positivity : (0 : ℤ) ≤ 2 * h ^ 2 * (m : ℤ) ^ 2)
    rw [hSdef, hμU]
    linarith only [i1, i2]
  obtain ⟨Zp0, hZp0⟩ : ∃ Zp0 : ℤ, Zp0 =
      ((x : ℤ) ^ 3 * ((m : ℤ) ^ 2 * l5_tri k₀ + m * k₀ + 1) + ε * (x : ℤ) ^ 2 * (m : ℤ) ^ 2) % (m : ℤ) ^ 3 :=
    ⟨_, rfl⟩
  obtain ⟨t, ht, hlo_t, hhi_t⟩ := l5_hit (60 * h ^ 2 * (m : ℤ) ^ 3) S (60 * h ^ 2 * Zp0)
    (max Lp y * (m : ℤ) ^ 3 + μU) (min Rp (y + 6 * h ^ 2) * (m : ℤ) ^ 3 - μU) Z f nN hZ hS0 hf0 hstep hfn
    htlo hthi hSle
  -- the hit position k
  have hsw := l5_sweep (m := (m : ℤ)) (x := (x : ℤ)) (P := P) (A' := A') (u := u) (k₀ := k₀) (bit := bit)
    (X := X) (e := e) (ψ := ψ) (β := β) (t : ℤ) hh0 hZ hεβ hmN hx hX hψ he
  obtain ⟨hcut1, hloc1, hdvd⟩ := hsw
  obtain ⟨k, hk⟩ : ∃ k : ℤ, k = k₀ + ε * h ^ 2 * t := ⟨_, rfl⟩
  rw [← hk] at hcut1 hloc1 hdvd
  rw [hX] at hdvd
  obtain ⟨Φ, hΦ⟩ : ∃ Φ : ℤ, Φ = (x : ℤ) ^ 3 * ((m : ℤ) ^ 2 * l5_tri k + m * k + 1) := ⟨_, rfl⟩
  obtain ⟨Zp, hZp⟩ : ∃ Zp : ℤ, Zp = (Φ + ε * (x : ℤ) ^ 2 * (m : ℤ) ^ 2) % (m : ℤ) ^ 3 := ⟨_, rfl⟩
  have hZpa := Int.emod_nonneg (Φ + ε * (x : ℤ) ^ 2 * (m : ℤ) ^ 2) hm3.ne'
  have hZpb := Int.emod_lt_of_pos (Φ + ε * (x : ℤ) ^ 2 * (m : ℤ) ^ 2) hm3
  rw [← hZp] at hZpa hZpb
  have hmod : (60 * h ^ 2 * Zp0 + Z * f t) % (60 * h ^ 2 * (m : ℤ) ^ 3) = 60 * h ^ 2 * Zp := by
    have hdv : 60 * h ^ 2 * (m : ℤ) ^ 3 ∣ 60 * h ^ 2 * Zp - (60 * h ^ 2 * Zp0 + Z * f t) := by
      obtain ⟨c1, hc1⟩ := hdvd
      have e1 := Int.ediv_mul_add_emod (Φ + ε * (x : ℤ) ^ 2 * (m : ℤ) ^ 2) ((m : ℤ) ^ 3)
      have e2 := Int.ediv_mul_add_emod
        ((x : ℤ) ^ 3 * ((m : ℤ) ^ 2 * l5_tri k₀ + m * k₀ + 1) + ε * (x : ℤ) ^ 2 * (m : ℤ) ^ 2) ((m : ℤ) ^ 3)
      rw [← hZp] at e1
      rw [← hZp0] at e2
      refine ⟨c1 - (Φ + ε * (x : ℤ) ^ 2 * (m : ℤ) ^ 2) / (m : ℤ) ^ 3 +
        ((x : ℤ) ^ 3 * ((m : ℤ) ^ 2 * l5_tri k₀ + m * k₀ + 1) + ε * (x : ℤ) ^ 2 * (m : ℤ) ^ 2) / (m : ℤ) ^ 3, ?_⟩
      simp only [f]
      rw [hΦ] at e1 ⊢
      linear_combination (60 * h ^ 2) * e1 - (60 * h ^ 2) * e2 + (60 * h ^ 2) * hc1 -
        (Z * 60 * h ^ 2 * m * t) * hκ
    have hme := (Int.modEq_iff_dvd.mpr hdv).eq
    rw [hme]
    exact Int.emod_eq_of_lt (mul_nonneg (by positivity) hZpa) (mul_lt_mul_of_pos_left hZpb (by positivity))
  rw [hmod] at hlo_t hhi_t
  -- τ, ⌊Ψ/W⌋ and j at k
  obtain ⟨τn, hτdef⟩ : ∃ τn : ℤ, τn = (P + h * e * k) % h ^ 2 := ⟨_, rfl⟩
  obtain ⟨fl, hfldef⟩ : ∃ fl : ℤ, fl = (P + h * e * k) / h ^ 2 := ⟨_, rfl⟩
  have hΨ : P + h * e * k = h ^ 2 * fl + τn := by
    have := Int.ediv_mul_add_emod (P + h * e * k) (h ^ 2)
    rw [hτdef, hfldef]; linarith only [this]
  have hτ0 : 0 ≤ τn := by rw [hτdef]; exact Int.emod_nonneg _ hW0.ne'
  have hτ1 : τn < h ^ 2 := by rw [hτdef]; exact Int.emod_lt_of_pos _ hW0
  have hcutk : l5_cut h e P k = 60 * (h ^ 2 - τn) := by rw [hτdef]; rfl
  have hidx : l5_index h e X P k = X * l5_tri k + fl := by rw [hfldef]; rfl
  obtain ⟨j, hj⟩ : ∃ j : ℤ, j = X * l5_tri k + fl - ε * B + bit := ⟨_, rfl⟩
  obtain ⟨T, hTdef⟩ : ∃ T : ℤ, T = Φ - ε * (x : ℤ) ^ 2 * m - j * (m : ℤ) ^ 2 := ⟨_, rfl⟩
  have hTeq : T = N ^ 2 * τn + ((m : ℤ) * (Z * k - ε) + 3 * a * N + Z) - (m : ℤ) ^ 2 * bit := by
    have := l5_T_eq (bit := bit) hZ hε hmN hx hcB hψ he hX hP hΨ
    rw [hTdef, hj, hΦ, ← hX]
    linarith only [this]
  -- the address
  have hlocj : l5_loc h e X P A' u k bit = 60 * ε * (c * h + a ^ 2) - 60 * h * u * j := by
    unfold l5_loc; rw [hidx, hA', hj]; ring
  have hyk : y ≡ l5_loc h e X P A' u k bit [ZMOD 60 * h ^ 2] := hy.trans (hloc0.symm.trans hloc1.symm)
  obtain ⟨c3, hc3⟩ := Int.ModEq.dvd hyk
  rw [hlocj] at hc3
  have haddr0 := l5_addr_eq (j := j) (u := u) (Φ := Φ) hZ hε hmN hx hcB hRdef hTdef
  have eR := Int.ediv_mul_add_emod (R * j) (m : ℤ)
  have eY := Int.ediv_mul_add_emod (Φ + ε * (x : ℤ) ^ 2 * (m : ℤ) ^ 2) ((m : ℤ) ^ 3)
  rw [← hZp] at eY
  -- the bounds of the hit position
  have hcut_eq : l5_cut h e P ks = 60 * (h ^ 2 - τn) := by rw [← hcut0, ← hcut1, hcutk]
  have hLR' : (bit = 0 ∧ Lp = 0 ∧ Rp = 60 * (h ^ 2 - τn)) ∨
      (bit = 1 ∧ Lp = 60 * (h ^ 2 - τn) ∧ Rp = 60 * h ^ 2) := by
    rw [← hcut_eq]; exact hLR
  have ht' : (t : ℤ) ≤ n := by
    have : (t : ℤ) ≤ nN := by exact_mod_cast ht
    linarith only [this, hnN]
  have hth := mul_le_mul_of_nonneg_left ht' hW0.le
  have hth0 : 0 ≤ h ^ 2 * (t : ℤ) := by positivity
  have hkK : -K ≤ k ∧ k ≤ K := by
    rcases hεk with ⟨rfl, -, h1, h2⟩ | ⟨rfl, -, h1, h2⟩
    · constructor <;> linarith only [h1, h2, hth, hth0, hk, hK]
    · constructor <;> linarith only [h1, h2, hth, hth0, hk, hK]
  have hSg : |(m : ℤ) * (Z * k - ε) + 3 * a * N + Z| < (m : ℤ) * (K + 5) := by
    have p1 := mul_le_mul_of_nonneg_left hkK.2 hm0.le
    have p2 := mul_le_mul_of_nonneg_left hkK.1 hm0.le
    have p3 : a * N ≤ (h - 1) * N := mul_le_mul_of_nonneg_right (by omega) hN0.le
    have p4 : 0 ≤ a * N := by positivity
    rw [abs_lt]
    rcases hZ with rfl | rfl <;> rcases hε with rfl | rfl <;> constructor <;>
      linarith only [p1, p2, p3, p4, hmN, hm0, hN0]
  have hδ : |T| < (m : ℤ) ^ 2 →
      |60 * h ^ 2 * (T + ε * (m : ℤ) ^ 2 + ε * m) + 120 * h * a * Z * ε * (m : ℤ) ^ 2| <
        5 * (60 * h ^ 2 * (m : ℤ) ^ 2) := by
    intro hT
    rw [abs_lt] at hT
    have p1 := mul_lt_mul_of_pos_left hT.2 (by positivity : (0 : ℤ) < 60 * h ^ 2)
    have p2 := mul_lt_mul_of_pos_left hT.1 (by positivity : (0 : ℤ) < 60 * h ^ 2)
    have p3 : h * a ≤ h * (h - 1) := mul_le_mul_of_nonneg_left (by omega) hh0.le
    have p4 := mul_le_mul_of_nonneg_right p3 (by positivity : (0 : ℤ) ≤ 120 * (m : ℤ) ^ 2)
    have p5 : (m : ℤ) ≤ (m : ℤ) ^ 2 := by
      have := mul_le_mul_of_nonneg_left (show (1 : ℤ) ≤ m by linarith only [hm0]) hm0.le
      linarith only [this]
    have p6 := mul_le_mul_of_nonneg_left p5 (by positivity : (0 : ℤ) ≤ 60 * h ^ 2)
    have p7 : 0 ≤ h * a * (120 * (m : ℤ) ^ 2) := by positivity
    have p8 : 0 ≤ h * (m : ℤ) ^ 2 := by positivity
    have p9 : 0 ≤ 60 * h ^ 2 * (m : ℤ) := by positivity
    have p10 : 0 ≤ 60 * h ^ 2 * (m : ℤ) ^ 2 := by positivity
    rw [abs_lt]
    rcases hZ with rfl | rfl <;> rcases hε with rfl | rfl <;> constructor <;>
      linarith only [p1, p2, p4, p6, p7, p8, p9, p10]
  have hfin := l5_final (m := (m : ℤ)) (W := h ^ 2) (N := N) (K := K) (τn := τn) (bit := bit) (Zp := Zp)
    (T := T) (Sg := (m : ℤ) * (Z * k - ε) + 3 * a * N + Z) (Lp := Lp) (Rp := Rp) (y := y)
    (r := (R * j) % (m : ℤ))
    (δU := 60 * h ^ 2 * (T + ε * (m : ℤ) ^ 2 + ε * m) + 120 * h * a * Z * ε * (m : ℤ) ^ 2)
    hm0 hW0 hK0 hτ0 hτ1 hLR' hZpa hZpb
    (by have := mul_le_mul_of_nonneg_right (le_max_left Lp y) hm3.le; rw [hμU] at hlo_t; linarith only [this, hlo_t])
    (by have := mul_le_mul_of_nonneg_right (le_max_right Lp y) hm3.le; rw [hμU] at hlo_t; linarith only [this, hlo_t])
    (by have := mul_le_mul_of_nonneg_right (min_le_left Rp (y + 6 * h ^ 2)) hm3.le
        rw [hμU] at hhi_t; linarith only [this, hhi_t])
    (by have := mul_le_mul_of_nonneg_right (min_le_right Rp (y + 6 * h ^ 2)) hm3.le
        rw [hμU] at hhi_t; linarith only [this, hhi_t])
    (by rw [hmN]; ring) hTeq hSg hδ (Int.emod_nonneg _ hm0.ne') (Int.emod_lt_of_pos _ hm0)
    ⟨(Φ + ε * (x : ℤ) ^ 2 * (m : ℤ) ^ 2) / (m : ℤ) ^ 3 - ε * B - c3 - (R * j) / (m : ℤ), by
      linear_combination haddr0 - (m : ℤ) ^ 3 * hc3 - (60 * h ^ 2) * eY + (60 * h ^ 2 * (m : ℤ) ^ 2) * eR⟩
  obtain ⟨c1, c2, c3', c4, c5, c6⟩ := hfin
  -- the window
  have hKE : K + 5 ≤ (E : ℤ) := by
    have : 0 ≤ (h ^ 2) ^ 2 * (n + 2) := mul_nonneg (by positivity) (by linarith only [hn2])
    linarith only [this, hbud, hE]
  have hkw : lo ≤ k ∧ k ≤ hi := by
    rcases hcase with ⟨rfl, -, rfl, rfl⟩ | ⟨rfl, -, rfl, rfl⟩
    · rcases hεk with ⟨-, -, h1, h2⟩ | ⟨h1, -⟩
      · constructor <;> linarith only [h1, h2, hth, hth0, hk, hK, hKE]
      · norm_num at h1
    · rcases hεk with ⟨h1, -⟩ | ⟨-, -, h1, h2⟩
      · norm_num at h1
      · constructor <;> linarith only [h1, h2, hth, hth0, hk, hK, hKE]
  have haw : A ≤ (R * j) % (m : ℤ) ∧ (R * j) % (m : ℤ) ≤ A + E - 5 := by
    rcases hcase with ⟨-, rfl, -⟩ | ⟨-, rfl, -⟩ <;> constructor <;> linarith only [c5, c6, hE]
  exact l5_collide w hmN' hg hR hkw.1 hkw.2 haw.1 haw.2 (Int.mod_modEq (R * j) (m : ℤ)) hΦ hZp hTdef
    c1 c2 c3' c4

/-- **D2 `unit_arcs`** (C12.60, §§1–3): units `x = Z + aN`, `Z = ±1`, `m = hN ≥ 2048(h² + 2)²`, `h ≥ 2`,
`1 ≤ a < h`, `gcd(a, h) = 1`, have no long end -/
theorem unit_arcs {m h N a x : ℕ} {Z : ℤ} (hh : 2 ≤ h) (hmN : m = h * N) (hsize : 2048 * (h ^ 2 + 2) ^ 2 ≤ m)
    (ha1 : 1 ≤ a) (hah : a < h) (hcop : Nat.Coprime a h) (hZ : Z = 1 ∨ Z = -1)
    (hx : (x : ℤ) = Z + a * N) (hxm : x < m) (hco : Nat.Coprime x m) : ¬ Long (m + 1) x := by
  intro hL
  have hm440 : 440 < m := by nlinarith
  have hN2 : 2 ≤ N := by
    by_contra hc
    rw [not_le] at hc
    have : m ≤ h * 1 := by rw [hmN]; exact Nat.mul_le_mul_left h (by omega)
    nlinarith
  have hx1 : 1 ≤ x := by
    have : (1 : ℤ) ≤ x := by
      rw [hx]
      have : (2 : ℤ) ≤ N := by exact_mod_cast hN2
      have : (1 : ℤ) ≤ a := by exact_mod_cast ha1
      rcases hZ with rfl | rfl <;> nlinarith
    exact_mod_cast this
  have hg : gN m x = 1 := Nat.Coprime.symm (Nat.Coprime.pow_left 2 hco)
  have hE : (m : ℤ) ≤ 10 * (bar m : ℤ) := by
    have : m ≤ 10 * bar m := by unfold bar cdiv; omega
    exact_mod_cast this
  have hcopZ : IsCoprime (a : ℤ) (h : ℤ) := Nat.isCoprime_iff_coprime.mpr hcop
  have hcoZ : IsCoprime (x : ℤ) (m : ℤ) := Nat.isCoprime_iff_coprime.mpr hco
  have hmNZ : (m : ℤ) = (h : ℤ) * N := by exact_mod_cast hmN
  have hsizeZ : 2048 * ((h : ℤ) ^ 2 + 2) ^ 2 ≤ (m : ℤ) := by exact_mod_cast hsize
  unfold Long at hL
  rw [Nat.add_sub_cancel] at hL
  rcases hL with hJ | hK
  · have w := Lumen.Address.low (by omega) hx1 hxm hJ
    exact l5_core w (Or.inr ⟨rfl, rfl, rfl, rfl⟩) hE hg (by exact_mod_cast hh) hmNZ hsizeZ
      (by exact_mod_cast ha1) (by exact_mod_cast hah) hcopZ hZ hx hcoZ
  · have hE8 : 8 ≤ bar m := by unfold bar cdiv; omega
    have w := Lumen.Address.high (by omega) hx1 hxm hE8 hK
    exact l5_core w (Or.inl ⟨rfl, rfl, rfl, rfl⟩) hE hg (by exact_mod_cast hh) hmNZ hsizeZ
      (by exact_mod_cast ha1) (by exact_mod_cast hah) hcopZ hZ hx hcoZ

end F12S.R9
