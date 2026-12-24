import F12S.C55.Defs
import F12S.C57.Engines
import F12S.C57.Cases48
import F12S.C70.Bridge
import F12S.C43.ExclI

/-!
# C43 S1: `ClassHyp`, `piPart`, Steps 1–2 (owner L0-C)
Split from `F12S/sketch/C43.lean` (DESIGN-ROUND4.md Part 2; files and owners in `F12S/BRIEF-C43.md`).
Statements as in the skeleton. Added import: `F12S.C43.ExclI` (Step 1 is the exclusion X1 `excl_I`).
Route: `s1_core` is Steps 1, 2(a), 2(b) for abstract S, H with X1 as a hypothesis `hex`; `steps12` supplies, per class,
S·H = m, g ∣ S, gcd(H, 2τ) = 1 (`piPart_*`) and `hex` from `excl_I` (`s1_hex`).
-/

namespace F12S.C43
open F12S F12S.C70 F12S.Next F12S.C55 Lumen.Wall

/-! ## 3. The case analysis (XII16 §6, Steps 0–5, eleven classes, `Adm`) -/

/-- the standing hypotheses of the field for one class `(g0; Q0; T0)` -/
abbrev ClassHyp (m x Q : ℕ) (A τ : ℤ) (g0 Q0 T0 : ℕ) : Prop :=
  10200000000 ≤ m ∧ Adm m ∧ 1 ≤ x ∧ x < m ∧ Rel m x (gN m x) Q A τ ∧ Int.gcd (Q : ℤ) A = 1 ∧
    Long (m + 1) x ∧ gN m x = g0 ∧ Q = Q0 ∧ τ.natAbs = T0

/-- Π-part of m for the class (primes dividing 2τ): 2 always, 3 for g ∈ {3, 9}, 7 for g = 7 -/
def piPart (g m : ℕ) : ℕ :=
  2 ^ m.factorization 2 * (if g = 3 ∨ g = 9 then 3 ^ m.factorization 3 else 1) *
    (if g = 7 then 7 ^ m.factorization 7 else 1)

/-! ## piPart facts -/

theorem piPart_dvd (g m : ℕ) : piPart g m ∣ m := by
  have h2 : 2 ^ m.factorization 2 ∣ m := Nat.ordProj_dvd m 2
  have h3 : 3 ^ m.factorization 3 ∣ m := Nat.ordProj_dvd m 3
  have h7 : 7 ^ m.factorization 7 ∣ m := Nat.ordProj_dvd m 7
  have c23 : Nat.Coprime (2 ^ m.factorization 2) (3 ^ m.factorization 3) :=
    Nat.Coprime.pow _ _ (by norm_num)
  have c27 : Nat.Coprime (2 ^ m.factorization 2) (7 ^ m.factorization 7) :=
    Nat.Coprime.pow _ _ (by norm_num)
  have c37 : Nat.Coprime (3 ^ m.factorization 3) (7 ^ m.factorization 7) :=
    Nat.Coprime.pow _ _ (by norm_num)
  unfold piPart
  split_ifs
  · exact Nat.Coprime.mul_dvd_of_dvd_of_dvd (Nat.coprime_mul_iff_left.mpr ⟨c27, c37⟩)
      (Nat.Coprime.mul_dvd_of_dvd_of_dvd c23 h2 h3) h7
  · simpa using Nat.Coprime.mul_dvd_of_dvd_of_dvd c23 h2 h3
  · simpa using Nat.Coprime.mul_dvd_of_dvd_of_dvd c27 h2 h7
  · simpa using h2

theorem piPart_mul (g m : ℕ) : piPart g m * (m / piPart g m) = m := Nat.mul_div_cancel' (piPart_dvd g m)

/-- a prime whose full power sits in the Π-part does not divide the cofactor -/
theorem piPart_ndvd {g m p : ℕ} (hm : m ≠ 0) (hp : p.Prime) (hpd : p ^ m.factorization p ∣ piPart g m) :
    ¬ p ∣ m / piPart g m := by
  intro hd
  apply Nat.pow_succ_factorization_not_dvd hm hp
  rw [pow_succ]
  calc p ^ m.factorization p * p ∣ piPart g m * (m / piPart g m) := mul_dvd_mul hpd hd
    _ = m := piPart_mul g m

theorem pow_dvd_piPart {g m p k : ℕ} (hm : m ≠ 0) (hp : p.Prime) (hk : p ^ k ∣ m)
    (hpd : p ^ m.factorization p ∣ piPart g m) : p ^ k ∣ piPart g m :=
  (pow_dvd_pow p ((hp.pow_dvd_iff_le_factorization hm).mp hk)).trans hpd

