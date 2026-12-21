# Referee A, PR 157: statement-level comparison of the contributed generated Lean files with ours.
# Own script; reads files as text only. Run: python3 -I compare.py <workdir>
import sys, os, re, hashlib, difflib

W = sys.argv[1]
C = os.path.join(W, 'contrib')      # copy of contrib/lumen/generated-lean
O = os.path.join(W, 'ours')         # copy of F12S/conj12s/Generated
R = os.path.join(W, 'repo')         # Remaining10.lean, MixedCheck.lean, Sweep.lean, FourThree.lean, MixedRow.lean

def rd(p):
    with open(p, encoding='utf-8') as f:
        return f.read()

def sha(p):
    with open(p, 'rb') as f:
        return hashlib.sha256(f.read()).hexdigest()

print('== 1. manifest')
for line in rd(os.path.join(C, 'SHA256SUMS')).splitlines():
    h, n = line.split()
    got = sha(os.path.join(C, n))
    print(n, 'OK' if got == h else 'MISMATCH ' + got)
orig = {  # printed in mixed-list/reproduce.sh (46339e4, unchanged to 40490d0) and four-three/reproduce.sh (329b662)
    'SweepTable.lean': 'a8bea3aebef13631d89fc0f337a9c41fe29de793860321d6e733b4b5aa7ca09e',
    'MixedLedger.lean': 'e13c0c572d1e4abc86d2942f6cf8c032f4bba2de1084da0206b066ad232062d5',
    'OddCert.lean': '5aba2957a635addbf820bf37124bf27ec2505ea85f0ae2a2cb63a2230c7cfc59',
}
for n, h in orig.items():
    print('original script value', n, 'MATCH' if sha(os.path.join(C, n)) == h else 'DIFFERS')
for line in rd(os.path.join(O, 'SHA256SUMS')).splitlines():
    if line.startswith('#') or not line.strip():
        continue
    h, n = line.split()
    print('ours', n, 'OK' if sha(os.path.join(O, n)) == h else 'MISMATCH')

print('\n== 2. scan of the five contributed files (and our two)')
bad = ['#eval', 'run_cmd', 'IO', 'unsafe', 'initialize', 'implemented_by', 'extern', 'elab', 'macro',
       'syntax', 'native_decide', 'sorry', 'admit', 'axiom', 'opaque', 'decide', 'set_option', 'import', 'open',
       'namespace', 'attribute', 'instance', 'def ', 'abbrev', 'noncomputable', 'private', 'local', 'notation']
for d, names in ((C, ['SweepTable.lean', 'MixedLedger.lean', 'Audit137.lean', 'OddCert.lean', 'Audit139.lean']),
                 (O, ['MixedLedger.lean', 'OddCert.lean'])):
    for n in names:
        t = rd(os.path.join(d, n))
        hits = {}
        for b in bad:
            k = len(re.findall(r'(?<![A-Za-z_.])' + re.escape(b) + r'(?![A-Za-z_])', t)) if b[0].isalpha() and b.strip().isalnum() else t.count(b)
            if k:
                hits[b] = k
        print(os.path.basename(d), n, hits)
        for l in t.splitlines():
            s = l.strip()
            if s.startswith(('import', 'open', 'namespace', 'set_option', '#print', 'end ')) or s.startswith('/-'):
                pass
        dl = sorted(set(l.strip() for l in t.splitlines()
                        if l.strip().startswith(('import', 'open', 'namespace', 'set_option', '#print', 'end '))))
        print('   header/footer lines:', [x for x in dl if not x.startswith('#print')][:12],
              '#print count', sum(1 for l in t.splitlines() if l.strip().startswith('#print')))

