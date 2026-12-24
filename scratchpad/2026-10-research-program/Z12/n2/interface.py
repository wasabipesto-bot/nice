#!/usr/bin/env python3
"""Which declarations of the regenerated conjecture-3 layer (gen39) are referenced from the archive files?

Text reading only. Usage: python3 -I interface.py <archive dir> <gen39 dir> > interface.tsv
A gen39 declaration counts as referenced if its short name (last component) occurs as a whole word in an
archive file and no declaration of that short name is made in the archive itself (collisions are listed
separately with the flag AMBIG).  For every referenced declaration the flags of its statement are printed:
POW (a hypothesis `_ = 2^_`), EV (Even/Odd/% 2), COP (Coprime), FAM (powTwoFamily), DYA (dyadic in the name or text).
"""
import re
import sys
from pathlib import Path

DECL = re.compile(
    r"^(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+)*"
    r"(theorem|lemma|def|abbrev|structure|instance|inductive|class)\b\s*([^\s:({\[]+)"
)
FLAGS = {
    "POW": re.compile(r"=\s*2\s*\^|2\s*\^\s*\w+\s*="),
    "EV": re.compile(r"\bEven\b|\bOdd\b|%\s*2\b"),
    "COP": re.compile(r"Coprime|coprime"),
    "FAM": re.compile(r"powTwoFamily"),
    "DYA": re.compile(r"[Dd]yadic"),
    "MOD5": re.compile(r"%\s*5|4\s*∣"),
}


def decls(path):
    out = []
    lines = path.read_text(encoding="utf-8", errors="replace").split("\n")
    cur = None
    for i, ln in enumerate(lines, 1):
        m = DECL.match(ln)
        if m:
            if cur:
                out.append(cur)
            cur = [m.group(2), i, [ln]]
        elif cur:
            cur[2].append(ln)
    if cur:
        out.append(cur)
    return out


def main():
    arch, gen = Path(sys.argv[1]), Path(sys.argv[2])
    arch_names = set()
    arch_text = {}
    for f in sorted(arch.glob("*.lean")):
        t = f.read_text(encoding="utf-8", errors="replace")
        arch_text[f.name] = t
        for name, _, _ in decls(f):
            arch_names.add(name.split(".")[-1])
    words = {}
    for fn, t in arch_text.items():
        for w in set(re.findall(r"[A-Za-z_][\w']*", t)):
            words.setdefault(w, []).append(fn)
    print("genfile\tline\tname\tflags\tambig\tn_arch_files\tarch_files")
    for f in sorted(gen.glob("*.lean")):
        for name, line, body in decls(f):
            short = name.split(".")[-1]
            if len(short) < 4 or short not in words:
                continue
            full = "\n".join(body)
            k = full.find(":=")
            stmt = full if k < 0 else full[:k]
            fl = [a for a, r in FLAGS.items() if r.search(stmt)]
            amb = "AMBIG" if short in arch_names else ""
            fs = sorted(words[short])
            print(f"{f.name}\t{line}\t{name}\t{','.join(fl)}\t{amb}\t{len(fs)}\t{' '.join(fs[:8])}")


if __name__ == "__main__":
    main()
