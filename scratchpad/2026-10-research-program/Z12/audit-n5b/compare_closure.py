# ours (N5 audit): for every project constant in the type closures of the fresh build, is its hash equal to the
# constant of the same name in the audited build? Prints per root: counts, and every constant that is new or differs.
import sys, collections
d_old, d_new = sys.argv[1], sys.argv[2]
def H(p):
    r = {}
    for ln in open(p + '/hashes.tsv', encoding='utf-8'):
        n, m, k, h = ln.rstrip('\n').split('\t'); r[n] = (m, k, h)
    return r
ho, hn = H(d_old), H(d_new)
cl = collections.defaultdict(list)
for ln in open(d_new + '/closure-types.tsv', encoding='utf-8'):
    r, n, m, k = ln.rstrip('\n').split('\t'); cl[r].append(n)
for r, ns in cl.items():
    same = [n for n in ns if n in ho and ho[n][2] == hn[n][2]]
    other = [n for n in ns if n not in same]
    print(f'{r}: {len(ns)} project constants in the type closure; unchanged {len(same)}; new or changed {len(other)}')
    for n in sorted(other):
        print('   ', 'NEW' if n not in ho else 'CHANGED', n, hn[n][0], hn[n][1])
print('project constants: audited', len(ho), 'fresh', len(hn))
