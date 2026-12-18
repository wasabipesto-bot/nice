"""Referee C (pr88): the digits that controls.py left unresolved (no repeat within 4e6 positions):
certified square-cube collisions by ./sqcube (C, validated here against controls.py's streaming)."""
import subprocess, random
from math import gcd
from controls import low_digits, high_digits, J, K, prime_near, cbrt_mod_p, crt


def validate():
    random.seed(7)
    n = 0
    for m in (97, 1000, 4 * 1009, 1600000172, 3000000019, 2 ** 31 + 11):
        for _ in range(6):
            x = random.randrange(1, m)
            out = subprocess.run(["./sqcube", "v", str(m), str(x), "400"], capture_output=True, text=True, check=True).stdout.split("\n")
            hi = list(high_digits(x, m, 400)); lo = list(low_digits(x, m, 400))
            for line in out:
                if not line:
                    continue
                t, p, d2, y, d3 = line.split(); p, d2, y, d3 = int(p), int(d2), int(y), int(d3)
                if t == "H":
                    assert (d2, d3) == hi[p - 1] and y == d2, (m, x, line)
                else:
                    assert (d2, d3) == lo[p] and (p < 2 or y == d2), (m, x, line)
                n += 1
    # the collision bounds against exact ends where the exact end is cheap
    for m in (1600000172, 2 ** 31 + 11):
        for _ in range(10):
            x = random.randrange(1, m)
            kb, jb = map(int, subprocess.run(["./sqcube", str(m), str(x), str(m // 10 + 1)], capture_output=True, text=True, check=True).stdout.split())
            kx, jx = K(x, m), J(x, m)
            assert kx <= kb and jx <= jb, (m, x, kx, kb, jx, jb)
    return n


def main():
    print("validated %d digit lines; bounds >= exact ends on 30 random digits" % validate(), flush=True)
    P1 = prime_near(400_000_003)
    m = 4 * P1
    E = -(-m // 10)
    rows = []
    for Q in (1, 2, 3):
        for t in range(2, 17, 2):
            for s in (1, -1):
                if Q == 2 and (t // 2) % 2:
                    continue
                yP = cbrt_mod_p(s * (t // 2) * pow(Q, -1, P1), P1)
                for par in ((0, 1) if Q == 2 else ((Q * (t // 2)) % 2,)):
                    x = (2 * crt(par, 2, yP, P1)) % m
                    if x and x % P1:
                        rows.append((Q, t, s, x))
    # the primitive class of each digit: smallest Q' <= 3 and t' with Q' x^3 = +-4t' mod 4m
    def prim(x):
        for Q in (1, 2, 3):
            v = (Q * pow(x, 3, 4 * m)) % (4 * m)
            v = min(v, 4 * m - v)
            if v % 4 == 0 and v // 4 <= 100:
                return (Q, v // 4)
        return None
    seen = set()
    for (Q, t, s, x) in rows:
        if x in seen:
            continue
        seen.add(x)
        pc = prim(x)
        cls = pc in ((1, 2), (1, 4), (2, 4))
        out = subprocess.run(["./sqcube", str(m), str(x), str(E)], capture_output=True, text=True, check=True).stdout.split()
        kb, jb = int(out[0]), int(out[1])
        ok = (0 <= kb < E) and (0 <= jb < E)
        print("m=4P=%d x=%d primitive row (4,%d,%d)%s: K <= %d (%.5f m), J <= %d (%.5f m)  %s" % (
            m, x, pc[0], pc[1], " CLASS" if cls else "", kb, kb / m if kb >= 0 else -1, jb, jb / m if jb >= 0 else -1,
            "both < E" if ok else "NOT CERTIFIED < E"), flush=True)


if __name__ == "__main__":
    main()
