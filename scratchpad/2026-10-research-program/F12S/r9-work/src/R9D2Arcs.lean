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
    first | rfl | norm_cast | (congr 1 <;> norm_cast) | simp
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

end F12S.R9
