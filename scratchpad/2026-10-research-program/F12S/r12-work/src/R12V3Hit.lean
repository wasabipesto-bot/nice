import R12Defs

/-!
# Round 12, leg L24 (V3 `arc_hit`), builder 4

ND §5 "Hitting the interval". Notation: `λ = side`, `l = 48`, `R = 18432`, `m = 3qn`, `c = αm = h|e|n`,
`x = c + e`, `g = e²`; the square coordinate at the package address `a` is `N(a) = [s·a + λB − [λ<0]]_m`
(ND's position `p = a + λ`); the cube phase is `phase = z + D(k) + ε(k)` with `D(k)` an integer.
-/

namespace F12S.R12

open Real F12S Lumen.Address

/-! ## The fields of `arcLen`, named -/

def v3_al (q h : ℕ) (e : ℤ) : ℚ := ((h : ℚ) * ((|e| : ℤ) : ℚ)) / (3 * (q : ℚ))

def v3_b0 (m q h : ℕ) (e : ℤ) : ℚ := v3_al q h e ^ 2 * (m : ℚ) + 2 * v3_al q h e * (e : ℚ)

def v3_off (m q h : ℕ) (e side : ℤ) : ℤ :=
  side * (⌊v3_b0 m q h e⌋ - e ^ 2) - (if side < 0 then 1 else 0)

def v3_cut (m q h : ℕ) (e side : ℤ) : ℚ :=
  if side < 0 then Int.fract (v3_b0 m q h e) else 1 - Int.fract (v3_b0 m q h e)

def v3_z (m q h : ℕ) (e κ16 : ℤ) (k₀ : ℕ) : ℚ :=
  (e : ℚ) ^ 3 * ((k₀ : ℚ) * ((k₀ : ℚ) - 1) / 2) +
    (v3_al q h e ^ 3 * (m : ℚ) ^ 2 + 3 * v3_al q h e ^ 2 * (e : ℚ) * (m : ℚ) +
      3 * v3_al q h e * ((e ^ 2 : ℤ) : ℚ)) * (k₀ : ℚ) +
    v3_al q h e ^ 3 * (m : ℚ) + 3 * v3_al q h e ^ 2 * (e : ℚ) + (e : ℚ) ^ 3 * (κ16 : ℚ) / 16

def v3_dl (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ : Bool) : ℤ :=
  ⌊v3_z m q h e κ16 k₀⌋ + (if c₀ then 1 else 0) - v3_off m q h e side - (if a₀ then 1 else 0)

def v3_p0 (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ : Bool) : ℤ :=
  (v3_dl m q h e side κ16 k₀ a₀ c₀ / e ^ 2) % 48

def v3_start (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ : Bool) : ℚ :=
  Int.fract (Int.fract (v3_b0 m q h e) * ((v3_p0 m q h e side κ16 k₀ a₀ c₀ : ℚ) - (side : ℚ)) +
    (side : ℚ) * v3_al q h e ^ 2)

def v3_lo (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool) : ℚ :=
  max (max 0 (if a₀ then v3_cut m q h e side else 0))
    (max (if c₀ then 1 - Int.fract (v3_z m q h e κ16 k₀) else 0)
      (v3_start m q h e side κ16 k₀ a₀ c₀ - (if mv then 1 else 0)))

def v3_hi (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool) : ℚ :=
  min (min 1 (if a₀ then 1 else v3_cut m q h e side))
    (min (if c₀ then 1 else 1 - Int.fract (v3_z m q h e κ16 k₀))
      (v3_start m q h e side κ16 k₀ a₀ c₀ + 888 / 10000 * ((e ^ 2 : ℤ) : ℚ) - (if mv then 1 else 0)))

theorem v3_arcLen (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool) :
    arcLen m q h e side κ16 k₀ a₀ c₀ mv =
      if e ^ 2 ∣ v3_dl m q h e side κ16 k₀ a₀ c₀ then
        v3_hi m q h e side κ16 k₀ a₀ c₀ mv - v3_lo m q h e side κ16 k₀ a₀ c₀ mv else -1 := rfl

/-- from a certificate: the class condition and the length -/
theorem v3_cert {m q h : ℕ} {e side κ16 : ℤ} {k₀ : ℕ} {a₀ c₀ mv : Bool}
    (hok : ArcOK m q h e side κ16 k₀ a₀ c₀ mv) :
    (κ16 = 0 ∨ κ16 = side) ∧ k₀ < 18432 ∧ e ^ 2 ∣ v3_dl m q h e side κ16 k₀ a₀ c₀ ∧
      (1 : ℚ) / 100 < v3_hi m q h e side κ16 k₀ a₀ c₀ mv - v3_lo m q h e side κ16 k₀ a₀ c₀ mv := by
  obtain ⟨h1, h2, h3⟩ := hok
  rw [v3_arcLen] at h3
  split_ifs at h3 with hd
  · exact ⟨h1, h2, hd, h3⟩
  · norm_num at h3

/-! ## Digits of a coordinate `V ∈ [0, m)` -/

theorem v3_digit {m : ℕ} (hm : 0 < m) (n : ℤ) (V : ℝ) (h0 : 0 ≤ V) (h1 : V < m) :
    digit m (((n : ℝ) * m + V) / m) = ⌊V + V / m⌋ := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have hf : Int.fract (((n : ℝ) * m + V) / m) = V / m := by
    rw [show ((n : ℝ) * m + V) / m = V / m + n by field_simp; ring]
    rw [Int.fract_add_intCast]
    exact Int.fract_eq_self.mpr ⟨div_nonneg h0 hm'.le, (div_lt_one hm').mpr h1⟩
  unfold digit
  rw [hf]
  congr 1
  field_simp

