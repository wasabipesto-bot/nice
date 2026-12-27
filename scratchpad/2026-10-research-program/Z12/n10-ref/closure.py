# N10 referee A(iii)/(v): textual over-approximate dependency closure in the port of the root
# `every_large_base_primePow` (identifiers matched by last name component; local names over-match, which only
# enlarges the closure), then a search of that closure for one-prime evidence. Outputs names and file:line only.
import sys, re, collections
sys.path.insert(0, __file__.rsplit("/", 1)[0])
import port
t, ch = port.load()
DECL = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+|partial\s+)*(theorem|lemma|def|abbrev|instance|structure|class|inductive)\s+([^\s:({\[]+)")
ID = re.compile(r"[A-Za-z_Ͱ-Ͽ][\w'.Ͱ-Ͽ₀-₉]*")
decl = {}           # key (file, name, line) -> body lines
bylast = collections.defaultdict(list)
for f in sorted(t):
    if f.startswith("Audit") : continue
    L = t[f].split("\n"); st = [i for i, l in enumerate(L) if DECL.match(l)] + [len(L)]
    for a, b in zip(st, st[1:]):
        n = DECL.match(L[a]).group(2); k = (f, n, a + 1)
        body = L[a:b]
        # strip comments
        txt = re.sub(r"/-.*?-/", " ", "\n".join(body), flags=re.S); txt = re.sub(r"--[^\n]*", " ", txt)
        decl[k] = (txt, body)
        bylast[n.split(".")[-1]].append(k)
        # structure fields: register field names to the structure
        if DECL.match(L[a]).group(1) in ("structure", "class"):
            for fl in re.findall(r"^\s+(\w+)\s*:", txt, flags=re.M): bylast[fl].append(k)
root = [k for k in decl if k[1].endswith("every_large_base_primePow")]
seen, stack = set(root), list(root)
while stack:
    k = stack.pop()
    toks = set()
    for m in ID.findall(decl[k][0]):
        for part in (m.split(".")[-1], m.split(".")[-2] if "." in m else None):
            if part: toks.add(part)
    for tok in toks:
        for k2 in bylast.get(tok, ()):
            if k2 not in seen: seen.add(k2); stack.append(k2)
print("# root", root, "closure decls", len(seen), "of", len(decl))
PAT = {
 "familyPrimePow": r"family_primePow",
 "primeHyp": r"\.Prime\b|Nat\.Prime|Prime\s+\w",
 "b_eq_pow": r"\bb\s*=\s*\w+\s*\^|=\s*\w+\s*\^\s*\w+\s*\)|\.b\s*=\s*2\s*\^",
 "two_pow_eq": r"=\s*2\s*\^|2\s*\^\s*\w+\s*=",
 "even_b": r"Even\s+\(?\s*(b|B\.b)\b|Odd\s+\(?\s*(b|B\.b)\b",
 "powTwoFamily": r"powTwoFamily|ppFamily",
 "prime_two": r"prime_two",
 "isPrimePow": r"IsPrimePow|primeFactors|factorization|Nat\.factors|minFac",
 "log2b": r"Nat\.log\s+2\s+\(?\s*(b|B\.b)|log\s*2\s*b|Nat\.size|log2",
 "PScale": r"PScale|Dyadic|dyadic",
 "pow_dvd_iff": r"pow_dvd_pow_iff|Prime\.dvd|dvd_prime_pow|eq_pow_of|pow_dvd_pow_iff|Nat\.Coprime\.pow|coprime_pow",
 "decide_mod": r"decide|native_decide",
}
hits = collections.defaultdict(list)
for k in sorted(seen):
    txt, body = decl[k]
    for tag, rx in PAT.items():
        if re.search(rx, txt): hits[tag].append(k)
for tag in PAT:
    print(f"## {tag}: {len(hits[tag])}")
    for k in hits[tag]: print(f"   {k[0]}:{k[2]}\t{k[1]}" + ("\t[changed file]" if k[0] in ch else ""))
open(__file__.rsplit("/",1)[0] + "/closure-names.out", "w").write("".join(f"{k[0]}\t{k[2]}\t{k[1]}\n" for k in sorted(seen)))
