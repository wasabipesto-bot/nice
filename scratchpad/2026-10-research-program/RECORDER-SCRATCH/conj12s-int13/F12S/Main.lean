import F12S.Assembly
import F12S.Endpoints

/-!
# F12S: the main theorem (`DESIGN.md` §4, leg 3)

`Niceness.conj12` from the 19 recorded results alone: the endpoint facts are proved (`F12S.endpoints`,
`F12S/Endpoints.lean`).
-/

namespace F12S

/-- **Conjecture 12 (Dan Stoyell's `Niceness.conj12`) from the 19 recorded results of the chain.** -/
theorem conj12_of_inputs (I : Inputs) : Niceness.conj12 :=
  conj12_of_inputs_E I endpoints

end F12S
