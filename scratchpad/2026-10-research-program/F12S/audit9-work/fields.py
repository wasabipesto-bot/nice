"""Auditor's text check (INT9): fields of Remaining9 vs Remaining10, and the six hypotheses / conclusions of
C37C58.lean against the Remaining9 field texts. Comments stripped, whitespace normalised."""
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

r9 = fields(root + '/F12S/Remaining9.lean', 'Remaining9')
r10 = fields(root + '/F12S/Remaining10.lean', 'Remaining10')
print('counts R9', len(r9), 'R10', len(r10))
exp = [f for f in r9 if f[0] not in ('c12_37', 'c12_58')]
print('R10 == R9 minus c12_37, c12_58 (names, types, order):', r10 == exp)
for a, b in zip(exp, r10):
    if a != b: print('DIFF', a, b)
print('R10 names:', ' '.join(n for n, _ in r10))
d9 = dict(r9)

# C37C58: parse the two theorems' binders and conclusions
s = strip_comments(open(root + '/F12S/C37C58.lean').read())
for thm, fld in (('c12_37_of_six', 'c12_37'), ('c12_58_of_six', 'c12_58')):
    m = re.search(r'theorem %s(.*?):=' % thm, s, flags=re.S)
    txt = m.group(1)
    # split binders "(name : type)" at depth 0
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
        bs.append((n.strip(), ' '.join(t.split())))
    print(thm, 'binder names:', [n for n, _ in bs])
    print(thm, 'binders == R9 field texts:', all(d9[n] == t for n, t in bs),
          'names == [c12_64,c12_65b,c12_67,c12_68,c12_69,c12_63i]:',
          [n for n, _ in bs] == ['c12_64', 'c12_65b', 'c12_67', 'c12_68', 'c12_69', 'c12_63i'])
    print(thm, 'conclusion == R9', fld, ':', ' '.join(concl.split()) == d9[fld], '|', ' '.join(concl.split()))
