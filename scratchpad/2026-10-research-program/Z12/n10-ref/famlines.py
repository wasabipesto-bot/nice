# screen-only helper (output not saved): uses of a membership hypothesis other than binding / interface lemmas.
import sys, re
sys.path.insert(0, __file__.rsplit("/", 1)[0])
import port
t, ch = port.load()
DECL = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+)*(theorem|lemma|def|abbrev|instance|structure)\s+([^\s:({\[]+)")
IFACE = re.compile(r"family_(two_le|mod_four|mod_five|primePow)\s+\(?\s*$|family_(two_le|mod_four|mod_five|primePow)\s+")
for f in sorted(t):
    L = t[f].split("\n"); starts = [i for i, l in enumerate(L) if DECL.match(l)] + [len(L)]
    for a, b in zip(starts, starts[1:]):
        body = L[a:b]; txt = "\n".join(body)
        if not re.search(r"primePowFamily|ppFamily", txt): continue
        names = set(re.findall(r"\(\s*(\w+)\s*:\s*[^()]*∈\s*(?:Niceness\.)?(?:primePowFamily|ppFamily)\s*\)", txt))
        names |= set(re.findall(r"fun\s+\w+\s+(\w+)\s", txt)) if re.search(r"∀ \w+ ∈ (primePowFamily|ppFamily)", txt) else set()
        for k, l in enumerate(body):
            for h in names:
                for m in re.finditer(r"(?<![\w.'])" + re.escape(h) + r"(?![\w'₀₁₂])", l):
                    pre = l[:m.start()]
                    if re.search(r"family_(two_le|mod_four|mod_five|primePow)\s*\(?$", pre.rstrip()) or re.search(r"family_(two_le|mod_four|mod_five|primePow)\s+$", pre): continue
                    if re.search(r"\(\s*$", pre) and re.match(r"\s*:", l[m.end():]): continue
                    print(f"{f}:{a+k+1} [{DECL.match(L[a]).group(2)}:{h}] {l.strip()[:150]}")