print('\n== 3. MixedLedger: bases, digits, lists')
TUP = re.compile(r'\((-?\d+), (-?\d+), (-?\d+), (-?\d+)\)')
def ledger(t):
    G = {}
    for mm in re.finditer(r'theorem g(\d+)_(\d+) : Good (\d+) (\d+) := by\n(.*?)\n\n', t, re.S):
        i, j, i2, j2, body = mm.groups()
        assert (i, j) == (i2, j2), (i, j, i2, j2)
        digs = []
        for dm in re.finditer(r'if d = (-?\d+) then \[(.*?)\] else', body):
            digs.append((int(dm.group(1)), [tuple(map(int, x)) for x in TUP.findall(dm.group(2))]))
        tail = body.strip().splitlines()[-2:]
        G[(int(i), int(j))] = (digs, [x.strip() for x in tail])
    Rr = {}
    for mm in re.finditer(r'theorem r(\d+) \(j : ℕ\) \(hj : 3 ≤ j\)\n\s*\(hl : 16000000 < 2\^(\d+)\*3\^j\) \(hu : 2\^(\d+)\*3\^j < 10\^16\) : Good (\d+) j := by\n(.*?)\n\n', t, re.S):
        i = int(mm.group(1))
        assert mm.group(2) == mm.group(3) == mm.group(4) == str(i)
        body = mm.group(5)
        sp = re.search(r'span \(lo := (\d+)\) \(hi := (\d+)\)', body)
        refs = [tuple(map(int, x)) for x in re.findall(r'exact g(\d+)_(\d+)', body)]
        Rr[i] = ((int(sp.group(1)), int(sp.group(2))), refs)
    return G, Rr

def skeleton(t):
    out = []
    for l in t.splitlines():
        if l.startswith('/-') or l.startswith('set_option'):
            continue
        out.append(re.sub(r'\[\(.*?\)\]', '[LIST]', l))
    return out

tc = rd(os.path.join(C, 'MixedLedger.lean')); to = rd(os.path.join(O, 'MixedLedger.lean'))
Gc, Rc = ledger(tc); Go, Ro = ledger(to)
exp = sorted((i, j) for i in range(3, 60) for j in range(3, 40) if 16000000 < 2**i * 3**j < 10**16)
print('expected bases (i,j>=3, 16e6 < 2^i 3^j < 1e16):', len(exp))
print('contrib g-theorems', len(Gc), 'ours', len(Go), 'same set', set(Gc) == set(Go), 'equal expected', sorted(Gc) == exp)
print('decide +kernel: contrib', tc.count('decide +kernel'), 'ours', to.count('decide +kernel'))
def offsets(i):
    return [2, -2, 3, -3, 4, -4] if i == 3 else [2, -2, 3, -3]
