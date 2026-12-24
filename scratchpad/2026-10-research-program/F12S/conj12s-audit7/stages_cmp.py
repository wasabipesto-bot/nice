# Stage files 12-15 against the audited drafts, comments removed (own stripper: nested /- -/, -- to end of line,
# string literals respected); prints the draft hash and whether the drafts' hashes appear in the audited lists.
import hashlib, pathlib, sys, difflib
F = pathlib.Path(sys.argv[1]); pkg = F/"conj12s"
def strip(t):
    out = []; i = 0; depth = 0; n = len(t); instr = False
    while i < n:
        c = t[i]
        if depth == 0 and instr:
            out.append(c)
            if c == "\\": out.append(t[i+1]); i += 2; continue
            if c == '"': instr = False
            i += 1; continue
        if t.startswith("/-", i): depth += 1; i += 2; continue
        if depth > 0:
            if t.startswith("-/", i): depth -= 1; i += 2; continue
            i += 1; continue
        if t.startswith("--", i):
            j = t.find("\n", i); i = n if j < 0 else j; continue
        if c == '"': instr = True
        out.append(c); i += 1
    return [l.rstrip() for l in "".join(out).split("\n") if l.strip()]
sh = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
lists = "".join((F/x).read_text() for x in ["audit11-work/INTEGRATION-SHA256SUMS", "audit14-work/AUDITED-SHA256.txt",
         "r6-work/AUDIT-R6.md", "r7-work/AUDIT-R7.md", "r8-work/AUDIT-R8.md", "r9-work/AUDIT-R9.md", "r10-work/AUDIT-R10.md"])
pairs = [("Remaining12", "r6-work/pkg/F12S/Remaining12.lean"), ("Remaining12M3", "r6-work/pkg/F12S/Remaining12M3.lean"),
         ("Remaining13", "r7-work/pkg/F12S/Remaining13.lean"), ("Remaining14", "r8-work/pkg/F12S/Remaining14.lean"),
         ("Remaining15", "r9-work/pkg/F12S/Remaining15.lean")]
for st, dr in pairs:
    a = pkg/f"F12S/{st}.lean"; b = F/dr
    hb = sh(b)
    cited = "full" if hb in lists else ("prefix8" if hb[:8] in lists else "NOT CITED")
    sa, sb = strip(a.read_text()), strip(b.read_text())
    print(f"{st}: stage {sh(a)[:16]} draft {hb[:16]} (draft hash in audited lists/texts: {cited}); code lines {len(sa)} vs {len(sb)}: "
          + ("IDENTICAL without comments" if sa == sb else "DIFFER"))
    if sa != sb:
        for l in list(difflib.unified_diff(sb, sa, lineterm=""))[:40]: print("   ", l)
