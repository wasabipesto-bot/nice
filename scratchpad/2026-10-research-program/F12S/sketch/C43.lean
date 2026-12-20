import F12S.C55.Defs
import F12S.C57.Engines

/-!
# Skeleton for DESIGN-ROUND4.md §2: `c12_43L0` (XII16 Theorem L₀ + Proposition L′) from the wall engines.
Statements only where `sorry`. The proof re-derives Theorem L₀ with the engines' constants (c = 4u + 1 for type I,
2u + 1 for type H, bar 49m/500 through `not_long_of_window`) in place of XII16's (r₀ = 4|τ| + 1, bar m/10); the
thresholds this gives are below the table's, so the table follows (DESIGN-ROUND4.md §2.0).
-/

namespace F12S.C43
open F12S F12S.C70 F12S.Next F12S.C55 Lumen.Wall

/-! ## 1. The engines with a general q (Wall's criterion carries q; `scaled` and `zero_half` fix q = 1) -/

/-- `SixClasses.scaled` at f = 1 with a general odd q·D (XII16 Proposition 6, type H, ω′ ≠ 0) -/
theorem scaled_q (m X q D g H B t s v c : ℤ) (hm : m = g * D * H) (hd : 0 < D) (hg : 0 < g) (hM : 0 < m)
    (hq : 0 < q) (hx : q * X = m * B + g * t) (hw : g * t * (s - 1) + 2 * B = g * H * v)
    (hs : s % 2 = 1) (hqD : (q * D) % 2 = 1) (hv : 2 ∣ v) (hc : 5 ≤ c) (ho : c % 2 = 1)
    (hb : 2 * (c + 2) ^ 2 ≤ H) (ht : 2 * |t| * (m + 1) ≤ c * m) (hn : ¬ H ∣ t * q * D) :
    ∃ r : ℤ, 1 ≤ r ∧ r ≤ c ∧ r % 2 = 1 ∧
      (digit m X (left s q D r) = digit m X (right s q D r) ∨
       digit m X (left s q D (3 * r)) = digit m X (right s q D (3 * r))) := by
  sorry

/-- `zero_half` with a general odd q·D (Proposition 6, type H, ω′ = 0) -/
theorem zero_half_q (m X q D g H B t s v : ℤ) (hM : 0 < m) (hm : m = g * D * H) (hx : q * X = m * B + g * t)
    (hw : g * t * (s - 1) + 2 * B = g * H * v) (hs : s % 2 = 1) (hqD : (q * D) % 2 = 1) (hv : 2 ∣ v)
    (hn : H ∣ t * q * D) (hsmall : 2 * |drift m D (g * t)| < scale m) :
    digit m X (left s q D 1) = digit m X (right s q D 1) ∨
    digit m X (right s q D 1) = digit m X (right s q D 3) := by
  sorry

/-! ## 2. The exclusions: Theorem B′ (i)–(iv) in engine form, each ending in `¬ Long` -/

