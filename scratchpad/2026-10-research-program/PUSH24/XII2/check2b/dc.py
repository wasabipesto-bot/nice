import time, sys
def to_digits(n, b):
    """base-b digits (LSB first), divide and conquer"""
    pw = [b]
    while pw[-1].bit_length() * 2 <= n.bit_length() + 1:
        pw.append(pw[-1] * pw[-1])
    def rec(x, i, width):
        # x < b^(2^(i+1)); produce exactly width digits if width else minimal
        if i < 0:
            return [x]
        hi, lo = divmod(x, pw[i])
        L = rec(lo, i - 1, True)
        H = rec(hi, i - 1, True)
        return L + H
    out = rec(n, len(pw) - 1, True)
    while len(out) > 1 and out[-1] == 0: out.pop()
    return out
if __name__ == "__main__":
    b = 100009; L = 20002
    n = 12345 * (b ** 12000 - 1) // (b - 1) * b ** 8002 + 777 * (b ** 8002 - 1) // (b - 1)
    t = time.time(); d3 = to_digits(n ** 3, b); t1 = time.time() - t
    # verify vs simple on a smaller number
    x = n ** 3 % b ** 500
    s = []; y = x
    while y: y, r = divmod(y, b); s.append(r)
    ok = d3[:len(s)] == s
    print(len(d3), "digits of n^3 in %.2fs" % t1, "check", ok)
