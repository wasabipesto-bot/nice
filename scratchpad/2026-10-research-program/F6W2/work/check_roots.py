# Recompute: n in I_b (n < b^((b-2)//5+1), len(n^2)+len(n^3)=b) and D = #distinct digits of n^2,n^3 in base b.
import sys
sys.set_int_max_str_digits(0)
def digits(x, b):
    # b = 2^k: exact via bit slicing (b is a power of two)
    k = b.bit_length() - 1
    out = []
    m = b - 1
    while x:
        out.append(x & m); x >>= k
    return out
def digits_divmod(x, b):
    out = []
    while x:
        x, r = divmod(x, b); out.append(r)
    return out
exp = {11: 1580, 14: 12486, 15: 24913}
for k in (11, 14, 15):
    s = open(f'C6T/witness_k{k}.txt').read().strip()
    n = int(s, 16); b = 2**k
    d2, d3 = digits(n*n, b), digits(n**3, b)
    if k == 11:
        assert d2 == digits_divmod(n*n, b) and d3 == digits_divmod(n**3, b)
    D = len(set(d2) | set(d3))
    print(k, len(s), 'hexdigits', n < b**((b-2)//5+1), len(d2), len(d3), len(d2)+len(d3) == b, 'D', D, D == exp[k], 4*D >= 3*b)
