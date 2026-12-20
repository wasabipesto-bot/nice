import Mathlib
import NicenessConjectures.Statements

/-!
# F12S design sketch: the definitions and the hypotheses of `DESIGN.md`, compiled as a type check.

Not the package. No proofs of the assembly here; the few lemmas at the end test that the joints the
assembly needs are within reach of `omega` / `decide`.
-/

namespace F12S

open Niceness

/-! ## 1. The statement -/

/-- `n` is nice in base `b` and its digits are `u ≥ 1` copies of `a ≠ 0` above `v ≥ 1` copies of `c ≠ a`:
exactly the antecedent of `Niceness.conj12`. -/
def TwoRunNice (b n : ℕ) : Prop :=
  ∃ u v a c : ℕ, 1 ≤ u ∧ 1 ≤ v ∧ a ≠ c ∧ a ≠ 0 ∧ a < b ∧ c < b ∧
    Nat.digits b n = List.replicate v c ++ List.replicate u a ∧ Nice b n

/-- base `b` has no nice two-run number -/
def NoTwoRun (b : ℕ) : Prop := ∀ n, ¬ TwoRunNice b n

/-- `⌈p/q⌉` for `q ≥ 1` -/
def cdiv (p q : ℕ) : ℕ := (p + q - 1) / q

/-- `L = ⌈b/5⌉` -/
def Lw (b : ℕ) : ℕ := cdiv b 5

/-- the bar `⌈m/10⌉` -/
def bar (m : ℕ) : ℕ := cdiv m 10

/-! ## 2. The two ends of [C12] (XII2 §0), concretely -/

/-- **low end, length `v`**: the low `v` b-adic digits of `x²/m²` (residue `y`) and of `−x³/m³`
(residue `z`), `m = b − 1` a b-adic unit, are `2v` distinct values. -/
def LowOK (b x v : ℕ) : Prop :=
  ∃ y z : ℕ, y < b ^ v ∧ z < b ^ v ∧
    (b : ℤ) ^ v ∣ (y : ℤ) * ((b : ℤ) - 1) ^ 2 - (x : ℤ) ^ 2 ∧
    (b : ℤ) ^ v ∣ (z : ℤ) * ((b : ℤ) - 1) ^ 3 + (x : ℤ) ^ 3 ∧
    ((List.range v).map (dig b y) ++ (List.range v).map (dig b z)).Nodup

/-- digit `j ≥ 1` after the point of the rational `p/q` (`p ≤ q`) -/
def fracDig (b p q j : ℕ) : ℕ := b ^ j * p / q % b

/-- the number of leading zero digits after the point of `p/q`, capped at 2 (z₂ ≤ 1, z₃ ≤ 2 for `x ≥ 1`) -/
def lead0 (b p q : ℕ) : ℕ := if q ≤ b * p then 0 else if q ≤ b ^ 2 * p then 1 else 2

/-- **high end, length `u`**: the forced digits z₂+1 … u−3 of `(x/m)²` and z₃+1 … u−4 of `(x/m)³` are distinct -/
def HighOK (b x u : ℕ) : Prop :=
  ((List.Ico (lead0 b (x ^ 2) ((b - 1) ^ 2) + 1) (u - 2)).map (fracDig b (x ^ 2) ((b - 1) ^ 2)) ++
   (List.Ico (lead0 b (x ^ 3) ((b - 1) ^ 3) + 1) (u - 3)).map (fracDig b (x ^ 3) ((b - 1) ^ 3))).Nodup

/-- `J(x) ≥ E`, J(x) the largest `v ≤ L − 1` with `LowOK` -/
def JGe (b x E : ℕ) : Prop := ∃ v, E ≤ v ∧ v ≤ Lw b - 1 ∧ LowOK b x v

/-- `K(x) ≥ E`, K(x) the largest `u ≤ L − 1` with `HighOK`, and `K ≥ 7` by convention -/
def KGe (b x E : ℕ) : Prop := E ≤ 7 ∨ ∃ u, E ≤ u ∧ u ≤ Lw b - 1 ∧ HighOK b x u

