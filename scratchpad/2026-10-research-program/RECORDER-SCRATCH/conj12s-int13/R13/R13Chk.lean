/-!
# Round 13, the checker of the finite part of `c12_40` (base 9·2^i + 1, 21 ≤ i ≤ 57): `R13Chk`

SKETCH FILE AND FROZEN DEFINITIONS (`F12S/DESIGN-ROUND13.md` Part 3). No import: core Lean only, so that the
kernel runs (`R13Run*`) need neither Mathlib nor the shared lock. No theorem, no `sorry`. A builder copies it
verbatim to `src/R13Chk.lean` as the first action of leg 0; no leg changes a definition of this file. It is a
Lean check of the assembly of a written proof from named hypotheses, not a Lean proof of conjecture 12.

The written proof: `contrib/lumen/nine-bridge/PROOF.md` (NB) §4. `m = 9·2^i`, `E = ⌈.0888m⌉`.

WHY IT LOOKS LIKE THIS. The kernel evaluates these functions on 2.9 million digits. Measured on eventeo
(`F12S/design13-work/`, B1–B5): an arithmetic step written with the notation `*`, `+`, `/`, `%` costs the kernel
about 17 µs (it unfolds the type-class projections every time), written with `Nat.mul`, `Nat.add`, `Nat.div`,
`Nat.mod`, `Nat.sub`, `Nat.gcd`, `Nat.pow`, `Nat.beq`, `Nat.ble` directly about 6 µs, and with the recursion
written through `Nat.rec` instead of pattern matching (no `brecOn`) about 4 µs. Hence the raw functions and the
hand-written recursors. Every recursion is on a fuel argument and carries its running values as arguments.
The soundness legs first prove one `rfl`-lemma per definition that restates it in ordinary notation.

