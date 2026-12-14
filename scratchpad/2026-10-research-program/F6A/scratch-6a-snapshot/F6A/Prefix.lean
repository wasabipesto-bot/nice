import F6A.Defs

/-!
# F6A.Prefix: the prefix residues of `A³` and `A²` (abstract; no parity of `k`)
(BLUEPRINT-F6A §5; written proof PROOF-v1 §2, Lemmas 2.1–2.4). Everything here is stated for arbitrary
integers satisfying the relation package `Rel`; `Params.rel_of_side` supplies it for the parameters of `k`.
-/

namespace F6A

open Finset Polynomial

/-- the coefficients `H_ι`: `h, D, …, D, z` -/
def Hc (s : ℕ) (h z D : ℤ) (ι : ℕ) : ℤ :=
  if ι = 0 then h else if ι < s then D else if ι = s then z else 0

/-- the coefficients `A_ι = [ι = 0] - [ι = s] + p H_ι + p² T_ι` (`0` beyond `s`) -/
def Ac (p s : ℕ) (h z D : ℤ) (T : ℕ → ℤ) (ι : ℕ) : ℤ :=
  (if ι = 0 then 1 else 0) - (if ι = s then 1 else 0) + p * Hc s h z D ι
    + (p : ℤ) ^ 2 * (if ι ≤ s then T ι else 0)

/-- the polynomial with coefficients `c 0, …, c s` -/
noncomputable def polyOf (s : ℕ) (c : ℕ → ℤ) : ℤ[X] := ∑ ι ∈ range (s + 1), C (c ι) * X ^ ι

/-- the prefix value `Σ_{ν ≤ t} [f]_ν B^(t - ν)` -/
def pre (f : ℤ[X]) (B : ℤ) (t : ℕ) : ℤ := ∑ ν ∈ range (t + 1), f.coeff ν * B ^ (t - ν)

/-- the relations between the parameters that the reset uses (PROOF §1 table, Lemma 1.1, Lemma 2.2) -/
structure Rel (p m s : ℕ) (h z D J κ0 κ2 v0 v2 a c β : ℤ) (T : ℕ → ℤ) (B : ℤ) : Prop where
  h3 : 3 * h = v0 + κ0 * p
  z3 : 3 * z = κ2 * p - v2 - m
  D3 : 3 * D = J * p - m
  T0 : (p : ℤ) ∣ 3 * T 0 - (a - κ0 - 3 * h ^ 2)
  Ts : (p : ℤ) ∣ 3 * T s - (1 - s - κ2 - m * v2 - β - c + 3 * z ^ 2)
  Ti : ∀ ι : ℕ, 0 < ι → ι < s →
    (p : ℤ) ∣ 3 * T ι - (-2 - m * v0 - β - J - 6 * h * D - 3 * ((ι : ℤ) - 1) * D ^ 2)
  Gm : (p : ℤ) ∣ m * (v0 - v2) + D * (2 * (v0 - v2) - s * m) + 3
  Bm : (p : ℤ) ^ 3 ∣ B - (1 + m * p + β * (p : ℤ) ^ 2)

theorem pre_zero (f : ℤ[X]) (B : ℤ) : pre f B 0 = f.coeff 0 := by
  sorry

theorem pre_succ (f : ℤ[X]) (B : ℤ) (t : ℕ) : pre f B (t + 1) = B * pre f B t + f.coeff (t + 1) := by
  sorry

theorem coeff_polyOf (s : ℕ) (c : ℕ → ℤ) (ν : ℕ) :
    (polyOf s c).coeff ν = if ν ≤ s then c ν else 0 := by
  sorry

theorem natDegree_polyOf (s : ℕ) (c : ℕ → ℤ) : (polyOf s c).natDegree ≤ s := by
  sorry

/-- the reversed evaluation is multiplicative: `rev N f = Σ_{ν ≤ N} [f]_ν B^(N - ν)` -/
theorem rev_mul (f g : ℤ[X]) {N M : ℕ} (hf : f.natDegree ≤ N) (hg : g.natDegree ≤ M) (B : ℤ) :
    ∑ ν ∈ range (N + M + 1), (f * g).coeff ν * B ^ (N + M - ν)
      = (∑ ν ∈ range (N + 1), f.coeff ν * B ^ (N - ν)) * ∑ ν ∈ range (M + 1), g.coeff ν * B ^ (M - ν) := by
  sorry

/-- **PROOF Lemma 2.1, the `H²` column.** -/
theorem coeff_H2 (s : ℕ) (hs : 2 ≤ s) (h z D : ℤ) (ν : ℕ) :
    ((polyOf s (Hc s h z D)) ^ 2).coeff ν
      = if ν = 0 then h ^ 2
        else if ν < s then 2 * h * D + ((ν : ℤ) - 1) * D ^ 2
        else if ν = s then 2 * h * z + ((s : ℤ) - 1) * D ^ 2
        else if ν < 2 * s then 2 * z * D + (2 * (s : ℤ) - 1 - ν) * D ^ 2
        else if ν = 2 * s then z ^ 2 else 0 := by
  sorry

