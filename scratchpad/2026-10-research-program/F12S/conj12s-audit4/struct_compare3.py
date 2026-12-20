# Task 2 (syntactic): Remaining3's 24 fields vs Remaining2's, token for token after stripping comments; the
# assignments of in59 and toRemaining2.
import re, sys
B = sys.argv[1]  # conj12s/ directory
def strip(s):
    s = re.sub(r'/-.*?-/', '', s, flags=re.S)
    s = re.sub(r'--[^\n]*', '', s)
    return s
def toks(s): return re.findall(r'\w+|[^\s\w]', s, flags=re.U)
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
r2, r2o = fields(open(B + '/F12S/Remaining2.lean').read(), 'Remaining2')
r3, r3o = fields(open(B + '/F12S/Remaining3.lean').read(), 'Remaining3')
i59, o59 = fields(open(B + '/F12S/Next/Fields.lean').read(), 'In59')
print('Remaining2 fields:', len(r2o)); print('Remaining3 fields:', len(r3o), r3o)
disc = ['c12_0', 'c12_56', 'c12_57']
print('Remaining3 has a discharged field:', [f for f in disc if f in r3])
exp = [f for f in r2o if f not in disc]
print('Remaining3 order == Remaining2 order minus discharged:', r3o == exp)
bad = 0
for f in r3o:
    same = f in r2 and r3[f] == r2[f]; bad += not same
    print(f'  {f}: {"TOKEN-IDENTICAL to Remaining2" if same else "DIFFERENT"}')
print('differing:', bad, ' missing:', [f for f in exp if f not in r3])
s = strip(open(B + '/F12S/Remaining3.lean').read())
for thm, target, keys in [('in59', 'In59', o59), ('toRemaining2', 'Remaining2', r2o)]:
    m = re.search(r'theorem ' + thm + r' \(R : Remaining3\) : ' + target + r' where\n(.*?)\n\n', s, re.S)
    assign = {}
    for line in m.group(1).split('\n'):
        if line.strip():
            k, v = line.split(':=', 1); k = k.strip()
            if k in assign: print('  DUPLICATE', k)
            assign[k] = ' '.join(v.split())
    special = {'c12_0': 'F12S.Next.c12_0_holds', 'c12_56': 'F12S.Next.C56.c12_56_holds', 'c12_57': 'F12S.C57.c12_57_holds'}
    ok = True
    for k in keys:
        want = special.get(k, 'R.' + k)
        if assign.get(k) != want: ok = False; print(f'  {thm}.{k}: {assign.get(k)!r} != {want!r}')
    extra = [k for k in assign if k not in keys]
    print(f'{thm}: {len(assign)} assignments, all as expected: {ok and not extra}, extra: {extra}')
m = re.search(r'theorem conj12_of_remaining3[^\n]*', s); print(m.group(0))
