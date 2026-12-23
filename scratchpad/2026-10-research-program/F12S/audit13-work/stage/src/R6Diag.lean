import R6Arith
import R6LedgerDefs

/-!
# Round 6, leg 13 (builder C): the diagonals of PG §5

I1 `diag_h` (frozen statement of `sketch/round6/R6Ledger.lean`), the bodies of `Leaf.check` and `Cover`
(the three certificate inequalities of PG §5 in cleared integer form, ported from the referee's own
`contrib-checks/pr102/A/cert.c`, function `ok`; the case enumeration of its `main`), and the lemmas a consumer
needs. No `sorry`.
-/

set_option linter.unusedVariables false

namespace F12S.R6

open F12S

/-! ## I1 -/

private theorem d_dvd16 {m x : ℕ} (hg : gN m x = 4) : Nat.gcd m (x ^ 3) ∣ 16 := by
  have h1 : Nat.gcd m (x ^ 2 * x) ∣ Nat.gcd m (x ^ 2) * Nat.gcd m x := gcd_mul_dvd_mul_gcd m _ _
  have h2 : Nat.gcd m x ∣ Nat.gcd m (x ^ 2) :=
    Nat.gcd_dvd_gcd_of_dvd_right _ (dvd_pow_self x (by norm_num))
  unfold gN at hg
  rw [hg] at h1 h2
  rw [show x ^ 3 = x ^ 2 * x by ring]
  exact h1.trans (by simpa using Nat.mul_dvd_mul_left 4 h2)

private theorem odd_div288 (n : ℕ) (hb : n ∣ 288) (h3 : 3 ∣ n) (hodd : ¬ 2 ∣ n) : n = 3 ∨ n = 9 := by
  have hle : n ≤ 288 := Nat.le_of_dvd (by norm_num) hb
  interval_cases n <;> omega

