"""Choose the cluster-run check samples (own code).  python3 -I sample.py INDEX BLOCKS OUTDIR
INDEX = index_bases.py output; BLOCKS = run/blocks.txt.  Writes full_shapes.txt ("b shape") and tsample.txt ("b labels")."""
import sys, os, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
def isprime(n):
    if n < 2: return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0: return n == p
    d, s = n - 1, 0
    while d % 2 == 0: d //= 2; s += 1
    for a in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        x = pow(a, d, n)
        if x in (1, n - 1): continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1: break
        else: return False
    return True
LO, HI = 1_000_000, 16_000_000
ok = lambda b: LO < b <= HI and b % 5 != 1
def shape(b):
    m = b - 1
    for G in (1, 3, 4, 7, 8, 9):
        if m % G == 0 and isprime(m // G) and (G == 1 or m // G > 9): return '%dP' % G if G > 1 else 'P'
    return None
idx = {}
for l in open(sys.argv[1]):
    t = list(map(int, l.split())); idx[t[0]] = t[1:]
blocks = [tuple(map(int, l.split())) for l in open(sys.argv[2])]
out = sys.argv[3]; R = random.Random(20261216)
# full brute (all digits), cheapest members: for 3P/4P/8P/9P 20 with pairs + 10 without; 7P and P: 30 lowest
full = []
for G in ('3P', '4P', '8P', '9P', '7P', 'P'):
    g = 1 if G == 'P' else int(G[0])
    w, wo = [], []
    q = (LO // g) + 1
    while len(w) < (20 if G not in ('7P', 'P') else 0) or len(wo) < (10 if G not in ('7P', 'P') else 30):
        b = g * q + 1; q += 1
        if b > HI: break
        if not ok(b) or shape(b) != G: continue
        if idx.get(b, [0, 0, 0])[2] > 0:
            if len(w) < 20 and G not in ('7P', 'P'): w.append(b)
        elif len(wo) < (10 if G not in ('7P', 'P') else 30): wo.append(b)
    full += [(b, G) for b in sorted(w + wo)]
with open(os.path.join(out, 'full_shapes.txt'), 'w') as f:
    for b, G in full: f.write('%d %s\n' % (b, G))
# targeted sample
lab = {}
def add(b, s):
    if ok(b): lab.setdefault(b, []).append(s)
for _ in range(300):
    while True:
        b = R.randint(LO + 1, HI)
        if ok(b) and b not in lab: break
    add(b, 'random')
c = 0; b = HI
while c < 20:
    if ok(b): add(b, 'largest'); c += 1
    b -= 1
for i, lo, hi, n, s in [blocks[0], blocks[-1]] + R.sample(blocks, 40):
    f = lo + 1 + (1 if (lo + 1) % 5 == 1 else 0); l = hi - (1 if hi % 5 == 1 else 0)
    add(f, 'blockfirst'); add(l, 'blocklast')
withE = [b for b in idx]
byshape = {}
for b in withE:
    s = shape(b)
    if s: byshape.setdefault(s, []).append(b)
for G in ('3P', '4P', '8P', '9P'):
    pp = [b for b in byshape.get(G, []) if idx[b][2] > 0]
    for b in R.sample(pp, min(20, len(pp))): add(b, 'shape' + G + '-pairs')
    rest = [b for b in byshape.get(G, []) if idx[b][2] == 0]
    for b in R.sample(rest, min(10, len(rest))): add(b, 'shape' + G + '-ends')
for G, g in (('7P', 7), ('P', 1)):
    mem = []
    while len(mem) < 30:
        q = R.randint(LO // g + 1, HI // g); b = g * q + 1
        if ok(b) and shape(b) == G and b not in mem: mem.append(b)
    for b in mem: add(b, 'shape' + G)
for l in open(os.path.join(out, 'power_members.txt')):
    k, b, st = l.split(); b = int(b)
    if st == 'in-run': add(b, 'power:' + k)
with open(os.path.join(out, 'tsample.txt'), 'w') as f:
    for b in sorted(lab): f.write('%d %s\n' % (b, ','.join(lab[b])))
print(len(full), 'full;', len(lab), 'targeted')
