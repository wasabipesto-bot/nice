# Referee B, PR 58: from my certifier outputs, the retained sets (ends not certified < E) per exponent and their pairs.
import sys, glob, re; sys.path.insert(0, '.')
from gen import member
for f in sorted(glob.glob('ev/c*.out'), key=lambda s: int(re.findall(r'\d+', s)[0])):
    i = int(re.findall(r'\d+', f)[0]); m = 3 << i
    K, J, fails = set(), set(), []
    for l in open(f):
        w = l.split()
        if w and w[0] in ('E2', 'FAIL'):
            (K if w[2] == 'K' else J).add(int(w[1]))
            if w[0] == 'FAIL': fails.append((int(w[1]), w[2]))
    unequal = [(a, c) for a in K for c in J if a != c]
    def kind(x):
        r = member(x, m)
        return [(N, t) for (_, N, t) in r][:1]
    if K or J or fails:
        print(i, "K-retained", {x: kind(x) for x in K}, "J-retained", {x: kind(x) for x in J}, "unequal pairs", unequal, "uncertified even at E2:", fails)
    else:
        print(i, "none retained")
