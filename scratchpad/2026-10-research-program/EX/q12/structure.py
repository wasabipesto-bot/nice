"""Q12 structure analysis of dumped families (best_*.txt from ctx adv). Pure stdlib.

For each window position j (cube: 0..Wc-1, i.e. digit mu+j of n^3; square: 0..Ws-1) and its digit function f:
  const  = |sum f|^2 / (b sum|f|^2)                      (1 = constant up to phase, i.e. trivial in the product)
  char   = max_theta |sum f(d) e(-theta d)|^2 / (b sum|f|^2)  (1 = a character e(theta d) up to phase), theta grid 4096
  quad   = max_{c, theta} |sum f(d) e(-(c d^2/b + theta d))|^2 / (b sum|f|^2), c = 1..b-1
  modmin = min |f(d)|
Usage: python3 structure.py best_file [ablation_file]
"""
import cmath, math, sys


def load(fn):
    head, phi, psi = None, [], []
    for line in open(fn):
        if line.startswith('#'):
            head = line.strip()
            continue
        t = line.split()
        if not t:
            continue
        vals = [complex(float(t[i]), float(t[i + 1])) for i in range(2, len(t), 2)]
        (phi if t[0] == 'phi' else psi).append(vals)
    return head, phi, psi


def fits(f):
    b = len(f)
    n2 = sum(abs(z) ** 2 for z in f)
    if n2 == 0:
        return 0, 0, 0, 0
    const = abs(sum(f)) ** 2 / (b * n2)
    ch = 0.0
    for k in range(4096):
        th = k / 4096
        ch = max(ch, abs(sum(z * cmath.exp(-2j * math.pi * th * d) for d, z in enumerate(f))) ** 2 / (b * n2))
    qd = 0.0
    for c in range(1, b):
        for k in range(512):
            th = k / 512
            qd = max(qd, abs(sum(z * cmath.exp(-2j * math.pi * (c * d * d / b + th * d)) for d, z in enumerate(f))) ** 2 / (b * n2))
    return const, ch, qd, min(abs(z) for z in f)


def baseline(b, n=300, seed=12345):
    import random
    rnd = random.Random(seed)
    acc = [0.0, 0.0, 0.0]
    for _ in range(n):
        f = [cmath.exp(2j * math.pi * rnd.random()) for _ in range(b)]
        c, ch, qd, _ = fits(f)
        acc[0] += c; acc[1] += ch; acc[2] += qd
    return [a / n for a in acc]


def summary(phi, psi, abl):
    """one-line summary: active positions (ablation ratio < 0.5) and mean scores, cube and square."""
    out = []
    for kind, arr in (('cube', phi), ('square', psi)):
        act = [j for j in range(len(arr)) if abl.get((kind, j), 1.0) < 0.5]
        sc = [fits(f) for f in arr]
        out.append(f"{kind}: active {len(act)}/{len(arr)} at {act}; mean const {sum(s[0] for s in sc)/len(sc):.3f} "
                   f"char {sum(s[1] for s in sc)/len(sc):.3f} quad {sum(s[2] for s in sc)/len(sc):.3f}")
    return out


def main():
    head, phi, psi = load(sys.argv[1])
    abl = {}
    if len(sys.argv) > 2:
        for line in open(sys.argv[2]):
            if line.startswith('ablate'):
                t = line.split()
                abl[(t[1], int(t[2]))] = float(t[4].split('=')[1])
    print(head)
    b = len(phi[0])
    bl = baseline(b)
    print(f"random unimodular baseline (b={b}): const {bl[0]:.3f} char {bl[1]:.3f} quad {bl[2]:.3f}")
    for line in summary(phi, psi, abl):
        print("SUMMARY", line)
    print('kind  j  const  char   quad   min|f|  ablation(|Delta| after f_j:=1, ratio)')
    for kind, arr in (('cube', phi), ('square', psi)):
        for j, f in enumerate(arr):
            c, ch, qd, mn = fits(f)
            a = abl.get((kind, j))
            print(f'{kind:6s} {j:2d}  {c:.3f}  {ch:.3f}  {qd:.3f}  {mn:.3f}   {"" if a is None else f"{a:.3f}"}')


if __name__ == '__main__':
    main()
