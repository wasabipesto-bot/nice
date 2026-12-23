# Assemble the repaired EX/Q-ADVERSARY.md: header + repair line + second search (NEWTOP.md with the b = 37, 53 rows)
# + the first search, superseded (old body, old verdict marked withdrawn). usage: python3 assemble.py STAMP ROWSFILE MAX MAXSHORT
import sys
stamp, rowsf, mx, mxs = sys.argv[1:5]
old = open('../Q-ADVERSARY.md').read()
top = open('NEWTOP.md').read().replace('ROWS3753', open(rowsf).read().rstrip('\n'))
top = top.replace('MAX3753SHORT', mxs).replace('MAX3753', mx)
head, rest = old.split('\n## Verdict (five lines)\n', 1)
head = head.replace('# Q5: an adversarial numerical test of H1 at small bases\n',
  '# Q5: an adversarial numerical test of H1 at small bases\n\nRepairs of the referee\'s report (`EX/REFEREE-Q5.md`) applied ' + stamp + ' UTC.\n')
rest = rest.replace('\n## The table\n', '\n## The table (first search, superseded)\n')
rest = rest.replace('moves little: at b = 29, |S| = 1 the plain values (factors ≡ 1, four configurations) are 0.1851–0.1860 against the',
                    'moves little: at b = 29, |S| = 1 the plain values (factors ≡ 1, the four configurations) are 0.18520–0.18596 against the')
out = (head.rstrip('\n') + '\n\n' + top.rstrip('\n') + '\n\n'
  + '## First search, superseded: its verdict (WITHDRAWN)\n\n'
  + 'Everything from here to the end is the first search as reported before the referee\'s report, kept for the record.\n'
  + 'Its verdict is withdrawn: it measured against b^(−|S|/2) instead of H1\'s ∏ F, its rule could not react to a constant\n'
  + 'excess below 50 %, and its search never left the basin of the constant factors (the referee\'s twist beats it by 1.6 to\n'
  + '2.35). Its statements "the optimum is the plain average" and "the factors that maximise are the constants" are false.\n'
  + 'Its tables and the Q_full counts stand as measurements.\n\n' + rest)
open('../Q-ADVERSARY.md', 'w').write(out)
print('ok', len(out))
