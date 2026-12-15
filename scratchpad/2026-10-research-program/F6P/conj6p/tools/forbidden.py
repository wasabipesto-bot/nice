# Report forbidden constructs in the Lean sources, outside comments (block comments /- -/ nested, docstrings,
# line comments). Usage: python3 -I tools/forbidden.py FILE...   exit 1 on any hit.
import re, sys
BAD = re.compile(r'\b(sorry|admit|native_decide|implemented_by|extern|opaque|axiom)\b')
def strip(src):
    out, i, depth, n = [], 0, 0, len(src)
    while i < n:
        if src.startswith('/-', i): depth += 1; i += 2; continue
        if depth and src.startswith('-/', i): depth -= 1; i += 2; continue
        if depth: out.append('\n' if src[i] == '\n' else ' '); i += 1; continue
        if src.startswith('--', i):
            j = src.find('\n', i); j = n if j < 0 else j; out.append(' ' * (j - i)); i = j; continue
        out.append(src[i]); i += 1
    return ''.join(out)
hits = 0
for f in sys.argv[1:]:
    for ln, line in enumerate(strip(open(f).read()).split('\n'), 1):
        if BAD.search(line):
            print(f"{f}:{ln}: {line.strip()}"); hits += 1
print(f"forbidden constructs outside comments: {hits}")
sys.exit(1 if hits else 0)
