"""Auditor's token comparison (C55 audit). Strips comments, tokenizes, compares structure fields, `where`
assignments and declaration statements. Usage: python3 -I struct_compare5.py <pkgdir> <sketch C55.lean>"""
import re, sys

PKG, SKETCH = sys.argv[1], sys.argv[2]


def strip(src):
    out, i, depth = [], 0, 0
    while i < len(src):
        if src.startswith('/-', i):
            depth += 1; i += 2; continue
        if depth and src.startswith('-/', i):
            depth -= 1; i += 2; continue
        if depth:
            i += 1; continue
        if src.startswith('--', i):
            j = src.find('\n', i); i = len(src) if j < 0 else j; continue
        out.append(src[i]); i += 1
    return ''.join(out)


TOK = re.compile(r":=|[A-Za-z_Ͱ-Ͽᴀ-ᶿ][A-Za-z0-9_'.Ͱ-Ͽ₀-₟!?]*|\d+|\S")


def toks(s):
    return TOK.findall(s)


def read(p):
    with open(p, encoding='utf-8') as f:
        return strip(f.read())


def block(src, header):
    """lines of the block starting at the line `header` up to the next line at column 0"""
    lines = src.split('\n')
    for k, l in enumerate(lines):
        if l.startswith(header):
            out = [l]
            for l2 in lines[k + 1:]:
                if l2 and not l2[0].isspace():
                    break
                out.append(l2)
            return out
    raise SystemExit('missing ' + header)


def fields(src, header):
    """ordered dict name -> token list from a `structure ... where` or `theorem ... where` block"""
    res, cur = {}, None
    for l in block(src, header)[1:]:
        m = re.match(r'^  ([A-Za-z0-9_]+) :(=)? ?(.*)$', l)
        if m:
            cur = m.group(1)
            if cur in res:
                raise SystemExit('duplicate ' + cur)
            res[cur] = toks(m.group(3))
        elif l.strip() and cur:
            res[cur] += toks(l)
    return res


def decl(src, header):
    """statement tokens of a declaration up to `:=` (top level) for theorem/abbrev/def/structure"""
    text = '\n'.join(block(src, header))
    return toks(text)


ok = True


def check(cond, msg):
    global ok
    print(('OK   ' if cond else 'FAIL ') + msg)
    ok &= bool(cond)


R3 = read(f'{PKG}/F12S/Remaining3.lean')
R4 = read(f'{PKG}/F12S/Remaining4.lean')
R5 = read(f'{PKG}/F12S/Remaining5.lean')
D = read(f'{PKG}/F12S/C55/Defs.lean')
FI = read(f'{PKG}/F12S/Next/Fields.lean')
SK = read(SKETCH)
AS = read(f'{PKG}/F12S/C55/Assembly.lean')
CN = read(f'{PKG}/F12S/C55/C55n.lean')

f3 = fields(R3, 'structure Remaining3')
f4 = fields(R4, 'structure Remaining4')
f5 = fields(R5, 'structure Remaining5')
f55 = fields(D, 'structure In55')
f63 = fields(FI, 'structure In63')
fs55 = fields(SK, 'structure In55')

print('Remaining3 fields', len(f3)); print('Remaining4 fields', len(f4)); print('Remaining5 fields', len(f5))
print('Remaining5 field list:', ' '.join(f5))
check('c12_55' not in f4, 'Remaining4 has no field c12_55')
check('c12_55n' not in f5 and 'c12_55' not in f5, 'Remaining5 has no field c12_55n (nor c12_55)')
exp4 = [k for k in f3 if k != 'c12_55'] + list(f55)
check(list(f4) == exp4, 'Remaining4 field order = Remaining3 minus c12_55, then In55 (%d)' % len(exp4))
for k in f4:
    src = f3.get(k, f55.get(k))
    check(f4[k] == src, f'Remaining4.{k} token-identical to its source ({"Remaining3" if k in f3 else "In55"})')
exp5 = [k for k in f4 if k != 'c12_55n']
check(list(f5) == exp5, 'Remaining5 field order = Remaining4 minus c12_55n (%d)' % len(exp5))
for k in f5:
    check(f5[k] == f4[k], f'Remaining5.{k} token-identical to Remaining4.{k}')
# In55 vs sketch
check(list(f55) == list(fs55), 'In55 field list = sketch')
for k in f55:
    check(f55[k] == fs55[k], f'In55.{k} token-identical to sketch')
# F62 / F63i vs In63 fields
for ab, fld in (('abbrev F62', 'c12_62'), ('abbrev F63i', 'c12_63i')):
    t = decl(D, ab)
    body = t[t.index(':=') + 1:]
    check(body == f63[fld], f'{ab} body token-identical to In63.{fld}')
    check(body == f3[fld], f'{ab} body token-identical to Remaining3.{fld}')
    check(t == decl(SK, ab), f'{ab} token-identical to sketch')
# Defs vs sketch: definitions and theorem statements
for h in ('def m6', 'def Window20', 'def Pow3W', 'def TabL'):
    check(decl(D, h) == decl(SK, h), f'{h} token-identical to sketch')
