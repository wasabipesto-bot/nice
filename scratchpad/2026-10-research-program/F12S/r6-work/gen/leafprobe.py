# Builder C, leg 13: a few leaves of the PG §5 certificate, for timing Leaf.check (R6Diag).
# Port of the referee's cert.c (ok, cover, case loop); writes Lean literals. Ours; not the contributor's script.
import sys
from math import gcd
MM, SS = 16000000, 1 << 24
LO0 = MM * SS // 10**9
def qOf(h): return 4 if h == 4 else 3
def caseOK(h, n, a, z, B):
    x0 = z + a*n; c = 2*z*a + a*a*n; psi = 3*z*a*a + a*a*a*n; E = 12*a + n*psi; Y = x0*x0//4
    Q = qOf(h)
    return (h in (3,4,9) and n < 4*h**3 and 0 < a < h and gcd(a,h) == 1 and z in (2,-2) and B < h
            and (h*n) % 4 == 0 and x0 % 2 == 0 and gcd(gcd(h*n//4, Y), h) == 1
            and (Q*E) % (4*h) == 0 and gcd(Q*E//(4*h), Q) == 1 and (B*Y + c) % h == 0)
def ok(h, n, a, z, e, B, lo, hi, j):
    h2, h3 = h*h, h*h*h
    k = e*j; K = k*(k-1)//2
    c = 2*z*a + a*a*n; psi = 3*z*a*a + a*a*a*n; E = 12*a + n*psi
    X4 = ((z + a*n)**3 // 4) % h
    P = (h*E*k + psi - e*c*h) % (4*h3)
    v = (P + 2*h2) % (4*h2) - 2*h2
    Jh = (X4*(K % h) + (P - v)//(4*h2)) % h
    V = (h2*E*K + h*psi*k + a**3 + e*c*h2) % h3
    Ap = (V - e*(c*h2 + a*a*h) + B*Jh*h2) % h3
    T = 2*MM*SS; W = h3*T
    chg = h3*z**3*K*(lo + hi)
    Z1 = (V*T + chg) % W; Z2 = Z1 + v*h*T; Z3 = (Ap*T + chg) % W
    err = h3*(8*K*(hi - lo) + 2*SS*(12*j + 12)); unit = h3*2*SS
    b1, b2, b3 = err + unit, err + unit*(8*j + 18), err + unit*48
    return b1 < Z1 and b1 < W - Z1 and b2 < Z2 and b2 < W - Z2 and b3 < Z3 and 5*(Z3 + b3) < 2*W
def cover(case, lo, hi, dep, out):
    h, n, a, z, B, e = case
    lim = 150
    for _ in range(dep):
        if lim >= 50000: break
        lim *= 4
    lim = min(lim, 50000)
    for j in range(2, lim + 1):
        if ok(h, n, a, z, e, B, lo, hi, j):
            out.append((h, n, a, z, e, B, lo, hi, j)); return True
    if dep >= 30 or hi - lo <= 1: return False
    mid = lo + (hi - lo)//2
    r1 = cover(case, lo, mid, dep + 1, out); r2 = cover(case, mid, hi, dep + 1, out)
    return r1 and r2
if len(sys.argv) == 4:   # one block: h z a
    hb, zb, ab = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
    leaves = []; ncase = 0
    for n in range(4*hb**3):
        for B in range(hb):
            if not caseOK(hb, n, ab, zb, B): continue
            for e in (-1, 1):
                assert cover((hb, n, ab, zb, B, e), LO0, SS, 0, leaves); ncase += 1
    print(f"-- block {hb} {zb} {ab}: {ncase} cases, {len(leaves)} leaves", file=sys.stderr)
    lit = ",\n  ".join(f"⟨{h}, {n}, {a}, {z}, {e}, {B}, {lo}, {hi}, {j}⟩" for (h,n,a,z,e,B,lo,hi,j) in leaves)
    print("import R6Diag\nopen F12S.R6\n/-- probe: one block of leaves (builder C, timing) -/\ndef probeLeaves : List Leaf := [\n  " + lit + "]\n"
          "theorem probe_ok : probeLeaves.all Leaf.check = true := by decide +kernel\n"
          f"theorem probe_cov : coverChain (caseBlock {hb} ({zb}) {ab}) (probeLeaves.filter (fun L => L.blk == ({hb}, ({zb} : ℤ), {ab}))) = true := by decide +kernel\n"
          "#print axioms probe_ok\n#print axioms probe_cov")
    sys.exit(0)
want = int(sys.argv[1]) if len(sys.argv) > 1 else 3
leaves = []; ncase = 0
for h in (3, 4, 9):
    got = 0
    for z in (-2, 2):
        for a in range(h):
            for n in range(4*h**3):
                for B in range(h):
                    if not caseOK(h, n, a, z, B): continue
                    for e in (-1, 1):
                        if got >= want: break
                        assert cover((h, n, a, z, B, e), LO0, SS, 0, leaves)
                        got += 1; ncase += 1
print(f"-- {ncase} cases, {len(leaves)} leaves", file=sys.stderr)
lit = ",\n  ".join(f"⟨{h}, {n}, {a}, {z}, {e}, {B}, {lo}, {hi}, {j}⟩" for (h,n,a,z,e,B,lo,hi,j) in leaves)
print("import R6Diag\nopen F12S.R6\n/-- probe: these leaves check (builder C, timing) -/\ndef probeLeaves : List Leaf := [\n  " + lit + "]\n"
      "theorem probe_ok : probeLeaves.all Leaf.check = true := by decide +kernel\n#print axioms probe_ok")
