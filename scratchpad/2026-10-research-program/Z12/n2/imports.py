#!/usr/bin/env python3
"""Import closure of the regenerated layer (gen39) as seen from the archive.  Text reading only.

Usage: python3 -I imports.py <archive dir> <gen39 dir> > imports.out
Prints: the gen39 modules imported directly by archive files (with the importing files), the gen39 modules in the
transitive import closure of those, and the gen39 modules outside the closure (which no archive file can use).
A module name is matched by its last component.
"""
import re
import sys
from pathlib import Path

IMP = re.compile(r"^import\s+(\S+)", re.M)


def main():
    arch, gen = Path(sys.argv[1]), Path(sys.argv[2])
    gmods = {}
    for f in sorted(gen.glob("*.lean")):
        t = f.read_text(encoding="utf-8", errors="replace")
        gmods[f.stem] = ([m.group(1).split(".")[-1] for m in IMP.finditer(t)], t.count("\n") + 1)
    amods = {f.stem for f in arch.glob("*.lean")}
    direct = {}
    for f in sorted(arch.glob("*.lean")):
        t = f.read_text(encoding="utf-8", errors="replace")
        for m in IMP.finditer(t):
            last = m.group(1).split(".")[-1]
            if last in gmods and last not in amods:
                direct.setdefault(last, []).append(f.stem)
    both = sorted(set(gmods) & amods)
    closure = set()
    stack = list(direct)
    while stack:
        m = stack.pop()
        if m in closure:
            continue
        closure.add(m)
        for i in gmods[m][0]:
            if i in gmods and i not in closure:
                stack.append(i)
    print(f"gen39 modules: {len(gmods)}; archive modules: {len(amods)}; names in both: {both}")
    print(f"directly imported by archive files: {len(direct)}")
    for m in sorted(direct):
        print(f"  {m}\t{gmods[m][1]} lines\t<- {' '.join(direct[m])}")
    print(f"in the import closure: {len(closure)}; lines {sum(gmods[m][1] for m in closure)}")
    for m in sorted(closure):
        print(f"  {m}\t{gmods[m][1]}\timports: {' '.join(i for i in gmods[m][0] if i in gmods)}")
    out = sorted(set(gmods) - closure)
    print(f"outside the closure: {len(out)}; lines {sum(gmods[m][1] for m in out)}")
    for m in out:
        print(f"  {m}\t{gmods[m][1]}\timports: {' '.join(i for i in gmods[m][0] if i in gmods)}")


if __name__ == "__main__":
    main()
