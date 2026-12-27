# N10 referee: grep the in-memory port. Usage: grep.py REGEX [context] [--files] ; prints file:line and, with
# context > 0, the matched lines (for the referee's screen only; outputs saved to files list names only).
import sys, re
sys.path.insert(0, __file__.rsplit("/", 1)[0])
import port
t, ch = port.load()
rx = re.compile(sys.argv[1]); ctx = int(sys.argv[2]) if len(sys.argv) > 2 else 0
for f in sorted(t):
    ls = t[f].split("\n")
    for i, l in enumerate(ls):
        if rx.search(l):
            if ctx < 0: print(f"{f}:{i+1}")
            else:
                print(f"== {f}:{i+1}" + (" [changed]" if f in ch else ""))
                for j in range(max(0, i - ctx), min(len(ls), i + ctx + 1)): print("   " + ls[j])
