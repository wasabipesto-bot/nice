# Referee's own verifier of the method-1 certificates (W2/P6-TEMPLATES.md section 7a). No code shared with W2/p6b/.
# usage: python3 -I verify.py LO HI PASS1_FILE PASS2_FILE [SAMPLE_SPEC]
#   SAMPLE_SPEC (optional): file with lines "b r" -> verify only those classes (completeness still checked for all)
# For every admissible LO <= b <= HI it derives the root classes itself, compares with the files, and for every
# class checks: (1) admissible, K = floor((b-2)/5) >= 640 and K as on the line; (2) r^2(r+1) = b(b-1)/2 mod m;
# (3) every member n = A*b^K + Y has digit counts of n^2, n^3 summing to b, and n = r mod m;
# (4) histograms computed here; (5) the Phi-images of h(n_i) - h(n_0) span a rank-5 sublattice of Z^5 of index 3
# (Hermite form computed here), each image lying in M = {a + 2c = s*m mod 3} and sigma integral.
import sys, time

def digits(x, b):
    if x < b:
        return [x]
    pw = [b]
    while pw[-1] * pw[-1] <= x:
        pw.append(pw[-1] * pw[-1])
    def rec(y, k):
        if k < 0:
            return [y]
        q, r = divmod(y, pw[k])
        return rec(r, k - 1) + rec(q, k - 1)
    d = rec(x, len(pw) - 1)
    while len(d) > 1 and d[-1] == 0:
        d.pop()
    return d

def digits_plain(x, b):
    d = []
    while x:
        x, r = divmod(x, b); d.append(r)
    return d or [0]

def hist(n, b):
    d2, d3 = digits(n * n, b), digits(n * n * n, b)
    h = {}
    for d in d2:
        h[d] = h.get(d, 0) + 1
    for d in d3:
        h[d] = h.get(d, 0) + 1
    return len(d2) + len(d3), h

def index5(rows):
    """index in Z^5 of the span of integer rows if rank 5, else 0 (Hermite form by gcd row operations)"""
    rows = [list(r) for r in rows]
    diag = []
    for col in range(5):
        piv = [r for r in rows if r[col] != 0]
        rest = [r for r in rows if r[col] == 0]
        while len(piv) > 1:
            piv.sort(key=lambda r: abs(r[col]))
            p = piv[0]; nxt = [p]
            for r in piv[1:]:
                q = r[col] // p[col]
                r2 = [x - q * y for x, y in zip(r, p)]
                (nxt if r2[col] != 0 else rest).append(r2)
            piv = nxt
        if not piv:
            return 0
        diag.append(abs(piv[0][col]))
        rows = rest
    out = 1
    for d in diag:
        out *= d
    return out

