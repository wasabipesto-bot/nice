# ours (N5 audit 2): for every definition-like block (defs_n5.py's notion) that differs between OLD and NEW, test
# whether it becomes identical once the whole word `primePowFamily` in NEW is replaced by `ppFamily`. Prints only
# names, kinds, line numbers and the verdict; for a block that still differs, the number of differing lines and the
# whole-word identifiers that occur a different number of times (names only, no source text).
import collections, importlib.util, os, re, sys
spec = importlib.util.spec_from_file_location('d', os.path.join(os.path.dirname(os.path.abspath(__file__)), 'defs_n5.py'))
d = importlib.util.module_from_spec(spec)
sys_argv = sys.argv; sys.argv = [sys_argv[0], sys_argv[1], sys_argv[2]]
import io, contextlib
with contextlib.redirect_stdout(io.StringIO()): spec.loader.exec_module(d)
old, new = d.tree(sys_argv[1]), d.tree(sys_argv[2])
ob = {k: v for (f, k), v in old.items()}; nb = {k: v for (f, k), v in new.items()}
W = re.compile(r'[A-Za-z_][A-Za-z_0-9.\']*')
n = collections.Counter()
for k in sorted(set(ob) & set(nb)):
    vo, vn = ob[k], nb[k]
    if vo[2] == vn[2]: continue
    sub = re.sub(r'(?<![\w.])primePowFamily(?![\w])', 'ppFamily', vn[2])
    if sub == vo[2]:
        print('family-only', vn[0], k, vn[1], 'occurrences', len(re.findall(r'(?<![\w.])primePowFamily(?![\w])', vn[2])))
        n['family-only'] += 1
    else:
        lo, ln = vo[2].split('\n'), sub.split('\n')
        diffl = sum(1 for a, b in zip(lo, ln) if a != b) + abs(len(lo) - len(ln))
        co, cn = collections.Counter(W.findall(vo[2])), collections.Counter(W.findall(sub))
        ids = sorted(x for x in set(co) | set(cn) if co[x] != cn[x])
        print('OTHER', vn[0], k, vn[1], 'differing lines', diffl, 'identifiers', ids)
        n['other'] += 1
for k in sorted(set(nb) - set(ob)): print('added', nb[k][0], k, nb[k][1]); n['added'] += 1
for k in sorted(set(ob) - set(nb)): print('removed', ob[k][0], k, ob[k][1]); n['removed'] += 1
print('# totals', dict(n))
