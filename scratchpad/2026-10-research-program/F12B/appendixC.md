### C.1 `F12B.Defs` (0 statements, 0 with `sorry`)

```lean
/-- `Λ(m) = ⌊log₂ m⌋ + 1`, the number of binary digits of `m`; every harmonic sum of the proof is
at most a multiple of it. -/
def LL (m : ℕ) : ℕ := Nat.log 2 m + 1

/-- the scale `T = Λ(m)^4` -/
def Tsc (m : ℕ) : ℕ := LL m ^ 4

/-- **the only form in which the size of the base enters the proof**: the logarithmic scale is at
least `3·10^9` and `T^(2·10^6) ≤ m`.  The numeral `10^(10^9)` occurs in `F12B.Scale`
(`big_of_numeral`) and in `F12B.Main` only; no other module may mention it (BLUEPRINT §3). -/
def Big (b : ℕ) : Prop := 3 * 10 ^ 9 ≤ LL (b - 1) ∧ Tsc (b - 1) ^ 2000000 ≤ b - 1

/-- signed residues modulo `M`: the integers `-⌊M/2⌋ ≤ j < M - ⌊M/2⌋` -/
def sres (M : ℕ) : Finset ℤ := Finset.Ico (-((M / 2 : ℕ) : ℤ)) ((M : ℤ) - ((M / 2 : ℕ) : ℤ))

/-- exponential sum of the labels `lab 0, …, lab (N-1)` at the frequency `h` of `ℤ/b` -/
noncomputable def esum (b N : ℕ) (lab : ℕ → ℕ) (h : ℤ) : ℂ :=
  ∑ i ∈ range N, ee ((h : ℝ) * (lab i : ℝ) / b)

/-- exponential sum of a set of labels -/
noncomputable def fsum (b : ℕ) (S : Finset ℕ) (h : ℤ) : ℂ :=
  ∑ d ∈ S, ee ((h : ℝ) * (d : ℝ) / b)

/-- partial bin coefficient: the mean over `y < M` of `e(-θ y / M)` restricted to `y₀ ≤ y` -/
noncomputable def binc (M y₀ : ℕ) (θ : ℝ) : ℂ :=
  (1 / (M : ℂ)) * ∑ y ∈ Ico y₀ M, ee (-(θ * y / M))

/-- the character `d ↦ e(h d / b)` on `Fin b` -/
noncomputable def chi (b : ℕ) (h : ℤ) : Fin b → ℂ := fun d => ee ((h : ℝ) * ((d : ℕ) : ℝ) / b)

/-- the coefficient functional `g ↦ b⁻¹ Σ_d g(d) conj(χ_h(d))` -/
noncomputable def coef (b : ℕ) (h : ℤ) : (Fin b → ℂ) →ₗ[ℂ] ℂ :=
  ∑ d : Fin b, ((1 / (b : ℂ)) * (starRingEnd ℂ) (chi b h d)) • (LinearMap.proj d : (Fin b → ℂ) →ₗ[ℂ] ℂ)

/-- label of a linear block: `N + [y₀ ≤ N]` with `N = (B + s i) mod m` -/
def linLab (m B s y₀ i : ℕ) : ℕ := (B + s * i) % m + (if y₀ ≤ (B + s * i) % m then 1 else 0)

/-- the digit `⌊b · (Y mod m^p) / m^p⌋` of a phase numerator `Y` -/
def bdig (b p : ℕ) (Y : ℤ) : ℕ := b * (Y % (((b - 1 : ℕ) : ℤ)) ^ p).toNat / (b - 1) ^ p

/-- square phase numerator: `X + m (U - (k+1) X)` -/
def sY (m : ℕ) (X U : ℤ) (k : ℕ) : ℤ := X + (m : ℤ) * (U - ((k : ℤ) + 1) * X)

/-- cube phase numerator: `X + m (U - (k+1) X) + m² (α + β k + X C(k,2))` -/
def qY (m : ℕ) (X U α β : ℤ) (k : ℕ) : ℤ :=
  X + (m : ℤ) * (U - ((k : ℤ) + 1) * X) + (m : ℤ) ^ 2 * (α + β * k + X * ((k.choose 2 : ℕ) : ℤ))

/-- label of a square block at position `k` -/
def sLab (b : ℕ) (X U : ℤ) (k : ℕ) : ℕ := bdig b 2 (sY (b - 1) X U k)

/-- label of a quadratic (cube) block at position `k` -/
def qLab (b : ℕ) (X U α β : ℤ) (k : ℕ) : ℕ := bdig b 3 (qY (b - 1) X U α β k)

/-- exponential sum of the quadratic block on the `N` positions from `k₁` -/
noncomputable def qsum (b : ℕ) (X U α β : ℤ) (k₁ N : ℕ) (h : ℤ) : ℂ :=
  esum b N (fun i => qLab b X U α β (k₁ + i)) h

/-- exponents of `(m n)²` -/
def je2 (u v : ℕ) : Fin 6 → ℕ := ![2 * (u + v), (u + v) + v, 2 * v, u + v, v, 0]

/-- coefficients of `(m n)²` -/
def jz2 (a c : ℤ) : Fin 6 → ℤ :=
  ![a ^ 2, 2 * a * (c - a), (c - a) ^ 2, -(2 * a * c), -(2 * (c - a) * c), c ^ 2]

/-- exponents of `(m n)³` -/
def je3 (u v : ℕ) : Fin 10 → ℕ :=
  ![3 * (u + v), 2 * (u + v) + v, (u + v) + 2 * v, 3 * v, 2 * (u + v), (u + v) + v, 2 * v, u + v, v, 0]

/-- coefficients of `(m n)³` -/
def jz3 (a c : ℤ) : Fin 10 → ℤ :=
  ![a ^ 3, 3 * a ^ 2 * (c - a), 3 * a * (c - a) ^ 2, (c - a) ^ 3, -(3 * a ^ 2 * c),
    -(6 * a * (c - a) * c), -(3 * (c - a) ^ 2 * c), 3 * a * c ^ 2, 3 * (c - a) * c ^ 2, -c ^ 3]

/-- `X(k) = Σ_{e > k} z_e` -/
def JX (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) : ℤ := ∑ t, if k < e t then z t else 0

/-- `U(k) = Σ_{e > k} e z_e` -/
def JU (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) : ℤ := ∑ t, if k < e t then (e t : ℤ) * z t else 0

/-- `Σ_{e > k} z_e C(e - 1, 2)` -/
def JA (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) : ℤ :=
  ∑ t, if k < e t then z t * (((e t - 1).choose 2 : ℕ) : ℤ) else 0

/-- the part of `Σ z_e b^e` above position `k`, divided by `b^(k+1)` -/
def Zhi (b : ℕ) (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) : ℤ :=
  ∑ t, if k < e t then z t * (b : ℤ) ^ (e t - k - 1) else 0

/-- the part of `Σ z_e b^e` at or below position `k` -/
def Zlo (b : ℕ) (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) : ℤ :=
  ∑ t, if e t ≤ k then z t * (b : ℤ) ^ e t else 0

/-- the trimmed block of the junction value `ε`: the positions `k < len` with `ε + q ≤ k` and no
junction in `(ε, k]` -/
def blk (e : Fin n → ℕ) (q len ε : ℕ) : Finset ℕ :=
  (range len).filter (fun k => ε + q ≤ k ∧ ∀ t, e t ≤ k → e t ≤ ε)

/-- the junction values -/
def jvals (e : Fin n → ℕ) : Finset ℕ := Finset.image e univ

/-- square parameters of the two-run number at position `k` -/
def X2 (u v a c k : ℕ) : ℤ := JX (je2 u v) (jz2 a c) k
def U2 (u v a c k : ℕ) : ℤ := JU (je2 u v) (jz2 a c) k

/-- cube parameters of the two-run number at position `k` -/
def X3 (u v a c k : ℕ) : ℤ := JX (je3 u v) (jz3 a c) k
def U3 (u v a c k : ℕ) : ℤ := JU (je3 u v) (jz3 a c) k
def A3 (u v a c k : ℕ) : ℤ := JA (je3 u v) (jz3 a c) k
def B3 (u v a c k : ℕ) : ℤ := -(U3 u v a c k - 2 * X3 u v a c k)

/-- `n` has the value and the length of the two-run number `[a]^u [c]^v` -/
def TwoRun (b n u v a c : ℕ) : Prop :=
  ((b : ℤ) - 1) * n = a * (b : ℤ) ^ (u + v) - ((a : ℤ) - c) * (b : ℤ) ^ v - c ∧
    b ^ (u + v - 1) ≤ n ∧ n < b ^ (u + v)

/-- niceness as it is used: `b` digits in all, no letter twice -/
def NiceDig (b n : ℕ) : Prop :=
  Niceness.len b (n ^ 2) + Niceness.len b (n ^ 3) = b ∧
  (∀ i < Niceness.len b (n ^ 2), ∀ j < Niceness.len b (n ^ 3),
      Niceness.dig b (n ^ 2) i ≠ Niceness.dig b (n ^ 3) j) ∧
  (∀ i < Niceness.len b (n ^ 2), ∀ j < Niceness.len b (n ^ 2), i ≠ j →
      Niceness.dig b (n ^ 2) i ≠ Niceness.dig b (n ^ 2) j) ∧
  (∀ i < Niceness.len b (n ^ 3), ∀ j < Niceness.len b (n ^ 3), i ≠ j →
      Niceness.dig b (n ^ 3) i ≠ Niceness.dig b (n ^ 3) j)
```