/-- the floor `⌊W + θ⌋ = W + b` from `b ≤ θ < b + 1` -/
theorem v3_floor (W b : ℤ) (θ : ℝ) (h0 : (b : ℝ) ≤ θ) (h1 : θ < b + 1) :
    ⌊(W : ℝ) + θ⌋ = W + b := by
  rw [Int.floor_eq_iff]
  push_cast
  constructor <;> linarith

/-! ## The square side: `x² = n·Y + g`, `B = ⌊b₀⌋ = x²/m`, `s = x² mod m = n·[Y]_{3q} + g` -/

theorem v3_al_eq {q h n : ℕ} {e : ℤ} (hq : 0 < q) (hn : 0 < n) :
    v3_al q h e = ((h : ℚ) * (|e| : ℤ) * n) / ((3 * q * n : ℕ) : ℚ) := by
  unfold v3_al
  have : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  have : (q : ℚ) ≠ 0 := by exact_mod_cast hq.ne'
  push_cast
  field_simp

theorem v3_b0_eq {q h n : ℕ} {e : ℤ} (hq : 0 < q) (hn : 0 < n) :
    v3_b0 (3 * q * n) q h e = (((h : ℤ) * |e| * ((h : ℤ) * |e| * n + 2 * e) : ℤ) : ℚ) / ((3 * q : ℕ) : ℚ) := by
  unfold v3_b0
  rw [v3_al_eq hq hn]
  have : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  have : (q : ℚ) ≠ 0 := by exact_mod_cast hq.ne'
  push_cast
  field_simp

/-- the square coordinates: `⌊b₀⌋ = x²/m` and `x² = m·⌊b₀⌋ + n·[Y]_{3q} + g` with `0 ≤ n·[Y]_{3q} + g < m` -/
theorem v3_square_data {m q h n : ℕ} {e x : ℤ} (hm : m = 3 * q * n) (hq : 0 < q) (hn : 5 ≤ n)
    (he : e = 1 ∨ e = -1 ∨ e = 2 ∨ e = -2) (hx : x = (h : ℤ) * |e| * n + e) :
    let Y : ℤ := (h : ℤ) * |e| * ((h : ℤ) * |e| * n + 2 * e)
    ⌊v3_b0 m q h e⌋ = Y / (3 * q) ∧
      Int.fract (v3_b0 m q h e) = ((Y % (3 * q) : ℤ) : ℚ) / ((3 * q : ℕ) : ℚ) ∧
      x ^ 2 = (m : ℤ) * (Y / (3 * q)) + (n * (Y % (3 * q)) + e ^ 2) ∧
      0 < n * (Y % (3 * q)) + e ^ 2 ∧ n * (Y % (3 * q)) + e ^ 2 < (m : ℤ) := by
  intro Y
  subst hm
  have hn0 : 0 < n := by omega
  have h3q : (0 : ℤ) < 3 * q := by have : (0 : ℤ) < q := by exact_mod_cast hq
                                   linarith
  have hb := v3_b0_eq (h := h) (e := e) hq hn0
  have hdm := Int.emod_add_ediv_mul Y (3 * q)
  have hr0 := Int.emod_nonneg Y h3q.ne'
  have hr1 := Int.emod_lt_of_pos Y h3q
  have hg1 : 1 ≤ e ^ 2 := by rcases he with h | h | h | h <;> subst h <;> norm_num
  have hg4 : e ^ 2 ≤ 4 := by rcases he with h | h | h | h <;> subst h <;> norm_num
  have hY : (Y : ℚ) / ((3 * q : ℕ) : ℚ) = (Y / (3 * q) : ℤ) + ((Y % (3 * q) : ℤ) : ℚ) / ((3 * q : ℕ) : ℚ) := by
    have h3 : ((3 * q : ℕ) : ℚ) ≠ 0 := by positivity
    field_simp
    have : (Y : ℚ) = ((Y % (3 * q) + Y / (3 * q) * (3 * q) : ℤ) : ℚ) := by rw [hdm]
    rw [this]
    push_cast
    ring
  have hfr0 : (0 : ℚ) ≤ ((Y % (3 * q) : ℤ) : ℚ) / ((3 * q : ℕ) : ℚ) := by
    apply div_nonneg
    · exact_mod_cast hr0
    · positivity
  have hfr1 : ((Y % (3 * q) : ℤ) : ℚ) / ((3 * q : ℕ) : ℚ) < 1 := by
    rw [div_lt_one (by positivity)]
    push_cast
    exact_mod_cast hr1
  have hfl : ⌊v3_b0 (3 * q * n) q h e⌋ = Y / (3 * q) := by
    rw [hb, hY, Int.floor_eq_iff]
    constructor <;> linarith
  refine ⟨hfl, ?_, ?_, ?_, ?_⟩
  · rw [Int.fract, hfl, hb, hY]
    ring
  · rw [hx]
    have : Y = Y % (3 * q) + Y / (3 * q) * (3 * q) := hdm.symm
    push_cast
    linear_combination (n : ℤ) * this
  · have : (0 : ℤ) ≤ n * (Y % (3 * q)) := mul_nonneg (by positivity) hr0
    linarith
  · push_cast
    have : (n : ℤ) * (Y % (3 * q)) ≤ n * (3 * q - 1) := by
      apply mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    have : (5 : ℤ) ≤ n := by exact_mod_cast hn
    nlinarith

/-! ## The cube side -/

/-- the cube phase in `ℚ` -/
def v3_ph (m : ℕ) (x k : ℤ) : ℚ :=
  (x : ℚ) ^ 3 * ((k : ℚ) * ((k : ℚ) - 1) / 2) + (x : ℚ) ^ 3 * k / m + (x : ℚ) ^ 3 / (m : ℚ) ^ 2

theorem v3_phase_eq (m x : ℕ) (k : ℤ) : phase m x k = ((v3_ph m x k : ℚ) : ℝ) := by
  unfold phase v3_ph
  push_cast
  ring

