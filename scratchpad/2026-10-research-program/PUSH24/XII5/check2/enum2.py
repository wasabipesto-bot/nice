# usage: enum2.py MODE args...   MODE = range lo hi | list m1 m2 ...   ; option env-free: alpha fixed 3/40
# prints every digit x < m with J(x) >= ceil(3m/40) or K(x) >= ceil(3m/40), with its r=1 class data.
import sys, math, time
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII5/check2')
from ends import *

def do_base(m, num=3, den=40, xs=None):
    B = Base(m)
    E0 = -(-num * m // den)
    out = []
    if E0 > B.L - 1:
        return out
    for x in (xs if xs is not None else range(1, m)):
        res = []
        if B.probe_low(x, E0):
            J = J_exact(x, m, B.L - 1)
            if J >= E0:
                res.append(('J', J))
        z2, z3 = z23(x, m)
        if B.probe_high(x, E0, z2, z3):
            K = K_exact(x, m, B.L - 1)[0]
            if K >= E0:
                res.append(('K', K))
        for e, ln in res:
            g = math.gcd(x * x, m)
            d = math.gcd(x ** 3, m)
            cls = r1_class(x, m)
            mgp = is_prime(m // g)
            out.append((m, x, e, ln, g, d, int(mgp), cls[0], cls[1], cls[2], cls[3]))
    return out

if __name__ == '__main__':
    t0 = time.time()
    mode = sys.argv[1]
    if mode == 'chunk':
        m, xlo, xhi = int(sys.argv[2]), int(sys.argv[3]), int(sys.argv[4])
        for row in do_base(m, xs=range(max(1, xlo), min(m, xhi))):
            print('L', *row)
        print('# chunk', m, xlo, xhi, 'elapsed', round(time.time() - t0, 1), flush=True)
        sys.exit(0)
    if mode == 'range':
        ms = range(int(sys.argv[2]), int(sys.argv[3]))
    elif mode == 'primes':
        ms = [m for m in range(int(sys.argv[2]), int(sys.argv[3])) if is_prime(m)]
    else:
        ms = [int(a) for a in sys.argv[2:]]
    last = None
    for m in ms:
        for row in do_base(m):
            print('L', *row)
        last = m
        if time.time() - t0 > 280:
            break
    print('# done through m =', last, 'elapsed', round(time.time() - t0, 1), flush=True)
