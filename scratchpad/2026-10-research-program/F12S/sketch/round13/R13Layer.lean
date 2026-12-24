import R13Defs
import R10X1Ft
import R10X2Median
import R12C0Cube
import R12C1Cert
import R12R1Int
import R12F1Rows

/-!
# Round 13 design sketch, part 2: the frozen inner statements (`R13Layer`), every body `sorry`

SKETCH FILE (`F12S/DESIGN-ROUND13.md` Part 3). Each statement below is the target of one leg of round 13, verbatim;
a leg is DONE when its statement is proved with exactly this type (an `example` in the leg's check file). The
final theorem is proved from these statements in `R13Final`. A Lean check of the assembly of a written proof
from named hypotheses, not a Lean proof of conjecture 12.

The written proof: `contrib/lumen/nine-bridge/PROOF.md` (NB) §§1–4, on `PUSH24/XII5/PROOF.md` Lemmas 1–9.

Layers. M: the subgroup masses (XII5 Lemma 9) on round 10's Poisson formula `x1_kernel_eq` and median structure
`median_struct`. A: NB §2 (the claim by nested subgroups, the inversion). R: NB §3 (three centres, two centres,
the short reflection) on round 12's `r1_centre`, `r1_diff`, `r1_keep`. N: NB §1 for ends and the necessary list.
S: the soundness of the checker `R13Chk` (NB §4). Every real-valued bound names its sign conditions in its
hypotheses; the tests of every statement are listed in the design, Part 4.
-/

namespace F12S.R13

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

/-! ## M. The subgroup masses (XII5 Lemma 9) -/

/-- M1 `x1_I_le_one`: the Fourier transform of `Fmin` is at most its value `1` at zero -/
theorem x1_I_le_one (z : ℝ) : x1_I z ≤ 1 := by sorry

/-- M2 `sub_kernel` (XII5 Lemma 9, "Poisson on nℤ"): for a real period `B ≥ 1` the kernel
`Σ_h f(h/B)·e(h·Δ/B)` has real part at most `B`, and at most `0` when no `B·v` is within `1/2` of `Δ`.
From round 10's `x1_kernel_eq`, `x1_I_nonpos` and M1 -/
theorem sub_kernel {B : ℝ} (hB : 1 ≤ B) (Δ : ℝ) (Hs : Finset ℤ)
    (hHs : ∀ n : ℤ, n ∉ Hs → Fmin ((n : ℝ) / B) = 0) :
    (∑ h ∈ Hs, (Fmin ((h : ℝ) / B) : ℂ) * eX ((h : ℝ) * (Δ / B))).re ≤ B ∧
      ((∀ v : ℤ, 1 / 2 ≤ |B * (v : ℝ) - Δ|) →
        (∑ h ∈ Hs, (Fmin ((h : ℝ) / B) : ℂ) * eX ((h : ℝ) * (Δ / B))).re ≤ 0) := by sorry

/-- M3 `sub_count` (XII5 Lemma 9, the count): along the progression `aᵢ = [ℓ + (a₀ + i)s]ₘ`, for `k | m` with
`g = gcd(s, m) | k`, the indices `i' < T` with `aᵢ − aᵢ' ≡ 0, ±1 (mod k)` are at most `c_g·(1 + (T − 1)g/k)` -/
theorem sub_count {m k T : ℕ} (hm : 2 ≤ m) (hk : k ∣ m) (s ℓ a₀ : ℤ) (hg : Int.gcd s (m : ℤ) ∣ k) (i : ℕ) :
    (((Finset.range T).filter (fun i' : ℕ =>
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ)) % (k : ℤ) = 0 ∨
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) + 1) % (k : ℤ) = 0 ∨
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) - 1) % (k : ℤ) = 0)).card : ℝ) ≤
      (cg (Int.gcd s (m : ℤ)) : ℝ) * (1 + ((T : ℝ) - 1) * (Int.gcd s (m : ℤ) : ℝ) / k) := by sorry

