# R3 audit: scan of every Lean source (archive: all 457 .lean files; the 39 regenerated modules; the author's two
# corollary files) for constructs that could weaken or bypass the kernel check or change what the statement means.
# Raw hits to scan-raw.txt; a summary to stdout.
import sys, os, re, unicodedata
roots = sys.argv[1:-1]; raw = open(sys.argv[-1], "w", encoding="utf-8")
files = []
for r in roots:
    for d, _, fs in os.walk(r):
        for f in sorted(fs):
            if f.endswith(".lean"): files.append(os.path.join(d, f))
files.sort()
W = lambda w: re.compile(r"(?<![A-Za-z0-9_.'!?])" + w + r"(?![A-Za-z0-9_'!?])")
pats = {
 "sorry": W("sorry"), "admit": W("admit"), "axiom": W("axiom"), "native_decide": re.compile("native_decide"),
 "ofReduceBool/reduceBool/trustCompiler": re.compile("ofReduceBool|reduceBool|trustCompiler"),
 "implemented_by": re.compile("implemented_by"), "extern": W("extern"), "unsafe": W("unsafe"), "partial": W("partial"),
 "opaque": W("opaque"), "elab": re.compile(r"(?<![A-Za-z0-9_.])elab(_rules)?(?![A-Za-z0-9_])"),
 "macro": re.compile(r"(?<![A-Za-z0-9_.])macro(_rules)?(?![A-Za-z0-9_])"), "syntax": W("syntax"),
 "declare_syntax_cat": re.compile("declare_syntax_cat"),
 "run_cmd/run_elab/run_meta": re.compile("run_cmd|run_elab|run_meta"), "#eval": re.compile(r"#eval"),
 "initialize": W("initialize"), "builtin_initialize": re.compile("builtin_initialize"),
 "IO": re.compile(r"(?<![A-Za-z0-9_])IO(?![A-Za-z0-9_])"), "#exit": re.compile(r"#exit"),
 "set_option": W("set_option"), "open ... in": re.compile(r"^\s*open\b.*\bin\s*$"),
 "open private": re.compile(r"open\s+private"), "private": W("private"), "protected": W("protected"),
 "local notation": re.compile(r"local\s+(notation|infix|infixl|infixr|prefix|postfix|macro|syntax|instance|attribute)"),
 "notation (non-local)": re.compile(r"^(?!\s*local\b)\s*(scoped\s+)?(notation|infix|infixl|infixr|prefix|postfix)\b"),
 "instance": re.compile(r"^\s*(@\[[^\]]*\]\s*)?(noncomputable\s+)?(scoped\s+|local\s+)?instance\b"),
 "attribute": re.compile(r"^\s*attribute\s*\["), "@[irreducible]/@[reducible]/@[csimp]/@[export]/@[inline]": re.compile(r"@\[[^\]]*(irreducible|reducible|csimp|export|inline|extern|implemented_by)[^\]]*\]"),
 "Lean./Meta./Elab. meta code": re.compile(r"(?<![A-Za-z0-9_])(Lean|Meta|Elab)\.[A-Za-z]"), "termination_by/decreasing_by": re.compile("termination_by|decreasing_by"),
 "export": re.compile(r"^\s*export\b"), "universe": re.compile(r"^\s*universe\b"), "deriving": W("deriving"),
 "include/omit": re.compile(r"^\s*(include|omit)\b"), "#print axioms": re.compile(r"#print axioms"),
 "import": re.compile(r"^import\b"), "debug./skipKernel": re.compile(r"skipKernelTC|debug\.|bootstrap\."),
 "by decide / decide": W("decide"), "unsafeCast/lcProof/lcUnreachable": re.compile("unsafeCast|lcProof|lcUnreachable|unsafePerformIO"),
}
counts = {k: 0 for k in pats}; perfile = {k: set() for k in pats}; opts = {}; weird = []
lines_total = 0
for p in files:
    try: txt = open(p, encoding="utf-8").read()
    except UnicodeDecodeError: weird.append((p, "not UTF-8")); continue
    for n, line in enumerate(txt.split("\n"), 1):
        lines_total += 1
        for ch in line:
            cat = unicodedata.category(ch)
            if cat in ("Cf", "Co", "Cn") or ch in "   " or (cat == "Cc" and ch != "\t"):
                weird.append((p, n, "U+%04X" % ord(ch)))
        for k, rx in pats.items():
            if rx.search(line):
                counts[k] += 1; perfile[k].add(p)
                if k not in ("import", "#print axioms", "by decide / decide", "private", "protected"):
                    raw.write(f"{k}\t{p}:{n}\t{line.strip()[:200]}\n")
        for m in re.finditer(r"set_option\s+(\S+)\s+(\S+)", line):
            opts.setdefault(m.group(1), set()).add(m.group(2))
print("files scanned:", len(files), "lines:", lines_total)
for k in pats:
    print(f"{counts[k]:6d}  in {len(perfile[k]):3d} files  {k}")
print("set_option names and values:")
for o in sorted(opts):
    vals = sorted(opts[o], key=lambda v: (len(v), v))
    print("   ", o, "values:", vals[:4], "...", vals[-1] if len(vals) > 4 else "")
print("unusual characters (format/private-use/unassigned/control/nbsp/line-separators):", len(weird), weird[:10])
