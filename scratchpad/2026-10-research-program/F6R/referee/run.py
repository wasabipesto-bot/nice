import sys, os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
# Referee driver.  Usage:
#   run.py defs KMAX                 my defs vs f6a_lib (parameters k = 1..KMAX, roots for k <= 23)
#   run.py full K [K ...] [--literal] [--both]   full runs on [2^K]: output vs own root, facts at the 18
#                                    boundaries, width maps, segment costs vs segBound, total vs 5190 b^3
#   run.py odd B [B ...]             runs on inputs that are not admissible (literal), report halt/cost/output
#   run.py big K BUDGET              fast run of [2^K] with checkpoint file big_K.pkl (resumable)
import time, json
from prog import prog, seg_offsets, segs
import ram, defs, width

def now(): return time.strftime('%H:%M:%S', time.gmtime())

def check_boundaries(k, seen, outv, log, skip_big=False):
    U = k * 2 ** k
    res = {}
    for i in range(18):
        if i not in seen or seen[i][1] is None:
            continue
        mem = seen[i][1]
        if i == 16:
            F = defs.facts(k, 16, hsum_last=defs.hsum_fast(k, defs.tsub(defs.ss(k), 1)))
        elif i == 17:
            F = defs.facts(k, 17, root_value=outv)   # the root is compared separately
        else:
            F = defs.facts(k, i)
        bad = [r for (r, v) in F if mem.get(r, 0) != v]
        wbad = [r for r in set(mem) | set(range(66))
                if mem.get(r, 0).bit_length() > (width.wAt[i][r] if r < 66 else 0) * U]
        res[i] = (len(F), bad, wbad)
    log['facts_bad'] = {i: v[1] for i, v in res.items() if v[1]}
    log['wb_bad'] = {i: v[2] for i, v in res.items() if v[2]}
    log['boundaries_checked'] = sorted(res)
    segc = {}
    for i in range(17):
        if i in seen and i + 1 in seen:
            c = seen[i + 1][0] - seen[i][0]
            bound = width.kap[i] * (2 ** k * U) + 1
            segc[i] = (c, bound, c <= bound)
    log['seg_over'] = [i for i, v in segc.items() if not v[2]]
    log['seg_costs'] = {i: v[0] for i, v in segc.items()}
    return res

def full(k, mode):
    b = 2 ** k
    out = {'k': k, 'mode': mode, 'start': now()}
    t0 = time.time()
    r = ram.Run(prog, [b], seg_offsets)
    r.run(fast=(mode == 'fast'))
    out['secs'] = round(time.time() - t0, 1)
    v = r.mem.get(0, 0)
    out['pc'] = r.pc; out['cost'] = r.cost; out['steps'] = r.steps; out['fast_loops'] = r.fast_used
    t1 = time.time()
    rt = defs.root(k)
    out['root_secs'] = round(time.time() - t1, 1)
    out['equal_root'] = (v == rt)
    out['ss'] = defs.ss(k)
    out['out_bits'] = v.bit_length(); out['root_bits'] = rt.bit_length()
    out['cost_le_5190b3'] = r.cost <= 5190 * b ** 3
    out['cost_over_kb2'] = r.cost / (k * b * b)
    out['cost_over_b3'] = r.cost / b ** 3
    if k >= 2:
        check_boundaries(k, r.seen, v, out)
    return out, r

def cmp_modes(k):
    o1, r1 = full(k, 'literal')
    o2, r2 = full(k, 'fast')
    same = (r1.mem == r2.mem and r1.cost == r2.cost and r1.pc == r2.pc)
    segsame = all(r1.seen[i][0] == r2.seen[i][0] and r1.seen[i][1] == r2.seen[i][1] for i in r1.seen)
    return o1, o2, same and segsame