def JLe (b x N : ℕ) : Prop := ¬ JGe b x (N + 1)
def KLe (b x N : ℕ) : Prop := ¬ KGe b x (N + 1)

/-- **a long digit**: an end `≥ ⌈m/10⌉` -/
def Long (b x : ℕ) : Prop := JGe b x (bar (b - 1)) ∨ KGe b x (bar (b - 1))

/-! ## 3. Arithmetic -/

def gN (m x : ℕ) : ℕ := Nat.gcd m (x ^ 2)
def dN (m x : ℕ) : ℕ := Nat.gcd m (x ^ 3)

/-- the cube relation `Q·x³ = g·m·A + τ` -/
def Rel (m x g Q : ℕ) (A τ : ℤ) : Prop := (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + τ

/-- the eleven classes as `(g; Q; |τ|)` (C12.59, C12.63 (i)) -/
def ElevenT : List (ℕ × ℕ × ℕ) :=
  [(3,1,9), (4,1,8), (4,1,16), (4,2,16), (7,1,49), (8,1,64), (9,1,27), (9,1,54), (9,2,27), (9,2,54), (9,3,27)]
/-- the three residual triples as `(g; Q; |τ|)` (C12.70) -/
def ResidT : List (ℕ × ℕ × ℕ) := [(3,1,18), (4,1,24), (9,4,27)]
/-- the eleven classes as `(g, Q, t)`, `t = |u|`, `τ = g·u` (C12.69) -/
def ElevenU : List (ℕ × ℕ × ℕ) :=
  [(3,1,3), (4,1,2), (4,1,4), (4,2,4), (7,1,7), (8,1,8), (9,1,3), (9,1,6), (9,2,3), (9,2,6), (9,3,3)]
/-- the three residual triples as `(g, Q, t)` (C12.69) -/
def ResidU : List (ℕ × ℕ × ℕ) := [(3,1,6), (4,1,6), (9,4,3)]

/-- `x` lies in one of the eleven classes -/
def InClasses (m x : ℕ) : Prop :=
  ∃ (Q : ℕ) (A τ : ℤ), 1 ≤ Q ∧ Rel m x (gN m x) Q A τ ∧ Int.gcd (Q : ℤ) A = 1 ∧
    (gN m x, Q, τ.natAbs) ∈ ElevenT

/-- the table at the head of `box-descent/PROOF.md` = `progression-grid/PROOF.md`: step, bounds at Q = 1, 2, … -/
def rowTbl : ℕ → ℕ → Option (ℕ × List ℕ)
  | 3, 3 => some (3, [24, 15, 9])
  | 4, 4 => some (2, [28, 22, 16, 10])
  | 4, 8 => some (2, [30, 24, 18, 10])
  | 7, 7 => some (7, [28, 21, 21, 14, 14, 7, 7, 7])
  | 8, 8 => some (8, [24, 24, 16, 16, 16, 8, 8, 8])
  | 9, 9 => some (3, [27, 24, 21, 18, 18, 15, 12, 9, 9, 6])
  | 9, 27 => some (3, [42, 36, 33, 30, 27, 24, 21, 15, 12, 9, 6])
  | _, _ => none

def InTable (g d Q t : ℕ) : Prop :=
  (g = 4 ∧ (d = 4 ∨ d = 8) ∧ Q = 6 ∧ t = 12) ∨
  ∃ s bs, rowTbl g d = some (s, bs) ∧ 1 ≤ Q ∧ Q ≤ bs.length ∧ 0 < t ∧ s ∣ t ∧ t ≤ bs.getD (Q - 1) 0

/-! ## 4. Base shapes -/

def IsGP (G m : ℕ) : Prop := ∃ P, P.Prime ∧ m = G * P
def IsPow2 (m : ℕ) : Prop := ∃ i, m = 2 ^ i
def Family (m : ℕ) : Prop := IsGP 3 m ∨ IsGP 4 m ∨ IsGP 8 m ∨ IsGP 9 m ∨ IsPow2 m
/-- 5 ∤ m and m ≢ 2 (mod 4) -/
def Adm (m : ℕ) : Prop := ¬ 5 ∣ m ∧ m % 4 ≠ 2
/-- the exception column of C12.70, row by row (g = 3, 4, 9) -/
def Exc70 (g m : ℕ) : Prop :=
  (g = 3 ∧ IsGP 3 m) ∨ (g = 4 ∧ (IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m)) ∨ (g = 9 ∧ IsGP 9 m)

/-! ## 5. Units and the class 𝒦₃ -/

/-- `t₀ = m‖x³/m‖` -/
def t0 (m x : ℕ) : ℕ := min (x ^ 3 % m) (m - x ^ 3 % m)
/-- `H_Z = m / gcd(m, x − Z)` -/
def HZ (m x : ℕ) (Z : ℤ) : ℕ := m / Int.gcd (m : ℤ) ((x : ℤ) - Z)

/-- 𝒦₃(3P) = {3x′ : 0 < x′ < P, 3x′³ ≡ ±1 (mod P)} (C12.15) -/
def K3 (P x : ℕ) : Prop :=
  ∃ x' : ℕ, x = 3 * x' ∧ 0 < x' ∧ x' < P ∧
    ((P : ℤ) ∣ 3 * (x' : ℤ) ^ 3 - 1 ∨ (P : ℤ) ∣ 3 * (x' : ℤ) ^ 3 + 1)

/-- (H) of C12.16: every x ∈ 𝒦₃(3P) has J(x), K(x) ≤ L − ⌈7m/100⌉ -/
def HypH (P : ℕ) : Prop :=
  ∀ x, K3 P x → JLe (3 * P + 1) x (Lw (3 * P + 1) - cdiv (7 * (3 * P)) 100) ∧
    KLe (3 * P + 1) x (Lw (3 * P + 1) - cdiv (7 * (3 * P)) 100)

/-! ## 6. The inputs (one field per recorded result; doc comments in DESIGN.md §2) -/

structure Inputs : Prop where
  c12_1 : ∀ b n, 2 ≤ b → b ≤ 100000 → b % 5 ≠ 1 → TwoRunNice b n → b = 10 ∧ n = 69
  c12_9 : ∀ b, 100001 ≤ b → b ≤ 1000000 → b % 5 ≠ 1 → NoTwoRun b
  c12_44 : ∀ b, 1000001 ≤ b → b ≤ 16000000 → b % 5 ≠ 1 → NoTwoRun b
  propV : ∀ b n, 2 ≤ b → (5 ∣ b - 1 ∨ (b - 1) % 4 = 2) → ¬ Nice b n
  c12_15E : ∀ P, P.Prime → 631 ≤ P → ∀ x, K3 P x →
    JLe (3 * P + 1) x (cdiv (13 * (3 * P)) 100 - 1) ∧ KLe (3 * P + 1) x (cdiv (13 * (3 * P)) 100 - 1)
  c12_16 : ∀ P, P.Prime → 3700000 ≤ P → HypH P → NoTwoRun (3 * P + 1)
  c12_32 : ∀ P, P.Prime → 4000000 ≤ P → NoTwoRun (4 * P + 1)
  c12_34 : ∀ P, P.Prime → 2000000 ≤ P → NoTwoRun (8 * P + 1)
  c12_13 : ∀ P, P.Prime → 1000000 ≤ P → NoTwoRun (9 * P + 1)
  c12_37 : ∀ e, 24 ≤ e → NoTwoRun (2 ^ e + 1)
  c12_64 : ∀ m x, 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → Long (m + 1) x →
    (t0 m x ≤ 20 → ∃ Z ∈ ([1, -1, 2, -2] : List ℤ), (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3 ∧
        (Z.natAbs = 1 → HZ m x Z ≤ 231) ∧ (Z.natAbs = 2 → HZ m x Z ≤ 159)) ∧
    (21 ≤ t0 m x →
      (∃ N : ℤ, 1 ≤ N ∧ N ≤ 5 ∧ ((m : ℤ) ∣ (x : ℤ) ^ 2 - N ∨ (m : ℤ) ∣ (x : ℤ) ^ 2 + N)) ∨
      (∃ Z ∈ ([1, -1] : List ℤ), HZ m x Z ≤ 100) ∨ (∃ Z ∈ ([2, -2] : List ℤ), HZ m x Z ≤ 64))
  c12_65a : ∀ m x (d : ℤ), 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → 1 ≤ |d| → |d| ≤ 5 →
    (m : ℤ) ∣ (x : ℤ) ^ 2 - d → 21 ≤ t0 m x → ¬ Long (m + 1) x
  c12_65b : ∀ m x (Z : ℤ), 16000000 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m →
    Z ∈ ([1, -1, 2, -2] : List ℤ) →
    ((Z.natAbs = 1 ∧ HZ m x Z ≤ 100) ∨
     (Z.natAbs = 1 ∧ HZ m x Z ≤ 231 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3) ∨
     (Z.natAbs = 2 ∧ HZ m x Z ≤ 64) ∨
     (Z.natAbs = 2 ∧ HZ m x Z ≤ 159 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3)) →
    ¬ Long (m + 1) x
  c12_67 : ∀ m x, 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
    ∃ (Q : ℕ) (A τ : ℤ), Rel m x (gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧ 1 ≤ Q ∧ Q ≤ 64 ∧
      (gN m x : ℤ) ∣ τ ∧ (gN m x : ℤ) ≤ |τ| ∧ |τ| ≤ 300 * (gN m x : ℤ)
  c12_68 : ∀ m x (Q : ℕ) (A u : ℤ), 16000000 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x →
    Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) →
    Int.gcd (Q : ℤ) A = 1 → 1 ≤ Q → Q ≤ 64 → 1 ≤ |u| → |u| ≤ 300 →
    InTable (gN m x) (dN m x) Q u.natAbs
  c12_69 : ∀ m x (Q : ℕ) (A u : ℤ), 16000000 ≤ m → m < 10 ^ 9 → Adm m → 1 ≤ x → x < m →
    1 < gN m x → Long (m + 1) x → (Q : ℤ) * (x : ℤ) ^ 3 = (gN m x : ℤ) * ((m : ℤ) * A + u) →
    Int.gcd (Q : ℤ) A = 1 → u ≠ 0 → InTable (gN m x) (dN m x) Q u.natAbs →
    (gN m x, Q, u.natAbs) ∈ ElevenU ++ ResidU
  c12_70 : ∀ m x (Q : ℕ) (A τ : ℤ), 16000000 < m → Adm m → 1 ≤ x → x < m →
    Rel m x (gN m x) Q A τ → (gN m x, Q, τ.natAbs) ∈ ResidT → ¬ Exc70 (gN m x) m →
    ¬ Long (m + 1) x
  c12_59 : ∀ m, 16000000 < m → m < 9 * 10 ^ 12 → Adm m →
    (∀ x, x ≤ m → Long (m + 1) x → InClasses m x) → NoTwoRun (m + 1)
  c12_63 : ∀ m, 10 ^ 9 ≤ m → NoTwoRun (m + 1)

/-! ## 7. Probes of the joints (not the assembly) -/

theorem jle_mono {b x N N' : ℕ} (h : JLe b x N) (hN : N ≤ N') : JLe b x N' := by
  unfold JLe at *
  rintro ⟨v, hv, hvL, hok⟩
  exact h ⟨v, by omega, hvL, hok⟩

theorem kle_mono {b x N N' : ℕ} (h : KLe b x N) (hN : N ≤ N') : KLe b x N' := by
  unfold KLe KGe at *
  rintro (h7 | ⟨u, hu, huL, hok⟩)
  · exact h (Or.inl (by omega))
  · exact h (Or.inr ⟨u, by omega, huL, hok⟩)

/-- the joint C12.15 Theorem E → (H) of C12.16 -/
theorem hypH_of_E (P : ℕ)
    (hE : ∀ x, K3 P x → JLe (3 * P + 1) x (cdiv (13 * (3 * P)) 100 - 1) ∧
      KLe (3 * P + 1) x (cdiv (13 * (3 * P)) 100 - 1)) : HypH P := by
  intro x hx
  have hle : cdiv (13 * (3 * P)) 100 - 1 ≤ Lw (3 * P + 1) - cdiv (7 * (3 * P)) 100 := by
    unfold Lw cdiv; omega
  exact ⟨jle_mono (hE x hx).1 hle, kle_mono (hE x hx).2 hle⟩

/-- the joint 2^i in the gap → C12.37's range -/
theorem pow_range {i : ℕ} (h : 16000000 < 2 ^ i) : 24 ≤ i := by
  by_contra hi
  have : 2 ^ i ≤ 8388608 :=
    calc 2 ^ i ≤ 2 ^ 23 := Nat.pow_le_pow_right (by norm_num) (by omega)
      _ = 8388608 := by norm_num
  omega

/-- the conversion (g, Q, t) ↦ (g; Q; g·t) on the eleven and on the three -/
theorem eleven_conv : ∀ e ∈ ElevenU, (e.1, e.2.1, e.1 * e.2.2) ∈ ElevenT := by decide
theorem resid_conv : ∀ e ∈ ResidU, (e.1, e.2.1, e.1 * e.2.2) ∈ ResidT := by decide

/-- the forced ranges of the four prime families -/
theorem ranges (P : ℕ) :
    (16000000 < 3 * P → 3700000 ≤ P) ∧ (16000000 < 4 * P → 4000000 ≤ P) ∧
    (16000000 < 8 * P → 2000000 ≤ P) ∧ (16000000 < 9 * P → 1000000 ≤ P) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> intro h <;> omega

/-- the gcd step: a non-unit has g = gcd(m, x²) > 1 -/
theorem g_gt_one {m x : ℕ} (hm : 0 < m) (h : ¬ Nat.Coprime x m) : 1 < gN m x := by
  unfold gN
  have h1 : Nat.gcd x m ∣ Nat.gcd m (x ^ 2) :=
    Nat.dvd_gcd (Nat.gcd_dvd_right x m) ((Nat.gcd_dvd_left x m).trans (dvd_pow_self x two_ne_zero))
  have h2 : 0 < Nat.gcd m (x ^ 2) := Nat.gcd_pos_of_pos_left _ hm
  have h3 : Nat.gcd x m ≠ 1 := h
  have h4 : 0 < Nat.gcd x m := Nat.gcd_pos_of_pos_right _ hm
  have := Nat.le_of_dvd h2 h1
  omega

/-- a Boolean twin of `InTable`, for the count check only -/
def inTableB (g d Q t : ℕ) : Bool :=
  (g == 4 && (d == 4 || d == 8) && Q == 6 && t == 12) ||
  (match rowTbl g d with
   | some (s, bs) => decide (1 ≤ Q ∧ Q ≤ bs.length ∧ 0 < t ∧ t % s = 0 ∧ t ≤ bs.getD (Q - 1) 0)
   | none => false)

def quads : List (ℕ × ℕ × ℕ × ℕ) :=
  (List.range 10).flatMap fun g => (List.range 28).flatMap fun d => (List.range 12).flatMap fun Q =>
    ((List.range 43).filter fun t => inTableB g d Q t).map fun t => (g, d, Q, t)

#eval quads.length                                              -- 267
#eval (quads.map fun q => (q.1, q.2.2.1, q.2.2.2)).dedup.length  -- 175

end F12S
