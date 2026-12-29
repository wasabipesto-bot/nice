import sys; sys.path.insert(0, '.')
import own
for (p, keep, Fx) in [(101, 67, set()), (101, 67, {5, 9, 33}), (97, 97, set())]:
    S = frozenset(range(1, keep + 1))
    z = 1
    r = own.case(p, 1, 1, S, frozenset({z} | Fx), z, 0, 0)
    print({k: r[k] for k in ['p','R','n','S','F','L','U','a','G','H','win','bij','sand_lo','sand_hi','fh_lo','fh_hi','content','m5_no2n1','m6_c1','m7_p','m1_2n']})
