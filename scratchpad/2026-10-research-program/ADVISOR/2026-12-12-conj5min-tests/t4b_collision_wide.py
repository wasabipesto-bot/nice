"""t4: advisor Test 3 (isolated collision). Base 8. For c = 1..7: H_eta = 1 + p^2(8^u + 8^v + a 8^w + 8^(s-Z) + 8^(s+eta)) + p^2 8^top,
u+v+w = 3s-h, a = ceil(c 8^h/(6 p^6)). Report N(H_0) - N(H_P) (square+cube digit counts) against the predicted d_c.
Mode 'given' uses the advisor's numbers; mode 'rand' random well-separated offsets; mode 'bg' puts H on top of the
rational background n = R + C + H B^(m+1) (one movable offset, as in t3)."""
import sys, random
b = 8; p = 7; P = 49; X = p ** 6
assert X % b == 1 and (X // b) % b == b - 6
def cnt(N):
    v = [0] * b
    for ch in format(N, 'o'): v[int(ch)] += 1
    return v
def pred(c):
    e = [0] * b
    if c < p:
        e[c + 1] += 1; e[c] -= 1; e[1] -= 1; e[0] += 1
    else:
        j = b - 6
        e[0] += 2; e[p] -= 1; e[j + 1] += 1; e[j] -= 1; e[1] -= 1
    return e
def Hval(c, s, u, v, w, h, Z, eta, top):
    a = -(-c * b ** h // (6 * X))
    assert u + v + w == 3 * s - h
    return 1 + p * p * (b ** u + b ** v + a * b ** w + b ** (s - Z) + b ** (s + eta)) + p * p * b ** top
import itertools
def sep_ok(offs, s, u, v, w, h, mn):
    """offs = [0,u,v,w,s-Z,S,top] with S the movable site; all distinct sums of <=3 offsets at distance >= mn,
    except the designed pair 3S vs u+v+w when S = s (difference h)."""
    sums = []
    for r in (1, 2, 3):
        for comb in itertools.combinations_with_replacement(range(len(offs)), r):
            sums.append((sum(offs[i] for i in comb), comb))
    sums.sort()
    for (x1, c1), (x2, c2) in zip(sums, sums[1:]):
        if x2 - x1 < mn:
            if {c1, c2} == {(5, 5, 5), (1, 2, 3)} and offs[5] == s:
                continue
            if (c1 == (1, 2, 3) or c2 == (1, 2, 3)) and (set(c1) | set(c2)) & {4, 5} and x2 - x1 >= 40:
                continue
            if x1 == x2 and sorted(offs[i] for i in c1 if offs[i]) == sorted(offs[i] for i in c2 if offs[i]):
                continue
            return False
    return True
sepmin = int(sys.argv[3]) if len(sys.argv) > 3 else 40
mode = sys.argv[1]; CLIST = [int(t) for t in sys.argv[4].split(",")]
random.seed(int(sys.argv[2]) if len(sys.argv) > 2 else 0)
m = 3
V = P * (4 * 260000 // P + 1); B = b ** V
R = (B - 1) * (1 + B ** m) // p
Cs = [100 * p + i for i in range(m)]; Ds = [-100 * p + i * i for i in range(m)]
Cbg = sum(Cs[i] * B ** i for i in range(m)) + b ** (7 * P) * sum(Ds[i] * B ** i for i in range(m))
for c in CLIST:
    if mode == 'given':
        s, u, v, h, Z, top = 1000, 580, 870, 10, 30, 6000
        w = 3 * s - h - u - v
    else:
        h = 10; Z = random.choice([150, 200, 250])
        tries = 0
        while True:
            Lu = random.randrange(400, 700); dl = random.randrange(0, Lu)
            u = 4 * Lu + random.randrange(0, 50); v = 16 * Lu + random.randrange(0, 50); s = 64 * Lu + dl
            w = 3 * s - h - u - v
            if w <= 0: continue
            top = 3 * max(u, v, w, s + P) + 400
            if all(sep_ok([0, u, v, w, s - Z, S, top], s, u, v, w, h, sepmin) for S in (s, s + P)):
                break
    out = []
    for eta in (0, P):
        Hh = Hval(c, s, u, v, w, h, Z, eta, top)
        if mode == 'bg':
            n = R + Cbg + Hh * B ** (m + 1)
        else:
            n = Hh
        out.append((cnt(n * n), cnt(n ** 3), len(format(n * n, 'o')), len(format(n ** 3, 'o')), n % p))
    diff = [out[0][0][k] + out[0][1][k] - out[1][0][k] - out[1][1][k] for k in range(b)]
    d2 = [out[0][0][k] - out[1][0][k] for k in range(b)]
    print(f"c={c} offs s={s} u={u} v={v} w={w} Z={Z} top={top}: aligned-separated={diff} predicted={pred(c)} "
          f"{'OK' if diff == pred(c) else 'MISMATCH'}; square part {d2}; lengths {out[0][2:4]} vs {out[1][2:4]}; res {out[0][4]},{out[1][4]}", flush=True)
