# Referee's verifier for Part A certificates (W2/P6-TEMPLATES.md section 7b). Own code.
# usage: python3 -I verify_a.py LO HI FILE [FILE ...] [--sample SPECFILE] [--tau-all] [--partial]
#  For every admissible LO <= b <= HI: derive the root classes, compare with the files (missing / extra / duplicate),
#  and per class: (1) K = floor((b-2)/5); members A:Y in I_b (bisection interval + digit count) and in the class;
#  Phi-images of differences span index 3 in Z^5;  (2) tau=proved: K >= 264;  (3) tau=checked (or --tau-all): for every
#  t in {4,6,7,9..m} rebuild the pair members (default or recorded H), check membership and class, and the actual
#  difference v: sum v = 0, sum d v_d = 0, psi(v) = 0, top label t, v_t = 1.
#  --partial: the last line of a file may be incomplete (file still being written): it is ignored, and the range
#  check is limited to bases below the last complete base.
import sys as _s, os as _o; _s.path.insert(0, _o.path.dirname(_o.path.abspath(__file__)))
import sys, time, random
from common import selftest, hist, interval, roots_of, admissible, phi_check

SMALL = {6: ("11011", "101101"), 9: ("110102", "1101002"), 12: ("110202", "1102002"),
         15: ("100112", "1000112"), 18: ("100122", "1002012"), 21: ("1011012", "11011002"),
         24: ("100212", "1000212"), 27: ("12012", "102102")}

def pair(t):
    if t in SMALL:
        a, c = SMALL[t]
        return [int(x) for x in a], [int(x) for x in c], 3, 66
    if t % 3 == 1 and t >= 4:
        L, c1 = (t - 1) // 3, 1
    elif t % 3 == 2 and t >= 11:
        L, c1 = (t - 8) // 3, 2
    elif t % 3 == 0 and t >= 30:
        L, c1 = (t - 27) // 3, 3
    else:
        raise ValueError(t)
    return [1, c1, 0, L], [1, c1, 0, 0, L], 4, 52

def pval(R, y):
    return sum(a * y ** k for k, a in enumerate(R))

def tau_ok(v, t):
    if not v or sum(v.values()) != 0 or sum(d * x for d, x in v.items()) != 0:
        return False
    if max(v) != t or v.get(t) != 1:
        return False
    return (v.get(2, 0), v.get(5, 0), sum(x for d, x in v.items() if d % 3 == 1),
            sum(x for d, x in v.items() if d % 3 == 2)) == (0, 0, 0, 0)

def tau_check(b, r, K, lo, hi, alt):
    m = b - 1; bK = b ** K
    A = -(-lo // bK)
    for t in [4, 6, 7] + list(range(9, m + 1)):
        R, Rp, g, H = pair(t)
        H = alt.get(t, H)
        u = (r - A - sum(R)) % m
        hs = []
        for P in (R, Rp):
            n = A * bK + u * b ** H + pval(P, b ** g)
            if not (lo <= n < hi):
                return f"tau t={t}: member not in I_b"
            L, h = hist(n, b)
            if L != b or n % m != r:
                return f"tau t={t}: member digit count / class"
            hs.append(h)
        v = {d: hs[0].get(d, 0) - hs[1].get(d, 0) for d in set(hs[0]) | set(hs[1])}
        v = {d: x for d, x in v.items() if x}
        if not tau_ok(v, t):
            return f"tau t={t} H={H}: vector fails"
    return None

def parse(paths, partial):
    certs, nocert, dup, lastb = {}, {}, [], None
    for p in paths:
        lines = open(p).read().split("\n")
        if partial:
            lines = lines[:-1]   # the text after the last newline: empty, or an incomplete line
        for line in lines:
            t = line.split()
            if not t:
                continue
            if t[0] == "CERT":
                b, r, K = int(t[1]), int(t[2]), int(t[3])
                tau = t[4]; assert tau.startswith("tau=") and t[5] == "|"
                toks = tau[4:].split(",")
                kind = toks[0]; alt = {}
                for x in toks[1:]:
                    x = x.replace("alt=", "")
                    if x:
                        a, h = x.split(":"); alt[int(a)] = int(h)
                mem = [tuple(int(z) for z in s.split(":")) for s in t[6:]]
                if (b, r) in certs or (b, r) in nocert: dup.append((b, r))
                certs[(b, r)] = (K, kind, alt, mem)
                lastb = b if lastb is None else max(lastb, b)
            elif t[0] == "NOCERT":
                nocert[(int(t[1]), int(t[2]))] = line
    return certs, nocert, dup

def main():
    t0 = time.time()
    args = sys.argv[1:]
    partial = "--partial" in args; tau_all = "--tau-all" in args
    sample = None
    if "--sample" in args:
        i = args.index("--sample"); sample = set(tuple(map(int, l.split())) for l in open(args[i + 1]) if l.strip())
        del args[i:i + 2]
    args = [a for a in args if not a.startswith("--")]
    lo_b, hi_b, files = int(args[0]), int(args[1]), args[2:]
    selftest(random.Random(5)); print("digit routine self-test ok", flush=True)
    certs, nocert, dup = parse(files, partial)
    if partial and certs:
        hi_b = min(hi_b, max(b for b, r in certs) - 1)
    bases = [b for b in range(lo_b, hi_b + 1) if admissible(b)]
    expected = {(b, r) for b in bases for r in roots_of(b)}
    present = {k for k in certs if lo_b <= k[0] <= hi_b}
    missing = sorted(expected - present); extra = sorted(present - expected)
    print(f"range {lo_b}-{hi_b} bases {len(bases)} classes_expected {len(expected)} present {len(present & expected)} "
          f"missing {len(missing)} extra {len(extra)} duplicates {len(dup)} nocert_lines {len(nocert)}", flush=True)
    for k in missing[:30]: print("MISSING", k, "NOCERT" if k in nocert else "")
    for k in extra[:30]: print("EXTRA", k)
    todo = sorted(present & expected)
    if sample is not None:
        todo = [k for k in todo if k in sample]
    fails, ok, ntau, cache = [], 0, 0, {}
    for (b, r) in todo:
        K, kind, alt, mem = certs[(b, r)]
        if b not in cache:
            cache.clear(); cache[b] = interval(b)
        Kb, lo, hi = cache[b]
        err = None
        if K != Kb: err = f"K={K} expected {Kb}"
        if not err: err = phi_check(b, r, K, mem, lo, hi)
        if not err:
            if kind == "proved":
                if K < 264: err = "tau=proved with K < 264"
                elif tau_all:
                    err = tau_check(b, r, K, lo, hi, alt); ntau += 1
            elif kind == "checked":
                err = tau_check(b, r, K, lo, hi, alt); ntau += 1
            else:
                err = f"unknown tau kind {kind}"
        if err:
            fails.append((b, r, err)); print("FAIL", b, r, err, flush=True)
        else:
            ok += 1
        if (ok + len(fails)) % 200 == 0:
            print(f"progress {ok + len(fails)}/{len(todo)} b={b} t={time.time() - t0:.0f}s", flush=True)
    print(f"SUMMARY range {lo_b}-{hi_b} bases {len(bases)} classes_expected {len(expected)} present "
          f"{len(present & expected)} checked {len(todo)} tau_rebuilt {ntau} verified {ok} failures {len(fails)} "
          f"missing {len(missing)} extra {len(extra)} duplicates {len(dup)} wall {time.time() - t0:.0f}s", flush=True)

if __name__ == "__main__":
    main()
