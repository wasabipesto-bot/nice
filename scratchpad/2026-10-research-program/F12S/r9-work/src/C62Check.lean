import Base
/-! Layer I, part 3: the kernel checker for one phase case of the c12_62 ledger (two-lifts §3). -/
namespace LayerI.C62
open LayerI

def M : ℕ := 1000000000
def S : ℕ := 1000000000000
def S4 : ℕ := S * S * S * S

/-- the window R₀ = max(64, 32L+32). -/
def Rr (L : ℕ) : ℕ := max 64 (32 * L + 32)

/-- |x_n| upper bound, x_n = |sin(πwn) sin(πhn)|/(π² h n²), w = .08499, h = .015009. -/
def xQ (n : ℕ) : ℕ × ℕ :=
  ((sinU (8499 * n) 100000).1 * (sinU (15009 * n) 1000000).1 * PD * PD * 1000000,
   (sinU (8499 * n) 100000).2 * (sinU (15009 * n) 1000000).2 * LN * LN * 15009 * n * n)

def wQ (k N : ℕ) : ℕ × ℕ := if k = 0 then (8499, 100000) else (2 * (xQ (k * N)).1, (xQ (k * N)).2)

def excB (L N H : ℕ) : Bool := (L == 1 && N == 1 && 24 < H) || (L == 1 && N == 4 && 8 < H) || (L == 1 && N == 9)

/-- the charge factor q (exact): 1 at full cost, else min(1, (M/2T₀)² e² d² / Δ). -/
def qQ (L N r p d : ℕ) : ℕ × ℕ :=
  if p = 0 ∨ excB L N (Nat.lcm r ((2 - d % 2) * p)) = true
      ∨ ¬ (r * ((2 - d % 2) * p) * ((2 - d % 2) * p) * N ^ 3 < M) then (1, 1)
  else if (M - 60) * (M - 60) * (M - r * ((2 - d % 2) * p) * ((2 - d % 2) * p) * N ^ 3)
      ≤ 100 * M * M * (2 - d % 2) * (2 - d % 2) * d * d * r * L ^ 3 then (1, 1)
  else (100 * M * M * (2 - d % 2) * (2 - d % 2) * d * d * r * L ^ 3,
        (M - 60) * (M - 60) * (M - r * ((2 - d % 2) * p) * ((2 - d % 2) * p) * N ^ 3))

/-- |P| for P = (i - R) d + v. -/
def absP (i R d v : ℕ) : ℕ :=
  if R ≤ i then (i - R) * d + v else if v ≤ (R - i) * d then (R - i) * d - v else v - (R - i) * d
/-- |(c - i) d - v|. -/
def absQ (c i d v : ℕ) : ℕ :=
  if i ≤ c then (if v ≤ (c - i) * d then (c - i) * d - v else v - (c - i) * d) else (i - c) * d + v

/-- one term of the phase sum, as a fraction, then rounded up at scale S4. -/
def termN (L N r u k i : ℕ) : ℕ :=
  if k = 0 ∧ i = Rr L then 0 else
  let g := Nat.gcd k r
  let d := r / g
  let v := (k * u % r) / g
  let p1 := absP i (Rr L) d v
  let p2 := absQ (k * L + Rr L) i d v
  let h1 := hatQ p1 d
  let h2 := hatQ p2 d
  let q := qQ L N r p1 d
  let s := sqrtLo (d * S * S)
  let w := wQ k N
  cdiv (w.1 * (h1.1 * h2.1 * (100 * M) + (100 + 53 * k * L) * h1.2 * h2.2) * q.1 * S * S4)
       (w.2 * h1.2 * h2.2 * (100 * M) * q.2 * s)

def sumN (L N r u : ℕ) : ℕ :=
  sumTo (fun k => sumTo (fun i => termN L N r u k i) (2 * Rr L + 1) 0) 33 0

/-! the common part -/
def uN : ℕ := sumTo (fun n => cdiv (2 * (xQ (n+1)).1 * S4) (xQ (n+1)).2) 4096 0
    + cdiv (2 * PD * PD * 1000000 * S4) (LN * LN * 15009 * 4096)
def D1N : ℕ := sumTo (fun n => cdiv (2 * (xQ (n+1)).1 * sqrtUp ((n+1) * S * S) * S4) ((xQ (n+1)).2 * S)) 4096 0
    + cdiv (4 * PD * PD * 1000000 * S4) (LN * LN * 15009 * 64)
def KsN : ℕ := sumTo (fun j => cdiv (S4 * S) ((j+1) * sqrtLo ((j+1) * S * S))) 64 0
def KN : ℕ := cdiv (2 * (2 * PD * PD * M * M) * (4 * KsN + S4)) (4 * (LN * LN * (M - 2) * (M - 2)))
def sL : ℕ := sqrtLo (M * S * S)
def sU : ℕ := sqrtUp (M * S * S)
def CN : ℕ := cdiv ((KN * 8499 * 3 * M + (M - 2) * 100000 * D1N) * S) (3 * 100000 * M * sL)
    + cdiv (sU * (8499 * S4 + 100000 * uN) * 20) (S * 100000 * (M - 60))
def DN (L N r : ℕ) : ℕ :=
  cdiv ((3 * M * KN * uN + (2 * M + 2) * D1N * S4) * sqrtUp (r * max L N * S * S)) (3 * M * S4 * sL)
def TN (L N : ℕ) : ℕ :=
  cdiv (2 * PD ^ 3 * M * M * S4) (LN ^ 3 * (M - 2) * (M - 2) * N * L * L * 1024)
  + cdiv ((8499 * S4 + 100000 * uN) * 8 * M * M * PD ^ 4)
      (100000 * 3 * LN ^ 4 * (M - 2) * (M - 2) * (Rr L - 32 * L - 1) ^ 3)

def totalN (L N r u : ℕ) : ℕ := CN + DN L N r + TN L N + sumN L N r u

/-- the check: total < w a² at scale S4, a = (M-2)/(2M), w = 8499/100000. -/
def check62 (L N r u : ℕ) : Bool :=
  decide (totalN L N r u * (100000 * 4 * M * M) < 8499 * (M - 2) * (M - 2) * S4)

/-- ratio in millionths (for reporting only). -/
def ratioPPM (L N r u : ℕ) : ℕ := totalN L N r u * (100000 * 4 * M * M) * 1000000 / (8499 * (M - 2) * (M - 2) * S4)

end LayerI.C62
