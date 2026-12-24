#!/usr/bin/env python3
"""Census of the uses of the power-of-two family and of evenness in the outside package.

Reads the Lean files as TEXT only (nothing is imported, run or compiled from the package).
Usage: python3 -I census.py <dir with .lean files> <tag> > census-<tag>.tsv
For every declaration (text from a declaration keyword at column 0 to the next one) it records which
patterns occur in the statement part (up to the first ':=' ) and which in the body.
"""
import re
import sys
from pathlib import Path

DECL = re.compile(
    r"^(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+)*"
    r"(theorem|lemma|def|abbrev|structure|instance|inductive|class|example)\b\s*([^\s:({\[]*)"
)

PATS = {
    "F": re.compile(r"powTwoFamily"),
    "P2": re.compile(r"\bb\s*=\s*2\s*\^|2\s*\^\s*[a-zA-Z_]\w*\s*=\s*b\b|Dyadic|dyadic|\.b\s*=\s*2\s*\^"),
    "EV": re.compile(r"\bEven\b|\bOdd\b|%\s*2\b|2\s*∣|even_|odd_|Nat\.even|Nat\.odd"),
    "HALF": re.compile(r"\bb\s*/\s*2\b"),
    "COP": re.compile(r"Coprime|coprime|IsCoprime|gcd"),
    "PRIME": re.compile(r"Nat\.Prime|\.Prime\b|Prime "),
    "TWOPOW": re.compile(r"2\s*\^\s*\(?[a-zA-Z_]"),
}


def split_decls(text):
    lines = text.split("\n")
    out = []
    cur = None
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
    tag = sys.argv[2]
    print("tag\tfile\tline\tkind\tname\tlines\tstmt_flags\tbody_flags\tfam_arg_names\tfam_passed_to")
    for f in sorted(root.glob("*.lean")):
        text = f.read_text(encoding="utf-8", errors="replace")
        for kind, name, line, body in split_decls(text):
            full = "\n".join(body)
            # statement = up to first ':=' not inside the binder list (approximation: first ':=')
            k = full.find(":=")
            stmt = full if k < 0 else full[:k]
            rest = "" if k < 0 else full[k:]
            sf = [p for p, r in PATS.items() if r.search(stmt)]
            bf = [p for p, r in PATS.items() if r.search(rest)]
            if not sf and not bf:
                continue
            # names of hypotheses of type powTwoFamily in the statement
            fam = re.findall(r"\((\w+)\s*:\s*(?:\w+\.)?b?\s*\w*\.?b?\s*∈\s*(?:Niceness\.)?powTwoFamily\)", stmt)
            fam += re.findall(r"\((\w+)\s*:\s*[\w.]+\s*∈\s*(?:Niceness\.)?powTwoFamily\)", stmt)
            fam = sorted(set(fam))
            passed = set()
            for h in fam:
                # lemma applications that take the family hypothesis as an argument
                for m in re.finditer(r"([A-Za-z_][\w.']*)\s+(?:[^\n()]*?\s)?" + re.escape(h) + r"\b", rest):
                    passed.add(m.group(1))
            print("\t".join([
                tag, f.name, str(line), kind, name, str(len(body)),
                ",".join(sf), ",".join(bf), ",".join(fam), ",".join(sorted(passed))[:300],
            ]))


if __name__ == "__main__":
    main()