/-- M4 `sub_mass` (XII5 Lemma 9, the mass of `|P|²` on the subgroup `nℤ`, `n·k = m`): for residues
`0 ≤ αᵢ < m`, if every `i ∈ I` has at most `C` indices `i' ∈ I` with `αᵢ − αᵢ' ≡ 0, ±1 (mod k)`, then
`Σ_z f(zn/b)·|Σ_{i∈I} e(−zn·αᵢ/b)|² ≤ (b/n)·|I|·C`. From M2 with `B = b/n` -/
theorem sub_mass {m n k : ℕ} (hm : 2 ≤ m) (hnk : n * k = m) (I : Finset ℕ) (α : ℕ → ℤ)
    (hα0 : ∀ i, 0 ≤ α i) (hαm : ∀ i, α i < m) (C : ℝ)
    (hC : ∀ i ∈ I, ((I.filter (fun i' : ℕ =>
        (α i - α i') % (k : ℤ) = 0 ∨ (α i - α i' + 1) % (k : ℤ) = 0 ∨ (α i - α i' - 1) % (k : ℤ) = 0)).card : ℝ) ≤ C)
    (Hs : Finset ℤ) (hHs : ∀ z : ℤ, z ∉ Hs → Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) = 0) :
    ∑ z ∈ Hs, Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) *
        ‖∑ i ∈ I, eX (-((z : ℝ) * n) * (α i : ℝ) / ((m : ℝ) + 1))‖ ^ 2 ≤
      ((m : ℝ) + 1) / n * (I.card * C) := by sorry

/-- M5a `med_sub` (XII5 Lemma 9 for the two factors of the median): for index sets `I`, `J` of card `(T+1)/2`
inside `range T`, along the two progressions of round 10's `median_struct` (`aᵢ = [ℓ + (a₀+i)s]ₘ`,
`bⱼ = [j·s]ₘ`), the mass of `|P|·|Q|` on the subgroup `nℤ` (every frequency `z·n`, the zero frequency included) is
at most `2·c_g·(g + k/T)·b/m`. From M3, M4 and `|P||Q| ≤ (|P|² + |Q|²)/2`. Sign conditions: `Fmin ≥ 0` (round
10's `x2_Fmin_nonneg`), `T ≥ 1`, `k ≥ 1` (from `n·k = m ≥ 2`) -/
theorem med_sub {m n k T : ℕ} (hm : 2 ≤ m) (hT : 1 ≤ T) (hnk : n * k = m) (s ℓ a₀ : ℤ)
    (hg : Int.gcd s (m : ℤ) ∣ k) (I J : Finset ℕ) (hI : I ⊆ Finset.range T) (hJ : J ⊆ Finset.range T)
    (hIc : I.card = (T + 1) / 2) (hJc : J.card = (T + 1) / 2) (Hs : Finset ℤ)
    (hHs : ∀ z : ℤ, z ∉ Hs → Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) = 0) :
    ∑ z ∈ Hs, Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) *
        (‖(1 / (((T + 1) / 2 : ℕ) : ℂ)) *
            ∑ i ∈ I, eX (-((z : ℝ) * n) * (((ℓ + (a₀ + i) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖ *
          ‖(1 / (((T + 1) / 2 : ℕ) : ℂ)) *
            ∑ j ∈ J, eX (((z : ℝ) * n) * ((((j : ℤ) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖) ≤
      2 * (cg (Int.gcd s (m : ℤ)) : ℝ) * ((Int.gcd s (m : ℤ) : ℝ) + (k : ℝ) / T) * (((m : ℝ) + 1) / m) := by
  sorry

/-- M5 `seg_cert13` (XII5 Lemmas 3–6 and 9): round 12's `seg_cert` with one more conclusion, for the same
weights `w h = (|V(h)| + |V(−h)|)/2`: on every subgroup `nℤ` (`n·k = m`, `g = gcd(m, x²) | k`) the mass of the
nonzero frequencies is at most `2·c_g·(g + k/T)·b/m`. From `sq_prog`, `median_struct` (round 10; it replaces
`median_mass` in the proof of `seg_cert`), `cert_cross` (round 11) and M5a -/
theorem seg_cert13 {m x E : ℕ} {ε A : ℤ} {F : ℤ → ℝ} {lo hi : ℤ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hε : ε = 1 ∨ ε = -1) (hS : Seg m x E ε A F lo hi) {T : ℕ} (hT : 1 ≤ T) (hTE : 2 * T + 5 ≤ E) {k₀ : ℤ}
    (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi) :
    ∃ w : ℕ → ℝ, (∀ h, 0 ≤ w h ∧ w h ≤ 1) ∧
      ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h ≤ 2 * ((m : ℝ) + 1) / T ∧
      (1 / 2 : ℝ) ≤ ∑ h ∈ Finset.Icc 1 (2 * m - 1),
        2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m F T k₀ h‖ * w h + 8 / ((m : ℝ) + 1) ^ 3 ∧
      ∀ n k : ℕ, n * k = m → gN m x ∣ k →
        ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => n ∣ h),
            2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h ≤
          2 * (cg (gN m x) : ℝ) * ((gN m x : ℝ) + (k : ℝ) / T) * (((m : ℝ) + 1) / m) := by sorry

/-! ## A. NB §2: the claim by nested subgroups and the inversion -/

/-- A1 `ubound_r` (NB §2, "the bound `|U| < u_k` holds whenever `r ≥ 2^k`"): from round 12's `cube_bounds`
(first bound for `r ≤ T`, decreasing in `r` there; second bound and `r ≤ m/d` for `r ≥ T`) -/
theorem ubound_r {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) (k₀ : ℤ) {h r : ℕ} {a : ℤ} (hr : 1 ≤ r) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * X * r = a * m) {k : ℕ} (hk : kfst d ≤ k) (hk' : k ≤ klst d + 1) (hrk : 2 ^ k ≤ r) :
    ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖ < uk k := by sorry

/-- A1b `red_exists`: every frequency has its fraction `h·X/m = a/r` in lowest terms -/
theorem red_exists {m : ℕ} (hm : 1 ≤ m) (X : ℤ) (h : ℕ) :
    ∃ (r : ℕ) (a : ℤ), 1 ≤ r ∧ Int.gcd a r = 1 ∧ (h : ℤ) * X * r = a * m := by sorry

/-- A1c `sub_r` (NB §2, "the frequencies with 2-part of `r` at most `2^k` are precisely the multiples of
`m/(K·2^k)`", the half that is used): outside the subgroup the denominator is at least `2^(k+1)` -/
theorem sub_r {i m d : ℕ} {Z : ℤ} (hi21 : 21 ≤ i) (hm : m = 9 * 2 ^ i) (hd : d = 1 ∨ d = 8 ∨ d = 9)
    (hZ : Odd Z) {h r k : ℕ} {a : ℤ} (hr : 1 ≤ r) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * ((d : ℤ) * Z) * r = a * m) (hk : k ≤ 17)
    (hout : ¬ (m / (Kgrid d * 2 ^ k)) ∣ h) : 2 ^ (k + 1) ≤ r := by sorry

/-- A2 `cost13` (NB §2, the three costs; exact rationals in `F12S/design13-work/chain13.py`): without the two
terms `−1/2` of the text the costs are `.4883`, `.4864`, `.4590`. Sign conditions: `m ≥ 9·2^21 > 0`,
`T ≥ .04439·m > 0` -/
theorem cost13 {d : ℕ} (hd : d = 1 ∨ d = 8 ∨ d = 9) {m T : ℝ} (hm : 9 * 2 ^ 21 ≤ m)
    (hT : 4439 / 100000 * m ≤ T) :
    ∑ k ∈ Finset.Icc (kfst d) (klst d),
        (uk k - uk (k + 1)) *
          (2 * (cg (gd d) : ℝ) * ((gd d : ℝ) + (Kgrid d : ℝ) * 2 ^ k / T) * ((m + 1) / m)) +
      uk (klst d + 1) * (2 * (m + 1) / T) + 8 / (m + 1) ^ 3 < 1 / 2 := by sorry

/-- A3 `nest_sum` (NB §2, "this telescopes"): weights `a ≥ 0`, levels `u k₀ ≥ … ≥ u (L+1) ≥ 0`, `U ≤ u k₀`
everywhere and `U ≤ u (k+1)` outside `S k`. Sign conditions: `ha`, `hu`, `hu0`; `k₀ ≤ L` is needed -/
theorem nest_sum {ι : Type*} (H : Finset ι) (a U : ι → ℝ) (ha : ∀ h ∈ H, 0 ≤ a h)
    (S : ℕ → ι → Prop) [∀ k, DecidablePred (S k)] (k₀ L : ℕ) (hkL : k₀ ≤ L) (u M : ℕ → ℝ) (Mtot : ℝ)
    (hu : ∀ k, k₀ ≤ k → k ≤ L → u (k + 1) ≤ u k) (hu0 : 0 ≤ u (L + 1))
    (hin : ∀ h ∈ H, U h ≤ u k₀)
    (hout : ∀ k, k₀ ≤ k → k ≤ L → ∀ h ∈ H, ¬ S k h → U h ≤ u (k + 1))
    (hM : ∀ k, k₀ ≤ k → k ≤ L → ∑ h ∈ H.filter (S k), a h ≤ M k)
    (htot : ∑ h ∈ H, a h ≤ Mtot) :
    ∑ h ∈ H, a h * U h ≤ ∑ k ∈ Finset.Icc k₀ L, (u k - u (k + 1)) * M k + u (L + 1) * Mtot := by sorry

/-- A4 `claim13` (NB §2, the Claim): some frequency `1 ≤ h < 2m` has `|U(h)| ≥ γ = u_{k₀}`. From M5, A1, A1b,
A1c, A2, A3 with the subgroups `S k = {h : m/(K·2^k) | h}`, `k₀ ≤ k ≤ last` -/
theorem claim13 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) :
    ∃ (k₀ : ℤ) (h : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧
      uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖ := by sorry

/-- A5 `freq13` (NB §2): the frequency of the Claim with its reduced data `h·d/m = N/r`: `r < 2^k₀`
(`512`, `512`, `2048`). From A4 and A1 at `k = kfst d` -/
theorem freq13 {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) :
    ∃ (k₀ : ℤ) (h r N : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧ 1 ≤ r ∧ r < 2 ^ kfst d ∧ Nat.Coprime N r ∧
      h * d * r = N * m ∧ uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖ := by sorry

/-- A6a `theta13` (NB §2, "Inversion", the scalar step): `sin(πθ) ≥ 2θ` gives `θ ≤ .001`, then
`sin(πθ) ≥ 3.14θ`. Sign conditions: `γ ≥ .0221 > 0`, `0 < θ ≤ 1/2`, `0 ≤ R`, `T ≥ .04439·M > 0` -/
theorem theta13 {U θ T M R γ : ℝ} (hγ : 221 / 10000 ≤ γ) (hU : γ ≤ U)
    (hb : U ≤ R * √R / (T ^ 2 * Real.sin (π * θ) ^ 2)) (hθ0 : 0 < θ) (hθ1 : θ ≤ 1 / 2) (hR0 : 0 ≤ R)
    (hR : R ≤ 1024) (hT : 4439 / 100000 * M ≤ T) (hM : 9 * 2 ^ 21 ≤ M) :
    θ ≤ 1 / 1000 ∧ γ * (314 / 100 * (4439 / 100000) * (M * θ)) ^ 2 ≤ R * √R := by sorry

/-- A6 `inv_odd` (NB (3)): for odd `r` the frequency is `h = j·m/K`, `N = j/gcd(j, K/d)`, and `|N·Z|ₘ ≤ 178`
(`d = 1, 8`), `≤ 49` (`d = 9`). From `cube_bounds` (third bound, `θ = ‖NZ/m‖`) and A6a -/
theorem inv_odd {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) {k₀ : ℤ} {h r N : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hr1 : 1 ≤ r) (hodd : r % 2 = 1) (hcop : Nat.Coprime N r) (hrel : h * d * r = N * m)
    (hU : uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖) :
    ∃ (j : ℕ) (t : ℤ), 1 ≤ j ∧ j < 2 * Kgrid d ∧ |t| ≤ Bodd d ∧ (m : ℤ) ∣ (Ngrid d j : ℤ) * Z - t := by
  sorry

/-- A7 `inv_even` (NB (4)): for even `r` (`r ≤ 384`, resp. `1024`), `q = 2N < 4dr`, `qZ = mH + t`, `H` odd,
`t ≡ 2 (mod 4)`, `|t| < 6000` (`d = 1, 8`), `< 17500` (`d = 9`). From `cube_bounds` (third bound,
`θ = ‖NZ/m + 1/2‖`) and A6a -/
theorem inv_even {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) {k₀ : ℤ} {h r N : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hr1 : 1 ≤ r) (hr2 : r < 2 ^ kfst d) (heven : r % 2 = 0) (hcop : Nat.Coprime N r)
    (hrel : h * d * r = N * m)
    (hU : uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖) :
    ∃ (q : ℕ) (H t : ℤ), Even q ∧ q < 4 * d * Rev d ∧ Odd H ∧ t % 4 = 2 ∧ |t| < Beven d ∧
      (q : ℤ) * Z = (m : ℤ) * H + t := by sorry

/-! ## R. NB §3: three centres, two centres, the short reflection -/

/-- R1 `refl_int13` (NB §3, the short reflection): round 12's `refl_int` with `5 ≤ i` in the place of `58 ≤ i`
(its proof uses the exponent only through `m = 4·d·D·2^k` and `m ≥ 10`) -/
theorem refl_int13 {i m d q : ℕ} {X Z c₁ η H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi5 : 5 ≤ i) (hm : m = 9 * 2 ^ i)
    (hd : d = 1 ∨ d = 8 ∨ d = 9) (hX : X = (d : ℤ) * Z) (hη : η = 1 ∨ η = -1) (hlin : (d : ℤ) ∣ c₁)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X c₁ η c₀ k / m) = digit m (Fq m X c₁ η c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hsize : 71 * (d : ℤ) * |t| * q * (Dint d : ℤ) ^ 2 ≤ 10 * (m : ℤ))
    (hroom : m / (4 * d * Dint d) + 4 * q * Dint d + 6 ≤ E39 m) : False := by sorry

/-- R2 `three_centres` (NB §3, "When d = 1 or 8"): three centres `z`, `z + P`, `z + 2P` (`P = m/(36d)`) with
their pairs at `±9q`; without a collision the second difference of the three left phases is within `2ε` of an
integer, `ε = 18·b·d·|t|/m²`, while `Z·P/36` has exact denominator nine. `hsize` is `2ε < 1/9`; `hroom` is
`3P + 2qD ≤ E − 6` with `D = 9` -/
theorem three_centres {i m d q : ℕ} {X Z H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi21 : 21 ≤ i) (hm : m = 9 * 2 ^ i)
    (hd : d = 1 ∨ d = 8) (hX : X = (d : ℤ) * Z) (h3 : ¬ (3 : ℤ) ∣ Z)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 c₀ k / m) = digit m (Fq m X 0 1 c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hsize : 324 * ((m : ℤ) + 1) * d * |t| < (m : ℤ) ^ 2)
    (hroom : 3 * (m / (36 * d)) + 18 * q + 6 ≤ E39 m) : False := by sorry

/-- R3 `two_centres` (NB §3, "When d = 9", NB (6)): two centres `z`, `z + J` (`J = m/18`) with their pairs at
`±q` (`D = 1`); without a collision `2Z = mH′ + t′`, `H′` odd, `t′ ≡ 2 (mod 4)`, `|t′| < 4mε = 72·b·|t|/m`.
`hroom` is `3P + 2q ≤ E − 6` with `P = m/36` -/
theorem two_centres {i m q : ℕ} {X Z H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi21 : 21 ≤ i) (hm : m = 9 * 2 ^ i)
    (hX : X = 9 * Z) (hZ : Odd Z)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 c₀ k / m) = digit m (Fq m X 0 1 c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hroom : 3 * (m / 36) + 2 * q + 6 ≤ E39 m) :
    ∃ H' t' : ℤ, Odd H' ∧ t' % 4 = 2 ∧ 2 * Z = (m : ℤ) * H' + t' ∧
      (m : ℤ) * |t'| < 72 * ((m : ℤ) + 1) * |t| := by sorry

/-! ## N. NB §1 for ends, and the necessary list -/

/-- N1 `end_rows13` (NB §1, the table of rows): round 12's `end_rows` with `21 ≤ i` -/
theorem end_rows13 {i x : ℕ} (hi21 : 21 ≤ i) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ d y, Row39 d x y := by sorry

/-- N1b `end_tested13` (NB §1 for ends): an end of length `E` in the row `d` is a `Tst` object with the end phase
(`X = x³ = d·Zrow d y`, constant `x³/m²`); round 12's `end_tested` with `21 ≤ i` and `gcd(m, x²) = g` -/
theorem end_tested13 {i d x y : ℕ} (hi21 : 21 ≤ i) (hrow : Row39 d x y) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ (ε A lo hi : ℤ), Tst i (9 * 2 ^ i) d ((x : ℤ) ^ 3) (Zrow d y) x ε A
      ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((9 * 2 ^ i : ℕ) : ℝ) ^ 2) lo hi := by sorry

/-- N2 `nec_even` (NB §3, assembled): the alternative NB (4) is impossible for `d = 1, 8` (R2), and for `d = 9`
it gives NB (6), which is impossible for `i ≥ 27` (R1 with `q = 2`, `D = 2`). The scalar conditions of R1, R2,
R3 at `m ≥ 9·2^21` are in `F12S/design13-work/chain13.py` (A5, A6, A7) -/
theorem nec_even {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) {q : ℕ} {H t : ℤ} (hq : Even q) (hq2 : q < 4 * d * Rev d)
    (hH : Odd H) (ht : t % 4 = 2) (htb : |t| < Beven d) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    d = 9 ∧ i ≤ 26 ∧ ∃ t' : ℤ, t' % 4 = 2 ∧ |t'| < 1261000 ∧ (m : ℤ) ∣ 2 * Z - t' := by sorry

/-! ## S. NB §4: the soundness of the checker `R13Chk` -/

/-- S1 `labC_sound`: the checker's cube label at a position `k ≥ 0` is the package's cube digit -/
theorem labC_sound {m : ℕ} (hm : 0 < m) (x k : ℕ) :
    ((R13K.labC m x k : ℕ) : ℤ) = digit m (phase m x (k : ℤ) / m) := by sorry

/-- S1 `labCn_sound`: the same at the position `−n` -/
theorem labCn_sound {m : ℕ} (hm : 0 < m) (x n : ℕ) :
    ((R13K.labCn m x n : ℕ) : ℤ) = digit m (phase m x (-(n : ℤ)) / m) := by sorry

/-- S1 `labS_sound`: the checker's square label of the high end is the package's `square m x 1` -/
theorem labS_sound {m : ℕ} (hm : 0 < m) (x a : ℕ) :
    ((R13K.labS m x a : ℕ) : ℤ) = square m x 1 (a : ℤ) := by sorry

/-- S1 `labSn_sound`: the checker's square label of the low end is the package's `square m x (−1)`; `1 ≤ a` is
needed (at `a = 0` the truncated subtraction `m·a − 1` is `0`) -/
theorem labSn_sound {m : ℕ} (hm : 0 < m) (x a : ℕ) (ha : 1 ≤ a) :
    ((R13K.labSn m x a : ℕ) : ℤ) = square m x (-1) (a : ℤ) := by sorry

/-- S2 `ends_sound` (NB §4, "Verifying the labels"): a digit that passes `endsOK` has no end of length `E`.
From S1 and round 12's `seg_high`, `seg_low` (a cube position and a square address of the window with equal
labels contradict `Seg.disjoint`; two cube positions with equal labels contradict `Seg.cinj`). `8 ≤ E` is
needed (the positions are `2 + · % (E − 6)`) -/
theorem ends_sound {i m x : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hE : 8 ≤ E39 m)
    (h : R13K.endsOK i m x = true) : ¬ KGe (m + 1) x (E39 m) ∧ ¬ JGe (m + 1) x (E39 m) := by sorry

/-- S3a `cube_root_unique` (NB §4, "a unique odd cube root modulo `P`") -/
theorem cube_root_unique {a y r : ℕ} (hy : Odd y) (hr : Odd r)
    (h : y ^ 3 % 2 ^ a = r ^ 3 % 2 ^ a) : y % 2 ^ a = r % 2 ^ a := by sorry

/-- S3 `chkCT_sound` (NB §4, "Generating the candidates"): if `chkCT i h c T` holds, every odd `y` with
`h·y < m`, `c·y³ ≡ T (mod m)` (and `3 ∤ y` unless `h = 3`) gives the digit `m − 3` or a digit that passes
`endsOK`. `c < 2^16 ≤ 2^(i−1)` makes the 2-part `f` of `c` a proper divisor of `2^i` -/
theorem chkCT_sound {i h c T : ℕ} (hi : 17 ≤ i) (hh : 1 ≤ h) (hc1 : 1 ≤ c) (hc : c < 2 ^ 16)
    (hchk : R13K.chkCT i h c T = true) {y : ℕ} (hy : Odd y) (hym : h * y < 9 * 2 ^ i)
    (hcong : c * y ^ 3 % (9 * 2 ^ i) = T) (h3 : h = 3 ∨ ¬ 3 ∣ y) :
    h * y + 3 = 9 * 2 ^ i ∨ R13K.endsOK i (9 * 2 ^ i) (h * y) = true := by sorry

/-- S4 `chkT_sound`: the loop over `τ` -/
theorem chkT_sound {i h c B fuel τ₀ : ℕ} (hchk : R13K.chkT i h c B fuel τ₀ = true) {τ : ℕ}
    (h1 : τ₀ ≤ τ) (h2 : τ < τ₀ + fuel) :
    R13K.chkCT i h c ((9 * 2 ^ i + τ - B) % (9 * 2 ^ i)) = true := by sorry

/-- S4 `chkJ_sound`: the loop over the grid indices -/
theorem chkJ_sound {i h fuel j₀ : ℕ} (hchk : R13K.chkJ i h fuel j₀ = true) {j : ℕ}
    (h1 : j₀ ≤ j) (h2 : j < j₀ + fuel) :
    (if h = 3 then R13K.chkT i 3 (3 * j) 49 99 0 else R13K.chkT i h (j / Nat.gcd j 9) 178 357 0) = true := by
  sorry

/-- S4 `chkU_sound`: the loop over `u` (NB (6), `t′ = 12u − 1260990`) -/
theorem chkU_sound {i fuel u₀ : ℕ} (hchk : R13K.chkU i fuel u₀ = true) {u : ℕ}
    (h1 : u₀ ≤ u) (h2 : u < u₀ + fuel) :
    R13K.chkCT i 3 6 ((9 * 2 ^ i + 12 * u - 1260990) % (9 * 2 ^ i)) = true := by sorry

/-- S5 `fin_of_runs` (NB §4, the cover): the kernel runs of one exponent (NB (3) for every grid index of the
three rows, NB (6) for every `u` when `i ≤ 26`) decide every digit of the necessary list. The statement does not
depend on how the runs are cut into blocks -/
theorem fin_of_runs {i : ℕ} (hi21 : 21 ≤ i)
    (h1 : ∀ j, 1 ≤ j → j ≤ 17 → R13K.chkT i 1 (j / Nat.gcd j 9) 178 357 0 = true)
    (h2 : ∀ j, 1 ≤ j → j ≤ 143 → R13K.chkT i 2 (j / Nat.gcd j 9) 178 357 0 = true)
    (h3 : ∀ j, 1 ≤ j → j ≤ 17 → R13K.chkT i 3 (3 * j) 49 99 0 = true)
    (h6 : i ≤ 26 → ∀ u, u < 210166 →
      R13K.chkCT i 3 6 ((9 * 2 ^ i + 12 * u - 1260990) % (9 * 2 ^ i)) = true)
    {d x y : ℕ} (hrow : Row39 d x y) (hxm : x < 9 * 2 ^ i) (hn : Nec i d (Zrow d y)) :
    x + 3 = 9 * 2 ^ i ∨ R13K.endsOK i (9 * 2 ^ i) x = true := by sorry

/-- S6 `fin13` (NB §4): the 37 exponents; from S5, S4 and the kernel-run theorems of the modules `R13Run*`
(generated glue, one module for each exponent) -/
theorem fin13 {i d x y : ℕ} (hi21 : 21 ≤ i) (hi57 : i ≤ 57) (hrow : Row39 d x y) (hxm : x < 9 * 2 ^ i)
    (hn : Nec i d (Zrow d y)) : x + 3 = 9 * 2 ^ i ∨ R13K.endsOK i (9 * 2 ^ i) x = true := by sorry

end F12S.R13
