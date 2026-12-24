"""Does gamma of the child depend on the new digit t' on the subtree rho1 = 0 (digit 1 of N in {0, q})? b = 14, 22."""
import sys
for b in (14, 22):
    q = b // 2; inv2 = pow(2, -1, q); nodes = varying = 0; vals = []
    for R in range(b * b):  # depth-2 residues with digit 1 in {0, q}; node condition not needed for the formula
        if (R // b) % q: continue
        if len({(R*R // b**k) % b for k in range(2)} | {(R**3 // b**k) % b for k in range(2)}) < 4: continue
        r0 = R % b; alpha = 3 * r0 * inv2 % q
        g = set()
        for tp in range(b):
            Rw = R + tp * b * b
            g.add(((Rw**3 // b**3) - alpha * (Rw*Rw // b**3)) % q)
        nodes += 1; varying += len(g) > 1; vals.append(len(g))
    print(f"b={b}: depth-2 nodes with rho1=0: {nodes}; gamma varies with t' at {varying}; distinct values min/mean/max {min(vals)}/{sum(vals)/len(vals):.2f}/{max(vals)}")
