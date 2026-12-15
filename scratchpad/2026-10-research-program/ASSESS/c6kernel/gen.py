"""C6-KERNEL spike: roots n_k (k = 13, 17, 19 from C6M; 18 from the contributed PR 6 row), exact D, and the
parameters written into the Lean files. Standard library only. Usage: python3 -I gen.py [k ...]"""
import sys
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/C6M')
import c6m_lib as M


def lumen18():
    k, m, s, f, A, B, Dl, Mo, C = 18, 126, 396, 1782, 20878918117, 21860454252, 22443897231, 22906317483, 1589445764
    b = 2 ** k; p = b - 1; L = (b + 3) // 5; E = s * m
    n = f * p * p * b ** (L - 3) + (b ** E - 1) // p + A * b ** E + C
    for i in range(1, s):
        n += ((B + (i - 1) * Dl) % Mo) * b ** (E - i * m)
    return n


def root(k):
    if k == 18:
        return lumen18()
    return M.root(M.params(k))


def stats(k, n):
    b = 2 ** k
    d2 = M.digits(n * n, k); d3 = M.digits(n ** 3, k)
    return len(d2), len(d3), len(set(d2) | set(d3)), n < b ** ((b - 2) // 5 + 1)


if __name__ == '__main__':
    for k in map(int, sys.argv[1:]):
        n = root(k)
        l2, l3, D, inI = stats(k, n)
        P = M.params(k) if k != 18 else {}
        print(k, 'len2', l2, 'len3', l3, 'sum', l2 + l3, 'D', D, 'margin', D - 3 * 2 ** k // 4, 'n<bound', inI,
              {x: P[x] for x in ('H', 'E', 'tau')} if P else '')
