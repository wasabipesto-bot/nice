import Mathlib
import NicenessConjectures.Statements
import WeylTop
import F12

/-!
# F12B: conjecture 12 for every base `b ≥ 10^(10^9) + 1`.  Definitions (BLUEPRINT-F12B §2)

`m = b - 1` throughout.  Digits are `Niceness.dig b N i = N / b ^ i % b`, lengths `Niceness.len`.
The written proof is the contribution `c12-effective` of the contributor Lumen; see the blueprint.
-/

namespace F12B

open Finset WeylTop

/-! ### Scales -/

/-- `Λ(m) = ⌊log₂ m⌋ + 1`, the number of binary digits of `m`; every harmonic sum of the proof is
at most a multiple of it. -/
def LL (m : ℕ) : ℕ := Nat.log 2 m + 1

/-- the scale `T = Λ(m)^4` -/
def Tsc (m : ℕ) : ℕ := LL m ^ 4

/-- **the only form in which the size of the base enters the proof**: the logarithmic scale is at
least `3·10^9` and `T^(2·10^6) ≤ m`.  The numeral `10^(10^9)` occurs in `F12B.Scale`
(`big_of_numeral`) and in `F12B.Main` only; no other module may mention it (BLUEPRINT §3). -/
def Big (b : ℕ) : Prop := 3 * 10 ^ 9 ≤ LL (b - 1) ∧ Tsc (b - 1) ^ 2000000 ≤ b - 1

/-! ### Finite Fourier analysis on `ℤ/b`, by explicit sums -/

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

/-! ### Labels -/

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

/-! ### Junctions: `(m n)^p = Σ_t z_t b^(e_t)` for `m n = a b^L + (c - a) b^v - c`, `L = u + v` -/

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

section
variable {n : ℕ}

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

end

/-- square parameters of the two-run number at position `k` -/
def X2 (u v a c k : ℕ) : ℤ := JX (je2 u v) (jz2 a c) k
def U2 (u v a c k : ℕ) : ℤ := JU (je2 u v) (jz2 a c) k

/-- cube parameters of the two-run number at position `k` -/
def X3 (u v a c k : ℕ) : ℤ := JX (je3 u v) (jz3 a c) k
def U3 (u v a c k : ℕ) : ℤ := JU (je3 u v) (jz3 a c) k
def A3 (u v a c k : ℕ) : ℤ := JA (je3 u v) (jz3 a c) k
def B3 (u v a c k : ℕ) : ℤ := -(U3 u v a c k - 2 * X3 u v a c k)

/-! ### The hypotheses in convenient terms -/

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

end F12B
