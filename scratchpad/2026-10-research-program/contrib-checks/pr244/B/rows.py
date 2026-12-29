import sys; sys.path.insert(0, '.')
import own
rows = [(7,4,0,3,7,3,{3,7},{0}), (29,1,1,0,0,1,{1,2},{0,7}), (5,6,2,41,13,5,{5,9},{0,1,2}),
        (5,6,2,13,41,9,{5,9},set(range(30))-{5,9}), (9,2,3,11,7,3,{3,4},{0,8})]
for (p,R,n,A,B,z,F,dele) in rows:
    S = frozenset(set(range(p*R)) - dele)
    r = own.case(p,R,n,S,frozenset(F),z,A,B)
    K = n*n+5*n*len(F)+2*n+1
    print({k: r[k] for k in ['p','R','n','L','U','X','Y','a','G','H','eq','F2','win','bij','sand_lo','sand_hi','ploss','fh_lo','fh_hi','content']}, 'aL-K|X||Y| =', r['a']*r['L']-K*r['X']*r['Y'])