/-- B′(i): type I walls, gcd(N₀, 2u) = 1 (`placed` with q = Q, c = 4u + 1) -/
theorem excl_I (m x Q g D N₀ u : ℕ) (A e : ℤ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (he : e = 1 ∨ e = -1) (hQ : 1 ≤ Q) (hmD : m = g * D * N₀) (hD : 0 < D) (hg : 0 < g) (hu : 1 ≤ u)
    (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u) (hcop : Nat.Coprime N₀ (2 * u))
    (hN : 2 * (4 * u + 3) ^ 2 ≤ N₀) (hW : 500 * (N₀ + 6 * (4 * u + 1) * Q * D) < 49 * m) :
    ¬ Long (m + 1) x := by
  sorry

/-- B′(iii): type H walls, Q·D odd, gcd(N₀, u) = 1 (`scaled_q` / `zero_half_q`, c = 2u + 1) -/
theorem excl_H (m x Q g D N₀ u : ℕ) (A e : ℤ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (he : e = 1 ∨ e = -1) (hQ : 1 ≤ Q) (hmD : m = g * D * N₀) (hD : 0 < D) (hg : 0 < g) (hu : 2 ≤ u)
    (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u) (hQD : (Q * D) % 2 = 1)
    (hcop : Nat.Coprime N₀ u) (hN : 2 * (2 * u + 3) ^ 2 ≤ N₀)
    (hW : 500 * (N₀ + 3 * (2 * u + 1) * Q * D + 1) < 49 * m) : ¬ Long (m + 1) x := by
  sorry

/-- B′(ii): both types, Q·D odd, gcd(N₀, 2u) = 1: walls in every N₀ consecutive s -/
theorem excl_both (m x Q g D N₀ u : ℕ) (A e : ℤ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (he : e = 1 ∨ e = -1) (hQ : 1 ≤ Q) (hmD : m = g * D * N₀) (hD : 0 < D) (hg : 0 < g) (hu : 2 ≤ u)
    (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u) (hQD : (Q * D) % 2 = 1)
    (hcop : Nat.Coprime N₀ (2 * u)) (hN : 2 * (4 * u + 3) ^ 2 ≤ N₀)
    (hW : 1000 * (6 * (4 * u + 1) * Q * D + 1) + 500 * N₀ < 98 * m) : ¬ Long (m + 1) x := by
  sorry

/-- B′(iv), A odd: u ≡ 2 (mod 4), N₀ = 4·N₁ with N₁ odd and prime to u; type I centres one class mod N₁ -/
theorem excl_IV_odd (m x Q g D N₁ u : ℕ) (A e : ℤ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (he : e = 1 ∨ e = -1) (hQ : 1 ≤ Q) (hmD : m = g * D * (4 * N₁)) (hD : 0 < D) (hg : 0 < g)
    (hu4 : u % 4 = 2) (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u) (hA : A % 2 = 1)
    (hcop : Nat.Coprime N₁ (2 * u)) (hN : 2 * (4 * u + 3) ^ 2 ≤ 4 * N₁)
    (hW : 500 * (N₁ + 6 * (4 * u + 1) * Q * D + 1) < 49 * m) : ¬ Long (m + 1) x := by
  sorry

/-- B′(iv), A even: type H walls one class of s modulo N₀ = 4·N₁ (Q·D odd) -/
theorem excl_IV_even (m x Q g D N₁ u : ℕ) (A e : ℤ) (hm : 16000000 < m) (h1 : 1 ≤ x) (hx : x < m)
    (he : e = 1 ∨ e = -1) (hQ : 1 ≤ Q) (hmD : m = g * D * (4 * N₁)) (hD : 0 < D) (hg : 0 < g)
    (hu4 : u % 4 = 2) (hR : (Q : ℤ) * (x : ℤ) ^ 3 = (g : ℤ) * m * A + e * g * u) (hA : A % 2 = 0)
    (hQD : (Q * D) % 2 = 1) (hcop : Nat.Coprime N₁ (2 * u)) (hN : 2 * (2 * u + 3) ^ 2 ≤ 4 * N₁)
    (hW : 500 * (2 * N₁ + 3 * (2 * u + 1) * Q * D + 1) < 49 * m) : ¬ Long (m + 1) x := by
  sorry

/-! ## 3. The case analysis (XII16 §6, Steps 0–5, eleven classes, `Adm`) -/

/-- the standing hypotheses of the field for one class `(g0; Q0; T0)` -/
abbrev ClassHyp (m x Q : ℕ) (A τ : ℤ) (g0 Q0 T0 : ℕ) : Prop :=
  10200000000 ≤ m ∧ Adm m ∧ 1 ≤ x ∧ x < m ∧ Rel m x (gN m x) Q A τ ∧ Int.gcd (Q : ℤ) A = 1 ∧
    Long (m + 1) x ∧ gN m x = g0 ∧ Q = Q0 ∧ τ.natAbs = T0

/-- Π-part of m for the class (primes dividing 2τ): 2 always, 3 for g ∈ {3, 9}, 7 for g = 7 -/
def piPart (g m : ℕ) : ℕ :=
  2 ^ m.factorization 2 * (if g = 3 ∨ g = 9 then 3 ^ m.factorization 3 else 1) *
    (if g = 7 then 7 ^ m.factorization 7 else 1)

/-- Steps 1–2 for one class: with S the Π-part and H = m/S, either S ≤ 10 and H is prime (Step 2(b)) or
S ≥ 110 and H ≤ H** (Step 2(a) with Proposition L′'s bound `hb`); `hb` is at least the engine threshold
max(2(4u+3)² − 1, 67.5·(4u+1)·Q/g) (962, 577, 2177, 2177, 11201, 16641, 2688, 10560 by class) -/
theorem steps12 {m x Q : ℕ} {A τ : ℤ} {g0 Q0 T0 u hb : ℕ} (hc : (g0, Q0, T0) ∈ ElevenT) (hu : T0 = g0 * u)
    (hbnd : 2 * (4 * u + 3) ^ 2 ≤ hb + 1 ∧ 135 * (4 * u + 1) * Q0 ≤ 2 * g0 * hb)
    (h : ClassHyp m x Q A τ g0 Q0 T0) :
    (piPart g0 m ≤ 10 ∧ (m / piPart g0 m).Prime) ∨ (110 ≤ piPart g0 m ∧ m / piPart g0 m ≤ hb) := by
  sorry

theorem c391 {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 3 1 9) : IsGP 3 m ∨ IsGPow2 3 m := by sorry
theorem c418 {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 4 1 8) : IsGP 4 m ∨ IsGP 8 m ∨ IsPow2 m := by sorry
theorem c4116 {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 4 1 16) : IsGP 4 m := by sorry
theorem c4216 {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 4 2 16) :
    IsGP 4 m ∨ IsGP 8 m ∨ ∃ e H, 4 ≤ e ∧ H % 2 = 1 ∧ H ≤ 2177 ∧ m = 2 ^ e * H := by sorry
theorem c7 {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 7 1 49) : IsGPow2 7 m := by sorry
/-- (8; 1; 64): never (Step 4, both types with D = 1) -/
theorem c8 {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 8 1 64) : False := by sorry
theorem c9odd {m x Q Q0 : ℕ} {A τ : ℤ} (hQ0 : Q0 = 1 ∨ Q0 = 3) (h : ClassHyp m x Q A τ 9 Q0 27) :
    IsGPow2 9 m ∨ Pow3W m 2688 (fun f _ => 3 ≤ f) := by sorry
theorem c9154 {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 9 1 54) :
    Pow3W m 10560 (fun f W => 4 ∣ W ∨ (W % 2 = 1 ∧ 3 ≤ f)) := by sorry
theorem c9227 {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 9 2 27) :
    IsGP 9 m ∨ ∃ e f H, 2 ≤ f ∧ (e, f) ≠ (0, 2) ∧ Nat.Coprime H 6 ∧ H ≤ 2688 ∧ m = 2 ^ e * 3 ^ f * H := by
  sorry
theorem c9254 {m x Q : ℕ} {A τ : ℤ} (h : ClassHyp m x Q A τ 9 2 54) :
    IsGP 9 m ∨ Pow3W m 10560 (fun f W => 4 ∣ W ∨ (W % 2 = 1 ∧ 3 ≤ f)) := by sorry

/-! ## 4. The field -/

theorem c12_43L0_holds : ∀ m x (Q : ℕ) (A τ : ℤ), 10200000000 ≤ m → Adm m → 1 ≤ x → x < m →
    Rel m x (gN m x) Q A τ → Int.gcd (Q : ℤ) A = 1 → (gN m x, Q, τ.natAbs) ∈ ElevenT →
    Long (m + 1) x → TabL (gN m x) Q τ.natAbs m := by
  intro m x Q A τ hm hA h1 hx hR hgcd hE hL
  simp only [ElevenT, List.mem_cons, List.mem_nil_iff, Prod.mk.injEq, or_false] at hE
  unfold TabL
  rcases hE with h | h | h | h | h | h | h | h | h | h | h <;> obtain ⟨hg, hQ, hT⟩ := h
  · exact Or.inl ⟨by simp [hg, hQ, hT], c391 ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩
  · exact Or.inr (Or.inl ⟨by simp [hg, hQ, hT], c418 ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨by simp [hg, hQ, hT], c4116 ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩))
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨by simp [hg, hQ, hT],
      c4216 ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨by simp [hg, hQ, hT],
      c7 ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩))))
  · exact (c8 ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩).elim
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨Or.inl (by simp [hg, hQ, hT]),
      c9odd (Or.inl rfl) ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩)))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨by simp [hg, hQ, hT],
      c9154 ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩))))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨by simp [hg, hQ, hT],
      c9227 ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩)))))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨by simp [hg, hQ, hT],
      c9254 ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩)))))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨Or.inr (by simp [hg, hQ, hT]),
      c9odd (Or.inr rfl) ⟨hm, hA, h1, hx, hR, hgcd, hL, hg, hQ, hT⟩⟩)))))

/-- the field's exact type -/
example : ∀ m x (Q : ℕ) (A τ : ℤ), 10200000000 ≤ m → Adm m → 1 ≤ x → x < m →
    Rel m x (gN m x) Q A τ → Int.gcd (Q : ℤ) A = 1 → (gN m x, Q, τ.natAbs) ∈ ElevenT →
    Long (m + 1) x → TabL (gN m x) Q τ.natAbs m := c12_43L0_holds

end F12S.C43
