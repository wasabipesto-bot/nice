"""t3: advisor Test 2 (exact affineness of the count vector in a movable offset) for the rational sparse root
n = R + C + H B^(m+1), R = (B-1)(1+B^m)/p, C = sum C_i B^i + b^x sum D_i B^i (one movable offset x).
Base 8 (fast via oct) and base 6 (generic). Usage: t3_affine.py b m Vmult x0mult steps [H]"""
import sys
b, m, Vm, x0m, steps = (int(a) for a in sys.argv[1:6])
H = int(sys.argv[6]) if len(sys.argv) > 6 else 1
p = b - 1; P = p * p; V = Vm * P; B = b ** V

def digits_count(N):
    v = [0] * b
    if b == 8:
        s = format(N, 'o')
    elif b == 16:
        s = format(N, 'x')
    else:
        # generic: split recursively
        s = to_base(N)
    for ch in s:
        v[int(ch, 36)] += 1
    return v

def to_base(N):
    alph = "0123456789abcdefghijklmnopqrstuvwxyz"
    # divide-and-conquer conversion
    def rec(N, k):  # exactly k digits (k power-of-2 sized chunks)
        if k <= 64:
            out = []
            for _ in range(k):
                N, d = divmod(N, b); out.append(alph[d])
            return "".join(reversed(out))
        h = k // 2
        hi, lo = divmod(N, b ** h)
        return rec(hi, k - h) + rec(lo, h)
    k = 1
    while b ** k <= N: k *= 2
    s = rec(N, k).lstrip("0")
    return s or "0"

R = (B - 1) * (1 + B ** m) // p
assert (B - 1) * (1 + B ** m) % p == 0
Cs = [100 * p + i for i in range(m)]
Ds = [-100 * p + i * i for i in range(m)]

def root(x):
    C = sum(Cs[i] * B ** i for i in range(m)) + b ** x * sum(Ds[i] * B ** i for i in range(m))
    return R + C + H * B ** (m + 1)

res = []
for k in range(steps):
    x = (x0m + k) * P
    n = root(x)
    v2 = digits_count(n * n); v3 = digits_count(n ** 3)
    res.append((x, v2, v3))
    print(f"x={x} ({x0m+k}P): len2={sum(v2)} len3={sum(v3)} N2={v2} N3={v3} res(n)={n % p}", flush=True)
for k in range(1, steps - 1):
    d2 = [res[k + 1][1][c] - 2 * res[k][1][c] + res[k - 1][1][c] for c in range(b)]
    d3 = [res[k + 1][2][c] - 2 * res[k][2][c] + res[k - 1][2][c] for c in range(b)]
    print(f"second difference at {x0m+k}P: square {d2} cube {d3}")
for k in range(1, steps):
    print(f"first difference {x0m+k-1}P->{x0m+k}P: square {[res[k][1][c]-res[k-1][1][c] for c in range(b)]} cube {[res[k][2][c]-res[k-1][2][c] for c in range(b)]}")
