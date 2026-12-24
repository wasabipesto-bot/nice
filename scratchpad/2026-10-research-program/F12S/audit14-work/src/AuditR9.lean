import F12S.Remaining11
import R9M3
import R9A1Master
import R9B2Split
import R9B4Line
import R9C1Fej
import R9C2Alg
import R9C5Tent
import R9D2Arcs
import R9D3Shift
import R9D3Master
import R9F_RoundLedger
import R9F_CasesOK
import R9D3Progs
import R9C6Phase
import R9M3H2
import R9Follow65o

/-! Audit 14 (round 9, phase 2): the auditor's own check file. Written by the auditor; nothing here is a builder's.
Compiled with `-D autoImplicit=false -D relaxedAutoImplicit=false`. -/

set_option autoImplicit false
set_option relaxedAutoImplicit false

/-! ## 1. The field, written out by hand, proved by the bare term -/

theorem audit_c12_62_hand : ∀ m x : ℕ, 10 ^ 9 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → ¬ F12S.Long (m + 1) x :=
  F12S.R9.c12_62_M3

#check F12S.R9.c12_62_M3
#check @F12S.R9.c12_62_M3

/-! ## 2. Assignment into the package's structure, and the reverse read -/

theorem audit_assign (R : F12S.Remaining11) : F12S.Remaining11 := { R with c12_62 := F12S.R9.c12_62_M3 }

theorem audit_reverse (R : F12S.Remaining11) : F12S.R9.Field62 := R.c12_62

theorem audit_field_eq : F12S.R9.Field62 =
    (∀ m x : ℕ, 10 ^ 9 ≤ m → 1 ≤ x → x < m → Nat.Coprime x m → ¬ F12S.Long (m + 1) x) := rfl

/-! ## 3. Follow-on: the narrowed field is implied by the old one (nothing strengthened) and rebuilds it -/

theorem audit_follow_weaker (h : Lumen.UnitPairs.Ordinary) : F12S.R9.Field65oSmall := F12S.R9.small_of_c12_65o h
theorem audit_follow_rebuild (hs : F12S.R9.Field65oSmall) : Lumen.UnitPairs.Ordinary :=
  F12S.R9.c12_65o_of_small F12S.R9.c12_62_M3 hs

/-! ## 4. The 18 frozen statements of `sketch/round9/R9Layer.lean`, `R9Final.lean`, generated from the sketch
text by `audit14-work/gen_audit.py` (opens as in the sketch) -/

namespace F12S.R9
open Real Finset F12S F12S.R8

/-- frozen masterTL -/
example : ∀ {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    (hL : Long (m + 1) x) {a : ℝ} (ha : 0 < a) (ha2 : 1 / ((m : ℝ) + 1) ≤ 1 / 2 - a)
    {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) (harc : w + h < 1 / 10 - 5 / 16000000), ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] ∧ ∃ k₀ : ℤ,
      w * a ^ 2 ≤
        (∑' s : ℤ, if s = 0 then 0 else
          w * Hs a s * Hs a (-s) * fejQ (Tw m) (s * (x : ℝ) ^ 3) (s * (x : ℝ) ^ 3 * (k₀ + 1 / (m : ℝ)))) +
        ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
          ∑' s : ℤ,
            let ξ : ℝ := ij.2 * R / m + s
            |F12S.R6.coef w h ij.2| * Hs a ξ * Hs a (ij.1 - ξ) *
              fejQ (Tw m) ((ξ + ij.1 / m) * (x : ℝ) ^ 3) ((ξ + ij.1 / m) * (x : ℝ) ^ 3 * (k₀ + 1 / (m : ℝ))) :=
  @masterTL

/-- frozen master_agg -/
example : ∀ {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    (hL : Long (m + 1) x) {w h : ℝ} (hh : 0 < h) (hhw : h ≤ w) (harc : w + h < 1 / 10 - 5 / 16000000), ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] ∧
      w * (2 * aTL ^ 2 - Y0TL) ≤
        ∑' ij : ℤ × ℤ, if ij = 0 then 0 else
          |F12S.R6.coef w h ij.2| * Ycoef aTL ij.1 * Lumen.Fejer.rho (Tw m) (F12S.R6.rN m R ij.1 ij.2) :=
  @master_agg

