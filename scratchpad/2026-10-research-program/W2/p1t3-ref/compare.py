# compare.py: the referee's ref3 outputs against lev3 (report), tk (first report) and rcount (first referee).
# usage: python3 -I compare.py OUT... (ref3 outputs); paths of the other files are fixed below.
import re, sys, os
W2 = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
def kv(line): return dict(re.findall(r'(\w[\w()\-!=<>]*)=(-?\d+)', line))
mine = {}
for fn in sys.argv[1:]:
    for line in open(fn):
        if line.startswith('b='):
            d = kv(line); mine[int(d['b'])] = d
lev = {}
for line in open(os.path.join(W2, 'p1t/level3/lev3_5_149.txt')):
    d = kv(line)
    if 'b' in d: lev[int(d['b'])] = d
tk = {}
for line in open(os.path.join(W2, 'p1t/m4out/tk_3_200_K4.txt')):
    d = kv(line.split('|')[0])
    if 'b' in d: tk[int(d['b'])] = d
rc = {}
for line in open(os.path.join(W2, 'p1t-ref/m4out/r_3_200_K4.txt')):
    f = line.split('|')[0].split()
    if len(f) >= 5: rc[int(f[0])] = {'T2': f[2], 'T3': f[3], 'T4': f[4]}
bad = 0
pairs = [('T3','T3'),('T4','T4'),('excess6','excess6'),('units','units'),('sumLu','sum(L-6)units'),
         ('R3','R3'),('sumLR3','sum(L-6)R3'),('sumLbR3','sum(Lb-6)R3'),('Lbviol','Lbviol')]
nl = nt = nr = 0
for b in sorted(mine):
    m = mine[b]
    if b in lev:
        nl += 1
        for a, c in pairs:
            if m[a] != lev[b][c]: bad += 1; print('lev3 mismatch', b, a, m[a], lev[b][c])
    for src, name in ((tk, 'tk'), (rc, 'rcount')):
        if b in src:
            if name == 'tk': nt += 1
            else: nr += 1
            for a in ('T2', 'T3', 'T4'):
                if m[a] != src[b][a]: bad += 1; print(name, 'mismatch', b, a, m[a], src[b][a])
print(f'bases in ref3 output: {len(mine)}; compared with lev3: {nl}, tk: {nt}, rcount: {nr}; mismatches: {bad}')
keys = ['Lbviol','unitL<6','step1viol','Nviol','capviol','phiviol','phiexactviol','thetaviol','n0y!=n1y','negr0','L6fail']
for b in sorted(mine):
    m = mine[b]
    flags = [k for k in keys if k in m and m[k] != '0']
    print(f"b={b} q={m.get('q','-')} T3={m['T3']} T4={m['T4']} excess6={m['excess6']} ok={m['ok']} "
          f"sumLR3={m.get('sumLR3', m.get('sumLeven','-'))} sumLbR3={m.get('sumLbR3','-')} minr0Phi={m.get('minr0Phi','-')} maxm11={m.get('maxm11','-')} maxm00={m.get('maxm00','-')} A={m.get('A','-')} "
          f"combviol={m.get('combviol','-')} emptyspecial={m.get('emptyspecial','-')} nonzero-violation-columns={flags}")
