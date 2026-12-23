# Z-A: compare, after stripping comments, the statement block of the outside Nice3.lean (its lines 1-102,
# namespace Niceness up to `end Niceness`) with Dan's Basic.lean and the conjecture-3 block of Statements.lean.
# Usage: python3 -I compare_defs.py <Nice3.lean> <dan dir> <rev>
import re, sys

def strip(text):
    # remove nested block comments /- ... -/ (doc comments included), then line comments, then blank lines
    out, i, depth = [], 0, 0
    while i < len(text):
        if text.startswith("/-", i):
            depth += 1; i += 2; continue
        if depth and text.startswith("-/", i):
            depth -= 1; i += 2; continue
        if depth == 0:
            out.append(text[i])
        i += 1
    lines = []
    for ln in "".join(out).split("\n"):
        ln = re.sub(r"--.*$", "", ln).rstrip()
        if ln.strip():
            lines.append(ln)
    return lines

def decls(lines):
    # split into declaration blocks, keyed by the line that starts each block
    blocks, cur = [], []
    for ln in lines:
        if not ln.startswith(" ") and cur:
            blocks.append("\n".join(cur)); cur = []
        cur.append(ln)
    if cur:
        blocks.append("\n".join(cur))
    return blocks

nice3_path, dan, rev = sys.argv[1:4]
src = open(nice3_path, encoding="utf-8").read().split("\n")
end = next(i for i, l in enumerate(src) if l.strip() == "end Niceness")
ours = decls(strip("\n".join(src[:end + 1])))
basic = strip(open(f"{dan}/Basic-{rev}.lean", encoding="utf-8").read())
stmts = strip(open(f"{dan}/Statements-{rev}.lean", encoding="utf-8").read())
# Dan's Basic from `namespace Niceness` to just before `def niceList`; Statements from `def cubeMiddle` to end of conj3
b0 = basic.index("namespace Niceness"); b1 = next(i for i, l in enumerate(basic) if l.startswith("def niceList"))
s0 = next(i for i, l in enumerate(stmts) if l.startswith("def cubeMiddle"))
s1 = next(i for i, l in enumerate(stmts) if l.startswith("def commonTop"))
s1 = max(i for i in range(s0, s1) if stmts[i].strip())  # last non-blank line before conj4 block
dan_lines = basic[b0:b1] + stmts[s0:s1 + 1]
# drop the `/-! ... -/` section separators already removed; the outside file has its own header imports
ours_lines = "\n".join(ours).split("\n")
imports = [l for l in ours_lines if l.startswith("import ")]
body = [l for l in ours_lines if not l.startswith("import ")]
if body and body[-1] == "end Niceness":
    body = body[:-1]
print(f"rev {rev}: outside block {len(body)} code lines (+{len(imports)} imports), Dan block {len(dan_lines)} code lines")
print("IDENTICAL CODE LINES" if body == dan_lines else "DIFFERENT")
if body != dan_lines:
    import difflib
    for d in difflib.unified_diff(dan_lines, body, "dan", "outside", lineterm="", n=1):
        print(d)
print("outside imports:", imports)
