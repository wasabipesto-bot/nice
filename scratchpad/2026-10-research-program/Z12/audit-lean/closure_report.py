#!/usr/bin/env python3
# R3 audit (ours): the dependency closure of Niceness.conjecture_one, from the declaration table that our
# ClosureR3.lean wrote out of the compiled environment (eventeo-logs/decls-all.tsv), plus the import closure of the
# module Joined from the import lines of the sources (text). Text only; nothing is compiled here.
# Output: closure-conjecture_one-modules.tsv, closure-conjecture_one-decls.tsv, closure-summary.txt (stdout).
import os, re, sys, collections

D = os.path.dirname(os.path.abspath(__file__))
PK = os.path.join(D, "..", "src-df752ab", "conjectures", "submissions", "1-perfperfperf", "Niceness-1-Lean-494")
GEN = os.path.join(D, "gen39")
COR = os.path.join(D, "..", "src-df752ab", "conjectures", "submissions", "1-perfperfperf", "corollaries")

rows = []
hdr = None
for l in open(os.path.join(D, "eventeo-logs", "decls-all.tsv"), encoding="utf-8"):
    l = l.rstrip("\n")
    if l.startswith("# "):
        hdr = l[2:].split("\t")
        continue
    f = l.split("\t")
    if len(f) != len(hdr):
        print("BAD LINE", repr(l[:120]))
        continue
    rows.append(dict(zip(hdr, f)))
print("declarations in the table:", len(rows), "| columns:", hdr)

gen = sorted(x[:-5] for x in os.listdir(GEN) if x.endswith(".lean"))
order = [l.strip() for l in open(os.path.join(D, "eventeo-logs", "order.txt")) if l.strip()]
def mclass(m):
    if m.startswith("NicenessConjectures."):
        return "statement"
    if m in gen:
        return "regenerated"
    if m in ("Corollaries", "SievePos"):
        return "author"
    if m in ("AuditR3", "AuditR3Cor"):
        return "ours"
    return "archive"
pkg = [m for m in order if mclass(m) in ("statement", "regenerated", "archive")]
print("modules compiled:", len(order), "| package:", len(pkg), dict(collections.Counter(mclass(m) for m in order)))

AUXLAST = {"rec", "recOn", "casesOn", "noConfusion", "noConfusionType", "below", "brecOn", "binductionOn", "sizeOf_spec",
           "injEq", "inj", "ctorIdx", "ctorElim", "ctorElimType", "toCtorIdx", "elim", "mk"}
def is_aux(name):
    parts = name.split(".")
    if any(p.startswith("_") for p in parts):
        return True
    if re.fullmatch(r"(match|proof|eq|congr_simp|sizeOf)_?\d*", parts[-1]) or parts[-1] in AUXLAST:
        return True
    return False

# --- import closure of Joined (text) ---
def imports_of(m):
    for base in (PK, GEN, COR):
        p = os.path.join(base, m.replace(".", "/") + ".lean")
        if os.path.exists(p):
            out = []
            for l in open(p, encoding="utf-8"):
                s = l.strip()
                if s.startswith("import "):
                    out += s.split()[1:]
                elif s and not s.startswith("--") and not s.startswith("/-") and out:
                    break
            return out
    return None
imp = {}
for m in order:
    if mclass(m) != "ours":
        imp[m] = [x for x in (imports_of(m) or []) if x in order]
def iclosure(root):
    seen, st = set(), [root]
    while st:
        x = st.pop()
        if x in seen:
            continue
        seen.add(x)
        st += imp.get(x, [])
    return seen
ij = iclosure("Joined")
print("import closure of Joined (text): %d modules of the %d of the package; not imported by Joined: %s"
      % (len(ij), len(pkg), sorted(set(pkg) - ij)))

# --- declaration closure ---
bymod = collections.defaultdict(list)
for r in rows:
    bymod[r["module"]].append(r)
def n_(xs):
    return len(list(xs))
c1 = [r for r in rows if r["c1"] == "1"]
print("closure of Niceness.conjecture_one: %d declarations in project modules (%d not auxiliary by name); kinds %s"
      % (len(c1), n_(r for r in c1 if not is_aux(r["name"])), dict(collections.Counter(r["kind"] for r in c1))))
