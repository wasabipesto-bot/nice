#!/usr/bin/env python3
"""Compare the instruction list Lean printed for `F6P.progP (fun k => 1000 + k)` (Audit.lean §7, in the
audit log) with (a) my own transcription of the table (interp.table) with stored roots 1000 + k and (b) the
audited F6R program (F6R/conj6r/audit/prog.txt) with every jump target shifted by 203.
usage: compare_prog.py audit.log F6R_prog.txt"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import interp

lines = open(sys.argv[1]).read().split("\n")
start = next(i for i, l in enumerate(lines) if l.strip() == "const 101 8")
end = next(i for i in range(start, len(lines)) if lines[i].strip() == "END")
lean = []
for l in lines[start:end]:
    w = l.split()
    lean.append((w[0],) + tuple(int(x) for x in w[1:]))
mine = interp.table({k: 1000 + k for k in interp.KEYS})
f6r = interp.relocate(interp.load_f6r(sys.argv[2]), 203)
print("Lean list length", len(lean), "; mine 203 + F6R 273 =", len(mine) + len(f6r))
print("table part (0..202) equal to my transcription:", lean[:203] == mine)
print("rest (203..) equal to F6R.prog with jump targets + 203:", lean[203:] == f6r)
diff = [(i, a, b) for i, (a, b) in enumerate(zip(lean, mine + f6r)) if a != b]
print("differences:", diff[:10])
def cells(ins):
    if ins[0] == "const": return [ins[1]]
    if ins[0] in ("add", "sub", "mul", "div", "mod"): return list(ins[1:])
    if ins[0] == "jz": return [ins[1]]
    return []
print("cells named by the table:", sorted({c for ins in mine for c in cells(ins)}))
print("max cell named by F6R code:", max(c for ins in f6r for c in cells(ins)),
      "; F6R code names 101-103:", any(c in (101, 102, 103) for ins in f6r for c in cells(ins)))
print("instruction kinds in F6R code:", sorted({ins[0] for ins in f6r}))
