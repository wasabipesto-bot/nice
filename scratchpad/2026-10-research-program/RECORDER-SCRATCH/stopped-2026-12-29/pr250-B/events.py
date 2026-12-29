# Deterministic check of the event/loss combinatorics of C4.52 (alive/hit/lost,
# exact_loss) and the TupleOverlap squeeze, independent of the probability model.
# Exhaustive over small letter sets and paths. Exact (integers/fractions).
from itertools import product, permutations
from fractions import Fraction as F

# A path is a tuple of drawn letters at path indices 0,1,2,...; pair l = (path[2l],path[2l+1]).
# history(i,path,t): letters NOT drawn in pairs 0..min(i,t)-1  (survivors, as a predicate).
def survives(x, i, path, t):
    lim = min(i, t)
    for l in range(lim):
        if 2*l < len(path) and path[2*l] == x: return False
        if 2*l+1 < len(path) and path[2*l+1] == x: return False
    return True

# atom = list of (letter, deadline); weight w. alive at i: every coord letter survives to its deadline.
def alive(atom, i, path):
    return all(ell != 0 and survives(ell, i, path, d) for (ell, d) in atom)

def hit(atom, i, path):  # some coord with deadline>i equals square d(2i) or cube d(2i+1)
    sq = path[2*i] if 2*i < len(path) else None
    cu = path[2*i+1] if 2*i+1 < len(path) else None
    return any(i < d and (ell == sq or ell == cu) for (ell, d) in atom)

def active_coords(atom, i):
    return [q for q,(ell,d) in enumerate(atom) if i < d]

# ---- Test 1: exact_loss  value_i - value_{i+1} == lost_i  for a whole Test (weighted atoms)
def check_exact_loss():
    L = [0,1,2,3]          # letters (0 is "zero", excluded by nonzero requirement)
    bad = 0; total = 0
    # atoms of size 1 and 2 with distinct nonzero letters, deadlines in 0..3
    atoms1 = [((a,da),) for a in (1,2,3) for da in range(4)]
    atoms2 = [((a,da),(b,db)) for a in (1,2,3) for b in (1,2,3) if a!=b
              for da in range(4) for db in range(4)]
    allatoms = atoms1 + atoms2
    # paths of 3 pairs (indices 0..5) over letters L (allow repeats, incl zeros, incl illegal)
    import random
    for path in product(L, repeat=6):
        for i in range(3):              # step i -> i+1, need pair i and i+1 present
            # single-atom test, weight 1
            for atom in allatoms:
                vi  = 1 if alive(atom, i,   path) else 0
                vi1 = 1 if alive(atom, i+1, path) else 0
                li  = 1 if (alive(atom,i,path) and hit(atom,i,path)) else 0
                total += 1
                if vi - vi1 != li: bad += 1
    print("exact_loss single-atom: cases=%d  failures=%d" % (total, bad))

# ---- Test 2: A=0  => loss 0 ;  dead tuple stays dead ; expired letter not required fresh
def check_cases():
    # (b)/(g) targeted cases
    msgs=[]
    # A=0: all deadlines <= i  => hit false => loss 0 regardless of path
    path=(1,2,1,3,2,3)
    atom=((1,1),(2,1))  # deadlines 1; at i=1,2 none active
    for i in (1,2):
        assert not hit(atom,i,path)
    msgs.append("A=0 at i>=1: hit=False, loss=0  OK")
    # dead at j stays: atom lost before i cannot contribute to loss at i
    atom=((1,5),)
    path=(1,0,0,0,0,0)  # letter 1 drawn at pair0 square -> not alive from i=1 on
    assert alive(atom,0,path) and not alive(atom,1,path)
    # loss can only be charged at the step where it dies (i=0); at i>=1 alive=0 so loss 0
    assert (alive(atom,1,path) and hit(atom,1,path))==False
    msgs.append("dead tuple cannot return: loss 0 after death  OK")
    # expired coordinate: deadline d=1, letter reused at pair 2 (after deadline) -> still alive
    atom=((1,1),)
    path=(5,5,5,5,1,1)  # letter 1 drawn only at pair2 (>= deadline 1) -> survives to min(.,1)
    assert alive(atom,3,path), "expired letter must stay alive"
    msgs.append("expired coordinate (used after deadline) stays alive  OK")
    # intermediate deadline clip: letter1 drawn at pair1 (index2); clip min(i=3,d=2)=2 -> pairs0,1 checked -> killed
    assert not survives(1,3,(0,0,1,0,0,0),2)
    # but with deadline d=1: clip min(3,1)=1 -> only pair0 checked -> letter1 (pair1) survives
    assert survives(1,3,(0,0,1,0,0,0),1)
    msgs.append("intermediate deadline clips membership at min(i,d)  OK")
    print("\n".join(msgs))

# ---- Test 3: TupleOverlap squeeze (Bonferroni) on a single alive atom
# lost = [exists active q: slot hits ell_q].  union bound: <= sum_q [q hit].
# reverse: >= sum_q[q hit] - sum_{ordered pairs q!=q'}[q hit by one slot, q' by other]  (double-hit corr)
def check_squeeze():
    L=[0,1,2,3,4]
    worst_gap=0; checks=0; fails=0
    atoms=[((a,9),(b,9)) for a in (1,2,3) for b in (1,2,3) if a!=b]
    atoms+=[((a,9),(b,9),(c,9)) for a in (1,2,3,4) for b in (1,2,3,4) for c in (1,2,3,4)
            if len({a,b,c})==3]
    for path in product(L, repeat=2):   # just the last pair (square,cube) at i=0
        sq,cu=path
        for atom in atoms:
            if not alive(atom,0,(path)): pass
            lost_ind = 1 if any(ell in (sq,cu) for (ell,d) in atom) else 0
            # per-coordinate hit indicator (deadline 9>0 so all active)
            hi=[1 if ell in (sq,cu) else 0 for (ell,d) in atom]
            S=sum(hi)
            # ordered pairs q!=q' both hit (one by a slot each) -- contributor counts all ordered pairs
            dbl=0
            A=len(atom)
            for q in range(A):
                for qp in range(A):
                    if q==qp: continue
                    # some slot hits q AND (other) slot hits q': since sq!=cu possible, count if ell_q and ell_qp both in {sq,cu}
                    if atom[q][0] in (sq,cu) and atom[qp][0] in (sq,cu):
                        dbl+=1
            checks+=1
            # union upper bound
            if not (lost_ind <= S): fails+=1
            # reverse lower bound with ordered-pair correction
            if not (S - dbl <= lost_ind): fails+=1
    print("squeeze (Bonferroni) checks=%d failures=%d" % (checks,fails))

if __name__=="__main__":
    check_exact_loss()
    check_cases()
    check_squeeze()
