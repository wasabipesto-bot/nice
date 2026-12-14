import Mathlib
import NicenessConjectures.Statements

/-!
# F6A.Defs: the block-reset root `root k` of base `2 ^ k` and the objects of the count
(BLUEPRINT-F6A §2; written proof `C6A/PROOF-v1.md` §1). Nothing is defined in namespace `Niceness`.
Every definition here is mirrored, name for name, by `F6A/f6a_lib.py`.
-/

namespace F6A

open Finset

/-! ## The parameters, as computable functions of `k` -/

/-- `p = b - 1`, `b = 2 ^ k` -/
def pp (k : ℕ) : ℕ := 2 ^ k - 1
/-- `L = ⌊(b + 3) / 5⌋` -/
def LL (k : ℕ) : ℕ := (2 ^ k + 3) / 5
def mu (k : ℕ) : ℕ := if k % 2 = 1 then 5 else 15
def gam (k : ℕ) : ℕ := if k % 2 = 1 then 9 else 3
/-- the canonical `j` in closed form: `4⌊k/12⌋ - (0, 1, 2)` for `k ≡ 3, 1, 2 (mod 4)` -/
def jj (k : ℕ) : ℕ := 4 * (k / 12) - (if k % 4 = 3 then 0 else if k % 4 = 1 then 1 else 2)
/-- the block length `m = μ 2^j` -/
def mm (k : ℕ) : ℕ := mu k * 2 ^ jj k
def FF (k : ℕ) : ℕ := (pp k - gam k * 2 ^ (k - jj k)) / 5
/-- the number of blocks per third -/
def ss (k : ℕ) : ℕ := FF k / mm k
def EE (k : ℕ) : ℕ := ss k * mm k
def VV (k : ℕ) : ℕ := FF k % mm k
/-- `J ∈ {1, 2}` with `J p ≡ m (mod 3)` -/
def JJ (k : ℕ) : ℕ := if (pp k + 2 * mm k) % 3 = 0 then 1 else 2
/-- `D* = (J p - m) / 3` -/
def DD (k : ℕ) : ℕ := (JJ k * pp k - mm k) / 3
/-- `v₀`: least `v` with `12 v - p - s - 6V ≥ max (6V - 66) (-30)`, raised to a multiple of 3 for even `k` -/
def v0 (k : ℕ) : ℕ :=
  let w := (pp k + ss k + 6 * VV k + (if 6 ≤ VV k then 6 * VV k - 36 else 0) - 30 + 11) / 12
  if k % 2 = 0 then w + (3 - w % 3) % 3 else w
def v2 (k : ℕ) : ℕ := v0 k - VV k
def e0 (k : ℕ) : ℤ := 12 * (v0 k : ℤ) - pp k
def e2 (k : ℕ) : ℤ := 12 * (v2 k : ℤ) - pp k
def e1 (k : ℕ) : ℤ := 6 * ((v0 k : ℤ) + v2 k) - pp k
/-- the `x ∈ [0, p)` with `3 x ≡ y (mod p)` (for `p ≡ 1 mod 3`), resp. `(y mod p) / 3` (for `3 ∣ p`) -/
def third (p : ℕ) (y : ℤ) : ℕ :=
  if p % 3 = 0 then (y % p).toNat / 3 else ((y % p).toNat + (2 * (y % p).toNat) % 3 * p) / 3
def hh (k : ℕ) : ℕ := third (pp k) (v0 k)
def zz (k : ℕ) : ℕ := third (pp k) (-((v2 k : ℤ) + mm k))
def kap0 (k : ℕ) : ℤ := (3 * (hh k : ℤ) - v0 k) / pp k
def kap2 (k : ℕ) : ℤ := ((v2 k : ℤ) + mm k + 3 * zz k) / pp k
def bet (k : ℕ) : ℕ := (mm k).choose 2
/-- the phase `a = nint (16 p / 360)` (even `k`: raised by `< 3` to `a ≡ κ₀ mod 3`) -/
def aa (k : ℕ) : ℕ :=
  let a0 := (4 * pp k + 45) / 90
  if k % 2 = 0 then a0 + ((kap0 k - a0) % 3).toNat else a0
