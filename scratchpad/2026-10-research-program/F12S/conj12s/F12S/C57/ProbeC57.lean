import F12S.C57.Engines
import F12S.Next.Defs

/-!
# F12S.C57.ProbeC57: data tests of the C57 window claims (DESIGN-C57.md §1(b), "`#guard` tests before any proof")

`#guard`s only (evaluated by the elaborator; nothing added to the trusted base). At small m only: the size
conditions of the engines are disregarded, so these test the shape of the window claims, not the bounds.
1. `short_Z_eq_lab` on data.
2. For five real class digits x of each of the six classes `Six` (m in the low thousands, `Adm m`, Q·x³ ≢ T
   trivially, m outside `Exc57`'s shapes), two equal labels in every window [a, a + 49m/500) at six a.
3. The `pair_raw` instances used by `zero_half` (f = 1, half-integral centre s, D odd, v even), and
   `zero_half`'s conclusion at an instance with H ∣ tD and 2|drift| < scale.
-/

namespace F12S.C57
open F12S F12S.C70 F12S.Next Lumen.Wall

/-! ## 1. `short_Z_eq_lab` -/
#guard [(30, 7), (49, 12), (2001, 546), (2024, 1008)].all fun (m, x) =>
  ((List.range 61).map (fun i => (i : ℤ) - 30)).all fun k =>
    Lumen.SixClasses.Z m ((x : ℤ) ^ 3) k == lab m ((x : ℤ) ^ 3) k

/-! ## 2. Class digits: the windows -/

/-- two equal labels among positions a, …, a + ⌊(49m − 1)/500⌋ (those j with 500(j − a) < 49m) -/
def winOK (m X a : ℤ) : Bool :=
  let L := (List.range ((49 * m - 1) / 500 + 1).toNat).map fun i => lab m X (a + i)
  !(decide L.Nodup)

/-- (m, x, g, Q, T) is a class digit: gcd(m, x²) = g and Q·x³ ≡ ±T (mod g·m) -/
def inCls (m x g Q T : ℕ) : Bool :=
  gN m x == g && (((Q : ℤ) * (x : ℤ) ^ 3 - T) % ((g : ℤ) * m) == 0 || ((Q : ℤ) * (x : ℤ) ^ 3 + T) % ((g : ℤ) * m) == 0)

/-- five class digits per row of `Six`, found by search over m ≥ 2001 with `Adm m`, outside `Exc57` -/
def samples : List ((ℕ × ℕ × ℕ) × List (ℕ × ℕ)) :=
  [((3,1,9),  [(2001, 546), (2004, 327), (2013, 81), (2076, 741), (2091, 729)]),
   ((4,1,8),  [(2004, 2002), (2016, 94), (2024, 2022), (2028, 46), (2032, 546)]),
   ((4,2,16), [(2004, 1000), (2016, 50), (2024, 1010), (2028, 44), (2032, 294)]),
   ((4,1,16), [(2004, 20), (2068, 52), (2076, 716), (2108, 288), (2116, 768)]),
   ((7,1,49), [(2023, 994), (2044, 35), (2051, 238), (2121, 973), (2128, 287)]),
   ((8,1,64), [(2008, 1000), (2024, 1008), (2056, 1024), (2072, 108), (2088, 344)])]

/- the rows are those of `Six`, in order -/
#guard samples.map (·.1) == Six
/- every sample is a class digit of its row, admissible (5 ∤ m, m ≢ 2 mod 4) -/
#guard samples.all fun (c, l) => l.all fun (m, x) =>
  inCls m x c.1 c.2.1 c.2.2 && m % 5 != 0 && m % 4 != 2 && 1 ≤ x && x < m
/- the windows -/
#guard samples.all fun (_, l) => l.all fun (m, x) =>
  ([-50, 0, 1, 17, (m : ℤ) / 2, (m : ℤ)] : List ℤ).all fun a => winOK m ((x : ℤ) ^ 3) a

/-! ## 3. `zero_half`'s `pair_raw` instances -/

/-- raw(right s 1 D j) − raw(left s 1 D j) − j·drift ≡ 0 (mod scale·(m+1)) at m = gDH, X = mB + gt,
B = g(Hv − t(s−1))/2 (the wall equation g·t·(s−1) + 2B = gHv), s odd, D odd, v even, j odd -/
def pairOK (g D H t s v j : ℤ) : Bool :=
  let m := g * D * H
  let B := g * ((H * v - t * (s - 1)) / 2)
  let X := m * B + g * t
  (raw m X (right s 1 D j) - raw m X (left s 1 D j) - j * drift m D (g * t)) % (scale m * (m + 1)) == 0

#guard ([3, 7] : List ℤ).all fun g => ([1, 3, 5] : List ℤ).all fun D => ([4, 5, 9] : List ℤ).all fun H =>
  ([-3, 3, -7] : List ℤ).all fun t => ([-3, -1, 1, 3, 5] : List ℤ).all fun s =>
  ([-2, 0, 2] : List ℤ).all fun v => ([1, 3] : List ℤ).all fun j => pairOK g D H t s v j

/- the position identities left(s+2D) = right(s), right(s+2D, 1) = right(s, 3) -/
#guard ([-5, -1, 1, 7] : List ℤ).all fun s => ([1, 3, 5] : List ℤ).all fun D =>
  left (s + 2 * D) 1 D 1 == right s 1 D 1 && right (s + 2 * D) 1 D 1 == right s 1 D 3

/- `zero_half`'s conclusion at g = 3, D = H = 101 (H ∣ tD), t = ±3: 2|drift| < scale, s odd, v even -/
#guard ([3, -3] : List ℤ).all fun t => ([-1, 1, 3, 9] : List ℤ).all fun s => ([-2, 0, 4] : List ℤ).all fun v =>
  let g : ℤ := 3; let D : ℤ := 101; let H : ℤ := 101
  let m := g * D * H
  let B := g * ((H * v - t * (s - 1)) / 2)
  let X := m * B + g * t
  decide (2 * |drift m D (g * t)| < scale m) &&
  (digit m X (left s 1 D 1) == digit m X (right s 1 D 1) ||
   digit m X (right s 1 D 1) == digit m X (right s 1 D 3))

end F12S.C57
