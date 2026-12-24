import F12S.C43.Final
import F12S.Probe
import F12S.C57.ProbeC57

/-!
# F12S.C43.ProbeC43: data tests for the C43 discharge (DESIGN-ROUND4.md §2.2, "Data tests before proofs")

`#guard`s only (evaluated by the elaborator; nothing added to the trusted base). Below 1.02·10¹⁰ Theorem L₀ need not
hold, so these test the definitions and the dispatch, and the engines' pair identities and conclusions at small
instances (size conditions disregarded), not the bounds.
1. `piPart` against a computable twin (Π = {2, 3} for g = 3, 9; {2} for g = 4, 8; {2, 7} for g = 7).
2. A Boolean twin of `TabL`, the order of `ElevenT` the dispatch relies on, per-class shapes at hand-picked m.
3. Class digits with a long end at small m against the twin of `TabL` (information only: `#eval`).
4. `scaled_q` / `zero_half_q`: the `pair_raw` instances with q ≠ 1 and their conclusions at small instances.
-/

namespace F12S.C43
open F12S F12S.C70 F12S.Next F12S.C55 F12S.C57 Lumen.Wall

/-! ## 1. `piPart` -/

/-- the exponent of p in n (n > 0), by division -/
def vpB (p : ℕ) : ℕ → ℕ → ℕ
  | 0, _ => 0
  | k + 1, n => if n ≠ 0 ∧ n % p = 0 then vpB p k (n / p) + 1 else 0

/-- computable twin of `piPart` -/
def piPartB (g m : ℕ) : ℕ :=
  2 ^ vpB 2 64 m * (if g = 3 ∨ g = 9 then 3 ^ vpB 3 64 m else 1) * (if g = 7 then 7 ^ vpB 7 64 m else 1)

/-- sample m: products of small powers of 2, 3, 5, 7, 11 -/
def mSamples : List ℕ :=
  (List.range 5).flatMap fun a => (List.range 4).flatMap fun b => (List.range 3).flatMap fun c =>
    ([1, 11, 13] : List ℕ).map fun h => 2 ^ a * 3 ^ b * 7 ^ c * h

#guard piPartB 3 (8 * 9 * 7 * 11) == 72
#guard piPartB 4 (8 * 9 * 7 * 11) == 8
#guard piPartB 7 (8 * 9 * 49 * 11) == 8 * 49
#guard piPartB 9 (3 ^ 5 * 13) == 3 ^ 5
#guard piPartB 8 (3 ^ 5 * 13) == 1
/- `piPart` itself (via `Nat.factorization`, evaluated through `padicValNat`) agrees with the twin -/
#guard ([3, 4, 7, 8, 9] : List ℕ).all fun g => mSamples.all fun m => piPart g m == piPartB g m

/-! ## 2. `TabL`: a Boolean twin and the dispatch's row order -/

def isPrimeN (P : ℕ) : Bool := 2 ≤ P && (List.range' 2 (P - 2)).all fun d => P % d != 0
def isGPb (G m : ℕ) : Bool := m % G == 0 && isPrimeN (m / G)
def isPow2b (m : ℕ) : Bool := m != 0 && m == 2 ^ vpB 2 64 m
def isGPow2b (G m : ℕ) : Bool := m % G == 0 && isPow2b (m / G)
def pow3Wb (m B : ℕ) (c : ℕ → ℕ → Bool) : Bool :=
  let f := vpB 3 64 m; let W := m / 3 ^ f
  m != 0 && W ≤ B && c f W
def form4216 (m : ℕ) : Bool := let e := vpB 2 64 m; let H := m / 2 ^ e; m != 0 && 4 ≤ e && H ≤ 2177
def form9227 (m : ℕ) : Bool :=
  let e := vpB 2 64 m; let f := vpB 3 64 m; let H := m / (2 ^ e * 3 ^ f)
  m != 0 && 2 ≤ f && (e, f) != (0, 2) && H ≤ 2688

/-- twin of `TabL`, row by row in the order of `ElevenT` -/
def tabLb (g Q T m : ℕ) : Bool :=
  match (g, Q, T) with
  | (3,1,9) => isGPb 3 m || isGPow2b 3 m
  | (4,1,8) => isGPb 4 m || isGPb 8 m || isPow2b m
  | (4,1,16) => isGPb 4 m
  | (4,2,16) => isGPb 4 m || isGPb 8 m || form4216 m
  | (7,1,49) => isGPow2b 7 m
  | (8,1,64) => false
  | (9,1,27) | (9,3,27) => isGPow2b 9 m || pow3Wb m 2688 (fun f _ => 3 ≤ f)
  | (9,1,54) | (9,2,54) => (g, Q, T) == (9,2,54) && isGPb 9 m ||
      pow3Wb m 10560 (fun f W => W % 4 == 0 || (W % 2 == 1 && 3 ≤ f))
  | (9,2,27) => isGPb 9 m || form9227 m
  | _ => false

/- the dispatch of `c12_43L0_holds` reads `ElevenT` in this order -/
#guard ElevenT == [(3,1,9), (4,1,8), (4,1,16), (4,2,16), (7,1,49), (8,1,64), (9,1,27), (9,1,54), (9,2,27),
  (9,2,54), (9,3,27)]
