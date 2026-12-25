import R12V3Hit
import R15Defs

/-!
# Round 15, leg V3 (`arc_hit41`), builder 2: the lemmas (`R15V3Lem`, helper module of `R15V3Hit`)

TD §7.1 "Hitting the interval". Model: round 12's `R12V3Lem`, with the constants of TD: `α = h|e|/q` (no factor
three), `l = 8`, `R = 512`, `κ = 0`, the width `.084`, `m = 3·2^i = 768·T` (`T = 2^(i−8)`), `m = q·n`,
`n = 3qρT` with `q²ρ = 256`, `c = αm = h|e|n`, `x = c + e`, `g = e²`. The lemmas of the model that do not depend
on these constants (`v3_digit`, `v3_floor`, `v3_ph`, `v3_phase_eq`, `v3_split`, `v3_sq`, `v3_ivt`, `v3_cube_hit`,
`v3_cube_carry`, `v3_sq_carry`, `v3_zeta`) are used as they are. Helpers carry the prefix `v341_`.
Part of a Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of
conjecture 12.
-/

namespace F12S.R15

open Real F12S Lumen.Address F12S.R12 F12S.R14

/-! ## The fields of `arcLen41`, named -/

def v341_al (q h : ℕ) (e : ℤ) : ℚ := ((h : ℚ) * ((|e| : ℤ) : ℚ)) / (q : ℚ)

def v341_b0 (m q h : ℕ) (e : ℤ) : ℚ := v341_al q h e ^ 2 * (m : ℚ) + 2 * v341_al q h e * (e : ℚ)

def v341_off (m q h : ℕ) (e side : ℤ) : ℤ :=
  side * (⌊v341_b0 m q h e⌋ - e ^ 2) - (if side < 0 then 1 else 0)

def v341_cut (m q h : ℕ) (e side : ℤ) : ℚ :=
  if side < 0 then Int.fract (v341_b0 m q h e) else 1 - Int.fract (v341_b0 m q h e)

def v341_z (m q h : ℕ) (e κ16 : ℤ) (k₀ : ℕ) : ℚ :=
  (e : ℚ) ^ 3 * ((k₀ : ℚ) * ((k₀ : ℚ) - 1) / 2) +
    (v341_al q h e ^ 3 * (m : ℚ) ^ 2 + 3 * v341_al q h e ^ 2 * (e : ℚ) * (m : ℚ) +
      3 * v341_al q h e * ((e ^ 2 : ℤ) : ℚ)) * (k₀ : ℚ) +
    v341_al q h e ^ 3 * (m : ℚ) + 3 * v341_al q h e ^ 2 * (e : ℚ) + (e : ℚ) ^ 3 * (κ16 : ℚ) / 16

def v341_dl (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ : Bool) : ℤ :=
  ⌊v341_z m q h e κ16 k₀⌋ + (if c₀ then 1 else 0) - v341_off m q h e side - (if a₀ then 1 else 0)

def v341_p0 (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ : Bool) : ℤ :=
  (v341_dl m q h e side κ16 k₀ a₀ c₀ / e ^ 2) % 8

def v341_start (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ : Bool) : ℚ :=
  Int.fract (Int.fract (v341_b0 m q h e) * ((v341_p0 m q h e side κ16 k₀ a₀ c₀ : ℚ) - (side : ℚ)) +
    (side : ℚ) * v341_al q h e ^ 2)

def v341_lo (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool) : ℚ :=
  max (max 0 (if a₀ then v341_cut m q h e side else 0))
    (max (if c₀ then 1 - Int.fract (v341_z m q h e κ16 k₀) else 0)
      (v341_start m q h e side κ16 k₀ a₀ c₀ - (if mv then 1 else 0)))

def v341_hi (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool) : ℚ :=
  min (min 1 (if a₀ then 1 else v341_cut m q h e side))
    (min (if c₀ then 1 else 1 - Int.fract (v341_z m q h e κ16 k₀))
      (v341_start m q h e side κ16 k₀ a₀ c₀ + 84 / 1000 * ((e ^ 2 : ℤ) : ℚ) - (if mv then 1 else 0)))

