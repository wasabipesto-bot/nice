# N10 referee A(iii)/(v), second pass. Closure set = declarations of the audit tree in N3's compiled closure of
# `every_large_base` (n3-direct.tsv, column elb = 1, matched by module file and last name) UNION declarations
# that are new in the port (name not present in that file in N3's table) and textually reachable from the root.
# Edges from changed declarations to old declarations OUTSIDE N3's closure are listed for hand review.
# Then the one-prime search over that set. Output: names, file:line only.
import sys, re, collections, os
sys.path.insert(0, __file__.rsplit("/", 1)[0])
import port
t, ch = port.load()
Z = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
n3 = collections.defaultdict(set); n3all = collections.defaultdict(set)
for l in open(os.path.join(Z, "n3/n3-direct.tsv")):
    if l.startswith("#"): continue
    c = l.rstrip("\n").split("\t"); f = c[0].replace(".", "/") + ".lean"; last = c[2].split(".")
    nm = [x for x in last if not x.startswith("_")]
    key = ".".join(nm[-2:]) if len(nm) >= 2 else nm[-1]
    for k in (nm[-1], key):
        n3all[f].add(k)
        if c[3] == "1": n3[f].add(k)
DECL = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+|partial\s+)*(theorem|lemma|def|abbrev|instance|structure|class|inductive)\s+([^\s:({\[]+)")
ID = re.compile(r"[A-Za-z_Ͱ-Ͽ][\w'.Ͱ-Ͽ₀-₉]*")
decl, bylast = {}, collections.defaultdict(list)
for f in sorted(t):
    L = t[f].split("\n"); st = [i for i, l in enumerate(L) if DECL.match(l)] + [len(L)]
    for a, b in zip(st, st[1:]):
        n = DECL.match(L[a]).group(2); k = (f, n, a + 1)
        txt = re.sub(r"/-.*?-/", " ", "\n".join(L[a:b]), flags=re.S); txt = re.sub(r"--[^\n]*", " ", txt)
        decl[k] = txt; bylast[n.split(".")[-1]].append(k)
def status(k):
    f, n, _ = k; last = n.split(".")[-1]
    if last in n3[f] or n in n3[f]: return "in"
    if last in n3all[f] or n in n3all[f] or f not in ch: return "old-out"
    return "new"
root = [k for k in decl if k[1].endswith("every_large_base_primePow")]
CUT = set(sys.argv[1:]) if len(sys.argv) > 1 else set()
seen, stack, outedges = set(root), list(root), collections.defaultdict(set)
while stack:
    k = stack.pop()
    toks = set(m.split(".")[-1] for m in ID.findall(decl[k]))
    for tok in toks:
        for k2 in bylast.get(tok, ()):
            if k2 in seen: continue
            if (k2[0] + ":" + k2[1]) in CUT: continue
            s = status(k2)
            if s in ("in", "new"): seen.add(k2); stack.append(k2)
            elif k[0] in ch and k2[0] != k[0] or (k[0] in ch and status(k) == "new"):
                outedges[k2].add(k[1])
print("# root", root, "| closure decls", len(seen), "| new-in-port", sum(1 for k in seen if status(k) == "new"))
print("## old declarations outside N3's closure named by a changed/new declaration (candidates, by hand):", len(outedges))
for k2 in sorted(outedges): print(f"   {k2[0]}:{k2[2]}\t{k2[1]}\t<- {sorted(outedges[k2])[:4]}")
PAT = {
 "familyPrimePow": r"family_primePow",
 "primeHyp": r"\.Prime\b|Nat\.Prime|\bPrime\s+\w",
 "b_eq_pow": r"\b(b|B\.b|D\.b)\s*=\s*[\w₀-₉]+\s*\^",
 "two_pow_eq": r"=\s*2\s*\^|2\s*\^\s*[\w₀-₉]+\s*=[^=]",
 "even_b": r"(Even|Odd)\s+\(?\s*(b|B\.b|D\.b)\b",
 "otherFamily": r"powTwoFamily|ppFamily|family_even",
 "prime_two": r"prime_two",
 "factor": r"IsPrimePow|primeFactors|factorization|Nat\.factors|minFac|divisors",
 "log2b": r"Nat\.log\s+2\s+\(?\s*(b|B\.b)|Nat\.size|log2",
 "PScaleDyadic": r"PScale|Dyadic|dyadic",
 "pow_dvd": r"pow_dvd_pow_iff|Prime\.dvd|dvd_prime_pow|eq_pow_of|Prime\.eq_one|Coprime\.pow|coprime_pow",
}
hits = collections.defaultdict(list)
for k in sorted(seen):
    for tag, rx in PAT.items():
        if re.search(rx, decl[k]): hits[tag].append(k)
for tag in PAT:
    print(f"## {tag}: {len(hits[tag])}")
    for k in hits[tag]: print(f"   {k[0]}:{k[2]}\t{k[1]}\t{status(k)}" + ("\t[changed file]" if k[0] in ch else ""))
(open(__file__.rsplit("/",1)[0] + "/closure2-names.out", "w") if not CUT else open(__file__.rsplit("/",1)[0] + "/closure2-cut-names.out", "w")).write("".join(f"{k[0]}\t{k[2]}\t{k[1]}\t{status(k)}\n" for k in sorted(seen)))
