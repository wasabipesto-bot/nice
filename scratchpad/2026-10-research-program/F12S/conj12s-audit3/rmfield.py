# Write a copy of Fields.lean with one field (and its doc comment) removed. Usage: rmfield.py IN OUT FIELD
import re, sys
src, out, f = sys.argv[1], sys.argv[2], sys.argv[3]
lines = open(src).read().split('\n')
start = next(i for i, l in enumerate(lines) if l.startswith('  ' + f + ' :'))
s = start
if lines[s - 1].strip().endswith('-/'):           # doc comment above: walk back to its start
    s -= 1
    while not lines[s].lstrip().startswith('/--'): s -= 1
e = start + 1
while e < len(lines) and lines[e].startswith('    '): e += 1   # continuation lines of the field
removed = lines[s:e]
open(out, 'w').write('\n'.join(lines[:s] + lines[e:]))
print(f'removed {f}: lines {s+1}-{e}:'); print('\n'.join(removed))