theorem v341_arcLen (m q h : ℕ) (e side κ16 : ℤ) (k₀ : ℕ) (a₀ c₀ mv : Bool) :
    arcLen41 m q h e side κ16 k₀ a₀ c₀ mv =
      if e ^ 2 ∣ v341_dl m q h e side κ16 k₀ a₀ c₀ then
        v341_hi m q h e side κ16 k₀ a₀ c₀ mv - v341_lo m q h e side κ16 k₀ a₀ c₀ mv else -1 := rfl

/-- from a certificate: `κ = 0`, the class condition and the length -/
theorem v341_cert {m q h : ℕ} {e side κ16 : ℤ} {k₀ : ℕ} {a₀ c₀ mv : Bool}
    (hok : ArcOK41 m q h e side κ16 k₀ a₀ c₀ mv) :
    κ16 = 0 ∧ k₀ < 512 ∧ e ^ 2 ∣ v341_dl m q h e side κ16 k₀ a₀ c₀ ∧
      (1 : ℚ) / 100 < v341_hi m q h e side κ16 k₀ a₀ c₀ mv - v341_lo m q h e side κ16 k₀ a₀ c₀ mv := by
  obtain ⟨h1, h2, h3⟩ := hok
  rw [v341_arcLen] at h3
  split_ifs at h3 with hd
  · exact ⟨h1, h2, hd, h3⟩
  · norm_num at h3

/-! ## The square side: `x² = n·Y + g`, `B = ⌊b₀⌋ = x²/m`, `s = x² mod m = n·[Y]_q + g` -/

theorem v341_al_eq {q h n : ℕ} {e : ℤ} (hq : 0 < q) (hn : 0 < n) :
    v341_al q h e = ((h : ℚ) * (|e| : ℤ) * n) / ((q * n : ℕ) : ℚ) := by
  unfold v341_al
  have : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  have : (q : ℚ) ≠ 0 := by exact_mod_cast hq.ne'
  push_cast
  field_simp