/-- `F(k) = z + D(k) + ε(k)` (ND §5), a field identity -/
theorem v3_split {m : ℕ} (hm : 0 < m) {α : ℚ} {c x e k k₀ κ16 : ℤ} (hx : x = c + e)
    (hα : α * m = c) :
    v3_ph m x k =
      ((e : ℚ) ^ 3 * ((k₀ : ℚ) * ((k₀ : ℚ) - 1) / 2) +
        (α ^ 3 * (m : ℚ) ^ 2 + 3 * α ^ 2 * (e : ℚ) * (m : ℚ) + 3 * α * ((e ^ 2 : ℤ) : ℚ)) * (k₀ : ℚ) +
        α ^ 3 * (m : ℚ) + 3 * α ^ 2 * (e : ℚ) + (e : ℚ) ^ 3 * (κ16 : ℚ) / 16) +
      ((x : ℚ) ^ 3 * ((k : ℚ) * ((k : ℚ) - 1) / 2) - (e : ℚ) ^ 3 * ((k₀ : ℚ) * ((k₀ : ℚ) - 1) / 2) +
        ((x : ℚ) ^ 3 - (e : ℚ) ^ 3) * ((k : ℚ) - k₀) / m) +
      (((e : ℚ) ^ 3 * ((k : ℚ) - (κ16 : ℚ) * m / 16) + 3 * α * ((e ^ 2 : ℤ) : ℚ)) / m +
        (e : ℚ) ^ 3 / (m : ℚ) ^ 2) := by
  have hm' : (m : ℚ) ≠ 0 := by exact_mod_cast hm.ne'
  have hc : (c : ℚ) = α * m := by rw [hα]
  unfold v3_ph
  rw [hx]
  push_cast
  rw [hc]
  field_simp
  ring

/-- the integer `D` of the walk position `k = k₀ + 18432·w` (`n = 96qρ₄T`, `c = h|e|n`) -/
def v3_D (q ρ4 T h E1 e C0 k₀ w : ℤ) : ℤ :=
  ((h * E1 * (96 * q * ρ4 * T)) + e) ^ 3 * (C0 + 9216 * w * (k₀ + 18432 * w + k₀ - 1)) - e ^ 3 * C0 +
    h * E1 * ((h * E1 * (96 * q * ρ4 * T)) ^ 2 + 3 * (h * E1 * (96 * q * ρ4 * T)) * e + 3 * e ^ 2) *
      (6 * q * ρ4) * w

theorem v3_D_eq {m : ℕ} {q ρ4 T h E1 e C0 k₀ w : ℤ} (hm : (m : ℤ) = 294912 * T) (hT : 0 < T)
    (hC0 : 2 * C0 = k₀ * (k₀ - 1)) :
    let c := h * E1 * (96 * q * ρ4 * T)
    let x := c + e
    let k := k₀ + 18432 * w
    (x : ℚ) ^ 3 * ((k : ℚ) * ((k : ℚ) - 1) / 2) - (e : ℚ) ^ 3 * ((k₀ : ℚ) * ((k₀ : ℚ) - 1) / 2) +
        ((x : ℚ) ^ 3 - (e : ℚ) ^ 3) * ((k : ℚ) - k₀) / m = (v3_D q ρ4 T h E1 e C0 k₀ w : ℚ) := by
  intro c x k
  have hmQ : (m : ℚ) = 294912 * T := by exact_mod_cast hm
  have hTQ : (T : ℚ) ≠ 0 := by exact_mod_cast hT.ne'
  have hC0Q : 2 * (C0 : ℚ) = k₀ * (k₀ - 1) := by exact_mod_cast hC0
  have hdiv : ((x : ℚ) ^ 3 - (e : ℚ) ^ 3) * ((k : ℚ) - k₀) / m =
      (h : ℚ) * E1 * (((c : ℚ)) ^ 2 + 3 * c * e + 3 * (e : ℚ) ^ 2) * (6 * q * ρ4) * w := by
    rw [hmQ]
    simp only [x, k, c]
    push_cast
    field_simp
    ring
  rw [hdiv]
  simp only [v3_D, x, k, c]
  push_cast
  linear_combination (((h : ℚ) * E1 * (96 * q * ρ4 * T) + e) ^ 3 - (e : ℚ) ^ 3) * (-1 / 2 : ℚ) * hC0Q

/-- the walk's integer increment `Ψ(j)` -/
def v3_Psi (q ρ4 h E1 e lam k₀ : ℤ) (j : ℤ) : ℤ :=
  e ^ 3 * (lam * 18432 * j * (k₀ + 2 * lam * 18432) + 9216 * j * (18432 * j - lam)) +
    lam * j * e ^ 2 * h * E1 * (18 * q * ρ4)

/-- the shapes' constants: `q²ρ₄ = 1024` -/
def v3_Q (q ρ4 : ℤ) : Prop :=
  (q = 1 ∧ ρ4 = 1024) ∨ (q = 4 ∧ ρ4 = 64) ∨ (q = 8 ∧ ρ4 = 16) ∨ (q = 16 ∧ ρ4 = 4) ∨ (q = 32 ∧ ρ4 = 1)

/-- ND §5: the lift of `A(k)` modulo `m` has the increments `Ψ` -/
theorem v3_D_step {q ρ4 T h E1 e C0 k₀ κ16 lam : ℤ} (hq : v3_Q q ρ4) (hl : lam = 1 ∨ lam = -1) (j : ℤ) :
    (294912 * T) ∣ v3_D q ρ4 T h E1 e C0 k₀ (κ16 * T + 2 * lam + lam * j) -
      v3_D q ρ4 T h E1 e C0 k₀ (κ16 * T + 2 * lam) - v3_Psi q ρ4 h E1 e lam k₀ j := by
  unfold v3_Q at hq
  refine ⟨3 * h * E1 * q * ρ4 * ((h * E1 * (96 * q * ρ4 * T)) ^ 2 + 3 * (h * E1 * (96 * q * ρ4 * T)) * e +
      3 * e ^ 2) * (2 * lam * j * (k₀ + 18432 * (κ16 * T + 2 * lam)) + j * (18432 * j - lam)) +
      1152 * e ^ 3 * lam * j * κ16 + 2 * ρ4 * h ^ 2 * E1 ^ 2 * lam * j * (h * E1 * (96 * q * ρ4 * T) + 3 * e), ?_⟩
  unfold v3_D v3_Psi
  rcases hq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
    rcases hl with rfl | rfl <;> ring

