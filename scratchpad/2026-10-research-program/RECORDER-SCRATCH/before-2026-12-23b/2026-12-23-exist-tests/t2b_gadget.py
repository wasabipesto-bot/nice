"""T2 repaired: the advisor's shifts 8,12,26,30 overlap (|D| = 18, words repeat labels). Search for 4 shifts with
pairwise disjoint windows [s, s+6] in [0, 96] such that swapping A_s <-> B_s (equal sum and sum of squares) reaches
all 11 residues of sum floor(d/9)^2 mod 11; each word is then a permutation of D (|D| = 24)."""
import itertools
A_ = lambda s: (s, s+4, s+5); B_ = lambda s: (s+1, s+2, s+6)
f = lambda w: sum((d//9)**2 for d in w)
delta = {s: f(B_(s)) - f(A_(s)) for s in range(0, 91)}
found = None
for ss in itertools.combinations(range(0, 91), 4):
    if any(ss[i+1] - ss[i] < 7 for i in range(3)): continue
    res = {sum(delta[s] for s, c in zip(ss, ch) if c) % 11 for ch in itertools.product((0, 1), repeat=4)}
    if len(res) == 11: found = ss; break
print("first disjoint shift set reaching all 11 residues:", found, "deltas:", [delta[s] for s in found] if found else None)
if found:
    D = set(); [D.update(A_(s)) or D.update(B_(s)) for s in found]
    ok = all(len(set(w)) == len(D) == len(w) for w in
             [[d for s, c in zip(found, ch) for d in (B_(s) + A_(s))] for ch in itertools.product((0, 1), repeat=4)])
    print("|D| =", len(D), "sum and sum of squares of A_s, B_s equal for all s:",
          all(sum(A_(s)) == sum(B_(s)) and sum(x*x for x in A_(s)) == sum(x*x for x in B_(s)) for s in range(91)))
