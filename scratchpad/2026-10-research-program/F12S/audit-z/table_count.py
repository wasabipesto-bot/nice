# Role Z: the C12.68 table parsed from the head of box-descent/PROOF.md and progression-grid/PROOF.md (given as
# arguments), compared with each other and with rowTbl of the sketch, and counted (expect 267 quadruples, 175 triples).
import sys, re
def parse(path):
    rows = {}
    for ln in open(path):
        mm = re.match(r'^\|(\d+)\|(\d+)\|(\d+)\|([\d,]+)\|$', ln.strip())
        if mm:
            g, d, s = map(int, mm.groups()[:3])
            if (g, d) not in rows: rows[(g, d)] = (s, [int(t) for t in mm.group(4).split(',')])
    return rows
lean = {(3,3):(3,[24,15,9]),(4,4):(2,[28,22,16,10]),(4,8):(2,[30,24,18,10]),(7,7):(7,[28,21,21,14,14,7,7,7]),
        (8,8):(8,[24,24,16,16,16,8,8,8]),(9,9):(3,[27,24,21,18,18,15,12,9,9,6]),(9,27):(3,[42,36,33,30,27,24,21,15,12,9,6])}
A, B = parse(sys.argv[1]), parse(sys.argv[2])
print('box-descent == progression-grid:', A == B, '; == rowTbl:', A == lean, '; rows', sorted(A))
quads = set()
for (g, d), (s, bs) in A.items():
    for Q, bd in enumerate(bs, 1):
        for t in range(s, bd + 1, s): quads.add((g, d, Q, t))
for d in (4, 8): quads.add((4, d, 6, 12))
print('quadruples', len(quads), 'triples', len({(g, Q, t) for g, d, Q, t in quads}))
eleven = [(3,1,3),(4,1,2),(4,1,4),(4,2,4),(7,1,7),(8,1,8),(9,1,3),(9,1,6),(9,2,3),(9,2,6),(9,3,3)]
resid = [(3,1,6),(4,1,6),(9,4,3)]
tr = {(g, Q, t) for g, d, Q, t in quads}
print('eleven in table', all(e in tr for e in eleven), '; residuals in table', all(e in tr for e in resid))
print('ElevenT = g*t:', [(g, Q, g * t) for g, Q, t in eleven]); print('ResidT = g*t:', [(g, Q, g * t) for g, Q, t in resid])
