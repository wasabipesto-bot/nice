#!/usr/bin/env python3
"""Print the target line of every inline `file.rs:N` / `:N` / `file.rs:N–M` reference in a text file, so each can be
read against its claim (refs are read with `git show` at DOC_HEAD, dev/mo-server at 02b1916a). A ref may name a path (`db_util/midout.rs:730`,
`api/src/midout.rs:40`); a bare name is looked up in FILES. Usage: print_inline_refs.py FILE"""
import re, sys, os, subprocess
REPO = os.path.expanduser('~/projects/nice')
DOC_HEAD = '02b1916a'
_c = {}
def src(p):
    if p not in _c:
        _c[p] = subprocess.run(['git', '-C', REPO, 'show', DOC_HEAD + ':' + p], capture_output=True, text=True).stdout.split('\n')
    return _c[p]
FILES = {'gpu.rs': 'common/src/midout/gpu.rs', 'gpu_wide.rs': 'common/src/midout/gpu_wide.rs', 'cpu.rs': 'common/src/midout/cpu.rs',
         'coord.rs': 'common/src/midout/coord.rs', 'route.rs': 'common/src/midout/route.rs', 'mod.rs': 'common/src/midout/mod.rs',
         'wire.rs': 'common/src/midout/wire.rs', 'midout_route.rs': 'client/src/midout_route.rs',
         'validate.rs': 'common/src/midout/validate.rs', 'midout_jobs.rs': 'common/src/db_util/midout_jobs.rs',
         'cache.rs': 'common/src/db_util/cache.rs'}
FULL = list(FILES.values()) + ['api/src/midout.rs', 'common/src/db_util/midout.rs', 'jobs/src/main.rs']
def resolve(f):
    if '/' in f:
        hits = [x for x in FULL if x == f or x.endswith('/' + f)]
        return f if not hits else hits[0]
    return FILES.get(f)
txt = open(sys.argv[1]).read()
cur = None
for m in re.finditer(r"(?:\b([A-Za-z_]+\.rs)|(?<=[`(]))(?::|`:)?:?(\d{1,5})(?:[–-](\d{1,5}))?(?:,\s*(\d{1,5}))*" if False else r"(?:\b((?:[\w-]+/)*[A-Za-z_]+\.rs)|(?<=[`(]))(:\d{1,5}(?:[–-]\d{1,5})?(?:,\s*\d{1,5})*)", txt):
    f = m.group(1); spec = m.group(2)
    a, b = re.match(r":(\d+)(?:[–-](\d+))?", spec).groups()
    if f:
        cur = resolve(f)
    if not cur:
        continue
    L = src(cur)
    nums = [int(a)] + ([int(b)] if b else []) + [int(x) for x in re.findall(r",\s*(\d{1,5})", spec)]
    for n in nums:
        print(f"{cur}:{n:<5} | {L[n-1].strip()[:110] if 0 < n <= len(L) else 'OUT OF RANGE'}")
