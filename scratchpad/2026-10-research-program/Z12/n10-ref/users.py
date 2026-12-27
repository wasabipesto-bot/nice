# N10 referee: for each name given, the declarations of the port (in the closure2 set) whose text names it
# (last-component match). Output names only.
import sys, re, collections
sys.path.insert(0, __file__.rsplit("/", 1)[0])
import port
t, ch = port.load()
cl = set()
for l in open(__file__.rsplit("/",1)[0] + "/closure2-names.out"):
    f, ln, n, s = l.rstrip("\n").split("\t"); cl.add((f, int(ln)))
DECL = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+|partial\s+)*(theorem|lemma|def|abbrev|instance|structure|class|inductive)\s+([^\s:({\[]+)")
D = []
for f in sorted(t):
    L = t[f].split("\n"); st = [i for i, l in enumerate(L) if DECL.match(l)] + [len(L)]
    for a, b in zip(st, st[1:]):
        txt = re.sub(r"/-.*?-/", " ", "\n".join(L[a+1:b] + [L[a].split(DECL.match(L[a]).group(2),1)[1]]), flags=re.S); txt = re.sub(r"--[^\n]*", " ", txt)
        D.append((f, a + 1, DECL.match(L[a]).group(2), txt))
for name in sys.argv[1:]:
    rx = re.compile(r"(?<![\w'])(?:[\w']+\.)*" + re.escape(name) + r"(?![\w'₀-₉])")
    us = [(f, ln, n) for f, ln, n, txt in D if rx.search(txt)]
    print(name, "<-", "; ".join(f"{n} ({f}:{ln}{'' if (f,ln) in cl else ', NOT in closure'})" for f, ln, n in us))
