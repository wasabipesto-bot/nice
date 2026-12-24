# my own count of the kernel-run coverage from the 169 run sources and the 37 glue modules (not from the generator)
import re, os, glob, collections
d = 'gen'
J = collections.defaultdict(list); U = collections.defaultdict(list); names = {}; n = 0
for f in sorted(glob.glob(os.path.join(d, 'R13Run*.lean'))):
    for line in open(f):
        m = re.match(r'theorem (\S+) : R13K\.chkJ (\d+) (\d+) (\d+) (\d+) = true := by decide \+kernel\s*$', line)
        if m:
            nm, i, h, fuel, j0 = m.group(1), *map(int, m.groups()[1:]); J[(i, h)].append((j0, fuel)); names[nm] = f; n += 1; continue
        m = re.match(r'theorem (\S+) : R13K\.chkU (\d+) (\d+) (\d+) = true := by decide \+kernel\s*$', line)
        if m:
            nm, i, fuel, u0 = m.group(1), *map(int, m.groups()[1:]); U[i].append((u0, fuel)); names[nm] = f; n += 1; continue
        if line.startswith('theorem'): print('UNPARSED', f, line.strip()[:100])
print('kernel theorems:', n)
bad = []
def covers(blocks, lo, hi):   # exactly [lo, hi), no gap, no overlap
    blocks = sorted(blocks); pos = lo
    for a, f in blocks:
        if a != pos or f <= 0: return False
        pos = a + f
    return pos == hi
for i in range(21, 58):
    for h, last in ((1, 17), (2, 143), (3, 17)):
        if not covers(J[(i, h)], 1, last + 1): bad.append(('J', i, h, sorted(J[(i, h)])[:3]))
    if i <= 26:
        if not covers(U[i], 0, 210166): bad.append(('U', i))
    elif U[i]: bad.append(('U beyond 26', i))
extra = [k for k in J if not 21 <= k[0] <= 57] + [k for k in U if not 21 <= k <= 26]
print('exponents with J:', len({k[0] for k in J}), 'with U:', len(U), 'extra keys:', extra)
# every kernel theorem is used by the glue of its exponent, and the glue uses no other theorem name of that form
used = set()
for g in glob.glob(os.path.join(d, 'R13Glue_*.lean')):
    used |= set(re.findall(r'\b(r[36]_\d+_[\d_]+)\b', open(g).read()))
print('theorems used by the glue:', len(used & set(names)), 'unused:', len(set(names) - used), 'used but undefined:', len(used - set(names)))
print('BAD:', bad if bad else 'none')
