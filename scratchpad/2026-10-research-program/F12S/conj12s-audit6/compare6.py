"""Auditor's script (C43 / Remaining6 audit). Comments stripped, then token-by-token comparisons:
 (A) Remaining6's 27 fields against Remaining5's fields (names, order, types);
     toRemaining5 / in55 assignments: bare projections except the discharged theorems;
 (B) every declaration of the sketch F12S/sketch/C43.lean (statement up to `:=`) against the package's
     F12S/C43/*.lean: token-identical? and the list of declarations new in the package;
 (C) the scan of the new files for forbidden / suspicious words.
Usage: python3 -I compare6.py <conj12s dir> <sketch file>"""
import re, sys, os, glob

PKG, SKETCH = sys.argv[1], sys.argv[2]

def strip_comments(s):
    out, i, depth = [], 0, 0
    while i < len(s):
        if s.startswith('/-', i):
            depth += 1; i += 2; continue
        if depth and s.startswith('-/', i):
            depth -= 1; i += 2; continue
        if depth:
            i += 1; continue
        if s.startswith('--', i):
            j = s.find('\n', i); i = len(s) if j < 0 else j; continue
        out.append(s[i]); i += 1
    return ''.join(out)

TOK = re.compile(r"[A-Za-z_Ͱ-Ͽ₀-₟][A-Za-z0-9_'.Ͱ-Ͽ₀-₟!?]*|\d+|:=|\S")
def toks(s): return TOK.findall(s)

def struct_fields(src, name):
    s = strip_comments(src)
    m = re.search(r'structure\s+' + name + r'\s*:\s*Prop\s+where\n(.*?)(?=\nnamespace|\nend|\ntheorem|\Z)', s, re.S)
    body = m.group(1)
    fields, cur = [], None
    for line in body.split('\n'):
        mm = re.match(r'  (\w+)\s*:(.*)', line)
        if mm:
            cur = [mm.group(1), mm.group(2)]; fields.append(cur)
        elif cur is not None and line.strip():
            cur[1] += ' ' + line.strip()
    return [(n, toks(t)) for n, t in fields]

def assigns(src, thm):
    s = strip_comments(src)
    m = re.search(r'theorem\s+' + thm + r'\b.*?where\n(.*?)(?=\n\S|\Z)', s, re.S)
    return [tuple(x.strip() for x in l.split(':=', 1)) for l in m.group(1).split('\n') if ':=' in l]

r5 = open(os.path.join(PKG, 'F12S/Remaining5.lean')).read()
r6 = open(os.path.join(PKG, 'F12S/Remaining6.lean')).read()
f5, f6 = struct_fields(r5, 'Remaining5'), struct_fields(r6, 'Remaining6')
print('(A) Remaining5 fields:', len(f5), ' Remaining6 fields:', len(f6))
n5 = [n for n, _ in f5]; n6 = [n for n, _ in f6]
print('    Remaining6 names = Remaining5 names minus c12_43L0, same order:', n6 == [n for n in n5 if n != 'c12_43L0'])
d5 = dict(f5)
bad = [n for n, t in f6 if d5.get(n) != t]
print('    fields whose tokens differ:', bad if bad else 'none')
print('    Remaining6 fields:', ', '.join(n6))
for thm, want_n, special in [('toRemaining5', n5, {'c12_43L0': 'F12S.C43.c12_43L0_holds'}),
                             ('in55', ['c12_43L0', 'c12_39', 'c12_45', 'c12_55n', 'c12_55f', 'c12_55s'],
                              {'c12_43L0': 'F12S.C43.c12_43L0_holds', 'c12_55n': 'F12S.C55.N.c12_55n_holds'})]:
    a = assigns(r6, thm)
    names = [x for x, _ in a]
    okn = names == want_n
    oddities = [(x, y) for x, y in a if y != special.get(x, 'R.' + x)]
    print(f'    {thm}: {len(a)} assignments; names in structure order: {okn}; not as expected: {oddities or "none"}')
    print(f'      special: {[(x, y) for x, y in a if x in special]}')

# (B) sketch against package
def decls(src):
    s = strip_comments(src)
    res = {}
    for m in re.finditer(r'(?m)^(theorem|def|abbrev|lemma)\s+(\S+)(.*?)(?=^\S|\Z)', s, re.S):
        kind, name, rest = m.group(1), m.group(2), m.group(3)
        stmt = rest.split(':=', 1)[0] if kind in ('theorem', 'lemma') else rest.split(':= by', 1)[0]
        if kind in ('def', 'abbrev'):
            stmt = rest  # whole definition body
        res[name] = (kind, toks(stmt))
    return res

sk = decls(open(SKETCH).read())
pk = {}
for f in sorted(glob.glob(os.path.join(PKG, 'F12S/C43/*.lean'))):
    for k, v in decls(open(f).read()).items():
        if k in pk: print('    DUPLICATE declaration', k, f)
        pk[k] = (v[0], v[1], os.path.basename(f))
print('\n(B) sketch declarations:', len(sk))
same = 0
for n, (k, t) in sk.items():
    if n not in pk: print('    MISSING in package:', n); continue
    if k in ('theorem', 'lemma'):
        eq = pk[n][1] == t
    else:
        eq = pk[n][1] == t
    print(f'    {n:18s} {k:8s} {pk[n][2]:15s} token-identical: {eq}')
    same += eq
print('    identical:', same, 'of', len(sk))
print('    new declarations in the package:', ', '.join(sorted(n for n in pk if n not in sk)))

# (C) scan
words = ['sorry', 'admit', 'axiom', 'native_decide', 'opaque', 'implemented_by', 'unsafe', 'extern', 'elab',
         'macro', 'syntax', 'run_cmd', 'initialize', 'instance', 'notation', 'attribute', 'local', 'partial',
         'private', 'set_option', 'autoImplicit', 'decide', 'csimp', 'noncomputable']
files = sorted(glob.glob(os.path.join(PKG, 'F12S/C43/*.lean'))) + [os.path.join(PKG, x) for x in
         ['F12S/Remaining6.lean', 'CheckC43.lean', 'CheckL0C.lean', 'CheckAll.lean']]
print('\n(C) scan (raw text, comments included; then the same words outside comments):')
for f in files:
    raw = open(f).read()
    code = strip_comments(raw)
    for w in words:
        rx = re.compile(r'(?<![A-Za-z_])' + w + r'(?![A-Za-z_])')
        hr = [i + 1 for i, l in enumerate(raw.split('\n')) if rx.search(l)]
        hc = len(rx.findall(code))
        if hr:
            print(f'    {os.path.relpath(f, PKG)}: {w}: lines {hr}; occurrences outside comments: {hc}')