theorem diag_h {m x Q : ℕ} {A u R : ℤ} (hm : 16000000 ≤ m) (hA : Adm m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hg : gN m x = 4) (hQ : Q = 3 ∨ Q = 4)
    (hrel : (Q : ℤ) * (x : ℤ) ^ 3 = 4 * ((m : ℤ) * A + u)) (hco : Int.gcd (Q : ℤ) A = 1)
    (hu : u = 2 * Q ∨ u = -(2 * Q)) (hR : R * (x : ℤ) ^ 2 ≡ 4 [ZMOD (m : ℤ)])
    (hr : rN (ZN m Q x) R 1 (-1) ≤ 2) :
    let z : ℤ := u / Q
    let hh : ℕ := m / Int.gcd (m : ℤ) ((x : ℤ) - z)
    (Q = 3 → (hh = 3 ∨ hh = 9)) ∧ (Q = 4 → hh = 4) := by
  intro z hh
  have hm0 : 0 < m := by omega
  have hQpos : 0 < Q := by rcases hQ with rfl | rfl <;> norm_num
  have hQ0 : (Q : ℤ) ≠ 0 := by exact_mod_cast hQpos.ne'
  -- z = ±2 and u = Q z
  have hzu : u = (Q : ℤ) * z := by
    show u = (Q : ℤ) * (u / Q)
    rcases hu with rfl | rfl
    · rw [show (2 : ℤ) * Q = Q * 2 by ring, Int.mul_ediv_cancel_left _ hQ0]
    · rw [show -((2 : ℤ) * Q) = Q * (-2) by ring, Int.mul_ediv_cancel_left _ hQ0]
  have hz : z = 2 ∨ z = -2 := by
    rcases hu with h | h
    · left; have := hzu; rw [h] at this; exact (mul_left_cancel₀ hQ0 (by linarith)).symm
    · right; have := hzu; rw [h] at this; exact (mul_left_cancel₀ hQ0 (by linarith)).symm
  have hz2 : z ^ 2 = 4 := by rcases hz with h | h <;> rw [h] <;> norm_num
  -- x even
  have h4m : 4 ∣ m := hg ▸ Nat.gcd_dvd_left m (x ^ 2)
  have h4x : 4 ∣ x ^ 2 := hg ▸ Nat.gcd_dvd_right m (x ^ 2)
  have h2x : 2 ∣ x := Nat.prime_two.dvd_of_dvd_pow (dvd_trans ⟨2, rfl⟩ h4x)
  obtain ⟨y, hy⟩ := h2x
  have hxy : (x : ℤ) = 2 * y := by exact_mod_cast hy
  -- the relation Q(2y³ − z) = mA
  have hrel2 : (Q : ℤ) * (2 * (y : ℤ) ^ 3 - z) = (m : ℤ) * A := by
    have : (Q : ℤ) * (8 * (y : ℤ) ^ 3) = 4 * ((m : ℤ) * A + (Q : ℤ) * z) := by
      rw [← hzu, ← hrel, hxy]; ring
    linarith
  -- Q ∣ m
  have hcopQA : IsCoprime (Q : ℤ) A := Int.isCoprime_iff_gcd_eq_one.mpr hco
  have hQm : (Q : ℤ) ∣ m := by
    rcases hQ with rfl | rfl
    · have h1 : (3 : ℤ) ∣ (m : ℤ) * A := ⟨_, by push_cast at hrel2; exact hrel2.symm⟩
      have h2 : ((3 : ℕ) : ℤ) ∣ (m : ℤ) * A := by exact_mod_cast h1
      exact_mod_cast hcopQA.dvd_of_dvd_mul_right h2
    · exact_mod_cast h4m
  -- e and Z
  set e := eN m Q x with he
  set Z := ZN m Q x with hZ
  have hZe : Z * e = m := Z_mul_e
  have hZpos : 0 < Z := Z_pos hm0
  have hQe : Q ∣ e := Nat.dvd_gcd (by exact_mod_cast hQm)
    (dvd_mul_of_dvd_left (dvd_pow_self Q (by norm_num)) _)
  have h4e : 4 ∣ e := hg ▸ g_dvd_e m Q x
  -- H₀ = gcd(Z, 1 − R)
  set H := Int.gcd (Z : ℤ) (1 + -1 * R) with hH
  have hHZ : (H : ℤ) ∣ (Z : ℤ) := Int.gcd_dvd_left _ _
  have hHR : (H : ℤ) ∣ 1 + -1 * R := Int.gcd_dvd_right _ _
  have hHpos : 0 < H := Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast hZpos.ne')
  obtain ⟨r, hZr⟩ := hHZ
  have hr' : (rN Z R 1 (-1) : ℤ) = r := by
    unfold rN
    rw [← hH]
    have hHn : (H : ℤ) ≠ 0 := by exact_mod_cast hHpos.ne'
    have : Z / H = r.toNat := by
      have hZn : (Z : ℤ) = H * r := hZr
      have hr0 : 0 ≤ r := by
        by_contra hneg; push Not at hneg
        have : (H : ℤ) * r < 0 := mul_neg_of_pos_of_neg (by exact_mod_cast hHpos) hneg
        omega
      have : Z = H * r.toNat := by
        have := hZn; rw [← Int.toNat_of_nonneg hr0] at this; exact_mod_cast this
      rw [this, Nat.mul_div_cancel_left _ hHpos]
    rw [this]
    have hr0 : 0 ≤ r := by
      by_contra hneg; push Not at hneg
      have : (H : ℤ) * r < 0 := mul_neg_of_pos_of_neg (by exact_mod_cast hHpos) hneg
      have : (0 : ℤ) < Z := by exact_mod_cast hZpos
      omega
    exact Int.toNat_of_nonneg hr0
  have hr2 : r ≤ 2 := by have := hr; rw [← hr'] at *; exact_mod_cast hr
  -- m = H·r·e; Q H ∣ m; 4 H ∣ m
  have hmHre : (m : ℤ) = H * r * e := by rw [← hZr]; exact_mod_cast hZe.symm
  obtain ⟨eQ, heQ⟩ := hQe
  obtain ⟨e4, he4⟩ := h4e
  have hQH : (Q : ℤ) * H ∣ m := ⟨r * eQ, by rw [hmHre, heQ]; push_cast; ring⟩
  have h4H : (4 : ℤ) * H ∣ m := ⟨r * e4, by rw [hmHre, he4]; push_cast; ring⟩
  -- H ∣ y² − 1
  have hY : (H : ℤ) ∣ (y : ℤ) ^ 2 - 1 := by
    have h1 : (m : ℤ) ∣ R * (x : ℤ) ^ 2 - 4 := Int.ModEq.dvd hR.symm
    have h2 : (4 : ℤ) * H ∣ 4 * (R * (y : ℤ) ^ 2 - 1) := by
      have := h4H.trans h1; rw [hxy] at this; convert this using 1; ring
    have h3 : (H : ℤ) ∣ R * (y : ℤ) ^ 2 - 1 := (mul_dvd_mul_iff_left (by norm_num)).mp h2
    have h4 := dvd_add h3 (dvd_mul_of_dvd_left hHR ((y : ℤ) ^ 2))
    convert h4 using 1; ring
  -- H ∣ x − z
  have hxz : (H : ℤ) ∣ (x : ℤ) - z := by
    have h1 : (Q : ℤ) * H ∣ (Q : ℤ) * (2 * (y : ℤ) ^ 3 - z) := by
      rw [hrel2]; exact hQH.trans (dvd_mul_right _ _)
    have h2 : (H : ℤ) ∣ 2 * (y : ℤ) ^ 3 - z := (mul_dvd_mul_iff_left hQ0).mp h1
    have h3 := dvd_sub h2 (dvd_mul_of_dvd_right hY (2 * (y : ℤ)))
    rw [hxy]; convert h3 using 1; ring
  -- G = gcd(m, x − z), m = hh·G, x − z = G·s, gcd(hh, s) = 1
  set G := Int.gcd (m : ℤ) ((x : ℤ) - z) with hG
  have hGpos : 0 < G := Int.gcd_pos_of_ne_zero_left _ (by exact_mod_cast hm0.ne')
  have hGm : (G : ℤ) ∣ m := Int.gcd_dvd_left _ _
  have hGs : (G : ℤ) ∣ (x : ℤ) - z := Int.gcd_dvd_right _ _
  have hhh : (hh : ℤ) = (m : ℤ) / G := by
    show ((m / G : ℕ) : ℤ) = _
    push_cast; rfl
  have hmhG : (m : ℤ) = hh * G := by rw [hhh, Int.ediv_mul_cancel hGm]
  obtain ⟨s, hs⟩ := hGs
  have hcop : Int.gcd ((m : ℤ) / G) (((x : ℤ) - z) / G) = 1 :=
    Int.gcd_div_gcd_div_gcd (by exact_mod_cast hGpos)
  have hG0 : (G : ℤ) ≠ 0 := by exact_mod_cast hGpos.ne'
  have hsdiv : ((x : ℤ) - z) / G = s := by rw [hs, Int.mul_ediv_cancel_left _ hG0]
  rw [← hhh, hsdiv] at hcop
  have hcop' : IsCoprime (hh : ℤ) s := Int.isCoprime_iff_gcd_eq_one.mpr hcop
  -- the quadratic factor
  set q : ℤ := (y : ℤ) ^ 2 + (z / 2) * y + 1 with hq
  have hfac : 2 * (y : ℤ) ^ 3 - z = ((x : ℤ) - z) * q := by
    rw [hxy, hq]; rcases hz with h | h <;> rw [h] <;> norm_num <;> ring
  have hqodd : ¬ (2 : ℤ) ∣ q := by
    intro h2
    rcases hz with h | h
    · obtain ⟨k, hk⟩ := Int.even_mul_succ_self (y : ℤ)
      have h' : q = (y : ℤ) * (y + 1) + 1 := by
        rw [hq, h, show (2 : ℤ) / 2 = 1 by norm_num]; ring
      rw [h', hk] at h2; omega
    · obtain ⟨k, hk⟩ := Int.even_mul_succ_self ((y : ℤ) - 1)
      have h' : q = ((y : ℤ) - 1) * ((y - 1) + 1) + 1 := by
        rw [hq, h, show (-2 : ℤ) / 2 = -1 by norm_num]; ring
      rw [h', hk] at h2; omega
  -- Q s q = hh A
  have hQsq : (Q : ℤ) * s * q = hh * A := by
    have := hrel2; rw [hfac, hs, hmhG] at this
    have h' : (G : ℤ) * ((Q : ℤ) * s * q) = G * (hh * A) := by linarith
    exact mul_left_cancel₀ hG0 h'
  have hhQq : (hh : ℤ) ∣ (Q : ℤ) * q := by
    have h1 : (hh : ℤ) ∣ s * ((Q : ℤ) * q) := ⟨A, by rw [← hQsq]; ring⟩
    exact hcop'.dvd_of_dvd_mul_left h1
  have hQhh : (Q : ℤ) ∣ hh := by
    have h1 : (Q : ℤ) ∣ hh * A := ⟨s * q, by rw [← hQsq]; ring⟩
    exact hcopQA.dvd_of_dvd_mul_right h1
  -- hh ∣ r·e ∣ 2·16·Q²
  obtain ⟨G', hG'⟩ := Int.dvd_gcd (show (H : ℤ) ∣ m from ⟨r * e, by rw [hmHre]; ring⟩) hxz
  have hhre : (hh : ℤ) ∣ r * e := by
    have : (hh : ℤ) * (H * G') = H * r * e := by
      have hGG : (G : ℤ) = (H : ℤ) * G' := by exact_mod_cast hG'
      rw [← hmHre, hmhG, hGG]
    refine ⟨G', mul_left_cancel₀ (show (H : ℤ) ≠ 0 by exact_mod_cast hHpos.ne') ?_⟩
    linarith
  have hed : e ∣ Q ^ 2 * 16 := by
    have h1 : e ∣ Nat.gcd m (Q ^ 2) * Nat.gcd m (x ^ 3) := gcd_mul_dvd_mul_gcd m _ _
    exact h1.trans (Nat.mul_dvd_mul (Nat.gcd_dvd_right _ _) (d_dvd16 hg))
  have hr1 : 0 < r := by
    rcases lt_or_ge 0 r with h | h
    · exact h
    · exfalso
      have : (Z : ℤ) ≤ 0 := by rw [hZr]; nlinarith [show (0 : ℤ) < H by exact_mod_cast hHpos]
      have : (0 : ℤ) < Z := by exact_mod_cast hZpos
      omega
  have hhb : (hh : ℤ) ∣ 2 * (Q ^ 2 * 16) := by
    have hr12 : r ∣ 2 := by
      rcases (show r = 1 ∨ r = 2 by omega) with h | h <;> rw [h] <;> norm_num
    exact hhre.trans (mul_dvd_mul hr12 (by exact_mod_cast hed))
  have hhpos : 0 < hh := by
    show 0 < m / G
    exact Nat.div_pos (Nat.le_of_dvd hm0 (by exact_mod_cast hGm)) hGpos
  constructor
  · intro h3; subst h3
    have hb : hh ∣ 288 := by exact_mod_cast hhb
    have h3 : 3 ∣ hh := by exact_mod_cast hQhh
    have hodd : ¬ 2 ∣ hh := by
      intro h2
      have h2' : (2 : ℤ) ∣ 3 * q := (show (2 : ℤ) ∣ hh by exact_mod_cast h2).trans (by exact_mod_cast hhQq)
      exact hqodd ((Int.Prime.dvd_mul' (by norm_num) h2').resolve_left (by norm_num))
    exact odd_div288 hh hb h3 hodd
  · intro h4; subst h4
    have hb : hh ∣ 2 ^ 9 := by exact_mod_cast hhb
    obtain ⟨k, hk9, hk⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp hb
    have h4 : 4 ∣ hh := by exact_mod_cast hQhh
    have hcq : IsCoprime (hh : ℤ) q := by
      rw [hk]; push_cast
      exact (Int.prime_two.irreducible.coprime_iff_not_dvd.mpr hqodd).pow_left
    have h44 : (hh : ℤ) ∣ 4 := hcq.dvd_of_dvd_mul_right (by simpa [mul_comm] using hhQq)
    have : hh ∣ 4 := by exact_mod_cast h44
    exact Nat.dvd_antisymm this h4

/-! ## The certificate of PG §5 (port of the referee's `cert.c`, functions `ok` and `main`) -/

/-- `M = 16·10⁶` and `S = 2²⁴` as integers -/
def cM : ℤ := 16000000
def cS : ℤ := 16777216

/-- the step `Q` of the diagonal with lift `h`: 4 at `h = 4`, 3 otherwise -/
def qOf (h : ℕ) : ℤ := if h = 4 then 4 else 3

/-- the residue data of a case: `x₀ = z + a·n`, `c = 2za + a²n`, `ψ = 3za² + a³n`, `E′ = 12a + nψ`, `Y = x₀²/4` -/
def cx0 (n a : ℕ) (z : ℤ) : ℤ := z + a * n
def cc0 (n a : ℕ) (z : ℤ) : ℤ := 2 * z * a + a * a * n
def cpsi (n a : ℕ) (z : ℤ) : ℤ := 3 * z * a * a + a * a * a * n
def cE (n a : ℕ) (z : ℤ) : ℤ := 12 * a + n * cpsi n a z
def cY (n a : ℕ) (z : ℤ) : ℤ := cx0 n a z * cx0 n a z / 4

/-- the case filter of `cert.c` `main`: `h ∈ {3, 4, 9}`, `n < 4h³`, `0 < a < h` coprime to `h`, `z = ±2`, `B < h`,
`4 ∣ hn`, `x₀` even, `gcd(hn/4, Y, h) = 1`, `A = QE′/(4h)` integral and prime to `Q`, `h ∣ BY + c` -/
def caseOK (h n a : ℕ) (z : ℤ) (B : ℕ) : Bool :=
  (h == 3 || h == 4 || h == 9) && decide (n < 4 * h ^ 3) && decide (0 < a) && decide (a < h) &&
  (Nat.gcd a h == 1) && (z == 2 || z == -2) && decide (B < h) && ((h * n) % 4 == 0) &&
  (cx0 n a z % 2 == 0) && (Int.gcd (Int.gcd ((h * n / 4 : ℕ) : ℤ) (cY n a z)) h == 1) &&
  ((qOf h * cE n a z) % (4 * h) == 0) && (Int.gcd (qOf h * cE n a z / (4 * h)) (qOf h) == 1) &&
  ((B * cY n a z + cc0 n a z) % h == 0)

/-- the three certificate inequalities of PG §5 for index `j` on `λ·M·S ∈ [lo, hi]`, cleared by `2MSh³`
(`cert.c` `ok`, verbatim in meaning; the residues are reduced as there) -/
def okCert (h n a : ℕ) (z ε : ℤ) (B lo hi j : ℕ) : Bool :=
  let hz : ℤ := h
  let h2 := hz * hz
  let h3 := h2 * hz
  let k : ℤ := ε * j
  let K : ℤ := k * (k - 1) / 2
  let c := cc0 n a z
  let psi := cpsi n a z
  let E := cE n a z
  let X4 : ℤ := (cx0 n a z ^ 3 / 4) % hz
  let P : ℤ := (hz * E * k + psi - ε * c * hz) % (4 * h3)
  let v : ℤ := (P + 2 * h2) % (4 * h2) - 2 * h2
  let Jh : ℤ := (X4 * (K % hz) + (P - v) / (4 * h2)) % hz
  let V : ℤ := (h2 * E * K + hz * psi * k + (a : ℤ) ^ 3 + ε * c * h2) % h3
  let Ap : ℤ := (V - ε * (c * h2 + (a : ℤ) ^ 2 * hz) + (B : ℤ) * Jh * h2) % h3
  let TwoMS : ℤ := 2 * cM * cS
  let W : ℤ := h3 * TwoMS
  let chg : ℤ := h3 * z ^ 3 * K * ((lo : ℤ) + hi)
  let Z1 : ℤ := (V * TwoMS + chg) % W
  let Z2 : ℤ := Z1 + v * hz * TwoMS
  let Z3 : ℤ := (Ap * TwoMS + chg) % W
  let err : ℤ := h3 * (8 * K * ((hi : ℤ) - lo) + 2 * cS * (12 * j + 12))
  let unit : ℤ := h3 * 2 * cS
  let b1 := err + unit
  let b2 := err + unit * (8 * j + 18)
  let b3 := err + unit * 48
  decide (b1 < Z1) && decide (b1 < W - Z1) && decide (b2 < Z2) && decide (b2 < W - Z2) &&
    decide (b3 < Z3) && decide (5 * (Z3 + b3) < 2 * W)

/-- the body of `Leaf.check`: the case filter, `ε = ±1`, `2 ≤ j ≤ 50000`, `lo ≤ hi`, and the three inequalities -/
def Leaf.check (L : Leaf) : Bool :=
  caseOK L.h L.Nres L.a L.z L.B && (L.ε == 1 || L.ε == -1) && decide (2 ≤ L.j) && decide (L.j ≤ 50000) &&
    decide (L.lo ≤ L.hi) && okCert L.h L.Nres L.a L.z L.ε L.B L.lo L.hi L.j

/-! ## Coverage -/

/-- the key of a case: `(h, n, a, z, B, ε)` -/
abbrev Key := ℕ × ℕ × ℕ × ℤ × ℕ × ℤ

def Leaf.key (L : Leaf) : Key := (L.h, L.Nres, L.a, L.z, L.B, L.ε)

/-- `⌊MS/10⁹⌋` and `S` -/
def lo0 : ℕ := 268435
def sTop : ℕ := 16777216

/-- the cases of one block `(h, z, a)`, in the order `n`, `B`, `ε ∈ [−1, 1]` (as `cert.c`) -/
def caseBlock (h : ℕ) (z : ℤ) (a : ℕ) : List Key :=
  (List.range (4 * h ^ 3)).flatMap fun n => (List.range h).flatMap fun B =>
    if caseOK h n a z B then [(h, n, a, z, B, -1), (h, n, a, z, B, 1)] else []

/-- all cases, blocks in the order `h ∈ [3, 4, 9]`, `z ∈ [−2, 2]`, `a` ascending -/
def cases69 : List Key :=
  [3, 4, 9].flatMap fun h => [(-2 : ℤ), 2].flatMap fun z => (List.range h).flatMap fun a => caseBlock h z a

/-- consume the leaves of one case: consecutive, same key, the first starting at or below `cur`, each starting at
or below the previous end, the last ending at or above `S`; returns the remaining leaves -/
def chainFrom (k : Key) (cur : ℕ) : List Leaf → Option (List Leaf)
  | [] => none
  | L :: rest =>
    if L.key = k ∧ L.lo ≤ cur then (if sTop ≤ L.hi then some rest else chainFrom k L.hi rest) else none

def coverChain : List Key → List Leaf → Bool
  | [], _ => true
  | k :: ks, ls => match chainFrom k lo0 ls with
    | some rest => coverChain ks rest
    | none => false

/-- the blocks `(h, z, a)` of `cases69`, in order -/
def blocks69 : List (ℕ × ℤ × ℕ) :=
  [3, 4, 9].flatMap fun h => [(-2 : ℤ), 2].flatMap fun z => (List.range h).map fun a => (h, z, a)

def Leaf.blk (L : Leaf) : ℕ × ℤ × ℕ := (L.h, L.z, L.a)

/-- the body of `Cover`: every leaf checks, and in every block `(h, z, a)` the leaves of that block cover every case
of the block on `[⌊MS/10⁹⌋, S]`, in order (one `decide +kernel` per block is possible) -/
def Cover (leaves : List Leaf) : Prop :=
  leaves.all Leaf.check = true ∧
    ∀ b ∈ blocks69, coverChain (caseBlock b.1 b.2.1 b.2.2) (leaves.filter (fun L => L.blk == b)) = true

theorem chainFrom_sound {k : Key} : ∀ {cur : ℕ} {ls rest : List Leaf}, chainFrom k cur ls = some rest →
    ∀ t : ℝ, (cur : ℝ) ≤ t → t ≤ sTop → ∃ L ∈ ls, L.key = k ∧ (L.lo : ℝ) ≤ t ∧ t ≤ L.hi
  | cur, [], rest, h, t, _, _ => by simp [chainFrom] at h
  | cur, L :: ls, rest, h, t, h1, h2 => by
    unfold chainFrom at h
    split_ifs at h with hk hS
    · refine ⟨L, by simp, hk.1, le_trans (by exact_mod_cast hk.2) h1, le_trans h2 (by exact_mod_cast hS)⟩
    · rcases le_or_gt t L.hi with ht | ht
      · exact ⟨L, by simp, hk.1, le_trans (by exact_mod_cast hk.2) h1, ht⟩
      · obtain ⟨L', hL', hk', h3, h4⟩ := chainFrom_sound h t ht.le h2
        exact ⟨L', by simp [hL'], hk', h3, h4⟩

theorem chainFrom_sub {k : Key} : ∀ {cur : ℕ} {ls rest : List Leaf}, chainFrom k cur ls = some rest →
    ∀ L ∈ rest, L ∈ ls
  | cur, [], rest, h => by simp [chainFrom] at h
  | cur, L :: ls, rest, h => by
    unfold chainFrom at h
    split_ifs at h with hk hS
    · cases h; intro L' hL'; simp [hL']
    · intro L' hL'; simp [chainFrom_sub h L' hL']

theorem coverChain_sound : ∀ {ks : List Key} {ls : List Leaf}, coverChain ks ls = true →
    ∀ k ∈ ks, ∀ t : ℝ, (lo0 : ℝ) ≤ t → t ≤ sTop → ∃ L ∈ ls, L.key = k ∧ (L.lo : ℝ) ≤ t ∧ t ≤ L.hi
  | [], ls, _, k, hk, t, h1, h2 => by simp at hk
  | k' :: ks, ls, h, k, hk, t, h1, h2 => by
    unfold coverChain at h
    split at h
    · rename_i rest hrest
      rcases List.mem_cons.mp hk with rfl | hk
      · exact chainFrom_sound hrest t h1 h2
      · obtain ⟨L, hL, h3⟩ := coverChain_sound h k hk t h1 h2
        exact ⟨L, chainFrom_sub hrest L hL, h3⟩
    · simp at h

/-- what leg 15 consumes: a covered case has, at every `t ∈ [⌊MS/10⁹⌋, S]`, a checked leaf of its key -/
theorem cover_sound {leaves : List Leaf} (hC : Cover leaves) {k : Key} (hk : k ∈ cases69) {t : ℝ}
    (h1 : (lo0 : ℝ) ≤ t) (h2 : t ≤ sTop) :
    ∃ L ∈ leaves, L.key = k ∧ L.check = true ∧ (L.lo : ℝ) ≤ t ∧ t ≤ L.hi := by
  simp only [cases69, List.mem_flatMap] at hk
  obtain ⟨h, hh, z, hz, a, ha, hk⟩ := hk
  have hb : (h, z, a) ∈ blocks69 := by
    simp only [blocks69, List.mem_flatMap, List.mem_map]
    exact ⟨h, hh, z, hz, a, ha, rfl⟩
  obtain ⟨L, hL, hk', h3, h4⟩ := coverChain_sound (hC.2 _ hb) k hk t h1 h2
  have hL' : L ∈ leaves := (List.mem_filter.mp hL).1
  exact ⟨L, hL', hk', List.all_eq_true.mp hC.1 L hL', h3, h4⟩

/-- every case passing the filter is in `cases69` -/
theorem mem_cases69 {h n a : ℕ} {z : ℤ} {B : ℕ} {ε : ℤ} (hc : caseOK h n a z B = true) (hε : ε = 1 ∨ ε = -1) :
    (h, n, a, z, B, ε) ∈ cases69 := by
  have hh : h = 3 ∨ h = 4 ∨ h = 9 := by simp [caseOK] at hc; omega
  have hz : z = -2 ∨ z = 2 := by simp [caseOK] at hc; tauto
  have hn : n < 4 * h ^ 3 := by simp [caseOK] at hc; tauto
  have ha : a < h := by simp [caseOK] at hc; tauto
  have hB : B < h := by simp [caseOK] at hc; tauto
  simp only [cases69, caseBlock, List.mem_flatMap, List.mem_range, List.mem_cons, List.not_mem_nil, or_false]
  refine ⟨h, by omega, z, hz, a, ha, n, hn, B, hB, ?_⟩
  rw [if_pos hc]; rcases hε with rfl | rfl <;> simp

end F12S.R6