def roots_of(b):
    m = b - 1; c = (b * (b - 1) // 2) % m
    return [r for r in range(m) if (r * r % m * (r + 1) - c) % m == 0]

def parse(path):
    cert, nocert = {}, {}
    for line in open(path):
        t = line.split()
        if not t:
            continue
        if t[0] == "CERT":
            b, r, K = int(t[1]), int(t[2]), int(t[3])
            assert t[4] == "|"
            mem = [tuple(int(x) for x in s.split(":")) for s in t[5:]]
            if (b, r) in cert:
                cert[(b, r)] = ("DUP", K, mem)
            else:
                cert[(b, r)] = (None, K, mem)
        elif t[0] == "NOCERT":
            nocert[(int(t[1]), int(t[2]))] = int(t[4])
    return cert, nocert

def check_class(b, r, K, mem):
    m = b - 1
    if b % 5 == 1 or b % 4 == 3:
        return "(1) not admissible"
    if K != (b - 2) // 5 or K < 640:
        return f"(1) K={K}"
    if (r * r * (r + 1) - b * (b - 1) // 2) % m != 0:
        return "(2) class condition"
    if len(mem) < 2:
        return "(5) fewer than 2 members"
    bK = b ** K
    h0 = None; imgs = []
    for A, Y in mem:
        if A < 0 or Y < 0:
            return "(3) negative A or Y"
        n = A * bK + Y
        L, h = hist(n, b)
        if L != b:
            return f"(3) not in I_b (digits {L})"
        if n % m != r:
            return "(3) wrong class"
        if h0 is None:
            h0 = h; continue
        v = {d: h.get(d, 0) - h0.get(d, 0) for d in set(h) | set(h0)}
        sd = sum(d * x for d, x in v.items())
        if sum(v.values()) != 0 or sd % m != 0:
            return "(4) difference not in Lambda_triv"
        img = [v.get(2, 0), v.get(5, 0), sum(x for d, x in v.items() if d % 3 == 1),
               sum(x for d, x in v.items() if d % 3 == 2), sd // m]
        if (img[2] + 2 * img[3] - img[4] * m) % 3 != 0:
            return "(5) image not in M"
        imgs.append(img)
    idx = index5(imgs)
    if idx != 3:
        return f"(5) index {idx}"
    return None

def main():
    t0 = time.time()
    lo, hi, f1, f2 = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3], sys.argv[4]
    rnd = __import__("random").Random(7)
    for _ in range(300):
        bb = rnd.randrange(2, 9000); x = rnd.randrange(0, bb ** rnd.randrange(1, 300))
        assert digits(x, bb) == digits_plain(x, bb)
    print("digit routine: 300 random cases agree with plain division", flush=True)
    sample = None
    if len(sys.argv) > 5:
        sample = set(tuple(int(x) for x in l.split()) for l in open(sys.argv[5]) if l.strip())
    c1, n1 = parse(f1); c2, n2 = parse(f2)
    print(f"file1: CERT {len(c1)} NOCERT {len(n1)}; file2: CERT {len(c2)} NOCERT {len(n2)}", flush=True)
    bases = [b for b in range(lo, hi + 1) if b % 5 != 1 and b % 4 != 3]
    expected = {}
    for b in bases:
        for r in roots_of(b):
            expected[(b, r)] = 1
    present = set(c1) | set(c2)
    missing = sorted(set(expected) - present)
    extra = sorted(present - set(expected))
    both = sorted(set(c1) & set(c2))
    nocert_unresolved = sorted(k for k in n1 if k not in c2)
    retry_not_nocert = sorted(k for k in c2 if k not in n1)
    print(f"bases {len(bases)} classes_expected {len(expected)} classes_present {len(present & set(expected))} "
          f"missing {len(missing)} extra {len(extra)} in_both_files {len(both)} "
          f"pass1_nocert_without_pass2 {len(nocert_unresolved)} pass2_not_listed_nocert {len(retry_not_nocert)}", flush=True)
    for k in missing[:50]: print("MISSING", k)
    for k in extra[:50]: print("EXTRA", k)
    for k in both[:50]: print("IN_BOTH", k)
    fails = []; verified = 0; done = 0; lastb = None
    todo = sorted(present & set(expected))
    if sample is not None:
        todo = [k for k in todo if k in sample]
        print(f"sample: {len(sample)} requested, {len(todo)} present", flush=True)
    for (b, r) in todo:
        src = c2 if (b, r) in c2 else c1
        dup, K, mem = src[(b, r)]
        err = "duplicate line" if dup else check_class(b, r, K, mem)
        if err:
            fails.append((b, r, err)); print("FAIL", b, r, err, flush=True)
        else:
            verified += 1
        done += 1
        if done % 500 == 0:
            print(f"progress {done}/{len(todo)} b={b} verified={verified} fails={len(fails)} t={time.time()-t0:.0f}s", flush=True)
    print(f"SUMMARY range {lo}-{hi} bases {len(bases)} classes_expected {len(expected)} classes_present "
          f"{len(present & set(expected))} checked {len(todo)} verified {verified} failures {len(fails)} "
          f"missing {len(missing)} extra {len(extra)} wall {time.time()-t0:.0f}s", flush=True)

main()
