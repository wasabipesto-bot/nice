"""PR 208 referee A: exact arithmetic for the explicit inequalities of NOTES.md (own code, Fractions only)."""
from fractions import Fraction as F
import resource
try:
    resource.setrlimit(resource.RLIMIT_AS, (1 << 30, 1 << 30))
except Exception as e:  # refused on some systems; the script stays tiny
    print('setrlimit refused:', type(e).__name__)

def d(a): return F(3, 10) * (1 + 1 / a) + F(1, 100)
def pa(a): return 1 + a - 2 * a * d(a)

hi = F(199, 200)
amin = F(2) / (3 * hi)          # a = 2/(3t) at the right end
print('a range on band: [%s, 1] = [%.6f, 1]; >= 2/3: %s' % (amin, float(amin), amin >= F(2, 3)))
for a in (F(2, 3), amin, F(3, 4), F(1)):
    print('a=%s: a*d=%s (>1/2 %s) d=%s (<1 %s) p_a=%s (=2/5+19a/50 %s, >13/20 %s) 2d-1/a=%s p_a/100=%s' % (
        a, a * d(a), a * d(a) > F(1, 2), d(a), d(a) < 1, pa(a), pa(a) == F(2, 5) + F(19, 50) * a,
        pa(a) > F(13, 20), 2 * d(a) - 1 / a, pa(a) / 100))
# phase-set measures: fast frame (1-ad) + a(1-d) = p_a ; slow frame (1-d) + (1/a - d) = p_a/a
for a in (F(2, 3), amin, F(1)):
    assert (1 - a * d(a)) + a * (1 - d(a)) == pa(a)
    assert (1 - d(a)) + (1 / a - d(a)) == pa(a) / a
    assert 1 / a - 1 < d(a)      # no third long portion in a slow unit
print('phase-set measures p_a and p_a/a: exact identities hold')
# first level integral
sq = hi**2 - F(1, 4); cu = hi**3 - F(1, 8)
low = F(19, 50) * (sq + cu)
print('[t^2]+[t^3] over I =', sq + cu, '=', float(sq + cu))
print('19/50*(...) =', low, '=', float(low), '> 0.608:', low > F(608, 1000), ' minus 3/5 =', float(low - F(3, 5)))
# exact asymptotic integral int F' p_a = 2/5 int F' + 19/50 int S'
t0 = F(2, 3)
Fint = (t0**2 - F(1, 4)) + (hi**3 - t0**3)
Sint = (t0**3 - F(1, 8)) + (hi**2 - t0**2)
full = F(2, 5) * Fint + F(19, 50) * Sint
print('int F p_a dt exactly =', float(full), '(long first cells per b)')
# t^2 - t^3 lower bound on I (decreasing for t > 2/3): value at 199/200
print('min t^2(1-t) on I = %s = %.6f; > 1/b needs b > %.1f' % (hi**2 * (1 - hi), float(hi**2 * (1 - hi)), float(1 / (hi**2 * (1 - hi)))))
# Mass.lean initial_margin
im = F(19, 50) * (hi**2 - F(1, 4) + hi**3 - F(1, 8)) - 2 * F(3, 10)
print('initial_margin value =', im, float(im), '> 8/1000:', im > F(8, 1000))
# growth: cutoff*freq - 3/10 freq (1+1/a) = freq/100 > 13/2000
for a in (F(2, 3), amin, F(1)):
    g = d(a) * pa(a) - F(3, 10) * pa(a) - F(3, 10) * pa(a) / a
    assert g == pa(a) / 100 and g > F(13, 2000)
print('growth identity and > 13/2000: ok')
# alphabet normalisation: z >= 7s, i <= s: each factor (z-k)/b >= (z-2s+1)/b > 1/2
for s in (10, 100, 1000):
    b = 10 * s; z = 7 * s
    print('s=%d: min factor (z-2s+1)/b = %s > 1/2: %s' % (s, F(z - 2 * s + 1, b), F(z - 2 * s + 1, b) > F(1, 2)))
# band and window of TRANSFER: distance of band to vertex range [1/4,1]; |P'| max on band
print('max |P\'| on band = (%s, %s) ; both < 4: %s' % (float(2 * hi), float(3 * hi**2), 3 * hi**2 < 4))
# c, gamma feasibility: c = 1/4 - delta, gamma < delta/25 -> 1-c+6gamma < 3/4 + 1.24 delta
for eps in (F(1, 100), F(1, 1000)):
    delta = eps / 2; gam = delta / 26; c = F(1, 4) - delta
    ok = 100 * gam < min(c, 1 - 4 * c) and 1 - c + 6 * gam < F(3, 4) + eps
    print('eps=%s: c=%s gamma=%s constraints ok: %s, T=ceil(100/gamma)=%d' % (eps, c, gam, ok, -(-100 // gam)))
# N exponent: N = b^s/((b-1)P^(2s)) >= b^((3/4+2eps)s - 1) when P <= b^(1/8-eps)
# Section 5 example: p^8 mod 10 and Q - p^8
for p in (7, 11, 13, 101, 1009):
    Q = 10 * (-(-p**8 // 10)); print('p=%d Q-p^8=%d gcd(p,Q)=%d' % (p, Q - p**8, __import__('math').gcd(p, Q)))
import math
for p in (10**3, 10**6, 10**12):
    lb = math.log(p) / (math.log(p) + 8 * math.log(p) + math.log(1 + 9 / p**8))
    print('p=%g: log_b p = %.6f < 1/8-1/100 = %.4f: %s' % (p, lb, 1/8 - 1/100, lb < 1/8 - 1/100))
# rootBound for b = 10s equals L = 2s
for s in (3, 6, 12, 100):
    b = 10 * s; assert (b - 2) // 5 + 1 == 2 * s and (b + 3) // 5 == 2 * s
print('rootBound(b,2,3) = rootLen(b) = 2s for b = 10s: ok')
# p(7s) per s
for s in (10, 100, 1000):
    b = 10 * s; lp = sum(math.log((7 * s - k) / b) for k in range(2 * s))
    print('s=%d: ln p(7s)/s = %.4f, ln(p(7s)/p(8s))/s = %.4f' % (s, lp / s, (lp - sum(math.log((8 * s - k) / b) for k in range(2 * s))) / s))
print('max RSS (bytes on macOS):', resource.getrusage(resource.RUSAGE_SELF).ru_maxrss)
