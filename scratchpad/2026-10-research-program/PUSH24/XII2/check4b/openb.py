import sys, time
sys.path.insert(0, '/home/claude/projects/nice/scratchpad/2026-10-research-program/PUSH24/XII2/check2')
from lib2 import J_of, K_of
for b in map(int, sys.argv[1:]):
    t0 = time.time(); m = b - 1; M3, M4 = m // 3, m // 4; L = -(-b // 5)
    G = [3 * r for r in range(1, M3) if (3 * r ** 3 - 1) % M3 == 0 or (3 * r ** 3 + 1) % M3 == 0]
    N = 2 * M4
    F = [2 * r for r in range(1, N) if (r ** 3) % N in (1, N - 1, 2, N - 2)]
    JK = {x: (J_of(x, b, L), K_of(x, b, L)[0]) for x in G + F}
    ends = max(max(JK[x]) for x in JK)
    passing = [(a, c) for a in G + F for c in G + F if a != c and ((a in G) != (c in G)) and JK[a][1] + JK[c][0] >= L]
    print("b=%d m=3*2^%d: G3 %s F %s; ends J,K: %s; max end/m %.4f; L/m %.3f; end-passing mixed pairs %s; %.0fs"
          % (b, (M3).bit_length() - 1, G, F, {x: JK[x] for x in JK}, ends / m, L / m, passing, time.time() - t0))
