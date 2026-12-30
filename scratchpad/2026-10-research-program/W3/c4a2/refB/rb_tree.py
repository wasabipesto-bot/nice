# Referee B, item 4(b): the trial of S §2 run from the definitions on real roots.
# For every node u mod p^i (u = 2 mod p) reached, try all p children u + p^i t and check:
#  - the new words extend the old ones (W_{k,i+1} mod b^i == W_{k,i}), digit < b;
#  - the new square letter stays in one bin c1 (mod Q), the cube letter in one bin c2;
#  - quotients x1(t) = letter1 // Q, x2(t) = letter2 // Q are each bijective on [0, p);
#  - x2 = (3*x1 + beta) mod p for one beta (a slope-3 line between the two bins);
#  - slopes in t are Q^(-i-1)*4 and Q^(-i-1)*12 mod p.
# Usage: python3 rb_tree.py p Q full_depth n_random_paths seed
import sys, random

def main():
    p, Q, D, R, seed = map(int, sys.argv[1:6])
    b = p * Q
    assert b % 10 == 0 and Q % p != 0
    s = b // 10
    rng = random.Random(seed)
    stats = {"nodes": 0, "children": 0, "fail": 0, "carry_children": 0}

    def words(u, i):
        if i == 0:
            return (0, 0)
        pi = p ** i
        qi = pow(Q, -i, pi)
        return tuple((Q ** i) * ((qi * pow(u, k, pi)) % pi) for k in (2, 3))

    def check(u, i):
        # u is the representative mod p^i, depth i >= 1
        stats["nodes"] += 1
        W = words(u, i)
        bi = b ** i
        pts = []
        for t in range(p):
            uc = u + p ** i * t
            Wn = words(uc, i + 1)
            new = []
            for k in range(2):
                if Wn[k] % bi != W[k]:
                    stats["fail"] += 1
                    print("EXTEND FAIL", p, Q, i, u, t, k)
                dgt = Wn[k] // bi
                if not (0 <= dgt < b):
                    stats["fail"] += 1
                    print("DIGIT RANGE FAIL", p, Q, i, u, t)
                new.append(dgt)
            # a carry: the low-first digits of W_{k,i+1} differ from what plain
            # concatenation of residues mod p would give; record when the
            # p-adic update of the digit wraps (dgt quotient smaller than at t=0)
            pts.append(tuple(new))
            stats["children"] += 1
        c1 = {x[0] % Q for x in pts}; c2 = {x[1] % Q for x in pts}
        if len(c1) != 1 or len(c2) != 1:
            stats["fail"] += 1; print("BIN FAIL", p, Q, i, u); return
        x1 = [x[0] // Q for x in pts]; x2 = [x[1] // Q for x in pts]
        if sorted(x1) != list(range(p)) or sorted(x2) != list(range(p)):
            stats["fail"] += 1; print("BIJECTION FAIL", p, Q, i, u); return
        betas = {(x2[t] - 3 * x1[t]) % p for t in range(p)}
        if len(betas) != 1:
            stats["fail"] += 1; print("SLOPE3 FAIL", p, Q, i, u, betas); return
        qi1 = pow(Q, -(i + 1), p)
        for t in range(p):
            if (x1[t] - x1[0]) % p != (qi1 * 4 * t) % p or (x2[t] - x2[0]) % p != (qi1 * 12 * t) % p:
                stats["fail"] += 1; print("SLOPE VALUE FAIL", p, Q, i, u, t); return
        # carries: count children whose quotient wrapped past p relative to t=0 in either slot
        stats["carry_children"] += sum(1 for t in range(p) if x1[t] < x1[0] or x2[t] < x2[0])

    # forced depth 0: letters Q*(Q^-1 * 2^k mod p)
    l0 = [Q * ((pow(Q, -1, p) * 2 ** k) % p) for k in (2, 3)]
    assert l0[0] != l0[1] and 0 not in l0
    # full tree to depth D (nodes at depths 1..D, i.e. children up to depth D+1)
    frontier = [2]
    for i in range(1, min(D, s - 1) + 1):
        nxt = []
        for u in frontier:
            check(u, i)
            if i < min(D, s - 1):
                nxt.extend(u + p ** i * t for t in range(p))
        frontier = nxt
    full_nodes = stats["nodes"]
    # random full paths to depth s-1
    for _ in range(R):
        u = 2
        for i in range(1, s):
            check(u, i)
            u = u + p ** i * rng.randrange(p)
    print(f"p={p} Q={Q} b={b} s={s}: full tree depths 1..{min(D, s-1)}: {full_nodes} nodes; "
          f"{R} random paths to depth {s-1}; total nodes {stats['nodes']}, children {stats['children']}, "
          f"children with a wrapped quotient {stats['carry_children']}, failures {stats['fail']}")

main()