### C.2 `F12B.Scale` (11 statements, 10 with `sorry`)

```lean
/-- `2^(Λ-1) ≤ m < 2^Λ` -/
theorem LL_spec {m : ℕ} (hm : 1 ≤ m) : 2 ^ (LL m - 1) ≤ m ∧ m < 2 ^ LL m

theorem LL_mono {m m' : ℕ} (h : m ≤ m') : LL m ≤ LL m'

theorem LL_cube (m : ℕ) : LL (m ^ 3) ≤ 3 * LL m

/-- the harmonic sum: `Σ_{j=1}^{n} 1/j ≤ ⌊log₂ n⌋ + 1` -/
theorem harm_le (n : ℕ) : ∑ j ∈ Icc 1 n, (1 : ℝ) / j ≤ LL n

/-- from a power of ten to the scale, **for a variable exponent**: `10^e ≥ 8^e = 2^(3e)` -/
theorem LL_large_gen (e : ℕ) {m : ℕ} (h : 10 ^ e ≤ m) : 3 * e ≤ LL m

/-- the dyadic inequality: `x^K ≤ 2^(x-1)` for `x ≥ 3·10^9`, `K = 8·10^6` -/
theorem dyadic_pow {x : ℕ} (hx : 3 * 10 ^ 9 ≤ x) : x ^ 8000000 ≤ 2 ^ (x - 1)

/-- **the scale**, for a variable exponent `e ≥ 10^9` -/
theorem big_of_pow (e : ℕ) (he : 10 ^ 9 ≤ e) {b : ℕ} (hb : 10 ^ e + 1 ≤ b) : Big b

/-- **the numeral enters here**, by instantiation only: the kernel refuses to evaluate
`10 ^ (10 ^ 9)`, so no tactic may rewrite, simplify or decide a goal that contains it -/
theorem big_of_numeral {b : ℕ} (hb : 10 ^ (10 ^ 9) + 1 ≤ b) : Big b
  -- proved in the scratch package

/-- every logarithmic factor of the proof is below `T` -/
theorem Big.T_large {b : ℕ} (h : Big b) :
    10 ^ 36 ≤ Tsc (b - 1) ∧ 400000 * LL (b - 1) ^ 3 ≤ Tsc (b - 1)

theorem Big.large {b : ℕ} (h : Big b) : 10 ^ 36 ≤ b

/-- powers of the scale up to `2·10^6` are below `m` -/
theorem Big.pow_le {b : ℕ} (h : Big b) {k : ℕ} (hk : k ≤ 2000000) : Tsc (b - 1) ^ k ≤ b - 1
```

### C.3 `F12B.Fourier` (19 statements, 19 with `sorry`)

```lean
theorem sres_card (M : ℕ) : (sres M).card = M

theorem sres_abs {M : ℕ} {j : ℤ} (hj : j ∈ sres M) : 2 * |j| ≤ M

theorem zero_mem_sres {M : ℕ} (hM : 0 < M) : (0 : ℤ) ∈ sres M

/-- two signed residues congruent modulo `M` are equal -/
theorem sres_inj {M : ℕ} {i j : ℤ} (hi : i ∈ sres M) (hj : j ∈ sres M) (h : (M : ℤ) ∣ i - j) :
    i = j

/-- a sum of an `M`-periodic function over the signed residues is the sum over `0, …, M-1` -/
theorem sum_sres_eq_range {M : ℕ} (hM : 0 < M) (F : ℤ → ℂ) (hF : ∀ x, F (x + M) = F x) :
    ∑ j ∈ sres M, F j = ∑ k ∈ range M, F (k : ℤ)

/-- orthogonality over the signed residues -/
theorem orth_sres {M : ℕ} (hM : 0 < M) (n : ℤ) :
    ∑ j ∈ sres M, ee ((n : ℝ) * j / M) = if (M : ℤ) ∣ n then (M : ℂ) else 0

theorem esum_add_period {b : ℕ} (hb : 0 < b) (N : ℕ) (lab : ℕ → ℕ) (h : ℤ) :
    esum b N lab (h + b) = esum b N lab h

theorem norm_esum_le (b N : ℕ) (lab : ℕ → ℕ) (h : ℤ) : ‖esum b N lab h‖ ≤ N

theorem norm_fsum_le (b : ℕ) (S : Finset ℕ) (h : ℤ) : ‖fsum b S h‖ ≤ S.card

/-- Parseval for two families of labels: the number of coincidences -/
theorem cross_count {b : ℕ} (hb : 0 < b) (N₁ N₂ : ℕ) (lab₁ lab₂ : ℕ → ℕ)
    (h₁ : ∀ i < N₁, lab₁ i < b) (h₂ : ∀ i < N₂, lab₂ i < b) :
    ∑ h ∈ sres b, esum b N₁ lab₁ h * (starRingEnd ℂ) (esum b N₂ lab₂ h)
      = (b : ℂ) * (((range N₁ ×ˢ range N₂).filter (fun p => lab₁ p.1 = lab₂ p.2)).card : ℂ)

/-- **Forcing** (PROOF §3, "Forcing a small remainder"): two families without a common label -/
theorem forcing {b : ℕ} (hb : 0 < b) (N₁ N₂ : ℕ) (lab₁ lab₂ : ℕ → ℕ)
    (h₁ : ∀ i < N₁, lab₁ i < b) (h₂ : ∀ i < N₂, lab₂ i < b)
    (hdisj : ∀ i < N₁, ∀ i' < N₂, lab₁ i ≠ lab₂ i') :
    (N₁ : ℝ) * N₂ ≤ ∑ h ∈ (sres b).erase 0, ‖esum b N₁ lab₁ h‖ * ‖esum b N₂ lab₂ h‖

/-- Parseval for a set of labels -/
theorem parseval_fsum {b : ℕ} (hb : 0 < b) (S : Finset ℕ) (hS : S ⊆ range b) :
    ∑ h ∈ sres b, ‖fsum b S h‖ ^ 2 = (b : ℝ) * S.card

/-- Fourier inversion for the indicator of a set of labels -/
theorem inversion_fsum {b : ℕ} (hb : 0 < b) (S : Finset ℕ) (hS : S ⊆ range b) (d : Fin b) :
    ∑ h ∈ sres b, ((1 / (b : ℂ)) * (starRingEnd ℂ) (fsum b S h)) * chi b h d
      = if (d : ℕ) ∈ S then 1 else 0

theorem chi_mul (b : ℕ) (h h' : ℤ) : chi b h * chi b h' = chi b (h + h')

theorem coef_apply (b : ℕ) (h : ℤ) (g : Fin b → ℂ) :
    coef b h g = (1 / (b : ℂ)) * ∑ d : Fin b, g d * (starRingEnd ℂ) (chi b h d)

theorem coef_chi {b : ℕ} (hb : 0 < b) (h h' : ℤ) :
    coef b h (chi b h') = if (b : ℤ) ∣ h' - h then 1 else 0

/-- Cauchy–Schwarz for one coefficient -/
theorem coef_norm_sq_le {b : ℕ} (hb : 0 < b) (h : ℤ) (g : Fin b → ℂ) :
    ‖coef b h g‖ ^ 2 ≤ (1 / (b : ℝ)) * ∑ d : Fin b, ‖g d‖ ^ 2

/-- Cauchy–Schwarz for the coefficient of a product -/
theorem coef_mul_norm_sq_le {b : ℕ} (hb : 0 < b) (h : ℤ) (g g' : Fin b → ℂ) :
    ‖coef b h (g * g')‖ ^ 2
      ≤ ((1 / (b : ℝ)) * ∑ d : Fin b, ‖g d‖ ^ 2) * ((1 / (b : ℝ)) * ∑ d : Fin b, ‖g' d‖ ^ 2)

/-- Parseval for a trigonometric polynomial with frequencies in distinct classes -/
theorem l2_of_coeffs {b : ℕ} (hb : 0 < b) (S : Finset ℤ) (hS : S ⊆ sres b) (a : ℤ → ℂ) :
    (1 / (b : ℝ)) * ∑ d : Fin b, ‖(∑ h ∈ S, a h • chi b h) d‖ ^ 2 = ∑ h ∈ S, ‖a h‖ ^ 2
```

