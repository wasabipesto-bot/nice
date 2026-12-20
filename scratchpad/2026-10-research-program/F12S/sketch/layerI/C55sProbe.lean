import Base
/-! Layer I, probe: the computational core of one c12_55s row (divisor-ranks bounds.py `cost`, error bound (1)
of PROOF.md §1), as a kernel-evaluable upper bound. COST PROBE ONLY: no soundness theorem is proved here. -/
namespace LayerI.C55s
open LayerI

def M : ℕ := 9000000000000
def S : ℕ := 1000000000000
def S2 : ℕ := S * S

/-- k-th root rounded up, by bisection with fuel (result checked by the caller's use: b^k ≥ x). -/
def krootGo (k x : ℕ) : ℕ → ℕ → ℕ → ℕ
  | 0, _, hi => hi
  | f+1, lo, hi => if hi ≤ lo + 1 then hi else
      if x ≤ ((lo + hi) / 2) ^ k then krootGo k x f lo ((lo + hi) / 2) else krootGo k x f ((lo + hi) / 2) hi
def kroot (k x : ℕ) : ℕ := krootGo k x 200 0 (2 ^ (Nat.log2 x / k + 1))

/-- x_j·S rounded up, trapezoid of integral an/ad and smoothing hn/hd. -/
def coefS (an ad hn hd j : ℕ) : ℕ :=
  cdiv ((sinU (an * j) ad).1 * (sinU (hn * j) hd).1 * PD * PD * hd * S)
       ((sinU (an * j) ad).2 * (sinU (hn * j) hd).2 * LN * LN * hn * j * j)

/-- (u, u₁) at scale S²: Σ_{|n| ≤ 4096} plus tails 2/(π²h·4096), 4/(π²h·64). -/
def normS2 (an ad hn hd : ℕ) : ℕ × ℕ :=
  (sumTo (fun j => 2 * coefS an ad hn hd (j+1) * S) 4096 0 + cdiv (2 * PD * PD * hd * S2) (LN * LN * hn * 4096),
   sumTo (fun j => 2 * coefS an ad hn hd (j+1) * sqrtUp ((j+1) * S * S)) 4096 0
     + cdiv (4 * PD * PD * hd * S2) (LN * LN * hn * 64))

/-- yy_i (scale S): y_i for 1 ≤ i ≤ 24, 0 at 0, the bound 1/(25π) standing for all l ≥ 25. -/
def yy (pn pd cn cd i : ℕ) : ℕ :=
  if i = 0 then 0 else if i ≤ 24 then coefS pn pd cn cd i else cdiv (S * PD) (25 * LN)

def maxTo (f : ℕ → ℕ) : ℕ → ℕ → ℕ
  | 0, acc => acc
  | n+1, acc => maxTo f n (max acc (f n))

/-- z_j (scale S) ≥ max_{0 ≤ i ≤ 25} yy_i (i² + j²)^(1/4), via one fourth root of the maximum of yy_i⁴ (i²+j²). -/
def zS (pn pd cn cd j : ℕ) : ℕ :=
  sqrtUp (sqrtUp (maxTo (fun i => (yy pn pd cn cd i) ^ 4 * (i * i + j * j)) 26 0))

/-- one row: returns (Err·S⁵ upper, margin·S⁵ lower numerator, denominator). -/
def errS5 (d Q dmin wn wd hn hd pn pd cn cd fn fd : ℕ) : ℕ :=
  let uu := normS2 wn wd hn hd
  let vv := normS2 pn pd cn cd
  let L := 80
  let k := 40
  -- roots, scale S
  let AS := sqrtUp (sqrtUp (cdiv (d * Q * Q * S2 * S2) M))
  let VS := kroot 6 (cdiv (d * d * Q ^ 4 * L ^ 3 * S2 * S2 * S2) (M * M * 4))
  let US := min VS (kroot 8 (cdiv (d ^ 3 * Q ^ 6 * L ^ 6 * S2 ^ 4) (M ^ 3 * 27)))
  -- center, scale S²
  let cent := 2 * sumTo (fun j => coefS wn wd hn hd (j+1) * zS pn pd cn cd (j+1)) 4096 0
      + cdiv (4 * PD * PD * hd * S2 * min pn (pd - pn) * (4096 * 4096 + k * k)) (LN * LN * hn * 64 * pd * 4096 * 4096)
  -- blocks (positive, 50 blocks of 80 after the central 40), scale S and S²
  let t := k + 50 * L
  let outer := sumTo (fun b => maxTo (fun l => coefS pn pd cn cd (k + 80 * b + l + 1)) 80 0) 50 0
      + cdiv (S * (L + t) * PD * PD * cd) (L * LN * LN * cn * t * t)
  let weighted := sumTo (fun b => maxTo (fun l => coefS pn pd cn cd (k + 80 * b + l + 1)
        * sqrtUp ((k + 80 * b + l + 1) * S * S)) 80 0) 50 0
      + cdiv (S2 * (L + 2 * t) * PD * PD * cd) (L * LN * LN * cn * t * 63)
  let b2 := maxTo (fun l => coefS pn pd cn cd (l + 1)) 40 0
  -- terms at scale S⁵
  let ax := cdiv (AS * AS * (uu.2 * (pd - pn) * wd + vv.2 * wn * pd) * S) (pd * wd)
  let sM := sqrtUp (cdiv (M * S2) dmin)
  let size := cdiv (sM * (wn * S2 + wd * uu.1) * ((pd - pn) * S2 + pd * vv.1) * fd * S2)
      (wd * pd * (fn * M - fd) * S2)
  let lead := 2 * AS * (cent * S2 + 2 * (outer * uu.2 * S + weighted * uu.1))
  let rest := US * uu.1 * vv.1 + (VS - US) * uu.1 * (b2 + 2 * outer) * S
  ax + size + lead + rest

/-- the row holds if Err < w - p: Err·S⁵ · wd·pd < (wn·pd - pn·wd)·S⁵. -/
def check55 (d Q dmin wn wd hn hd pn pd cn cd fn fd : ℕ) : Bool :=
  decide (errS5 d Q dmin wn wd hn hd pn pd cn cd fn fd * (wd * pd) < (wn * pd - pn * wd) * (S2 * S2 * S))

def ppm (d Q dmin wn wd hn hd pn pd cn cd fn fd : ℕ) : ℕ :=
  errS5 d Q dmin wn wd hn hd pn pd cn cd fn fd * 1000000 / (S2 * S2 * S)

end LayerI.C55s
