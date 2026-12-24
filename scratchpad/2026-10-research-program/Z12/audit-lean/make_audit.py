# R3 audit: write our check file AuditR3.lean. The pinned text (the author's Basic.lean and the conj1 block of
# Statements.lean at 7eb2feab, the revision this program's packages pin) is re-elaborated verbatim in a fresh
# namespace DanR3 and identified with the package's Niceness.conj1 by Iff.rfl.
import sys
basic, stmts, out = sys.argv[1:4]
B = open(basic, encoding="utf-8").read().split("\n")
S = open(stmts, encoding="utf-8").read().split("\n")
i0 = B.index("namespace Niceness"); i1 = B.index("end Niceness")
body = "\n".join(B[i0 + 1:i1])
j0 = next(i for i, l in enumerate(S) if l.startswith("def conj1 : Prop :="))
j1 = j0
while S[j1].strip() != "": j1 += 1
# include the doc comment above conj1
k = j0
while not S[k - 1].startswith("/-! ### 1."): k -= 1
conj1 = "\n".join(S[k:j1])
txt = ("/- R3 audit file (ours, not the package's). Imports all of Mathlib and the package's final module, re-elaborates\n"
       "   the pinned definitions (Basic.lean and the conj1 block of Statements.lean at revision 7eb2feab) verbatim\n"
       "   inside a fresh namespace `DanR3`, and checks that the package's `Niceness.conj1` is the same proposition\n"
       "   (`Iff.rfl`: definitional unfolding, checked by the kernel). Then prints the final theorem and its axioms. -/\n"
       "import Mathlib\nimport NicenessConjectures.Statements\nimport Joined\n\n"
       "namespace DanR3\n" + body + "\n" + conj1 + "\n\nend DanR3\n\n"
       "example : Niceness.conj1 := Niceness.conjecture_one\n\n"
       "theorem r3_same_statement : Niceness.conj1 ↔ DanR3.conj1 := Iff.rfl\n\n"
       "theorem r3_dan_conj1 : DanR3.conj1 := Niceness.conjecture_one\n\n"
       "theorem r3_expanded : ∃ B : ℕ, ∀ b ∈ DanR3.powTwoFamily, B ≤ b →\n"
       "    DanR3.Q b 2 3 1 ≤ (b / 2) * (b / 2 - 1) * DanR3.Q b 2 3 0 := r3_dan_conj1\n\n"
       "#check @Niceness.conjecture_one\n#print Niceness.conj1\n#print DanR3.conj1\n#print DanR3.Q\n#print DanR3.AtLevel\n"
       "#print DanR3.PairBalanced\n#print DanR3.evenDoubled\n#print DanR3.oddDoubled\n#print DanR3.sieveRoots\n"
       "#print DanR3.lengthRoots\n#print DanR3.DigitSumOK\n#print DanR3.rootBound\n#print DanR3.word\n#print DanR3.len\n"
       "#print DanR3.powTwoFamily\n"
       "#print axioms Niceness.conjecture_one\n#print axioms r3_same_statement\n#print axioms r3_dan_conj1\n"
       "#print axioms r3_expanded\n")
open(out, "w", encoding="utf-8").write(txt)
print("lines of pinned Basic body:", i1 - i0 - 1, "conj1 block lines:", j1 - k)
