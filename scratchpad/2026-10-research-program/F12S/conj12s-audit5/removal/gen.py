"""make six copies of F12S/C55/Defs.lean, each with one field of In55 (doc comment + statement) deleted"""
import sys, re
src = open(sys.argv[1], encoding='utf-8').read().split('\n')
s = next(i for i, l in enumerate(src) if l.startswith('structure In55'))
e = next(i for i in range(s + 1, len(src)) if src[i] and not src[i][0].isspace())
# field blocks: start at a '  /--' line, the field name on the first '  name :' line after it
starts = [i for i in range(s + 1, e) if src[i].startswith('  /--')] + [e]
for a, b in zip(starts, starts[1:]):
    name = next(re.match(r'^  ([A-Za-z0-9_]+) :', src[i]).group(1) for i in range(a, b) if re.match(r'^  [A-Za-z0-9_]+ :', src[i]))
    out = src[:a] + src[b:]
    # strip trailing blank lines inside the structure that were part of the removed block
    open(f'{sys.argv[2]}/Defs-no-{name}.lean', 'w', encoding='utf-8').write('\n'.join(out))
    print(name, 'removed lines', a + 1, '-', b)