theorem v341_b0_eq {q h n : ℕ} {e : ℤ} (hq : 0 < q) (hn : 0 < n) :
    v341_b0 (q * n) q h e = (((h : ℤ) * |e| * ((h : ℤ) * |e| * n + 2 * e) : ℤ) : ℚ) / (q : ℚ) := by
  unfold v341_b0
  rw [v341_al_eq hq hn]
  have : (n : ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  have : (q : ℚ) ≠ 0 := by exact_mod_cast hq.ne'
  push_cast
  field_simp

/-- the square coordinates: `⌊b₀⌋ = x²/m` and `x² = m·⌊b₀⌋ + n·[Y]_q + g` with `0 < n·[Y]_q + g < m` -/
theorem v341_square_data {m q h n : ℕ} {e x : ℤ} (hm : m = q * n) (hq : 0 < q) (hn : 5 ≤ n)
    (he : e = 1 ∨ e = -1 ∨ e = 2 ∨ e = -2) (hx : x = (h : ℤ) * |e| * n + e) :
    let Y : ℤ := (h : ℤ) * |e| * ((h : ℤ) * |e| * n + 2 * e)
    ⌊v341_b0 m q h e⌋ = Y / q ∧
      Int.fract (v341_b0 m q h e) = ((Y % q : ℤ) : ℚ) / (q : ℚ) ∧
      x ^ 2 = (m : ℤ) * (Y / q) + (n * (Y % q) + e ^ 2) ∧
      0 < n * (Y % q) + e ^ 2 ∧ n * (Y % q) + e ^ 2 < (m : ℤ) := by
  intro Y
  subst hm
  have hn0 : 0 < n := by omega
  have h3q : (0 : ℤ) < q := by exact_mod_cast hq
  have hb := v341_b0_eq (h := h) (e := e) hq hn0
  have hdm := Int.emod_add_ediv_mul Y q
  have hr0 := Int.emod_nonneg Y h3q.ne'
  have hr1 := Int.emod_lt_of_pos Y h3q
  have hg1 : 1 ≤ e ^ 2 := by rcases he with h | h | h | h <;> subst h <;> norm_num
  have hg4 : e ^ 2 ≤ 4 := by rcases he with h | h | h | h <;> subst h <;> norm_num
  have hqQ : (0 : ℚ) < q := by exact_mod_cast hq
  have hY : (Y : ℚ) / (q : ℚ) = (Y / q : ℤ) + ((Y % q : ℤ) : ℚ) / (q : ℚ) := by
    field_simp
    have : (Y : ℚ) = ((Y % q + Y / q * q : ℤ) : ℚ) := by rw [hdm]
    rw [this]
    push_cast
    ring
  have hfr0 : (0 : ℚ) ≤ ((Y % q : ℤ) : ℚ) / (q : ℚ) := by
    apply div_nonneg
    · exact_mod_cast hr0
    · positivity
  have hfr1 : ((Y % q : ℤ) : ℚ) / (q : ℚ) < 1 := by
    rw [div_lt_one hqQ]
    exact_mod_cast hr1
  have hfl : ⌊v341_b0 (q * n) q h e⌋ = Y / q := by
    rw [hb, hY, Int.floor_eq_iff]
    constructor <;> linarith
  refine ⟨hfl, ?_, ?_, ?_, ?_⟩
  · rw [Int.fract, hfl, hb, hY]
    ring
  · rw [hx]
    have : Y = Y % q + Y / q * q := hdm.symm
    push_cast
    linear_combination (n : ℤ) * this
  · have : (0 : ℤ) ≤ n * (Y % q) := mul_nonneg (by positivity) hr0
    linarith
  · push_cast
    have : (n : ℤ) * (Y % q) ≤ n * (q - 1) := by
      apply mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    have : (5 : ℤ) ≤ n := by exact_mod_cast hn
    nlinarith

/-! ## The cube side -/

/-- the integer `D` of the walk position `k = k₀ + 512·w` (`n = 3qρT`, `c = h|e|n`) -/
def v341_D (q ρ T h E1 e C0 k₀ w : ℤ) : ℤ :=
  ((h * E1 * (3 * q * ρ * T)) + e) ^ 3 * (C0 + 256 * w * (k₀ + 512 * w + k₀ - 1)) - e ^ 3 * C0 +
    h * E1 * ((h * E1 * (3 * q * ρ * T)) ^ 2 + 3 * (h * E1 * (3 * q * ρ * T)) * e + 3 * e ^ 2) *
      (2 * q * ρ) * w

theorem v341_D_eq {m : ℕ} {q ρ T h E1 e C0 k₀ w : ℤ} (hm : (m : ℤ) = 768 * T) (hT : 0 < T)
    (hC0 : 2 * C0 = k₀ * (k₀ - 1)) :
    let c := h * E1 * (3 * q * ρ * T)
    let x := c + e
    let k := k₀ + 512 * w
    (x : ℚ) ^ 3 * ((k : ℚ) * ((k : ℚ) - 1) / 2) - (e : ℚ) ^ 3 * ((k₀ : ℚ) * ((k₀ : ℚ) - 1) / 2) +
        ((x : ℚ) ^ 3 - (e : ℚ) ^ 3) * ((k : ℚ) - k₀) / m = (v341_D q ρ T h E1 e C0 k₀ w : ℚ) := by
  intro c x k
  have hmQ : (m : ℚ) = 768 * T := by exact_mod_cast hm
  have hTQ : (T : ℚ) ≠ 0 := by exact_mod_cast hT.ne'
  have hC0Q : 2 * (C0 : ℚ) = k₀ * (k₀ - 1) := by exact_mod_cast hC0
  have hdiv : ((x : ℚ) ^ 3 - (e : ℚ) ^ 3) * ((k : ℚ) - k₀) / m =
      (h : ℚ) * E1 * (((c : ℚ)) ^ 2 + 3 * c * e + 3 * (e : ℚ) ^ 2) * (2 * q * ρ) * w := by
    rw [hmQ]
    simp only [x, k, c]
    push_cast
    field_simp
    ring
  rw [hdiv]
  simp only [v341_D, x, k, c]
  push_cast
  linear_combination (((h : ℚ) * E1 * (3 * q * ρ * T) + e) ^ 3 - (e : ℚ) ^ 3) * (-1 / 2 : ℚ) * hC0Q

/-- the walk's integer increment `Ψ(j)` -/
def v341_Psi (q ρ h E1 e lam k₀ : ℤ) (j : ℤ) : ℤ :=
  e ^ 3 * (lam * 512 * j * (k₀ + 2 * lam * 512) + 256 * j * (512 * j - lam)) +
    lam * j * e ^ 2 * h * E1 * (6 * q * ρ)

/-- the shapes' constants: `q²ρ = 256` -/
def v341_Q (q ρ : ℤ) : Prop :=
  (q = 1 ∧ ρ = 256) ∨ (q = 4 ∧ ρ = 16) ∨ (q = 8 ∧ ρ = 4) ∨ (q = 16 ∧ ρ = 1)

/-- TD §7.1: the lift of `A(k)` modulo `m` has the increments `Ψ` -/
theorem v341_D_step {q ρ T h E1 e C0 k₀ lam : ℤ} (hq : v341_Q q ρ) (hl : lam = 1 ∨ lam = -1) (j : ℤ) :
    (768 * T) ∣ v341_D q ρ T h E1 e C0 k₀ (2 * lam + lam * j) -
      v341_D q ρ T h E1 e C0 k₀ (2 * lam) - v341_Psi q ρ h E1 e lam k₀ j := by
  unfold v341_Q at hq
  refine ⟨h * E1 * q * ρ * ((h * E1 * (3 * q * ρ * T)) ^ 2 + 3 * (h * E1 * (3 * q * ρ * T)) * e +
      3 * e ^ 2) * (lam * j * (2 * k₀ - 1) + 512 * j * (4 + j)) +
      2 * ρ * h ^ 2 * E1 ^ 2 * lam * j * (h * E1 * (3 * q * ρ * T) + 3 * e), ?_⟩
  unfold v341_D v341_Psi
  rcases hq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
    rcases hl with rfl | rfl <;> ring

/-- TD §7.1: `D(k) ≡ 0` modulo `32` (so modulo `gl = 8g`) when `32 ∣ T` -/
theorem v341_D_dvd {q ρ T h E1 e C0 k₀ w : ℤ} (hq : v341_Q q ρ) (hT : (32 : ℤ) ∣ T) :
    (32 : ℤ) ∣ v341_D q ρ T h E1 e C0 k₀ w := by
  have h2 : (32 : ℤ) ∣ 2 * q * ρ := by
    unfold v341_Q at hq
    rcases hq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> norm_num
  obtain ⟨a, ha⟩ := hT
  obtain ⟨b, hb⟩ := h2
  refine ⟨h * E1 * (3 * q * ρ * a) * ((h * E1 * (3 * q * ρ * (32 * a))) ^ 2 +
      3 * (h * E1 * (3 * q * ρ * (32 * a))) * e + 3 * e ^ 2) * C0 +
      (h * E1 * (3 * q * ρ * (32 * a)) + e) ^ 3 * 8 * w * (k₀ + 512 * w + k₀ - 1) +
      h * E1 * ((h * E1 * (3 * q * ρ * (32 * a))) ^ 2 + 3 * (h * E1 * (3 * q * ρ * (32 * a))) * e +
        3 * e ^ 2) * b * w, ?_⟩
  unfold v341_D
  rw [ha, hb]
  ring

/-! ## The walk -/

/-- the walk increments (TD §7.1): `σΨ(j) ≥ (R²/2)·j²` and `σ(Ψ(j+1) − Ψ(j)) ≤ 8R²(j + 4)`, `R = 512` -/
theorem v341_walk_bounds {E1 σ lam k₀ H j : ℤ} (hE : E1 = 1 ∨ E1 = 2) (hs : σ = 1 ∨ σ = -1)
    (hl : lam = 1 ∨ lam = -1) (hk0 : 0 ≤ k₀) (hk1 : k₀ < 512) (hH0 : 0 ≤ H) (hH1 : H ≤ 1536)
    (hj : 0 ≤ j) :
    let Ψ : ℤ → ℤ := fun j => (σ * E1) ^ 3 * (lam * 512 * j * (k₀ + 2 * lam * 512) +
      256 * j * (512 * j - lam)) + lam * j * (σ * E1) ^ 2 * H
    256 * 512 * j ^ 2 ≤ σ * Ψ j ∧ σ * (Ψ (j + 1) - Ψ j) ≤ 8 * 512 ^ 2 * (j + 4) := by
  intro Ψ
  simp only [Ψ]
  rcases hE with rfl | rfl <;> rcases hs with rfl | rfl <;> rcases hl with rfl | rfl <;>
    constructor <;> nlinarith [mul_nonneg hj hH0, mul_nonneg hj hk0, mul_nonneg hj (show (0 : ℤ) ≤ 1536 - H by omega),
      mul_nonneg hj (show (0 : ℤ) ≤ 511 - k₀ by omega), mul_nonneg hj hj]

/-- the size of the walk: from `y² ≤ 4m + 32R²` and `m ≥ 3·2^58`, `4000·R·y ≤ m` -/
theorem v341_jbound {m y : ℚ} (hm : 3 * 2 ^ 58 ≤ m) (hy0 : 0 ≤ y) (hy : y ^ 2 ≤ 4 * m + 32 * 512 ^ 2) :
    4000 * 512 * y ≤ m := by
  by_contra hc
  have hc := lt_of_not_ge hc
  have h1 : m ^ 2 < (4000 * 512 * y) ^ 2 := by
    have : 0 ≤ m := by linarith
    nlinarith
  nlinarith

/-! ## The square label at the lifted address -/

/-- the square label at the lifted address (TD §7.1: the target lies on the certified arc, in the class) -/
theorem v341_lift {m x : ℕ} (hm : 0 < m) {E : ℕ} (hE : 84 * m ≤ 1000 * E) (hmbig : (3 * 2 ^ 58 : ℚ) ≤ m)
    {B s side A g Nt a₁ β K₁ b : ℤ}
    (hxs : (x : ℤ) ^ 2 = m * B + s) (hs1 : 1 ≤ s) (hs2 : s < m) (hl : side = 1 ∨ side = -1)
    (hg : g = 1 ∨ g = 4) (hsg : (m : ℤ) ∣ 8 * (s - g)) (hNt0 : 0 ≤ Nt) (hNt1 : Nt < m)
    (ha1 : A ≤ a₁) (ha1' : a₁ ≤ A + 9)
    (hβ : β = Nt - (s * a₁ + side * B - (if side < 0 then 1 else 0)) + m * K₁)
    (hβ0 : 0 ≤ β) (hβ1 : (β : ℚ) ≤ m * (84 / 1000 * g - 2 / 1000)) (hdiv : 8 * g ∣ β)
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
    have : 8 * g * j₂ < 0 := by
      have := mul_pos (show (0 : ℤ) < 8 * g by omega) (show 0 < -j₂ by omega)
      linarith
    omega
  refine ⟨a₁ + 8 * j₂, by omega, ?_, ?_⟩
  · -- the lift stays in the window
    have hj2Q : (8 * (j₂ : ℚ)) * g ≤ m * (84 / 1000 * g - 2 / 1000) := by
      have : (β : ℚ) = 8 * g * j₂ := by exact_mod_cast hj₂
      nlinarith
    have hgQ : (g : ℚ) = 1 ∨ (g : ℚ) = 4 := by rcases hg with h | h <;> [left; right] <;> exact_mod_cast h
    have hj3 : 8 * (j₂ : ℚ) ≤ m * (84 / 1000 - 5 / 10000) := by
      rcases hgQ with h | h <;> rw [h] at hj2Q <;> nlinarith
    have hEQ : (84 : ℚ) * m ≤ 1000 * E := by exact_mod_cast hE
    have : (8 * j₂ : ℚ) + 14 ≤ E := by nlinarith
    have : 8 * j₂ + 14 ≤ (E : ℤ) := by exact_mod_cast this
    omega
  · obtain ⟨hsq, hV0, hV1⟩ := v3_sq hm hxs hs1 hs2 hl (a₁ + 8 * j₂)
    rw [hsq]
    have hN : (s * (a₁ + 8 * j₂) + side * B - (if side < 0 then 1 else 0)) % (m : ℤ) = Nt := by
      have : s * (a₁ + 8 * j₂) + side * B - (if side < 0 then 1 else 0) = Nt + (K₁ + t * j₂) * m := by
        have h48 : 8 * s * j₂ = 8 * g * j₂ + m * t * j₂ := by linear_combination j₂ * ht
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

theorem v341_sq4 (u : ℚ) : (512 * (u + 4)) ^ 2 ≤ 2 * 512 ^ 2 * u ^ 2 + 32 * 512 ^ 2 := by
  nlinarith [sq_nonneg (u - 4)]

theorem v341_u_bound {side : ℤ} {k₀ J : ℕ} (hl : side = 1 ∨ side = -1) (hk0 : k₀ < 512) :
    |(k₀ : ℚ) + 512 * side * ((J : ℚ) + 2)| ≤ 512 * ((J : ℚ) + 3) := by
  have hk0Q : (k₀ : ℚ) < 512 := by exact_mod_cast hk0
  have hk0Q' : (0 : ℚ) ≤ k₀ := by positivity
  have hJQ : (0 : ℚ) ≤ J := by positivity
  rw [abs_le]
  rcases hl with rfl | rfl <;> constructor <;> push_cast <;> linarith

theorem v341_eps_bound {m y α E2 e3 u : ℚ} (hm : (3 * 2 ^ 58 : ℚ) ≤ m) (hy : 4000 * 512 * y ≤ m)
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

/-- the lift's distance `β` (TD §7.1: the target lies on the certified arc of the tested squares) -/
theorem v341_beta_bounds {m Nt w st mvq ζ lo hi g : ℚ} (hm : 1000000 ≤ m) (hNt : |Nt - w| ≤ 1)
    (hwlo : m * (lo + 3 / 1000) < w) (hwhi : w < m * (hi - 3 / 1000)) (hlo4 : st - mvq ≤ lo)
    (hhi4 : hi ≤ st + 84 / 1000 * g - mvq) (hζ0 : -6 ≤ ζ) (hζ1 : ζ ≤ 210) :
    0 ≤ Nt - m * st - ζ + m * mvq ∧ Nt - m * st - ζ + m * mvq ≤ m * (84 / 1000 * g - 2 / 1000) := by
  have hm0 : 0 < m := by linarith
  have hN := abs_le.mp hNt
  have h1 : m * (st - mvq) ≤ m * lo := mul_le_mul_of_nonneg_left hlo4 hm0.le
  have h2 : m * hi ≤ m * (st + 84 / 1000 * g - mvq) := mul_le_mul_of_nonneg_left hhi4 hm0.le
  constructor <;> nlinarith

/-- the walk stays in the cube positions of the window -/
theorem v341_k_window {m E J : ℕ} {side kJ : ℤ} {k₀ : ℕ}
    (hk : kJ = (k₀ : ℤ) + 512 * (2 * side + side * (J : ℤ)))
    (hl : side = 1 ∨ side = -1) (hk0 : k₀ < 512) (hy : 4000 * 512 * (512 * ((J : ℤ) + 3)) ≤ m)
    (hE : 84 * m ≤ 1000 * E) :
    (side = 1 → 2 ≤ kJ ∧ kJ ≤ (E : ℤ) - 5) ∧ (side = -1 → -(E : ℤ) ≤ kJ ∧ kJ ≤ -1) := by
  have hEz : (84 : ℤ) * m ≤ 1000 * E := by exact_mod_cast hE
  rcases hl with rfl | rfl <;> refine ⟨?_, ?_⟩ <;> intro hs <;>
    (try norm_num at hs) <;> constructor <;> omega

theorem v341_E (m : ℕ) : 84 * m ≤ 1000 * E41 m ∧ 1000 * E41 m ≤ 84 * m + 999 := by
  have : E41 m = (84 * m + 1000 - 1) / 1000 := rfl
  omega

end F12S.R15