/-- ND §5: `D(k) ≡ 0` modulo `192` (so modulo `gl = 48g`) -/
theorem v3_D_dvd {q ρ4 T h E1 e C0 k₀ w : ℤ} (hq : v3_Q q ρ4) :
    (192 : ℤ) ∣ v3_D q ρ4 T h E1 e C0 k₀ w := by
  have h1 : (192 : ℤ) ∣ 96 * q * ρ4 := by
    unfold v3_Q at hq
    rcases hq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> norm_num
  have h2 : (192 : ℤ) ∣ 6 * q * ρ4 := by
    unfold v3_Q at hq
    rcases hq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> norm_num
  obtain ⟨a, ha⟩ := h1
  obtain ⟨b, hb⟩ := h2
  refine ⟨((h * E1 * (192 * a * T)) ^ 2 + 3 * (h * E1 * (192 * a * T)) * e + 3 * e ^ 2) * h * E1 * a * T *
      (C0 + 9216 * w * (k₀ + 18432 * w + k₀ - 1)) + e ^ 3 * 48 * w * (k₀ + 18432 * w + k₀ - 1) +
      h * E1 * ((h * E1 * (192 * a * T)) ^ 2 + 3 * (h * E1 * (192 * a * T)) * e + 3 * e ^ 2) * b * w, ?_⟩
  unfold v3_D
  rw [show 96 * q * ρ4 * T = 192 * a * T by rw [ha], hb]
  ring

/-! ## The square label at an address -/