for h in ('theorem window_of_window20', 'theorem seven_range'):
    a, b = decl(D, h), decl(SK, h)
    a, b = a[:a.index(':=')], b[:b.index(':=')]
    check(a == b, f'{h} statement token-identical to sketch')
# other lemma statements vs sketch (moved to Smooth/Table/Assembly)
others = {'theorem long_run': AS, 'theorem class_digit': AS, 'theorem c12_55_holds': AS,
          'theorem m6_one': read(f'{PKG}/F12S/C55/Smooth.lean'), 'theorem m6_ge7': read(f'{PKG}/F12S/C55/Smooth.lean'),
          'theorem smooth_rows': read(f'{PKG}/F12S/C55/Smooth.lean'),
          'theorem gp_closed': read(f'{PKG}/F12S/C55/Table.lean'), 'theorem tab_big': read(f'{PKG}/F12S/C55/Table.lean'),
          'theorem tab_small': read(f'{PKG}/F12S/C55/Table.lean')}
for h, src in others.items():
    a, b = decl(src, h), decl(SK, h)
    a, b = a[:a.index(':=')], b[:b.index(':=')]
    check(a == b, f'{h} statement token-identical to sketch')
# c12_55n_holds type vs field
t = decl(CN, 'theorem c12_55n_holds')
t = t[t.index(':') + 1: t.index(':=')]
check(t == f55['c12_55n'], 'c12_55n_holds statement token-identical to In55.c12_55n')
# c12_55_holds conclusion vs In63.c12_55
t = decl(AS, 'theorem c12_55_holds')
k = t.index('In55')
assert t[k + 1:k + 3] == [')', ':']
t = t[k + 3: t.index(':=')]
check(t == f63['c12_55'] and t == f3['c12_55'], 'c12_55_holds conclusion token-identical to In63.c12_55 / Remaining3.c12_55')
hdr = decl(AS, 'theorem c12_55_holds')
hdr = hdr[:hdr.index(':=')]
check('In63' not in hdr, 'c12_55_holds takes no In63 argument: ' + ' '.join(hdr[:hdr.index('∀')]))

# the where-assignments
a3 = fields(R4, '  theorem toRemaining3') if False else None


def where(src, header):
    res = {}
    for l in block_inner(src, header):
        m = re.match(r'^  ([A-Za-z0-9_]+) := (.*)$', l)
        if m:
            if m.group(1) in res:
                raise SystemExit('dup assign ' + m.group(1))
            res[m.group(1)] = toks(m.group(2))
    return res


def block_inner(src, header):
    lines = src.split('\n')
    for k, l in enumerate(lines):
        if l.startswith(header):
            out = []
            for l2 in lines[k + 1:]:
                if not l2.startswith('  '):
                    break
                out.append(l2)
            return out
    raise SystemExit('missing ' + header)


to3 = where(R4, 'theorem toRemaining3')
check(list(to3) == list(f3), 'toRemaining3 assigns exactly Remaining3\'s %d fields in order' % len(f3))
for k, v in to3.items():
    if k == 'c12_55':
        print('     toRemaining3.c12_55 :=', ' '.join(v))
        check(v == ['c12_55_holds', 'R.rows', 'R.in59', 'R.c12_62', 'R.c12_63i', 'R.in55'], 'c12_55 := c12_55_holds R.rows R.in59 R.c12_62 R.c12_63i R.in55')
    else:
        check(v == ['R.' + k], f'toRemaining3.{k} bare projection')
for nm, st in (('rows', 'Rows'), ('in55', 'In55')):
    w = where(R4, f'theorem {nm} (R : Remaining4)')
    check(all(v == ['R.' + k] for k, v in w.items()), f'Remaining4.{nm}: all {len(w)} bare projections')
w = where(R4, 'theorem in59 (R : Remaining4)')
for k, v in w.items():
    if k in ('c12_0', 'c12_56', 'c12_57'):
        print(f'     Remaining4.in59.{k} :=', ' '.join(v))
    else:
        check(v == ['R.' + k], f'Remaining4.in59.{k} bare projection')
fr = fields(read(f'{PKG}/F12S/Next/Fields.lean'), 'structure Rows')
check(set(where(R4, 'theorem rows (R : Remaining4)')) == set(fr), 'Remaining4.rows covers Rows')
for k in fr:
    check(fr[k] == f4[k], f'Rows.{k} token-identical to Remaining4.{k}')
to4 = where(R5, 'theorem toRemaining4')
check(list(to4) == list(f4), 'toRemaining4 assigns exactly Remaining4\'s %d fields in order' % len(f4))
for k, v in to4.items():
    if k == 'c12_55n':
        print('     toRemaining4.c12_55n :=', ' '.join(v))
        check(v == ['F12S.C55.N.c12_55n_holds'], 'c12_55n := F12S.C55.N.c12_55n_holds')
    else:
        check(v == ['R.' + k], f'toRemaining4.{k} bare projection')
print('ALL-OK' if ok else 'SOME-FAIL')