probs = 0; nwit = [0, 0]; samew = 0; tot = 0
for key in exp:
    i, j = key; m = 2**i * 3**j
    for nm, G in (('contrib', Gc), ('ours', Go)):
        digs, tail = G[key]
        if [d for d, _ in digs] != offsets(i):
            probs += 1; print('digit list differs from offsets', nm, key, [d for d, _ in digs])
        if tail[-1] != 'decide +kernel' or not tail[0].startswith('[]) ?_'):
            probs += 1; print('tail', nm, key, tail)
        for d, L in digs:
            if len(L) != 7:
                probs += 1; print('length', nm, key, d, len(L))
            for r, w in enumerate(L):
                x = (m // 6) * r + d
                live = 0 < x < m
                if live and w == (0, 0, 0, 0):
                    probs += 1; print('zero witness at a live candidate', nm, key, d, r)
                if not live and w != (0, 0, 0, 0):
                    probs += 1; print('nonzero witness at a dead candidate', nm, key, d, r)
                if live:
                    nwit[nm == 'ours'] += 1
    dc = dict(Gc[key][0]); do = dict(Go[key][0])
    for d in offsets(i):
        for r in range(7):
            tot += 1
            samew += dc[d][r] == do[d][r]
print('structural problems:', probs, '; live candidates contrib', nwit[0], 'ours', nwit[1],
      '; witness tuples identical in', samew, 'of', tot, 'slots (incl. placeholders)')
print('r-theorems contrib', sorted(Rc), '\n  same as ours', Rc == Ro)
for i, ((lo, hi), refs) in sorted(Rc.items()):
    js = [j for (a, j) in exp if a == i]
    ok = refs == [(i, j) for j in range(lo, hi + 1)] and js == list(range(lo, hi + 1))
    # span hypotheses: lo = 3 or 2^i 3^(lo-1) <= 16e6; 10^16 <= 2^i 3^(hi+1)
    hyp = (lo == 3 or 2**i * 3**(lo - 1) <= 16000000) and 10**16 <= 2**i * 3**(hi + 1)
    if not (ok and hyp):
        print('r', i, 'PROBLEM', lo, hi, js[:1], js[-1:], ok, hyp)
print('all r-theorems: refs = g_i_lo..g_i_hi = expected j-range, span hypotheses true:',
      all(Rc[i][1] == [(i, j) for j in range(Rc[i][0][0], Rc[i][0][1] + 1)] for i in Rc))
fin_c = tc[tc.index('theorem finite'):]; fin_o = to[to.index('theorem finite'):]
print('theorem finite text identical:', fin_c == fin_o)
print(fin_c[:400])
sc, so = skeleton(tc), skeleton(to)
print('skeletons equal as line lists:', sc == so, len(sc), len(so))
sm = difflib.SequenceMatcher(None, sc, so, autojunk=False)
dd = [op for op in sm.get_opcodes() if op[0] != 'equal']
dd = [str(op) + ' ' + repr(sc[op[1]:op[2]][:3]) + ' -> ' + repr(so[op[3]:op[4]][:3]) for op in dd]
print('skeleton (lists replaced, comment + set_option dropped) diff lines:', len(dd))
print('\n'.join(dd[:40]))
print('set_option lines contrib', [l for l in tc.splitlines() if l.startswith('set_option')],
      'ours', [l for l in to.splitlines() if l.startswith('set_option')])

print('\n== 4. OddCert statements')
def thms(t):
    return [re.sub(r'\s+', ' ', x) for x in re.findall(r'(theorem \w+ .*?:= by)', t, re.S)]
oc, oo = thms(rd(os.path.join(C, 'OddCert.lean'))), thms(rd(os.path.join(O, 'OddCert.lean')))
for x in oc:
    print('  C', x)
print('statements identical (whitespace-normalised):', oc == oo)
for nm, d in (('contrib', C), ('ours', O)):
    t = rd(os.path.join(d, 'OddCert.lean'))
    print(nm, 'header:', [l for l in t.splitlines()[:8] if l and not l.startswith('/-') and not l.startswith('   ')])
ft = rd(os.path.join(R, 'FourThree.lean'))
print('FourThree uses:', re.findall(r'convert (r\d[np]) t ht\' using 2', ft))
# the six digits these certify: m = 972+1944t = 1944(t+1/2)... candidate m/6*r + d with r in {1,3,5}, d = +-3
for x in oc:
    mm = re.search(r'Seven.hit \((\d+) \+ (\d+)\*t\) \((\d+) \+ (\d+)\*t\)', x)
    a, b, c, e = map(int, mm.groups())
    # m/6 = 162 + 324 t exactly; r = e/324; d = c - 162 r
    r = e // 324
    print('  ', x.split()[1], 'm =', a, '+', b, 't; x = m/6*%d %+d' % (r, c - 162 * r), 'check', e == 324 * r and a == 972 and b == 1944)

print('\n== 5. SweepTable witnesses against Sweep.room (exact integers, Lean Int.emod)')
def emod(a, n):
    return a % n  # Python % with positive n = Lean Int.emod
def delta4(t, r, s, l, u, p):
    return emod(18*r*p + 4*r**3*t + s*(r*r + l*u) - l*(24*r*r*t + 4*r*s) + 18, 36) - 18
def target(r, l, a):
    return emod(100*l*r*r + 36*a, 3600)
def room(t, r, s, l, u, p, a):
    T = target(r, l, a); D = delta4(t, r, s, l, u, p)
    return (0 <= u <= 10 and p in (0, 1) and 1 <= a <= 89 and 216 <= 36*a <= 3240-216 and
            216 <= T <= 3600-216 and 216 <= T + 900*D <= 3600-216)
st = rd(os.path.join(C, 'SweepTable.lean'))
wits = [tuple(map(int, x)) for x in re.findall(r'exact ⟨(\d+),(\d+),(\d+),by decide \+kernel⟩', st)]
cases = [(v, r, s, l) for v in range(9) for r in (1, 3, 5) for s in (1, -1) for l in (1, -1)]
print('witnesses', len(wits), 'cases', len(cases))
fails = [(c, w) for c, w in zip(cases, wits) if not room(c[0], c[1], c[2], c[3], *w)]
print('room fails under the case order v,r,s,l:', fails)
print('statement:', re.sub(r'\s+', ' ', re.search(r'(theorem table .*?:= by)', st, re.S).group(1)))

print('\n== 6. Audits against Remaining10')
rem = rd(os.path.join(R, 'Remaining10.lean'))
body = rem[rem.index('structure Remaining10 : Prop where'):rem.index('theorem remaining9_of_remaining10')]
fields = {}; cur = None
for l in body.splitlines()[1:]:
    m = re.match(r'  (\w+) : (.*)', l)
    if m and not l.startswith('  /--'):
        cur = m.group(1); fields[cur] = [l]
    elif l.startswith('  /--') or not l.strip():
        cur = None
    elif cur and l.startswith('    '):
        fields[cur].append(l)
    elif cur and not l.startswith('  /--'):
        cur = None
print('Remaining10 fields:', len(fields))
for n, struct, tgt in (('Audit137.lean', 'Six137', ['c12_46r', 'c12_45r']), ('Audit139.lean', 'Six139', ['c12_38'])):
    a = rd(os.path.join(C, n)).splitlines()
    i0 = a.index('structure %s : Prop where' % struct)
    i1 = [k for k, l in enumerate(a) if l.startswith('structure Target')][0]
    i2 = [k for k, l in enumerate(a) if l.startswith('theorem audit')][0]
    six = a[i0 + 1:i1]; target_ = a[i1 + 1:i2]
    want6 = sum((fields[k] for k in ['c12_64', 'c12_65b', 'c12_67', 'c12_68', 'c12_69', 'c12_63i']), [])
    wantT = sum((fields[k] for k in tgt), [])
    print(n, 'six fields verbatim =', six == want6, '; target fields verbatim (complete fields) =', target_ == wantT,
          '; lines', len(six), len(want6), len(target_), len(wantT))
    print('   rest:', a[:i0], a[i2:])

print('\n== 3b. MixedLedger declaration blocks (lists replaced) compared as multisets, order ignored')
def blocks(sk):
    return [b for b in '\n'.join(sk).split('\n\n') if b.strip()]
bc, bo = blocks(sc), blocks(so)
print('blocks contrib', len(bc), 'ours', len(bo), 'same multiset:', sorted(bc) == sorted(bo))
print('names in order differ at first index:', next((k for k, (x, y) in enumerate(zip(
    [re.search(r'theorem (\w+)', b).group(1) if 'theorem' in b else b[:20] for b in bc],
    [re.search(r'theorem (\w+)', b).group(1) if 'theorem' in b else b[:20] for b in bo])) if x != y), None))
print('ours order sample:', [re.search(r'theorem (\w+)', b).group(1) for b in bo if 'theorem' in b][17:22],
      'contrib:', [re.search(r'theorem (\w+)', b).group(1) for b in bc if 'theorem' in b][17:22])
from collections import Counter
cc, co = Counter(bc), Counter(bo)
for b in (cc - co):
    print('ONLY CONTRIB:\n' + b[:600])
for b in (co - cc):
    print('ONLY OURS:\n' + b[:600])
nz = lambda b: re.sub(r',\s+', ',', b)
print('after removing spaces after commas: same multiset of blocks:', Counter(map(nz, bc)) == Counter(map(nz, bo)))
