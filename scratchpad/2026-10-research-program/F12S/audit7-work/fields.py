"""Compare the field declarations of Remaining6 and Remaining7 as text (audit INT7).
usage: python3 -I fields.py Remaining6.lean Remaining7.lean"""
import re, sys

def fields(path, struct):
    lines = open(path, encoding="utf-8").read().split("\n")
    start = next(i for i, l in enumerate(lines) if l.startswith(f"structure {struct} "))
    out, order, cur, doc = {}, [], None, False
    for l in lines[start + 1:]:
        if not l.strip():
            break
        if not l.startswith("  "):
            break
        s = l.strip()
        if doc:
            if s.endswith("-/"):
                doc = False
            continue
        if s.startswith("/--"):
            doc = not s.endswith("-/")
            cur = None
            continue
        m = re.match(r"^  ([A-Za-z_][A-Za-z0-9_']*) : (.*)$", l)
        if m:
            cur = m.group(1)
            order.append(cur)
            out[cur] = [m.group(2).strip()]
        else:
            assert cur is not None, l
            out[cur].append(s)
    return order, {k: " ".join(v) for k, v in out.items()}

o6, f6 = fields(sys.argv[1], "Remaining6")
o7, f7 = fields(sys.argv[2], "Remaining7")
print("Remaining6 fields:", len(o6), "Remaining7 fields:", len(o7))
print("in 6 not 7:", [k for k in o6 if k not in f7])
print("in 7 not 6:", [k for k in o7 if k not in f6])
print("order of 7 = order of 6 without c12_65a:", o7 == [k for k in o6 if k != "c12_65a"])
bad = [k for k in o7 if k in f6 and f6[k] != f7[k]]
print("fields with differing text:", bad)
print("identical text:", sum(1 for k in o7 if k in f6 and f6[k] == f7[k]), "of", len(o7))
print("c12_65a (Remaining6):", f6.get("c12_65a"))
