# S0 (F6R relay): declarations of Lean files, as (kind, name, statement, full text) records.
# usage: python3 -I decls.py compare BEFORE_SPEC AFTER_SPEC AFTER_RUN
#        python3 -I decls.py legs MODULE_DIR          (sorry declarations vs. the leg table)
import re, sys, os
from collections import Counter

START = re.compile(r"^(?:@\[[^\]]*\]\s*)?(?:(?:noncomputable|private|protected|partial|unsafe)\s+)*"
                   r"(theorem|lemma|def|abbrev|structure|inductive|instance|example|class)\b\s*(\S*)")
STOP = re.compile(r"^(/-|end\b|namespace\b|section\b|open\b|import\b|set_option\b|variable\b)")

def decls(path):
    lines = open(path).read().split("\n")
    out = []
    j = 0
    while j < len(lines):
        m = START.match(lines[j])
        if not m:
            j += 1; continue
        q = j + 1
        while q < len(lines) and not START.match(lines[q]) and not STOP.match(lines[q]):
            q += 1
        chunk = "\n".join(lines[j:q]).rstrip()
        kind, name = m.group(1), m.group(2)
        # the statement: everything before the first ":=" of the chunk (whole chunk for `| ...` defs)
        stmt = chunk.split(":=", 1)[0].rstrip() if ":=" in chunk else chunk
        body = chunk.split(":=", 1)[1] if ":=" in chunk else ""
        is_sorry = re.search(r"\bsorry\b", body) is not None
        out.append((kind, name, stmt, chunk, is_sorry))
        j = q
    return out

def compare(before, after_spec, after_run):
    b = decls(before); a = decls(after_spec) + decls(after_run)
    for idx, lab in ((1, "name"), (2, "name+statement"), (3, "name+statement+full text")):
        key = (lambda d: (d[1],)) if idx == 1 else (lambda d: (d[1], d[2])) if idx == 2 else (lambda d: (d[1], d[3]))
        cb, ca = Counter(map(key, b)), Counter(map(key, a))
        print(f"{lab}: before {sum(cb.values())}, after {sum(ca.values())}, equal multisets: {cb == ca}")
        if cb != ca:
            print("  only before:", list((cb - ca).keys())[:10]); print("  only after:", list((ca - cb).keys())[:10])
    print("declarations in Spec after:", len(decls(after_spec)), " in Run:", len(decls(after_run)))

LEGS = {
  "A": {"Machine": ["reaches_ops", "reaches_loop", "reaches_prog"],
        "Width": ["bits_const_le", "bits_add_le", "bits_mul_le", "wd_sound", "wOps_sound", "loop_cost"],
        "Spec": ["segOK_ops", "segOK_loop"], "Run": ["init_wb"]},
  "B": {"Arith": None},
  "C": {"Blocks": ["log_iter", "cstar_iter", "horner_iter"],
        "Run": ["loop1", "loop3", "loop5", "loop7", "loop9", "loop11", "loop13", "loop15", "passes_le"]},
  "D1": {"Run": ["ops0", "ops2", "ops6", "ops10", "ops12", "ops14", "ops16"]},
  "D2": {"Run": ["ops4"]},
}
MODS = ["Machine", "Prog", "Width", "Spec", "Arith", "Blocks", "Run", "Main"]

def legs(moddir):
    sorry = {}
    allnames = {}
    for mod in MODS:
        for kind, name, stmt, chunk, s in decls(os.path.join(moddir, mod + ".lean")):
            allnames.setdefault((mod, name), 0); allnames[(mod, name)] += 1
            if s: sorry[(mod, name)] = sorry.get((mod, name), 0) + 1
    assert all(v == 1 for v in sorry.values()), "duplicate sorry name"
    assigned = []
    for leg, mods in LEGS.items():
        n = []
        for mod, names in mods.items():
            if names is None:
                names = [nm for (md, nm) in sorry if md == mod]
            for nm in names:
                assert (mod, nm) in allnames, f"{leg}: {mod}.{nm} not found"
                n.append((mod, nm))
        assigned += n
        print(f"leg {leg}: {len(n)} statements")
    c = Counter(assigned)
    print("disjoint:", all(v == 1 for v in c.values()))
    print("union == sorry declarations:", set(assigned) == set(sorry), f"(assigned {len(set(assigned))}, sorry {len(sorry)})")
    if set(assigned) != set(sorry):
        print("  sorry not assigned:", sorted(set(sorry) - set(assigned)))
        print("  assigned not sorry:", sorted(set(assigned) - set(sorry)))
    for mod in MODS:
        print(f"  {mod}: {sum(1 for (md, _) in sorry if md == mod)} sorry")
    print("Arith names:", " ".join(nm for (md, nm) in sorry if md == "Arith"))

if __name__ == "__main__":
    if sys.argv[1] == "compare": compare(*sys.argv[2:5])
    else: legs(sys.argv[2])