/-- frozen series_U2 -/
example : let x : ℤ → ℝ := fun j => |F12S.R6.coef w2 h2 j|
    (∑' j : ℤ, if j = 0 then 0 else x j) ≤ F12S.R8.S.uU w2 h2 ∧
    (∑' j : ℤ, if j = 0 then 0 else √|(j : ℝ)| * x j) ≤ F12S.R8.S.u1U w2 h2 ∧
    (∑' i : ℤ, if i = 0 then 0 else √|(i : ℝ)| * Ycoef aTL i) ≤ LayerI.C62.KU ∧
    (⨆ j : Icc (1 : ℤ) 16, x j) + 2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), x j) ≤ b05U ∧
    (⨆ j : Icc (1 : ℤ) 16, √|(j : ℝ)| * x j) +
      2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), √|(j : ℝ)| * x j) ≤ b15U :=
  @series_U2

/-- frozen split_TL -/
example : ∀ {m : ℕ} (hm : 1000000000 ≤ m) {R : ℤ} (hR : IsCoprime R (m : ℤ)) {T : ℕ}
    (hT : (m : ℝ) / 20 - 3 ≤ T) {L : ℕ} {n : ℤ} (hL : 1 ≤ L) (hn : n ≠ 0) (hcop : Int.gcd L n = 1)
    (hsm : SmallOn m R L n) (D2 : ℕ) (hD : D2 = 0 ∨ F12S.R6.rN m R L n * max L n.natAbs ≤ D2), let x : ℤ → ℝ := fun j => |F12S.R6.coef w2 h2 j|
    let u : ℝ := ∑' j : ℤ, if j = 0 then 0 else x j
    let D1 : ℝ := ∑' j : ℤ, if j = 0 then 0 else √|(j : ℝ)| * x j
    let K : ℝ := ∑' i : ℤ, if i = 0 then 0 else √|(i : ℝ)| * Ycoef aTL i
    let b0 : ℝ := (⨆ j : Icc (1 : ℤ) 16, x j) + 2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), x j)
    let b1 : ℝ := (⨆ j : Icc (1 : ℤ) 16, √|(j : ℝ)| * x j) +
      2 * ∑' b : ℕ, (⨆ j : Icc ((17 : ℤ) + 32 * b) (48 + 32 * b), √|(j : ℝ)| * x j)
    (∑' ij : ℤ × ℤ, if ij = 0 then 0 else x ij.2 * Ycoef aTL ij.1 * Lumen.Fejer.rho T (F12S.R6.rN m R ij.1 ij.2)) ≤
      C2 u D1 K + (if D2 = 0 then W5 u K b0 b1 else min (W5 u K b0 b1) (W6 D2 u D1 K)) +
      (2 / √(F12S.R6.rN m R L n : ℝ)) * ∑' k : ℕ,
        √(Nat.gcd (k + 1) (F12S.R6.rN m R L n) : ℝ) * x ((k + 1) * n) * Ycoef aTL ((k + 1) * L) :=
  @split_TL

/-- frozen round_caps -/
example : ∀ (rd : Round62) (hOK : rd.OK) {L N r : ℕ} (hL : 1 ≤ L) (hN : 1 ≤ N) (hcop : Nat.Coprime L N)
    (hr : 1 ≤ r)
    (hμ : (rd.mu : ℝ) ≤ (2 / √(r : ℝ)) * ∑' k : ℕ,
      √(Nat.gcd (k + 1) r : ℝ) * |F12S.R6.coef w2 h2 ((k + 1) * N : ℕ)| * Ycoef aTL ((k + 1) * L : ℕ)), r ≤ capOf rd L N :=
  @round_caps

/-- frozen short_line -/
example : ∀ {rounds : List Round62} (hok : ∀ rd ∈ rounds, rd.OK) (hne : rounds ≠ [])
    (hfirst : ∃ rd ∈ rounds.head?, rd.D2 = 0)
    (hlink : ∀ k, (hk : k + 1 < rounds.length) →
      (rounds.get ⟨k + 1, hk⟩).D2 = nextD2 (rounds.get ⟨k, by omega⟩))
    {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    (hL : Long (m + 1) x), ∃ R : ℤ, R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)] ∧ ∃ (L : ℕ) (n : ℤ), 1 ≤ L ∧ n ≠ 0 ∧ Int.gcd L n = 1 ∧
      SmallOn m R L n ∧ ∀ rd ∈ rounds.getLast?, F12S.R6.rN m R L n ≤ capOf rd L n.natAbs :=
  @short_line

