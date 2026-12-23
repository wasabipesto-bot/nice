"""Insert tables.md (output of collect.py) into the report: the cell table, the worst-case table and the edge series
at {{TABLES}}; the fits, the N0 fit and the floor table at {{FITS}}."""
t = [x for x in open('tables.md').read().split('\n\n') if x.strip()]
first = lambda key: [x for x in t if key in x.split('\n')[0]]
tables = first('| cell | elems') + first('| cell | worst real') + first('best cylinder: |Delta|')
fits = first('| (b, D) |') + first('D = 1, all bases') + first('sqrt(P/N0) |')
rep = open('../Q-CT-ADVERSARY.md').read()
rep = rep.replace('{{TABLES}}', '\n\n'.join(tables)).replace('{{FITS}}', '\n\n'.join(fits))
open('../Q-CT-ADVERSARY.md', 'w').write(rep)
