"""Auditor's text check (INT10): fields of Remaining10 vs Remaining11; the four theorems of C38C45C46.lean against
the Remaining10 field texts; Ordinary (Shifts.lean) against the field c12_65b. Comments stripped, whitespace
normalised."""
import re, sys
root = sys.argv[1]

def strip_comments(s):
    s = re.sub(r'/-.*?-/', ' ', s, flags=re.S)
    s = re.sub(r'--[^\n]*', ' ', s)
    return s

def fields(path, name):
    s = open(path).read()
    m = re.search(r'structure %s : Prop where\n(.*?)\n\n' % name, s, flags=re.S)
    body = strip_comments(m.group(1))
    out = []
    for line in body.split('\n'):
        mm = re.match(r'  (\w+) : (.*)', line)
        if mm:
            out.append([mm.group(1), mm.group(2)])
        elif line.strip():
            out[-1][1] += ' ' + line.strip()
    return [(n, ' '.join(t.split())) for n, t in out]

def norm(t):
    return ' '.join(t.split())

r10 = fields(root + '/F12S/Remaining10.lean', 'Remaining10')
r11 = fields(root + '/F12S/Remaining11.lean', 'Remaining11')
print('counts R10', len(r10), 'R11', len(r11))
exp = []
for n, t in r10:
    if n in ('c12_38', 'c12_46r', 'c12_45r'):
        continue
    if n == 'c12_65b':
        exp.append(('c12_65o', 'Lumen.UnitPairs.Ordinary'))
    else:
        exp.append((n, t))
print('R11 == R10 minus c12_38, c12_46r, c12_45r, with c12_65b -> c12_65o : Lumen.UnitPairs.Ordinary in place:', r11 == exp)
for a, b in zip(exp, r11):
    if a != b: print('DIFF', a, b)
print('R11 names:', ' '.join(n for n, _ in r11))
d10 = dict(r10)

# Ordinary against c12_65b
sh = strip_comments(open(root + '/Lumen/Shifts.lean').read())
m = re.search(r'def Ordinary : Prop :=(.*?)\n\ntheorem', sh, flags=re.S)
ordt = norm(m.group(1))
f65 = d10['c12_65b']
print('c12_65b field :', f65)
print('Ordinary      :', ordt)
d1 = '(Z.natAbs = 1 ∧ HZ m x Z ≤ 231 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3) ∨ '
d2 = ' ∨ (Z.natAbs = 2 ∧ HZ m x Z ≤ 159 ∧ (m : ℤ) ∣ (x : ℤ) ^ 3 - Z ^ 3)'
red = f65.replace(d1, '').replace(d2, '')
canon = lambda s: s.replace(' ', '')
print('c12_65b with the two enlarged disjuncts deleted == Ordinary (spaces ignored):', canon(red) == canon(ordt))
print('  reduced:', red)

s = strip_comments(open(root + '/F12S/C38C45C46.lean').read())
six = ['c12_64', 'c12_65b', 'c12_67', 'c12_68', 'c12_69', 'c12_63i']
for thm, fld in (('c12_65b_of_ordinary', 'c12_65b'), ('c12_38_of_six', 'c12_38'), ('c12_46r_of_six', 'c12_46r'),
                 ('c12_45r_of_six', 'c12_45r')):
    m = re.search(r'theorem %s(.*?):=' % thm, s, flags=re.S)
    txt = m.group(1)
    binders, depth, cur, concl = [], 0, '', None
    i = 0
    while i < len(txt):
        c = txt[i]
        if c == '(' and depth == 0:
            cur = ''; depth = 1; i += 1; continue
        if c in '([{⟨': depth += 1
        if c in ')]}⟩': depth -= 1
        if depth == 0 and c == ')':
            binders.append(cur); i += 1; continue
        if depth >= 1: cur += c
        elif c == ':':
            concl = txt[i + 1:]; break
        i += 1
    bs = []
    for b in binders:
        n, t = b.split(':', 1)
        bs.append((n.strip(), norm(t)))
    print(thm, 'binder names:', [n for n, _ in bs])
    if thm == 'c12_65b_of_ordinary':
        print(thm, 'binder == [(h, Lumen.UnitPairs.Ordinary)]:', bs == [('h', 'Lumen.UnitPairs.Ordinary')])
    else:
        print(thm, 'binders == R10 field texts:', all(d10[n] == t for n, t in bs), '; names == six:', [n for n, _ in bs] == six)
    print(thm, 'conclusion == R10', fld, ':', norm(concl) == d10[fld])
for f in ('c12_38', 'c12_46r', 'c12_45r'):
    print('R10', f, ':', d10[f])
