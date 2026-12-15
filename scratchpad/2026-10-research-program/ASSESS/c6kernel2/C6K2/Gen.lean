import Lean
import C6K2.Core2
/-! C6-KERNEL2: untrusted literal builder. Elaboration-time commands that compute values with the interpreter
(GMP-backed `Nat`) and add them to the environment as `def NAME : Nat := <literal>`. Nothing here is trusted:
every literal is only used in an equation that the kernel checks (`decide +kernel`).
* `#c6word OUT k l2 N`      : OUT := word2 k l2 N (N a compiled definition of the root).
* `#c6chunk OUT PREV k "f" s0 s1` : reads stages s0..s1-1 of the compact mask file f (written by gen/benes.c),
  adds OUT_m<s> (masks at the field bottoms, width k+1), OUT_L (the list of (j, mask) pairs) and
  OUT := runL k OUT_L PREV. -/

open Lean Elab Command

namespace C6K2.Gen

/-- Mirrors of the Core2 functions with explicit sharing (for the interpreter). -/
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
def spreadI (k : Nat) : Nat → Nat → Nat
  | 0, x => x
  | t+1, x => spreadI k t (x + (x &&& sprMaskI k t) * ((1 <<< 2^t) - 1))
def word2I (k l2 n : Nat) : Nat := let n2 := n * n; spreadI k k (n2 + ((n2 * n) <<< (k * l2)))

/-- Little-endian bytes [lo, hi) as a number (divide and conquer). -/
partial def natOfBytes (b : ByteArray) (lo hi : Nat) : Nat :=
  if hi - lo ≤ 8 then Id.run do
    let mut acc := 0
    for i in [0:hi-lo] do
      acc := acc ||| ((b.get! (lo + i)).toNat <<< (8 * i))
    return acc
  else
    let mid := lo + (hi - lo) / 2
    natOfBytes b lo mid ||| (natOfBytes b mid hi <<< (8 * (mid - lo)))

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

def schedJ (k s : Nat) : Nat := if s < k then k - 1 - s else s - (k - 1)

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

def addLit (n : Name) (v : Nat) : CoreM Unit :=
  addDefn n (mkConst ``Nat) (mkRawNatLit v)

def tstamp (msg : String) : CoreM Unit := do
  let t ← IO.monoMsNow
  IO.println s!"[c6] {t} ms {msg}"

elab "#c6word " out:ident k:num l2:num nn:ident : command => liftCoreM do
  tstamp "word start"
  let env ← getEnv
  let n ← match unsafe env.evalConst Nat {} nn.getId with
    | .ok v => pure v
    | .error e => throwError "evalConst: {e}"
  let v := word2I k.getNat l2.getNat n
  tstamp s!"word computed, bits {v.log2}"
  addLit out.getId v
  tstamp "word added"

elab "#c6chunk " out:ident prev:ident k:num f:str s0:num s1:num : command => liftCoreM do
  let k := k.getNat; let o := out.getId
  tstamp s!"chunk {o} start"
  let bytes ← IO.FS.readBinFile f.getString
  let nb := 2 ^ k / 8
  let x ← litOf prev.getId
  let mut L : List (Nat × Nat) := []
  let mut Le : Expr := mkApp (mkConst ``List.nil [levelZero])
    (mkAppN (mkConst ``Prod [levelZero, levelZero]) #[mkConst ``Nat, mkConst ``Nat])
  let pairTy := mkAppN (mkConst ``Prod [levelZero, levelZero]) #[mkConst ``Nat, mkConst ``Nat]
  -- build from the last stage backwards so that the list is in order
  for s' in [0:s1.getNat - s0.getNat] do
    let s := s1.getNat - 1 - s'
    let m := spreadW k (k+1) (natOfBytes bytes (s * nb) ((s+1) * nb))
    let mn := o.appendAfter s!"_m{s}"
    addLit mn m
    let j := schedJ k s
    L := (j, m) :: L
    Le := mkAppN (mkConst ``List.cons [levelZero]) #[pairTy,
      mkAppN (mkConst ``Prod.mk [levelZero, levelZero]) #[mkConst ``Nat, mkConst ``Nat, mkRawNatLit j, mkConst mn], Le]
  tstamp "masks added"
  addDefn (o.appendAfter "_L") (mkApp (mkConst ``List [levelZero]) pairTy) Le
  let y := runLI k L x
  tstamp s!"chunk computed, bits {y.log2}"
  addLit o y
  tstamp "chunk added"

end C6K2.Gen
