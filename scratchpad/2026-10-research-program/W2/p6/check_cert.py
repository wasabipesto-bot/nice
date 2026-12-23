#!/usr/bin/env python3
"""Independent checker for P6 certificates (shares no code with gen_cert.py).

For each line  CERT b Q r n_0 n_1 ... n_K  it checks:
  (a) every n_i lies in I_b (n^2 and n^3 have b base-b digits together), in A_b (n^2(n+1) = b(b-1)/2 mod b-1)
      and n_i = r (mod Q);  (b-1) | Q;  the n_i are distinct;
  (b) every difference vector v = hist(n_i) - hist(n_0) satisfies sum_d v_d = 0 and sum_d d v_d = 0 (mod b-1)
      (a sanity check of Lemma 1; it is a theorem);
  (c) the Smith normal form of the K x (b-1) matrix of differences (columns d = 1..b-1) is
      diag(1, ..., 1, b-1): rank b-1 and index b-1, computed by row AND column operations (not HNF).
Usage: check_cert.py FILE ...   prints one line per CERT and a summary.
"""
import sys


def digits_dc(x, b):
    """base-b digits of x>0 by divide and conquer (least significant first)."""
    if x < b:
        return [x]
    # find k with b^(2k) > x
    k, p = 1, b
    while p * p <= x:
        p *= p
        k *= 2
    hi, lo = divmod(x, p)
    low = digits_dc(lo, b) if lo else [0]
    low += [0] * (k - len(low))
    return low + digits_dc(hi, b)


def histogram(n, b):
    h = [0] * b
    for d in digits_dc(n * n, b) + digits_dc(n * n * n, b):
        h[d] += 1
    return h


def ndigits(x, b):
    return len(digits_dc(x, b))


def snf_diag(A):
    """Smith normal form diagonal of integer matrix A (list of rows), by row and column operations."""
    A = [row[:] for row in A]
    rows, cols = len(A), len(A[0])
    diag = []
    t = 0
    while t < min(rows, cols):
        # find nonzero entry of minimal abs value in submatrix
        best = None
        for i in range(t, rows):
            for j in range(t, cols):
                if A[i][j] and (best is None or abs(A[i][j]) < abs(A[best[0]][best[1]])):
                    best = (i, j)
        if best is None:
            break
        i, j = best
        A[t], A[i] = A[i], A[t]
        for row in A:
            row[t], row[j] = row[j], row[t]
        while True:
            changed = False
            p = A[t][t]
            for i in range(t + 1, rows):
                q = A[i][t] // p
                if q:
                    A[i] = [a - q * c for a, c in zip(A[i], A[t])]
                if A[i][t]:
                    changed = True
            for j in range(t + 1, cols):
                q = A[t][j] // p
                if q:
                    for row in A:
                        row[j] -= q * row[t]
                if A[t][j]:
                    changed = True
            if not changed:
                # divisibility condition: p must divide every entry of the remainder
                bad = None
                for i in range(t + 1, rows):
                    for j in range(t + 1, cols):
                        if A[i][j] % p:
                            bad = i
                            break
                    if bad is not None:
                        break
                if bad is None:
                    break
                A[t] = [a + c for a, c in zip(A[t], A[bad])]
                continue
            # move smallest nonzero of row t / column t to the pivot
            best = (t, t)
            for i in range(t, rows):
                if A[i][t] and abs(A[i][t]) < abs(A[best[0]][best[1]]):
                    best = (i, t)
            for j in range(t, cols):
                if A[t][j] and abs(A[t][j]) < abs(A[best[0]][best[1]]):
                    best = (t, j)
            i, j = best
            A[t], A[i] = A[i], A[t]
            for row in A:
                row[t], row[j] = row[j], row[t]
        diag.append(abs(A[t][t]))
        t += 1
    return diag


def check_line(parts):
    b, Q, r = int(parts[1]), int(parts[2]), int(parts[3])
    ns = [int(x) for x in parts[4:]]
    m = b - 1
    assert Q % m == 0, "Q not a multiple of b-1"
    assert len(set(ns)) == len(ns), "repeated n"
    c = b * (b - 1) // 2
    for n in ns:
        assert ndigits(n * n, b) + ndigits(n ** 3, b) == b, f"{n} not in I_b"
        assert (n * n * (n + 1) - c) % m == 0, f"{n} not in A_b"
        assert (n - r) % Q == 0, f"{n} not in class"
    h0 = histogram(ns[0], b)
    M = []
    for n in ns[1:]:
        h = histogram(n, b)
        v = [h[d] - h0[d] for d in range(b)]
        assert sum(v) == 0
        assert sum(d * v[d] for d in range(b)) % m == 0
        M.append(v[1:])
    dg = snf_diag(M)
    ok = len(dg) == m and all(x == 1 for x in dg[:-1]) and dg[-1] == m
    return ok, b, Q, r, len(ns), dg


def main():
    tot = good = 0
    for fn in sys.argv[1:]:
        for line in open(fn):
            parts = line.split()
            if not parts or parts[0] != "CERT":
                continue
            ok, b, Q, r, k, dg = check_line(parts)
            tot += 1
            good += ok
            nz = [x for x in dg if x != 1]
            print(f"{'OK ' if ok else 'BAD'} b={b} Q={Q} r={r} roots={k} rank={len(dg)} invariant_factors_not_1={nz}")
    print(f"SUMMARY certificates={tot} ok={good}")


if __name__ == "__main__":
    main()
