#!/usr/bin/env python3
"""Independent check of a witness: n = (a*2^(k*m) + r)/d, digits by shift-and-mask,
I_b by the length sum, D = distinct digit values, and the A_b sieve.
usage: verify.py K M D A R   (or: verify.py --json out/*.json, which checks every max witness)"""
import json
import sys


def check(k, m, d, a, r):
    b = 1 << k
    N = a * (1 << (k * m)) + r
    assert N % d == 0, "d does not divide"
    n = N // d
    vals = set()
    lens = []
    for x in (n * n, n * n * n):
        L = 0
        while x >> (k * L):
            vals.add((x >> (k * L)) & (b - 1))
            L += 1
        lens.append(L)
    in_I = lens[0] + lens[1] == b
    sieve = (n * n + n ** 3 - b * (b - 1) // 2) % (b - 1) == 0
    return {"k": k, "n_bits": n.bit_length(), "lens": lens, "in_I": in_I, "D": len(vals),
            "D_over_b": len(vals) / b, "ge_3b4": 4 * len(vals) >= 3 * b, "in_A": sieve}


if __name__ == "__main__":
    if sys.argv[1] == "--json":
        for f in sys.argv[2:]:
            r = json.load(open(f))
            if not r.get("witness_d_a_r"):
                continue
            d, a, rr = r["witness_d_a_r"]
            c = check(r["k"], r["m"], d, a, rr)
            ok = c["in_I"] and c["D"] == r["max_D"] and (c["in_A"] or r["variant"] not in "ACE")
            print(f, r["variant"], c, "MATCH" if ok else "MISMATCH", flush=True)
    else:
        print(check(*map(int, sys.argv[1:6])))
