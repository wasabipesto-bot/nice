"""Enumerate script-E (PROOF.md section 5, as repaired) for M in [25000, X] with my own sieve, and classify each
element by the lemma of PROOF2.md that kills it:
  T-composite : Q composite, D = least prime of Q, H = M/D  (Lemma T hypotheses checked explicitly)
  T-prime2e   : Q prime, e >= 3, D = Q, H = 2^e           (hypotheses checked)
  core-cert   : e = 1, Q = P prime, 12500 <= P < 200000     (Lemmas Omega, R with cert.py)
  core-B      : e = 1, Q = P prime, P >= 200000             (Lemmas Omega, R with Lemma B)
  NONE        : anything else (would be an ERROR)
Usage: classE.py X"""
import sys, math
X = int(sys.argv[1])
spf = list(range(X + 1))
i = 2
while i * i <= X:
    if spf[i] == i:
        for j in range(i * i, X + 1, i):
            if spf[j] == j:
                spf[j] = i
    i += 1


def fac(n):
    f = {}
    while n > 1:
        q = spf[n]; f[q] = f.get(q, 0) + 1; n //= q
    return f


def lemmaT_ok(M, D, H):
    return M >= 1000 and D % 2 == 1 and D >= 23 and H % 2 == 0 and H >= 32 and math.gcd(D, H) == 1 and D * H == M


cnt = {}
minH = {}
ex = []
for M in range(25000, X + 1):
    e = (M & -M).bit_length() - 1
    Q = M >> e
    if e % 2 == 0:
        continue
    rt = math.sqrt(M) / 8
    f = fac(Q)
    if not f or not all(q > rt and k == 1 for q, k in f.items()):
        continue
    if not any(q % 3 == 1 for q in f):
        continue
    if e >= 3 and not (2 ** e > rt):
        continue
    # M in script-E
    if len(f) >= 2:
        D = min(f); H = M // D
        cls = "T-composite" if lemmaT_ok(M, D, H) else "NONE"
        key = (cls, e, len(f))
    elif e >= 3:
        D = Q; H = 2 ** e
        cls = "T-prime2e" if lemmaT_ok(M, D, H) else "NONE"
        key = (cls, e, 1)
    else:
        P = Q
        cls = "core-cert" if 12500 <= P < 200000 else ("core-B" if P >= 200000 else "NONE")
        key = (cls, 1, 1)
    cnt[key] = cnt.get(key, 0) + 1
    if cls.startswith("T"):
        minH[cls] = min(minH.get(cls, 10 ** 18), H)
        minD = min(f)
        minH[cls + "-D"] = min(minH.get(cls + "-D", 10 ** 18), minD)
    if cls == "NONE" and len(ex) < 20:
        ex.append((M, e, f))
tot = sum(cnt.values())
print("script-E on [25000, %d]: %d elements" % (X, tot))
for k in sorted(cnt):
    print("  %-12s v2=%-2d omega(Q)=%d : %d" % (k[0], k[1], k[2], cnt[k]))
print("  min H and min D used by Lemma T:", minH)
print("  NONE examples:", ex)