/-- `square m x λ a = ⌊V + V/m⌋` with `V = N + [λ<0] + λ·s/m`, `N = [s·a + λB − [λ<0]]_m` -/
theorem v3_sq {m x : ℕ} (hm : 0 < m) {B s lam : ℤ} (hxs : (x : ℤ) ^ 2 = m * B + s) (hs1 : 1 ≤ s)
    (hs2 : s < m) (hl : lam = 1 ∨ lam = -1) (a : ℤ) :
    let ι : ℤ := if lam < 0 then 1 else 0
    let N : ℤ := (s * a + lam * B - ι) % m
    let V : ℝ := (N : ℝ) + ι + lam * (s : ℝ) / m
    square m x lam a = ⌊V + V / m⌋ ∧ 0 ≤ V ∧ V < m := by
  intro ι N V
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have hmz : (0 : ℤ) < m := by exact_mod_cast hm
  have hN0 : 0 ≤ N := Int.emod_nonneg _ hmz.ne'
  have hN1 : N < m := Int.emod_lt_of_pos _ hmz
  have hdm := Int.emod_add_ediv_mul (s * a + lam * B - ι) (m : ℤ)
  have hN0' : (0 : ℝ) ≤ N := by exact_mod_cast hN0
  have hN1' : (N : ℝ) + 1 ≤ m := by exact_mod_cast hN1
  have hs1' : (1 : ℝ) ≤ s := by exact_mod_cast hs1
  have hs2' : (s : ℝ) < m := by exact_mod_cast hs2
  have hsm : (s : ℝ) / m < 1 := (div_lt_one hm').mpr hs2'
  have hsm0 : 0 < (s : ℝ) / m := div_pos (by linarith) hm'
  have hV : 0 ≤ V ∧ V < m := by
    rcases hl with hl | hl
    · have hVe : V = (N : ℝ) + s / m := by simp only [V, ι, hl]; norm_num
      rw [hVe]; constructor <;> linarith
    · have hVe : V = (N : ℝ) + 1 - s / m := by simp only [V, ι, hl]; norm_num; ring
      rw [hVe]; constructor <;> linarith
  refine ⟨?_, hV⟩
  have hsq : (x : ℝ) ^ 2 * ((lam : ℝ) + (m : ℝ) * a) / (m : ℝ) ^ 2 =
      ((((B * a + (s * a + lam * B - ι) / m) : ℤ) : ℝ) * m + V) / m := by
    have hxs' : (x : ℝ) ^ 2 = m * B + s := by exact_mod_cast hxs
    have hdm' : (N : ℝ) + (((s * a + lam * B - ι) / m : ℤ) : ℝ) * m = s * a + lam * B - ι := by
      exact_mod_cast hdm
    simp only [V]
    rw [hxs']
    push_cast
    field_simp
    push_cast at hdm'
    linear_combination (-(m : ℝ)) * hdm'
  unfold square
  push_cast
  rw [hsq, v3_digit hm _ V hV.1 hV.2]

/-! ## The walk -/

/-- a first index with `τ ≤ f j` -/
theorem v3_ivt (f : ℕ → ℚ) (L : ℚ) (hL : 0 < L) (hlow : ∀ j : ℕ, L * (j : ℚ) ^ 2 ≤ f j) (τ : ℚ) :
    ∃ j : ℕ, τ ≤ f j ∧ (j = 0 ∨ f (j - 1) < τ) := by
  classical
  have hex : ∃ j : ℕ, τ ≤ f j := by
    refine ⟨⌈τ / L⌉₊ + 1, ?_⟩
    have h1 := hlow (⌈τ / L⌉₊ + 1)
    have h2 : τ / L ≤ (⌈τ / L⌉₊ : ℚ) := Nat.le_ceil _
    have h3 : (0 : ℚ) ≤ (⌈τ / L⌉₊ : ℚ) := by positivity
    push_cast at h1
    have h4 : τ ≤ L * ((⌈τ / L⌉₊ : ℚ) + 1) := by
      rw [div_le_iff₀ hL] at h2
      nlinarith
    have h5 : L * ((⌈τ / L⌉₊ : ℚ) + 1) ≤ L * ((⌈τ / L⌉₊ : ℚ) + 1) ^ 2 := by
      have : ((⌈τ / L⌉₊ : ℚ) + 1) ≤ ((⌈τ / L⌉₊ : ℚ) + 1) ^ 2 := by nlinarith
      exact mul_le_mul_of_nonneg_left this hL.le
    linarith
  refine ⟨Nat.find hex, Nat.find_spec hex, ?_⟩
  rcases Nat.eq_zero_or_pos (Nat.find hex) with h0 | hpos
  · exact Or.inl h0
  · right
    have := Nat.find_min hex (show Nat.find hex - 1 < Nat.find hex by omega)
    exact lt_of_not_ge this

/-- the walk increments (ND §5): `σΨ(j) ≥ (R²/2)·j²` and `σ(Ψ(j+1) − Ψ(j)) ≤ 8R²(j + 4)`, with `e = σ|e|` -/
theorem v3_walk_bounds {E1 σ lam k₀ H j : ℤ} (hE : E1 = 1 ∨ E1 = 2) (hs : σ = 1 ∨ σ = -1)
    (hl : lam = 1 ∨ lam = -1) (hk0 : 0 ≤ k₀) (hk1 : k₀ < 18432) (hH0 : 0 ≤ H) (hH1 : H ≤ 55296)
    (hj : 0 ≤ j) :
    let Ψ : ℤ → ℤ := fun j => (σ * E1) ^ 3 * (lam * 18432 * j * (k₀ + 2 * lam * 18432) +
      9216 * j * (18432 * j - lam)) + lam * j * (σ * E1) ^ 2 * H
    9216 * 18432 * j ^ 2 ≤ σ * Ψ j ∧ σ * (Ψ (j + 1) - Ψ j) ≤ 8 * 18432 ^ 2 * (j + 4) := by
  intro Ψ
  simp only [Ψ]
  rcases hE with rfl | rfl <;> rcases hs with rfl | rfl <;> rcases hl with rfl | rfl <;>
    constructor <;> nlinarith [mul_nonneg hj hH0, mul_nonneg hj hk0, mul_nonneg hj (show (0 : ℤ) ≤ 55296 - H by omega),
      mul_nonneg hj (show (0 : ℤ) ≤ 18431 - k₀ by omega), mul_nonneg hj hj]

/-- the size of the walk: from `y² ≤ 4m + 32R²` and `m ≥ 9·2^58`, `4000·R·y ≤ m` -/
theorem v3_jbound {m y : ℚ} (hm : 9 * 2 ^ 58 ≤ m) (hy0 : 0 ≤ y) (hy : y ^ 2 ≤ 4 * m + 32 * 18432 ^ 2) :
    4000 * 18432 * y ≤ m := by
  by_contra hc
  have hc := lt_of_not_ge hc
  have h1 : m ^ 2 < (4000 * 18432 * y) ^ 2 := by
    have : 0 ≤ m := by linarith
    nlinarith
  nlinarith

/-! ## V3 -/

theorem v3_E (m : ℕ) : 111 * m ≤ 1250 * E39 m ∧ 1250 * E39 m ≤ 111 * m + 1249 := by
  have : E39 m = (111 * m + 1250 - 1) / 1250 := rfl
  omega

set_option maxHeartbeats 4000000 in
/-- V3 `arc_hit` (ND §5, "Hitting the interval"): a certificate on a side excludes an end of length `E` of
`x = αm + e` on that side (a tested cube label equals a tested square label) -/
theorem arc_hit {i x q h : ℕ} {e side κ16 : ℤ} {k₀ : ℕ} {a₀ c₀ mv : Bool} (hi58 : 58 ≤ i)
    (hsh : Shape39 q h e)
    (hx : 3 * (q : ℤ) * (x : ℤ) = (h : ℤ) * |e| * ((9 * 2 ^ i : ℕ) : ℤ) + 3 * (q : ℤ) * e)
    (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i) (hok : ArcOK (9 * 2 ^ i) q h e side κ16 k₀ a₀ c₀ mv)
    (hend : (side = 1 ∧ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) ∨
      (side = -1 ∧ JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)))) : False := by
  obtain ⟨hκ, hk0, hdvd, hlen⟩ := v3_cert hok
  /- the shape -/
  obtain ⟨hqe, hh3, -, -, -⟩ := hsh
  have hE : e = 1 ∨ e = -1 ∨ e = 2 ∨ e = -2 := by
    rcases hqe with ⟨h1, -⟩ | ⟨h1, -⟩ <;> omega
  have hqs : q = 1 ∨ q = 4 ∨ q = 8 ∨ q = 16 ∨ q = 32 := by
    rcases hqe with ⟨-, h1⟩ | ⟨-, h1⟩ <;> omega
  have hq16 : (q : ℤ) ∣ 16 * |e| := by
    rcases hqe with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · have : |e| = 1 := by rcases h1 with rfl | rfl <;> norm_num
      rw [this]; rcases h2 with rfl | rfl <;> norm_num
    · have : |e| = 2 := by rcases h1 with rfl | rfl <;> norm_num
      rw [this]; rcases h2 with rfl | rfl | rfl | rfl <;> norm_num
  obtain ⟨ρ4, hQ⟩ : ∃ ρ4 : ℕ, v3_Q (q : ℤ) (ρ4 : ℤ) := by
    unfold v3_Q
    rcases hqs with rfl | rfl | rfl | rfl | rfl
    · exact ⟨1024, by norm_num⟩
    · exact ⟨64, by norm_num⟩
    · exact ⟨16, by norm_num⟩
    · exact ⟨4, by norm_num⟩
    · exact ⟨1, by norm_num⟩
  have hq2 : q * q * ρ4 = 1024 ∧ 1 ≤ ρ4 := by
    unfold v3_Q at hQ
    rcases hQ with ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ | ⟨h1, h2⟩ <;>
      (constructor <;> zify <;> simp only [h1, h2] <;> norm_num)
  have hqpos : 0 < q := by omega
  have hE1 : |e| = 1 ∨ |e| = 2 := by rcases hE with rfl | rfl | rfl | rfl <;> norm_num
  have hg : e ^ 2 = |e| ^ 2 := (sq_abs e).symm
  /- `m = 294912·T = 3qn`, `n = 96qρ₄T` -/
  set T : ℕ := 2 ^ (i - 15) with hTdef
  have hT : 9 * 2 ^ i = 294912 * T := by
    have : 2 ^ i = 2 ^ 15 * 2 ^ (i - 15) := by rw [← pow_add]; congr 1; omega
    rw [this, hTdef]; ring
  have hTpos : 0 < T := by positivity
  have hT43 : 2 ^ 43 ≤ T := by
    rw [hTdef]; exact Nat.pow_le_pow_right (by norm_num) (by omega)
  set n : ℕ := 96 * q * ρ4 * T with hn
  have hmn : 9 * 2 ^ i = 3 * q * n := by
    rw [hT, hn]
    calc 294912 * T = 288 * (q * q * ρ4) * T := by rw [hq2.1]
      _ = 3 * q * (96 * q * ρ4 * T) := by ring
  have hn5 : 5 ≤ n := by
    rw [hn]
    calc 5 ≤ 96 * 1 * 1 * 1 := by norm_num
      _ ≤ 96 * q * ρ4 * T := by gcongr <;> omega
  set m : ℕ := 9 * 2 ^ i with hm
  have hmT : (m : ℤ) = 294912 * T := by rw [hT]; push_cast; ring
  have hmQ : (m : ℚ) = 294912 * T := by exact_mod_cast hmT
  have hmpos : 0 < m := by omega
  have hmbig : (9 * 2 ^ 58 : ℚ) ≤ m := by
    rw [hmQ]
    have : ((2 ^ 43 : ℕ) : ℚ) ≤ T := by exact_mod_cast hT43
    push_cast at this
    linarith
  /- `x = h|e|n + e` -/
  have hxe : (x : ℤ) = (h : ℤ) * |e| * n + e := by
    have hm3 : ((m : ℕ) : ℤ) = 3 * q * n := by rw [hmn]; push_cast; ring
    rw [hm3] at hx
    have h3 : (3 * (q : ℤ)) * ((x : ℤ) - ((h : ℤ) * |e| * n + e)) = 0 := by linear_combination hx
    have h3' : (3 * (q : ℤ)) ≠ 0 := by positivity
    have := (mul_eq_zero.mp h3).resolve_left h3'
    linarith
  /- the square data -/
  set Y : ℤ := (h : ℤ) * |e| * ((h : ℤ) * |e| * n + 2 * e) with hYdef
  obtain ⟨hB, hr0, hxs, hs0, hs1⟩ := v3_square_data (m := m) (h := h) hmn hqpos hn5 hE hxe
  set B : ℤ := Y / (3 * q) with hBdef
  set yt : ℤ := Y % (3 * q) with hyt
  set s : ℤ := n * yt + e ^ 2 with hsdef
  have hyt0 : 0 ≤ yt := Int.emod_nonneg _ (by positivity)
  have hyt1 : yt < 3 * q := Int.emod_lt_of_pos _ (by positivity)
  /- the side and the window -/
  have hl : side = 1 ∨ side = -1 := by rcases hend with ⟨h1, -⟩ | ⟨h1, -⟩ <;> simp [h1]
  set E := E39 m with hEdef
  have hE1250 := v3_E m
  have hm2 : 2 ≤ m := by omega
  have hE8 : 8 ≤ E := by omega
  obtain ⟨A, lok, hik, hW, hA, hr1, hr2⟩ : ∃ A lok hik : ℤ, Window m x E side A lok hik ∧ A = 2 - side ∧
      (side = 1 → lok = 2 ∧ hik = E - 5) ∧ (side = -1 → lok = -E ∧ hik = -1) := by
    rcases hend with ⟨rfl, hK⟩ | ⟨rfl, hJ⟩
    · exact ⟨1, 2, E - 5, Lumen.Address.high hm2 hx1 hxm hE8 hK, by norm_num, fun _ => ⟨rfl, rfl⟩,
        fun h => by norm_num at h⟩
    · exact ⟨3, -E, -1, Lumen.Address.low hm2 hx1 hxm hJ, by norm_num, fun h => by norm_num at h,
        fun _ => ⟨rfl, rfl⟩⟩
  /- the certificate's bounds -/
  set lo := v3_lo m q h e side κ16 k₀ a₀ c₀ mv with hlodef
  set hi := v3_hi m q h e side κ16 k₀ a₀ c₀ mv with hhidef
  set r0 : ℚ := Int.fract (v3_b0 m q h e) with hr0def
  set z : ℚ := v3_z m q h e κ16 k₀ with hzdef
  set st : ℚ := v3_start m q h e side κ16 k₀ a₀ c₀ with hstdef
  set mvq : ℚ := if mv then 1 else 0 with hmvq
  have hlo1 : 0 ≤ lo := le_trans (le_max_left _ _) (le_max_left _ _)
  have hlo2 : (if a₀ then v3_cut m q h e side else 0) ≤ lo :=
    le_trans (le_max_right _ _) (le_max_left _ _)
  have hlo3 : (if c₀ then 1 - Int.fract z else 0) ≤ lo :=
    le_trans (le_max_left _ _) (le_max_right _ _)
  have hlo4 : st - mvq ≤ lo := le_trans (le_max_right _ _) (le_max_right _ _)
  have hhi1 : hi ≤ 1 := le_trans (min_le_left _ _) (min_le_left _ _)
  have hhi2 : hi ≤ (if a₀ then 1 else v3_cut m q h e side) := le_trans (min_le_left _ _) (min_le_right _ _)
  have hhi3 : hi ≤ (if c₀ then 1 else 1 - Int.fract z) := le_trans (min_le_right _ _) (min_le_left _ _)
  have hhi4 : hi ≤ st + 888 / 10000 * ((e ^ 2 : ℤ) : ℚ) - mvq :=
    le_trans (min_le_right _ _) (min_le_right _ _)
  set mid : ℚ := (lo + hi) / 2 with hmid
  /- the cube phase -/
  set α : ℚ := v3_al q h e with hαdef
  set c : ℤ := (h : ℤ) * |e| * (96 * (q : ℤ) * ρ4 * T) with hcdef
  have hnz : ((n : ℕ) : ℤ) = 96 * (q : ℤ) * ρ4 * T := by rw [hn]; push_cast; ring
  have hxc : (x : ℤ) = c + e := by rw [hxe, hnz]
  have hα : α * m = c := by
    have hnpos : 0 < n := by omega
    rw [hαdef, v3_al_eq hqpos hnpos, hcdef]
    have hnQ : (n : ℚ) = 96 * q * ρ4 * T := by exact_mod_cast hnz
    have hmn' : ((3 * q * n : ℕ) : ℚ) = m := by exact_mod_cast hmn.symm
    rw [hmn']
    have hm0 : (m : ℚ) ≠ 0 := by positivity
    field_simp
    push_cast
    rw [hnQ]
  have hα0 : 0 ≤ α := by rw [hαdef, v3_al]; positivity
  have hα1 : α ≤ 1 := by
    rw [hαdef, v3_al, div_le_one (by positivity)]
    exact_mod_cast hh3
  set E1 : ℤ := |e| with hE1def
  set σ : ℤ := if 0 < e then 1 else -1 with hσdef
  have heσ : e = σ * E1 := by
    rcases hE with rfl | rfl | rfl | rfl <;> norm_num [hσdef, hE1def]
  have hσ : σ = 1 ∨ σ = -1 := by rw [hσdef]; split_ifs <;> simp
  have hσ2 : σ * σ = 1 := by rcases hσ with h | h <;> rw [h] <;> norm_num
  set C0 : ℤ := (k₀ : ℤ) * ((k₀ : ℤ) - 1) / 2 with hC0def
  have hC0 : 2 * C0 = (k₀ : ℤ) * ((k₀ : ℤ) - 1) := by
    obtain ⟨u, hu⟩ := Int.even_mul_pred_self (k₀ : ℤ)
    rw [hC0def, hu]; omega
  set D0 : ℤ := v3_D q ρ4 T h E1 e C0 k₀ (κ16 * T + 2 * side) with hD0
  set Dj : ℕ → ℤ := fun j => v3_D q ρ4 T h E1 e C0 k₀ (κ16 * T + 2 * side + side * j) with hDj
  set Ψ : ℕ → ℤ := fun j => v3_Psi q ρ4 h E1 e side k₀ j with hΨ
  have hstep : ∀ j : ℕ, ∃ t1 : ℤ, Dj j - D0 - Ψ j = m * t1 := by
    intro j
    obtain ⟨t1, ht1⟩ := v3_D_step (h := h) (E1 := E1) (e := e) (C0 := C0) (k₀ := k₀) (κ16 := κ16) (T := T)
      hQ hl (j : ℤ)
    exact ⟨t1, by rw [hmT]; exact ht1⟩
  set H : ℤ := h * E1 * (18 * q * ρ4) with hHdef
  have hH0 : 0 ≤ H := by positivity
  have hH1 : H ≤ 55296 := by
    have h1 : (h : ℤ) * E1 ≤ 3 * q := hh3
    have h2 : ((q : ℤ) * q * ρ4) = 1024 := by exact_mod_cast hq2.1
    have h3 : (0 : ℤ) ≤ 18 * q * ρ4 := by positivity
    calc H = (h * E1) * (18 * q * ρ4) := by rw [hHdef]
      _ ≤ (3 * q) * (18 * q * ρ4) := mul_le_mul_of_nonneg_right h1 h3
      _ = 54 * (q * q * ρ4) := by ring
      _ = 55296 := by rw [h2]; norm_num
  have hΨform : ∀ j : ℕ, Ψ j = (σ * E1) ^ 3 * (side * 18432 * j * (k₀ + 2 * side * 18432) +
      9216 * j * (18432 * j - side)) + side * j * (σ * E1) ^ 2 * H := by
    intro j
    simp only [hΨ, v3_Psi, hHdef]
    rw [← heσ]
    ring
  have hwb : ∀ j : ℕ, 9216 * 18432 * (j : ℤ) ^ 2 ≤ σ * Ψ j ∧
      σ * (Ψ (j + 1) - Ψ j) ≤ 8 * 18432 ^ 2 * ((j : ℤ) + 4) := by
    intro j
    have := v3_walk_bounds (E1 := E1) (σ := σ) (lam := side) (k₀ := k₀) (H := H) (j := j)
      (by rw [hE1def]; exact hE1) hσ hl (by positivity) (by exact_mod_cast hk0) hH0 hH1 (by positivity)
    simp only at this
    rw [hΨform j, hΨform (j + 1)]
    push_cast
    exact this
  /- the target and the first index `J` of the walk reaching it -/
  have hmQpos : (0 : ℚ) < m := by positivity
  set D₀ : ℤ := ⌊z⌋ + D0 with hD₀
  set ξ : ℚ := (σ : ℚ) * ((m : ℚ) * mid - D₀) / m with hξ
  set τ : ℚ := (m : ℚ) * Int.fract ξ with hτ
  have hτ0 : 0 ≤ τ := mul_nonneg hmQpos.le (Int.fract_nonneg _)
  have hτ1 : τ < m := by
    have := Int.fract_lt_one ξ
    rw [hτ]; nlinarith
  have hτe : τ = (σ : ℚ) * ((m : ℚ) * mid - D₀) - m * ⌊ξ⌋ := by
    have h1 := Int.fract_add_floor ξ
    have hξm : (m : ℚ) * ξ = σ * ((m : ℚ) * mid - D₀) := by rw [hξ]; field_simp
    rw [hτ]
    linear_combination (m : ℚ) * h1 + hξm
  set f : ℕ → ℚ := fun j => ((σ * Ψ j : ℤ) : ℚ) with hf
  have hlow : ∀ j : ℕ, (9216 * 18432 : ℚ) * (j : ℚ) ^ 2 ≤ f j := by
    intro j
    have := (hwb j).1
    simp only [hf]
    exact_mod_cast this
  obtain ⟨J, hJ1, hJ2⟩ := v3_ivt f (9216 * 18432) (by norm_num) hlow τ
  set y : ℚ := 18432 * ((J : ℚ) + 3) with hy
  have hy0 : 0 ≤ y := by positivity
  have hy2 : y ^ 2 ≤ 4 * m + 32 * 18432 ^ 2 := by
    rcases hJ2 with h0 | hlt
    · rw [hy, h0]; push_cast; nlinarith
    · have hL := hlow (J - 1)
      have hu : (J : ℚ) ≤ ((J - 1 : ℕ) : ℚ) + 1 := by exact_mod_cast (show J ≤ (J - 1) + 1 by omega)
      have hu0 : (0 : ℚ) ≤ ((J - 1 : ℕ) : ℚ) := by positivity
      have h1 : y ≤ 18432 * (((J - 1 : ℕ) : ℚ) + 4) := by rw [hy]; linarith
      have h2 : y ^ 2 ≤ (18432 * (((J - 1 : ℕ) : ℚ) + 4)) ^ 2 := by
        exact pow_le_pow_left₀ hy0 h1 2
      nlinarith
  have hyb := v3_jbound hmbig hy0 hy2
  set e' : ℚ := f J - τ with he'
  have he'0 : 0 ≤ e' := by rw [he']; linarith
  have he'1 : e' ≤ m / 500 := by
    by_cases hJ0 : J = 0
    · have : f J = 0 := by simp [hf, hΨ, v3_Psi, hJ0]
      rw [he', this]; linarith
    · have hlt : f (J - 1) < τ := by
        rcases hJ2 with h0 | h0
        · exact absurd h0 hJ0
        · exact h0
      have hst := (hwb (J - 1)).2
      have hJJ : J - 1 + 1 = J := by omega
      rw [hJJ] at hst
      have hJc : ((J - 1 : ℕ) : ℤ) = (J : ℤ) - 1 := by omega
      rw [hJc] at hst
      have hstQ : (f J - f (J - 1)) ≤ 8 * 18432 ^ 2 * ((J : ℚ) + 3) := by
        simp only [hf]
        push_cast at hst ⊢
        have : (σ : ℚ) * Ψ J - σ * Ψ (J - 1) = σ * (Ψ J - Ψ (J - 1)) := by ring
        rw [this]
        have hst' : ((σ * (Ψ J - Ψ (J - 1)) : ℤ) : ℚ) ≤ ((8 * 18432 ^ 2 * ((J : ℤ) - 1 + 4) : ℤ) : ℚ) := by
          exact_mod_cast hst
        push_cast at hst'
        linarith
      rw [he']
      have : 8 * 18432 ^ 2 * ((J : ℚ) + 3) = 8 * 18432 * y := by rw [hy]; ring
      linarith
  /- the cube coordinate `w = A(k_J) mod m` near `m·mid` -/
  obtain ⟨t1, ht1⟩ := hstep J
  set Fl : ℤ := ⌊ξ⌋ with hFl
  set Kint : ℤ := t1 - σ * Fl with hKint
  set X : ℤ := ⌊z⌋ + Dj J with hX
  set w : ℤ := X - Kint * m with hw
  have hwQ : (w : ℚ) = m * mid + σ * e' := by
    have hfJ : f J = (σ : ℚ) * Ψ J := by simp only [hf]; push_cast; ring
    have hσ2Q : (σ : ℚ) * σ = 1 := by exact_mod_cast hσ2
    have ht1Q : (Dj J : ℚ) - D0 - Ψ J = m * t1 := by exact_mod_cast ht1
    rw [hw, hX, hKint]
    push_cast
    rw [hD₀] at hτe
    push_cast at hτe
    linear_combination ht1Q + (-(σ : ℚ)) * he' + (-(σ : ℚ)) * hfJ + (σ : ℚ) * hτe -
      (((⌊z⌋ : ℤ) : ℚ) + D0 + Ψ J - m * mid) * hσ2Q
  have hσe : |(σ : ℚ) * e'| ≤ m / 500 := by
    rcases hσ with h1 | h1 <;> rw [h1] <;> push_cast <;> rw [abs_le] <;> constructor <;> linarith
  have hml : 1 / 200 < mid - lo := by rw [hmid]; linarith
  have hmh : 1 / 200 < hi - mid := by rw [hmid]; linarith
  have hwlo : (m : ℚ) * (lo + 3 / 1000) < w := by
    rw [abs_le] at hσe
    rw [hwQ]; nlinarith
  have hwhi : (w : ℚ) < m * (hi - 3 / 1000) := by
    rw [abs_le] at hσe
    rw [hwQ]; nlinarith
  sorry




end F12S.R12