* `labC`, `labCn`: the cube label of the digit `x` at the position `k ≥ 0`, resp. `k = −n`;
  `labS`, `labSn`: the square label of the high end (`ε = 1`), resp. the low end (`ε = −1`), at the address `a`.
  (S1 `lab_sound` identifies them with the package's `digit m (phase m x k / m)` and `square m x ε a`.)
* `findHi`, `findLo`: a search for a cube position and a square address with equal labels, over `fuel`
  pseudo-random positions of the window. The search is NOT trusted: a hit is accepted only after the two labels
  are recomputed and the ranges are tested (`2 ≤ k ≤ E − 5`, `1 ≤ a ≤ E − 4` high; `1 ≤ n ≤ E`, `3 ≤ a ≤ E − 2`
  low), so its soundness (S2 `ends_sound`) needs nothing about `invM`, `lcg` or the inversion of the square label.
* `exc`: for the ends on which the search finds nothing (five per exponent, NB §4), two cube positions with
  equal labels; data from `F12S/design13-work/gen13.py`, re-checked by `excOK`.
* `chkCT`: every odd `y` with `c·y³ ≡ T (mod m)`, `h·y < m` (and `3 ∤ y` for `h = 1, 2`) is found through the
  unique odd cube root modulo `2^i/f` (`f` the 2-part of `c`); the root is found by `rootAux` and then CHECKED;
  each such digit `x = h·y` other than `m − 3` must pass `endsOK`.
* `chkT`: `T = t mod m` for `t = τ − B`, `τ = τ₀, …, τ₀ + fuel − 1`; `chkJ`: the grid indices `j` of NB (3);
  `chkU`: NB (6), `6y³ ≡ t′ (mod m)` with `t′ = 12u − 1260990` (`t′ ≡ 2 mod 4` and `3 | t′`), used for `i ≤ 26`.
-/

namespace R13K

/-- `E = ⌈.0888m⌉ = ⌊(111m + 1249)/1250⌋` -/
def E (m : Nat) : Nat := Nat.div (Nat.add (Nat.mul 111 m) 1249) 1250

/-- the cube label at the position `k ≥ 0`: `⌊(m+1)·[x³(m²·C(k,2) + m·k + 1)]_{m³}/m³⌋` -/
def labC (m x k : Nat) : Nat :=
  Nat.div (Nat.mul (Nat.add m 1)
    (Nat.mod (Nat.mul (Nat.mul (Nat.mul x x) x)
        (Nat.add (Nat.add (Nat.mul (Nat.mul m m) (Nat.div (Nat.mul k (Nat.sub k 1)) 2)) (Nat.mul m k)) 1))
      (Nat.mul (Nat.mul m m) m)))
    (Nat.mul (Nat.mul m m) m)

/-- the cube label at the position `−n`, `n ≥ 1`: `C(−n, 2) = n(n+1)/2`, polynomial `m²·C − m·n + 1` -/
def labCn (m x n : Nat) : Nat :=
  Nat.div (Nat.mul (Nat.add m 1)
    (Nat.mod (Nat.mul (Nat.mul (Nat.mul x x) x)
        (Nat.add (Nat.sub (Nat.mul (Nat.mul m m) (Nat.div (Nat.mul n (Nat.add n 1)) 2)) (Nat.mul m n)) 1))
      (Nat.mul (Nat.mul m m) m)))
    (Nat.mul (Nat.mul m m) m)

/-- the square label of the high end at the address `a`: `⌊(m+1)·[x²(1 + m·a)]_{m²}/m²⌋` -/
def labS (m x a : Nat) : Nat :=
  Nat.div (Nat.mul (Nat.add m 1) (Nat.mod (Nat.mul (Nat.mul x x) (Nat.add 1 (Nat.mul m a))) (Nat.mul m m)))
    (Nat.mul m m)

/-- the square label of the low end at the address `a ≥ 1`: `⌊(m+1)·[x²(m·a − 1)]_{m²}/m²⌋` -/
def labSn (m x a : Nat) : Nat :=
  Nat.div (Nat.mul (Nat.add m 1) (Nat.mod (Nat.mul (Nat.mul x x) (Nat.sub (Nat.mul m a) 1)) (Nat.mul m m)))
    (Nat.mul m m)

/-- one Newton step for an inverse modulo `2^64`: `z·(2 − v·z)` (not trusted) -/
def nstep (v z : Nat) : Nat :=
  Nat.mod (Nat.mul z (Nat.sub 18446744073709551618 (Nat.mod (Nat.mul v z) 18446744073709551616)))
    18446744073709551616

/-- try `a, a + p2, a + 2·p2, …` (`fuel` values) for `v·a ≡ 1 (mod M)` (not trusted) -/
def liftInv (v M p2 fuel : Nat) : Nat → Nat :=
  Nat.rec (motive := fun _ => Nat → Nat) (fun a => a)
    (fun _ ih a => cond (Nat.beq (Nat.mod (Nat.mul v a) M) 1) a (ih (Nat.add a p2))) fuel

/-- an inverse of `v` modulo `M = 2^a·3^b` (`b ≤ 2`, `a ≤ 64`, `v` prime to `M`) (not trusted) -/
def invM (v M : Nat) : Nat :=
  liftInv v M (Nat.gcd M 18446744073709551616) 9
    (Nat.mod (nstep v (nstep v (nstep v (nstep v (nstep v v))))) (Nat.gcd M 18446744073709551616))

/-- one step of a 64-bit linear congruential sequence (not trusted) -/
def lcg (s : Nat) : Nat :=
  Nat.mod (Nat.add (Nat.mul s 6364136223846793005) 1442695040888963407) 18446744073709551616

/-- high end: over `fuel` positions `k = 2 + seed' % (E − 6)` (`seed' = lcg seed`, …), look for a square
address `a` with the label of the cube at `k`; `B = ⌊x²/m⌋`, `s = x² mod m`, `g = gcd(s, m)`, `M = m/g`,
`iv = (s/g)⁻¹ mod M`. Accepted only if `1 ≤ a`, `a + 4 ≤ E` and `labS m x a = labC m x k` -/
def findHi (m x E B s g M iv fuel : Nat) : Nat → Bool :=
  Nat.rec (motive := fun _ => Nat → Bool) (fun _ => false)
    (fun _ ih seed =>
      let k := Nat.add 2 (Nat.mod (lcg seed) (Nat.sub E 6))
      let z := labC m x k
      let a := Nat.mod (Nat.mul (Nat.div (Nat.mod (Nat.sub (Nat.add
        (cond (Nat.blt (Nat.add z s) m) z (Nat.sub z 1)) m) B) m) g) iv) M
      cond (and (Nat.ble 1 a) (and (Nat.ble (Nat.add a 4) E) (Nat.beq (labS m x a) z))) true (ih (lcg seed)))
    fuel

/-- low end: positions `−n`, `n = 1 + seed' % E`. Accepted only if `3 ≤ a`, `a + 2 ≤ E` and
`labSn m x a = labCn m x n` -/
def findLo (m x E B s g M iv fuel : Nat) : Nat → Bool :=
  Nat.rec (motive := fun _ => Nat → Bool) (fun _ => false)
    (fun _ ih seed =>
      let n := Nat.add 1 (Nat.mod (lcg seed) E)
      let z := labCn m x n
      let a := Nat.mod (Nat.mul (Nat.div (Nat.mod (Nat.add (Nat.add
        (cond (Nat.blt z s) z (Nat.sub z 1)) B) 1) m) g) iv) M
      cond (and (Nat.ble 3 a) (and (Nat.ble (Nat.add a 2) E) (Nat.beq (labSn m x a) z))) true (ih (lcg seed)))
    fuel

/-- the exception table: `(x, side, p, q)`, `side = 1` high (`2 ≤ p < q ≤ E − 5`, equal cube labels at `p`, `q`),
`side = 0` low (`1 ≤ p < q ≤ E`, equal cube labels at `−p`, `−q`). The frozen table: 185 entries, five for each
exponent, written by `F12S/design13-work/mkruns.py` from the result of `gen13.py` (copy: `exc.lean.txt`) -/
def exc (i : Nat) : List (Nat × Nat × Nat × Nat) :=
  cond (Nat.beq i 21) [(12582914, 1, 262139, 262148), (12582914, 0, 262140, 262149), (18874366, 1, 130, 2178), (18874366, 0, 126, 2174), (6291458, 1, 1280, 1792)] (
  cond (Nat.beq i 22) [(25165822, 1, 524285, 524294), (25165822, 0, 524282, 524291), (12582910, 1, 897, 3201), (37748734, 1, 898, 3202), (37748734, 0, 894, 3198)] (
  cond (Nat.beq i 23) [(50331650, 1, 1048571, 1048580), (50331650, 0, 1048572, 1048581), (75497470, 1, 262128, 262164), (75497470, 0, 262124, 262160), (25165826, 1, 512, 2560)] (
  cond (Nat.beq i 24) [(100663294, 1, 2097149, 2097158), (100663294, 0, 2097146, 2097155), (50331646, 1, 2049, 4097), (150994942, 1, 524272, 524308), (150994942, 0, 524268, 524304)] (
  cond (Nat.beq i 25) [(201326594, 1, 4194299, 4194308), (201326594, 0, 4194300, 4194309), (301989886, 1, 1048560, 1048596), (301989886, 0, 1048556, 1048592), (100663298, 1, 1048558, 1048594)] (
  cond (Nat.beq i 26) [(402653182, 1, 8388605, 8388614), (402653182, 0, 8388602, 8388611), (201326590, 1, 2097135, 2097171), (603979774, 1, 2097136, 2097172), (603979774, 0, 2097132, 2097168)] (
  cond (Nat.beq i 27) [(805306370, 1, 16777211, 16777220), (805306370, 0, 16777212, 16777221), (1207959550, 1, 4194288, 4194324), (1207959550, 0, 4194284, 4194320), (402653186, 1, 4194286, 4194322)] (
  cond (Nat.beq i 28) [(1610612734, 1, 33554429, 33554438), (1610612734, 0, 33554426, 33554435), (805306366, 1, 8388591, 8388627), (2415919102, 1, 8388592, 8388628), (2415919102, 0, 8388588, 8388624)] (
  cond (Nat.beq i 29) [(3221225474, 1, 67108859, 67108868), (3221225474, 0, 67108860, 67108869), (4831838206, 1, 16777200, 16777236), (4831838206, 0, 16777196, 16777232), (1610612738, 1, 16777198, 16777234)] (
  cond (Nat.beq i 30) [(6442450942, 1, 134217725, 134217734), (6442450942, 0, 134217722, 134217731), (3221225470, 1, 33554415, 33554451), (9663676414, 1, 33554416, 33554452), (9663676414, 0, 33554412, 33554448)] (
  cond (Nat.beq i 31) [(12884901890, 1, 268435451, 268435460), (12884901890, 0, 268435452, 268435461), (19327352830, 1, 67108848, 67108884), (19327352830, 0, 67108844, 67108880), (6442450946, 1, 67108846, 67108882)] (
  cond (Nat.beq i 32) [(25769803774, 1, 536870909, 536870918), (25769803774, 0, 536870906, 536870915), (12884901886, 1, 134217711, 134217747), (38654705662, 1, 134217712, 134217748), (38654705662, 0, 134217708, 134217744)] (
  cond (Nat.beq i 33) [(51539607554, 1, 1073741819, 1073741828), (51539607554, 0, 1073741820, 1073741829), (77309411326, 1, 268435440, 268435476), (77309411326, 0, 268435436, 268435472), (25769803778, 1, 268435438, 268435474)] (
  cond (Nat.beq i 34) [(103079215102, 1, 2147483645, 2147483654), (103079215102, 0, 2147483642, 2147483651), (51539607550, 1, 536870895, 536870931), (154618822654, 1, 536870896, 536870932), (154618822654, 0, 536870892, 536870928)] (
  cond (Nat.beq i 35) [(206158430210, 1, 4294967291, 4294967300), (206158430210, 0, 4294967292, 4294967301), (309237645310, 1, 1073741808, 1073741844), (309237645310, 0, 1073741804, 1073741840), (103079215106, 1, 1073741806, 1073741842)] (
  cond (Nat.beq i 36) [(412316860414, 1, 8589934589, 8589934598), (412316860414, 0, 8589934586, 8589934595), (206158430206, 1, 2147483631, 2147483667), (618475290622, 1, 2147483632, 2147483668), (618475290622, 0, 2147483628, 2147483664)] (
  cond (Nat.beq i 37) [(824633720834, 1, 17179869179, 17179869188), (824633720834, 0, 17179869180, 17179869189), (1236950581246, 1, 4294967280, 4294967316), (1236950581246, 0, 4294967276, 4294967312), (412316860418, 1, 4294967278, 4294967314)] (
  cond (Nat.beq i 38) [(1649267441662, 1, 34359738365, 34359738374), (1649267441662, 0, 34359738362, 34359738371), (824633720830, 1, 8589934575, 8589934611), (2473901162494, 1, 8589934576, 8589934612), (2473901162494, 0, 8589934572, 8589934608)] (
  cond (Nat.beq i 39) [(3298534883330, 1, 68719476731, 68719476740), (3298534883330, 0, 68719476732, 68719476741), (4947802324990, 1, 17179869168, 17179869204), (4947802324990, 0, 17179869164, 17179869200), (1649267441666, 1, 17179869166, 17179869202)] (
  cond (Nat.beq i 40) [(6597069766654, 1, 137438953469, 137438953478), (6597069766654, 0, 137438953466, 137438953475), (3298534883326, 1, 34359738351, 34359738387), (9895604649982, 1, 34359738352, 34359738388), (9895604649982, 0, 34359738348, 34359738384)] (
  cond (Nat.beq i 41) [(13194139533314, 1, 274877906939, 274877906948), (13194139533314, 0, 274877906940, 274877906949), (19791209299966, 1, 68719476720, 68719476756), (19791209299966, 0, 68719476716, 68719476752), (6597069766658, 1, 68719476718, 68719476754)] (
  cond (Nat.beq i 42) [(26388279066622, 1, 549755813885, 549755813894), (26388279066622, 0, 549755813882, 549755813891), (13194139533310, 1, 137438953455, 137438953491), (39582418599934, 1, 137438953456, 137438953492), (39582418599934, 0, 137438953452, 137438953488)] (
  cond (Nat.beq i 43) [(52776558133250, 1, 1099511627771, 1099511627780), (52776558133250, 0, 1099511627772, 1099511627781), (79164837199870, 1, 274877906928, 274877906964), (79164837199870, 0, 274877906924, 274877906960), (26388279066626, 1, 274877906926, 274877906962)] (
  cond (Nat.beq i 44) [(105553116266494, 1, 2199023255549, 2199023255558), (105553116266494, 0, 2199023255546, 2199023255555), (52776558133246, 1, 549755813871, 549755813907), (158329674399742, 1, 549755813872, 549755813908), (158329674399742, 0, 549755813868, 549755813904)] (
  cond (Nat.beq i 45) [(211106232532994, 1, 4398046511099, 4398046511108), (211106232532994, 0, 4398046511100, 4398046511109), (316659348799486, 1, 1099511627760, 1099511627796), (316659348799486, 0, 1099511627756, 1099511627792), (105553116266498, 1, 1099511627758, 1099511627794)] (
  cond (Nat.beq i 46) [(422212465065982, 1, 8796093022205, 8796093022214), (422212465065982, 0, 8796093022202, 8796093022211), (211106232532990, 1, 2199023255535, 2199023255571), (633318697598974, 1, 2199023255536, 2199023255572), (633318697598974, 0, 2199023255532, 2199023255568)] (
  cond (Nat.beq i 47) [(844424930131970, 1, 17592186044411, 17592186044420), (844424930131970, 0, 17592186044412, 17592186044421), (1266637395197950, 1, 4398046511088, 4398046511124), (1266637395197950, 0, 4398046511084, 4398046511120), (422212465065986, 1, 4398046511086, 4398046511122)] (
  cond (Nat.beq i 48) [(1688849860263934, 1, 35184372088829, 35184372088838), (1688849860263934, 0, 35184372088826, 35184372088835), (844424930131966, 1, 8796093022191, 8796093022227), (2533274790395902, 1, 8796093022192, 8796093022228), (2533274790395902, 0, 8796093022188, 8796093022224)] (
  cond (Nat.beq i 49) [(3377699720527874, 1, 70368744177659, 70368744177668), (3377699720527874, 0, 70368744177660, 70368744177669), (5066549580791806, 1, 17592186044400, 17592186044436), (5066549580791806, 0, 17592186044396, 17592186044432), (1688849860263938, 1, 17592186044398, 17592186044434)] (
  cond (Nat.beq i 50) [(6755399441055742, 1, 140737488355325, 140737488355334), (6755399441055742, 0, 140737488355322, 140737488355331), (3377699720527870, 1, 35184372088815, 35184372088851), (10133099161583614, 1, 35184372088816, 35184372088852), (10133099161583614, 0, 35184372088812, 35184372088848)] (
  cond (Nat.beq i 51) [(13510798882111490, 1, 281474976710651, 281474976710660), (13510798882111490, 0, 281474976710652, 281474976710661), (20266198323167230, 1, 70368744177648, 70368744177684), (20266198323167230, 0, 70368744177644, 70368744177680), (6755399441055746, 1, 70368744177646, 70368744177682)] (
  cond (Nat.beq i 52) [(27021597764222974, 1, 562949953421309, 562949953421318), (27021597764222974, 0, 562949953421306, 562949953421315), (13510798882111486, 1, 140737488355311, 140737488355347), (40532396646334462, 1, 140737488355312, 140737488355348), (40532396646334462, 0, 140737488355308, 140737488355344)] (
  cond (Nat.beq i 53) [(54043195528445954, 1, 1125899906842619, 1125899906842628), (54043195528445954, 0, 1125899906842620, 1125899906842629), (81064793292668926, 1, 281474976710640, 281474976710676), (81064793292668926, 0, 281474976710636, 281474976710672), (27021597764222978, 1, 281474976710638, 281474976710674)] (
  cond (Nat.beq i 54) [(108086391056891902, 1, 2251799813685245, 2251799813685254), (108086391056891902, 0, 2251799813685242, 2251799813685251), (54043195528445950, 1, 562949953421295, 562949953421331), (162129586585337854, 1, 562949953421296, 562949953421332), (162129586585337854, 0, 562949953421292, 562949953421328)] (
  cond (Nat.beq i 55) [(216172782113783810, 1, 4503599627370491, 4503599627370500), (216172782113783810, 0, 4503599627370492, 4503599627370501), (324259173170675710, 1, 1125899906842608, 1125899906842644), (324259173170675710, 0, 1125899906842604, 1125899906842640), (108086391056891906, 1, 1125899906842606, 1125899906842642)] (
  cond (Nat.beq i 56) [(432345564227567614, 1, 9007199254740989, 9007199254740998), (432345564227567614, 0, 9007199254740986, 9007199254740995), (216172782113783806, 1, 2251799813685231, 2251799813685267), (648518346341351422, 1, 2251799813685232, 2251799813685268), (648518346341351422, 0, 2251799813685228, 2251799813685264)] (
  cond (Nat.beq i 57) [(864691128455135234, 1, 18014398509481979, 18014398509481988), (864691128455135234, 0, 18014398509481980, 18014398509481989), (1297036692682702846, 1, 4503599627370480, 4503599627370516), (1297036692682702846, 0, 4503599627370476, 4503599627370512), (432345564227567618, 1, 4503599627370478, 4503599627370514)] (
  [])))))))))))))))))))))))))))))))))))))

/-- some entry of the table proves that the end `side` of `x` is shorter than `E` -/
def excOK (m x E side : Nat) : List (Nat × Nat × Nat × Nat) → Bool
  | [] => false
  | (x', sd, p, q) :: rest =>
    or (and (Nat.beq x' x) (and (Nat.beq sd side) (and (Nat.blt p q)
        (cond (Nat.beq side 1)
          (and (Nat.ble 2 p) (and (Nat.ble (Nat.add q 5) E) (Nat.beq (labC m x p) (labC m x q))))
          (and (Nat.ble 1 p) (and (Nat.ble q E) (Nat.beq (labCn m x p) (labCn m x q))))))))
      (excOK m x E side rest)

/-- both ends of the digit `x` are shorter than `E = E m` -/
def endsOK (i m x : Nat) : Bool :=
  let s := Nat.mod (Nat.mul x x) m
  let g := Nat.gcd s m
  let iv := invM (Nat.div s g) (Nat.div m g)
  and (or (findHi m x (E m) (Nat.div (Nat.mul x x) m) s g (Nat.div m g) iv 1024 x) (excOK m x (E m) 1 (exc i)))
      (or (findLo m x (E m) (Nat.div (Nat.mul x x) m) s g (Nat.div m g) iv 1024 (Nat.add x 1))
        (excOK m x (E m) 0 (exc i)))

/-- the 2-part of `c ≥ 1` (for `c < 2^fuel`) -/
def twoPart (fuel : Nat) : Nat → Nat :=
  Nat.rec (motive := fun _ => Nat → Nat) (fun _ => 1)
    (fun _ ih c => cond (Nat.beq (Nat.mod c 2) 0) (Nat.mul 2 (ih (Nat.div c 2))) 1) fuel

/-- `r` solves `c·r³ ≡ a` modulo `pw`; lift it `fuel` times to a solution modulo `pw·2^fuel` (`c`, `a` odd)
(not trusted) -/
def rootAux (c a fuel : Nat) : Nat → Nat → Nat :=
  Nat.rec (motive := fun _ => Nat → Nat → Nat) (fun _ r => r)
    (fun _ ih pw r =>
      cond (Nat.beq (Nat.mod (Nat.mul c (Nat.mul (Nat.mul r r) r)) (Nat.mul 2 pw)) (Nat.mod a (Nat.mul 2 pw)))
        (ih (Nat.mul 2 pw) r) (ih (Nat.mul 2 pw) (Nat.add r pw))) fuel

/-- the lifts `y = r + j·P`, `j = j₀, …, j₀ + fuel − 1`: each digit `x = h·y < m` with `c·y³ ≡ T (mod m)` (and
`3 ∤ y` unless `h = 3`) is `m − 3` or passes `endsOK` -/
def lifts (i m h c T P r fuel : Nat) : Nat → Bool :=
  Nat.rec (motive := fun _ => Nat → Bool) (fun _ => true)
    (fun _ ih j =>
      let y := Nat.add r (Nat.mul j P)
      and (cond (and (Nat.blt (Nat.mul h y) m)
              (and (Nat.beq (Nat.mod (Nat.mul c (Nat.mul (Nat.mul y y) y)) m) T)
                (or (Nat.beq h 3) (not (Nat.beq (Nat.mod y 3) 0)))))
            (or (Nat.beq (Nat.add (Nat.mul h y) 3) m) (endsOK i m (Nat.mul h y))) true)
        (ih (Nat.add j 1))) fuel

/-- all digits `x = h·y`, `y` odd, with `c·y³ ≡ T (mod 9·2^i)` -/
def chkCT (i h c T : Nat) : Bool :=
  let f := twoPart 16 c
  cond (or (not (Nat.beq (Nat.mod T f) 0))
          (or (Nat.beq (Nat.mod (Nat.div T f) 2) 0) (not (Nat.beq (Nat.mod T (Nat.gcd 9 c)) 0))))
    true
    (let P := Nat.div (Nat.pow 2 i) f
     let r := Nat.mod (rootAux (Nat.div c f) (Nat.div T f) (Nat.sub i 1) 2 1) P
     and (Nat.beq (Nat.mod (Nat.mul (Nat.div c f) (Nat.mul (Nat.mul r r) r)) P) (Nat.mod (Nat.div T f) P))
       (and (Nat.beq (Nat.mod r 2) 1)
         (lifts i (Nat.mul 9 (Nat.pow 2 i)) h c T P r (Nat.add (Nat.div (Nat.mul 9 f) h) 1) 0)))

/-- `t = τ − B` for `τ = τ₀, …, τ₀ + fuel − 1`, as the residue `T = (m + τ − B) mod m` -/
def chkT (i h c B fuel : Nat) : Nat → Bool :=
  Nat.rec (motive := fun _ => Nat → Bool) (fun _ => true)
    (fun _ ih τ =>
      and (chkCT i h c (Nat.mod (Nat.sub (Nat.add (Nat.mul 9 (Nat.pow 2 i)) τ) B) (Nat.mul 9 (Nat.pow 2 i))))
        (ih (Nat.add τ 1))) fuel

/-- NB (3) for the grid indices `j = j₀, …, j₀ + fuel − 1` of the row `h` (`x = h·y`): `N = j/gcd(j, 9)` and
`|t| ≤ 178` for `h = 1, 2` (`c = N`); `N = j`, `|t| ≤ 49` for `h = 3` (`c = 3N`) -/
def chkJ (i h fuel : Nat) : Nat → Bool :=
  Nat.rec (motive := fun _ => Nat → Bool) (fun _ => true)
    (fun _ ih j =>
      and (cond (Nat.beq h 3) (chkT i 3 (Nat.mul 3 j) 49 99 0) (chkT i h (Nat.div j (Nat.gcd j 9)) 178 357 0))
        (ih (Nat.add j 1))) fuel

/-- NB (6): `6y³ ≡ t′ (mod m)` with `t′ = 12u − 1260990`, `u = u₀, …, u₀ + fuel − 1` (all `t′ ≡ 6 (mod 12)`
with `|t′| < 1261000` are `u = 0, …, 210165`) -/
def chkU (i fuel : Nat) : Nat → Bool :=
  Nat.rec (motive := fun _ => Nat → Bool) (fun _ => true)
    (fun _ ih u =>
      and (chkCT i 3 6 (Nat.mod (Nat.sub (Nat.add (Nat.mul 9 (Nat.pow 2 i)) (Nat.mul 12 u)) 1260990)
            (Nat.mul 9 (Nat.pow 2 i))))
        (ih (Nat.add u 1))) fuel

end R13K
