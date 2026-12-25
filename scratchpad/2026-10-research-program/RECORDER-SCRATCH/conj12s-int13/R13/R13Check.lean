import R13F1Field
import R13M1Kernel
import R13M3Count
import R13M4Mass
import R13M5Sub
import R13M5Cert
import R13A1U
import R13A1Red
import R13A2Cost
import R13A3Nest
import R13A4Claim
import R13A6Theta
import R13R1Int
import R13R2Three
import R13R3Two
import R13S1Lab
import R13S3Root
import R13S3Chk
import R13S4Loops
import R13S5Fin

/-! Round 13, the check file of the round (`R13Check`, leg F; written by `r13-work/b4tools/mkcheck.py`).
Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof from named hypotheses, NOT a Lean
proof of conjecture 12. One `example` for every frozen statement of the round: the 34 of
`sketch/round13/R13Layer.lean` and the four of `R13Final.lean`, binders and type copied character for
character, each closed by the round's theorem of that name. -/

namespace F12S.R13

open Real Finset F12S Lumen.Address F12S.R10 F12S.R12

/-- `x1_I_le_one` -/
example (z : ℝ) : x1_I z ≤ 1 :=
  x1_I_le_one z

/-- `sub_kernel` -/
example {B : ℝ} (hB : 1 ≤ B) (Δ : ℝ) (Hs : Finset ℤ)
    (hHs : ∀ n : ℤ, n ∉ Hs → Fmin ((n : ℝ) / B) = 0) :
    (∑ h ∈ Hs, (Fmin ((h : ℝ) / B) : ℂ) * eX ((h : ℝ) * (Δ / B))).re ≤ B ∧
      ((∀ v : ℤ, 1 / 2 ≤ |B * (v : ℝ) - Δ|) →
        (∑ h ∈ Hs, (Fmin ((h : ℝ) / B) : ℂ) * eX ((h : ℝ) * (Δ / B))).re ≤ 0) :=
  sub_kernel hB Δ Hs hHs