/-- **PROOF Lemma 2.1, cube.** `[A³]_ν` modulo `p³` through shifts of `Ĥ = H + pT` and of `H²`. -/
theorem coeff_A3 (p s : ℕ) (hs : 2 ≤ s) (h z D : ℤ) (T : ℕ → ℤ) (ν : ℕ) :
    ((polyOf s (Ac p s h z D T)) ^ 3).coeff ν
      ≡ ((if ν = 0 then 1 else 0) - (if ν = s then 3 else 0) + (if ν = 2 * s then 3 else 0)
            - (if ν = 3 * s then 1 else 0))
        + 3 * p * ((polyOf s (fun ι => Hc s h z D ι + p * T ι)).coeff ν
            - 2 * (if s ≤ ν then (polyOf s (fun ι => Hc s h z D ι + p * T ι)).coeff (ν - s) else 0)
            + (if 2 * s ≤ ν then (polyOf s (fun ι => Hc s h z D ι + p * T ι)).coeff (ν - 2 * s) else 0))
        + 3 * (p : ℤ) ^ 2 * (((polyOf s (Hc s h z D)) ^ 2).coeff ν
            - (if s ≤ ν then ((polyOf s (Hc s h z D)) ^ 2).coeff (ν - s) else 0))
        [ZMOD (p : ℤ) ^ 3] := by
  sorry

/-- **PROOF Lemma 2.1, square.** `[A²]_ν` modulo `p²`. -/
theorem coeff_A2 (p s : ℕ) (hs : 1 ≤ s) (h z D : ℤ) (T : ℕ → ℤ) (ν : ℕ) :
    ((polyOf s (Ac p s h z D T)) ^ 2).coeff ν
      ≡ ((if ν = 0 then 1 else 0) - (if ν = s then 2 else 0) + (if ν = 2 * s then 1 else 0))
        + 2 * p * ((polyOf s (Hc s h z D)).coeff ν
            - (if s ≤ ν then (polyOf s (Hc s h z D)).coeff (ν - s) else 0))
        [ZMOD (p : ℤ) ^ 2] := by
  sorry

/-- **PROOF Lemma 2.2 (cube prefixes), third 0.** -/
theorem cube_prefix0 {p m s : ℕ} {h z D J κ0 κ2 v0 v2 a c β : ℤ} {T : ℕ → ℤ} {B : ℤ}
    (R : Rel p m s h z D J κ0 κ2 v0 v2 a c β T B) (hs : 2 ≤ s) {i : ℕ} (hi : i < s) :
    pre ((polyOf s (Ac p s h z D T)) ^ 3) B i ≡ 1 + p * v0 + (p : ℤ) ^ 2 * (a - 2 * i)
      [ZMOD (p : ℤ) ^ 3] := by
  sorry

/-- **PROOF Lemma 2.2, third 1** (signed form: `U₁ + p²(d + i) = -2 - p (v₀ + v₂) + p² (d + 1 + i)`). -/
theorem cube_prefix1 {p m s : ℕ} {h z D J κ0 κ2 v0 v2 a c β : ℤ} {T : ℕ → ℤ} {B : ℤ}
    (R : Rel p m s h z D J κ0 κ2 v0 v2 a c β T B) (hs : 2 ≤ s) {i : ℕ} (hi : i < s) :
    pre ((polyOf s (Ac p s h z D T)) ^ 3) B (s + i)
      ≡ -2 - p * (v0 + v2) + (p : ℤ) ^ 2
          * ((-a - c + 2 - 3 * s + m * (v0 - v2) + 3 * (h + z) ^ 2 + 3 * ((s : ℤ) - 1) * D ^ 2) + 1 + i)
      [ZMOD (p : ℤ) ^ 3] := by
  sorry

/-- **PROOF Lemma 2.2, third 2.** -/
theorem cube_prefix2 {p m s : ℕ} {h z D J κ0 κ2 v0 v2 a c β : ℤ} {T : ℕ → ℤ} {B : ℤ}
    (R : Rel p m s h z D J κ0 κ2 v0 v2 a c β T B) (hs : 2 ≤ s) {i : ℕ} (hi : i < s) :
    pre ((polyOf s (Ac p s h z D T)) ^ 3) B (2 * s + i) ≡ 1 + p * v2 + (p : ℤ) ^ 2 * (c + i)
      [ZMOD (p : ℤ) ^ 3] := by
  sorry

/-- **PROOF Lemma 2.3 (square prefixes)**; no relation is needed beyond `B ≡ 1 + m p (mod p²)`. -/
theorem sq_prefix {p m s : ℕ} (h z D : ℤ) (T : ℕ → ℤ) {B : ℤ}
    (hB : (p : ℤ) ^ 2 ∣ B - (1 + m * p)) (hs : 1 ≤ s) {i : ℕ} (hi : i < s) :
    pre ((polyOf s (Ac p s h z D T)) ^ 2) B i ≡ 1 + p * (2 * h + i * (m + 2 * D)) [ZMOD (p : ℤ) ^ 2]
    ∧ pre ((polyOf s (Ac p s h z D T)) ^ 2) B (s + i)
        ≡ -1 + p * (2 * z + ((s : ℤ) - 1) * (m + 2 * D) + m - i * (m + 2 * D)) [ZMOD (p : ℤ) ^ 2] := by
  sorry

/-- **PROOF Lemma 2.4 (the anchor), tripled**: uniform in the parity of `k`. -/
theorem three_d {p m s : ℕ} {h z D J κ0 κ2 v0 v2 a c β : ℤ} {T : ℕ → ℤ} {B : ℤ}
    (R : Rel p m s h z D J κ0 κ2 v0 v2 a c β T B) :
    (p : ℤ) ∣ 3 * (-a - c + 2 - 3 * s + m * (v0 - v2) + 3 * (h + z) ^ 2 + 3 * ((s : ℤ) - 1) * D ^ 2)
      - (-3 * a - 3 * c + (v0 - v2) ^ 2 - 9 * s - 3) := by
  sorry

end F6A
