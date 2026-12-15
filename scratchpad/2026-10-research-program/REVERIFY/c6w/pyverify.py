"""Path P: exact n^2, n^3 by Python built-in integers, base-2^k digits by slicing the binary string.

Usage: python3 -I pyverify.py DIR label [label ...]   reads DIR/<label>.bin (little-endian n)
       python3 -I pyverify.py DIR k3                  enumerates I_8 (k = 3 is stated existentially)
Definitions (pinned Basic.lean): n in I_b  iff  n < b^((b-2)/5+1)  and  len_b(n^2) + len_b(n^3) = b;
D = number of distinct values among the base-b digits (Nat.digits, no leading zeros) of n^2 and n^3.
"""
import json, sys, time


def digits_pow2(x, k):
    """Base-2^k digits of x > 0 as a set, and their count (the length)."""
    s = format(x, "b")
    pad = (-len(s)) % k
    s = "0" * pad + s
    vals = set(int(s[i:i + k], 2) for i in range(0, len(s), k))
    return vals, len(s) // k


def digits_generic(x, b):
    out = []
    while x:
        x, r = divmod(x, b)
        out.append(r)
    return out


def check(n, k):
    b = 2 ** k
    in_range = 0 < n < b ** ((b - 2) // 5 + 1) if k <= 12 else (0 < n and n.bit_length() <= k * ((b - 2) // 5 + 1))
    n2 = n * n
    n3 = n2 * n
    if k <= 12:  # small: plain division, as in Nat.digits
        d2, d3 = digits_generic(n2, b), digits_generic(n3, b)
        l2, l3, D = len(d2), len(d3), len(set(d2) | set(d3))
    else:
        s2, l2 = digits_pow2(n2, k)
        s3, l3 = digits_pow2(n3, k)
        D = len(s2 | s3)
    return {"in_range": in_range, "len_sq": l2, "len_cu": l3, "len_sum_eq_b": l2 + l3 == b,
            "in_I_b": in_range and l2 + l3 == b, "D": D, "target_3b_4": 3 * b / 4, "margin": D - 3 * b / 4,
            "4D_ge_3b": 4 * D >= 3 * b,
            "n2_mod_2^61-1": n2 % (2 ** 61 - 1), "n3_mod_2^61-1": n3 % (2 ** 61 - 1)}


if __name__ == "__main__":
    d = sys.argv[1]
    for lab in sys.argv[2:]:
        t0 = time.time()
        if lab == "k3":
            b = 8
            wins = []
            for n in range(1, b ** ((b - 2) // 5 + 1)):
                r = check(n, 3)
                if r["in_I_b"] and r["4D_ge_3b"]:
                    wins.append((n, r["D"]))
            print(json.dumps({"label": "k3", "witnesses_n_D": wins, "secs": round(time.time() - t0, 2)}), flush=True)
            continue
        k = int(lab[1:3])
        with open("%s/%s.bin" % (d, lab), "rb") as fh:
            n = int.from_bytes(fh.read(), "little")
        r = check(n, k)
        r.update({"label": lab, "k": k, "path": "P", "secs": round(time.time() - t0, 2)})
        print(json.dumps(r), flush=True)
