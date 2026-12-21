# lt.py: exact test of the step-1 digit formulas (AGENDA/LINE-A-STEP1.md) against the true base-2^k digits of
# n^2 and n^3, computed with GMP (gmpy2), plus exact counts. Vectorised with numpy; no Python loop over positions.
#
# Usage:
#   lt.py S   k j gam q j0 ell0 t an ad cn cd  TAG   three-lane member, parameters as in br.py's command line
#   lt.py C6A k [j]                              TAG   canonical member of C6A/PROOF.md (lanebound.canonical)
# Writes res_TAG.json after every step and mism_TAG.txt (every mismatch: power position predicted exact).
# Parameters, the excluded rows and the digit formulas are taken from br.py / c6a_lib.py unchanged (imported).
import sys, os, time, json, resource, hashlib
import numpy as np
import gmpy2
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import br
import c6a_lib

T0 = time.time()
def rss_gb():
    r = resource.getrusage(resource.RUSAGE_SELF).ru_maxrss
    return r / 2**30 if sys.platform == 'darwin' else r / 2**20

kind = sys.argv[1]
if kind in ('S', 'O'):     # 'O': the same with br.setup(..., opp=True) (opposite-sign steps; t counted as in br.py)
    k, j, gam, q, j0, ell0, t, an, ad, cn, cd = map(int, sys.argv[2:13]); TAG = sys.argv[13]
    P = br.setup(k, j, gam=gam, q=q, j0=j0, ell0=ell0, t=t, a_frac=(an, ad), c_frac=(cn, cd), opp=(kind == 'O'))
    desc = br.describe(P)
else:
    k = int(sys.argv[2])
    if len(sys.argv) > 4: j = int(sys.argv[3]); TAG = sys.argv[4]
    else:
        TAG = sys.argv[3]; b_ = 1 << k; mu = 5 if k % 2 else 15; j = None
        for jj in c6a_lib.valid_js(k):          # lanebound.jcanon
            mm = mu << jj
            if 216 * mm ** 3 >= b_ and 27 * mm ** 3 < 512 * b_: j = jj; break
    P = c6a_lib.setup(k, j, a_num=16, c_num=28, den=360)   # lanebound.canonical
    P['lam'] = (-2, 1, 1)                                   # c6a_lib.third_consts
    desc = " ".join("%s=%s" % (kk, P[kk]) for kk in ['k', 'j', 'm', 's', 'E', 'V', 'o', 'J', 'v0', 'v2', 'delta', 'L', 'a', 'c', 'd'])

b, p, L, E, s, m = P['b'], P['p'], P['L'], P['E'], P['s'], P['m']
mask = b - 1
RES = dict(tag=TAG, kind=kind, params=desc, steps={})
def save():
    with open('res_%s.json' % TAG, 'w') as fh: json.dump(RES, fh, indent=1)
def step(name, t0, **kw):
    RES['steps'][name] = dict(seconds=round(time.time() - t0, 1), peak_rss_gb=round(rss_gb(), 3), **kw)
    save(); print(name, RES['steps'][name], flush=True)
print(desc, flush=True)
save()

# ---- step 1: n, exactly, from its definition (base-b digit array, carries, then GMP) -------------------------------
t0 = time.time()
d = np.zeros(L + 2, dtype=np.uint64)
d[:E] = 1                                                       # (b^E - 1)/p = sum_{y<E} b^y
for i in range(s + 1):
    coef = br.Hcoef(P, i) + p * br.Tcoef(P, i)                  # < p^2 < b^2
    assert 0 <= coef < b * b
    pos = E - i * m
    d[pos] += np.uint64(coef & mask); d[pos + 1] += np.uint64(coef >> k)
head = P['cstar'] * p * p
for e in range(4):
    d[L - 3 + e] += np.uint64((head >> (k * e)) & mask)
assert head >> (4 * k) == 0
it = 0
while True:
    c = d >> np.uint64(k)
    if not c.any(): break
    d &= np.uint64(mask); d[1:] += c[:-1]; assert c[-1] == 0; it += 1
nd = int(np.flatnonzero(d)[-1]) + 1
def pack(dig, k):
    """bytes (little endian) of sum dig[y] 2^(k y), dig < 2^k; chunked bit packing."""
    out = []
    CH = 1 << 18                                                # multiple of 8 digits -> whole bytes
    sh = np.arange(k, dtype=np.uint64)
    for lo in range(0, len(dig), CH):
        x = dig[lo:lo + CH]
        if len(x) % 8: x = np.concatenate([x, np.zeros(8 - len(x) % 8, dtype=np.uint64)])
        bits = ((x[:, None] >> sh) & np.uint64(1)).astype(np.uint8).ravel()
        out.append(np.packbits(bits, bitorder='little').tobytes())
    return b''.join(out)
