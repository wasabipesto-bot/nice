# Reader B-M4: sweep lemmas.py tests over every m = 12k (3 ∤ k) in [lo, hi] with G3(m) nonempty.
import sys, io, contextlib
sys.path.insert(0, "/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII2/readB-M4")
import lemmas
from lemmas import G3_digits
lo, hi = int(sys.argv[1]), int(sys.argv[2])
ms = [m for m in range(lo - lo % 12 + 12, hi + 1, 12) if m % 9 and m >= 3888 and G3_digits(m)]
out = io.StringIO()
sys.argv = ["x"] + [str(m) for m in ms]
with contextlib.redirect_stdout(out):
    exec(open(lemmas.__file__).read().split('if __name__ == "__main__":')[1].replace("\n    ", "\n"), vars(lemmas))
lines = out.getvalue().splitlines()
bad = [l for l in lines if "VIOLATED" in l or "class count" in l or "fails=0" not in l.split("|")[0] or "G3c fails=0" not in l]
import re
fw = max(float(re.search(r"F worst J,K/bound=([0-9.]+)", l).group(1)) for l in lines if l.startswith("m="))
gw = max(float(re.search(r"G3 lemma=\S+ bound=[0-9.]+ worst/bound=([0-9.]+)", l).group(1)) for l in lines if l.startswith("m=") and "lemma=none" not in l)
print("bases", len(ms), "bad lines", len(bad), "max F ratio", fw, "max G3 ratio (lemma applies)", gw)
for l in bad[:10]: print(l)
