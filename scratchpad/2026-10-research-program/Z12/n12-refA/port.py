# N10 referee: rebuild the port IN MEMORY (base tree = archive + gen39 + corollaries, then the leg-17 patch applied).
# Writes nothing. Import and call load() -> {relpath: text}. Untrusted sources are read as text only.
import os, re
P = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))          # Z12
SRC = os.path.join(P, "src-df752ab/conjectures/submissions/1-perfperfperf")
ORIG = os.path.join(SRC, "Niceness-1-Lean-494")
COR = os.path.join(SRC, "corollaries")
GEN = os.path.join(P, "audit-lean/gen39")
PATCH = os.path.expanduser("~/projects/nice/scratchpad/2026-12-nice1-port/port-after-leg17.patch")

def base():
    t = {}
    for root in (ORIG, GEN):
        for d, _, fs in os.walk(root):
            for f in fs:
                if f.endswith(".lean"):
                    p = os.path.join(d, f); t[os.path.relpath(p, root)] = open(p, encoding="utf-8").read()
    for f in ("SievePos.lean", "Corollaries.lean"):
        p = os.path.join(COR, f)
        if os.path.exists(p): t[f] = open(p, encoding="utf-8").read()
    return t

def apply(t):
    L = open(PATCH, encoding="utf-8").read().split("\n")
    i, changed = 0, []
    while i < len(L):
        if L[i].startswith("+++ "):
            rel = L[i][4:].split("\t")[0].split("nice1-port/tree/", 1)[1]
            old = t.get(rel, "").split("\n") if rel in t else []
            out, pos = [], 0
            i += 1
            while i < len(L) and L[i].startswith("@@"):
                m = re.match(r"@@ -(\d+)(?:,(\d+))? \+(\d+)(?:,(\d+))? @@", L[i])
                s = int(m.group(1)); n = int(m.group(2) or 1)
                start = s - 1 if n > 0 else s
                out += old[pos:start]; pos = start
                i += 1
                while i < len(L) and L[i][:1] in (" ", "-", "+", "\\"):
                    c = L[i][:1]
                    if c == " ":
                        assert old[pos] == L[i][1:], (rel, pos); out.append(old[pos]); pos += 1
                    elif c == "-":
                        assert old[pos] == L[i][1:], (rel, pos); pos += 1
                    elif c == "+":
                        out.append(L[i][1:])
                    i += 1
            out += old[pos:]
            t[rel] = "\n".join(out); changed.append(rel)
        else:
            i += 1
    return changed

def load():
    t = base(); ch = apply(t); return t, ch

if __name__ == "__main__":
    t, ch = load()
    print("files", len(t), "changed", len(ch), "new", sum(1 for c in ch if not os.path.exists(os.path.join(ORIG, c)) and not os.path.exists(os.path.join(GEN, c))))