theorem two_dvd_piPart (g m : ℕ) : 2 ^ m.factorization 2 ∣ piPart g m := by
  unfold piPart; rw [mul_assoc]; exact dvd_mul_right _ _

theorem three_dvd_piPart {g m : ℕ} (hg : g = 3 ∨ g = 9) : 3 ^ m.factorization 3 ∣ piPart g m := by
  unfold piPart; rw [if_pos hg]; exact (dvd_mul_left _ _).trans (dvd_mul_right _ _)

theorem seven_dvd_piPart {g m : ℕ} (hg : g = 7) : 7 ^ m.factorization 7 ∣ piPart g m := by
  unfold piPart; rw [if_pos hg]; exact dvd_mul_left _ _

/-! ## Steps 1–2 in abstract form -/

theorem s1_ndvd {H n p : ℕ} (hc : Nat.Coprime H n) (hpn : p ∣ n) (hp : 2 ≤ p) : ¬ p ∣ H := by
  intro h
  have := Nat.dvd_gcd h hpn
  rw [hc.gcd_eq_one] at this
  have := Nat.le_of_dvd one_pos this
  omega

theorem s1_arith (σ N X : ℕ) (hσ : 12 ≤ σ) (hN : 4000 ≤ N) (hX : X ≤ 9 * σ) :
    500 * (N + 6 * X) < 49 * (σ * N) := by
  obtain ⟨a, rfl⟩ := Nat.exists_eq_add_of_le hσ
  obtain ⟨b, rfl⟩ := Nat.exists_eq_add_of_le hN
  ring_nf
  nlinarith [Nat.zero_le (a * b)]

theorem s1_arith2 (σ H X : ℕ) (hσ : 11 ≤ σ) (hH : 1000000 ≤ H) (hX : X ≤ 981) :
    500 * (H + 6 * X) < 49 * (σ * H) := by
  nlinarith [Nat.mul_le_mul_right H hσ]