/-- `sub_count` -/
example {m k T : ℕ} (hm : 2 ≤ m) (hk : k ∣ m) (s ℓ a₀ : ℤ) (hg : Int.gcd s (m : ℤ) ∣ k) (i : ℕ) :
    (((Finset.range T).filter (fun i' : ℕ =>
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ)) % (k : ℤ) = 0 ∨
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) + 1) % (k : ℤ) = 0 ∨
        ((ℓ + (a₀ + i) * s) % (m : ℤ) - (ℓ + (a₀ + i') * s) % (m : ℤ) - 1) % (k : ℤ) = 0)).card : ℝ) ≤
      (cg (Int.gcd s (m : ℤ)) : ℝ) * (1 + ((T : ℝ) - 1) * (Int.gcd s (m : ℤ) : ℝ) / k) :=
  sub_count hm hk s ℓ a₀ hg i

/-- `sub_mass` -/
example {m n k : ℕ} (hm : 2 ≤ m) (hnk : n * k = m) (I : Finset ℕ) (α : ℕ → ℤ)
    (hα0 : ∀ i, 0 ≤ α i) (hαm : ∀ i, α i < m) (C : ℝ)
    (hC : ∀ i ∈ I, ((I.filter (fun i' : ℕ =>
        (α i - α i') % (k : ℤ) = 0 ∨ (α i - α i' + 1) % (k : ℤ) = 0 ∨ (α i - α i' - 1) % (k : ℤ) = 0)).card : ℝ) ≤ C)
    (Hs : Finset ℤ) (hHs : ∀ z : ℤ, z ∉ Hs → Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) = 0) :
    ∑ z ∈ Hs, Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) *
        ‖∑ i ∈ I, eX (-((z : ℝ) * n) * (α i : ℝ) / ((m : ℝ) + 1))‖ ^ 2 ≤
      ((m : ℝ) + 1) / n * (I.card * C) :=
  sub_mass hm hnk I α hα0 hαm C hC Hs hHs

/-- `med_sub` -/
example {m n k T : ℕ} (hm : 2 ≤ m) (hT : 1 ≤ T) (hnk : n * k = m) (s ℓ a₀ : ℤ)
    (hg : Int.gcd s (m : ℤ) ∣ k) (I J : Finset ℕ) (hI : I ⊆ Finset.range T) (hJ : J ⊆ Finset.range T)
    (hIc : I.card = (T + 1) / 2) (hJc : J.card = (T + 1) / 2) (Hs : Finset ℤ)
    (hHs : ∀ z : ℤ, z ∉ Hs → Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) = 0) :
    ∑ z ∈ Hs, Fmin ((z : ℝ) * n / ((m : ℝ) + 1)) *
        (‖(1 / (((T + 1) / 2 : ℕ) : ℂ)) *
            ∑ i ∈ I, eX (-((z : ℝ) * n) * (((ℓ + (a₀ + i) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖ *
          ‖(1 / (((T + 1) / 2 : ℕ) : ℂ)) *
            ∑ j ∈ J, eX (((z : ℝ) * n) * ((((j : ℤ) * s) % (m : ℤ) : ℤ) : ℝ) / ((m : ℝ) + 1))‖) ≤
      2 * (cg (Int.gcd s (m : ℤ)) : ℝ) * ((Int.gcd s (m : ℤ) : ℝ) + (k : ℝ) / T) * (((m : ℝ) + 1) / m) :=
  med_sub hm hT hnk s ℓ a₀ hg I J hI hJ hIc hJc Hs hHs

/-- `seg_cert13` -/
example {m x E : ℕ} {ε A : ℤ} {F : ℤ → ℝ} {lo hi : ℤ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m)
    (hε : ε = 1 ∨ ε = -1) (hS : Seg m x E ε A F lo hi) {T : ℕ} (hT : 1 ≤ T) (hTE : 2 * T + 5 ≤ E) {k₀ : ℤ}
    (hlo : lo ≤ k₀ - T + 1) (hhi : k₀ + T - 1 ≤ hi) :
    ∃ w : ℕ → ℝ, (∀ h, 0 ≤ w h ∧ w h ≤ 1) ∧
      ∑ h ∈ Finset.Icc 1 (2 * m - 1), 2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h ≤ 2 * ((m : ℝ) + 1) / T ∧
      (1 / 2 : ℝ) ≤ ∑ h ∈ Finset.Icc 1 (2 * m - 1),
        2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * ‖Ucub m F T k₀ h‖ * w h + 8 / ((m : ℝ) + 1) ^ 3 ∧
      ∀ n k : ℕ, n * k = m → gN m x ∣ k →
        ∑ h ∈ (Finset.Icc 1 (2 * m - 1)).filter (fun h => n ∣ h),
            2 * Fmin ((h : ℝ) / ((m : ℝ) + 1)) * w h ≤
          2 * (cg (gN m x) : ℝ) * ((gN m x : ℝ) + (k : ℝ) / T) * (((m : ℝ) + 1) / m) :=
  seg_cert13 hm hx1 hxm hε hS hT hTE hlo hhi

/-- `ubound_r` -/
example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) (k₀ : ℤ) {h r : ℕ} {a : ℤ} (hr : 1 ≤ r) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * X * r = a * m) {k : ℕ} (hk : kfst d ≤ k) (hk' : k ≤ klst d + 1) (hrk : 2 ^ k ≤ r) :
    ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖ < uk k :=
  ubound_r hT k₀ hr ha hrel hk hk' hrk

/-- `red_exists` -/
example {m : ℕ} (hm : 1 ≤ m) (X : ℤ) (h : ℕ) :
    ∃ (r : ℕ) (a : ℤ), 1 ≤ r ∧ Int.gcd a r = 1 ∧ (h : ℤ) * X * r = a * m :=
  red_exists hm X h

/-- `sub_r` -/
example {i m d : ℕ} {Z : ℤ} (hi21 : 21 ≤ i) (hm : m = 9 * 2 ^ i) (hd : d = 1 ∨ d = 8 ∨ d = 9)
    (hZ : Odd Z) {h r k : ℕ} {a : ℤ} (hr : 1 ≤ r) (ha : Int.gcd a r = 1)
    (hrel : (h : ℤ) * ((d : ℤ) * Z) * r = a * m) (hk : k ≤ 17)
    (hout : ¬ (m / (Kgrid d * 2 ^ k)) ∣ h) : 2 ^ (k + 1) ≤ r :=
  sub_r hi21 hm hd hZ hr ha hrel hk hout

/-- `cost13` -/
example {d : ℕ} (hd : d = 1 ∨ d = 8 ∨ d = 9) {m T : ℝ} (hm : 9 * 2 ^ 21 ≤ m)
    (hT : 4439 / 100000 * m ≤ T) :
    ∑ k ∈ Finset.Icc (kfst d) (klst d),
        (uk k - uk (k + 1)) *
          (2 * (cg (gd d) : ℝ) * ((gd d : ℝ) + (Kgrid d : ℝ) * 2 ^ k / T) * ((m + 1) / m)) +
      uk (klst d + 1) * (2 * (m + 1) / T) + 8 / (m + 1) ^ 3 < 1 / 2 :=
  cost13 hd hm hT

/-- `nest_sum` -/
example {ι : Type*} (H : Finset ι) (a U : ι → ℝ) (ha : ∀ h ∈ H, 0 ≤ a h)
    (S : ℕ → ι → Prop) [∀ k, DecidablePred (S k)] (k₀ L : ℕ) (hkL : k₀ ≤ L) (u M : ℕ → ℝ) (Mtot : ℝ)
    (hu : ∀ k, k₀ ≤ k → k ≤ L → u (k + 1) ≤ u k) (hu0 : 0 ≤ u (L + 1))
    (hin : ∀ h ∈ H, U h ≤ u k₀)
    (hout : ∀ k, k₀ ≤ k → k ≤ L → ∀ h ∈ H, ¬ S k h → U h ≤ u (k + 1))
    (hM : ∀ k, k₀ ≤ k → k ≤ L → ∑ h ∈ H.filter (S k), a h ≤ M k)
    (htot : ∑ h ∈ H, a h ≤ Mtot) :
    ∑ h ∈ H, a h * U h ≤ ∑ k ∈ Finset.Icc k₀ L, (u k - u (k + 1)) * M k + u (L + 1) * Mtot :=
  nest_sum H a U ha S k₀ L hkL u M Mtot hu hu0 hin hout hM htot

/-- `claim13` -/
example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) :
    ∃ (k₀ : ℤ) (h : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧
      uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖ :=
  claim13 hT

/-- `freq13` -/
example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) :
    ∃ (k₀ : ℤ) (h r N : ℕ), 1 ≤ h ∧ h ≤ 2 * m - 1 ∧ 1 ≤ r ∧ r < 2 ^ kfst d ∧ Nat.Coprime N r ∧
      h * d * r = N * m ∧ uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖ :=
  freq13 hT

/-- `theta13` -/
example {U θ T M R γ : ℝ} (hγ : 221 / 10000 ≤ γ) (hU : γ ≤ U)
    (hb : U ≤ R * √R / (T ^ 2 * Real.sin (π * θ) ^ 2)) (hθ0 : 0 < θ) (hθ1 : θ ≤ 1 / 2) (hR0 : 0 ≤ R)
    (hR : R ≤ 1024) (hT : 4439 / 100000 * M ≤ T) (hM : 9 * 2 ^ 21 ≤ M) :
    θ ≤ 1 / 1000 ∧ γ * (314 / 100 * (4439 / 100000) * (M * θ)) ^ 2 ≤ R * √R :=
  theta13 hγ hU hb hθ0 hθ1 hR0 hR hT hM

/-- `inv_odd` -/
example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) {k₀ : ℤ} {h r N : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hr1 : 1 ≤ r) (hodd : r % 2 = 1) (hcop : Nat.Coprime N r) (hrel : h * d * r = N * m)
    (hU : uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖) :
    ∃ (j : ℕ) (t : ℤ), 1 ≤ j ∧ j < 2 * Kgrid d ∧ |t| ≤ Bodd d ∧ (m : ℤ) ∣ (Ngrid d j : ℤ) * Z - t :=
  inv_odd hT hh1 hh2 hr1 hodd hcop hrel hU

/-- `inv_even` -/
example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) {k₀ : ℤ} {h r N : ℕ} (hh1 : 1 ≤ h) (hh2 : h ≤ 2 * m - 1)
    (hr1 : 1 ≤ r) (hr2 : r < 2 ^ kfst d) (heven : r % 2 = 0) (hcop : Nat.Coprime N r)
    (hrel : h * d * r = N * m)
    (hU : uk (kfst d) ≤ ‖Ucub m (Fq m X 0 1 c₀) (T39 m) k₀ h‖) :
    ∃ (q : ℕ) (H t : ℤ), Even q ∧ q < 4 * d * Rev d ∧ Odd H ∧ t % 4 = 2 ∧ |t| < Beven d ∧
      (q : ℤ) * Z = (m : ℤ) * H + t :=
  inv_even hT hh1 hh2 hr1 hr2 heven hcop hrel hU

/-- `refl_int13` -/
example {i m d q : ℕ} {X Z c₁ η H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi5 : 5 ≤ i) (hm : m = 9 * 2 ^ i)
    (hd : d = 1 ∨ d = 8 ∨ d = 9) (hX : X = (d : ℤ) * Z) (hη : η = 1 ∨ η = -1) (hlin : (d : ℤ) ∣ c₁)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X c₁ η c₀ k / m) = digit m (Fq m X c₁ η c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hsize : 71 * (d : ℤ) * |t| * q * (Dint d : ℤ) ^ 2 ≤ 10 * (m : ℤ))
    (hroom : m / (4 * d * Dint d) + 4 * q * Dint d + 6 ≤ E39 m) : False :=
  refl_int13 hi5 hm hd hX hη hlin hlen hcinj hq hH ht hrel hsize hroom

/-- `three_centres` -/
example {i m d q : ℕ} {X Z H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi21 : 21 ≤ i) (hm : m = 9 * 2 ^ i)
    (hd : d = 1 ∨ d = 8) (hX : X = (d : ℤ) * Z) (h3 : ¬ (3 : ℤ) ∣ Z)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 c₀ k / m) = digit m (Fq m X 0 1 c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hsize : 324 * ((m : ℤ) + 1) * d * |t| < (m : ℤ) ^ 2)
    (hroom : 3 * (m / (36 * d)) + 18 * q + 6 ≤ E39 m) : False :=
  three_centres hi21 hm hd hX h3 hlen hcinj hq hH ht hrel hsize hroom

/-- `two_centres` -/
example {i m q : ℕ} {X Z H t : ℤ} {c₀ : ℝ} {lo hi : ℤ} (hi21 : 21 ≤ i) (hm : m = 9 * 2 ^ i)
    (hX : X = 9 * Z) (hZ : Odd Z)
    (hlen : lo + (E39 m : ℤ) - 7 ≤ hi)
    (hcinj : ∀ k k' : ℤ, lo ≤ k → k ≤ hi → lo ≤ k' → k' ≤ hi →
      digit m (Fq m X 0 1 c₀ k / m) = digit m (Fq m X 0 1 c₀ k' / m) → k = k')
    (hq : Even q) (hH : Odd H) (ht : t % 4 = 2) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t)
    (hroom : 3 * (m / 36) + 2 * q + 6 ≤ E39 m) :
    ∃ H' t' : ℤ, Odd H' ∧ t' % 4 = 2 ∧ 2 * Z = (m : ℤ) * H' + t' ∧
      (m : ℤ) * |t'| < 72 * ((m : ℤ) + 1) * |t| :=
  two_centres hi21 hm hX hZ hlen hcinj hq hH ht hrel hroom

/-- `end_rows13` -/
example {i x : ℕ} (hi21 : 21 ≤ i) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ d y, Row39 d x y :=
  end_rows13 hi21 hx1 hxm hend

/-- `end_tested13` -/
example {i d x y : ℕ} (hi21 : 21 ≤ i) (hrow : Row39 d x y) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hend : JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :
    ∃ (ε A lo hi : ℤ), Tst i (9 * 2 ^ i) d ((x : ℤ) ^ 3) (Zrow d y) x ε A
      ((((x : ℤ) ^ 3 : ℤ) : ℝ) / ((9 * 2 ^ i : ℕ) : ℝ) ^ 2) lo hi :=
  end_tested13 hi21 hrow hx1 hxm hend

/-- `nec_even` -/
example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) {q : ℕ} {H t : ℤ} (hq : Even q) (hq2 : q < 4 * d * Rev d)
    (hH : Odd H) (ht : t % 4 = 2) (htb : |t| < Beven d) (hrel : (q : ℤ) * Z = (m : ℤ) * H + t) :
    d = 9 ∧ i ≤ 26 ∧ ∃ t' : ℤ, t' % 4 = 2 ∧ |t'| < 1261000 ∧ (m : ℤ) ∣ 2 * Z - t' :=
  nec_even hT hq hq2 hH ht htb hrel

/-- `labC_sound` -/
example {m : ℕ} (hm : 0 < m) (x k : ℕ) :
    ((R13K.labC m x k : ℕ) : ℤ) = digit m (phase m x (k : ℤ) / m) :=
  labC_sound hm x k

/-- `labCn_sound` -/
example {m : ℕ} (hm : 0 < m) (x n : ℕ) :
    ((R13K.labCn m x n : ℕ) : ℤ) = digit m (phase m x (-(n : ℤ)) / m) :=
  labCn_sound hm x n

/-- `labS_sound` -/
example {m : ℕ} (hm : 0 < m) (x a : ℕ) :
    ((R13K.labS m x a : ℕ) : ℤ) = square m x 1 (a : ℤ) :=
  labS_sound hm x a

/-- `labSn_sound` -/
example {m : ℕ} (hm : 0 < m) (x a : ℕ) (ha : 1 ≤ a) :
    ((R13K.labSn m x a : ℕ) : ℤ) = square m x (-1) (a : ℤ) :=
  labSn_sound hm x a ha

/-- `ends_sound` -/
example {i m x : ℕ} (hm : 2 ≤ m) (hx1 : 1 ≤ x) (hxm : x < m) (hE : 8 ≤ E39 m)
    (h : R13K.endsOK i m x = true) : ¬ KGe (m + 1) x (E39 m) ∧ ¬ JGe (m + 1) x (E39 m) :=
  ends_sound hm hx1 hxm hE h

/-- `cube_root_unique` -/
example {a y r : ℕ} (hy : Odd y) (hr : Odd r)
    (h : y ^ 3 % 2 ^ a = r ^ 3 % 2 ^ a) : y % 2 ^ a = r % 2 ^ a :=
  cube_root_unique hy hr h

/-- `chkCT_sound` -/
example {i h c T : ℕ} (hi : 17 ≤ i) (hh : 1 ≤ h) (hc1 : 1 ≤ c) (hc : c < 2 ^ 16)
    (hchk : R13K.chkCT i h c T = true) {y : ℕ} (hy : Odd y) (hym : h * y < 9 * 2 ^ i)
    (hcong : c * y ^ 3 % (9 * 2 ^ i) = T) (h3 : h = 3 ∨ ¬ 3 ∣ y) :
    h * y + 3 = 9 * 2 ^ i ∨ R13K.endsOK i (9 * 2 ^ i) (h * y) = true :=
  chkCT_sound hi hh hc1 hc hchk hy hym hcong h3

/-- `chkT_sound` -/
example {i h c B fuel τ₀ : ℕ} (hchk : R13K.chkT i h c B fuel τ₀ = true) {τ : ℕ}
    (h1 : τ₀ ≤ τ) (h2 : τ < τ₀ + fuel) :
    R13K.chkCT i h c ((9 * 2 ^ i + τ - B) % (9 * 2 ^ i)) = true :=
  chkT_sound hchk h1 h2

/-- `chkJ_sound` -/
example {i h fuel j₀ : ℕ} (hchk : R13K.chkJ i h fuel j₀ = true) {j : ℕ}
    (h1 : j₀ ≤ j) (h2 : j < j₀ + fuel) :
    (if h = 3 then R13K.chkT i 3 (3 * j) 49 99 0 else R13K.chkT i h (j / Nat.gcd j 9) 178 357 0) = true :=
  chkJ_sound hchk h1 h2

/-- `chkU_sound` -/
example {i fuel u₀ : ℕ} (hchk : R13K.chkU i fuel u₀ = true) {u : ℕ}
    (h1 : u₀ ≤ u) (h2 : u < u₀ + fuel) :
    R13K.chkCT i 3 6 ((9 * 2 ^ i + 12 * u - 1260990) % (9 * 2 ^ i)) = true :=
  chkU_sound hchk h1 h2

/-- `fin_of_runs` -/
example {i : ℕ} (hi21 : 21 ≤ i)
    (h1 : ∀ j, 1 ≤ j → j ≤ 17 → R13K.chkT i 1 (j / Nat.gcd j 9) 178 357 0 = true)
    (h2 : ∀ j, 1 ≤ j → j ≤ 143 → R13K.chkT i 2 (j / Nat.gcd j 9) 178 357 0 = true)
    (h3 : ∀ j, 1 ≤ j → j ≤ 17 → R13K.chkT i 3 (3 * j) 49 99 0 = true)
    (h6 : i ≤ 26 → ∀ u, u < 210166 →
      R13K.chkCT i 3 6 ((9 * 2 ^ i + 12 * u - 1260990) % (9 * 2 ^ i)) = true)
    {d x y : ℕ} (hrow : Row39 d x y) (hxm : x < 9 * 2 ^ i) (hn : Nec i d (Zrow d y)) :
    x + 3 = 9 * 2 ^ i ∨ R13K.endsOK i (9 * 2 ^ i) x = true :=
  fin_of_runs hi21 h1 h2 h3 h6 hrow hxm hn

/-- `fin13` -/
example {i d x y : ℕ} (hi21 : 21 ≤ i) (hi57 : i ≤ 57) (hrow : Row39 d x y) (hxm : x < 9 * 2 ^ i)
    (hn : Nec i d (Zrow d y)) : x + 3 = 9 * 2 ^ i ∨ R13K.endsOK i (9 * 2 ^ i) x = true :=
  fin13 hi21 hi57 hrow hxm hn

/-- `inv13` -/
example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) :
    (∃ (j : ℕ) (t : ℤ), 1 ≤ j ∧ j < 2 * Kgrid d ∧ |t| ≤ Bodd d ∧ (m : ℤ) ∣ (Ngrid d j : ℤ) * Z - t) ∨
      (∃ (q : ℕ) (H t : ℤ), Even q ∧ q < 4 * d * Rev d ∧ Odd H ∧ t % 4 = 2 ∧ |t| < Beven d ∧
        (q : ℤ) * Z = (m : ℤ) * H + t) :=
  inv13 hT

/-- `nec13` -/
example {i m d : ℕ} {X Z : ℤ} {x : ℕ} {ε A : ℤ} {c₀ : ℝ} {lo hi : ℤ}
    (hT : Tst i m d X Z x ε A c₀ lo hi) : Nec i d Z :=
  nec13 hT

/-- `ends40` -/
example {i x : ℕ} (hi21 : 21 ≤ i) (hi57 : i ≤ 57) (hx1 : 1 ≤ x) (hxm : x < 9 * 2 ^ i)
    (hx3 : x + 3 ≠ 9 * 2 ^ i) :
    ¬ (JGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i)) ∨ KGe (9 * 2 ^ i + 1) x (E39 (9 * 2 ^ i))) :=
  ends40 hi21 hi57 hx1 hxm hx3

/-- `c12_40_R13` -/
example : Field40 :=
  c12_40_R13

#print axioms x1_I_le_one
#print axioms sub_kernel
#print axioms sub_count
#print axioms sub_mass
#print axioms med_sub
#print axioms seg_cert13
#print axioms ubound_r
#print axioms red_exists
#print axioms sub_r
#print axioms cost13
#print axioms nest_sum
#print axioms claim13
#print axioms freq13
#print axioms theta13
#print axioms inv_odd
#print axioms inv_even
#print axioms refl_int13
#print axioms three_centres
#print axioms two_centres
#print axioms end_rows13
#print axioms end_tested13
#print axioms nec_even
#print axioms labC_sound
#print axioms labCn_sound
#print axioms labS_sound
#print axioms labSn_sound
#print axioms ends_sound
#print axioms cube_root_unique
#print axioms chkCT_sound
#print axioms chkT_sound
#print axioms chkJ_sound
#print axioms chkU_sound
#print axioms fin_of_runs
#print axioms fin13
#print axioms inv13
#print axioms nec13
#print axioms ends40
#print axioms c12_40_R13

end F12S.R13
