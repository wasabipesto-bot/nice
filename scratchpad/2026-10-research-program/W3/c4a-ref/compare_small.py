"""Compare the referee's transcription with the author's pinned.py on every valid pair of small bases,
check Lemma 1.1 with the referee's own decomposition (written from the report's statement, not the author's code),
and check Proposition 3.2 (MiddleUsesLeftover and n in A => JoinPasses) on every n of A_b.
Usage: python3 -I compare_small.py BMAX AUTHOR_DIR
"""
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import ref_pinned as R

bmax = int(sys.argv[1])
sys.path.insert(1, sys.argv[2])
import pinned as P  # author's file, imported only for the comparison


def decomposed(b, x, y):
    L = R.root_len(b); s = L // 2; B = b ** s
    n = x * B + y
    lam = lambda m: R.length(b, m * m) + R.length(b, m ** 3)
    # (i): own computation of the interval by linear scan over the whole range is too slow; use the definition directly
    i_ok = (n < b ** L) and lam(n) == b
    m = b - 1
    t = b * (b - 1) // 2
    r = (x + y) % m
    ii_ok = (r * r + r ** 3 - t) % m == 0
    E = R.low_digits(b, y * y, s) + R.low_digits(b, y ** 3, s)
    D = (R.common_top(b, (x * B) ** 2, (x * B + B - 1) ** 2, s)
         + R.common_top(b, (x * B) ** 3, (x * B + B - 1) ** 3, s))
    iii_ok = R.nodup(D) and R.nodup(E) and not (set(D) & set(E))
    W = (n ** 3 // b ** L) % B
    wd = [R.dig(b, W, i) for i in range(s)]
    iv_ok = not (set(D + E) & set(wd))
    return i_ok and ii_ok and iii_ok and iv_ok, (E + D == R.forced_digits(b, x, y)), wd == R.join_window(b, x, y)


tot = 0; npass = 0; bad = []
for b in range(2, bmax + 1):
    L = R.root_len(b); s = L // 2; B = b ** s
    U = b ** (L - s)
    cnt = 0
    for x in range(U // b, U):
        for y in range(B):
            mine = R.join_passes(b, x, y)
            theirs = P.join_passes(b, x, y)
            dec, fd_ok, win_ok = decomposed(b, x, y)
            tot += 1
            cnt += mine
            if not (mine == theirs == dec and fd_ok and win_ok):
                bad.append((b, x, y, mine, theirs, dec, fd_ok, win_ok))
    npass += cnt
    # Proposition 3.2
    p32 = 0; p32bad = 0; nA = 0
    if b >= 12:
        for n in range(b ** (L - 1), b ** L):
            if R.in_A(b, n):
                nA += 1
                if R.middle_uses_leftover(b, n):
                    p32 += 1
                    if not R.join_passes(b, n // B, n % B):
                        p32bad += 1
    print(f"b={b} L={L} s={s} pairs={(U - U // b) * B} pass={cnt} |A|={nA} MUL={p32} prop32_violations={p32bad}", flush=True)
print("total pairs", tot, "passing", npass, "disagreements", len(bad))
for t in bad[:20]:
    print("BAD", t)