/-- XII16 §6 Steps 1, 2(a), 2(b), with the exclusion B′(i) (`excl_I`) given as `hex` -/
theorem s1_core {m S H g0 u Q0 hb : ℕ} (hm : 10200000000 ≤ m) (hSH : S * H = m) (hgS : g0 ∣ S)
    (hg3 : 3 ≤ g0) (hu1 : 1 ≤ u) (hu8 : u ≤ 8) (_hQ : 1 ≤ Q0) (hcQ : (4 * u + 1) * Q0 ≤ 9 * g0)
    (hcop : Nat.Coprime H (2 * g0 * u))
    (hbnd : 2 * (4 * u + 3) ^ 2 ≤ hb + 1 ∧ 135 * (4 * u + 1) * Q0 ≤ 2 * g0 * hb)
    (hex : ∀ D N₀ : ℕ, m = g0 * D * N₀ → 0 < D → Nat.Coprime N₀ (2 * u) → 2 * (4 * u + 3) ^ 2 ≤ N₀ →
      500 * (N₀ + 6 * (4 * u + 1) * Q0 * D) < 49 * m → False) :
    (S ≤ 10 ∧ H.Prime) ∨ (110 ≤ S ∧ H ≤ hb) := by
  obtain ⟨k, rfl⟩ := hgS
  have hcopu : Nat.Coprime H (2 * u) :=
    Nat.Coprime.coprime_dvd_right ⟨g0, by ring⟩ hcop
  have hk : 0 < k := by
    rcases Nat.eq_zero_or_pos k with h | h
    · subst h; simp at hSH; omega
    · exact h
  have hH : 0 < H := by
    rcases Nat.eq_zero_or_pos H with h | h
    · subst h; simp at hSH; omega
    · exact h
  have hN8 : 2 * (4 * u + 3) ^ 2 ≤ 2450 := by
    have : 4 * u + 3 ≤ 35 := by omega
    nlinarith
  have hgk : 3 ≤ g0 * k := by nlinarith
  have hcQk : (4 * u + 1) * Q0 * k ≤ 9 * g0 * k := Nat.mul_le_mul_right k hcQ
  by_cases hS : 110 ≤ g0 * k
  · right
    refine ⟨hS, ?_⟩
    by_contra hHb
    push_neg at hHb
    apply hex k H (by rw [← hSH]) hk hcopu (by omega)
    rw [← hSH]
    have h1 := Nat.mul_le_mul_right k hbnd.2
    have h2 := Nat.mul_le_mul_right (g0 * k) (show hb + 1 ≤ H by omega)
    have h3 := Nat.mul_le_mul_right H hS
    nlinarith
  · push_neg at hS
    have hHbig : 93577982 ≤ H := by
      have := Nat.mul_le_mul_right H (show g0 * k ≤ 109 by omega)
      omega
    by_cases hS10 : g0 * k ≤ 10
    · by_cases hP : H.Prime
      · exact Or.inl ⟨hS10, hP⟩
      · exfalso
        have hH1 : H ≠ 1 := by omega
        have hp : H.minFac.Prime := Nat.minFac_prime hH1
        obtain ⟨N₀, hN₀⟩ : H.minFac ∣ H := Nat.minFac_dvd H
        set p := H.minFac with hpdef
        have h2H : ¬ 2 ∣ H := s1_ndvd hcopu (dvd_mul_right 2 u) le_rfl
        have hp2 : p ≠ 2 := by
          intro h; apply h2H; rw [← h]; exact Nat.minFac_dvd H
        have hp3 : 3 ≤ p := by have := hp.two_le; omega
        have hN0 : N₀ ≠ 0 := by rintro rfl; simp at hN₀; omega
        have hN1 : N₀ ≠ 1 := by rintro rfl; rw [mul_one] at hN₀; rw [hN₀] at hP; exact hP hp
        have hpN : p ≤ N₀ := Nat.minFac_le_of_dvd (by omega) ⟨p, by rw [hN₀]; ring⟩
        have hH10 : 1020000000 ≤ H := by
          have := Nat.mul_le_mul_right H hS10
          omega
        have hNbig : 4000 ≤ N₀ := by
          by_contra hc
          push_neg at hc
          have : p * N₀ < 4000 * 4000 := by
            calc p * N₀ ≤ N₀ * N₀ := Nat.mul_le_mul_right _ hpN
              _ < 4000 * 4000 := by nlinarith
          omega
        have hσ : 12 ≤ g0 * k * p := by
          by_cases h3 : g0 * k = 3
          · have hk1 : k = 1 := by
              by_contra hk1
              have : 2 ≤ k := by omega
              nlinarith
            subst hk1
            have hg : g0 = 3 := by omega
            subst hg
            have h3H : ¬ 3 ∣ H := s1_ndvd hcop ⟨2 * u, by ring⟩ (by norm_num)
            have hp3' : p ≠ 3 := by
              intro h; apply h3H; rw [← h]; exact Nat.minFac_dvd H
            have hp4 : p ≠ 4 := by intro h; rw [h] at hp; norm_num at hp
            have : 5 ≤ p := by omega
            omega
          · have : 4 ≤ g0 * k := by omega
            nlinarith
        apply hex (k * p) N₀ (by rw [← hSH, hN₀]; ring) (by positivity)
          (Nat.Coprime.coprime_dvd_left ⟨p, by rw [hN₀]; ring⟩ hcopu) (by omega)
        rw [← hSH, hN₀]
        have hcQkp : (4 * u + 1) * Q0 * (k * p) ≤ 9 * (g0 * k * p) := by
          have := Nat.mul_le_mul_right (k * p) hcQ
          calc (4 * u + 1) * Q0 * (k * p) ≤ 9 * g0 * (k * p) := this
            _ = 9 * (g0 * k * p) := by ring
        calc 500 * (N₀ + 6 * (4 * u + 1) * Q0 * (k * p))
            = 500 * (N₀ + 6 * ((4 * u + 1) * Q0 * (k * p))) := by ring
          _ < 49 * ((g0 * k * p) * N₀) := s1_arith _ _ _ hσ hNbig hcQkp
          _ = 49 * (g0 * k * (p * N₀)) := by ring
    · exfalso
      push_neg at hS10
      apply hex k H (by rw [← hSH]) hk hcopu (by omega)
      rw [← hSH]
      have h4 : 9 * g0 * k ≤ 981 := by nlinarith
      calc 500 * (H + 6 * (4 * u + 1) * Q0 * k) = 500 * (H + 6 * ((4 * u + 1) * Q0 * k)) := by ring
        _ < 49 * ((g0 * k) * H) := s1_arith2 _ _ _ (by omega) (by omega) (by omega)

/-! ## Unpacking the class hypotheses -/

