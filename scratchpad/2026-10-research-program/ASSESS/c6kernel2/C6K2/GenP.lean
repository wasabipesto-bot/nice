import C6K2.Gen
/-! C6-KERNEL2: packed masks (untrusted literal builder). Up to k+1 stage masks share one literal: the mask of
stage s sits at bit offset s mod (k+1) of every field, in pack s / (k+1). A stage takes `P >>> (s mod (k+1))` as its
mask; `cstage` keeps only the bottom bit of the lower field of each pair, so the soundness lemma is unchanged.
* `#c6pack PRE k "f" q`               : PRE_P<q> := Σ_i mask(q(k+1)+i) <<< i.
* `#c6pchunk OUT PREV k "f" s0 s1 PRE` : OUT_L := [(j_s, PRE_P<s/(k+1)> >>> (s mod (k+1))) | s0 ≤ s < s1],
                                         OUT := runL k OUT_L PREV. -/

open Lean Elab Command

namespace C6K2.Gen

def maskOf (bytes : ByteArray) (k s : Nat) : Nat :=
  let nb := 2 ^ k / 8
  spreadW k (k+1) (natOfBytes bytes (s * nb) ((s+1) * nb))

elab "#c6pack " pre:ident k:num f:str q:num : command => liftCoreM do
  let k := k.getNat; let q := q.getNat
  tstamp s!"pack {q} start"
  let bytes ← IO.FS.readBinFile f.getString
  let mut P := 0
  for i in [0:k+1] do
    let s := q * (k+1) + i
    if s < 2 * k - 1 then P := P ||| (maskOf bytes k s <<< i)
  addLit (pre.getId.appendAfter s!"_P{q}") P
  tstamp "pack added"

elab "#c6pchunk " out:ident prev:ident k:num f:str s0:num s1:num pre:ident : command => liftCoreM do
  let k := k.getNat; let o := out.getId
  tstamp s!"pchunk {o} start"
  let bytes ← IO.FS.readBinFile f.getString
  let x ← litOf prev.getId
  let pairTy := mkAppN (mkConst ``Prod [levelZero, levelZero]) #[mkConst ``Nat, mkConst ``Nat]
  let mut L : List (Nat × Nat) := []
  let mut Le : Expr := mkApp (mkConst ``List.nil [levelZero]) pairTy
  for s' in [0:s1.getNat - s0.getNat] do
    let s := s1.getNat - 1 - s'
    let j := schedJ k s
    L := (j, maskOf bytes k s) :: L
    let pe := mkAppN (mkConst ``Nat.shiftRight) #[mkConst (pre.getId.appendAfter s!"_P{s / (k+1)}"), mkRawNatLit (s % (k+1))]
    Le := mkAppN (mkConst ``List.cons [levelZero]) #[pairTy,
      mkAppN (mkConst ``Prod.mk [levelZero, levelZero]) #[mkConst ``Nat, mkConst ``Nat, mkRawNatLit j, pe], Le]
  addDefn (o.appendAfter "_L") (mkApp (mkConst ``List [levelZero]) pairTy) Le
  let y := runLI k L x
  tstamp s!"pchunk computed, bits {y.log2}"
  addLit o y
  tstamp "pchunk added"

end C6K2.Gen
