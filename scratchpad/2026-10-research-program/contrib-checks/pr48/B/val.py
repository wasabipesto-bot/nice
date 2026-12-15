# Referee B, PR 48: (1) validate the square-digit AP forms used by ends.c against direct digits;
# (2) positive controls J(x) at x = 2m/3 ± 3 from direct digits; (3) mod-9 lemma on all two-run words, small e.
import sys

def low_digits(num, den_pow, sign, b, m, K):
    # b-adic digits of sign*num/m^den_pow (den ≡ ±1 mod b): y = r * den^-1 mod b, r <- (r - den*y)/b
    den = m ** den_pow
    dinv = pow(den, -1, b)
    r = sign * num
    out = []
    for _ in range(K):
        y = (r * dinv) % b
        out.append(y)
        r = (r - den * y) // b
    return out

def high_digits(num, den, b, K):  # digits after the point of num/den, 0 <= num < den
    out = []
    r = num
    for _ in range(K):
        r *= b
        out.append(r // den)
        r %= den
    return out

def check_forms(e, K=40):
    m = 3 ** e; b = m + 1; bad = 0; n = 0
    for x in range(1, m):
        q2, s = divmod(x * x, m)
        lo = low_digits(x * x, 2, 1, b, m, K)
        hi = high_digits(x * x, m * m, b, K)
        for p in range(2, K):
            n += 2
            if lo[p] != (s + 1 + (p * s - q2 - 1) % m) % b: bad += 1
            if hi[p - 1] != (-s + (q2 + p * s) % m) % b: bad += 1  # hi[p-1] = digit p after the point
    return n, bad

def J(x, m, b, L):
    sq = low_digits(x * x, 2, 1, b, m, L)
    cu = low_digits(x ** 3, 3, -1, b, m, L)
    seen = set()
    for v in range(L):
        if sq[v] in seen or cu[v] in seen or sq[v] == cu[v]:
            return v
        seen.add(sq[v]); seen.add(cu[v])
    return L - 1

if __name__ == "__main__":
    for e in (4, 5, 6, 7):
        print("forms e=%d: digits compared %d, mismatches %d" % ((e,) + check_forms(e)), flush=True)
    for e in range(7, 13):
        m = 3 ** e; b = m + 1; L = -(-b // 5)
        for sg in (1, -1):
            x = 2 * m // 3 + 3 * sg
            j = J(x, m, b, L)
            print(f"control e={e} x=2m/3{'+' if sg>0 else '-'}3={x} J={j} m/9+1={m//9+1} equal={j==m//9+1} E={-(-888*m//10000)} J>=E:{j>=-(-888*m//10000)}", flush=True)