/- per-class shapes at hand-picked m -/
#guard tabLb 3 1 9 (3 * 101) && tabLb 3 1 9 (3 * 1024) && !tabLb 3 1 9 (3 * 9 * 101)
#guard tabLb 4 1 8 (8 * 101) && tabLb 4 1 8 4096 && !tabLb 4 1 8 (16 * 101)
#guard tabLb 4 1 16 (4 * 101) && !tabLb 4 1 16 (8 * 101)
#guard tabLb 4 2 16 (16 * 2177) && !tabLb 4 2 16 (16 * 2179) && tabLb 4 2 16 (8 * 2179)
#guard tabLb 7 1 49 (7 * 2 ^ 20) && !tabLb 7 1 49 (49 * 2 ^ 20)
#guard !tabLb 8 1 64 (8 * 101) && !tabLb 8 1 64 512
#guard tabLb 9 1 27 (9 * 2 ^ 10) && tabLb 9 3 27 (27 * 2688) && !tabLb 9 1 27 (9 * 2689)
#guard tabLb 9 1 54 (27 * 4 * 101) && !tabLb 9 1 54 (9 * 101) && tabLb 9 1 54 (27 * 101)
#guard tabLb 9 2 27 (9 * 101) && tabLb 9 2 27 (2 * 9 * 101) && !tabLb 9 2 27 (9 * 2689 * 2)
#guard tabLb 9 2 54 (9 * 2689) && !tabLb 9 1 54 (9 * 2689)

/-! ## 3. Class digits with a long end at small m (information: Theorem L₀ is not claimed here) -/

/-- (m, x, row) for admissible m in [lo, hi), class digits of a row of `ElevenT` with a long end -/
def longClassDigits (lo hi : ℕ) : List (ℕ × ℕ × (ℕ × ℕ × ℕ)) :=
  (List.range' lo (hi - lo)).flatMap fun m =>
    if m % 5 == 0 || m % 4 == 2 then [] else
    (List.range' 1 (m - 1)).flatMap fun x =>
      (ElevenT.filter fun c => inCls m x c.1 c.2.1 c.2.2).filterMap fun c =>
        if bar m ≤ jEnd (m + 1) x || bar m ≤ kEnd (m + 1) x then some (m, x, c) else none

#eval let l := longClassDigits 2001 2041
  (l.length, (l.filter fun (m, _, c) => tabLb c.1 c.2.1 c.2.2 m).length, l.take 12)

/-! ## 4. The type H engines with a general q -/

/-- `pair_raw` at m = gDH, q·X = mB + gt (X = (mB + gt)/q), B = g(Hv − t(s−1))/2: raw(right) − raw(left) − j·drift
≡ 0 (mod scale·(m+1)), s odd, q·D odd, v even, j odd (instances with q ∣ mB + gt only) -/
def pairQ (g q D H t s v j : ℤ) : Bool :=
  let m := g * D * H
  let B := g * ((H * v - t * (s - 1)) / 2)
  let X := (m * B + g * t) / q
  (m * B + g * t) % q != 0 ||
  (raw m X (right s q D j) - raw m X (left s q D j) - j * drift m D (g * t)) % (scale m * (m + 1)) == 0

#guard ([3, 7] : List ℤ).all fun g => ([1, 3] : List ℤ).all fun q => ([1, 5] : List ℤ).all fun D =>
  ([4, 9] : List ℤ).all fun H => ([-3, 3, -6] : List ℤ).all fun t => ([-3, 1, 3, 5] : List ℤ).all fun s =>
  ([-2, 0, 2] : List ℤ).all fun v => ([1, 3] : List ℤ).all fun j => pairQ g q D H t s v j

/- the position identities with q: left(s+2qD) = right(s), right(s+2qD, 1) = right(s, 3) (`zero_half_q`) -/
#guard ([-5, -1, 1, 7] : List ℤ).all fun s => ([1, 3] : List ℤ).all fun q => ([1, 3, 5] : List ℤ).all fun D =>
  left (s + 2 * q * D) q D 1 == right s q D 1 && right (s + 2 * q * D) q D 1 == right s q D 3

/- `zero_half_q`'s conclusion at g = 3, q = 3, D = H = 101 (H ∣ tqD), t = ±3 -/
#guard ([3, -3] : List ℤ).all fun t => ([-1, 1, 3, 9] : List ℤ).all fun s => ([-2, 0, 4] : List ℤ).all fun v =>
  let g : ℤ := 3; let q : ℤ := 3; let D : ℤ := 101; let H : ℤ := 101
  let m := g * D * H
  let B := g * ((H * v - t * (s - 1)) / 2)
  let X := (m * B + g * t) / q
  (m * B + g * t) % q == 0 && decide (2 * |drift m D (g * t)| < scale m) &&
  (digit m X (left s q D 1) == digit m X (right s q D 1) ||
   digit m X (right s q D 1) == digit m X (right s q D 3))

/- `scaled_q`'s conclusion at g = 3, q = 3, D = 5, H = 101 (2(c+2)² ≤ H at c = 5, H ∤ tqD), t = ±1, ±2 -/
#guard ([1, -1, 2, -2] : List ℤ).all fun t => ([-1, 1, 3, 9, 51] : List ℤ).all fun s =>
  ([-2, 0, 4] : List ℤ).all fun v =>
  let g : ℤ := 3; let q : ℤ := 3; let D : ℤ := 5; let H : ℤ := 101; let c : ℤ := 5
  let m := g * D * H
  let B := g * ((H * v - t * (s - 1)) / 2)
  let X := (m * B + g * t) / q
  (m * B + g * t) % q == 0 && decide (2 * |t| * (m + 1) ≤ c * m) &&
  ([1, 3, 5] : List ℤ).any fun r =>
    digit m X (left s q D r) == digit m X (right s q D r) ||
    digit m X (left s q D (3 * r)) == digit m X (right s q D (3 * r))

end F12S.C43
