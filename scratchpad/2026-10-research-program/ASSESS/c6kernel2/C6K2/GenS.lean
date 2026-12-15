import C6K2.Gen
import C6K2.Split
/-! C6-KERNEL2: untrusted literal builder for the split word.
* `#c6pre OUT k l2 N`          : OUT := pre k l2 N.
* `#c6spread OUT PREV k t u`   : OUT := spreadD k t u PREV. -/

open Lean Elab Command

namespace C6K2.Gen

def spreadDI (k t : Nat) : Nat → Nat → Nat
  | 0, x => x
  | u+1, x => spreadDI k t u (x + (x &&& sprMaskI k (t+u)) * ((1 <<< 2^(t+u)) - 1))

elab "#c6pre " out:ident k:num l2:num nn:ident : command => liftCoreM do
  tstamp "pre start"
  let env ← getEnv
  let n ← match unsafe env.evalConst Nat {} nn.getId with
    | .ok v => pure v
    | .error e => throwError "evalConst: {e}"
  let n2 := n * n
  addLit out.getId (n2 + ((n2 * n) <<< (k.getNat * l2.getNat)))
  tstamp "pre added"

elab "#c6spread " out:ident prev:ident k:num t:num u:num : command => liftCoreM do
  tstamp "spread start"
  let x ← litOf prev.getId
  addLit out.getId (spreadDI k.getNat t.getNat u.getNat x)
  tstamp "spread added"

end C6K2.Gen