used = sorted({r["module"] for r in c1}, key=order.index)
print("modules with at least one declaration in the closure: %d of the %d package modules; classes %s"
      % (len(used), len(pkg), dict(collections.Counter(mclass(m) for m in used))))
unused = [m for m in pkg if m not in used]
print("package modules with NO declaration in the closure (%d): %s" % (len(unused), unused))
print("  of them regenerated:", [m for m in unused if mclass(m) == "regenerated"])
print("  of them not even imported by Joined:", [m for m in unused if m not in ij])
print("  imported by Joined but unused at declaration level:", len([m for m in unused if m in ij]))

FL = "FEODMYPN"
def has(r, col, ch):
    return ch in r[col]
with open(os.path.join(D, "closure-conjecture_one-modules.tsv"), "w", encoding="utf-8") as f:
    f.write("# module\tclass\timported by Joined\tdeclarations\tin closure\tin closure, named\ttheorems in closure"
            "\twith powTwoFamily in a hypothesis (F)\twith Even in a hypothesis (E)\twith Dyadic in a hypothesis (Y)"
            "\twith 2^ in a hypothesis (P)\twith a divisibility in a hypothesis (D)\twith % in a hypothesis (M)"
            "\tdefinitions in closure whose body has 2^ (P)\n")
    for m in order:
        if mclass(m) == "ours":
            continue
        rs = bymod.get(m, [])
        cs = [r for r in rs if r["c1"] == "1"]
        th = [r for r in cs if r["kind"] == "thm" and not is_aux(r["name"])]
        f.write("\t".join([m, mclass(m), "1" if m in ij else "0", str(len(rs)), str(len(cs)),
                           str(n_(r for r in cs if not is_aux(r["name"]))), str(len(th))]
                          + [str(n_(r for r in th if has(r, "hyp", ch))) for ch in "FEYPDM"]
                          + [str(n_(r for r in cs if r["kind"] == "def" and has(r, "body", "P")))]) + "\n")
with open(os.path.join(D, "closure-conjecture_one-decls.tsv"), "w", encoding="utf-8") as f:
    f.write("# module\tclass\tkind\tname\tauxiliary by name\thyp flags\tconcl flags\tbody flags\tbinders\n")
    for r in sorted(c1, key=lambda r: (order.index(r["module"]), r["name"])):
        f.write("\t".join([r["module"], mclass(r["module"]), r["kind"], r["name"], "1" if is_aux(r["name"]) else "0",
                           r["hyp"], r["concl"], r["body"], r["binders"]]) + "\n")

thm = [r for r in c1 if r["kind"] == "thm" and not is_aux(r["name"])]
print("named theorems in the closure: %d" % len(thm))
for ch, what in (("F", "powTwoFamily"), ("E", "Even"), ("Y", "a constant named Dyadic"), ("P", "a power 2^_"),
                 ("D", "a divisibility"), ("M", "a remainder %"), ("O", "Odd")):
    hs = [r for r in thm if has(r, "hyp", ch)]
    ms = sorted({r["module"] for r in hs}, key=order.index)
    print("  with %s in a hypothesis: %d theorems in %d modules (%s)"
          % (what, len(hs), len(ms), dict(collections.Counter(mclass(m) for m in ms))))
anyf = [r for r in thm if any(has(r, "hyp", ch) for ch in "FEY")]
ms = sorted({r["module"] for r in anyf}, key=order.index)
print("  with the family, Even or Dyadic in a hypothesis: %d theorems in %d modules" % (len(anyf), len(ms)))
anyp = [r for r in thm if any(has(r, "hyp", ch) for ch in "FEYP")]
ms2 = sorted({r["module"] for r in anyp}, key=order.index)
print("  with the family, Even, Dyadic or 2^_ in a hypothesis: %d theorems in %d modules" % (len(anyp), len(ms2)))
print("  modules with the family or Even or Dyadic in a hypothesis of a closure theorem:", ms)

# --- the regenerated layer ---
print("regenerated layer (39 modules): declarations in the closure, per module (in closure / all; named theorems; "
      "named theorems with F, E, Y or P in a hypothesis):")
for m in gen:
    rs = bymod.get(m, [])
    cs = [r for r in rs if r["c1"] == "1"]
    th = [r for r in cs if r["kind"] == "thm" and not is_aux(r["name"])]
    print("  %-18s %5d / %5d   theorems %4d   2-specific %4d" %
          (m, len(cs), len(rs), len(th), n_(r for r in th if any(has(r, "hyp", ch) for ch in "FEYP"))))
