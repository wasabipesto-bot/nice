# Task 3: compare the fields of `Remaining` (Remaining.lean) with those of `Inputs` (Inputs.lean), token for token
# after stripping comments; check that toInputs assigns bare projections R.<f> to every kept field and exactly
# propV_holds / C70.c12_70_holds to the two discharged ones.
import re, sys
base = sys.argv[1]
def strip(s):
    s = re.sub(r'/-.*?-/', '', s, flags=re.S)
    s = re.sub(r'--[^\n]*', '', s)
    return s
def fields(src, struct):
    s = strip(src)
    m = re.search(r'structure ' + struct + r' : Prop where\n(.*?)(?=\n(?:theorem|end|def|structure)\s)', s, re.S)
    body = m.group(1)
    out = {}; order = []
    for blk in re.split(r'\n(?=  [A-Za-z_][A-Za-z_0-9]* :)', '\n' + body):
        blk = blk.strip()
        if not blk: continue
        name, ty = blk.split(' :', 1)
        out[name.strip()] = ' '.join(ty.split()); order.append(name.strip())
    return out, order
inp, io = fields(open(base + '/F12S/Inputs.lean').read(), 'Inputs')
rem, ro = fields(open(base + '/F12S/Remaining.lean').read(), 'Remaining')
print('Inputs fields:', len(io), io)
print('Remaining fields:', len(ro), ro)
print('dropped:', [f for f in io if f not in rem])
print('extra in Remaining:', [f for f in ro if f not in inp])
print('order preserved:', [f for f in io if f in rem] == ro)
bad = 0
for f in ro:
    same = rem[f] == inp.get(f)
    bad += not same
    print(f'{f}: {"IDENTICAL" if same else "DIFFERENT"}')
    if not same: print('  Inputs   :', inp.get(f)); print('  Remaining:', rem[f])
print('fields differing:', bad)
# toInputs
s = strip(open(base + '/F12S/Remaining.lean').read())
m = re.search(r'theorem Remaining\.toInputs \(R : Remaining\) : Inputs where\n(.*?)\n\n', s, re.S)
assign = {}
for line in m.group(1).split('\n'):
    if not line.strip(): continue
    k, v = line.split(':=', 1); assign[k.strip()] = v.strip()
print('toInputs assignments:', len(assign))
ok = True
for f in io:
    v = assign.get(f)
    if f == 'propV': want = 'propV_holds'
    elif f == 'c12_70': want = 'C70.c12_70_holds'
    else: want = 'R.' + f
    good = v == want; ok &= good
    print(f'  {f} := {v}  {"OK" if good else "UNEXPECTED (want " + want + ")"}')
print('toInputs all bare projections / exact theorems:', ok, '; extra keys:', [k for k in assign if k not in io])
m2 = re.search(r'theorem conj12_of_remaining.*', s)
print('conj12_of_remaining line:', m2.group(0))
