# Referee C, XII-10: independent Computation X (list of exceptional primes/digits of Theorem B(b)) and probe.
import sys, os, math, random, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from probe_c import E_of, is_prime, probe_seq, order_plain, verify, cube_roots_mod_p

M0 = 1777778
NV = [1043, 810, 735, 544, 311, 147, 129, 88, 79, 61, 55, 46]
CLS = [(2, t) for t in (7, 11, 25, 29, 43, 47, 61, 65)] + [(4, t) for t in (5, 13, 23, 31, 41, 49, 59, 67)]

def small_primes(n):
    s = bytearray([1]) * (n + 1); s[0] = s[1] = 0
    for i in range(2, int(n ** 0.5) + 1):
        if s[i]: s[i * i::i] = bytearray(len(s[i * i::i]))
    return [i for i in range(n + 1) if s[i]]

def big_factor(D, SP):
    r = abs(D)
    for p in SP:
        if p * p > r: break
        while r % p == 0: r //= p
    # now r is 1, a prime, or has all prime factors > sqrt(original r at break) -- handle generally:
    if r >= M0 and is_prime(r): return r
    # otherwise r has no prime factor >= M0: r/P <= |D|/M0 < 10,700 would have been removed
    return None

def enumerate_list():
    SP = small_primes(10700)
    trip = []; nD = 0; maxabs = 0
    for q0, ta in CLS:
        for r in range(1, 13):
            for nu in range(-(NV[r - 1] - 1), NV[r - 1]):
                if nu == 0: continue
                D = q0 * q0 * nu ** 3 - r ** 3 * ta * ta
                nD += 1; maxabs = max(maxabs, abs(D))
                assert D != 0
                P = big_factor(D, SP)
                if P is not None: trip.append((P, q0, ta, r, nu))
    return nD, maxabs, trip

def class_ok(x, m, q0, tau):
    X0 = pow(x, 3, m)
    if (q0 * X0 - tau) % m: return False
    a = (q0 * X0 - tau) // m
    return math.gcd(a, q0) == 1

def violates(x, M):
    s = x * x
    for r in range(1, 13):
        v = r * s % M
        if v > M // 2: v -= M
        if abs(v) < NV[r - 1]: return True
    return False

def digits_from_list(trip):
    dig = {}
    for P, q0, ta, r, nu in trip:
        m = 9 * P
        for tau in (ta, -ta):
            x0 = tau * r * pow(q0 * nu, -1, P) % P
            assert (q0 * pow(x0, 3, P) - tau) % P == 0 and (r * x0 * x0 - nu) % P == 0
            for i in range(9):
                x = x0 + i * P
                if 1 <= x <= m - 1 and x % 3 and class_ok(x, m, q0, tau):
                    dig.setdefault(P, set()).add((x, q0, tau))
    return dig

def class_digits(M):
    """all digits of the 16 classes (both signs) at prime M, from cube roots."""
    m = 9 * M; out = []
    for q0, ta in CLS:
        for tau in (ta, -ta):
            for rt in cube_roots_mod_p(tau * pow(q0, -1, M), M):
                for i in range(9):
                    x = rt + i * M
                    if 1 <= x <= m - 1 and x % 3 and class_ok(x, m, q0, tau):
                        out.append((x, q0, tau))
    return out

def main():
    mode = sys.argv[1]
    t0 = time.time()
    nD, maxabs, trip = enumerate_list()
    primes = sorted({t[0] for t in trip})
    print('integers', nD, 'max|D|', maxabs, 'entries with a prime >= M0', len(trip),
          'distinct (P,entry)', len(set(trip)), 'primes', len(primes), 'largest', primes[-1], 't=%.1fs' % (time.time() - t0), flush=True)
    dig = digits_from_list(trip)
    ndig = sum(len(v) for v in dig.values())
    # each listed digit really violates the profile
    bad = sum(1 for P, v in dig.items() for (x, q0, tau) in v if not violates(x, P))
    print('digits', ndig, 'primes with digits', len(dig), 'listed digits not violating profile', bad, flush=True)
    if mode == 'list':
        return
    if mode == 'complete':
        rnd = random.Random(int(sys.argv[2]))
        lst = set(primes)
        samp = []
        while len(samp) < int(sys.argv[3]):
            M = rnd.randrange(M0, 6_000_000)
            if is_prime(M): samp.append(M)
        samp += rnd.sample(primes, int(sys.argv[4]))
        mism = 0; nviol = 0; ncd = 0
        for M in samp:
            cd = class_digits(M); ncd += len(cd)
            viol = {x for (x, q0, tau) in cd if violates(x, M)}
            nviol += len(viol)
            listed = {x for (x, q0, tau) in dig.get(M, set())}
            if viol != listed: mism += 1; print('MISMATCH', M, sorted(viol ^ listed))
        print('completeness sample', len(samp), 'primes,', ncd, 'class digits,', nviol, 'violating, mismatches', mism)
        return
    if mode == 'probe':
        stride = int(sys.argv[2]); cap = int(sys.argv[3])
        nde = und = probes = mx = 0; k = 0
        for P in sorted(dig):
            k += 1
            if k % stride: continue
            m = 9 * P; b = m + 1; E = E_of(m)
            for (x, q0, tau) in sorted(dig[P]):
                for end in ('lo', 'hi'):
                    w, n = probe_seq(b, m, x, end, E, order_plain(end, E), cap)
                    nde += 1; probes += n; mx = max(mx, n)
                    if w is None:
                        und += 1; print('UND', P, x, end, flush=True)
        print('probe stride', stride, 'digit-ends', nde, 'undecided', und, 'probes', probes, 'max', mx,
              't=%.1fs' % (time.time() - t0))

if __name__ == '__main__':
    main()
