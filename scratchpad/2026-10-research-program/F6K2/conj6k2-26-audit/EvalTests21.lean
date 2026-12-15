import C6K2.G21_n1
import C6K2.FinSplit
/-! conj6k2-26 audit, extra checks 3 and 6 at k = 21 (the new code paths). Auditor's file, not part of the package.
Core Lean only. Part A: `#eval` lines are UNTRUSTED evidence. Part B: `example … := by decide +kernel` lines are
checked by the kernel. -/

open C6K2

-- A1. the pack literal read by `#c6packf` (from gen/pack.c's file) equals what the old `#c6pack` computes from the
-- Beneš certificate cert/m21.bin, and `natOfBytes8` equals `natOfBytes` on the pack files.
#eval show Lean.CoreM _ from do
  let k := 21
  let m ← IO.FS.readBinFile "cert/m21.bin"
  let mut out : List String := []
  for q in [0:2] do
    let f ← IO.FS.readBinFile s!"cert/p21_{q}.bin"
    let lit ← C6K2.Gen.litOf (Lean.Name.mkStr `C6K2.L21 s!"p_P{q}")
    let v8 := C6K2.Gen.natOfBytes8 f 64 0 f.size
    let v1 := C6K2.Gen.natOfBytes f 64 0 f.size
    let mut P := 0
    for i in [0:k+1] do
      let s := q * (k+1) + i
      if s < 2 * k - 1 then P := P ||| (C6K2.Gen.maskOf m k s <<< i)
    out := out ++ [s!"q={q}: lit==natOfBytes8 {lit == v8}, natOfBytes8==natOfBytes {v8 == v1}, lit==old #c6pack value {lit == P}, bytes {f.size}"]
  return out

-- A2. the three parts on the package's data (expect true, true, true) and on corrupted data (expect false)
#eval show Lean.CoreM _ from do
  let c1 ← C6K2.Gen.litOf `C6K2.L21.c1
  let d1 ← C6K2.Gen.litOf `C6K2.L21.d1
  let P0 ← C6K2.Gen.litOf `C6K2.L21.p_P0
  let P1 ← C6K2.Gen.litOf `C6K2.L21.p_P1
  let L := (List.range 41).map fun s => (C6K2.Gen.schedJ 21 s, (if s / 22 = 0 then P0 else P1) >>> (s % 22))
  let Lbad := L.dropLast ++ [(20, 0)]
  let ybad := runL 21 Lbad d1
  return [
    ("finA root21 (expect true)", toString (finA 21 838861 1258291 root21)),
    ("sorted2 c1 (expect true)", toString (sorted2 21 22 c1)),
    ("changes2 c1 (expect 1622547)", toString (changes2 21 22 c1)),
    ("fin root21 c1 (expect true)", toString (fin 21 838861 1258291 root21 c1)),
    ("finA l2+1,l3-1 (expect false)", toString (finA 21 838862 1258290 root21)),
    ("finA l2-1,l3+1 (expect false)", toString (finA 21 838860 1258292 root21)),
    ("finA n = root21 * b (expect false)", toString (finA 21 838861 1258291 (root21 <<< 21))),
    ("sorted2 d1 (unsorted input word, expect false)", toString (sorted2 21 22 d1)),
    ("last stage mask zeroed: sorted2 (expect false)", toString (sorted2 21 22 ybad)),
    ("last stage mask zeroed: changes2 (any)", toString (changes2 21 22 ybad)),
    ("count on y = 0 (expect false)", toString (decide (3 * 2^21 ≤ 4 * changes2 21 22 0))),
    ("count on c1 >>> 22*2^20 (top half removed, expect false)",
      toString (decide (3 * 2^21 ≤ 4 * changes2 21 22 (c1 >>> (22 * 2^20)))))]

-- B. kernel-checked
set_option maxRecDepth 100000
-- B1. fin is the conjunction of the three parts, definitionally, for all inputs (no evaluation)
example (k l2 l3 n y : Nat) : fin k l2 l3 n y
    = ((finA k l2 l3 n && sorted2 k (k+1) y) && decide (3 * 2^k ≤ 4 * changes2 k (k+1) y)) := rfl
-- B2. each part can be false: corrupted lengths (finA), unsorted word (sorted2), too few changes (count)
example : finA 21 838862 1258290 root21 = false := by decide +kernel
example : finA 21 838860 1258292 root21 = false := by decide +kernel
example : finA 21 838861 1258291 (root21 <<< 21) = false := by decide +kernel
example : sorted2 21 (21+1) L21.d1 = false := by decide +kernel
example : sorted2 21 (21+1) (runL 21 (L21.c1_L.dropLast ++ [(20, 0)]) L21.d1) = false := by decide +kernel
example : ¬ (3 * 2^21 ≤ 4 * changes2 21 (21+1) 0) := by decide +kernel
example : ¬ (3 * 2^21 ≤ 4 * changes2 21 (21+1) (L21.c1 >>> (22 * 2^20))) := by decide +kernel
-- B3. the network output passes, and a corrupted checkpoint literal is rejected
example : changes2 21 (21+1) L21.c1 = 1622547 := by decide +kernel
example : (runL 21 L21.c1_L L21.d1 == (L21.c1 ^^^ (1 <<< 22))) = false := by decide +kernel