/-- the phase `c = nint (28 p / 360)` (even `k`: raised by `< 3` to `c ≡ 1 - s - κ₂ mod 3`) -/
def cc (k : ℕ) : ℕ :=
  let c0 := (7 * pp k + 45) / 90
  if k % 2 = 0 then c0 + ((1 - (ss k : ℤ) - kap2 k - c0) % 3).toNat else c0
def TT (k ι : ℕ) : ℕ :=
  if ι = 0 then third (pp k) ((aa k : ℤ) - kap0 k - 3 * (hh k : ℤ) ^ 2)
  else if ι < ss k then
    third (pp k) (-2 - (mm k : ℤ) * v0 k - bet k - JJ k - 6 * (hh k : ℤ) * DD k
      - 3 * ((ι : ℤ) - 1) * (DD k : ℤ) ^ 2)
  else third (pp k) (1 - (ss k : ℤ) - kap2 k - (mm k : ℤ) * v2 k - bet k - cc k + 3 * (zz k : ℤ) ^ 2)
def HH (k ι : ℕ) : ℕ := if ι = 0 then hh k else if ι < ss k then DD k else zz k
def tnum (k : ℕ) : ℕ := if k % 4 = 1 then 1 else if k % 4 = 2 then 3 else 2
/-- the head `c* = ⌊b^t⌋`, `t = 1/5, 3/5, 2/5` for `k ≡ 1, 2, 3 (mod 4)` -/
def cstar (k : ℕ) : ℕ := Nat.findGreatest (fun c => c ^ 5 ≤ 2 ^ (k * tnum k)) (2 ^ k)

/-- **The root** `n_k = c* p² b^(L-3) + (b^E - 1)/p + Σ_{ι ≤ s} (H_ι + p T_ι) b^(E - ι m)`. -/
def root (k : ℕ) : ℕ :=
  cstar k * pp k ^ 2 * 2 ^ (k * (LL k - 3)) + (2 ^ (k * EE k) - 1) / pp k
    + ∑ ι ∈ range (ss k + 1), (HH k ι + pp k * TT k ι) * 2 ^ (k * (EE k - ι * mm k))

/-! ## Objects of the digit formulas -/

def oo (k : ℕ) : ℕ := LL k - 3 - EE k
def rho1 (k : ℕ) : ℕ := oo k % mm k
def rho2 (k : ℕ) : ℕ := (2 * oo k) % mm k
/-- the middle intercept (PROOF Lemma 2.2), an integer; only its class mod `p` matters -/
def dd (k : ℕ) : ℤ :=
  -(aa k : ℤ) - cc k + 2 - 3 * ss k + (mm k : ℤ) * VV k + 3 * ((hh k : ℤ) + zz k) ^ 2
    + 3 * ((ss k : ℤ) - 1) * (DD k : ℤ) ^ 2
def st (k : ℕ) : ℕ := mm k + 2 * DD k
def y10 (k : ℕ) : ℕ := 2 * zz k + (ss k - 1) * st k + mm k - 1

/-- a cube digit from its orbit value `x = l + p² Y`, `Y = y mod p`: `⌊b x / p³⌋` -/
def cdig (p : ℕ) (y : ℤ) (l : ℕ) : ℕ :=
  (y % p).toNat + if p ^ 3 ≤ p ^ 2 * (y % p).toNat + (p + 1) * l then 1 else 0
/-- a square digit from its orbit value `x = l + p Y`: `⌊b x / p²⌋` -/
def sdig (p : ℕ) (y : ℤ) (l : ℕ) : ℕ :=
  (y % p).toNat + if p ^ 2 ≤ p * (y % p).toNat + (p + 1) * l then 1 else 0

def yT0 (k i r : ℕ) : ℤ := (aa k : ℤ) - 2 * i + r * v0 k + r.choose 2
def lT0 (k r : ℕ) : ℕ := 1 + pp k * (v0 k + r)
def yT1 (k i r : ℕ) : ℤ := dd k + i - r * ((v0 k : ℤ) + v2 k) - 2 * r.choose 2
def lT1 (k r : ℕ) : ℕ := pp k ^ 2 - 2 - pp k * (v0 k + v2 k + 2 * r)
def yT2 (k i r : ℕ) : ℤ := (cc k : ℤ) + i + r * v2 k + r.choose 2
def lT2 (k r : ℕ) : ℕ := 1 + pp k * (v2 k + r)
def yS0 (k i r : ℕ) : ℤ := 2 * (hh k : ℤ) + i * st k + r
def yS1 (k i r : ℕ) : ℤ := (y10 k : ℤ) - i * st k - r

