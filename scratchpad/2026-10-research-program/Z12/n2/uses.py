#!/usr/bin/env python3
"""For every declaration with a hypothesis of type `_ ∈ powTwoFamily`, `Even b`, `b = 2^s` or `Dyadic b`
print the body lines in which that hypothesis name occurs (text reading only).
Usage: python3 -I uses.py <dir> > uses.txt
"""
import re
import sys
from pathlib import Path

DECL = re.compile(
    r"^(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+)*"
    r"(theorem|lemma|def|abbrev|structure|instance|inductive|class|example)\b\s*([^\s:({\[]*)"
)
HYP = [
    ("FAM", re.compile(r"\((\w+)\s*:\s*[\w.]+\s*∈\s*(?:Niceness\.)?powTwoFamily\)")),
    ("EVEN", re.compile(r"\((\w+)\s*:\s*Even\s+[\w.]+\)")),
    ("POW", re.compile(r"\((\w+)\s*:\s*[\w.]+\s*=\s*2\s*\^\s*\w+\)")),
    ("DYA", re.compile(r"\((\w+)\s*:\s*(?:[\w.]*\.)?Dyadic\s+[\w.]+\)")),
    ("ODD", re.compile(r"\((\w+)\s*:\s*Odd\s+[\w.]+\)")),
]


def split_decls(text):
    lines = text.split("\n")
    out, cur = [], None
    for i, ln in enumerate(lines, 1):
        m = DECL.match(ln)
        if m:
            if cur:
                out.append(cur)
            cur = [m.group(1), m.group(2), i, [ln]]
        elif cur:
            cur[3].append(ln)
    if cur:
        out.append(cur)
    return out


def main():
    root = Path(sys.argv[1])
    for f in sorted(root.glob("*.lean")):
        text = f.read_text(encoding="utf-8", errors="replace")
        for kind, name, line, body in split_decls(text):
            full = "\n".join(body)
            k = full.find(":=")
            stmt = full if k < 0 else full[:k]
            hyps = []
            for tag, r in HYP:
                for m in r.finditer(stmt):
                    hyps.append((tag, m.group(1)))
            if not hyps:
                continue
            nstmt = stmt.count("\n") + 1
            print(f"## {f.name}:{line} {kind} {name}  hyps={hyps}")
            for off, ln in enumerate(body):
                if off < nstmt - 1:
                    continue
                for tag, h in hyps:
                    if re.search(r"(?<![\w.'])" + re.escape(h) + r"(?![\w'])", ln):
                        print(f"   {line+off}: {ln.strip()[:210]}")
                        break


if __name__ == "__main__":
    main()