n = gmpy2.mpz.from_bytes(pack(d[:nd], k), 'little')
del d
if k <= 21:                                                     # cross-check with the reference constructor
    ref = br.make_n(P) if kind in ('S', 'O') else c6a_lib.make_n(P)
    assert n == ref, "builder disagrees with make_n"
nb = n.to_bytes((n.bit_length() + 7) // 8, 'little')
sha = hashlib.sha256(nb).hexdigest(); del nb
len_n = (n.bit_length() + k - 1) // k
step('1_build_n', t0, carry_iterations=it, len_n=len_n, len_n_is_L=(len_n == L), n_bits=n.bit_length(), n_sha256=sha,
     n_checked_against_make_n=(k <= 21))

# ---- digit extraction ---------------------------------------------------------------------------------------------
def digits(x, k, out, at=0, cnt=None):
    """Write the base-2^k digits of x (cnt of them; default: all) into out[at:at + cnt]; return cnt."""
    nbits = x.bit_length()
    if cnt is None: cnt = (nbits + k - 1) // k
    buf = np.frombuffer(x.to_bytes(max((nbits + 7) // 8, (cnt * k + 7) // 8) + 8, 'little'), dtype=np.uint8)
    CH = 1 << 22
    for lo in range(0, cnt, CH):
        y = np.arange(lo, min(cnt, lo + CH), dtype=np.int64)
        bit = y * k; off = bit >> 3; shv = (bit & 7).astype(np.uint64)
        v = buf[off].astype(np.uint64)
        for e in range(1, 5): v |= buf[off + e].astype(np.uint64) << np.uint64(8 * e)
        out[at + lo:at + lo + len(y)] = ((v >> shv) & np.uint64(mask)).astype(np.uint32)
    del buf
    return cnt

def mmap(name, cnt):
    return np.memmap('%s_%s.u32' % (name, TAG), dtype=np.uint32, mode='w+', shape=(cnt,))

flag = np.zeros(b, dtype=np.uint8)   # bit 1: digit of n^2/n^3 (D); 2: exterior digit; 4: formula set G; 8: G_ext;
                                     # 16: true digit at a used position; 32: true digit at a used exterior position
MIS = open('mism_%s.txt' % TAG, 'w')
MAXLIST = 10 ** 6
mis_total = {2: 0, 3: 0}; mis_first = {}

def compare(power, dg, top):
    """K2 on rows T (blocks), r (rows): position y = top - 1 - T m - r."""
    nparts = 3 if power == 3 else 2
    used = 0; used_ext = 0; bad = 0; per = []
    rows = dg[:top][::-1].reshape(nparts * s, m)                # rows[T, r] = digit at top - 1 - T m - r
    r = np.arange(m, dtype=np.int64)
    W = br.W3 if power == 3 else br.W2
    for a_ in range(nparts):
        X = br.excluded_rows(P, power, a_, W)
        keep = np.ones(m, dtype=bool); keep[sorted(X)] = False
        if power == 3:
            u, v, w0, lam = br.third_consts(P, a_)
            t1 = v + r * u; X1 = t1 % p
            phi = (r * v + ((r * (r - 1) // 2) % p) * u + t1 // p) % p
        else:
            u, y0, stp = br.sq_consts(P, a_)
        CH = max(1, (1 << 22) // m)
        fam_used = 0
        for i0 in range(0, s, CH):
            ii = np.arange(i0, min(s, i0 + CH), dtype=np.int64)[:, None]
            if power == 3:
                X2 = (w0 + lam * ii + phi[None, :]) % p
                S_ = X1[None, :] + X2
                f = X2 + (S_ >= p) + ((S_ == p - 1) & ((u + X1)[None, :] >= p))
                ok = np.broadcast_to(keep[None, :], f.shape)
            else:
                yy = (y0 + ii * stp) % p
                X1q = (yy + r[None, :] * u) % p
                f = X1q + ((u + X1q) >= p)
                ok = keep[None, :] & ~((X1q == 0) if a_ == 1 else np.zeros_like(X1q, dtype=bool))
            T = a_ * s + ii
            y = top - 1 - T * m - r[None, :]
            ex = rows[a_ * s + i0: a_ * s + i0 + len(ii)].astype(np.int64)
            fu = f[ok]; eu = ex[ok]; yu = y[ok]
            used += fu.size; fam_used += fu.size
            flag[fu] |= 4; flag[eu] |= 16
            if power == 3: extm = (yu < L) | (yu >= 2 * L)
            else: extm = np.ones(yu.shape, dtype=bool)
            flag[fu[extm]] |= 8; flag[eu[extm]] |= 32; used_ext += int(extm.sum())
            mm_ = fu != eu
            nb_ = int(mm_.sum())
            if nb_:
                ys, fs, es = yu[mm_], fu[mm_], eu[mm_]
                for q_ in np.argsort(ys)[:max(0, MAXLIST - mis_total[power])]:
                    MIS.write("%d %d %d %d\n" % (power, ys[q_], fs[q_], es[q_]))
                ymin = int(ys.min())
                if power not in mis_first or ymin < mis_first[power][0]:
                    q_ = int(np.argmin(ys)); mis_first[power] = (ymin, int(fs[q_]), int(es[q_]))
                bad += nb_; mis_total[power] += nb_
        per.append(fam_used)
    del rows
    return dict(used=used, used_exterior=used_ext, mismatches=bad, used_per_part=per)

# ---- step 2/3 for n^2 ----------------------------------------------------------------------------------------------
t0 = time.time()
n2 = n * n
l2 = (n2.bit_length() + k - 1) // k
step('2a_square', t0, len_n2=l2)
t0 = time.time()
d2 = mmap('d2', l2)
assert digits(n2, k, d2) == l2
for lo in range(0, l2, 1 << 24): flag[d2[lo:lo + (1 << 24)]] |= 3     # every square position is exterior
step('2b_square_digits', t0)
t0 = time.time()
cs = compare(2, d2, 2 * E)
del d2; os.remove('d2_%s.u32' % TAG)
step('3_square_formulas_vs_digits', t0, **cs, first_mismatch=mis_first.get(2))

# ---- n^3 = n * n^2, by chunks of n^2 (C digits each), so that no full-size product is ever formed at once ------------
t0 = time.time()
NCH = int(os.environ.get('LT_CHUNKS', '8'))
C = -(-l2 // NCH); Cb = C * k
chunks = [gmpy2.f_mod_2exp(gmpy2.f_div_2exp(n2, jj * Cb), Cb) for jj in range(NCH)]
assert sum(ch << (jj * Cb) for jj, ch in enumerate(chunks[:2])) == gmpy2.f_mod_2exp(n2, 2 * Cb)
del n2
cap = 3 * L + 2
d3 = mmap('d3', cap)
acc = gmpy2.mpz(0)
for jj in range(NCH):
    acc += n * chunks[jj]
    chunks[jj] = None
    if jj < NCH - 1:
        digits(gmpy2.f_mod_2exp(acc, Cb), k, d3, at=jj * C, cnt=C)
        acc = gmpy2.f_div_2exp(acc, Cb)
l3 = (NCH - 1) * C + digits(acc, k, d3, at=(NCH - 1) * C)
del acc, n
assert l3 <= cap
d3 = d3[:l3]
step('2c_cube_and_digits', t0, chunks=NCH, len_n3=l3, len_sum=l2 + l3, in_I_b=(l2 + l3 == b and len_n == L),
     top_digit_nonzero=bool(d3[l3 - 1] != 0))
t0 = time.time()
for lo in range(0, l3, 1 << 24): flag[d3[lo:lo + (1 << 24)]] |= 1
for lo in range(0, L, 1 << 24): flag[d3[lo:min(L, lo + (1 << 24))]] |= 2
for lo in range(2 * L, l3, 1 << 24): flag[d3[lo:lo + (1 << 24)]] |= 2
step('2d_cube_digits', t0)
t0 = time.time()
cc = compare(3, d3, 3 * E)
del d3; os.remove('d3_%s.u32' % TAG)
MIS.close()
step('3_cube_formulas_vs_digits', t0, **cc, first_mismatch=mis_first.get(3))

# ---- step 4: counts ------------------------------------------------------------------------------------------------
t0 = time.time()
def cnt(bit): return int(np.count_nonzero(flag & bit))
D = cnt(1); X = cnt(2); G = cnt(4); Gx = cnt(8); Du = cnt(16); Dux = cnt(32)
extpos = l2 + l3 - L
used = cs['used'] + cc['used']; usedx = cs['used_exterior'] + cc['used_exterior']
step('4_counts', t0, b=b, L=L, D=D, D_over_b=D / b,
     exterior_positions=extpos, exterior_distinct=X, exterior_over_positions=X / extpos, exterior_over_b=X / b,
     used_positions=used, used_over_b=used / b, used_exterior_positions=usedx,
     G_formula_set=G, G_over_b=G / b, G_over_used=G / used,
     Gext_formula_set=Gx, Gext_over_exterior_positions=Gx / extpos, Gext_over_b=Gx / b,
     true_distinct_at_used=Du, true_distinct_at_used_exterior=Dux,
     mismatches_total=mis_total[2] + mis_total[3])
print("total seconds %.1f" % (time.time() - T0))