### C.4 `F12B.Bins` (9 statements, 9 with `sorry`)

```lean
theorem binc_norm_le_one {M : ℕ} (hM : 0 < M) (y₀ : ℕ) (θ : ℝ) : ‖binc M y₀ θ‖ ≤ 1

/-- the geometric bound: `|c| ≤ 1 / (2 M ‖θ/M‖)` -/
theorem binc_norm_le {M : ℕ} (hM : 0 < M) (y₀ : ℕ) (θ : ℝ) :
    ‖binc M y₀ θ‖ * (2 * M * distInt (θ / M)) ≤ 1

theorem distInt_small {M : ℕ} (hM : 0 < M) {θ : ℝ} (hθ : 2 * |θ| ≤ M) :
    distInt (θ / M) = |θ| / M

/-- the distance of `(j + κ)/M` to the integers for a signed residue `j ≠ 0` and `|κ| ≤ 1/2` -/
theorem distInt_bin {M : ℕ} (hM : 2 ≤ M) {j : ℤ} (hj : j ∈ sres M) (hj0 : j ≠ 0) {κ : ℝ}
    (hκ : |κ| ≤ 1 / 2) : (|(j : ℝ)| - 1 / 2) / M ≤ distInt (((j : ℝ) + κ) / M)

/-- the envelope: `|c_j| ≤ 1/(2|j| - 1)` -/
theorem binc_env {M : ℕ} (hM : 2 ≤ M) (y₀ : ℕ) {j : ℤ} (hj : j ∈ sres M) (hj0 : j ≠ 0) {κ : ℝ}
    (hκ : |κ| ≤ 1 / 2) : ‖binc M y₀ ((j : ℝ) + κ)‖ * (2 * |(j : ℝ)| - 1) ≤ 1

/-- the absolute sum of the bin coefficients -/
theorem sum_binc_le {M : ℕ} (hM : 2 ≤ M) (y₀ : ℕ) {κ : ℝ} (hκ : |κ| ≤ 1 / 2) :
    ∑ j ∈ sres M, ‖binc M y₀ ((j : ℝ) + κ)‖ ≤ 2 * LL M

/-- the finite Fourier expansion of `y ↦ e(-θ y / M) [y₀ ≤ y]` on `0 ≤ y < M` -/
theorem bin_expand {M : ℕ} (hM : 0 < M) (y₀ : ℕ) (θ : ℝ) (y : ℕ) (hy : y < M) :
    ∑ j ∈ sres M, binc M y₀ ((j : ℝ) + θ) * ee ((j : ℝ) * y / M)
      = if y₀ ≤ y then ee (-(θ * y / M)) else 0

/-- **the exact expansion of a digit** (PROOF §3.1, first display): for every integer `Y` and
frequency `h`, `e(h ⌊b (Y mod m^p)/m^p⌋ / b) = Σ_j c_j e((h + j b) Y / m^p)`, `b = m + 1` -/
theorem bdig_expand {m : ℕ} (hm : 2 ≤ m) (p : ℕ) (hp : 1 ≤ p) (h Y : ℤ) :
    ee ((h : ℝ) * (bdig (m + 1) p Y : ℝ) / ((m + 1 : ℕ) : ℝ))
      = ∑ j ∈ sres (m ^ p), binc (m ^ p) 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
          * ee (((h : ℝ) + j * ((m : ℝ) + 1)) * Y / ((m ^ p : ℕ) : ℝ))

/-- the expansion of the label of a linear block (PROOF §2 "Linear estimate", first display, with
the cut written as a second bin coefficient) -/
theorem linLab_expand {m : ℕ} (hm : 2 ≤ m) (B s y₀ : ℕ) (h : ℤ) (i : ℕ) :
    ee ((h : ℝ) * (linLab m B s y₀ i : ℝ) / ((m + 1 : ℕ) : ℝ))
      = ∑ j ∈ sres m, (binc m 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
            + (ee ((h : ℝ) / ((m : ℝ) + 1)) - 1) * binc m y₀ ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1)))
          * ee (((h : ℝ) + j) * ((B + s * i : ℕ) : ℝ) / m)
```

### C.5 `F12B.Linear` (6 statements, 6 with `sorry`)

```lean
theorem linLab_lt {m : ℕ} (hm : 1 ≤ m) (B s y₀ i : ℕ) : linLab m B s y₀ i < m + 1

/-- the labels of a linear block have the period `m / gcd(s, m)` -/
theorem linLab_period {m : ℕ} (hm : 1 ≤ m) (B s y₀ i : ℕ) :
    linLab m B s y₀ (i + m / Nat.gcd s m) = linLab m B s y₀ i

/-- distinct labels outside at most two exceptional indices bound the length by the period + 2 -/
theorem linLab_card {m : ℕ} (hm : 1 ≤ m) (B s y₀ N : ℕ) (Z : Finset ℕ) (hZ : Z.card ≤ 2)
    (hinj : ∀ i < N, ∀ i' < N, i ∉ Z → i' ∉ Z → i ≠ i' →
      linLab m B s y₀ i ≠ linLab m B s y₀ i') :
    N ≤ m / Nat.gcd s m + 2

/-- `Σ_{l=1}^{M-1} 1/(2‖l/M‖) ≤ M Λ(M)` -/
theorem sum_inv_distInt {M : ℕ} (hM : 1 ≤ M) :
    ∑ l ∈ Icc 1 (M - 1), 1 / (2 * distInt ((l : ℝ) / M)) ≤ M * LL M

/-- the geometric sums of a progression of step `s`, summed over all frequencies of `ℤ/m` -/
theorem sum_geom_full {m : ℕ} (hm : 1 ≤ m) (s N : ℕ) (γ : ℕ → ℝ) :
    ∑ l ∈ range m, ‖∑ i ∈ range N, ee (γ l + (l : ℝ) * s * i / m)‖
      ≤ N * Nat.gcd s m + m * LL m

/-- **the linear estimate**: the unnormalised ℓ¹ norm of the Fourier transform of a linear block
whose length is at most three periods is at most `64 Λ² b` -/
theorem linear_estimate {m : ℕ} (hm : 2 ≤ m) (B s y₀ N : ℕ) (hN : N * Nat.gcd s m ≤ 3 * m) :
    ∑ h ∈ sres (m + 1), ‖esum (m + 1) N (linLab m B s y₀) h‖
      ≤ 64 * (LL m : ℝ) ^ 2 * (m + 1)
```

### C.6 `F12B.Shift` (2 statements, 2 with `sorry`)

```lean
/-- orthogonality of two shifts over a full period -/
theorem shift_orth {m : ℕ} (hm : 0 < m) (t : ℤ) (β γ : ℝ) (k₁ i i' : ℕ)
    (hd : ¬ (m : ℤ) ∣ t * ((i : ℤ) - i')) :
    ∑ k ∈ range m,
        ee ((t : ℝ) * (((k₁ + k + i).choose 2 : ℕ) : ℝ) / m + β * ((k₁ + k + i : ℕ) : ℝ) + γ)
          * (starRingEnd ℂ)
            (ee ((t : ℝ) * (((k₁ + k + i').choose 2 : ℕ) : ℝ) / m + β * ((k₁ + k + i' : ℕ) : ℝ) + γ))
      = 0

/-- **the shift bound**: if `e(t/m)` has order at least `H` and `N ≤ m`, then
`H |Σ_{k<N} e(t C(k₁+k, 2)/m + β (k₁+k) + γ)| ≤ √(N m H) + H²` -/
theorem shift_bound {m : ℕ} (hm : 0 < m) (t : ℤ) (H N : ℕ) (hH : 1 ≤ H) (hN : N ≤ m)
    (hord : ∀ d : ℤ, 0 < |d| → |d| < H → ¬ (m : ℤ) ∣ t * d) (β γ : ℝ) (k₁ : ℕ) :
    (H : ℝ) * ‖∑ i ∈ range N,
        ee ((t : ℝ) * (((k₁ + i).choose 2 : ℕ) : ℝ) / m + β * ((k₁ + i : ℕ) : ℝ) + γ)‖
      ≤ Real.sqrt (N * m * H) + (H : ℝ) ^ 2
```

### C.7 `F12B.Tail` (5 statements, 5 with `sorry`)