/-- frozen fej_alias -/
example : ∀ {T d : ℕ} (hT : 1 ≤ T) (hd : 1 ≤ d) {A : ℤ} (hA : Int.gcd A d = 1) (β : ℝ)
    (hδ : 0 < |(d : ℝ) * β + (if d % 2 = 0 then 1 / 2 else 0) - round ((d : ℝ) * β + (if d % 2 = 0 then 1 / 2 else 0))|), fejQ T ((A : ℝ) / d) β ≤
      (1 / √(d : ℝ)) * (d : ℝ) ^ 2 /
        (4 * (T : ℝ) ^ 2 * |(d : ℝ) * β + (if d % 2 = 0 then 1 / 2 else 0) -
          round ((d : ℝ) * β + (if d % 2 = 0 then 1 / 2 else 0))| ^ 2) :=
  @fej_alias

/-- frozen elim9 -/
example : ∀ {m r : ℕ} {L x y t n : ℤ} (hdiv : (m : ℤ) ∣ r * (L * x ^ 2 + n))
    (ht : t ≡ y * x ^ 3 [ZMOD (m : ℤ)]), (m : ℤ) ∣ r * (L ^ 3 * t ^ 2 + n ^ 3 * y ^ 2) :=
  @elim9

/-- frozen zero9 -/
example : ∀ {L : ℕ} {n t y : ℤ} (hL : 1 ≤ L) (hL2 : L ≤ 2) 
    (hn : n ≠ 0) 
    (hcop : Int.gcd L n = 1) (hy : y ≠ 0) (h0 : (L : ℤ) ^ 3 * t ^ 2 + n ^ 3 * y ^ 2 = 0), L = 1 ∧ ∃ c : ℕ, 1 ≤ c ∧ n = -((c : ℤ) ^ 2) ∧ (t = (c : ℤ) ^ 3 * y ∨ t = -((c : ℤ) ^ 3 * y)) :=
  @zero9

/-- frozen recover -/
example : ∀ {m r : ℕ} {x Z y : ℤ} (hco : IsCoprime x (m : ℤ)) (h1 : (m : ℤ) ∣ r * (x ^ 2 - Z ^ 2))
    (h2 : (m : ℤ) ∣ y * (x ^ 3 - Z ^ 3)), (m : ℤ) ∣ (Nat.lcm r y.natAbs : ℤ) * (x - Z) :=
  @recover

/-- frozen tent_shift -/
example : ∀ {m k L : ℕ} (hm : 1000000000 ≤ m) (t : ℝ), Hs aTL (t - (k * L : ℝ) / m) * Hs aTL ((k * L : ℝ) - t + (k * L : ℝ) / m) ≤
      LayerI.H1 t * LayerI.H1 ((k * L : ℝ) - t) + (1 + 53 / 100 * (k : ℝ) * L) / 1000000000 :=
  @tent_shift

/-- frozen phase_main -/
example : ∀ {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m)
    (hL : Long (m + 1) x) (hS : ¬ Small4 m x) {R : ℤ} (hR : R * (x : ℤ) ^ 2 ≡ 1 [ZMOD (m : ℤ)])
    {L : ℕ} {n : ℤ} (hL1 : 1 ≤ L) (hn : n ≠ 0) (hcop : Int.gcd L n = 1) (hsm : SmallOn m R L n)
    (hLN : (L = 1 ∧ n.natAbs ≤ 9) ∨ (L = 2 ∧ n.natAbs = 1)), let r := F12S.R6.rN m R L n
    let u₀ : ℕ := ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (r : ℤ)).toNat
    ∃ uR D1R KR : ℝ, 0 ≤ uR ∧ uR ≤ LayerI.C62.uU ∧ 0 ≤ D1R ∧ D1R ≤ LayerI.C62.D1U ∧ 0 ≤ KR ∧
      KR ≤ LayerI.C62.KU ∧
      LayerI.C62.wR * LayerI.C62.aR ^ 2 ≤ LayerI.C62.lhs62 L n.natAbs r u₀ uR D1R KR :=
  @phase_main

