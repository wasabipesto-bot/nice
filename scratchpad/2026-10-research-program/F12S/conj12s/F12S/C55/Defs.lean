import F12S.Next.Fields
import F12S.Endpoints
import F12S.PropV

/-!
# F12S.C55.Defs: definitions and fields of DESIGN-C55.md §§1–2 (split from `F12S/sketch/C55.lean`, statements
unchanged), with the proved helpers `window_of_window20` and `seven_range`.
-/

namespace F12S.C55
open F12S F12S.C70 F12S.Next Niceness

/-! ## 1. New definitions -/

/-- m₆ = m / (2^{v₂(m)}·3^{v₃(m)}) -/
def m6 (m : ℕ) : ℕ :=
  (m / 2 ^ m.factorization 2) / 3 ^ (m / 2 ^ m.factorization 2).factorization 3

/-- the window of C12.55 §5.1 (`Hit.lean`, `nine`): two equal labels in every m/20 positions -/
def Window20 (m X : ℤ) : Prop :=
  ∀ a : ℤ, ∃ i j : ℤ, a ≤ i ∧ i < j ∧ 20 * (j - a) < m ∧ lab m X i = lab m X j

/-- `m = 3^f·W` with 3 ∤ W and `W ≤ B`, and the side condition `c` on (f, W) -/
def Pow3W (m B : ℕ) (c : ℕ → ℕ → Prop) : Prop := ∃ f W, ¬ 3 ∣ W ∧ W ≤ B ∧ c f W ∧ m = 3 ^ f * W

/-- **the table of XII16 Theorem L with the constants of Proposition L′** (XII16 §6), class `(g; Q; T)`
(T = |τ|): the shapes of m that the walls do not exclude -/
def TabL (g Q T m : ℕ) : Prop :=
  ((g, Q, T) = (3,1,9) ∧ (IsGP 3 m ∨ IsGPow2 3 m)) ∨
  ((g, Q, T) = (4,1,8) ∧ (IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m)) ∨
  ((g, Q, T) = (4,1,16) ∧ IsGP 4 m) ∨
  ((g, Q, T) = (4,2,16) ∧ (IsGP 4 m ∨ IsGP 8 m ∨
      ∃ e H, 4 ≤ e ∧ H % 2 = 1 ∧ H ≤ 2177 ∧ m = 2 ^ e * H)) ∨
  ((g, Q, T) = (7,1,49) ∧ IsGPow2 7 m) ∨
  (((g, Q, T) = (9,1,27) ∨ (g, Q, T) = (9,3,27)) ∧
      (IsGPow2 9 m ∨ Pow3W m 2688 (fun f _ => 3 ≤ f))) ∨
  ((g, Q, T) = (9,1,54) ∧ Pow3W m 10560 (fun f W => 4 ∣ W ∨ (W % 2 = 1 ∧ 3 ≤ f))) ∨
  ((g, Q, T) = (9,2,27) ∧ (IsGP 9 m ∨
      ∃ e f H, 2 ≤ f ∧ (e, f) ≠ (0, 2) ∧ Nat.Coprime H 6 ∧ H ≤ 2688 ∧ m = 2 ^ e * 3 ^ f * H)) ∨
  ((g, Q, T) = (9,2,54) ∧ (IsGP 9 m ∨ Pow3W m 10560 (fun f W => 4 ∣ W ∨ (W % 2 = 1 ∧ 3 ≤ f))))
  -- (8; 1; 64): no shape

/-! ## 2. The new fields (6) -/