```lean
/-- a set of naturals above `J` with gaps at least `D`: `Σ 1/j ≤ 1/J + Λ(M)/D` -/
theorem spaced_sum {S : Finset ℕ} {D J M : ℕ} (hD : 1 ≤ D) (hJ : 1 ≤ J)
    (hS : ∀ j ∈ S, J < j ∧ j ≤ M) (hsp : ∀ j ∈ S, ∀ j' ∈ S, j < j' → j + D ≤ j') :
    ∑ j ∈ S, (1 : ℝ) / j ≤ 1 / J + (LL M : ℝ) / D

/-- two bins of the same small order `d` are far apart -/
theorem bad_spacing_same {m : ℕ} (hm : 2 ≤ m) {X : ℤ} {d : ℕ} {h j j' : ℤ}
    (h1 : (m : ℤ) ∣ d * (h + j * (m + 1)) * X) (h2 : (m : ℤ) ∣ d * (h + j' * (m + 1)) * X) :
    (m : ℤ) ∣ (Int.gcd X m : ℤ) * (d * (j - j'))

/-- two bins of small orders `d`, `d'` -/
theorem bad_spacing {m : ℕ} (hm : 2 ≤ m) {X : ℤ} {d d' : ℕ} {h j j' : ℤ}
    (h1 : (m : ℤ) ∣ d * (h + j * (m + 1)) * X) (h2 : (m : ℤ) ∣ d' * (h + j' * (m + 1)) * X) :
    (m : ℤ) ∣ (Int.gcd X m : ℤ) * (d * d' * (j - j'))

/-- a bin of small order has a lifted frequency with a small denominator -/
theorem bad_den {m : ℕ} (hm : 2 ≤ m) {X ν : ℤ} {d : ℕ} (h1 : (m : ℤ) ∣ d * ν * X) :
    (m : ℤ) ∣ (Int.gcd X m : ℤ) * d * ν

/-- a multiple of `X` that vanishes modulo `m` has a large multiplier -/
theorem dvd_mul_gcd {m : ℕ} (hm : 2 ≤ m) {X q : ℤ} (h1 : (m : ℤ) ∣ q * X) :
    (m : ℤ) ∣ (Int.gcd X m : ℤ) * q
```

### C.8 `F12B.Drift` (3 statements, 3 with `sorry`)

```lean
/-- a sum over `0 ≤ k < N` split into the residue classes modulo `q` -/
theorem sum_range_classes (q N : ℕ) (hq : 1 ≤ q) (F : ℕ → ℂ) :
    ∑ k ∈ range N, F k = ∑ ρ ∈ range q, ∑ i ∈ range ((N + q - 1 - ρ) / q), F (ρ + q * i)

/-- along a class modulo `2r` the cube phase numerator moves by `-2 r i X m` up to `m² r ℤ` -/
theorem qY_class (m : ℕ) (X U α β : ℤ) (r k₀ i : ℕ) :
    ∃ w : ℤ, qY m X U α β (k₀ + 2 * r * i)
      = qY m X U α β k₀ - (m : ℤ) * (2 * r * i * X) + (m : ℤ) ^ 2 * (r * w)

