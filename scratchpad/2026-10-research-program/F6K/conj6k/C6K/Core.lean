/-! C6-KERNEL spike: a kernel-friendly lower bound for the number of distinct base-2^k digits of
n² and n³. Core Lean only (no Mathlib), so that the heavy check runs without the Mathlib oleans.

Fields: a natural number `x` is read as fields of width `w` (field i = x / 2^(w*i) % 2^w).
1. `pack`  re-packs the base-2^k digits of n², n³ into fields of width w = k+1 (one guard bit).
2. `sortB` runs a bitonic sorting network on the 2^k fields, word-parallel: each stage is a fixed number
   of big-number operations (and/or/xor/shift/sub/mul). For soundness only one fact is used: every stage
   replaces some fields by their partner fields (a conditional swap), so the set of field values never grows
   and every field of the output is a field of the input.
3. `recs` counts the records (strict new maxima) of the output fields, left to right, by divide and conquer
   on the number. The number of records of any sequence is at most its number of distinct values. -/

namespace C6K

/-- `2^t` copies of the `c`-bit pattern `x`, side by side. -/
def rep (c x : Nat) : Nat → Nat
  | 0 => x
  | t+1 => rep c x t + rep c x t * 2 ^ (c * 2 ^ t)

/-- 1 at the bottom bit of every field (width w) of index i < 2^k with bit j of i equal to 0. -/
def bot (k w j : Nat) : Nat := rep (w * 2 ^ (j+1)) (rep w 1 j) (k - (j+1))

/-- 1 at the bottom bit of every field of index i < 2^k. -/
def ones (k w : Nat) : Nat := rep w 1 k

/-- One compare-exchange stage at distance 2^j; `dsc` marks (at field bottoms) the fields sorted downwards. -/
def stage (k w j dsc x : Nat) : Nat :=
  let s := w * 2 ^ j
  let f := 2 ^ w - 1
  let bj := bot k w j
  let l := bj * f
  let a := x &&& l
  let bb := (x >>> s) &&& l
  let d := (a ||| (bj <<< k)) - bb
  let ge := (d >>> k) &&& bj
  let c := ((ge ^^^ dsc) &&& bj) * f
  let t := (a ^^^ bb) &&& c
  x ^^^ t ^^^ (t <<< s)

/-- Stages j = i-1, …, 0 of one bitonic merge. -/
def merge (k w dsc : Nat) : Nat → Nat → Nat
  | 0, x => x
  | i+1, x => merge k w dsc i (stage k w i dsc x)

/-- Merges p = 0, …, k-1 (fuel `r` counts down from k). -/
def sortB (k w : Nat) : Nat → Nat → Nat
  | 0, x => x
  | r+1, x =>
    let p := k - (r+1)
    let dsc := if p + 1 < k then ones k w ^^^ bot k w (p+1) else 0
    sortB k w r (merge k w dsc (p+1) x)

/-- Records of the 2^d fields of y, left to right, from state st = count * 2^(w+1) + (max+1). -/
def recs (w : Nat) : Nat → Nat → Nat → Nat
  | 0, y, st =>
    let v := y % 2 ^ w
    let m := st % 2 ^ (w+1)
    if m ≤ v then (st / 2 ^ (w+1) + 1) * 2 ^ (w+1) + (v+1) else st
  | d+1, y, st => recs w d (y / 2 ^ (w * 2 ^ d)) (recs w d (y % 2 ^ (w * 2 ^ d)) st)

/-- The `m` low base-2^k digits of x, re-packed into fields of width w (fuel f). -/
def pack (k w : Nat) : Nat → Nat → Nat → Nat
  | 0, _, x => x
  | f+1, m, x =>
    if m ≤ 1 then x else
    pack k w f (m/2) (x % 2 ^ (k * (m/2))) + pack k w f (m - m/2) (x / 2 ^ (k * (m/2))) * 2 ^ (w * (m/2))

/-- The word: digits of n² (l2 of them) then digits of n³ (l3), in fields of width k+1. -/
def word (k l2 l3 n : Nat) : Nat :=
  pack k (k+1) 64 l2 (n^2) + pack k (k+1) 64 l3 (n^3) * 2 ^ ((k+1) * l2)

/-- The certified lower bound on the number of distinct digits. -/
def lower (k l2 l3 n : Nat) : Nat :=
  recs (k+1) k (sortB k (k+1) k (word k l2 l3 n)) 0 / 2 ^ (k+2)

/-- Everything the kernel checks at one base 2^k. -/
def ok (k l2 l3 n : Nat) : Bool :=
  l2 + l3 == 2^k &&
  n < (2^k) ^ ((2^k - 2) / 5 + 1) &&
  (2^k) ^ (l2 - 1) ≤ n^2 && n^2 < (2^k) ^ l2 &&
  (2^k) ^ (l3 - 1) ≤ n^3 && n^3 < (2^k) ^ l3 &&
  3 * 2^k ≤ 4 * lower k l2 l3 n

/-- Design 2 count. `y` holds 2^k fields of width w = k+1, guard bits clear. `sorted2` checks
y₀ ≤ y₁ ≤ … (with y₋₁ = 0) word-parallel; `changes2` counts the i with yᵢ ≠ yᵢ₋₁ (casting out 2^w − 1). -/
def prev2 (k w y : Nat) : Nat := (y <<< w) &&& ((1 <<< (w * 2^k)) - 1)

def sorted2 (k w y : Nat) : Bool :=
  let g := ones k w <<< k
  (((y ||| g) - prev2 k w y) &&& g) == g

def changes2 (k w y : Nat) : Nat :=
  let g := ones k w <<< k
  let e := y ^^^ prev2 k w y
  ((((e ||| g) - ones k w) &&& g) >>> k) % ((1 <<< w) - 1)

/-- Design 2 re-packing: step t moves, in every group of 2^(t+1) fields, the upper half up by 2^t bits. -/
def sprMask (k t : Nat) : Nat :=
  rep ((k+1) * 2^(t+1)) (((1 <<< (k * 2^t)) - 1) <<< (k * 2^t)) (k - (t+1))

def spread (k : Nat) : Nat → Nat → Nat
  | 0, x => x
  | t+1, x => spread k t (x + (x &&& sprMask k t) * ((1 <<< 2^t) - 1))

/-- Design 2 word: digits of n² (l2 of them) then of n³, in fields of width k, then spread to width k+1. -/
def word2 (k l2 n : Nat) : Nat := spread k k (n^2 + (n^3 <<< (k * l2)))

def ok2 (k l2 l3 n : Nat) : Bool :=
  let y := sortB k (k+1) k (word2 k l2 n)
  l2 + l3 == 2^k &&
  n < (2^k) ^ ((2^k - 2) / 5 + 1) &&
  (2^k) ^ (l2 - 1) ≤ n^2 && n^2 < (2^k) ^ l2 &&
  (2^k) ^ (l3 - 1) ≤ n^3 && n^3 < (2^k) ^ l3 &&
  sorted2 k (k+1) y && 3 * 2^k ≤ 4 * changes2 k (k+1) y

end C6K
