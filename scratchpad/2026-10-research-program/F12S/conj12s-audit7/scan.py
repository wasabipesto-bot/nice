# Scan every source of MANIFEST-INT11.tsv (comments and strings removed by my own stripper; also the raw text for
# comment hits) for the constructs of the brief. Usage: python3 -I scan.py <pkgdir> > scan.out
import re, pathlib, sys, collections
pkg = pathlib.Path(sys.argv[1])
rows = [l.split("\t") for l in (pkg/"int-tools/MANIFEST-INT11.tsv").read_text().split("\n")[1:] if l.strip()]
def strip(t):
    out = []; i = 0; depth = 0; n = len(t); instr = False
    while i < n:
        c = t[i]
        if depth == 0 and instr:
            if c == "\\": out.append("  "); i += 2; continue
            if c == '"': instr = False; out.append('"')
            else: out.append(" " if c != "\n" else "\n")
            i += 1; continue
        if t.startswith("/-", i): depth += 1; i += 2; out.append("  "); continue
        if depth > 0:
            if t.startswith("-/", i): depth -= 1; i += 2; out.append("  "); continue
            out.append("\n" if c == "\n" else " "); i += 1; continue
        if t.startswith("--", i):
            j = t.find("\n", i); j = n if j < 0 else j; out.append(" " * (j - i)); i = j; continue
        if c == '"': instr = True
        out.append(c); i += 1
    return "".join(out)
pats = {
 "sorry": r"\bsorry\b", "admit": r"\badmit\b", "axiom": r"\baxiom\b", "native_decide": r"\bnative_decide\b",
 "implemented_by": r"\bimplemented_by\b", "extern": r"\bextern\b", "unsafe": r"\bunsafe\b", "partial": r"\bpartial\b",
 "elab": r"\belab\b|\belab_rules\b", "macro": r"\bmacro\b|\bmacro_rules\b", "syntax": r"^\s*syntax\b", "run_cmd": r"\brun_cmd\b|\brun_tac\b|\brun_elab\b",
 "#eval": r"#eval\b", "set_option": r"\bset_option\b", "open_in": r"\bopen\b[^\n]*\bin\b", "local notation": r"\blocal\s+(notation|infix|infixl|infixr|prefix|postfix|macro|syntax)\b",
 "notation": r"\bnotation\b|\binfixl?r?\b|\bprefix\b|\bpostfix\b", "autoImplicit": r"autoImplicit", "opaque": r"\bopaque\b",
 "ofReduceBool": r"ofReduceBool|reduceBool|trustCompiler", "debug.skipKernelTC": r"skipKernel", "csimp": r"\bcsimp\b",
 "instance": r"\binstance\b", "attribute": r"\battribute\b", "decide +kernel": r"decide\s*\+kernel|Nat\.decEq|by\s+decide",
 "#exit": r"#exit", "import Lean": r"^import\s+Lean\b", "initialize": r"\binitialize\b|builtin_initialize",
}
hits = collections.defaultdict(list); opts = collections.Counter(); rawc = collections.Counter()
for r in rows:
    s = r[1]; raw = (pkg/s).read_text(); t = strip(raw)
    for k, p in pats.items():
        for m in re.finditer(p, t, re.M):
            ln = t.count("\n", 0, m.start()) + 1
            hits[k].append((s, ln, raw.split("\n")[ln-1].strip()[:150]))
        if re.search(p, raw, re.M) and not re.search(p, t, re.M): rawc[k] += 1
    for m in re.finditer(r"\bset_option\s+(\S+)\s+(\S+)", t): opts[(m.group(1), m.group(2))] += 1
print("files scanned", len(rows))
for k in pats:
    fl = sorted({h[0] for h in hits[k]})
    print(f"== {k}: {len(hits[k])} code hits in {len(fl)} files; files with the word only in comments/strings: {rawc[k]}")
    if k in ("decide +kernel", "instance", "attribute", "set_option") : 
        for f in fl[:12]: print("   file:", f)
        if len(fl) > 12: print("   …", len(fl) - 12, "more files")
    else:
        for h in hits[k][:60]: print("   ", h)
print("== set_option values (code):")
for (o, v), c in sorted(opts.items()): print(f"   {o} {v}: {c}")