/-- used rows of a cube block: twelve positions clear above each of the three term classes -/
def rowsC (k : ℕ) : Finset ℕ :=
  (range (mm k)).filter (fun r =>
    r + 12 < mm k ∧ (r + rho1 k) % mm k + 12 < mm k ∧ (r + rho2 k) % mm k + 12 < mm k)
/-- used rows of a square block: eight positions clear above each of the two term classes -/
def rowsS (k : ℕ) : Finset ℕ :=
  (range (mm k)).filter (fun r => r + 8 < mm k ∧ (r + rho1 k) % mm k + 8 < mm k)
/-- the position of row `r` of block `i` of cube third `a` -/
def posC (k a i r : ℕ) : ℕ := (3 * ss k - (a * ss k + i)) * mm k - 1 - r
/-- the position of row `r` of block `i` of square half `a` -/
def posS (k a i r : ℕ) : ℕ := (2 * ss k - (a * ss k + i)) * mm k - 1 - r

/-! ## Phases: `3 · digit ≡ Φ + 3 · carry (mod p)` -/

def PhiT0 (k i r : ℕ) : ℤ :=
  3 * (aa k : ℤ) - 6 * i + (r / 4 : ℕ) * e0 k + 3 * (r % 4 : ℕ) * v0 k + 3 * r.choose 2
def PhiT2 (k i r : ℕ) : ℤ :=
  3 * (cc k : ℤ) + 3 * i + (r / 4 : ℕ) * e2 k + 3 * (r % 4 : ℕ) * v2 k + 3 * r.choose 2
def PhiT1 (k i r : ℕ) : ℤ :=
  (pp k : ℤ) - 3 * aa k - 3 * cc k + (VV k : ℤ) ^ 2 - 9 * ss k - 3 + 3 * i - (r / 2 : ℕ) * e1 k
    - 3 * (r % 2 : ℕ) * ((v0 k : ℤ) + v2 k) - 6 * r.choose 2
def PhiS0 (k i r : ℕ) : ℤ := 2 * (v0 k : ℤ) + i * mm k + 3 * r
def PhiS1 (k i r : ℕ) : ℤ := (EE k : ℤ) - 2 * v2 k - i * mm k - 3 - 3 * r

/-! ## The bands of the phases, the cuts of the middle third and the index sets -/

/-- lower square half: `[-2v₂ - 2m, E - 2v₂]` -/
def bS1lo (k : ℕ) : ℤ := -2 * (v2 k : ℤ) - 2 * mm k
def bS1hi (k : ℕ) : ℤ := (EE k : ℤ) - 2 * v2 k
/-- top of the odd rows of the middle third (carry included) -/
def bT1hi (k : ℕ) : ℤ :=
  (pp k : ℤ) - 3 * aa k - 3 * cc k + (VV k : ℤ) ^ 2 - 6 * ss k - 3 - 3 * ((v0 k : ℤ) + v2 k)
/-- upper square half -/
def bS0lo (k : ℕ) : ℤ := 2 * (v0 k : ℤ)
def bS0hi (k : ℕ) : ℤ := 2 * (v0 k : ℤ) + EE k + 2 * mm k
/-- third 0, rows `≡ ρ (mod 4)` -/
def bT0lo (k ρ : ℕ) : ℤ := 3 * (aa k : ℤ) + 3 * ρ * v0 k - 6 * ss k
def bT0hi (k ρ : ℕ) : ℤ := 3 * (aa k : ℤ) + 3 * ρ * v0 k + (mm k / 4 : ℕ) * (e0 k + 6 * mm k)
/-- third 2, rows `≡ ρ (mod 4)` (carry included) -/
def bT2lo (k ρ : ℕ) : ℤ := 3 * (cc k : ℤ) + 3 * ρ * v2 k
def bT2hi (k ρ : ℕ) : ℤ :=
  3 * (cc k : ℤ) + 3 * ρ * v2 k + 3 * ss k + (mm k / 4 : ℕ) * (e2 k + 6 * mm k)

