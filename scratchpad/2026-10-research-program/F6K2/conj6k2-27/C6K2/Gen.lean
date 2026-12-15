import Lean
import C6K2.Core2
import C6K2.Split
import C6K2.Roots
/-! conj6k2: the UNTRUSTED literal builder (merged from the C6-KERNEL2 leg's `Gen`, `GenS`, `GenP`).
Elaboration-time commands compute values with the interpreter (GMP-backed `Nat`) and add them to the environment
as `def NAME : Nat := <literal>` (or a list of stages). Nothing here is trusted: every literal it adds appears
only in an equation that the kernel checks by `decide +kernel` in a `K*` module, and the masks may be anything
(the soundness lemma `C6K2.chain_sound` holds for every list of stages).
* `#c6pre OUT k l2 N`              : OUT := pre k l2 N (N names a root of Roots.lean, e.g. `C6K2.root23`).
* `#c6spread OUT PREV k t u`       : OUT := spreadD k t u PREV.
* `#c6pack PRE k "f" q`            : PRE_P<q> := Σ_{i ≤ k} mask(q(k+1)+i) <<< i, the masks of stages q(k+1) … of
                                      the compact certificate file f (written by gen/benes.c), spread to fields of
                                      width k+1 (so the mask of stage s sits at bit s mod (k+1) of every field).
* `#c6packf PRE k "f" q`           : PRE_P<q> := the number whose little-endian bytes are the file f, which must have
                                      (k+1)·2^k/8 bytes (written by gen/pack.c: the same value `#c6pack` computes,
                                      packed outside the interpreter; added for k = 26, where `#c6pack` would
                                      exceed the step timeout).
* `#c6pchunk OUT PREV k s0 s1 PRE` : OUT_L := [(j_s, PRE_P<s/(k+1)> >>> (s mod (k+1))) | s0 ≤ s < s1] and
                                      OUT := runL k OUT_L PREV. The masks are taken from the pack literals (the
                                      certificate file is read once, by `#c6pack`).
* k = 27 leg: `#c6rootf`, `#c6mul`, `#c6pre3`, `#c6ones`, `#c6shl`, `#c6prev2` (below, before `#c6pchunk`).
Each command prints the bit length of the value it adds and its residue mod 2^61 − 1, so that an independent
regeneration can be compared (logs/). -/

open Lean Elab Command

namespace C6K2.Gen

/-- Mirrors of the Core2/Split functions with explicit sharing (for the interpreter). -/
def repI (c x : Nat) : Nat → Nat
  | 0 => x
  | t+1 => let r := repI c x t; r + (r <<< (c * 2 ^ t))
def botI (k w j : Nat) : Nat := repI (w * 2 ^ (j+1)) (repI w 1 j) (k - (j+1))
def cstageI (k w j m x : Nat) : Nat :=
  if j < k then
    let s := w * 2 ^ j
    let c := (m &&& botI k w j) * (2 ^ w - 1)
    let t := (x ^^^ (x >>> s)) &&& c
    x ^^^ t ^^^ (t <<< s)
  else x
def runLI (k : Nat) : List (Nat × Nat) → Nat → Nat
  | [], x => x
  | p :: L, x => runLI k L (cstageI k (k+1) p.1 p.2 x)
def sprMaskI (k t : Nat) : Nat :=
  repI ((k+1) * 2^(t+1)) (((1 <<< (k * 2^t)) - 1) <<< (k * 2^t)) (k - (t+1))
def spreadDI (k t : Nat) : Nat → Nat → Nat
  | 0, x => x
  | u+1, x => spreadDI k t u (x + (x &&& sprMaskI k (t+u)) * ((1 <<< 2^(t+u)) - 1))

/-- Little-endian bytes [lo, hi) as a number (divide and conquer; `fuel` bounds the depth, 64 is ample). -/
def natOfBytes (b : ByteArray) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | fuel+1, lo, hi =>
    if hi - lo ≤ 8 then Id.run do
      let mut acc := 0
      for i in [0:hi-lo] do
        acc := acc ||| ((b.get! (lo + i)).toNat <<< (8 * i))
      return acc
    else
      let mid := lo + (hi - lo) / 2
      natOfBytes b fuel lo mid ||| (natOfBytes b fuel mid hi <<< (8 * (mid - lo)))

/-- The same value as `natOfBytes`, faster in the interpreter (used by `#c6packf`): blocks of 8 bytes are read by
the compiled `ByteArray.toUInt64LE!`; the split point keeps the left part a nonempty multiple of 8 bytes. Measured
on `cert/p21_0.bin` (5.8 MB): equal values, 3.3 s against 11.6 s. -/
def natOfBytes8 (b : ByteArray) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | fuel+1, lo, hi =>
    if hi - lo = 8 then (b.extract lo hi).toUInt64LE!.toNat
    else if hi - lo < 8 then Id.run do
      let mut acc := 0
      for i in [0:hi-lo] do
        acc := acc ||| ((b.get! (lo + i)).toNat <<< (8 * i))
      return acc
    else
      let mid := lo + 8 * max 1 ((hi - lo) / 16)
      natOfBytes8 b fuel lo mid ||| (natOfBytes8 b fuel mid hi <<< (8 * (mid - lo)))

/-- 2^k bits (bit i = entry i) to fields of width w (entry i at bit w*i). -/
def spreadW (k w x : Nat) : Nat := Id.run do
  let mut y := x
  for t' in [0:k] do
    let t := k - 1 - t'
    let hiPat := ((1 <<< (2^t)) - 1) <<< (2^t)
    let mask := repI (w * 2^(t+1)) hiPat (k - (t+1))
    let hi := y &&& mask
    y := (y ^^^ hi) ||| (hi <<< ((w - 1) * 2^t))
  return y

/-- The distance exponent of stage s of the Beneš schedule: 2^(k−1), …, 2, 1, 2, …, 2^(k−1). -/
def schedJ (k s : Nat) : Nat := if s < k then k - 1 - s else s - (k - 1)

def maskOf (bytes : ByteArray) (k s : Nat) : Nat :=
  let nb := 2 ^ k / 8
  spreadW k (k+1) (natOfBytes bytes 64 (s * nb) ((s+1) * nb))

/-- The roots, by name (calls the compiled definitions of Roots.lean; no `evalConst`). -/
def rootOf (n : Name) : Option Nat :=
  if n == ``C6K2.root21 then some C6K2.root21
  else if n == ``C6K2.root22 then some C6K2.root22
  else if n == ``C6K2.root23 then some C6K2.root23
  else if n == ``C6K2.root25 then some C6K2.root25
  else if n == ``C6K2.root26 then some C6K2.root26
  else none

def litOf (n : Name) : CoreM Nat := do
  match (← getConstInfo n).value? with
  | some (.lit (.natVal v)) => return v
  | _ => throwError "not a literal definition: {n}"

def addDefn (n : Name) (ty val : Expr) : CoreM Unit := do
  let dv : DefinitionVal := {
    name := n
    levelParams := []
    type := ty
    value := val
    hints := ReducibilityHints.regular 1
    safety := DefinitionSafety.safe }
  addDecl (Declaration.defnDecl dv)

def tstamp (msg : String) : CoreM Unit := do
  let t ← IO.monoMsNow
  IO.println s!"[c6] {t} ms {msg}"

def m61 : Nat := 2 ^ 61 - 1

def addLit (n : Name) (v : Nat) : CoreM Unit := do
  addDefn n (mkConst ``Nat) (mkRawNatLit v)
  IO.println s!"[lit] {n} bits {v.log2 + 1} mod_2^61-1 {v % m61}"

elab "#c6pre " out:ident k:num l2:num nn:ident : command => liftCoreM do
  tstamp "pre start"
  let n ← match rootOf nn.getId with
    | some v => pure v
    | none => throwError "unknown root {nn.getId}"
  IO.println s!"[root] {nn.getId} bits {n.log2 + 1} mod_2^61-1 {n % m61}"
  let n2 := n * n
  addLit out.getId (n2 + ((n2 * n) <<< (k.getNat * l2.getNat)))
  tstamp "pre added"

elab "#c6spread " out:ident prev:ident k:num t:num u:num : command => liftCoreM do
  tstamp "spread start"
  let x ← litOf prev.getId
  addLit out.getId (spreadDI k.getNat t.getNat u.getNat x)
  tstamp "spread added"

elab "#c6pack " pre:ident k:num f:str q:num : command => liftCoreM do
  let k := k.getNat; let q := q.getNat
  tstamp s!"pack {q} start"
  let bytes ← IO.FS.readBinFile f.getString
  unless bytes.size = (2 * k - 1) * (2 ^ k / 8) do
    throwError "certificate file {f.getString}: {bytes.size} bytes, expected {(2 * k - 1) * (2 ^ k / 8)}"
  let mut P := 0
  for i in [0:k+1] do
    let s := q * (k+1) + i
    if s < 2 * k - 1 then P := P ||| (maskOf bytes k s <<< i)
  addLit (pre.getId.appendAfter s!"_P{q}") P
  tstamp "pack added"

elab "#c6packf " pre:ident k:num f:str q:num : command => liftCoreM do
  let k := k.getNat; let q := q.getNat
  tstamp s!"packf {q} start"
  let bytes ← IO.FS.readBinFile f.getString
  unless bytes.size = (k + 1) * (2 ^ k / 8) do
    throwError "pack file {f.getString}: {bytes.size} bytes, expected {(k + 1) * (2 ^ k / 8)}"
  addLit (pre.getId.appendAfter s!"_P{q}") (natOfBytes8 bytes 64 0 bytes.size)
  tstamp "packf added"

/-! k = 27 leg (style 3 in gen/mkk.py). The root is a literal read from a file, and `pre`, `sorted2`, `changes2` are
checked against further checkpoints (`C6K2/Split3.lean`). As everywhere in this file, every value added here is
untrusted: the root is the witness the theorem is about (whatever its origin), and every other literal appears only
in an equation that the kernel checks by `decide +kernel`. -/

/-- `#c6rootf OUT k "f"`: OUT := the number whose little-endian bytes are the file f (any size; written by
gen/rootgen.c). -/
elab "#c6rootf " out:ident k:num f:str : command => liftCoreM do
  tstamp "rootf start"
  let bytes ← IO.FS.readBinFile f.getString
  let n := natOfBytes8 bytes 64 0 bytes.size
  IO.println s!"[root] {out.getId} k {k.getNat} file_bytes {bytes.size} bits {n.log2 + 1} mod_2^61-1 {n % m61}"
  addLit out.getId n
  tstamp "rootf added"

/-- `#c6mul OUT A B`: OUT := A * B (A, B literal definitions). -/
elab "#c6mul " out:ident a:ident b:ident : command => liftCoreM do
  tstamp "mul start"
  let x ← litOf a.getId
  let y ← litOf b.getId
  addLit out.getId (x * y)
  tstamp "mul added"

/-- `#c6pre3 OUT Q2 Q3 k l2`: OUT := Q2 + (Q3 <<< (k * l2)). -/
elab "#c6pre3 " out:ident q2:ident q3:ident k:num l2:num : command => liftCoreM do
  tstamp "pre3 start"
  let x ← litOf q2.getId
  let y ← litOf q3.getId
  addLit out.getId (x + (y <<< (k.getNat * l2.getNat)))
  tstamp "pre3 added"

/-- `#c6ones OUT k`: OUT := ones k (k+1) (1 at the bottom of every field of width k+1). -/
elab "#c6ones " out:ident k:num : command => liftCoreM do
  tstamp "ones start"
  addLit out.getId (repI (k.getNat + 1) 1 k.getNat)
  tstamp "ones added"

/-- `#c6shl OUT A s`: OUT := A <<< s. -/
elab "#c6shl " out:ident a:ident s:num : command => liftCoreM do
  tstamp "shl start"
  let x ← litOf a.getId
  addLit out.getId (x <<< s.getNat)
  tstamp "shl added"

/-- `#c6prev2 OUT Y k`: OUT := prev2 k (k+1) Y. -/
elab "#c6prev2 " out:ident y:ident k:num : command => liftCoreM do
  tstamp "prev2 start"
  let x ← litOf y.getId
  let k := k.getNat; let w := k + 1
  addLit out.getId ((x <<< w) &&& ((1 <<< (w * 2 ^ k)) - 1))
  tstamp "prev2 added"

elab "#c6pchunk " out:ident prev:ident k:num s0:num s1:num pre:ident : command => liftCoreM do
  let k := k.getNat; let o := out.getId
  tstamp s!"pchunk {o} start"
  let x ← litOf prev.getId
  let pairTy := mkAppN (mkConst ``Prod [levelZero, levelZero]) #[mkConst ``Nat, mkConst ``Nat]
  let mut L : List (Nat × Nat) := []
  let mut Le : Expr := mkApp (mkConst ``List.nil [levelZero]) pairTy
  for s' in [0:s1.getNat - s0.getNat] do
    let s := s1.getNat - 1 - s'
    let j := schedJ k s
    let pn := pre.getId.appendAfter s!"_P{s / (k+1)}"
    let P ← litOf pn
    L := (j, P >>> (s % (k+1))) :: L
    let pe := mkAppN (mkConst ``Nat.shiftRight) #[mkConst pn, mkRawNatLit (s % (k+1))]
    Le := mkAppN (mkConst ``List.cons [levelZero]) #[pairTy,
      mkAppN (mkConst ``Prod.mk [levelZero, levelZero]) #[mkConst ``Nat, mkConst ``Nat, mkRawNatLit j, pe], Le]
  addDefn (o.appendAfter "_L") (mkApp (mkConst ``List [levelZero]) pairTy) Le
  let y := runLI k L x
  tstamp s!"pchunk computed"
  addLit o y
  tstamp "pchunk added"

end C6K2.Gen
