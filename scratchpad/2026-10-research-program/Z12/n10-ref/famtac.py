# N10 referee A(i): declarations that mention the family and also use a tactic that can consume a hypothesis
# without naming it (simp_all, aesop, tauto, assumption, ‹›, simp [*], grind, decide, contextual simp, subst_vars).
import sys, re
sys.path.insert(0, __file__.rsplit("/", 1)[0])
import port
t, ch = port.load()
DECL = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+|partial\s+)*(theorem|lemma|def|abbrev|instance|structure|class|inductive)\s+([^\s:({\[]+)")
TAC = re.compile(r"simp_all|aesop|tauto|\bassumption\b|‹|\*\]|\bgrind\b|subst_vars|contextual|exact\?|\bdecide\b|native_decide|\binfer_instance\b|\bomega\b")
for f in sorted(t):
    L = t[f].split("\n"); s = [i for i, l in enumerate(L) if DECL.match(l)] + [len(L)]
    for a, b in zip(s, s[1:]):
        txt = "\n".join(L[a:b])
        if re.search(r"∈\s*(?:Niceness\.)?(primePowFamily|ppFamily)", txt):
            found = sorted(set(m.group(0) for m in TAC.finditer(txt)))
            if found: print(f"{f}:{a+1}\t{DECL.match(L[a]).group(2)}\t{found}")
