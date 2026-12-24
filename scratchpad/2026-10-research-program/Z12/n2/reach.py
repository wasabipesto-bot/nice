#!/usr/bin/env python3
"""Text reachability inside the regenerated conjecture-3 layer (gen39), starting from the names the archive uses.

Text reading only. Usage: python3 -I reach.py <archive dir> <gen39 dir> > reach.tsv
Seeds: gen39 declarations whose short name occurs as a word in an archive file and is not declared in the
archive itself.  Edges: declaration A -> declaration B if B's short name occurs as a word in A's text and B is
declared in a file that A's file can see (the same file, earlier line, or a file earlier in the import order).
Several declarations of one short name (other namespaces, the duplicated base file) are ALL followed, so the
reached set is an over-estimate.  Output: every reached declaration with flags of its statement:
POW (`= 2^`), TWO (`2^` anywhere in the statement), P2 (prime_two / Even / Odd / `% 2` / ` 2 ∣` in the whole
declaration), COP (Coprime in the whole declaration), SUB (a sub-digit scale `s/3`, `s/4`, `s/9`, `s*h/6`).
"""
import re
import sys
from pathlib import Path

DECL = re.compile(
    r"^(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+)*"
    r"(theorem|lemma|def|abbrev|structure|instance|inductive|class)\b\s*([^\s:({\[]+)"
)
WORD = re.compile(r"[A-Za-z_][\w'.]*")
FLAGS = {
    "POW": (re.compile(r"=\s*2\s*\^|2\s*\^\s*\w+\s*="), "stmt"),
    "TWO": (re.compile(r"\(?2(?::[ℕℝℤ]\))?\s*\^\s*\(?[a-zA-Z_]"), "stmt"),
    "P2": (re.compile(r"prime_two|\bEven\b|\bOdd\b|%\s*2\b|(?<![\w^*)])2\s*∣|\(2:[ℕℤ]\)\s*∣"), "all"),
    "COP": (re.compile(r"Coprime|coprime"), "all"),
    "SUB": (re.compile(r"s\s*/\s*\d|s\s*\*\s*h\s*/\s*6|depthZ|qZ\b|bandBlock"), "all"),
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
            # a namespace/section/end line ends nothing; keep text (cheap over-estimate)
            cur[2].append(ln)
    if cur:
        out.append(cur)
    return out


def import_order(gen):
    imps = {}
    for f in gen.glob("*.lean"):
        imps[f.stem] = [m.group(1) for m in re.finditer(r"^import\s+(\S+)", f.read_text(encoding="utf-8", errors="replace"), re.M)]
    seen = {}

    def anc(m):
        if m in seen:
            return seen[m]
        s = set()
        for i in imps.get(m, []):
            if i in imps:
                s.add(i)
                s |= anc(i)
        seen[m] = s
        return s

    return {m: anc(m) for m in imps}


def main():
    arch, gen = Path(sys.argv[1]), Path(sys.argv[2])
    arch_names, arch_words = set(), set()
    arch_imports = set()
    for f in sorted(arch.glob("*.lean")):
        t = f.read_text(encoding="utf-8", errors="replace")
        for name, _, _ in decls(f):
            arch_names.add(name.split(".")[-1])
        for w in WORD.findall(t):
            for part in w.split("."):
                arch_words.add(part)
        for m in re.finditer(r"^import\s+(\S+)", t, re.M):
            arch_imports.add(m.group(1))
    anc = import_order(gen)
    visible_from_arch = set()
    for m in arch_imports:
        if m in anc:
            visible_from_arch.add(m)
            visible_from_arch |= anc[m]
    D = []  # (file stem, line, name, short, text)
    by_short = {}
    for f in sorted(gen.glob("*.lean")):
        for name, line, body in decls(f):
            short = name.split(".")[-1]
            idx = len(D)
            D.append((f.stem, line, name, short, "\n".join(body)))
            by_short.setdefault(short, []).append(idx)
    seeds = [i for i, d in enumerate(D)
             if len(d[3]) >= 4 and d[3] in arch_words and d[3] not in arch_names and d[0] in visible_from_arch]
    reached = set(seeds)
    stack = list(seeds)
    while stack:
        i = stack.pop()
        fstem, line, _, _, text = D[i]
        words = set()
        for w in WORD.findall(text):
            for part in w.split("."):
                words.add(part)
        for w in words:
            for j in by_short.get(w, ()):
                if j in reached:
                    continue
                g = D[j]
                if g[0] == fstem and g[1] < line or g[0] in anc.get(fstem, ()):
                    reached.add(j)
                    stack.append(j)
    print("file\tline\tname\tseed\tflags")
    seedset = set(seeds)
    for i in sorted(reached, key=lambda k: (D[k][0], D[k][1])):
        fstem, line, name, short, text = D[i]
        k = text.find(":=")
        stmt = text if k < 0 else text[:k]
        fl = [a for a, (r, where) in FLAGS.items() if r.search(stmt if where == "stmt" else text)]
        print(f"{fstem}\t{line}\t{name}\t{'seed' if i in seedset else ''}\t{','.join(fl)}")
    print(f"# declarations in gen39: {len(D)}; seeds: {len(seeds)}; reached: {len(reached)}", file=sys.stderr)


if __name__ == "__main__":
    main()
