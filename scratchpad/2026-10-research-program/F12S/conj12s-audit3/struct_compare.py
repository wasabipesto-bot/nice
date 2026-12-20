# Tasks 2 and 3 (syntactic): (a) Defs.lean + Fields.lean vs F12S/sketch/Next.lean, token for token after stripping
# comments, for every def and structure; (b) Remaining2's fields vs Remaining (kept) and In59/In63 (new); (c) the
# assignments of rows/in59/in63/toRemaining; (d) no field c12_59/c12_63 in Remaining2.
import re, sys
B = sys.argv[1]  # F12S/ directory
def strip(s):
    s = re.sub(r'/-.*?-/', '', s, flags=re.S)
    s = re.sub(r'--[^\n]*', '', s)
    return s
def toks(s): return re.findall(r'\w+|[^\s\w]', s, flags=re.U)
def blocks(src):
    """top-level declarations: name -> token list (whole declaration text after stripping comments)"""
    s = strip(src); out = {}
    parts = re.split(r'\n(?=(?:def|structure|theorem|lemma|abbrev|instance|noncomputable def)\s)', '\n' + s)
    for p in parts:
        m = re.match(r'(def|structure|theorem|lemma|abbrev)\s+([\w.]+)', p)
        if not m: continue
        body = re.split(r'\n(?:end|namespace|open|/)\b', p)[0]
        out[m.group(2)] = (m.group(1), body)
    return out
def fields(src, struct):
    s = strip(src)
    m = re.search(r'structure ' + struct + r' : Prop where\n(.*?)(?=\n(?:theorem|end|def|structure|namespace)\s|\Z)', s, re.S)
    out = {}; order = []
    for blk in re.split(r'\n(?=  [A-Za-z_][A-Za-z_0-9]* :)', '\n' + m.group(1)):
        blk = blk.strip()
        if not blk: continue
        name, ty = blk.split(' :', 1)
        out[name.strip()] = toks(ty); order.append(name.strip())
    return out, order
sk = blocks(open(B + '/../sketch/Next.lean').read())
pk = {}
for f in ['Next/Defs.lean', 'Next/Fields.lean']:
    for k, v in blocks(open(B + '/F12S/' + f).read()).items(): pk[k] = (f, v)
print('== (a) Defs/Fields vs sketch')
bad = 0
for k, (f, (kind, body)) in pk.items():
    same = k in sk and toks(sk[k][1]) == toks(body)
    bad += not same
    print(f'  {kind} {k} ({f}): {"TOKEN-IDENTICAL" if same else "DIFFERENT"}')
print('  sketch defs/structures not in package:', [k for k, v in sk.items() if v[0] in ('def', 'structure') and k not in pk])
print('  differing:', bad)
# also: the statements of the sketch's theorems vs the package's proved lemmas (statement = text up to ':= by')
print('== (a2) theorem statements: sketch vs Assembly59/Shapes59/Assembly63')
pt = {}
for f in ['Next/Shapes59.lean', 'Next/Assembly59.lean', 'Next/Assembly63.lean']:
    for k, v in blocks(open(B + '/F12S/' + f).read()).items(): pt[k] = (f, v)
for k, (kind, body) in sk.items():
    if kind != 'theorem': continue
    st = lambda b: toks(re.split(r':=', b, 1)[0])
    if k not in pt: print(f'  {k}: NOT IN PACKAGE'); continue
    print(f'  {k} ({pt[k][0]}): {"STATEMENT TOKEN-IDENTICAL" if st(body) == st(pt[k][1][1]) else "STATEMENT DIFFERENT"}')
fsrc = open(B + '/F12S/Next/Fields.lean').read()
i59, o59 = fields(fsrc, 'In59'); i63, o63 = fields(fsrc, 'In63'); rws, orw = fields(fsrc, 'Rows')
rem, ro = fields(open(B + '/F12S/Remaining.lean').read(), 'Remaining')
r2, r2o = fields(open(B + '/F12S/Remaining2.lean').read(), 'Remaining2')
print('== (b) Remaining2 fields:', len(r2o), r2o)
print('  has c12_59:', 'c12_59' in r2, ' has c12_63:', 'c12_63' in r2)
kept = [f for f in ro if f not in ('c12_59', 'c12_63')]
print('  kept from Remaining (15 expected):', len(kept))
bad = 0
for f in r2o:
    if f in kept: ref, src = rem[f], 'Remaining'
    elif f in i59: ref, src = i59[f], 'In59'
    elif f in i63: ref, src = i63[f], 'In63'
    else: print('  UNKNOWN FIELD', f); bad += 1; continue
    same = r2[f] == ref; bad += not same
    print(f'  {f}: {"IDENTICAL to " + src if same else "DIFFERENT from " + src}')
print('  missing:', [f for f in kept + o59 + o63 if f not in r2])
for f in orw:
    print(f'  Rows.{f} vs Remaining.{f}: {"IDENTICAL" if rws[f] == rem[f] else "DIFFERENT"}')
print('  differing:', bad)
print('== (c) assignments')
s = strip(open(B + '/F12S/Remaining2.lean').read())
for thm, target, special in [('rows', 'Rows', {}), ('in59', 'In59', {}), ('in63', 'In63', {}),
        ('toRemaining', 'Remaining', {'c12_59': 'c12_59_holds R.rows R.in59', 'c12_63': 'c12_63_holds R.rows R.in59 R.in63'})]:
    m = re.search(r'theorem ' + thm + r' \(R : Remaining2\) : ' + target + r' where\n(.*?)\n\n', s, re.S)
    assign = {}
    for line in m.group(1).split('\n'):
        if line.strip(): k, v = line.split(':=', 1); assign[k.strip()] = ' '.join(v.split())
    want = {'Rows': orw, 'In59': o59, 'In63': o63, 'Remaining': ro}[target]
    ok = set(assign) == set(want)
    for f in want:
        w = special.get(f, 'R.' + f); good = assign.get(f) == w; ok &= good
        if not good: print(f'  {thm}.{f} := {assign.get(f)}  UNEXPECTED (want {w})')
    print(f'  {thm}: {len(assign)} assignments, all as expected: {ok}')
m = re.search(r'theorem conj12_of_remaining2.*', s); print('  ', m.group(0))