def cutA (k : ℕ) : ℤ := bS1hi k + 1
def cutBlo (k : ℕ) : ℤ := bT2hi k 1 + 1
def cutBhi (k : ℕ) : ℤ := bT0lo k 2 - 4
/-- the selection of the middle third by phase -/
def selT1 (k : ℕ) (x : ℕ × ℕ) : Prop :=
  if x.2 % 2 = 1 then cutA k ≤ PhiT1 k x.1 x.2
  else cutBlo k ≤ PhiT1 k x.1 x.2 ∧ PhiT1 k x.1 x.2 ≤ cutBhi k
instance (k : ℕ) : DecidablePred (selT1 k) := fun x => by unfold selT1; infer_instance
/-- lower bound of `PhiT1` on the rows of parity `ρ` -/
def lowT1 (k ρ : ℕ) : ℤ :=
  (pp k : ℤ) - 3 * aa k - 3 * cc k + (VV k : ℤ) ^ 2 - 9 * ss k - 3 - 3 * (ρ : ℤ) * ((v0 k : ℤ) + v2 k)
    - (mm k / 2 : ℕ) * (e1 k + 6 * mm k)
/-- the number of phase values given up at the three cuts -/
def Lam (k : ℕ) : ℕ :=
  (cutA k - lowT1 k 1).toNat + (cutBlo k - lowT1 k 0).toNat
    + ((pp k : ℤ) - 3 * aa k - 3 * cc k + (VV k : ℤ) ^ 2 - 6 * ss k - 6 - cutBhi k).toNat

/-- index sets `(block, row)` -/
def IS (k : ℕ) : Finset (ℕ × ℕ) := range (ss k) ×ˢ rowsS k
def IT02 (k : ℕ) : Finset (ℕ × ℕ) :=
  range (ss k) ×ˢ (rowsC k).filter (fun r => r % 4 = 1 ∨ r % 4 = 2)
def IT1all (k : ℕ) : Finset (ℕ × ℕ) := range (ss k) ×ˢ (rowsC k).filter (fun r => 1 ≤ r)
def IT1 (k : ℕ) : Finset (ℕ × ℕ) := (IT1all k).filter (selT1 k)

/-- the formula digits -/
def fS0 (k : ℕ) (x : ℕ × ℕ) : ℕ := sdig (pp k) (yS0 k x.1 x.2) 1
def fS1 (k : ℕ) (x : ℕ × ℕ) : ℕ := sdig (pp k) (yS1 k x.1 x.2) (pp k - 1)
def fT0 (k : ℕ) (x : ℕ × ℕ) : ℕ := cdig (pp k) (yT0 k x.1 x.2) (lT0 k x.2)
def fT1 (k : ℕ) (x : ℕ × ℕ) : ℕ := cdig (pp k) (yT1 k x.1 x.2) (lT1 k x.2)
def fT2 (k : ℕ) (x : ℕ × ℕ) : ℕ := cdig (pp k) (yT2 k x.1 x.2) (lT2 k x.2)

/-- **The proved digit set**: five families of digit values of `n²`, `n³`. -/
def Gset (k : ℕ) : Finset ℕ :=
  (IS k).image (fS0 k) ∪ (IS k).image (fS1 k) ∪ (IT02 k).image (fT0 k) ∪ (IT1 k).image (fT1 k)
    ∪ (IT02 k).image (fT2 k)

/-- the side conditions under which the digit formulas hold (true for every admissible `k ≥ 36`, and
for the small members on which the statements are tested) -/
structure Side (k : ℕ) : Prop where
  k12 : 12 ≤ k
  h4 : ¬ 4 ∣ k
  Fpos : gam k * 2 ^ (k - jj k) < pp k
  s2 : 2 ≤ ss k
  Vv : VV k ≤ v0 k
  vm : v0 k + v2 k + 2 * mm k ≤ pp k
  oE : EE k + 3 ≤ LL k
  cs : cstar k + ss k + 1 ≤ 2 ^ k

end F6A
