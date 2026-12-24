# N4: which identifiers used by the N4 Lean modules are declared in more than one of the namespaces they open?
# Reads Lean sources as text only (declaration lines and namespace lines); runs nothing of the package.
import re, sys, os, collections
PK = "src-df752ab/conjectures/submissions/1-perfperfperf/Niceness-1-Lean-494"
G = "audit-lean/gen39"
used = """D Z size weight mass mass_pos mass_add mass_half heads headPair good weight_good weight_bounds headOK
LegalBand Bag law roots len len_eq_log lt_pow_len A powTwoFamily rootLen mem_sieveRoots fitsPowers build_band high
HighLaw mixed independent normalized mean lowWord counts paired_valid pair_len expose_low high_first transfer
inventory_bound changed changed_card unchanged mean_start mass_one startCost decouple full_sieve guard_room D_mono
fits size_sub large_base head_band slots Position headScale bandBlock Progression paired lowDigits dig
low_first inventory_start exterior decouple_relative class_estimate high_law failures low_failures""".split()
decl = collections.defaultdict(set)
files = [os.path.join(PK, f) for f in os.listdir(PK) if f.endswith(".lean")]
files += [os.path.join(PK, "NicenessConjectures", f) for f in os.listdir(os.path.join(PK, "NicenessConjectures")) if f.endswith(".lean")]
gen = set(f for f in os.listdir(G) if f.endswith(".lean"))
files += [os.path.join(PK, f) for f in sorted(gen) if not os.path.exists(os.path.join(PK, f))]
for f in files:
    base = os.path.basename(f)
    path = os.path.join(G, base) if base in gen else f
    ns = []
    for line in open(path, encoding="utf-8"):
        m = re.match(r"\s*namespace\s+(\S+)", line)
        if m: ns.append(m.group(1)); continue
        m = re.match(r"\s*end\s+(\S+)\s*$", line)
        if m and ns and ns[-1] == m.group(1): ns.pop(); continue
        m = re.match(r"\s*(?:private\s+|protected\s+|noncomputable\s+|@\[[^\]]*\]\s*)*(?:theorem|lemma|def|abbrev|structure|inductive|class|instance)\s+([^\s:({\[]+)", line)
        if m:
            name = m.group(1)
            full = ".".join(ns + [name])
            last = name.split(".")[-1]
            if "private" in line.split(name)[0]: continue
            decl[last].add((".".join(ns) + ("." + ".".join(name.split(".")[:-1]) if "." in name else ""), base))
opened = {"Niceness", "Niceness.Audit", "Niceness.Audit.Low", "Niceness.Audit.Completion", "Niceness.C3", "Niceness.Audit.Exterior"}
for u in used:
    hits = sorted(x for x in decl.get(u, ()) if x[0] in opened)
    allh = sorted(decl.get(u, ()))
    flag = "AMBIGUOUS" if len({h[0] for h in hits}) > 1 else ("none-in-opened" if not hits else "ok")
    if flag != "ok":
        print(u, flag, hits if hits else allh[:6])
print("checked", len(used))
