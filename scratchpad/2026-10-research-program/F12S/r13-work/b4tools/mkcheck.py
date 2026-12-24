"""Write F12S/r13-work/src/R13Check.lean: one `example` for every frozen statement of round 13, its binders and
type copied character for character from sketch/round13/R13Layer.lean and R13Final.lean (builder 4, leg F).
Usage: python3 -I mkcheck.py <sketch dir> <out file>"""
import re
import sys

OPEN = {"(": ")", "{": "}", "[": "]", "⦃": "⦄"}
FINAL = ["inv13", "nec13", "ends40", "c12_40_R13"]


def blocks(text):
    """yield (name, header text after the name up to the top-level `:=`)"""
    for mt in re.finditer(r"^theorem (\S+)", text, re.M):
        name = mt.group(1)
        k = mt.end()
        depth = 0
        while True:
            ch = text[k]
            if ch in "({[⦃":
                depth += 1
            elif ch in ")}]⦄":
                depth -= 1
            elif depth == 0 and text.startswith(":=", k):
                break
            k += 1
        yield name, text[mt.end():k].rstrip()


def split(header):
    """binders (list of (bracket, text)) and the type"""
    k = 0
    binders = []
    while True:
        while header[k] in " \n":
            k += 1
        ch = header[k]
        if ch in OPEN:
            depth = 0
            j = k
            while True:
                if header[j] in "({[⦃":
                    depth += 1
                elif header[j] in ")}]⦄":
                    depth -= 1
                    if depth == 0:
                        break
                j += 1
            binders.append((ch, header[k:j + 1]))
            k = j + 1
        else:
            assert ch == ":", header[:80]
            return binders, header[k + 1:].strip()


def args(binders):
    out = []
    for br, txt in binders:
        if br != "(":
            continue
        inner = txt[1:-1]
        names = inner.split(" : ", 1)[0].split()
        out += names
    return out


def main():
    sk, outp = sys.argv[1], sys.argv[2]
    layer = open(sk + "/R13Layer.lean").read()
    final = open(sk + "/R13Final.lean").read()
    items = list(blocks(layer)) + [b for b in blocks(final) if b[0] in FINAL]
    assert len(items) == 38, len(items)
    L = ["import R13F1Field", "import R13M1Kernel", "import R13M3Count", "import R13M4Mass", "import R13M5Sub",
         "import R13M5Cert", "import R13A1U", "import R13A1Red", "import R13A2Cost", "import R13A3Nest",
         "import R13A4Claim", "import R13A6Theta", "import R13R1Int", "import R13R2Three", "import R13R3Two",
         "import R13S1Lab", "import R13S3Root", "import R13S3Chk", "import R13S4Loops", "import R13S5Fin", "",
         "/-! Round 13, the check file of the round (`R13Check`, leg F; written by `r13-work/b4tools/mkcheck.py`).",
         "Part of `F12S/conj12s/`, a Lean check of the assembly of a written proof from named hypotheses, NOT a Lean",
         "proof of conjecture 12. One `example` for every frozen statement of the round: the 34 of",
         "`sketch/round13/R13Layer.lean` and the four of `R13Final.lean`, binders and type copied character for",
         "character, each closed by the round's theorem of that name. -/", "",
         "namespace F12S.R13", "", "open Real Finset F12S Lumen.Address F12S.R10 F12S.R12", ""]
    for name, header in items:
        binders, typ = split(header)
        a = args(binders)
        L.append("/-- `%s` -/" % name)
        L.append("example" + header + " :=")
        L.append("  " + " ".join([name] + a))
        L.append("")
    for name, _ in items:
        L.append("#print axioms %s" % name)
    L += ["", "end F12S.R13", ""]
    open(outp, "w").write("\n".join(L))
    print("examples", len(items))


if __name__ == "__main__":
    main()
