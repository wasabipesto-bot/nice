# Auditor's exact check of the five F6W roots, with Lean's ℕ semantics (truncated -, floor /).
def sub(a, b):
    assert a >= b, "truncating subtraction"  # flag any truncation
    return a - b

def div(a, b):
    return a // b, a % b

def digits(b, x):
    out = []
    while x:
        out.append(x % b); x //= b
    return out

roots = {}
roots[3] = (8, 20)
roots[5] = (32, 2162580180)
q, r6 = div(sub(64**13, 1), 63)
roots[6] = (64, 13 * q + 19)
q7, r7 = div(sub(128**26, 1), 127)
roots[7] = (128, sub(7 * q7, 100))
q13, r13 = div(sub(8192**1636, 1), 8191)
roots[13] = (8192, 425491602 * 8192**1636 + q13 + 24794972)
print("division remainders (0 = exact):", r6, r7, r13)

expected = {3: 6, 5: 26, 6: 49, 7: 97, 13: 6152}
jk = {3: (3, 5), 5: (13, 19), 6: (26, 38), 7: (51, 77), 13: (3277, 4915)}
for k, (b, n) in roots.items():
    assert b == 2**k
    rb = (b - 2) // 5 + 1
    d2, d3 = digits(b, n * n), digits(b, n**3)
    inI = n < b**rb and len(d2) + len(d3) == b
    D = len(set(d2 + d3))
    j, kk = jk[k]
    print(f"k={k} b={b} digits(n)={len(digits(b, n))} rootBound={rb} n<b^rb={n < b**rb} "
          f"len2={len(d2)} len3={len(d3)} sum={len(d2)+len(d3)} inI={inI} D={D} expected={expected[k]} "
          f"4D={4*D} 3b={3*b} ok={inI and D == expected[k] and 3*b <= 4*D} "
          f"n2<b^j={n*n < b**j} n3<b^k={n**3 < b**kk}")
