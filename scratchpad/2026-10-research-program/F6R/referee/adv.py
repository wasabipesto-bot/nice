import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
# Adversarial test of the value statements OpsOK k i / LoopOK k i (F6R/Spec.lean): memories that satisfy ONLY the
# listed facts of stage i (every other cell, including the temporaries, the named cells of later stages, cell 1's
# neighbours and cells >= 66, holds junk), then the segment, then the facts of stage i+1, the pass count n of the
# statement, and the accumulator bound at every head.
#   adv.py SEED TRIALS K [K ...]  [--segs i,j,...]
import random, time, json
from prog import segs, accs
import ram, defs

def junk(rng, k):
    c = rng.randrange(9)
    if c == 0: return 0
    if c == 1: return 1
    if c == 2: return rng.randrange(2, 100)
    if c == 3: return 2 ** k + rng.choice([-1, 0, 1])
    if c == 4: return rng.getrandbits(rng.randrange(1, 64))
    if c == 5: return rng.getrandbits(rng.randrange(64, 3 * k + 66))
    if c == 6: return 2 ** rng.randrange(0, 4 * k)
    if c == 7: return rng.getrandbits(rng.randrange(1, 2000))
    return rng.randrange(0, 3 * k)

def exec_op(o, mem):
    if o[0] == 'const':
        mem[o[1]] = o[2]; return
    x, y = mem.get(o[2], 0), mem.get(o[3], 0)
    mem[o[1]] = ram.arith(o[0], x, y)

def npass(k, i):
    t = defs.tsub
    return {1: k, 3: defs.jj(k), 5: defs.tnum(k), 7: defs.cstar(k), 9: defs.mm(k), 11: t(defs.LL(k), 3),
            13: defs.ss(k), 15: t(defs.ss(k), 1)}[i]

def trial(rng, k, i, Fi, Fn, U):
    mem = {}
    for r in range(80):
        mem[r] = junk(rng, k)
    for (r, v) in Fi:
        mem[r] = v
    s = segs[i]
    if s[0] == 'ops':
        for o in s[1]: exec_op(o, mem)
        n = None
    else:
        x, body = s[1], s[2]
        n = 0
        limit = npass(k, i) + 5
        while True:
            for r in accs[i]:
                if not mem.get(r, 0).bit_length() <= U:   # x < 2^U
                    return ('acc>=2^U', n, r)
            if mem.get(x, 0) == 0: break
            for o in body: exec_op(o, mem)
            n += 1
            if n > limit: return ('no exit', n)
        if n != npass(k, i):
            return ('passes', n, npass(k, i))
    bad = [r for (r, v) in Fn if mem.get(r, 0) != v]
    if bad:
        return ('facts', bad)
    return None

def main():
    seed = int(sys.argv[1]); T = int(sys.argv[2])
    ks = [int(a) for a in sys.argv[3:] if not a.startswith('--')]
    only = None
    for a in sys.argv:
        if a.startswith('--segs='): only = [int(x) for x in a[7:].split(',')]
    rng = random.Random(seed)
    for k in ks:
        U = k * 2 ** k
        t0 = time.time()
        sel = only if only is not None else list(range(17))
        need = sorted(set(sel) | {i + 1 for i in sel})
        F = {}
        for i in need:
            if i == 16: F[i] = defs.facts(k, 16, hsum_last=defs.hsum_fast(k, defs.tsub(defs.ss(k), 1)))
            else: F[i] = defs.facts(k, i)
        out = {}
        for i in sel:
            fails = []
            for _ in range(T if segs[i][0] == 'ops' else max(1, T // 10)):
                r = trial(rng, k, i, F[i], F[i + 1], U)
                if r: fails.append(r)
            out[i] = len(fails), fails[:2]
        print(json.dumps({'k': k, 'trials': T, 'fails': {i: v for i, v in out.items() if v[0]}, 'segs': sorted(out),
                          'secs': round(time.time() - t0, 1)}, default=str), flush=True)

if __name__ == '__main__':
    main()
