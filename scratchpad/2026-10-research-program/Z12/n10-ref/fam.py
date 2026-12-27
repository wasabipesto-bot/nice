# N10 referee A(i): every declaration of the port whose text mentions the family (primePowFamily / ppFamily), the
# names bound to a membership hypothesis, and EVERY use of those names in the declaration, classified by the head
# it is passed to. Output lists names only (declaration, file, hypothesis name, consumer head).
import sys, re, collections
sys.path.insert(0, __file__.rsplit("/", 1)[0])
import port
t, ch = port.load()
DECL = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|noncomputable\s+)*(theorem|lemma|def|abbrev|instance|structure)\s+([^\s:({\[]+)")
def decls(text):
    out, cur = [], None
    for i, l in enumerate(text.split("\n")):
        m = DECL.match(l)
        if m: cur = [m.group(2), i + 1, []]; out.append(cur)
        if cur: cur[2].append(l)
    return out
FAM = re.compile(r"\(\s*([^\s():]+)\s*:\s*[^()]*∈\s*(?:Niceness\.)?(?:primePowFamily|ppFamily)\s*\)")
FAM2 = re.compile(r"∀\s*([^\s∈]+)\s*∈\s*(?:primePowFamily|ppFamily)")
res = collections.Counter(); rows = []
for f in sorted(t):
    for name, ln, body in decls(t[f]):
        txt = "\n".join(body)
        if not re.search(r"primePowFamily|ppFamily", txt): continue
        hyps = set(FAM.findall(txt))
        # names introduced by `fun b hf` after a ∀ b ∈ family statement
        for m in re.finditer(r"fun\s+\S+\s+(\w+)", txt): hyps.add(m.group(1)) if "Family" in txt else None
        for h in sorted(hyps):
            if h in ("_",): continue
            for m in re.finditer(r"(?<![\w.'₀-₉])" + re.escape(h) + r"(?![\w'₀-₉])", txt):
                s = txt[max(0, m.start() - 60):m.start()]
                after = txt[m.end():m.end() + 3]
                # consumer head: the nearest identifier applied before the occurrence within the same paren group
                depth, j, head = 0, len(s) - 1, "?"
                while j >= 0:
                    c = s[j]
                    if c == ")": depth += 1
                    elif c == "(":
                        if depth == 0: break
                        depth -= 1
                    j -= 1
                seg = s[j + 1:]
                hm = re.match(r"\s*([A-Za-z_][\w.'₀-₉]*)", seg)
                head = hm.group(1) if hm else "?"
                if after.startswith(".") : head = "PROJECTION"
                pre = s.rstrip()
                if re.search(r"(obtain|rcases|cases|match|unfold|simp|decide|rw|exact)\s*[^\n]*$", s.split("\n")[-1]) and head == "?":
                    head = "TACTIC:" + re.search(r"(obtain|rcases|cases|match|unfold|simp|decide|rw|exact)", s.split("\n")[-1]).group(1)
                rows.append((f, name, h, head)); res[head] += 1
for r in rows: print("\t".join(r))
print("# consumer heads:", dict(res.most_common()))
