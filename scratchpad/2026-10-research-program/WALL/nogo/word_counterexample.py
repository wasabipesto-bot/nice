"""Word-level check: for composite p = 3q (q prime) the abstract mixed-lane bound fails if 'genuinely quadratic'
only means 'quadratic coefficient nonzero mod p'.  2 arithmetic lanes (step 3) + 2 quadratic lanes (coefficients
3 and 3*nu, nu a non-residue mod q) + one extra position: all p residues, theta ~ 1/3, bound 1 - theta(1 - theta)."""
for q in (101, 1009, 10007):
    p = 3 * q
    nu = next(x for x in range(2, q) if pow(x, (q - 1) // 2, q) == q - 1)
    arith = [(1 + 3 * t) % p for t in range(q)] + [(2 + 3 * t) % p for t in range(q)]
    quad = [(3 * t * t) % p for t in range(1, (q + 1) // 2)] + [(3 * nu * t * t) % p for t in range(1, (q + 1) // 2)] + [0]
    word = arith + quad
    theta = len(quad) / len(word)
    print(f"p={p} positions={len(word)} distinct={len(set(word))} D/positions={len(set(word))/len(word):.4f} "
          f"theta={theta:.4f} claimed bound 1-theta(1-theta)={1-theta*(1-theta):.4f}")
