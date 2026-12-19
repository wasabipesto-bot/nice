"""Control (i): every unit digit with a long end in elines_1001_1e6.txt against the list of PR 92.
Own code. Usage: python3 -I units_data.py ELINES"""
import sys
from math import gcd

def classify(m, x):
    """Return (in_list_headline, in_list_refined, details)."""
    X = pow(x, 3, m)
    t0 = min(X, m - X)
    sq = pow(x, 2, m)
    Ns = [N for N in range(1, 6) if sq == N % m or sq == (-N) % m]
    H = {Z: m // gcd(m, (x - Z) % m) for Z in (1, -1, 2, -2)}
    cap_hi = {1: 231, -1: 231, 2: 159, -2: 159}
    cap_lo = {1: 100, -1: 100, 2: 64, -2: 64}
    head = bool(Ns) or any(H[Z] <= cap_hi[Z] for Z in H)
    if t0 <= 20:
        Zs = [Z for Z in H if X == (Z ** 3) % m and H[Z] <= cap_hi[Z]]
        ref = bool(Zs)
    else:
        ref = bool(Ns) or any(H[Z] <= cap_lo[Z] for Z in H)
    return head, ref, dict(t0=t0, Ns=Ns, H=H)

def main():
    rows = {}
    for line in open(sys.argv[1]):
        p = line.split()
        if not p or p[0] != 'E':
            continue
        b, x, side, e = int(p[1]), int(p[2]), p[3], int(p[4])
        m = b - 1
        if gcd(x, m) != 1:
            continue
        rows.setdefault((m, x), []).append((side, e))
    print('unit digits with a long end:', len(rows))
    bad_head = []; bad_ref = []
    best = {}
    for (m, x), ends in sorted(rows.items()):
        head, ref, d = classify(m, x)
        emax = max(e for _, e in ends)
        tag = 'IN' if ref else ('HEAD-ONLY' if head else 'OUT')
        if not head:
            bad_head.append((m, x, ends, d))
        if not ref:
            bad_ref.append((m, x, ends, d))
        print(tag, m, x, ends, 't0=%d' % d['t0'], 'N=%s' % d['Ns'],
              'H=' + ','.join('%d:%d' % (Z, d['H'][Z]) for Z in (1, -1, 2, -2)),
              'frac=%.4f' % (emax / m))
    print('outside headline list:', len(bad_head), 'largest m', max([r[0] for r in bad_head], default=None))
    print('outside refined list:', len(bad_ref), 'largest m', max([r[0] for r in bad_ref], default=None))

main()
