# Referee B, pull request 338: the notes' control numbers recomputed by direct enumeration of integers x
# (no CRT, no sampling), for (p, Q) = (2,5), (5,2), (2,10), (5,4), (2,15), (3,10), over every h < p^s and every
# residue r < b-1 (the notes' counts run over all residues, not only the opposite one).
import sys
sys.path.insert(0, '.')
from own_rows import nat_digits, low, win, left_word

def run(pairs):
    c = dict(samples=0, left_equal=0, right_equal=0, zero=0, repeat=0, bad_order=0, shifts=0, bad_residue=0,
             mask_tests=0, overlap=0, success=0, shift_success=0)
    for p, Q in pairs:
        b = p*Q; s = b // 10; B = b**s; M = p**(2*s); m = b - 1
        word = {x: left_word(b, x, s) for x in range(B) if B <= 2*x and 200*x < 199*B}
        for h in range(p**s):
            cls = {r: [x for x in sorted(word) if x % M == p**s*h and x % m == r] for r in range(m)}
            for r in range(m):
                pts = cls[r]
                c['samples'] += len(pts)
                # first point of the class at or above B/2 is exactly B/2 / first excluded point is exactly 199B/200
                if 2*B % 2 == 0 and B % 2 == 0 and (B//2) % M == p**s*h and (B//2) % m == r: c['left_equal'] += 1
                if (199*B) % 200 == 0 and (199*B//200) % M == p**s*h and (199*B//200) % m == r: c['right_equal'] += 1
                for x in pts:
                    w = word[x]
                    c['zero'] += 0 in w
                    c['repeat'] += len(set(w)) < 2*s
                    c['bad_order'] += (w[:s][::-1] + w[s:][::-1]) != w
                c['shifts'] += bool(h and pts)
                c['bad_residue'] += cls[(r + 1) % m] != pts
            for eta in range(p**s):
                y = Q**s*eta; r = (-y) % m
                E = set(low(b, y, s)); W = set(win(b, Q, s, eta, h))
                ok = [x for x in cls[r] if len(set(word[x])) == 2*s and not (set(word[x]) & (E | W))]
                c['mask_tests'] += 1
                c['overlap'] += bool(E & W and cls[r])
                c['success'] += len(ok)
                c['shift_success'] += len(ok) if h else 0
    return c

print(run([(2, 5), (5, 2), (2, 10), (5, 4), (2, 15), (3, 10)]))
