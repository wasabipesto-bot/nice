import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
# Referee transcription of F6R/Width.lean (wd, wcost, wOps, wcostOps, setAll, wJoin, wLoop, wStable,
# destsBelow, w0, wAt, kap, K0) and of Spec.progChecks, evaluated on the transcribed program.
from prog import segs, accs, R

def log2(v): return v.bit_length() - 1 if v > 0 else 0   # Nat.log2 (log2 0 = 0)
def gd(w, r): return w[r] if r < len(w) else 0

def wd(w, o):
    op = o[0]
    if op == 'const': return log2(o[2]) + 1
    x, y = o[2], o[3]
    if op == 'add': return max(gd(w, x), gd(w, y)) + 1
    if op == 'mul': return gd(w, x) + gd(w, y)
    return gd(w, x)          # sub, div, mod

def wcost(w, o):
    if o[0] == 'const': return 1 + (log2(o[2]) + 1)
    return 1 + gd(w, o[2]) + gd(w, o[3]) + wd(w, o)

def lset(w, r, v):
    w = list(w)
    if r < len(w): w[r] = v
    return w

def wOps(l, w):
    for o in l: w = lset(w, o[1], wd(w, o))
    return w

def wcostOps(l, w):
    tot = 0
    for o in l:
        tot += wcost(w, o); w = lset(w, o[1], wd(w, o))
    return tot

def setAll(w, acc, c):
    for r in acc: w = lset(w, r, c)
    return w

def wJoin(a, b): return [max(x, y) for x, y in zip(a, b)]
def wLoop(body, acc, w): return setAll(wJoin(w, wOps(body, setAll(w, acc, 1))), acc, 1)
def wStable(body, acc, w):
    wb = wOps(body, w)
    return all((r in acc) or gd(wb, r) <= gd(w, r) for r in range(len(w)))
def destsBelow(l, n): return all(o[1] < n for o in l)

w0 = [1] + [0] * (R.top - 1)

def wNext(seg, acc, w):
    return wOps(seg[1], w) if seg[0] == 'ops' else wLoop(seg[2], acc, w)
def kappa(seg, acc, w):
    if seg[0] == 'ops': return wcostOps(seg[1], w)
    x, body = seg[1], seg[2]
    wl = wLoop(body, acc, w)
    return 2 + gd(wl, x) + wcostOps(body, wl)

wAt = [w0]
for i in range(17):
    wAt.append(wNext(segs[i], accs[i], wAt[i]))
kap = [kappa(segs[i], accs[i], wAt[i]) for i in range(17)]
K0 = sum(kap) + 17

def progChecks():
    ok = True
    for i in range(17):
        s = segs[i]
        if s[0] == 'ops':
            ok &= destsBelow(s[1], R.top)
        else:
            body, acc = s[2], accs[i]
            c1 = destsBelow(body, R.top)
            c2 = wStable(body, acc, wAt[i + 1])
            c3 = all(gd(wAt[i + 1], r) == 1 for r in acc)
            c4 = all((r in acc) or gd(wAt[i], r) <= gd(wAt[i + 1], r) for r in range(R.top))
            ok &= c1 and c2 and c3 and c4
    return ok

if __name__ == '__main__':
    print('kap', kap)
    print('sum kap', sum(kap), 'K0', K0)
    print('progChecks', progChecks())
    print('wAt lengths', {len(w) for w in wAt})
    # cells whose width grows under one more pass, per loop, at the head map (= which cells would need to be accs)
    for i in range(17):
        s = segs[i]
        if s[0] == 'loop':
            body = s[2]; w = wAt[i + 1]
            wb = wOps(body, w)
            grow = [r for r in range(R.top) if wb[r] > w[r]]
            written = sorted({o[1] for o in body})
            print('seg', i, 'accs', accs[i], 'cells widening in a pass', grow, 'written', written)