/-- the relation with τ = e·g·u -/
theorem s1_rel {m x Q g0 u : ℕ} {A τ : ℤ} (hR : Rel m x (gN m x) Q A τ) (hg : gN m x = g0)
    (hT : τ.natAbs = g0 * u) :
    ∃ e : ℤ, (e = 1 ∨ e = -1) ∧ (Q : ℤ) * (x : ℤ) ^ 3 = (g0 : ℤ) * m * A + e * g0 * u := by
  unfold Rel at hR
  rw [hg] at hR
  rcases Int.natAbs_eq τ with hτ | hτ
  · refine ⟨1, Or.inl rfl, ?_⟩
    rw [hR, hτ, hT]; push_cast; ring
  · refine ⟨-1, Or.inr rfl, ?_⟩
    rw [hR, hτ, hT]; push_cast; ring

theorem s1_gdvd {m x g0 : ℕ} (hg : gN m x = g0) : g0 ∣ m := by
  rw [← hg]; exact Nat.gcd_dvd_left _ _

theorem s1_cop {H p : ℕ} (hp : p.Prime) (h : ¬ p ∣ H) (a : ℕ) : Nat.Coprime H (p ^ a) :=
  Nat.Coprime.pow_right a (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd hp).mpr h))

/-- the exclusion B′(i) packaged for `s1_core` -/
theorem s1_hex {m x Q : ℕ} {A τ : ℤ} {g0 Q0 T0 u : ℕ} (hu : T0 = g0 * u) (hu1 : 1 ≤ u) (hg0 : 0 < g0)
    (hQ1 : 1 ≤ Q0) (h : ClassHyp m x Q A τ g0 Q0 T0) :
    ∀ D N₀ : ℕ, m = g0 * D * N₀ → 0 < D → Nat.Coprime N₀ (2 * u) → 2 * (4 * u + 3) ^ 2 ≤ N₀ →
      500 * (N₀ + 6 * (4 * u + 1) * Q0 * D) < 49 * m → False := by
  obtain ⟨hm, -, h1, hx, hR, -, hL, hg, hQ, hT⟩ := h
  intro D N₀ hmD hD hcop hN hW
  subst hQ
  obtain ⟨e, he, hR'⟩ := s1_rel hR hg (hT.trans hu)
  exact (excl_I m x Q g0 D N₀ u A e (by omega) h1 hx he hQ1 hmD hD hg0 hu1 hR' hcop hN hW) hL

/-- **S1.** Steps 1–2 for one class: with S the Π-part and H = m/S, either S ≤ 10 and H is prime (Step 2(b)) or
S ≥ 110 and H ≤ H** (Step 2(a) with Proposition L′'s bound `hb`); `hb` is at least the engine threshold
max(2(4u+3)² − 1, 67.5·(4u+1)·Q/g) (962, 577, 2177, 2177, 11201, 16641, 2688, 10560 by class) -/
theorem steps12 {m x Q : ℕ} {A τ : ℤ} {g0 Q0 T0 u hb : ℕ} (hc : (g0, Q0, T0) ∈ ElevenT) (hu : T0 = g0 * u)
    (hbnd : 2 * (4 * u + 3) ^ 2 ≤ hb + 1 ∧ 135 * (4 * u + 1) * Q0 ≤ 2 * g0 * hb)
    (h : ClassHyp m x Q A τ g0 Q0 T0) :
    (piPart g0 m ≤ 10 ∧ (m / piPart g0 m).Prime) ∨ (110 ≤ piPart g0 m ∧ m / piPart g0 m ≤ hb) := by
  have hm0 : m ≠ 0 := by have := h.1; omega
  have hgm : g0 ∣ m := s1_gdvd h.2.2.2.2.2.2.2.1
  have h2 : ¬ 2 ∣ m / piPart g0 m := piPart_ndvd hm0 Nat.prime_two (two_dvd_piPart g0 m)
  have hSH := piPart_mul g0 m
  simp only [ElevenT, List.mem_cons, List.mem_nil_iff, Prod.mk.injEq, or_false] at hc
  rcases hc with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ |
    ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
  -- (3; 1; 9)
  · obtain rfl : u = 3 := by omega
    have h3 : ¬ 3 ∣ m / piPart 3 m := piPart_ndvd hm0 Nat.prime_three (three_dvd_piPart (Or.inl rfl))
    refine s1_core h.1 hSH ?_ (by norm_num) (by norm_num) (by norm_num) le_rfl (by norm_num) ?_ hbnd
      (s1_hex rfl (by norm_num) (by norm_num) le_rfl h)
    · simpa using pow_dvd_piPart (k := 1) hm0 Nat.prime_three (by simpa using hgm)
        (three_dvd_piPart (g := 3) (m := m) (Or.inl rfl))
    · rw [show 2 * 3 * 3 = 2 ^ 1 * 3 ^ 2 by norm_num]
      exact Nat.coprime_mul_iff_right.mpr ⟨s1_cop Nat.prime_two h2 1, s1_cop Nat.prime_three h3 2⟩
  -- (4; 1; 8)
  · obtain rfl : u = 2 := by omega
    refine s1_core h.1 hSH ?_ (by norm_num) (by norm_num) (by norm_num) le_rfl (by norm_num) ?_ hbnd
      (s1_hex rfl (by norm_num) (by norm_num) le_rfl h)
    · simpa using pow_dvd_piPart (k := 2) hm0 Nat.prime_two (by simpa using hgm) (two_dvd_piPart 4 m)
    · rw [show 2 * 4 * 2 = 2 ^ 4 by norm_num]; exact s1_cop Nat.prime_two h2 4
  -- (4; 1; 16)
  · obtain rfl : u = 4 := by omega
    refine s1_core h.1 hSH ?_ (by norm_num) (by norm_num) (by norm_num) le_rfl (by norm_num) ?_ hbnd
      (s1_hex rfl (by norm_num) (by norm_num) le_rfl h)
    · simpa using pow_dvd_piPart (k := 2) hm0 Nat.prime_two (by simpa using hgm) (two_dvd_piPart 4 m)
    · rw [show 2 * 4 * 4 = 2 ^ 5 by norm_num]; exact s1_cop Nat.prime_two h2 5
  -- (4; 2; 16)
  · obtain rfl : u = 4 := by omega
    refine s1_core h.1 hSH ?_ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) ?_ hbnd
      (s1_hex rfl (by norm_num) (by norm_num) (by norm_num) h)
    · simpa using pow_dvd_piPart (k := 2) hm0 Nat.prime_two (by simpa using hgm) (two_dvd_piPart 4 m)
    · rw [show 2 * 4 * 4 = 2 ^ 5 by norm_num]; exact s1_cop Nat.prime_two h2 5
  -- (7; 1; 49)
  · obtain rfl : u = 7 := by omega
    have h7 : ¬ 7 ∣ m / piPart 7 m := piPart_ndvd hm0 (by norm_num) (seven_dvd_piPart rfl)
    refine s1_core h.1 hSH ?_ (by norm_num) (by norm_num) (by norm_num) le_rfl (by norm_num) ?_ hbnd
      (s1_hex rfl (by norm_num) (by norm_num) le_rfl h)
    · simpa using pow_dvd_piPart (k := 1) hm0 (by norm_num) (by simpa using hgm)
        (seven_dvd_piPart (g := 7) (m := m) rfl)
    · rw [show 2 * 7 * 7 = 2 ^ 1 * 7 ^ 2 by norm_num]
      exact Nat.coprime_mul_iff_right.mpr ⟨s1_cop Nat.prime_two h2 1, s1_cop (by norm_num) h7 2⟩
  -- (8; 1; 64)
  · obtain rfl : u = 8 := by omega
    refine s1_core h.1 hSH ?_ (by norm_num) (by norm_num) (by norm_num) le_rfl (by norm_num) ?_ hbnd
      (s1_hex rfl (by norm_num) (by norm_num) le_rfl h)
    · simpa using pow_dvd_piPart (k := 3) hm0 Nat.prime_two (by simpa using hgm) (two_dvd_piPart 8 m)
    · rw [show 2 * 8 * 8 = 2 ^ 7 by norm_num]; exact s1_cop Nat.prime_two h2 7
  -- the g = 9 classes
  all_goals
    have hu36 : u = 3 ∨ u = 6 := by omega
    rcases hu36 with rfl | rfl
  all_goals try (exfalso; omega)
  all_goals
    have h3 : ¬ 3 ∣ m / piPart 9 m := piPart_ndvd hm0 Nat.prime_three (three_dvd_piPart (Or.inr rfl))
    refine s1_core h.1 hSH ?_ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) ?_ hbnd
      (s1_hex rfl (by norm_num) (by norm_num) (by norm_num) h)
    · simpa using pow_dvd_piPart (k := 2) hm0 Nat.prime_three (by simpa using hgm)
        (three_dvd_piPart (g := 9) (m := m) (Or.inr rfl))
  all_goals first
    | rw [show 2 * 9 * 3 = 2 ^ 1 * 3 ^ 3 by norm_num]
    | rw [show 2 * 9 * 6 = 2 ^ 2 * 3 ^ 3 by norm_num]
  all_goals exact Nat.coprime_mul_iff_right.mpr ⟨s1_cop Nat.prime_two h2 _, s1_cop Nat.prime_three h3 3⟩

end F12S.C43
