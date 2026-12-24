"""Referee's re-evaluation of the Orthogonal Vectors exhibit of W3/C4-REFUTE.md section 7 item 4.
The ENTRIES are regenerated with the author's own search (W3/c4b/exp_ov.py functions, same seed, same order of
random calls as its main()); every one of the 1024 pairs is then evaluated with the REFEREE's transcription
(W3/c4a-ref/ref_pinned.py, written from the Lean text), not with the author's pinned.py.
Also checks JoinInput, the clause-2 <=> orthogonal correspondence and that the entries agree with the author's
printed counts.  Usage: python3 -I ov_recheck.py AUTHOR_DIR REF_DIR b d seed
"""
import sys
from itertools import product
from random import Random
author_dir, ref_dir = sys.argv[1], sys.argv[2]
b, d, seed = (int(a) for a in sys.argv[3:6])
sys.path.insert(0, ref_dir)
import ref_pinned as R
sys.path.insert(1, author_dir)
import exp_ov as A          # author's search functions (their module imports their pinned.py)
from exp_rect import length_interval

rng = Random(seed)
L = R.root_len(b); s = L // 2; B = b ** s
nlo, nhi = length_interval(b)
xlo = max(-(-nlo // B), b ** (L - s - 1)); xhi = (nhi - 1) // B - 1
Rb = [r for r in range(b - 1) if (r * r + r ** 3 - b * (b - 1) // 2) % (b - 1) == 0]
alphabet = list(range(b)); rng.shuffle(alphabet)
markers = alphabet[:d]; rest = alphabet[d:]
ZD = frozenset(rest[: len(rest) // 2]); ZE = frozenset(rest[len(rest) // 2:])
r1 = rng.randrange(b - 1); r2 = (Rb[0] - r1) % (b - 1)
vecs = list(product((0, 1), repeat=d))
X, Y = {}, {}
for u in vecs:
    need = frozenset(a for a, bit in zip(markers, u) if bit)
    X[u] = A.find_x(b, L, s, ZD, need, r1, xlo, xhi, rng)
    Y[u] = A.find_y(b, s, ZE, need, r2, rng)
    assert X[u] is not None and Y[u] is not None
ok_input = R.join_input(b, list(X.values()), list(Y.values()))
orth = viol = win = passes = 0
passing = []
for u in vecs:
    for v in vecs:
        o = all(not (p and q) for p, q in zip(u, v))
        x, y = X[u], Y[v]
        n = x * B + y
        c1 = R.in_A(b, n)
        c2 = R.nodup(R.forced_digits(b, x, y))
        jp = R.join_passes(b, x, y)
        viol += ((c1 and c2) != o)
        orth += o
        win += (o and jp)
        passes += jp
        if jp:
            passing.append((u, v))
print(f"b={b} d={d} seed={seed} JoinInput={ok_input} orthogonal={orth} clauses12_iff_orth_violations={viol} "
      f"orthogonal_passing={win} JoinPasses_total={passes}", flush=True)
print("prefixes", [X[u] for u in vecs])
print("suffixes", [Y[u] for u in vecs])