def main():
    a = sys.argv[1]
    if a == 'defs':
        sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'F6A'))
        import f6a_lib as L
        KM = int(sys.argv[2]); bad = []
        names = ['pp', 'LL', 'mu', 'gam', 'jj', 'mm', 'FF', 'ss', 'EE', 'VV', 'JJ', 'DD', 'v0', 'v2', 'hh', 'zz',
                 'kap0', 'kap2', 'bet', 'aa', 'cc', 'tnum']
        for k in range(1, KM + 1):
            for nme in names:
                if getattr(defs, nme)(k) != getattr(L, nme)(k): bad.append((k, nme))
            if k <= 120 and defs.cstar(k) != L.cstar(k): bad.append((k, 'cstar'))
            if k <= 60:
                for i in range(0, min(defs.ss(k), 50) + 1):
                    if defs.TT(k, i) != L.TT(k, i) or defs.HH(k, i) != L.HH(k, i): bad.append((k, 'TT', i))
            if k <= 22 and k % 4:
                if defs.root(k) != L.Par(k).root(): bad.append((k, 'root'))
        print('defs mismatches:', bad[:20], 'count', len(bad))
        return
    if a == 'full':
        ks = [int(x) for x in sys.argv[2:] if not x.startswith('--')]
        for k in ks:
            if '--both' in sys.argv:
                o1, o2, same = cmp_modes(k)
                print(json.dumps(o1, default=str)); print(json.dumps(o2, default=str))
                print('k', k, 'literal == fast (memory, cost, pc, every boundary):', same, flush=True)
            else:
                o, _ = full(k, 'literal' if '--literal' in sys.argv else 'fast')
                print(json.dumps(o, default=str), flush=True)
        return
    if a == 'odd':
        for bv in [int(x) for x in sys.argv[2:]]:
            t0 = time.time()
            r = ram.Run(prog, [bv], seg_offsets)
            done = r.run(fast=False, budget=60)
            print(json.dumps({'input': bv, 'halted': done, 'pc': r.pc, 'cost': r.cost, 'steps': r.steps,
                              'out_bits': r.mem.get(0, 0).bit_length(), 'k_cell': r.mem.get(2, 0),
                              'secs': round(time.time() - t0, 2)}), flush=True)
        return
    if a == 'big':
        k = int(sys.argv[2]); budget = float(sys.argv[3])
        ck = 'big_%d.pkl' % k
        if os.path.exists(ck):
            r = ram.Run.load(prog, ck, seg_offsets)
            print(now(), 'resumed at pc', r.pc, 'steps', r.steps, 'cost', r.cost, flush=True)
        else:
            r = ram.Run(prog, [2 ** k], seg_offsets)
            print(now(), 'fresh start k', k, flush=True)
        t0 = time.time()
        done = r.run(fast=True, budget=budget)
        print(now(), 'ran', round(time.time() - t0, 1), 's; done', done, 'pc', r.pc, 'steps', r.steps,
              'S bits', r.mem.get(34, 0).bit_length(), 'i', r.mem.get(37, 0), flush=True)
        # check the boundaries reached in this call, then drop their snapshots
        logf = 'big_%d.json' % k
        log = json.load(open(logf)) if os.path.exists(logf) else {}
        part = {}
        res = check_boundaries(k, r.seen, r.mem.get(0, 0) if done else None, part) if done else None
        if not done:
            # check boundaries < current segment only (17 needs the end)
            sub = {i: v for i, v in r.seen.items() if v[1] is not None}
            part2 = {}
            check_boundaries(k, sub, None, part2)
            log.setdefault('partial', []).append(part2)
        else:
            log['final'] = part
        for i in list(r.seen):
            r.seen[i] = (r.seen[i][0], None)
        if done:
            b = 2 ** k
            v = r.mem.get(0, 0)
            t1 = time.time()
            rt = defs.root(k)
            log['result'] = {'k': k, 'cost': r.cost, 'pc': r.pc, 'steps': r.steps, 'equal_root': v == rt,
                             'out_bits': v.bit_length(), 'root_bits': rt.bit_length(),
                             'cost_le_5190b3': r.cost <= 5190 * b ** 3, 'cost_over_kb2': r.cost / (k * b * b),
                             'root_secs': round(time.time() - t1, 1), 'fast_loops': r.fast_used}
            print(json.dumps(log['result']), flush=True)
        log['seen_costs'] = {i: c for i, (c, _) in r.seen.items()}
        json.dump(log, open(logf, 'w'), default=str)
        if not done:
            r.save(ck)
            print(now(), 'checkpoint saved', flush=True)
        else:
            if os.path.exists(ck): os.remove(ck)
        return

if __name__ == '__main__':
    main()