/-- **the drift bound**: if `r ν = p m` and `e₀ ≡ 2 p X (mod m)`, `0 < 2|e₀| ≤ m`, then
`|Σ_k e(ν Y(k)/m³)| ≤ r m / |e₀|` -/
theorem drift_bound {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (ν r p e₀ : ℤ) (hr : 1 ≤ r)
    (hrep : r * ν = p * m) (he : (m : ℤ) ∣ 2 * p * X - e₀) (he0 : e₀ ≠ 0) (he1 : 2 * |e₀| ≤ m) :
    ‖∑ i ∈ range N, ee ((ν : ℝ) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3)‖ * |(e₀ : ℝ)|
      ≤ r * m
```

### C.9 `F12B.Freq` (5 statements, 4 with `sorry`)

```lean
theorem bdig_lt {b p : ℕ} (hb : 2 ≤ b) (hp : 1 ≤ p) (Y : ℤ) : bdig b p Y < b

/-- the exponential sum of a quadratic block as a sum over the bins -/
theorem qsum_expand {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (h : ℤ) :
    qsum (m + 1) X U α β k₁ N h
      = ∑ j ∈ sres (m ^ 3), binc (m ^ 3) 0 ((j : ℝ) + (h : ℝ) / ((m : ℝ) + 1))
          * ∑ i ∈ range N,
              ee (((h : ℝ) + j * ((m : ℝ) + 1)) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3)

/-- a bin whose second difference has order at least `A²` is small -/
theorem bin_weyl {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m) (A : ℕ) (hA : 1 ≤ A)
    (ν : ℤ) (hord : ∀ d : ℤ, 0 < |d| → |d| < A ^ 2 → ¬ (m : ℤ) ∣ d * ν * X) :
    ‖∑ i ∈ range N, ee ((ν : ℝ) * (qY m X U α β (k₁ + i) : ℝ) / (m : ℝ) ^ 3)‖
      ≤ (m : ℝ) / A + (A : ℝ) ^ 2

/-- **Frequency lemma** (PROOF §3, (2) and (3), with the constants of the blueprint) -/
theorem freq_lemma {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m) (G A : ℕ)
    (hG : Int.gcd X m ≤ G) (hA : 1 ≤ A) (hbig : 4 * G ^ 2 * A ^ 7 ≤ m)
    (h : ℤ) (h0 : h ≠ 0) (hh : 2 * |h| ≤ m + 1)
    (hE : 48 * (LL m : ℝ) * (m + 1) ≤ A * ‖qsum (m + 1) X U α β k₁ N h‖) :
    ∃ j r p e₀ : ℤ, |j| ≤ A ^ 3 ∧ 1 ≤ r ∧ r ≤ G * A ^ 2 ∧ p ≠ 0 ∧ |p| ≤ 2 * G * A ^ 5 ∧
      r * (h + j * (m + 1)) = p * m ∧ e₀ ≠ 0 ∧ |e₀| ≤ G * A ^ 3 ∧ (m : ℤ) ∣ 2 * p * X - e₀ ∧
      ∀ q τ : ℤ, ∀ K : ℕ, 1 ≤ q → q ≤ K → τ ≠ 0 → |τ| ≤ K → (m : ℤ) ∣ q * X - τ →
        5 * K * G * A ^ 5 < m →
        2 * (p : ℝ) ^ 2 * ‖qsum (m + 1) X U α β k₁ N h‖ ≤ (r : ℝ) ^ 2 * K * (m + 1)

/-- **Forcing a relation** (PROOF §3, last paragraph): a family of labels of small ℓ¹ norm that
avoids the labels of a quadratic block gives `q X ≡ τ (mod m)` with small `q`, `τ ≠ 0` -/
theorem force_relation {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (k₁ N : ℕ) (hN : N ≤ m)
    (NB : ℕ) (labB : ℕ → ℕ) (hB : ∀ i < NB, labB i < m + 1)
    (hdisj : ∀ i < NB, ∀ i' < N, labB i ≠ qLab (m + 1) X U α β (k₁ + i'))
    (W : ℝ) (hW : ∑ h ∈ sres (m + 1), ‖esum (m + 1) NB labB h‖ ≤ W)
    (G A : ℕ) (hG : Int.gcd X m ≤ G) (hA : 1 ≤ A) (hbig : 4 * G ^ 2 * A ^ 7 ≤ m)
    (hpos : 0 < NB * N)
    (hforce : 48 * (LL m : ℝ) * (m + 1) * W ≤ A * ((NB : ℝ) * N)) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 4 * G * A ^ 5 ∧ τ ≠ 0 ∧ |τ| ≤ G * A ^ 3 ∧ (m : ℤ) ∣ q * X - τ
  -- proved in the scratch package
```

### C.10 `F12B.Binary` (8 statements, 8 with `sorry`)

```lean
/-- the hypotheses of the binary obstruction (PROOF §4, conditions 1–3), at height `H` -/
structure BinData (m H : ℕ) (Sf R : Finset ℕ) {ι : Type} (Q : Finset ι)
    (X U α β : ι → ℤ) (k₁ N : ι → ℕ) : Prop where
  hm : 2 ≤ m
  hH : 1536 * LL m ≤ H
  hHm : H ^ 401 ≤ m
  hSf : Sf ⊆ range (m + 1)
  hR : R ⊆ range (m + 1)
  hmean : m + 1 ≤ 20 * Sf.card ∧ 20 * Sf.card ≤ 19 * (m + 1)
  hW : ∑ h ∈ sres (m + 1), ‖fsum (m + 1) Sf h‖ ≤ (H : ℝ) * (m + 1)
  hRc : 2 * R.card * H ^ 35 ≤ m + 1
  hQ : Q.card ≤ 16
  hN : ∀ i ∈ Q, N i ≤ m
  hG : ∀ i ∈ Q, Int.gcd (X i) m ≤ H
  hrel : ∀ i ∈ Q, ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ H ^ 7 ∧ τ ≠ 0 ∧ |τ| ≤ H ^ 7 ∧ (m : ℤ) ∣ q * X i - τ
  hdec : ∀ h : ℤ, fsum (m + 1) Sf h
      = ∑ i ∈ Q, qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h + fsum (m + 1) R h

/-- Parseval gives a large non-constant mode (PROOF §4, "There is h₀ ≠ 0 …") -/
theorem big_mode {b : ℕ} (hb : 0 < b) (H : ℕ) (hH : 1 ≤ H) (Sf : Finset ℕ) (hSf : Sf ⊆ range b)
    (hmean : b ≤ 20 * Sf.card ∧ 20 * Sf.card ≤ 19 * b)
    (hW : ∑ h ∈ sres b, ‖fsum b Sf h‖ ≤ (H : ℝ) * b) :
    ∃ h₀ ∈ sres b, h₀ ≠ 0 ∧ (b : ℝ) ≤ 32 * H * ‖fsum b Sf h₀‖

/-- a significant mode is carried by one block (CHECK-B G5, CHECK-C G9) -/
theorem block_of_mode {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N) (h : ℤ)
    (hbig : ((m : ℝ) + 1) ≤ (H : ℝ) ^ 35 * ‖fsum (m + 1) Sf h‖) :
    ∃ i ∈ Q, ‖fsum (m + 1) Sf h‖ ≤ 32 * ‖qsum (m + 1) (X i) (U i) (α i) (β i) (k₁ i) (N i) h‖

/-- the lift of a significant mode, at the fine cutoff `H^(-35)` (PROOF (4)) -/
theorem lift_fine {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N) (h : ℤ)
    (hh : h ∈ sres (m + 1)) (h0 : h ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ (H : ℝ) ^ 35 * ‖fsum (m + 1) Sf h‖) :
    ∃ p r : ℤ, 1 ≤ r ∧ r ≤ H ^ 73 ∧ p ≠ 0 ∧ |p| ≤ 2 * H ^ 181 ∧ Lumen.Lift.Rep m h p r ∧
      (p : ℝ) ^ 2 * ‖fsum (m + 1) Sf h‖ ≤ 16 * (H : ℝ) ^ 7 * (r : ℝ) ^ 2 * (m + 1)

/-- the lift of a large mode, at the coarse cutoff `1/(32H)` (PROOF (5)) -/
theorem lift_coarse {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N) (h : ℤ)
    (hh : h ∈ sres (m + 1)) (h0 : h ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ 32 * H * ‖fsum (m + 1) Sf h‖) :
    ∃ p r : ℤ, 1 ≤ r ∧ r ≤ H ^ 7 ∧ p ≠ 0 ∧ |p| ≤ 2 * H ^ 16 ∧ Lumen.Lift.Rep m h p r

/-- the lifts as one function: a rational `z h` for every significant mode, zero at `0`, additive
on every relation of length at most three that ends at a significant mode, of small height at `h₀`
(PROOF §4, (4), (5) and "For a relation i + j + k = h …") -/
theorem lifts_exist {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N)
    (S : Finset ℤ) (hS : ∀ h, h ∈ S ↔ h ∈ sres (m + 1) ∧
      ((m : ℝ) + 1) ≤ (H : ℝ) ^ 35 * ‖fsum (m + 1) Sf h‖)
    (h₀ : ℤ) (hh₀ : h₀ ∈ sres (m + 1)) (h₀0 : h₀ ≠ 0)
    (hbig : ((m : ℝ) + 1) ≤ 32 * H * ‖fsum (m + 1) Sf h₀‖) :
    ∃ z : ℤ → ℚ, z 0 = 0 ∧
      (∀ h ∈ S, ((z h : ℚ) : ℝ) ^ 2 * ‖fsum (m + 1) Sf h‖ ≤ 16 * (H : ℝ) ^ 7 * (m + 1)) ∧
      (∀ i ∈ S, ∀ j ∈ S, ((m + 1 : ℕ) : ℤ) ∣ i + j - h₀ → z h₀ = z i + z j) ∧
      (∀ i ∈ S, ∀ j ∈ S, ∀ k ∈ S, ((m + 1 : ℕ) : ℤ) ∣ i + j + k - h₀ → z h₀ = z i + z j + z k) ∧
      1 ≤ (H : ℝ) ^ 7 * |((z h₀ : ℚ) : ℝ)|

/-- the chain rule at one coefficient, for a trigonometric polynomial on `ℤ/b`
(PROOF (6); from `Lumen.Chain.chain`) -/
theorem chain_fourier {b : ℕ} (hb : 0 < b) (S : Finset ℤ) (a z : ℤ → ℂ) (h₀ : ℤ)
    (hadd2 : ∀ i ∈ S, ∀ j ∈ S, (b : ℤ) ∣ i + j - h₀ → z h₀ = z i + z j)
    (hadd3 : ∀ i ∈ S, ∀ j ∈ S, ∀ k ∈ S, (b : ℤ) ∣ i + j + k - h₀ → z h₀ = z i + z j + z k) :
    z h₀ * (3 * coef b h₀ ((∑ h ∈ S, a h • chi b h) ^ 2)
        - 2 * coef b h₀ ((∑ h ∈ S, a h • chi b h) ^ 3))
      = 6 * coef b h₀ ((∑ h ∈ S, (z h * a h) • chi b h)
          * ((∑ h ∈ S, a h • chi b h) - (∑ h ∈ S, a h • chi b h) ^ 2))

/-- the smoothed function is almost idempotent (PROOF §4, "Since f² = f …") -/
theorem smooth_idem {b : ℕ} (hb : 0 < b) (H : ℕ) (hH : 4 ≤ H) (Sf : Finset ℕ) (hSf : Sf ⊆ range b)
    (hW : ∑ h ∈ sres b, ‖fsum b Sf h‖ ≤ (H : ℝ) * b)
    (S : Finset ℤ) (hS : ∀ h, h ∈ S ↔ h ∈ sres b ∧ (b : ℝ) ≤ (H : ℝ) ^ 35 * ‖fsum b Sf h‖)
    (P : Fin b → ℂ)
    (hP : P = ∑ h ∈ S, ((1 / (b : ℂ)) * (starRingEnd ℂ) (fsum b Sf h)) • chi b h) :
    (∀ d, ‖P d‖ ≤ H) ∧
      (H : ℝ) ^ 31 * ((1 / (b : ℝ)) * ∑ d : Fin b, ‖(P - P ^ 2) d‖ ^ 2) ≤ 1

/-- **The binary obstruction** (PROOF §4, Lemma) -/
theorem binary_obstruction {m H : ℕ} {Sf R : Finset ℕ} {ι : Type} {Q : Finset ι}
    {X U α β : ι → ℤ} {k₁ N : ι → ℕ} (D : BinData m H Sf R Q X U α β k₁ N) : False
```

### C.11 `F12B.Junctions` (8 statements, 8 with `sorry`)

```lean
theorem split_hi_lo (b : ℕ) (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) :
    ∑ t, z t * (b : ℤ) ^ e t = Zhi b e z k * (b : ℤ) ^ (k + 1) + Zlo b e z k

/-- the part below `k` is small when the junctions at or below `k` are at least `q` below -/
theorem Zlo_bound {b : ℕ} (hb : 1 ≤ b) (e : Fin n → ℕ) (z : Fin n → ℤ) (k q : ℕ)
    (hfree : ∀ t, e t ≤ k → e t + q ≤ k) :
    |Zlo b e z k| ≤ (∑ t, |z t|) * (b : ℤ) ^ (k - q)

/-- the part above `k` modulo `m²` (`b = m + 1`) -/
theorem Zhi_mod_sq (m : ℕ) (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) :
    (m : ℤ) ^ 2 ∣ Zhi (m + 1) e z k - sY m (JX e z k) (JU e z k) k

/-- the part above `k` modulo `m³` (`b = m + 1`): formula (1) of the written proof -/
theorem Zhi_mod_cube (m : ℕ) (e : Fin n → ℕ) (z : Fin n → ℤ) (k : ℕ) :
    (m : ℤ) ^ 3 ∣ Zhi (m + 1) e z k
      - qY m (JX e z k) (JU e z k) (JA e z k) (-(JU e z k - 2 * JX e z k)) k

/-- between junctions the three sums do not change -/
theorem J_const (e : Fin n → ℕ) (z : Fin n → ℤ) {k₁ k : ℕ} (hk : k₁ ≤ k)
    (hfree : ∀ t, e t ≤ k₁ ∨ k < e t) :
    JX e z k = JX e z k₁ ∧ JU e z k = JU e z k₁ ∧ JA e z k = JA e z k₁

/-- **the digit at a position `p + 1` above the last junction**: `⌊b {Z/m^p}⌋` when the phase is
not zero, and `0` or `b - 1` when it is -/
theorem dig_of_junctions {b N p k : ℕ} (hb : 3 ≤ b) (hp : p = 2 ∨ p = 3)
    (e : Fin n → ℕ) (z : Fin n → ℤ)
    (hexp : ((b : ℤ) - 1) ^ p * (N : ℤ) = ∑ t, z t * (b : ℤ) ^ e t)
    (hz : ∑ t, |z t| ≤ (2 * ((b : ℤ) - 1)) ^ p)
    (hfree : ∀ t, e t ≤ k → e t + p + 1 ≤ k) :
    (¬ ((b : ℤ) - 1) ^ p ∣ Zhi b e z k → Niceness.dig b N k = bdig b p (Zhi b e z k)) ∧
    (((b : ℤ) - 1) ^ p ∣ Zhi b e z k → Niceness.dig b N k = 0 ∨ Niceness.dig b N k = b - 1)

/-- `bdig` depends on the phase numerator modulo `m^p` only -/
theorem bdig_congr {b p : ℕ} {Y Y' : ℤ} (h : (((b - 1 : ℕ) : ℤ)) ^ p ∣ Y - Y') :
    bdig b p Y = bdig b p Y'

/-- a vanishing phase numerator gives the digit `0` -/
theorem bdig_zero {b p : ℕ} {Y : ℤ} (h : (((b - 1 : ℕ) : ℤ)) ^ p ∣ Y) : bdig b p Y = 0
```

### C.12 `F12B.TwoRun` (20 statements, 19 with `sorry`)

```lean
/-- the lengths of `n²` and `n³` -/
theorem tworun_len {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c) :
    2 * (u + v) - 1 ≤ Niceness.len b (n ^ 2) ∧ Niceness.len b (n ^ 2) ≤ 2 * (u + v) ∧
    3 * (u + v) - 2 ≤ Niceness.len b (n ^ 3) ∧ Niceness.len b (n ^ 3) ≤ 3 * (u + v)
  -- proved in the scratch package

theorem tworun_exp2 {b n u v a c : ℕ} (hT : TwoRun b n u v a c) :
    ((b : ℤ) - 1) ^ 2 * ((n ^ 2 : ℕ) : ℤ) = ∑ t, jz2 a c t * (b : ℤ) ^ je2 u v t

theorem tworun_exp3 {b n u v a c : ℕ} (hT : TwoRun b n u v a c) :
    ((b : ℤ) - 1) ^ 3 * ((n ^ 3 : ℕ) : ℤ) = ∑ t, jz3 a c t * (b : ℤ) ^ je3 u v t

theorem jz2_abs {b a c : ℕ} (ha : a < b) (hc : c < b) :
    ∑ t, |jz2 (a : ℤ) (c : ℤ) t| ≤ (2 * ((b : ℤ) - 1)) ^ 2

theorem jz3_abs {b a c : ℕ} (ha : a < b) (hc : c < b) :
    ∑ t, |jz3 (a : ℤ) (c : ℤ) t| ≤ (2 * ((b : ℤ) - 1)) ^ 3

/-- **the square digit at a position 3 above the last junction** is the label `sLab`, or the
phase vanishes (then `m ∣ X`, the label is `0` and the digit is `0` or `b - 1`) -/
theorem sq_dig {b n u v a c k : ℕ} (hb : 3 ≤ b) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hfree : ∀ t, je2 u v t ≤ k → je2 u v t + 3 ≤ k) :
    Niceness.dig b (n ^ 2) k = sLab b (X2 u v a c k) (U2 u v a c k) k ∨
      (Niceness.dig b (n ^ 2) k = b - 1 ∧ sLab b (X2 u v a c k) (U2 u v a c k) k = 0 ∧
        ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c k)

/-- **the cube digit at a position 4 above the last junction** is the label `qLab`, or the phase
vanishes -/
theorem cube_dig {b n u v a c k : ℕ} (hb : 3 ≤ b) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hfree : ∀ t, je3 u v t ≤ k → je3 u v t + 4 ≤ k) :
    Niceness.dig b (n ^ 3) k
        = qLab b (X3 u v a c k) (U3 u v a c k) (A3 u v a c k) (B3 u v a c k) k ∨
      (Niceness.dig b (n ^ 3) k = b - 1 ∧
        qLab b (X3 u v a c k) (U3 u v a c k) (A3 u v a c k) (B3 u v a c k) k = 0 ∧
        ((b - 1 : ℕ) : ℤ) ∣ X3 u v a c k)