structure In55 : Prop where
  /-- C12.43: XII16 Theorem L₀ (the wall part, from 1.02·10¹⁰) with Proposition L′ (`PUSH24/XII16/PROOF.md` §6);
  written, checked twice, with a third reading that tested the statements on data. Stated for the eleven classes with 5 ∤ m, m ≢ 2 (mod 4). -/
  c12_43L0 : ∀ m x (Q : ℕ) (A τ : ℤ), 10200000000 ≤ m → Adm m → 1 ≤ x → x < m →
    Rel m x (gN m x) Q A τ → Int.gcd (Q : ℤ) A = 1 → (gN m x, Q, τ.natAbs) ∈ ElevenT →
    Long (m + 1) x → TabL (gN m x) Q τ.natAbs m
  /-- C12.39 (`contrib/lumen/nine-dyadic/`, pr54): written, checked twice + third check of its finite ingredient -/
  c12_39 : ∀ i, 58 ≤ i → NoTwoRun (9 * 2 ^ i + 1)
  /-- C12.45 (`contrib/lumen/smooth-interior/`, pr60): written, checked three times -/
  c12_45 : ∀ i j, 3 ≤ i → 3 ≤ j → 10 ^ 16 ≤ 2 ^ i * 3 ^ j → NoTwoRun (2 ^ i * 3 ^ j + 1)
  /-- C12.55, re-proof §5.1 (`contrib/lumen/divisor-ranks/PROOF.md` §5.1, `Hit.lean` `nine`, R ≥ 7,000·H):
  recorded inside C12.55 (logic checked twice, third reading pr76 C). The g = 9 classes, 7 ≤ m₆ ≤ 10,560. -/
  c12_55n : ∀ m x (Q : ℕ) (A τ : ℤ), 9 * 10 ^ 12 ≤ m → 1 ≤ x → x < m → gN m x = 9 →
    Rel m x 9 Q A τ → (9, Q, τ.natAbs) ∈ ElevenT → 7 ≤ m6 m → m6 m ≤ 10560 → Window20 m ((x : ℤ) ^ 3)
  /-- C12.55, re-proof §5.2 (divisor-ranks §5.2 with C12.47 §§1.2–4 and its §4.1 table cited): the class (4; 2; 16)
  (A odd) has no end ≥ ⌈m/10⌉ from 9·10¹²; recorded inside C12.55 -/
  c12_55f : ∀ m x (A τ : ℤ), 9 * 10 ^ 12 ≤ m → Adm m → 1 ≤ x → x < m → gN m x = 4 →
    Rel m x 4 2 A τ → τ.natAbs = 16 → Int.gcd 2 A = 1 → ¬ Long (m + 1) x
  /-- C12.55, re-proof §5.3 (divisor-ranks §5.3 with C12.49 §§1–5 cited): at m = 7·2^i, i ≥ 41, a nice two-run
  number has no run of length ≥ m/10 whose digit has gcd(x², m) = 7 (a statement about pairs, C12.49's form);
  recorded inside C12.55 -/
  c12_55s : ∀ i n u v a c, 41 ≤ i → 1 ≤ u → 1 ≤ v → a ≠ c → a ≠ 0 → a < 7 * 2 ^ i + 1 → c < 7 * 2 ^ i + 1 →
    Nat.digits (7 * 2 ^ i + 1) n = List.replicate v c ++ List.replicate u a → Nice (7 * 2 ^ i + 1) n →
    ¬ (7 * 2 ^ i ≤ 10 * u ∧ gN (7 * 2 ^ i) a = 7) ∧ ¬ (7 * 2 ^ i ≤ 10 * v ∧ gN (7 * 2 ^ i) c = 7)

/-! ## 3. Reused fields: `Rows` (c12_15E, c12_16, c12_32, c12_34, c12_13, c12_37), `In59` (c12_0, c12_35, c12_38,
c12_40, c12_41, c12_46), and `In63`'s c12_62, c12_63i passed as explicit hypotheses (never `In63` itself, which
holds `c12_55`). -/

abbrev F62 : Prop := ∀ m x, 10 ^ 9 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → ¬ Long (m + 1) x
abbrev F63i : Prop := ∀ m x, 10 ^ 9 ≤ m → Adm m → 1 ≤ x → x < m → 1 < gN m x → Long (m + 1) x →
    ∃ (Q : ℕ) (A τ : ℤ), Rel m x (gN m x) Q A τ ∧ Int.gcd A (Q : ℤ) = 1 ∧ (gN m x, Q, τ.natAbs) ∈ ElevenT


theorem window_of_window20 {m X : ℤ} (hm : 0 < m) (h : Window20 m X) : Window m X := by
  intro a
  obtain ⟨i, j, h1, h2, h3, h4⟩ := h a
  exact ⟨i, j, h1, h2, by omega, h4⟩

/-- m = 7·2^i ≥ 9·10¹² forces i ≥ 41 -/
theorem seven_range {i : ℕ} (h : 9 * 10 ^ 12 ≤ 7 * 2 ^ i) : 41 ≤ i := by
  by_contra hi
  have : 2 ^ i ≤ 2 ^ 40 := Nat.pow_le_pow_right (by norm_num) (by omega)
  norm_num at this; omega

end F12S.C55
