# Exhaustive test of Lemma A of C4-QC (and its sharper form), with the mutation "+1 instead of +2".
# A node = cylinder of k-digit prefixes x sharing their top t digits (t = 0: all k-digit x).
# Children = the b cylinders with one more top digit (t = 0: leading digit 1..b-1).
# For e in {2, 3}: ends u = (lo*B)^e, v = (hi*B + B - 1)^e, W = v - u, p = highest position where u, v differ.
# Claim: every child's commonTop list (pinned, cap `cap`) has its entry at position p (if any) among the
# digits at p of the integers of [u, v] (all of which share the digits above p), and these are at most
# floor(W/b^p) + 2 consecutive values.  Sharper: at most ceil(W/b^p) + 1.
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pinned import digits, common_top, params

def highest_diff(b, u, v):
    du, dv = digits(b, u), digits(b, v)
    if len(du) != len(dv):
        return len(dv) - 1, False
    for i in range(len(du) - 1, -1, -1):
        if du[i] != dv[i]:
            return i, True
    return None, True

def run(b, s, k, cap, stats):
    B = b ** s
    for t in range(0, k):
        span = b ** (k - t)          # node width
        cspan = b ** (k - t - 1)     # child width
        Ts = range(b ** (t - 1), b ** t) if t >= 1 else [None]
        for T in Ts:
            if T is None:
                lo, hi = b ** (k - 1), b ** k - 1
                kids = [(c * cspan, c * cspan + cspan - 1) for c in range(1, b)]
            else:
                lo, hi = T * span, T * span + span - 1
                kids = [((T * b + c) * cspan, (T * b + c) * cspan + cspan - 1) for c in range(b)]
            for e in (2, 3):
                u, v = (lo * B) ** e, (hi * B + B - 1) ** e
                W = v - u
                p, same = highest_diff(b, u, v)
                if p is None:
                    continue
                bp = b ** p
                ql, qh = u // bp, v // bp
                # all integers of [u, v] share the digits above p?
                assert qh - ql < b or not same, (b, s, k, lo, hi, e)
                allowed = set(q % b for q in range(ql, qh + 1))
                bound = W // bp + 2
                sharp = -(-W // bp) + 1
                stats['nodes'] += 1
                if len(allowed) > sharp:
                    stats['fail_set'] += 1
                    print('FAIL set', b, s, k, lo, hi, e, len(allowed), sharp)
                if len(allowed) == bound:
                    stats['set_hits_plus2'] += 1
                got = set()
                for (clo, chi) in kids:
                    cu, cv = (clo * B) ** e, (chi * B + B - 1) ** e
                    ct = common_top(b, cu, cv, cap)
                    if not ct:
                        continue
                    idx = len(digits(b, cu)) - 1 - p
                    if 0 <= idx < len(ct):
                        d = ct[idx]
                        got.add(d)
                        if d not in allowed:
                            stats['fail_child'] += 1
                            print('FAIL child', b, s, k, lo, hi, e, clo, d, sorted(allowed))
                if len(got) > sharp:
                    stats['fail_sharp_children'] += 1
                if len(got) > W // bp + 1:
                    stats['mut_plus1_children'] += 1
                    if stats['first_mut'] is None or (b, s, k) < stats['first_mut'][:3]:
                        stats['first_mut'] = (b, s, k, lo, hi, e, W, p, sorted(got))
                if len(got) > W // bp:      # a second mutation: no additive constant
                    stats['mut_plus0_children'] += 1

def main():
    mode = sys.argv[1]
    stats = dict(nodes=0, fail_set=0, fail_child=0, fail_sharp_children=0, set_hits_plus2=0,
                 mut_plus1_children=0, mut_plus0_children=0, first_mut=None)
    if mode == 'pinned':
        lo_b, hi_b = int(sys.argv[2]), int(sys.argv[3])
        for b in range(lo_b, hi_b + 1):
            L, s, e = params(b)
            if s < 1:
                continue
            before = dict(stats)
            run(b, s, s + e, s, stats)
            print('pinned b=%d s=%d k=%d nodes=%d mut+1=%d' % (b, s, s + e, stats['nodes'] - before['nodes'],
                  stats['mut_plus1_children'] - before['mut_plus1_children']), flush=True)
    else:  # virtual: any b, s, k, uncapped list
        for b in range(2, int(sys.argv[2]) + 1):
            for s in range(0, 4):
                for k in range(1, 6):
                    if b ** k > 300000:
                        continue
                    run(b, s, k, 10 ** 6, stats)
            print('virtual b=%d done nodes=%d' % (b, stats['nodes']), flush=True)
    print(stats)

main()