/-- a vanishing phase forces `m ∣ X` (so blocks with `m ∤ X` have no zero phase) -/
theorem sLab_zero_phase {b : ℕ} (X U : ℤ) (k : ℕ)
    (h : (((b - 1 : ℕ) : ℤ)) ^ 2 ∣ sY (b - 1) X U k) : ((b - 1 : ℕ) : ℤ) ∣ X

theorem qLab_zero_phase {b : ℕ} (X U α β : ℤ) (k : ℕ)
    (h : (((b - 1 : ℕ) : ℤ)) ^ 3 ∣ qY (b - 1) X U α β k) : ((b - 1 : ℕ) : ℤ) ∣ X

theorem X2_top {u v a c k : ℕ} (h1 : (u + v) + v ≤ k) (h2 : k < 2 * (u + v)) :
    X2 u v a c k = (a : ℤ) ^ 2

theorem X2_bot {u v a c k : ℕ} (h : k < v) : X2 u v a c k = -(c : ℤ) ^ 2

theorem X3_top {u v a c k : ℕ} (h1 : 2 * (u + v) + v ≤ k) (h2 : k < 3 * (u + v)) :
    X3 u v a c k = (a : ℤ) ^ 3

theorem X3_bot {u v a c k : ℕ} (h : k < v) : X3 u v a c k = (c : ℤ) ^ 3

/-- `X₁ = c²(3a - 2c)` on `[v, v + min u v)` -/
theorem X3_mid_lo {u v a c k : ℕ} (h1 : v ≤ k) (h2 : k < v + min u v) :
    X3 u v a c k = (c : ℤ) ^ 2 * (3 * a - 2 * c)

/-- `X₇ = a²(3c - 2a)` on `[2L + v - min u v, 2L + v)` -/
theorem X3_mid_hi {u v a c k : ℕ} (h1 : 2 * (u + v) + v ≤ k + min u v)
    (h2 : k < 2 * (u + v) + v) : X3 u v a c k = (a : ℤ) ^ 2 * (3 * c - 2 * a)

/-- short low run (`3v < L`): the gap `[3v, L)` -/
theorem X3_gap_hi1 {u v a c k : ℕ} (h1 : 3 * v ≤ k) (h2 : k < u + v) :
    X3 u v a c k = (a : ℤ) ^ 3

/-- short low run: the gap `[L + 2v, 2L)` -/
theorem X3_gap_hi2 {u v a c k : ℕ} (h1 : (u + v) + 2 * v ≤ k) (h2 : k < 2 * (u + v)) :
    X3 u v a c k = -(2 * (a : ℤ) ^ 3)

/-- short high run (`2u < v`): the gap `[v + u, 2v)` -/
theorem X3_gap_lo1 {u v a c k : ℕ} (h1 : v + u ≤ k) (h2 : k < 2 * v) :
    X3 u v a c k = -(2 * (c : ℤ) ^ 3)

/-- short high run: the gap `[2L, 3v)` -/
theorem X3_gap_lo2 {u v a c k : ℕ} (h1 : 2 * (u + v) ≤ k) (h2 : k < 3 * v) :
    X3 u v a c k = (c : ℤ) ^ 3

/-- every cube coefficient is a cubic form in `a`, `c` with absolute coefficient sum at most 64 -/
theorem X3_form (u v a c k : ℕ) :
    ∃ x₀ x₁ x₂ x₃ : ℤ, X3 u v a c k
        = x₀ * (a : ℤ) ^ 3 + x₁ * ((a : ℤ) ^ 2 * c) + x₂ * ((a : ℤ) * (c : ℤ) ^ 2) + x₃ * (c : ℤ) ^ 3 ∧
      |x₀| + |x₁| + |x₂| + |x₃| ≤ 64
```

### C.13 `F12B.Blocks` (15 statements, 15 with `sorry`)

```lean
/-- **square labels form a linear block**: step `-X mod m`, one cut -/
theorem sLab_linear {m : ℕ} (hm : 2 ≤ m) (X U : ℤ) (k₁ : ℕ) :
    ∃ B y₀ : ℕ, ∀ i, sLab (m + 1) X U (k₁ + i) = linLab m B ((-X) % (m : ℤ)).toNat y₀ i

