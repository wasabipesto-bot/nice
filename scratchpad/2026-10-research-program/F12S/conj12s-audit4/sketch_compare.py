# Task 4: every theorem/def of F12S/sketch/C57.lean against the package's C57 files: statement (text up to the
# first ':=' at top level of the declaration, comments stripped) token for token; proofs not compared.
import re, sys, hashlib
B = sys.argv[1]  # F12S/ directory (contains sketch/ and conj12s/)
def strip(s):
    s = re.sub(r'/-.*?-/', '', s, flags=re.S)
    return re.sub(r'--[^\n]*', '', s)
def toks(s): return re.findall(r'\w+|[^\s\w]', s)
def decls(src):
    s = strip(src); out = {}
    for p in re.split(r'\n(?=(?:theorem|lemma|def|example|structure|abbrev)\s)', '\n' + s):
        m = re.match(r'(theorem|lemma|def|abbrev|structure)\s+([\w.]+)', p)
        if not m: continue
        st = p.split(':=', 1)[0]
        out[m.group(2)] = toks(st)
    return out
sk_path = B + '/sketch/C57.lean'
print('sketch sha256', hashlib.sha256(open(sk_path, 'rb').read()).hexdigest())
sk = decls(open(sk_path).read())
pk = {}
for f in ['Engines', 'Cases37', 'Cases48', 'Final']:
    for k, v in decls(open(B + f'/conj12s/F12S/C57/{f}.lean').read()).items():
        if k in pk: print('DUPLICATE NAME', k)
        pk[k] = (f, v)
bad = 0
for k, v in sk.items():
    if k not in pk: print(f'  {k}: NOT IN PACKAGE'); bad += 1; continue
    same = pk[k][1] == v; bad += not same
    print(f'  {k} ({pk[k][0]}): {"STATEMENT TOKEN-IDENTICAL" if same else "STATEMENT DIFFERENT"}')
print('sketch declarations:', len(sk), ' differing/missing:', bad)
print('package-only declarations:', sorted(k for k in pk if k not in sk))
