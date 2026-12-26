"""N3 (ours): summarise n3-direct.tsv (written by N3Closure.lean on eventeo) for the report.

Consumers = declarations of the closure of `every_large_base` in which a binder that states a property of one
quantity (membership in the family F, Even x / Odd x / Dyadic x with x a variable, x = 2^y) is used by anything
other than a constant whose own type carries the same kind of hypothesis. Auxiliary `._proof_N` declarations and
`_private` prefixes are folded into their parent. Uses handed to a bound variable (an assumed estimate `∀ b ∈ family, …`) count as pass-through. Uses of `Even` of a TERM (by_cases on the parity of a cube-vertex
set) and four Qt uses that are not about b (checked by reading their statements) are excluded and listed.
"""
import sys, collections, re

path = sys.argv[1]
rows = []
with open(path) as f:
    head = f.readline().rstrip("\n").lstrip("# ").split("\t")
    for line in f:
        rows.append(dict(zip(head, line.rstrip("\n").split("\t"))))

NOT_B_QT = {"choose_twoAC", "cubePower_scale", "mixed_local", "sign_scale"}


def parent(n):
    n = re.sub(r"\._proof_[0-9_]+$", "", n)
    n = re.sub(r"\.match_[0-9_]+$", "", n)
    n = re.sub(r"^_private\.[A-Za-z0-9]+\.0\.", "", n)
    return n


def short(n):
    return n.split(".")[-1]


def report(tag):
    cl = [r for r in rows if r[tag] == "1"]
    mods = {r["module"] for r in cl}
    named = [r for r in cl if not re.search(r"\._proof_|\.match_|_private|\._simp|\.eq_\d|\._unary|\._sunfold", r["name"])]
    print(f"== closure {tag}: {len(cl)} project declarations ({len(named)} not auxiliary by name), {len(mods)} modules")
    # consumers
    cons = collections.defaultdict(set)
    excluded = collections.defaultdict(set)
    for r in cl:
        if r["consumes"] == "0":
            continue
        for u in r["consumptions"].split("; "):
            kind, _, head = u.partition(">")
            p = parent(r["name"])
            if head.startswith(("<other>", "<local>", "<beta>")):
                continue  # handed to an assumed estimate or a local function: pass-through
            if kind.startswith(("Et", "Yt")) or (kind == "Qt" and short(p) in NOT_B_QT):
                excluded[(r["module"], p)].add(kind)
            else:
                cons[(r["module"], p)].add(kind)
    byname = {r["name"]: r for r in rows}
    tot_lines = 0
    print(f"consumers (parents): {len(cons)}")
    for (m, p), ks in sorted(cons.items()):
        r = byname.get(p) or byname.get("_private." + m + ".0." + p)
        l0, l1 = (int(r["line0"]), int(r["line1"])) if r else (0, 0)
        nl = l1 - l0 + 1 if l1 else 0
        tot_lines += nl
        print(f"  {m}\t{p}\t{''.join(sorted(ks))}\tlines {l0}-{l1} ({nl})")
    print(f"consumer lines in all: {tot_lines}")
    print(f"excluded (parity of a term / 2^ not about b): {len(excluded)}: " +
          ", ".join(f"{m}:{short(p)}" for (m, p) in sorted(excluded)))
    # type mentions
    cnt = collections.Counter()
    restate = set()
    lines_restate = 0
    for r in named:
        tf = r["typeflags"]
        hit = [c for c in "FYQEO" if c in tf]
        for c in hit:
            cnt[c] += 1
        if any(c in tf for c in "FYQ") or "E" in tf or "O" in tf:
            restate.add(r["name"])
            if r["line1"] != "0":
                lines_restate += int(r["line1"]) - int(r["line0"]) + 1
    print(f"named declarations whose TYPE mentions: F {cnt['F']}, Y {cnt['Y']}, Q (x = 2^y) {cnt['Q']}, E {cnt['E']}, O {cnt['O']}; any {len(restate)} (their lines {lines_restate})")
    consumer_names = {p for (_, p) in cons}
    only_pass = [n for n in restate if parent(n) not in consumer_names]
    print(f"of these, consumers {len(restate) - len(only_pass)}, pass-through or statement-only {len(only_pass)}")
    per_mod = collections.Counter(byname[n]["module"] for n in restate)
    print("restate per module (top 25): " + ", ".join(f"{m} {c}" for m, c in per_mod.most_common(25)))
    vlines = sum(int(r["line1"]) - int(r["line0"]) + 1 for r in named if r["line1"] != "0")
    print(f"lines of all named declarations in the closure: {vlines}")


for t in sys.argv[2:]:
    report(t)
