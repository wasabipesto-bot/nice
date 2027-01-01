"""Referee B, PR 335: over the 172 closure modules (list read from closure-intended.txt's build order), report
keyword hits that bear on renaming (private, instance, ...) and crude fully-qualified declaration names declared
twice. Reads files only; writes one text file.  Usage: python3 -I decls.py TREE CLOSURE_TXT OUT"""
import re
import sys
from collections import defaultdict

tree, ctxt, out = sys.argv[1:4]
order = None
with open(ctxt, encoding="utf-8") as f:
    lines = f.read().splitlines()
for i, l in enumerate(lines):
    if l.startswith("a build order exists"):
        order = lines[i + 1].split()
mods = [tuple(x.split("/")) for x in order]
KW = ["private", "instance", "protected", "run_cmd", "#eval", "initialize", "open private", "elab", "macro",
      "syntax", "axiom", "sorry", "admit", "native_decide", "implemented_by", "extern", "opaque", "unsafe",
      "decl_name%", "IO", "deriving", "set_option"]
DECL = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:noncomputable\s+|private\s+|protected\s+)*"
                  r"(theorem|lemma|def|abbrev|structure|inductive|class|instance)\s+([^\s:({\[]+)?")
hits = defaultdict(list)
declared = defaultdict(list)
for t, m in mods:
    ns = []
    with open(f"{tree}/{t}/{m}.lean", encoding="utf-8") as f:
        for n, l in enumerate(f, 1):
            s = l.split("--")[0]
            for k in KW:
                if re.search(r"(?<![\w.])" + re.escape(k) + r"(?![\w])", s):
                    hits[k].append(f"{t}/{m}:{n}")
            mm = re.match(r"^\s*namespace\s+(\S+)", s)
            if mm:
                ns.append(mm.group(1))
            mm = re.match(r"^\s*end\s+(\S+)", s)
            if mm and ns:
                ns.pop()
            mm = DECL.match(s)
            if mm and mm.group(2):
                name = mm.group(2)
                full = name[1:] if name.startswith("_root_.") else ".".join(ns + [name])
                priv = "private" in s.split(mm.group(1))[0]
                declared[(full, priv and f"{t}/{m}")].append(f"{t}/{m}:{n}")
res = [f"modules scanned: {len(mods)}"]
for k in KW:
    res.append(f"{k}: {len(hits[k])}" + (" " + " ".join(hits[k][:12]) + (" ..." if len(hits[k]) > 12 else "")
                                          if hits[k] else ""))
dup = {k: v for k, v in declared.items() if len(v) > 1}
res.append(f"declarations (crude parse): {len(declared)}; fully-qualified public names declared twice: {len(dup)}")
for (full, _), v in sorted(dup.items()):
    res.append(f"  {full}: {v}")
with open(out, "w", encoding="utf-8") as f:
    f.write("\n".join(res) + "\n")
print("\n".join(res))
