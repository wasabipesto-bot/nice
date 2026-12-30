"""Referee B debug: one resonant cubic case, direct sum over all samples within 2w (90 digits)."""
import sys
src = open(sys.argv[1]).read().split("if __name__")[0]
sys.argv = ["x"]; exec(src)
for Na_t in (F(100), F(1000)):
    v, u, K = 6, -12, F(18); beta = beta_for(u, v, F(1)); a = sqfloor(1 / (beta * K * Na_t), 10 ** 6)
    R = 1 / (K * a ** 3); N = R / beta; c = F(-u, 3 * v); w = sqfloor(1 / (96 * beta * K), 10 ** 6)
    j0, j1 = close_range(N, F(0), c, 2 * w); g = Grid(R, N, F(0), u, v, j0, j1)
    val, n = g.sumabs(j0, j1)
    print(f"Na={float(N*a):.5g} X={beta*u*u/(3*v)} n={n} |sum|={float(val):.6g} |sum|/Na={float(val/dd(N*a)):.5g} airy~{float(N/(R*abs(v))**(F(1,3)) if False else 0)}")