/-- frozen u0_coprime -/
example : ∀ {m : ℕ} (hm : 1 ≤ m) (R : ℤ) {L : ℕ} {n : ℤ}, let r := F12S.R6.rN m R L n
    let u₀ : ℕ := ((((L : ℤ) + n * R) / Int.gcd (m : ℤ) ((L : ℤ) + n * R)) % (r : ℤ)).toNat
    1 ≤ r ∧ u₀ < r ∧ Nat.Coprime u₀ r :=
  @u0_coprime

/-- frozen lemmaT -/
example : ∀ {m : ℕ} (hm : 71 ≤ m), ¬ Long (m + 1) 1 ∧ ¬ Long (m + 1) (m - 1) :=
  @lemmaT

/-- frozen unit_arcs -/
example : ∀ {m h N a x : ℕ} {Z : ℤ} (hh : 2 ≤ h) (hmN : m = h * N) (hsize : 2048 * (h ^ 2 + 2) ^ 2 ≤ m)
    (ha1 : 1 ≤ a) (hah : a < h) (hcop : Nat.Coprime a h) (hZ : Z = 1 ∨ Z = -1)
    (hx : (x : ℤ) = Z + a * N) (hxm : x < m) (hco : Nat.Coprime x m), ¬ Long (m + 1) x :=
  @unit_arcs

/-- frozen two_shift -/
example : ∀ {progs : List Prog62} (hok : ∀ t ∈ progs, t.OK) (hall : ∀ Q, 1 ≤ Q → Q ≤ 8 → ∃ t ∈ progs, t.Q = Q)
    {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m) {Z : ℤ}
    (hZ : Z = 2 ∨ Z = -2) (hH : HZ m x Z ≤ 8), ¬ Long (m + 1) x :=
  @two_shift

/-- frozen small4_not_long -/
example : ∀ {progs : List Prog62} (hok : ∀ t ∈ progs, t.OK)
    (hall : ∀ Q, 1 ≤ Q → Q ≤ 8 → ∃ t ∈ progs, t.Q = Q)
    {m x : ℕ} (hm : 1000000000 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hco : Nat.Coprime x m) (hS : Small4 m x), ¬ Long (m + 1) x :=
  @small4_not_long

/-- frozen c12_62_of_ledger -/
example : ∀ {rounds : List Round62} {cases : List (ℕ × ℕ × ℕ × ℕ)} {progs : List Prog62}
    (hL : Ledger62 rounds cases progs), Field62 :=
  @c12_62_of_ledger

end F12S.R9

/-! ## 5. Axioms -/

#print axioms F12S.R9.c12_62_M3
#print axioms audit_c12_62_hand
#print axioms audit_assign
#print axioms audit_follow_weaker
#print axioms audit_follow_rebuild
#print axioms F12S.R9.c12_62_of_ledger
#print axioms F12S.R9.ledger62
#print axioms F12S.R9.phase_main
#print axioms F12S.R9.two_shift
#print axioms F12S.R9.short_line
#print axioms F12S.R9.round_caps
#print axioms F12S.R9.split_TL
#print axioms F12S.R9.series_U2
#print axioms F12S.R9.masterTL
#print axioms F12S.R9.master_agg
#print axioms F12S.R9.fej_alias
#print axioms F12S.R9.tent_shift
#print axioms F12S.R9.unit_arcs
#print axioms F12S.R9.lemmaT
#print axioms F12S.R9.u0_coprime
#print axioms F12S.R9.l6_cases_ok
#print axioms F12S.R9.l9_rounds_ok
#print axioms F12S.R9.P62.progs_ok
#print axioms F12S.R6.l10_master_gen9
#print axioms F12S.R9.c12_65o_of_small
#print axioms F12S.R9.small_of_c12_65o
