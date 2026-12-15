import F6R

/-! Auditor's extraction of `F6R.prog` (2026-12-15). Not part of the package and not part of any proof:
it prints the instruction list, one per line, for the auditor's Python interpreter. -/

def auditShow : Niceness.RAM.Instr → String
  | .const d v => s!"const {d} {v}"
  | .add d x y => s!"add {d} {x} {y}"
  | .sub d x y => s!"sub {d} {x} {y}"
  | .mul d x y => s!"mul {d} {x} {y}"
  | .div d x y => s!"div {d} {x} {y}"
  | .mod d x y => s!"mod {d} {x} {y}"
  | .load d a => s!"load {d} {a}"
  | .store a s => s!"store {a} {s}"
  | .jz x t => s!"jz {x} {t}"
  | .jmp t => s!"jmp {t}"
  | .halt => "halt"

#eval do
  for ins in F6R.prog do
    IO.println (auditShow ins)
  IO.println "END"

