# N10 referee A(iii): old declarations OUTSIDE N3's closure that carry one-prime evidence, and the closure
# declarations (closure2 set) that name them (last-component token). Names only; collisions resolved by hand.
import sys, re, collections
sys.path.insert(0, __file__.rsplit("/", 1)[0])
import port
t, ch = port.load()
st = {}
for l in open(__file__.rsplit("/",1)[0] + "/closure2-names.out"):
    f, ln, n, s = l.rstrip("\n").split("\t"); st[(f, int(ln))] = (n, s)
DECL = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+|partial\s+)*(theorem|lemma|def|abbrev|instance|structure|class|inductive)\s+([^\s:({\[]+)")
EV = re.compile(r"\.Prime\b|Nat\.Prime|\b(b|B\.b)\s*=\s*[\w₀-₉]+\s*\^|=\s*2\s*\^|(Even|Odd)\s+\(?\s*(b|B\.b)\b|prime_two|Dyadic|PScale|powTwoFamily|IsPrimePow|factorization")
D = []
for f in sorted(t):
    if f.startswith("AuxNice3") or f.startswith("Audit"): continue
    L = t[f].split("\n"); s = [i for i, l in enumerate(L) if DECL.match(l)] + [len(L)]
    for a, b in zip(s, s[1:]):
        txt = re.sub(r"--[^\n]*", " ", re.sub(r"/-.*?-/", " ", "\n".join(L[a:b]), flags=re.S))
        D.append((f, a + 1, DECL.match(L[a]).group(2), txt))
inC = [(f, ln, n, txt) for f, ln, n, txt in D if (f, ln) in st]
outs = [(f, ln, n) for f, ln, n, txt in D if (f, ln) not in st and EV.search(txt)]
print("# one-prime-evidence declarations outside the closure:", len(outs))
ID = re.compile(r"[A-Za-z_\u0370-\u03ff][\w'.\u0370-\u03ff₀-₉]*")
tok = collections.defaultdict(set)
for (g, l2, m, txt) in inC:
    for x in set(y.split(".")[-1] for y in ID.findall(txt)): tok[x].add(m)
for f, ln, n in outs:
    us = tok.get(n.split(".")[-1], set()) - {n}
    if us: print(f"{f}:{ln}\t{n}\t<- {sorted(us)[:6]}")
