# N10 referee A(iii): upward closure (who-uses, transitively, last-name token match within the closure2 set) from
# given declarations, NOT passing through the stop names. Prints every declaration reached whose own users are
# outside the set (the frontier) and whether the final theorem is reached. Names only.
import sys, re, collections
sys.path.insert(0, __file__.rsplit("/", 1)[0])
import port
t, ch = port.load()
cl = set()
for l in open(__file__.rsplit("/",1)[0] + "/closure2-names.out"):
    f, ln, n, s = l.rstrip("\n").split("\t"); cl.add((f, int(ln)))
DECL = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+|partial\s+)*(theorem|lemma|def|abbrev|instance|structure|class|inductive)\s+([^\s:({\[]+)")
ID = re.compile(r"[A-Za-z_Ͱ-Ͽ][\w'.Ͱ-Ͽ₀-₉]*")
users = collections.defaultdict(set); names = {}
for f in sorted(t):
    L = t[f].split("\n"); s = [i for i, l in enumerate(L) if DECL.match(l)] + [len(L)]
    for a, b in zip(s, s[1:]):
        if (f, a + 1) not in cl: continue
        n = DECL.match(L[a]).group(2)
        txt = re.sub(r"--[^\n]*", " ", re.sub(r"/-.*?-/", " ", "\n".join([L[a].split(n, 1)[1]] + L[a+1:b]), flags=re.S))
        for x in set(y.split(".")[-1] for y in ID.findall(txt)): users[x].add(n)
stop = set(a for a in sys.argv[1:] if a.startswith("STOP:"))
stop = {a[5:] for a in stop}
start = [a for a in sys.argv[1:] if not a.startswith("STOP:")]
seen, st = set(start), list(start)
while st:
    n = st.pop()
    for u in users.get(n.split(".")[-1], ()):
        if u in seen or u in stop: continue
        seen.add(u); st.append(u)
print("reached", len(seen), "| final theorem reached:", "every_large_base_primePow" in seen)
print(sorted(seen))
