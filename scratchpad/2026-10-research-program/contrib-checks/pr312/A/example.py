"""Referee A, PR 312: the notes' large example and the alias control, from the mathematics.
Standard library only. Exact integer phase reduction; one cos/sin per (point, lag) in double precision.
Error per evaluated term <= 2e-15 (argument r/den rounded once, |2*pi*err| <= 1.4e-15, plus libm <= 1 ulp);
sums are formed by math.fsum on chunks and of the chunk totals, so the summation error is below 1e-15
relative; the stated error of each normalised mean is therefore <= 3e-15."""
import math
from fractions import Fraction as Q

LIMIT = 1 << 24  # size limit: at most 2^24 sample points per run


def window(N, xi):
    lo = math.ceil(N * Q(1, 2) - xi)
    hi = math.ceil(N * Q(3, 4) - xi)
    return lo, hi


def large():
    N, H, u, v = 1 << 25, 4, -9, 5
    beta = Q(1 << 19, 9)
    K = max(abs(u), abs(v))
    assert 16 * H * beta * K == N  # equality in the step condition
    lo, hi = window(Q(N), Q(0))
    m = hi - lo
    assert 0 < m <= LIMIT
    # phase beta*(2u t + 3v t^2), t = j/N  ==  (2u*N*j + 3v*j^2) * 2^19 / (9 N^2) = num / den
    # with N = 2^25: = (2u*2^25*j + 3v*j^2) / (9 * 2^31)
    den = 9 * (1 << 31)
    assert Q(1 << 19, 9) * Q(1, N * N) == Q(1, den) * Q(1, 1)  # beta/N^2 = 1/den
    direct_chunks, chunk = [], []
    cre = {l: [] for l in (1, 2, 3)}
    cim = {l: [] for l in (1, 2, 3)}
    tot_re = {l: [] for l in (1, 2, 3)}
    tot_im = {l: [] for l in (1, 2, 3)}
    tau = 2 * math.pi
    for j in range(lo, hi):
        r = (2 * u * N * j + 3 * v * j * j) % den
        zs = []
        for l in (1, 2, 3):
            x = tau * (((l * r) % den) / den)
            c, s = math.cos(x), math.sin(x)
            cre[l].append(c)
            cim[l].append(s)
            zs.append(complex(c, s))
        b = 1 + zs[0] + zs[1] + zs[2]
        chunk.append((b.real * b.real + b.imag * b.imag) / 16)
        if len(chunk) == 1 << 18:
            direct_chunks.append(math.fsum(chunk)); chunk = []
            for l in (1, 2, 3):
                tot_re[l].append(math.fsum(cre[l])); tot_im[l].append(math.fsum(cim[l]))
                cre[l] = []; cim[l] = []
    direct_chunks.append(math.fsum(chunk))
    for l in (1, 2, 3):
        tot_re[l].append(math.fsum(cre[l])); tot_im[l].append(math.fsum(cim[l]))
    rho = math.fsum(direct_chunks) / m
    M = {l: complex(math.fsum(tot_re[l]), math.fsum(tot_im[l])) for l in (1, 2, 3)}
    via = (H + 2 * sum((H - l) * M[l].real / m for l in (1, 2, 3))) / H**2
    bK = float(beta) * K
    print(f"large: N=2^25 xi=0 H=4 beta=2^19/9 (u,v)=(-9,5): #W={m} (N/4={N//4}) first t={Q(lo,N)} last t={Q(hi-1,N)}")
    print(f"  stationary point -u/(3v) = {Q(-u, 3*v)}; 10|v|={10*abs(v)} >= K={K} (curved case at every lag)")
    print(f"  rho direct = {rho:.13f}   rho via lag identity = {via:.13f}   difference {abs(rho-via):.2e}")
    bound = 0.25 + 13 * math.sqrt(2) / 32
    print(f"  bound 1/H + 832/sqrt(H beta K) = 1/4 + 13*sqrt(2)/32 = {bound:.13f}")
    print(f"  (rho - 1/H)*sqrt(H beta K) = {(rho-0.25)*math.sqrt(H*bK):.6f}  (against 832)")
    for l in (1, 2, 3):
        a = abs(M[l]) / m
        print(f"  lag {l}: |M|/#W = {a:.10f}, lemma bound 208/sqrt(l beta K) = {208/math.sqrt(l*bK):.10f},"
              f" ratio |M| sqrt(l beta K)/#W = {a*math.sqrt(l*bK):.6f} (against 208)")


def alias():
    N, H, u, v, xi = 1 << 20, 8, 1, 0, 0
    beta = N // 2
    lo, hi = window(Q(N), Q(xi))
    m = hi - lo
    assert m <= LIMIT
    ok = all(Q(beta) * (2 * u * Q(j, N) + 3 * v * Q(j, N) ** 2) == j for j in range(lo, hi))
    print(f"alias: N=2^20 (u,v)=(1,0) xi=0 beta=N/2 H=8: phase equals j exactly at all {m} points: {ok};"
          f" so every |H^-1 sum_h e(h x_j)| = 1 and rho = 1")
    print(f"  step condition 16 H beta K = {16*H*beta} = 2^{(16*H*beta).bit_length()-1} > N = 2^20: violated;"
          f" formula without it: 1/8 + 832/sqrt(8*2^19) = {Q(1,8) + Q(832, 2048)} = {float(Q(1,8)+Q(832,2048))}")


if __name__ == "__main__":
    alias()
    large()
