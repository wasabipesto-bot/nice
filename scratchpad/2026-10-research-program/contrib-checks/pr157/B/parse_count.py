"""PR 157 referee B: parse passed.txt, check form, recount rows and bits per key from the accounting rule.

Usage: python3 -I parse_count.py passed.txt keyw.txt cov_all2.txt outdir
  keyw.txt, cov_all2.txt: outputs of PR 144 referee B (enumeration per (key, eps); cover decision per key).
Writes outdir/parse_count.out (summary), outdir/not_in_cov.txt, outdir/cov_only.txt, outdir/keys_rows_bits.txt.
"""
import sys
from math import gcd
from collections import defaultdict

passed_path, keyw_path, cov_path, outdir = sys.argv[1:5]
out = []

# ---- 1. parse
raw = open(passed_path, "rb").read()
lines = raw.split(b"\n")
trailing_newline = raw.endswith(b"\n")
if trailing_newline:
    lines = lines[:-1]
bad = []
keys = []
for no, ln in enumerate(lines, 1):
    try:
        s = ln.decode("ascii")
    except UnicodeDecodeError:
        bad.append((no, ln, "non-ascii")); continue
    f = s.split(" ")
    if len(f) != 5 or any(not x.isdigit() or (len(x) > 1 and x[0] == "0") for x in f):
        bad.append((no, s, "format")); continue
    h, z, A, B, g = map(int, f)
    if z not in (1, 2):
        bad.append((no, s, "z")); continue
    if not ((z == 1 and 10 <= h <= 100) or (z == 2 and 2 <= h <= 64)):
        bad.append((no, s, "h range")); continue
    if not (0 <= A < h and 0 <= B < h):
        bad.append((no, s, "A,B not reduced")); continue
    if g < 1 or h % g:
        bad.append((no, s, "g not divisor")); continue
    keys.append((h, z, A, B, g))
out.append("lines %d (trailing newline %s), well-formed %d, malformed %d" % (len(lines), trailing_newline, len(keys), len(bad)))
for b in bad[:50]:
    out.append("  MALFORMED %r" % (b,))
ks = set(keys)
out.append("distinct keys %d, duplicates %d" % (len(ks), len(keys) - len(ks)))
out.append("sorted as in file: numeric %s, lexicographic-string %s" % (
    keys == sorted(keys), [l for l in lines] == sorted(lines)))

# ---- 2. own recount by the accounting rule of shift-progressions/NOTES.md
# positive Z: a unit mod h, t = N mod h, x = Z + a t (mod h) a unit; lifts of t mod D h^2 with N odd when z = 2;
# x4 for the two signs of Z (a -> h - a gives the same key after reflection) and the two ends.
rows = defaultdict(int); bits = defaultdict(int)
skipped = 0
for z in (1, 2):
    Z = z
    for h in (range(10, 101) if z == 1 else range(2, 65)):
        G = h * (h - 1) // 2
        for a in range(1, h):
            if gcd(a, h) != 1:
                continue
            for t in range(h):
                x = (Z + a * t) % h
                if gcd(x, h) != 1:
                    continue
                if z == 1:
                    lifts = h
                elif h % 2:
                    lifts = 2 * h
                else:
                    lifts = 4 * h if t % 2 else 0
                if lifts == 0:
                    continue
                n = 4 * lifts
                step = gcd(x + Z, h)
                if step == h:
                    skipped += n
                    continue
                psi = a * a * (x + 2 * Z)
                e = a * (x * x + Z * x + Z * Z)
                A = (psi + G * e) % h
                B = (-a * a * (2 * x + Z) * pow(x * x % h, -1, h) + G * a) % h
                k = (h, z, A, B, gcd(e % h, h))
                rows[k] += n
                bits[k] += n * (h // step)
out.append("own enumeration: keys %d, keyed rows %d, bits %d, skipped rows %d, all-ordinary rows incl. 8 at h=1,z=2: %d"
           % (len(rows), sum(rows.values()), sum(bits.values()), skipped, sum(rows.values()) + skipped + 8))
notkey = [k for k in keys if k not in rows]
out.append("contributed keys absent from the enumeration: %d %s" % (len(notkey), notkey[:20]))
R = sum(rows[k] for k in ks); Bt = sum(bits[k] for k in ks)
out.append("contributed keys: rows %d (claim 46105184: %s), bits %d (claim 2617788768: %s)"
           % (R, R == 46105184, Bt, Bt == 2617788768))
comp = set(rows) - ks
out.append("complement in enumeration: keys %d rows %d bits %d (claim 12089 / 12452720 / 683246160)"
           % (len(comp), sum(rows[k] for k in comp), sum(bits[k] for k in comp)))

# ---- 3. against PR 144 referee B's enumeration (per key and end)
kw_rows = defaultdict(int); kw_bits = defaultdict(int)
for ln in open(keyw_path):
    h, z, A, B, g, eps, r, bb = map(int, ln.split())
    kw_rows[(h, z, A, B, g)] += r; kw_bits[(h, z, A, B, g)] += bb
diff = [k for k in set(kw_rows) | set(rows) if kw_rows.get(k) != rows.get(k) or kw_bits.get(k) != bits.get(k)]
out.append("per-key rows/bits vs PR144-B keyw.txt: keys there %d, differing keys %d %s" % (len(kw_rows), len(diff), diff[:10]))
out.append("contributed keys via keyw.txt: rows %d bits %d" % (sum(kw_rows[k] for k in ks), sum(kw_bits[k] for k in ks)))

# ---- 4. against PR 144 referee B's stored exact cover output
cov = {}
for ln in open(cov_path):
    f = list(map(int, ln.split()))
    cov[tuple(f[:5])] = (f[5], f[6])
acc = {k for k, v in cov.items() if v == (1, 1)}
out.append("PR144-B cover: keys %d, accepted both directions %d (rows %d bits %d)"
           % (len(cov), len(acc), sum(rows[k] for k in acc), sum(bits[k] for k in acc)))
notin = sorted(k for k in ks if k not in acc)
out.append("contributed keys NOT accepted by stored PR144-B cover: %d" % len(notin))
with open(outdir + "/not_in_cov.txt", "w") as f:
    for k in notin:
        f.write("%d %d %d %d %d %s\n" % (k + (cov.get(k),)))
only = sorted(acc - ks)
out.append("accepted by PR144-B cover but not contributed: %d (rows %d bits %d)"
           % (len(only), sum(rows[k] for k in only), sum(bits[k] for k in only)))
with open(outdir + "/cov_only.txt", "w") as f:
    for k in only:
        f.write("%d %d %d %d %d\n" % k)
with open(outdir + "/keys_rows_bits.txt", "w") as f:
    for k in sorted(rows):
        f.write("%d %d %d %d %d %d %d %d\n" % (k + (rows[k], bits[k], int(k in ks))))
open(outdir + "/parse_count.out", "w").write("\n".join(out) + "\n")
print("\n".join(out))
