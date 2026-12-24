#!/usr/bin/env python3
"""Round 12, Amendment 1: consistency of the tables of DESIGN-ROUND12.md with sched.py (the one source of the
minutes, lines, dependencies and assignments).  Checks the table of A.4, the builders' orders under it, the leg
table of Part 6.2 and the owner columns of Part 3.2.  Prints one line per check; exit 1 on a difference.
Run: python3 -I tabcheck.py ../DESIGN-ROUND12.md sched.py
"""
import sys, re, importlib.util

spec = importlib.util.spec_from_file_location('sched', sys.argv[2])
sched = importlib.util.module_from_spec(spec)
spec.loader.exec_module(sched)
LEGS, SEVEN, FOUR = sched.LEGS, sched.SEVEN, sched.FOUR
own7 = {k: b for b, legs in SEVEN.items() for k in legs}
own4 = {k: b for b, legs in FOUR.items() for k in legs}

text = open(sys.argv[1]).read()
bad = 0


def section(start, end):
    a = text.index(start)
    return text[a:text.index(end, a + len(start))]


def cells(line):
    return [c.strip() for c in line.strip().strip('|').split('|')]


def check(name, ok, detail=''):
    global bad
    print(('PASS ' if ok else 'FAIL ') + name + (': ' + detail if detail else ''))
    bad += 0 if ok else 1


def num(s):
    return int(s.replace(',', ''))


# --- A.4 table
rows = [cells(l) for l in section('### A.4', '**Seven builders').splitlines() if re.match(r'\| L\d+ \|', l)]
check('A.4: 32 rows L0..L31', [r[0] for r in rows] == ['L%d' % i for i in range(32)])
check('A.4: minutes', all(num(r[2]) == LEGS[r[0]][0] for r in rows))
check('A.4: seven', all(r[3] == own7[r[0]] for r in rows))
check('A.4: four', all(r[4] == own4[r[0]] for r in rows))

# --- orders
for title, end, assign in (('**Seven builders, each in this order:**', '**Four builders', SEVEN),
                           ('**Four builders, each in this order:**', 'The integration L32', FOUR)):
    for l in section(title, end).splitlines():
        m = re.match(r'- (\w)[^:]*: (.*) \((\d+) min, ([\d,]+) lines\)', l)
        if not m:
            continue
        b, legs = m.group(1), re.findall(r'L\d+', m.group(2))
        check('order of %s' % b, legs == assign[b] and int(m.group(3)) == sum(LEGS[k][0] for k in legs)
              and num(m.group(4)) == sum(LEGS[k][1] for k in legs), ' '.join(legs))

# --- Part 6.2
rows = [cells(l) for l in section('### 6.2 Table', '**32 legs before').splitlines() if re.match(r'\| L\d+ \|', l)]
rows = [r for r in rows if r[0] != 'L32']
check('6.2: 32 rows L0..L31', [r[0] for r in rows] == ['L%d' % i for i in range(32)])
check('6.2: lines', all(num(r[4]) == LEGS[r[0]][1] for r in rows),
      ' '.join(r[0] for r in rows if num(r[4]) != LEGS[r[0]][1]))
check('6.2: minutes', all(num(r[5]) == LEGS[r[0]][0] for r in rows))
dep_bad = [r[0] for r in rows if sorted(set(re.findall(r'L\d+', r[6])) - {'L0'}) != sorted(LEGS[r[0]][2])]
check('6.2: DONE after = dependencies of sched.py', not dep_bad, ' '.join(dep_bad))
check('6.2: seven', all(r[7] == own7[r[0]] for r in rows))
check('6.2: four', all(r[8] == own4[r[0]] for r in rows))
tot_m, tot_l = sum(v[0] for v in LEGS.values()), sum(v[1] for v in LEGS.values())
check('totals', tot_m == 1670 and tot_l == 14120, '%d min, %d lines' % (tot_m, tot_l))

# --- Part 3.2 (statement table and the table of the four proved declarations)
rows = [cells(l) for l in section('### 3.2', '### 3.3').splitlines() if l.startswith('|')]
n = 0
for r in rows:
    legs = [c for c in r if re.match(r'L\d+', c)]
    if not legs:
        continue
    leg = re.match(r'L\d+', legs[0]).group(0)
    n += 1
    check('3.2: %s %s' % (leg, r[1] if r[0] in 'GSRCNKVF' else r[0]), r[-2] == own7[leg] and r[-1] == own4[leg])
check('3.2: 31 statement rows and 4 proved rows', n == 35, str(n))
print('differences:', bad)
sys.exit(1 if bad else 0)
