"""C6S witness check, independent of the search code: Python integers only.
For b = 2^k and a root n read as one hexadecimal line from a file:
  membership in I_b as pinned (Basic.lean): n < b^((b-2)/5 + 1) and len_b(n^2) + len_b(n^3) = b,
  where len_b(x) = length of Nat.digits b x (repeated division, zero has no digits);
  D = number of distinct values in Nat.digits b (n^2) ++ Nat.digits b (n^3);
  target 3b <= 4D.
Usage: python3 verify.py k rootfile"""
import sys


def digits(x, b):
    out = []
    while x > 0:
        x, r = divmod(x, b)
        out.append(r)
    return out


k = int(sys.argv[1])
b = 2 ** k
n = int(open(sys.argv[2]).read().split()[0], 16)
bound = b ** ((b - 2) // 5 + 1)
d2 = digits(n * n, b)
d3 = digits(n * n * n, b)
in_I = (n < bound) and (len(d2) + len(d3) == b)
D = len(set(d2 + d3))
ok = in_I and 3 * b <= 4 * D
print(f"k={k} b={b} n_bits={n.bit_length()} n<b^R={n < bound} len2={len(d2)} len3={len(d3)} "
      f"sum={len(d2) + len(d3)} in_I={in_I} D={D} 3b/4={3 * b / 4:g} 4D>=3b={3 * b <= 4 * D} n_mod_1e9+7={n % 1000000007} "
      f"WITNESS={'YES' if ok else 'NO'}")
