import R12Defs

/-!
# Round 12, leg L24 (V3 `arc_hit`), builder 4: the lemmas (`R12V3Lem`)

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

/-! ## The two labels at the hit -/

/-- the cube label: `phase = X + θ`, `X = K·m + w`, `0 ≤ w + θ < m` and the carry `b` -/
theorem v3_cube_hit {m x : ℕ} (hm : 0 < m) {k X Kint w b : ℤ} {θ : ℚ}
    (hph : phase m x k = (((X : ℚ) + θ : ℚ) : ℝ)) (hX : X = Kint * m + w) (hV0 : 0 ≤ (w : ℚ) + θ)
    (hV1 : (w : ℚ) + θ < m) (hc0 : (b : ℚ) ≤ θ + ((w : ℚ) + θ) / m)
    (hc1 : θ + ((w : ℚ) + θ) / m < b + 1) :
    digit m (phase m x k / m) = w + b := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have hph' : phase m x k = (Kint : ℝ) * m + (((w : ℚ) + θ : ℚ) : ℝ) := by
    rw [hph, hX]; push_cast; ring
  rw [hph', v3_digit hm Kint _ (by exact_mod_cast hV0) (by exact_mod_cast hV1)]
  have : ((((w : ℚ) + θ : ℚ) : ℝ) + (((w : ℚ) + θ : ℚ) : ℝ) / m) =
      (w : ℝ) + ((θ + ((w : ℚ) + θ) / m : ℚ) : ℝ) := by push_cast; ring
  rw [this]
  apply v3_floor
  · exact_mod_cast hc0
  · exact_mod_cast hc1

/-- the square label at the lifted address (ND §5: the target lies on the certified arc, in the class) -/
theorem v3_lift {m x : ℕ} (hm : 0 < m) {E : ℕ} (hE : 111 * m ≤ 1250 * E) (hmbig : (9 * 2 ^ 58 : ℚ) ≤ m)
    {B s side A g Nt a₁ β K₁ b : ℤ}
    (hxs : (x : ℤ) ^ 2 = m * B + s) (hs1 : 1 ≤ s) (hs2 : s < m) (hl : side = 1 ∨ side = -1)
    (hg : g = 1 ∨ g = 4) (hsg : (m : ℤ) ∣ 48 * (s - g)) (hNt0 : 0 ≤ Nt) (hNt1 : Nt < m)
    (ha1 : A ≤ a₁) (ha1' : a₁ ≤ A + 49)
    (hβ : β = Nt - (s * a₁ + side * B - (if side < 0 then 1 else 0)) + m * K₁)
    (hβ0 : 0 ≤ β) (hβ1 : (β : ℚ) ≤ m * (888 / 10000 * g - 2 / 1000)) (hdiv : 48 * g ∣ β)
    (hc0 : (b : ℚ) ≤ ((if side < 0 then 1 else 0 : ℤ) : ℚ) + side * (s : ℚ) / m +
      ((Nt : ℚ) + ((if side < 0 then 1 else 0 : ℤ) : ℚ) + side * (s : ℚ) / m) / m)
    (hc1 : ((if side < 0 then 1 else 0 : ℤ) : ℚ) + side * (s : ℚ) / m +
      ((Nt : ℚ) + ((if side < 0 then 1 else 0 : ℤ) : ℚ) + side * (s : ℚ) / m) / m < b + 1) :
    ∃ a : ℤ, A ≤ a ∧ a ≤ A + E - 5 ∧ square m x side a = Nt + b := by
  obtain ⟨j₂, hj₂⟩ := hdiv
  obtain ⟨t, ht⟩ := hsg
  have hmz : (0 : ℤ) < m := by exact_mod_cast hm
  have hg0 : 0 < g := by rcases hg with rfl | rfl <;> norm_num
  have hj0 : 0 ≤ j₂ := by
    by_contra hc
    have : 48 * g * j₂ < 0 := by
      have := mul_pos (show (0 : ℤ) < 48 * g by omega) (show 0 < -j₂ by omega)
      linarith
    omega
  refine ⟨a₁ + 48 * j₂, by omega, ?_, ?_⟩
  · -- the lift stays in the window
    have hj2Q : (48 * (j₂ : ℚ)) * g ≤ m * (888 / 10000 * g - 2 / 1000) := by
      have : (β : ℚ) = 48 * g * j₂ := by exact_mod_cast hj₂
      nlinarith
    have hgQ : (g : ℚ) = 1 ∨ (g : ℚ) = 4 := by rcases hg with h | h <;> [left; right] <;> exact_mod_cast h
    have hj3 : 48 * (j₂ : ℚ) ≤ m * (888 / 10000 - 5 / 10000) := by
      rcases hgQ with h | h <;> rw [h] at hj2Q <;> nlinarith
    have hEQ : (111 : ℚ) * m ≤ 1250 * E := by exact_mod_cast hE
    have : (48 * j₂ : ℚ) + 60 ≤ E := by nlinarith
    have : 48 * j₂ + 60 ≤ (E : ℤ) := by exact_mod_cast this
    omega
  · obtain ⟨hsq, hV0, hV1⟩ := v3_sq hm hxs hs1 hs2 hl (a₁ + 48 * j₂)
    rw [hsq]
    have hN : (s * (a₁ + 48 * j₂) + side * B - (if side < 0 then 1 else 0)) % (m : ℤ) = Nt := by
      have : s * (a₁ + 48 * j₂) + side * B - (if side < 0 then 1 else 0) = Nt + (K₁ + t * j₂) * m := by
        have h48 : 48 * s * j₂ = 48 * g * j₂ + m * t * j₂ := by linear_combination j₂ * ht
        linear_combination hβ - hj₂ + h48
      rw [this, Int.add_mul_emod_self_right, Int.emod_eq_of_lt hNt0 hNt1]
    simp only [hN]
    generalize (if side < 0 then (1 : ℤ) else 0) = ι at hc0 hc1 ⊢
    have : ∀ V : ℝ, V = (Nt : ℝ) + (ι : ℝ) + side * (s : ℝ) / m →
        V + V / m = (Nt : ℝ) + ((((ι : ℤ) : ℚ) + side * (s : ℚ) / m +
          ((Nt : ℚ) + ((ι : ℤ) : ℚ) + side * (s : ℚ) / m) / m : ℚ) : ℝ) := by
      intro V hV; rw [hV]; push_cast; ring
    rw [this _ rfl]
    apply v3_floor
    · exact_mod_cast hc0
    · exact_mod_cast hc1

/-! ## Small inequalities (kept out of the main proof's large context) -/

theorem v3_sq4 (u : ℚ) : (18432 * (u + 4)) ^ 2 ≤ 2 * 18432 ^ 2 * u ^ 2 + 32 * 18432 ^ 2 := by
  nlinarith [sq_nonneg (u - 4)]

theorem v3_u_bound {side : ℤ} {k₀ J : ℕ} (hl : side = 1 ∨ side = -1) (hk0 : k₀ < 18432) :
    |(k₀ : ℚ) + 18432 * side * ((J : ℚ) + 2)| ≤ 18432 * ((J : ℚ) + 3) := by
  have hk0Q : (k₀ : ℚ) < 18432 := by exact_mod_cast hk0
  have hk0Q' : (0 : ℚ) ≤ k₀ := by positivity
  have hJQ : (0 : ℚ) ≤ J := by positivity
  rw [abs_le]
  rcases hl with rfl | rfl <;> constructor <;> push_cast <;> linarith

theorem v3_eps_bound {m y α E2 e3 u : ℚ} (hm : (9 * 2 ^ 58 : ℚ) ≤ m) (hy : 4000 * 18432 * y ≤ m)
    (hy0 : 0 ≤ y) (he3 : |e3| ≤ 8) (hu : |u| ≤ y) (hα0 : 0 ≤ α) (hα1 : α ≤ 1) (hE0 : 0 ≤ E2) (hE4 : E2 ≤ 4) :
    |(e3 * u + 3 * α * E2) / m + e3 / m ^ 2| ≤ 1 / 10000 := by
  have hm0 : 0 < m := by linarith
  have hεm : ((e3 * u + 3 * α * E2) / m + e3 / m ^ 2) * m = e3 * u + 3 * α * E2 + e3 / m := by
    field_simp
  have hA1 : |e3 * u| ≤ 8 * y := by
    rw [abs_mul]; exact mul_le_mul he3 hu (abs_nonneg _) (by norm_num)
  have hA2 : |3 * α * E2| ≤ 12 := by
    rw [abs_le]; constructor <;> nlinarith [mul_nonneg hα0 hE0, mul_le_mul hα1 hE4 hE0 (by norm_num)]
  have hA3 : |e3 / m| ≤ 1 := by
    rw [abs_div, abs_of_pos hm0, div_le_one hm0]; linarith
  have h4 : |((e3 * u + 3 * α * E2) / m + e3 / m ^ 2) * m| ≤ 8 * y + 13 := by
    rw [hεm]
    calc _ ≤ |e3 * u + 3 * α * E2| + |e3 / m| := abs_add_le _ _
      _ ≤ |e3 * u| + |3 * α * E2| + |e3 / m| := by gcongr; exact abs_add_le _ _
      _ ≤ _ := by linarith
  rw [abs_mul, abs_of_pos hm0] at h4
  set a := |(e3 * u + 3 * α * E2) / m + e3 / m ^ 2|
  have ha : 0 ≤ a := abs_nonneg _
  by_contra hc
  have hc' : 1 / 10000 < a := lt_of_not_ge hc
  have : m / 10000 < a * m := by nlinarith
  nlinarith

/-- the cube carry (ND §5: "its digit after scaling by β is w + c₀") -/
theorem v3_cube_carry {m w θ fz ε lo hi : ℚ} {c₀ : Bool} (hm : 1000000 ≤ m) (hθ : θ = fz + ε)
    (hfz0 : 0 ≤ fz) (hfz1 : fz < 1) (hε : |ε| ≤ 1 / 10000) (hlo1 : 0 ≤ lo) (hhi1 : hi ≤ 1)
    (hwlo : m * (lo + 3 / 1000) < w) (hwhi : w < m * (hi - 3 / 1000))
    (hlo3 : (if c₀ then 1 - fz else 0) ≤ lo) (hhi3 : hi ≤ (if c₀ then 1 else 1 - fz)) :
    0 ≤ w + θ ∧ w + θ < m ∧ (((if c₀ then 1 else 0 : ℤ)) : ℚ) ≤ θ + (w + θ) / m ∧
      θ + (w + θ) / m < (((if c₀ then 1 else 0 : ℤ)) : ℚ) + 1 := by
  have hm0 : 0 < m := by linarith
  have hε' := abs_le.mp hε
  have hw1 : lo + 3 / 1000 < w / m := by rw [lt_div_iff₀ hm0]; linarith
  have hw2 : w / m < hi - 3 / 1000 := by rw [div_lt_iff₀ hm0]; linarith
  have hθ0 : -1 / 10000 ≤ θ := by rw [hθ]; linarith
  have hθ1 : θ ≤ 10001 / 10000 := by rw [hθ]; linarith
  have hθm0 : -1 / 1000000 ≤ θ / m := by
    rw [le_div_iff₀ hm0]; nlinarith
  have hθm1 : θ / m ≤ 1 / 100000 := by
    rw [div_le_iff₀ hm0]; nlinarith
  have hsplit : (w + θ) / m = w / m + θ / m := add_div _ _ _
  have hlm : 0 ≤ m * lo := mul_nonneg hm0.le hlo1
  have hhm : m * hi ≤ m := by nlinarith
  refine ⟨by linarith, by linarith, ?_, ?_⟩ <;> rw [hsplit] <;> cases c₀ <;> simp only [if_true, if_false,
    Bool.false_eq_true] at hlo3 hhi3 ⊢ <;> push_cast <;> linarith

/-- the square carry (ND §5: "with carry a₀"), `s = m·r₀ + g` -/
theorem v3_sq_carry {m s r0 g w lo hi : ℚ} {Nt side : ℤ} {a₀ : Bool} (hm : 1000000 ≤ m)
    (hs : s = m * r0 + g) (hr0 : 0 ≤ r0) (hr1 : r0 < 1) (hg0 : 0 ≤ g) (hg4 : g ≤ 4)
    (hl : side = 1 ∨ side = -1) (hNt : |(Nt : ℚ) - w| ≤ 1) (hlo1 : 0 ≤ lo) (hhi1 : hi ≤ 1)
    (hwlo : m * (lo + 3 / 1000) < w) (hwhi : w < m * (hi - 3 / 1000))
    (hlo2 : (if a₀ then (if side < 0 then r0 else 1 - r0) else 0) ≤ lo)
    (hhi2 : hi ≤ (if a₀ then 1 else (if side < 0 then r0 else 1 - r0))) :
    (((if a₀ then 1 else 0 : ℤ)) : ℚ) ≤ ((if side < 0 then 1 else 0 : ℤ) : ℚ) + side * s / m +
      ((Nt : ℚ) + ((if side < 0 then 1 else 0 : ℤ) : ℚ) + side * s / m) / m ∧
    ((if side < 0 then 1 else 0 : ℤ) : ℚ) + side * s / m +
      ((Nt : ℚ) + ((if side < 0 then 1 else 0 : ℤ) : ℚ) + side * s / m) / m <
      (((if a₀ then 1 else 0 : ℤ)) : ℚ) + 1 := by
  have hm0 : 0 < m := by linarith
  have hN := abs_le.mp hNt
  have hw1 : lo + 3 / 1000 < w / m := by rw [lt_div_iff₀ hm0]; linarith
  have hw2 : w / m < hi - 3 / 1000 := by rw [div_lt_iff₀ hm0]; linarith
  have hsm : s / m = r0 + g / m := by rw [hs]; field_simp
  have hgm0 : 0 ≤ g / m := div_nonneg hg0 hm0.le
  have hgm1 : g / m ≤ 1 / 100000 := by rw [div_le_iff₀ hm0]; linarith
  have hNm0 : w / m - 1 / 100000 ≤ (Nt : ℚ) / m := by
    have : w / m - (Nt : ℚ) / m ≤ 1 / m := by rw [← sub_div]; exact div_le_div_of_nonneg_right (by linarith) hm0.le
    have : 1 / m ≤ 1 / 100000 := by rw [div_le_div_iff₀ hm0 (by norm_num)]; linarith
    linarith
  have hNm1 : (Nt : ℚ) / m ≤ w / m + 1 / 100000 := by
    have : (Nt : ℚ) / m - w / m ≤ 1 / m := by rw [← sub_div]; exact div_le_div_of_nonneg_right (by linarith) hm0.le
    have : 1 / m ≤ 1 / 100000 := by rw [div_le_div_iff₀ hm0 (by norm_num)]; linarith
    linarith
  have hsm1 : s / m < 1 + 1 / 100000 := by linarith
  have hsm0 : 0 ≤ s / m := by linarith
  -- the tail `(ι + λ·s/m)/m` is small
  have htail : ∀ ι : ℚ, 0 ≤ ι → ι ≤ 1 → |(ι + side * s / m) / m| ≤ 1 / 100000 := by
    intro ι hι0 hι1
    rw [abs_div, abs_of_pos hm0, div_le_iff₀ hm0]
    have : |ι + side * s / m| ≤ 3 := by
      rcases hl with rfl | rfl <;> rw [abs_le] <;> push_cast <;> constructor <;>
        (try rw [neg_one_mul]) <;> (try rw [one_mul]) <;> (try rw [neg_div]) <;> linarith
    linarith
  rcases hl with rfl | rfl
  · have ht := abs_le.mp (htail 0 le_rfl (by norm_num))
    have hsplit : ((Nt : ℚ) + ((if (1 : ℤ) < 0 then 1 else 0 : ℤ) : ℚ) + ((1 : ℤ) : ℚ) * s / m) / m =
        (Nt : ℚ) / m + (0 + ((1 : ℤ) : ℚ) * s / m) / m := by norm_num; ring
    rw [hsplit]
    norm_num at hlo2 hhi2 ht ⊢
    cases a₀ <;> simp only [if_true, if_false, Bool.false_eq_true] at hlo2 hhi2 ⊢ <;> push_cast <;>
      constructor <;> linarith
  · have ht := abs_le.mp (htail 1 (by norm_num) le_rfl)
    have hsplit : ((Nt : ℚ) + ((if (-1 : ℤ) < 0 then 1 else 0 : ℤ) : ℚ) + ((-1 : ℤ) : ℚ) * s / m) / m =
        (Nt : ℚ) / m + (1 + ((-1 : ℤ) : ℚ) * s / m) / m := by norm_num; ring
    rw [hsplit]
    have hneg : ((-1 : ℤ) : ℚ) * s / m = -(s / m) := by push_cast; ring
    rw [hneg] at ht ⊢
    norm_num at hlo2 hhi2 ⊢
    cases a₀ <;> simp only [if_true, if_false, Bool.false_eq_true] at hlo2 hhi2 ⊢ <;> push_cast <;>
      constructor <;> linarith

/-- the lift's distance `β` (ND §5: the target lies on the certified arc of the tested squares) -/
theorem v3_beta_bounds {m Nt w st mvq ζ lo hi g : ℚ} (hm : 1000000 ≤ m) (hNt : |Nt - w| ≤ 1)
    (hwlo : m * (lo + 3 / 1000) < w) (hwhi : w < m * (hi - 3 / 1000)) (hlo4 : st - mvq ≤ lo)
    (hhi4 : hi ≤ st + 888 / 10000 * g - mvq) (hζ0 : -6 ≤ ζ) (hζ1 : ζ ≤ 210) :
    0 ≤ Nt - m * st - ζ + m * mvq ∧ Nt - m * st - ζ + m * mvq ≤ m * (888 / 10000 * g - 2 / 1000) := by
  have hm0 : 0 < m := by linarith
  have hN := abs_le.mp hNt
  have h1 : m * (st - mvq) ≤ m * lo := mul_le_mul_of_nonneg_left hlo4 hm0.le
  have h2 : m * hi ≤ m * (st + 888 / 10000 * g - mvq) := mul_le_mul_of_nonneg_left hhi4 hm0.le
  constructor <;> nlinarith

theorem v3_zeta {g a₁ α e r0 ι side : ℚ} (hg0 : 0 ≤ g) (hg4 : g ≤ 4) (ha0 : 1 ≤ a₁) (ha1 : a₁ ≤ 51)
    (hα0 : 0 ≤ α) (hα1 : α ≤ 1) (he : |e| ≤ 2) (hr0 : 0 ≤ r0) (hr1 : r0 < 1) (hι0 : 0 ≤ ι) (hι1 : ι ≤ 1)
    (hs : side = 1 ∨ side = -1) :
    -6 ≤ g * a₁ + side * (2 * α * e - r0) - ι ∧ g * a₁ + side * (2 * α * e - r0) - ι ≤ 210 := by
  have he' := abs_le.mp he
  have hae : |α * e| ≤ 2 := by
    rw [abs_mul, abs_of_nonneg hα0]; nlinarith [abs_nonneg e]
  have hae' := abs_le.mp hae
  have hga0 : 0 ≤ g * a₁ := by nlinarith
  have hga1 : g * a₁ ≤ 204 := by nlinarith
  rcases hs with rfl | rfl <;> constructor <;> nlinarith

/-- the walk stays in the cube positions of the window -/
theorem v3_k_window {m T E J : ℕ} {κ16 side kJ : ℤ} {k₀ : ℕ} (hmT : (m : ℤ) = 294912 * T)
    (hk : kJ = (k₀ : ℤ) + 18432 * (κ16 * T + 2 * side + side * (J : ℤ))) (hκ : κ16 = 0 ∨ κ16 = side)
    (hl : side = 1 ∨ side = -1) (hk0 : k₀ < 18432) (hy : 4000 * 18432 * (18432 * ((J : ℤ) + 3)) ≤ m)
    (hE : 111 * m ≤ 1250 * E) :
    (side = 1 → 2 ≤ kJ ∧ kJ ≤ (E : ℤ) - 5) ∧ (side = -1 → -(E : ℤ) ≤ kJ ∧ kJ ≤ -1) := by
  have hEz : (111 : ℤ) * m ≤ 1250 * E := by exact_mod_cast hE
  rcases hl with rfl | rfl <;> rcases hκ with rfl | h <;> (try subst h) <;> refine ⟨?_, ?_⟩ <;> intro hs <;>
    (try norm_num at hs) <;> constructor <;> omega

/-! ## V3 -/

theorem v3_E (m : ℕ) : 111 * m ≤ 1250 * E39 m ∧ 1250 * E39 m ≤ 111 * m + 1249 := by
  have : E39 m = (111 * m + 1250 - 1) / 1250 := rfl
  omega

end F12S.R12