/-- **cube labels along a class modulo `q` with `m ∣ q X` form a linear block** -/
theorem qLab_linear {m : ℕ} (hm : 2 ≤ m) (X U α β : ℤ) (q k₀ : ℕ) (hq : 1 ≤ q)
    (hdiv : (m : ℤ) ∣ q * X) :
    ∃ B s y₀ : ℕ, ∀ i, qLab (m + 1) X U α β (k₀ + q * i) = linLab m B s y₀ i

/-- the step of a square block has the same gcd with `m` as `X` -/
theorem gcd_step {m : ℕ} (hm : 1 ≤ m) (X : ℤ) :
    Nat.gcd ((-X) % (m : ℤ)).toNat m = Int.gcd X m

/-- on the block of `ε` the sums over the junctions are those at `ε` -/
theorem blk_const (e : Fin n → ℕ) (z : Fin n → ℤ) (q len ε : ℕ) {k : ℕ} (hk : k ∈ blk e q len ε) :
    JX e z k = JX e z ε ∧ JU e z k = JU e z ε ∧ JA e z k = JA e z ε

/-- every position of a block is `q` above the last junction -/
theorem blk_free (e : Fin n → ℕ) (q len ε : ℕ) {k : ℕ} (hk : k ∈ blk e q len ε) :
    ∀ t, e t ≤ k → e t + q ≤ k

/-- a block is an interval of positions -/
theorem blk_interval (e : Fin n → ℕ) (q len ε : ℕ) :
    ∃ k₁ N : ℕ, blk e q len ε = Finset.Ico k₁ (k₁ + N)

/-- blocks of different junction values are disjoint -/
theorem blk_disjoint (e : Fin n → ℕ) (q len : ℕ) {ε ε' : ℕ} (hε : ε ∈ jvals e)
    (hε' : ε' ∈ jvals e) (hne : ε ≠ ε') : Disjoint (blk e q len ε) (blk e q len ε')

/-- at most `q` positions per junction are in no block -/
theorem blk_cover (e : Fin n → ℕ) (q len : ℕ) (h0 : ∃ t, e t = 0) :
    ((range len).filter (fun k => ∀ ε ∈ jvals e, k ∉ blk e q len ε)).card ≤ q * n

/-- niceness as a sum over the positions -/
theorem nice_sum {b n : ℕ} (hb : 2 ≤ b) (h : NiceDig b n) (F : ℕ → ℂ) :
    ∑ k ∈ range (Niceness.len b (n ^ 2)), F (Niceness.dig b (n ^ 2) k)
        + ∑ k ∈ range (Niceness.len b (n ^ 3)), F (Niceness.dig b (n ^ 3) k)
      = ∑ d ∈ range b, F d

/-- at most two positions of a nice number carry a digit `0` or `b - 1` -/
theorem nice_extreme {b n : ℕ} (hb : 2 ≤ b) (h : NiceDig b n) :
    ((range (Niceness.len b (n ^ 2))).filter
        (fun k => Niceness.dig b (n ^ 2) k = 0 ∨ Niceness.dig b (n ^ 2) k = b - 1)).card
      + ((range (Niceness.len b (n ^ 3))).filter
        (fun k => Niceness.dig b (n ^ 3) k = 0 ∨ Niceness.dig b (n ^ 3) k = b - 1)).card ≤ 2

/-- the end blocks of the high run -/
theorem end_hi {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c) :
    u ≤ (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ((u + v) + v)).card + 4 ∧
    u ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v)).card + 6

/-- the end blocks of the low run -/
theorem end_lo {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c) :
    v ≤ (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) 0).card + 3 ∧
    v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) 0).card + 4

/-- the middle blocks `[v, v + w)` and `[2L + v - w, 2L + v)`, `w = min u v` -/
theorem mid_blocks {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (hT : TwoRun b n u v a c) :
    min u v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) v).card + 4 ∧
    min u v ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v - min u v)).card + 4

/-- short low run: the three gaps cover all but `6v + 14` positions of the cube -/
theorem short_blocks_hi {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c)
    (hw : 2 * v < u) :
    3 * (u + v) ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (3 * v)).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ((u + v) + 2 * v)).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v) + v)).card + 6 * v + 14

/-- short high run: the three gaps cover all but `6u + 14` positions of the cube -/
theorem short_blocks_lo {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u) (hT : TwoRun b n u v a c)
    (hw : 2 * u < v) :
    3 * (u + v) ≤ (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) 0).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (v + u)).card
      + (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) (2 * (u + v))).card + 6 * u + 14
```

### C.14 `F12B.Decomp` (4 statements, 4 with `sorry`)

```lean
/-- **the period of a square block**: its length is at most `m / gcd(X, m) + 2` -/
theorem anchor_gcd {b n u v a c : ℕ} (hb : 8 ≤ b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n) (ε : ℕ) (hε : ε ∈ jvals (je2 u v)) :
    ((blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε).card - 2)
        * Int.gcd (X2 u v a c ε) ((b - 1 : ℕ) : ℤ) ≤ b - 1

