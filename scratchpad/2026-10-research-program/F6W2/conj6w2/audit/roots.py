# Auditor's exact check of the three F6W2 roots. The root is read from the .lean file itself (the hexadecimal
# literal of `def n<k> : ℕ := 0x...`), then checked against Niceness.I's literal definition and compared with
# C6T/witness_k<k>.txt. Digits by plain divmod. usage: python3 -I roots.py <program-dir>
import re, sys
sys.set_int_max_str_digits(0)
root = sys.argv[1]

def digits(b, x):
    out = []
    while x:
        x, r = divmod(x, b)
        out.append(r)
    return out

cases = {11: (1580, 819, 1229), 14: (12486, 6554, 9830), 15: (24913, 13107, 19661)}
for k, (Dexp, j, kk) in cases.items():
    src = open(f"{root}/F6W2/conj6w2/src/F6W{k}.lean", encoding="utf-8").read()
    lits = re.findall(rf"def n{k} : ℕ := 0x([0-9a-fA-F]+)\s*\n", src)
    assert len(lits) == 1, "expected exactly one literal"
    allhex = re.findall(r"0x[0-9a-fA-F]+", src)
    n = int(lits[0], 16)
    c6t = open(f"{root}/C6T/witness_k{k}.txt").read().strip()
    same = n == int(c6t, 16)
    b = 2 ** k
    rb = (b - 2) // 5 + 1          # rootBound b 2 3, with ℕ subtraction (b ≥ 2) and floor division
    d2, d3 = digits(b, n * n), digits(b, n ** 3)
    inI = n < b ** rb and len(d2) + len(d3) == b
    D = len(set(d2 + d3))
    print(f"k={k} b={b} hexdigits={len(lits[0])} hexliterals_in_file={len(allhex)} equals_C6T={same} "
          f"digits(n)={len(digits(b, n))} rootBound={rb} n<b^rb={n < b ** rb} len2={len(d2)} len3={len(d3)} "
          f"sum={len(d2) + len(d3)} inI={inI} D={D} expected={Dexp} 4D={4 * D} 3b={3 * b} "
          f"ok={inI and D == Dexp and 3 * b <= 4 * D} j={j}:{len(d2) == j and n * n < b ** j} "
          f"k={kk}:{len(d3) == kk and n ** 3 < b ** kk}")
