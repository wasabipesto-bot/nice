"""Insert tables.md (output of collect.py) into the report at {{TABLES}} and {{FITS}}."""
import sys
t = open('tables.md').read().split('\n\n')
rep = open('../Q-CT-ADVERSARY.md').read()
tables = '\n\n'.join(t[:2]) if len(t) >= 2 else t[0]
fits = '\n\n'.join(t[2:])
rep = rep.replace('{{TABLES}}', tables).replace('{{FITS}}', fits)
open('../Q-CT-ADVERSARY.md', 'w').write(rep)