watch = ["cancel_two", "unitsZ", "baseZ", "prefixZ", "stepZ", "lowZ", "budgetZ", "energyLimitZ", "biasZ", "familyZ",
         "divisor_rate", "loss_dichotomy", "legalAI", "exponentialAI", "mod_five", "parameter_room", "power_classes",
         "allowed_nonempty", "canonical_estimates", "guard_bounds", "power_phase", "phase_decay", "combined",
         "separated", "drop_shift", "wordW", "denseAH", "final_savingAH", "coreAI"]
print("names of the layer asked about by the reading of the odd case (last name component; module; in closure):")
for w in watch:
    hits = [r for r in rows if r["name"].split(".")[-1] == w and mclass(r["module"]) == "regenerated"]
    print("  %-20s %s" % (w, "; ".join("%s %s c1=%s" % (r["module"], r["name"], r["c1"]) for r in hits) or "(no such name)"))

# --- other roots ---
for tag in hdr[3:3 + 7]:
    cs = [r for r in rows if r[tag] == "1"]
    print("closure %-5s %5d declarations in %3d project modules; beyond conjecture_one's closure: %d"
          % (tag, len(cs), len({r["module"] for r in cs}), n_(r for r in cs if r["c1"] == "0")))
elb = [r for r in rows if r["elb"] == "1" and r["c1"] == "0" and not is_aux(r["name"])]
print("named declarations in the closure of every_large_base that conjecture_one does not use (%d):" % len(elb))
for r in elb:
    print("   ", r["module"], r["kind"], r["name"])
c1not = [r for r in rows if r["c1"] == "1" and r["elb"] == "0" and not is_aux(r["name"])]
print("named declarations used by conjecture_one and not by every_large_base (%d):" % len(c1not),
      [r["name"] for r in c1not][:40])

# --- the 2-specific statements of the regenerated layer that the final theorem uses ---
lay = [r for r in c1 if mclass(r["module"]) == "regenerated" and r["kind"] == "thm" and not is_aux(r["name"])
       and any(has(r, "hyp", ch) for ch in "FEYPDM")]
with open(os.path.join(D, "closure-conjecture_one-layer-2specific.tsv"), "w", encoding="utf-8") as f:
    f.write("# named theorems of the 39 regenerated modules in the closure of Niceness.conjecture_one whose hypotheses"
            " mention powTwoFamily (F), Even (E), Dyadic (Y), a power 2^_ (P), a divisibility (D) or a remainder (M)\n")
    f.write("# module\tname\thyp flags\tconcl flags\tbinders\n")
    for r in sorted(lay, key=lambda r: (order.index(r["module"]), r["name"])):
        f.write("\t".join([r["module"], r["name"], r["hyp"], r["concl"], r["binders"]]) + "\n")
print("regenerated layer: %d named theorems in the closure have F, E, Y, P, D or M in a hypothesis (%d with F, E, Y or P);"
      " listed in closure-conjecture_one-layer-2specific.tsv"
      % (len(lay), n_(r for r in lay if any(has(r, "hyp", ch) for ch in "FEYP"))))
layc = [r for r in c1 if mclass(r["module"]) == "regenerated"]
print("regenerated layer: %d declarations in the closure (%d named: %d theorems, %d definitions) of %d declarations in the 39 modules"
      % (len(layc), n_(r for r in layc if not is_aux(r["name"])),
         n_(r for r in layc if not is_aux(r["name"]) and r["kind"] == "thm"),
         n_(r for r in layc if not is_aux(r["name"]) and r["kind"] == "def"),
         n_(r for r in rows if mclass(r["module"]) == "regenerated")))
arc = [r for r in c1 if mclass(r["module"]) == "archive"]
print("archive modules: %d declarations in the closure of %d; statement files: %d of %d"
      % (len(arc), n_(r for r in rows if mclass(r["module"]) == "archive"),
         n_(r for r in c1 if mclass(r["module"]) == "statement"), n_(r for r in rows if mclass(r["module"]) == "statement")))
print("declarations per class in the table:", dict(collections.Counter(mclass(r["module"]) for r in rows)))
