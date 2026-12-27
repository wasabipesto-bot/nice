# N10 referee: which declaration contains file:line, and is it in closure2? (names only)
import sys, re
sys.path.insert(0, __file__.rsplit("/", 1)[0])
import port
t, ch = port.load()
cl = {}
for l in open(__file__.rsplit("/",1)[0] + "/closure2-names.out"):
    f, ln, n, s = l.rstrip("\n").split("\t"); cl[(f, int(ln))] = s
DECL = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+|partial\s+)*(theorem|lemma|def|abbrev|instance|structure|class|inductive)\s+([^\s:({\[]+)")
for arg in sys.argv[1:]:
    f, ln = arg.rsplit(":", 1); ln = int(ln); L = t[f].split("\n")
    i = ln - 1
    while i >= 0 and not DECL.match(L[i]): i -= 1
    print(arg, DECL.match(L[i]).group(2), f"{f}:{i+1}", cl.get((f, i + 1), "NOT in closure"))