/-- **a square block forces a relation on a cube block** (PROOF §3 "Forcing", §5 "the anchor") -/
theorem block_relation {b n u v a c : ℕ} (hb : 8 ≤ b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (ε₂ ε₃ : ℕ) (hε₂ : ε₂ ∈ jvals (je2 u v)) (hε₃ : ε₃ ∈ jvals (je3 u v))
    (hX2 : ¬ ((b - 1 : ℕ) : ℤ) ∣ X2 u v a c ε₂)
    (G A : ℕ) (hG : Int.gcd (X3 u v a c ε₃) ((b - 1 : ℕ) : ℤ) ≤ G) (hA : 1 ≤ A)
    (hbig : 4 * G ^ 2 * A ^ 7 ≤ b - 1)
    (hpos : 0 < (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
      * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card)
    (hforce : 48 * LL (b - 1) * b * (64 * LL (b - 1) ^ 2 * b)
      ≤ A * ((blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card
        * (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε₃).card)) :
    ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ 4 * G * A ^ 5 ∧ τ ≠ 0 ∧ |τ| ≤ G * A ^ 3 ∧
      ((b - 1 : ℕ) : ℤ) ∣ q * X3 u v a c ε₃ - τ

/-- **the decomposition of the alphabet of a nice two-run number.**  `QS`: junction values whose
cube blocks are kept as quadratic blocks (`m ∤ X`); `LS`: junction values whose cube blocks are
split into `q` linear classes (`m ∣ q X`); all square blocks are linear.  `Sf` is the set of labels
outside the linear blocks, `R` the labels of `Sf` outside the quadratic blocks. -/
theorem nice_decomp {b n u v a c : ℕ} (hb : 8 ≤ b) (hu : 1 ≤ u) (ha : a < b) (hc : c < b)
    (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (QS LS : Finset ℕ) (hQS : QS ⊆ jvals (je3 u v)) (hLS : LS ⊆ jvals (je3 u v))
    (hdisj : Disjoint QS LS)
    (hQ : ∀ ε ∈ QS, ¬ ((b - 1 : ℕ) : ℤ) ∣ X3 u v a c ε)
    (q : ℕ) (hq : 1 ≤ q) (hL : ∀ ε ∈ LS, ((b - 1 : ℕ) : ℤ) ∣ q * X3 u v a c ε) :
    ∃ Sf R : Finset ℕ, Sf ⊆ range b ∧ R ⊆ range b ∧
      (∀ h : ℤ, fsum b Sf h
        = ∑ ε ∈ QS, ∑ k ∈ blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε,
            ee ((h : ℝ) * (qLab b (X3 u v a c ε) (U3 u v a c ε) (A3 u v a c ε) (B3 u v a c ε) k : ℝ) / b)
          + fsum b R h) ∧
      R.card ≤ ∑ ε ∈ jvals (je3 u v) \ (QS ∪ LS),
          (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card + 60 ∧
      ∑ h ∈ sres b, ‖fsum b Sf h‖ ≤ (3 + 64 * (LL (b - 1) : ℝ) ^ 2 * (6 + 10 * q)) * b ∧
      ∑ ε ∈ QS, (blk (je3 u v) 4 (Niceness.len b (n ^ 3)) ε).card ≤ Sf.card ∧
      ∀ ε₂ ∈ jvals (je2 u v),
        Sf.card + (blk (je2 u v) 3 (Niceness.len b (n ^ 2)) ε₂).card ≤ b + 2

/-- a sum over a block of positions as a block sum from its first position -/
theorem blk_sum_eq_qsum {b : ℕ} {n : ℕ} (e : Fin n → ℕ) (len ε : ℕ) (X U α β : ℤ) :
    ∃ k₁ N : ℕ, N = (blk e 4 len ε).card ∧ ∀ h : ℤ,
      ∑ k ∈ blk e 4 len ε, ee ((h : ℝ) * (qLab b X U α β k : ℝ) / b) = qsum b X U α β k₁ N h
```

### C.15 `F12B.Short` (4 statements, 4 with `sorry`)

```lean
/-- the longer end: its square block is long, so `gcd(x², m) ≤ 11`, and `gcd(x³, m) ≤ 121` -/
theorem long_end_gcd {b n u v a c : ℕ} (hb : 10 ^ 6 ≤ b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n) :
    (v ≤ u → Int.gcd ((a : ℤ) ^ 2) ((b - 1 : ℕ) : ℤ) ≤ 11 ∧
        Int.gcd ((a : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 121) ∧
    (u ≤ v → Int.gcd ((c : ℤ) ^ 2) ((b - 1 : ℕ) : ℤ) ≤ 11 ∧
        Int.gcd ((c : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 121)

/-- `gcd(x³, m)` divides `gcd(x², m)²` -/
theorem gcd_cube_le (x : ℤ) (m : ℕ) : Int.gcd (x ^ 3) m ≤ Int.gcd (x ^ 2) m ^ 2

/-- the relation on the cube of the long digit (PROOF §5.1, first paragraph) -/
theorem short_relation {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n) :
    (v ≤ u → ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ Tsc (b - 1) ^ 6 ∧ τ ≠ 0 ∧ 2 * |τ| ≤ Tsc (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (a : ℤ) ^ 3 - τ) ∧
    (u ≤ v → ∃ q τ : ℤ, 1 ≤ q ∧ q ≤ Tsc (b - 1) ^ 6 ∧ τ ≠ 0 ∧ 2 * |τ| ≤ Tsc (b - 1) ^ 6 ∧
        ((b - 1 : ℕ) : ℤ) ∣ q * (c : ℤ) ^ 3 - τ)

/-- **the short case** -/
theorem short_case {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : min u v * Tsc (b - 1) ^ 37 ≤ b - 1) : False
```

### C.16 `F12B.Long` (7 statements, 7 with `sorry`)

```lean
/-- the mixed coefficient: `gcd(c²(3a - 2c), m)` divides `V²(27U - 8V)` (PROOF §5.2, "the
difference of cubes") -/
theorem mixed_gcd {m : ℕ} {a c q U V : ℤ} (ha : (m : ℤ) ∣ q * a ^ 3 - U)
    (hc : (m : ℤ) ∣ q * c ^ 3 - V) :
    (Int.gcd (c ^ 2 * (3 * a - 2 * c)) m : ℤ) ∣ V ^ 2 * (27 * U - 8 * V)

/-- the two mixed remainders do not both vanish (CHECK-B S3) -/
theorem mixed_ne {U V : ℤ} (hU : U ≠ 0) :
    V ^ 2 * (27 * U - 8 * V) ≠ 0 ∨ U ^ 2 * (27 * V - 8 * U) ≠ 0

/-- from the four monomials to every cube coefficient (PROOF §5.2, "Since the sum of absolute
coefficients … is at most 64") -/
theorem form_relation {m : ℕ} {u v a c : ℕ} {D r₀ r₁ r₂ r₃ : ℤ} {Rb : ℕ}
    (h₀ : (m : ℤ) ∣ D * (a : ℤ) ^ 3 - r₀) (h₁ : (m : ℤ) ∣ D * ((a : ℤ) ^ 2 * c) - r₁)
    (h₂ : (m : ℤ) ∣ D * ((a : ℤ) * (c : ℤ) ^ 2) - r₂) (h₃ : (m : ℤ) ∣ D * (c : ℤ) ^ 3 - r₃)
    (b₀ : |r₀| ≤ Rb) (b₁ : |r₁| ≤ Rb) (b₂ : |r₂| ≤ Rb) (b₃ : |r₃| ≤ Rb) (k : ℕ) :
    ∃ E : ℤ, |E| ≤ 64 * Rb ∧ (m : ℤ) ∣ D * X3 u v a c k - E

/-- both runs long: `gcd(a³, m), gcd(c³, m) ≤ 4 T^74` and neither `a²` nor `c²` vanishes mod `m` -/
theorem long_gcd {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * Tsc (b - 1) ^ 37) :
    Int.gcd ((a : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 4 * Tsc (b - 1) ^ 74 ∧
    Int.gcd ((c : ℤ) ^ 3) ((b - 1 : ℕ) : ℤ) ≤ 4 * Tsc (b - 1) ^ 74 ∧
    ¬ ((b - 1 : ℕ) : ℤ) ∣ (a : ℤ) ^ 2 ∧ ¬ ((b - 1 : ℕ) : ℤ) ∣ (c : ℤ) ^ 2

/-- both runs long: the two end relations with a common multiplier (PROOF §5.2, first display) -/
theorem long_ends {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * Tsc (b - 1) ^ 37) :
    ∃ q U V : ℤ, 1 ≤ q ∧ q ≤ Tsc (b - 1) ^ 530 ∧ U ≠ 0 ∧ |U| ≤ Tsc (b - 1) ^ 454 ∧
      V ≠ 0 ∧ |V| ≤ Tsc (b - 1) ^ 454 ∧
      ((b - 1 : ℕ) : ℤ) ∣ q * (a : ℤ) ^ 3 - U ∧ ((b - 1 : ℕ) : ℤ) ∣ q * (c : ℤ) ^ 3 - V

/-- both runs long: one multiplier for the four monomials (PROOF §5.2, `Lift.allFour` and the
ledger) -/
theorem long_common {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * Tsc (b - 1) ^ 37) :
    ∃ D r₀ r₁ r₂ r₃ : ℤ, 1 ≤ D ∧ D ≤ Tsc (b - 1) ^ 4624 ∧
      |r₀| ≤ Tsc (b - 1) ^ 4550 ∧ |r₁| ≤ Tsc (b - 1) ^ 4550 ∧
      |r₂| ≤ Tsc (b - 1) ^ 4550 ∧ |r₃| ≤ Tsc (b - 1) ^ 4550 ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * (a : ℤ) ^ 3 - r₀ ∧ ((b - 1 : ℕ) : ℤ) ∣ D * ((a : ℤ) ^ 2 * c) - r₁ ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * ((a : ℤ) * (c : ℤ) ^ 2) - r₂ ∧
      ((b - 1 : ℕ) : ℤ) ∣ D * (c : ℤ) ^ 3 - r₃

/-- **the long case** -/
theorem long_case {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n)
    (hw : b - 1 < min u v * Tsc (b - 1) ^ 37) : False
```

### C.17 `F12B.Main` (6 statements, 0 with `sorry`)

```lean
/-- the bridge, first half: a number with the two-run digit list has the two-run value and length -/
theorem twoRun_of_digits {b n u v a c : ℕ} (hb : 2 ≤ b) (hu : 1 ≤ u)
    (hd : Nat.digits b n = List.replicate v c ++ List.replicate u a) : TwoRun b n u v a c
  -- proved in the scratch package

/-- the bridge, second half: niceness as it is used -/
theorem niceDig_of_nice {b n : ℕ} (hb : 2 ≤ b) (h : Niceness.Nice b n) : NiceDig b n
  -- proved in the scratch package

/-- **Theorem T**: no number with the value and the length of a two-run number has `b` pairwise
different digits in its square and cube together, for a base that is `Big` (in particular for
`b ≥ 10^(10^9) + 1`). -/
theorem core {b n u v a c : ℕ} (hB : Big b) (hu : 1 ≤ u) (hv : 1 ≤ v)
    (ha : a < b) (hc : c < b) (hT : TwoRun b n u v a c) (hN : NiceDig b n) : False
  -- proved in the scratch package

/-- the base is at least 2; stated for a variable exponent so that the numeral is never touched -/
theorem two_le_of_pow (e : ℕ) {b : ℕ} (hb : 10 ^ e + 1 ≤ b) : 2 ≤ b
  -- proved in the scratch package

/-- **Conjecture 12 for every base `b ≥ 10^(10^9) + 1`.** -/
theorem conj12_large : ∀ b n u v a c : ℕ, 10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a → ¬ Niceness.Nice b n
  -- proved in the scratch package

/-- the same in the literal shape of `Niceness.conj12`, with the extra hypothesis on `b` -/
theorem conj12_above : ∀ b n u v a c : ℕ, 2 ≤ b → 10 ^ (10 ^ 9) + 1 ≤ b → 1 ≤ u → 1 ≤ v →
    a ≠ c → a ≠ 0 → a < b → c < b →
    Nat.digits b n = List.replicate v c ++ List.replicate u a →
    Niceness.Nice b n → b = 10 ∧ n = 69
  -- proved in the scratch package
```

