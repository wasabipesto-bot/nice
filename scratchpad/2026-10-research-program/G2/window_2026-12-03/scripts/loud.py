#!/usr/bin/env python3
"""loud.py DEMOUX_LOG REF_LOG: the fault lines (loud / pass / equal / clean) of a fault test on the RX 9070 XT and on
the RTX 3060, as message shapes (digits replaced by #, the test-name prefix and RADV's conformance warning removed),
side by side; prints SAME or DIFF per line and a verdict."""
import re, sys
def lines(p):
    out = []
    for l in open(p, errors="replace"):
        l = l.replace("WARNING: radv is not a conformant Vulkan implementation, testing use only.", "")
        l = re.sub(r"^test \S+ \.\.\. ", "", l).strip()
        if l and not l.startswith(("START", "END", "test result")) and re.search(r"(?i)loud|accounts pass|equal|differs|wrap|panicked|refused|clean", l):
            out.append(l)
    return out
def shape(l): return re.sub(r"\d+", "#", l)
a, b = lines(sys.argv[1]), lines(sys.argv[2])
sa, sb = [shape(x) for x in a], [shape(x) for x in b]
diff = 0
for i in range(max(len(sa), len(sb))):
    x = sa[i] if i < len(sa) else "<none>"; y = sb[i] if i < len(sb) else "<none>"
    ok = x == y; diff += not ok
    print(("SAME " if ok else "DIFF ") + x[:200] + ("" if ok else "\n     3060: " + y[:200]))
print(f"VERDICT {'same messages' if diff == 0 else str(diff) + ' lines differ in shape'} ({len(a)} lines demoux, {len(b)} lines RTX 3060)")
