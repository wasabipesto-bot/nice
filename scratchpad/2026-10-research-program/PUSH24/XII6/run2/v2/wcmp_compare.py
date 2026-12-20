"""run2 v2 (c): compare c12x v2 W lines with the first run's at the chosen bases.
python3 -I wcmp_compare.py run1_W.txt wcmp_out ends.txt > wcmp_report.txt
ends.txt: output of `c12x_v2 ends b a ...` for every top digit a of a first-run-only word (reason L = length rule)."""
import sys, os, glob
r1 = {}
for l in open(sys.argv[1]):
    p = l.split(); r1.setdefault(int(p[1]), set()).add(tuple(p[1:7]))
x = {}; s_ok = {}; nbase = 0
for f in glob.glob(os.path.join(sys.argv[2], "*.out")):
    b = int(os.path.basename(f)[:-4]); nbase += 1; x[b] = set(); lines = open(f).read().split("\n")
    s_ok[b] = any(l.startswith("S ") and " nice=0 " in l + " " for l in lines) and lines[-2].startswith("DONE")
    for l in lines:
        if l.startswith("W "): x[b].add(tuple(l.split()[1:7]))
ends = {}
if len(sys.argv) > 3 and os.path.exists(sys.argv[3]):
    for l in open(sys.argv[3]):
        p = l.split()
        if p and p[0] == "ends": ends[(p[1], p[2])] = (p[6], p[7])   # P, reason
both = only1 = onlyx = vdiff = 0; only1_len = 0; only1_other = []; nice = 0
for b in sorted(r1):
    if b not in x: continue
    k1 = {w[:5]: w[5] for w in r1[b]}; kx = {w[:5]: w[5] for w in x[b]}
    for w, v in k1.items():
        if w in kx:
            both += 1; vdiff += kx[w] != v
        else:
            only1 += 1
            e = ends.get((w[0], w[1]))
            if e and e[1] == "L": only1_len += 1
            else: only1_other.append((w, e))
    onlyx += sum(1 for w in kx if w not in k1)
    nice += sum(1 for v in kx.values() if v != "not")
print("bases run: %d (of %d with first-run words); S nice=0 and DONE present at %d" % (len(x), len(r1), sum(s_ok.values())))
print("first-run words at these bases: %d; c12x words: %d" % (sum(len(v) for b, v in r1.items() if b in x), sum(len(v) for v in x.values())))
print("words in both: %d, verdict differs: %d" % (both, vdiff))
print("first run only: %d, of which top digit removed by c12x's length rule (P_a <= 3, reason L): %d; other: %d" % (only1, only1_len, len(only1_other)))
for w, e in only1_other[:20]: print("  other:", " ".join(w), e)
print("c12x only: %d (all 'not': %s); NICE in c12x: %d" % (onlyx, nice == 0, nice))
