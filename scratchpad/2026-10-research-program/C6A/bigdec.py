# Exact big-integer powers and base-2^k digits through the decimal module (libmpdec: number-theoretic-transform
# multiplication and Newton division), independent of the prefix/orbit formulas. Used for k = 26, 27.
import decimal, _pylong
from array import array

CTX = decimal.Context(prec=decimal.MAX_PREC, Emax=decimal.MAX_EMAX, Emin=decimal.MIN_EMIN, traps=[decimal.Inexact])

def to_dec(n):
    return _pylong.int_to_decimal(n)

_pow_cache = {}
def dpow2(e):
    if e not in _pow_cache:
        _pow_cache[e] = to_dec(1 << e)
    return _pow_cache[e]

def digits_base2k(X, k, ndig, out, off=0):
    """Write the ndig base-2^k digits of the Decimal integer X (X < 2^(k ndig)) into out[off:off+ndig], low first."""
    if ndig <= 4096:
        x = int(X)
        st = format(x, 'b')
        st = '0' * (k * ndig - len(st)) + st
        for i in range(ndig):
            out[off + i] = int(st[(ndig - 1 - i) * k:(ndig - i) * k], 2)
        return
    half = 1
    while half * 2 < ndig:
        half *= 2
    q, r = CTX.divmod(X, dpow2(k * half))
    digits_base2k(r, k, half, out, off)
    digits_base2k(q, k, ndig - half, out, off + half)

def powers_digits(n, k):
    """Return (digits of n^2, digits of n^3) as arrays, low digit first, without leading zeros."""
    dn = to_dec(n)
    d2 = CTX.multiply(dn, dn)
    d3 = CTX.multiply(d2, dn)
    res = []
    for e, X in ((2, d2), (3, d3)):
        bits = e * n.bit_length() + 2
        nd = (bits + k - 1) // k
        arr = array('I', bytes(4 * nd))
        digits_base2k(X, k, nd, arr)
        while nd > 0 and arr[nd - 1] == 0:
            nd -= 1
        res.append(arr[:nd])
    return res
