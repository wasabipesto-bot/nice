# pr358 referee A: own tests of the inner statements of first-mass (no contributed code used).
# Exact integer / Fraction arithmetic; irrational values as fixed-point integers with unit 10^-P
# (floors of exact roots), every decision checked against a tie tolerance 10^-(P-8).
import sys, time
from fractions import Fraction as Fr
from math import isqrt, ceil, floor

P = 40
S = 10**P
TOL = 10**8          # in units of 10^-P: |diff| below 10^-(P-8) is reported as a near tie

def icbrt(n):
    if n < 0: raise ValueError
    if n == 0: return 0
    x = 1 << ((n.bit_length() + 2) // 3)
    while True:
        y = (2*x + n // (x*x)) // 3
        if y >= x: break
        x = y
    while x*x*x > n: x -= 1
    while (x+1)**3 <= n: x += 1
    return x

def fsqrt(x):   # floor(sqrt(x) * S) for Fraction x >= 0
    return isqrt(floor(x * S * S))
def fcbrt(x):
    return icbrt(floor(x * S * S * S))

H, T2, E = Fr(1,2), Fr(2,3), Fr(199,200)
PIECES = (("left q=3/2", Fr(3,2), H**2, T2**2), ("right q=2/3", Fr(2,3), T2**3, E**3))
def wt(q, u, v):
    vq = {Fr(3,2): {H**2: H**3, T2**2: T2**3}, Fr(2,3): {T2**3: T2**2, E**3: E**2}}[q]
    return Fr(2,5)*(v-u) + Fr(19,50)*(vq[v]-vq[u])

# fixed-point helpers; G(x) = b (x/b)^q, a(x) = q (x/b)^(q-1)
def G(q, b, k):
    return fsqrt(Fr(k)**3 / b) if q == Fr(3,2) else fcbrt(Fr(k)**2 * b)
def Gfloor(q, b, k):
    return isqrt(floor(Fr(k)**3 / b)) if q == Fr(3,2) else icbrt(floor(Fr(k)**2 * b))
def slope(q, b, k):  # a(k)
    return 3*fsqrt(Fr(k)/b)//2 if q == Fr(3,2) else 2*fcbrt(b/Fr(k))//3
def depth(a):        # d(a) = 31/100 + 3/(10 a), a fixed point
    return 31*S//100 + 3*S*S//(10*a)
def rate(a):
    return 2*S//5 + 19*a//50

def long_unit(q, b, k, stats):
    """356's Long for the unit [k, k+1], decided from the definition:
    candidates r = 0 and r* = X(m) - k, m = floor(G(k)) + 1 (Y rises by <= 1 on the unit)."""
    m = Gfloor(q, b, k) + 1
    if q == Fr(3,2):
        X = fcbrt(Fr(m)**2 * b); aX = 3*fcbrt(Fr(m)/b)//2
    else:
        X = fsqrt(Fr(m)**3 / b); aX = 2*fsqrt(b/Fr(m))//3
    r = X - k*S
    d0 = depth(slope(q, b, k))
    c1 = r - d0                       # case r = 0: d(a(k)) <= r*
    c2a = S - r                       # r* <= 1
    c2 = S - (r + depth(aX))          # r* + d(a(X)) <= 1
    for lab, c in (("r*-d(a0)", c1), ("1-r*", c2a), ("1-r*-d(aX)", c2)):
        if abs(c) < TOL:
            stats["ties"] += 1
            if len(stats.setdefault("tie_list", [])) < 6: stats["tie_list"].append((k, m, lab, c))
    return c1 >= 0 or (c2a >= 0 and c2 >= 0)

def piece_run(name, q, u, v, b, do_long):
    A, B = ceil(b*u), floor(b*v)
    n = B - A
    out = {"A": A, "B": B, "n": n}
    assert b*u <= A < b*u + 1 and b*v - 1 < B <= b*v and A <= B and b/8 <= A and B <= b
    GA, GB = G(q, b, A), G(q, b, B)
    core = 2*n*S//5 + 19*(GB - GA)//50
    bw = b * wt(q, u, v)
    loss = floor(bw * S) - core
    out["loss"] = loss / S
    out["loss_le_2"] = loss <= 2*S + TOL
    out["loss_lt_156"] = loss < Fr(39,25)*S + TOL
    if do_long:
        stats = {"ties": 0}
        cnt = 0; srate = 0; sslope = 0; inc_gap_max = None
        for k in range(A, B):
            a = slope(q, b, k)
            sslope += a; srate += rate(a)
            if long_unit(q, b, k, stats): cnt += 1
        out.update(count=cnt, sum_rate=srate / S, sum_slope=sslope / S, ties=stats["ties"], tie_list=stats.get("tie_list", []))
        out["dG_minus_sumslope"] = (GB - GA - sslope) / S
        out["telescope_ok"] = GB - GA <= sslope + 16*S + TOL
        out["count_minus_rate"] = cnt - srate / S
    return out

def main():
    mode = sys.argv[1]
    if mode == "rounding":
        # check.py's set of b: reproduce its counts; plus all integers to 20000 and rationals
        bs = [*range(20, 1001), 8000000, 216000000, (700*10**32)**2]
        tot = both = outw = 0
        for b in bs:
            for name, q, u, v in PIECES:
                x, y = b*u, b*v
                A, B = ceil(x), floor(y)
                assert x <= A < x+1 and y-1 < B <= y and A <= B and A >= Fr(b, 8) and B <= b
                tot += 1; both += (A == x and B == y); outw += (floor(x) < x or ceil(y) > y)
        print(f"check.py set: {tot} inward spans, {both} integral at both ends, {outw} with an outward end outside")
        worst = {}
        for b in [*range(20, 20001), Fr(200001, 2), Fr(10**6, 3), Fr(41, 2)]:
            for name, q, u, v in PIECES:
                o = piece_run(name, q, u, v, Fr(b), False)
                assert o["loss_le_2"] and o["loss_lt_156"], (b, name, o)
                if o["loss"] > worst.get(name, (-9, 0))[0]: worst[name] = (o["loss"], b)
        for name in worst: print(f"{name}: largest rounding loss {worst[name][0]:.6f} at b = {worst[name][1]}")
        # mutants of rounded: threshold 20 -> 4 (instance), Band with gap exactly 1/10 at b = 9.99
        for (q, u, v, b) in ((Fr(3,2), Fr(31,100), Fr(41,100), Fr(4)), (Fr(3,2), Fr(30035,100000), Fr(40035,100000), Fr(999,100))):
            su = q*u**(q-1) if q != Fr(3,2) else None
            A, B = ceil(b*u), floor(b*v)
            # Band slopes at u, v for q=3/2: 3/2 sqrt(x) in [2/3, 1]  <=>  x in [16/81, 4/9]
            band = Fr(16,81) <= u and v <= Fr(4,9) and v - u >= Fr(1,10) and u >= Fr(1,8) and v <= 1
            print(f"mutant rounded, b={b}: Band={band}, ceil(bu)={A}, floor(bv)={B}, Inward.high holds: {A + max(B-A,0) <= b*v}")
        # mutant: increment bound without 16/b on the left piece
        b = Fr(1000); k = 250
        g = G(Fr(3,2), b, k+1) - G(Fr(3,2), b, k) - slope(Fr(3,2), b, k)
        print(f"mutant increment<=a_i (no 16/b), left piece b=1000 k=250: G(k+1)-G(k)-a(k) = {g/S:.3e} (> 0: fails)")
        # mutant: Band.first with the left piece started at t = 2/5 (slope 3/5)
        print(f"mutant left piece from t=2/5: slope {Fr(3,2)*Fr(2,5)} >= 2/3: {Fr(3,2)*Fr(2,5) >= Fr(2,3)}")
        # a larger rounding loss instance for the tightened constant 1.4
        for name, q, u, v in PIECES:
            best = (0, None)
            for j in range(20*1009, 20*1009 + 1500000):
                b = Fr(j, 1009)
                d1 = ceil(b*u) - b*u; d2 = b*v - floor(b*v)
                if d1 + d2 > Fr(185,100):
                    o = piece_run(name, q, u, v, b, False)
                    assert o["loss_lt_156"]
                    if o["loss"] > best[0]: best = (o["loss"], b)
            print(f"mutant ends with -1.4 instead of -2: {name} loss {best[0]:.6f} at b = {best[1]} (> 1.4 means it fails)")
    elif mode == "controls":
        worst = (0, None)
        for bb in (20, 99, 108, 127, 256, 504, 1000, 3001, 10000):
            for name, q, u, v in PIECES:
                o = piece_run(name, q, u, v, Fr(bb), True)
                print(f"b={bb} {name}: dG-sum_slope={o['dG_minus_sumslope']:.6f} rounding_loss={o['loss']:.6f}")
                if o["loss"] > worst[0]: worst = (o["loss"], (bb, name))
        print(f"18 controls: largest rounding loss {worst[0]:.6f} at {worst[1]}")
    elif mode == "count":
        for bstr in sys.argv[2:]:
            b = Fr(bstr)
            t0 = time.time(); tot = 0; tot_rate = 0
            for name, q, u, v in PIECES:
                o = piece_run(name, q, u, v, b, True)
                tot += o["count"]; tot_rate += o["sum_rate"]
                print(f"b={bstr} {name}: A={o['A']} B={o['B']} n={o['n']} count={o['count']} sum_rate={o['sum_rate']:.4f} "
                      f"count-sum_rate={o['count_minus_rate']:.4f} dG-sum_slope={o['dG_minus_sumslope']:.6f} "
                      f"telescope_ok={o['telescope_ok']} rounding_loss={o['loss']:.6f} near_ties={o['ties']} {o['tie_list']}")
            W = wt(*PIECES[0][1:]) + wt(*PIECES[1][1:])
            print(f"b={bstr} TOTAL count={tot} sum_rate={tot_rate:.4f} bW={float(b*W):.4f} count/b={float(tot/b):.6f} "
                  f"W={float(W):.6f} count-bW={float(tot - b*W):.4f} (Lean bound bW-100b/K-146 vacuous here) "
                  f"[{time.time()-t0:.1f}s]", flush=True)

main()
