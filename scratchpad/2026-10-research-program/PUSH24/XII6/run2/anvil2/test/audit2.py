#!/usr/bin/env python3
"""Audit of the package's scripts for anything newer than Python 3.6, bash 4.4 or the RHEL 8 tools (test only).

    python3 -I audit2.py PKGDIR        (run it under Python 3.6: a syntax error there is a finding)

Python (every .py file and every python heredoc or -c program inside the .sh files): compiled by the running
interpreter, then an AST walk for syntax and library names added after 3.6; every module.attribute used is listed
for a check by hand.  Shell: a scan for bash 5 features and for tool options outside coreutils 8.30 / findutils 4.6 /
gawk 4.2.  All files: non-ASCII bytes in scripts (Python 3.6 under the C locale prints ASCII only).  Exit 1 on any
finding."""
import ast, os, re, sys

NEW_ATTR = {'isqrt': '3.8', 'prod': '3.8', 'comb': '3.8', 'perm': '3.8', 'dist': '3.8', 'lcm': '3.9',
            'removeprefix': '3.9', 'removesuffix': '3.9', 'bit_count': '3.10', 'fromisoformat': '3.7',
            'time_ns': '3.7', 'monotonic_ns': '3.7', 'isascii': '3.7', 'reconfigure': '3.7', 'cache': '3.9',
            'cached_property': '3.8', 'randbytes': '3.9', 'pairwise': '3.10', 'batched': '3.12', 'is_mount': '3.7',
            'nullcontext': '3.7', 'dataclass': '3.7', 'fmean': '3.8', 'geometric_mean': '3.8', 'quantiles': '3.8',
            'run_': '', 'shlex.join': '3.8', 'to_thread': '3.9', 'breakpoint': '3.7', 'unlink_': ''}
NEW_KW = {('run', 'capture_output'): '3.7', ('run', 'text'): '3.7', ('check_output', 'text'): '3.7',
          ('Popen', 'text'): '3.7', ('sum', 'start'): '3.8', ('unlink', 'missing_ok'): '3.8',
          ('zip', 'strict'): '3.10', ('print', 'flush_'): '', ('compress', 'mtime'): '3.8'}
NEW_MOD = {'dataclasses', 'contextvars', 'graphlib', 'zoneinfo', 'tomllib', 'importlib.metadata',
           'importlib.resources'}
SHELL_PATTERNS = [
    (r'\$\{[A-Za-z_][A-Za-z_0-9]*@[QEPAaUuLK]\}', 'parameter transformation ${x@Q} (bash 4.4 ok for Q/E/P/A/a; U/u/L/K are 5.1)'),
    (r'\bEPOCHSECONDS\b|\bEPOCHREALTIME\b|\bSRANDOM\b', 'bash 5 variable'),
    (r'\bwait\s+-p\b|\bwait\s+-f\b', 'wait -p / -f (bash 5)'),
    (r'\bmapfile\s+-d\b|\breadarray\s+-d\b', 'mapfile -d (bash 4.4 ok)'),
    (r'\bassoc_expand_once\b|\bshopt\s+-s\s+(localvar_inherit|patsub_replacement)', 'bash 5 shopt'),
    (r'\bsha256sum\s+[^\n]*--(ignore-missing|zero|tag)', 'sha256sum option (check coreutils 8.30)'),
    (r'\bstat\b|\bflock\b|\bmktemp\b|\brealpath\b|\btimeout\b|\bnproc\b', 'tool used: check it is in RHEL 8 base'),
    (r'\bmv\s+-[A-Za-z]*[Tn]', 'mv -T / -n (coreutils 8.30: both present)'),
    (r'\bdate\s+[^\n]*%N', 'date %N (coreutils 8.30: present)'),
    (r'\bgensub\b|\bPROCINFO\b|\bstrftime\b|\bsystime\b', 'gawk extension'),
    (r'\bfind\b[^\n]*-(newermt|printf)', 'find option (check findutils 4.6)'),
]


def py_sources(pkg):
    for fn in sorted(os.listdir(pkg)):
        p = os.path.join(pkg, fn)
        if fn.endswith('.py'):
            yield fn, open(p, 'rb').read().decode('utf-8')
        elif fn.endswith('.sh') or fn.endswith('.sbatch'):
            s = open(p, 'rb').read().decode('utf-8')
            for k, m in enumerate(re.finditer(r"<<'(?:EOF|PYEOF)'[^\n]*\n(.*?)\n(?:EOF|PYEOF)\n", s, re.S)):
                yield '%s[heredoc %d, line %d]' % (fn, k + 1, s[:m.start()].count('\n') + 2), m.group(1)
            for k, m in enumerate(re.finditer(r"python3 -I -c '\n(.*?)'", s, re.S)):
                yield '%s[-c program %d, line %d]' % (fn, k + 1, s[:m.start()].count('\n') + 2), m.group(1)


def audit_py(name, src, out, used):
    try:
        tree = ast.parse(src)
    except SyntaxError as e:
        out.append('%s:%s SYNTAX ERROR under Python %s: %s' % (name, e.lineno, sys.version.split()[0], e.msg)); return
    for n in ast.walk(tree):
        ln = getattr(n, 'lineno', '?'); t = type(n).__name__
        if t in ('NamedExpr', 'JoinedStr', 'AnnAssign', 'AsyncFunctionDef', 'Await', 'MatchStmt', 'Match'):
            out.append('%s:%s %s' % (name, ln, t))
        if t == 'arguments' and getattr(n, 'posonlyargs', None):
            out.append('%s:%s positional-only parameters (3.8)' % (name, ln))
        if t == 'Import':
            for a in n.names:
                used.add('import ' + a.name)
                if a.name in NEW_MOD: out.append('%s:%s import %s' % (name, ln, a.name))
        if t == 'ImportFrom':
            used.add('from ' + str(n.module))
            if n.module in NEW_MOD or n.module == '__future__': out.append('%s:%s from %s' % (name, ln, n.module))
        if t == 'Attribute':
            if NEW_ATTR.get(n.attr): out.append('%s:%s .%s (%s)' % (name, ln, n.attr, NEW_ATTR[n.attr]))
            if isinstance(n.value, ast.Name): used.add('%s.%s' % (n.value.id, n.attr))
        if t == 'Call':
            f = n.func; fn = f.attr if isinstance(f, ast.Attribute) else getattr(f, 'id', '')
            for kw in n.keywords:
                if NEW_KW.get((fn, kw.arg)): out.append('%s:%s %s(%s=) (%s)' % (name, ln, fn, kw.arg, NEW_KW[(fn, kw.arg)]))
            if fn == 'pow' and len(n.args) == 3: out.append('%s:%s pow with modulus: check exponent >= 0' % (name, ln))
            if isinstance(f, ast.Name): used.add('builtin %s' % f.id)
        if t == 'Subscript' and isinstance(n.value, ast.Name) and n.value.id in ('list', 'dict', 'tuple', 'set'):
            out.append('%s:%s builtin generic %s[...] (3.9)' % (name, ln, n.value.id))


def main():
    pkg = sys.argv[1]; out = []; notes = []; used = set()
    for name, src in py_sources(pkg):
        audit_py(name, src, out, used)
    for fn in sorted(os.listdir(pkg)):
        p = os.path.join(pkg, fn)
        if not os.path.isfile(p): continue
        raw = open(p, 'rb').read()
        if fn.endswith(('.sh', '.sbatch', '.py')):
            bad = [i for i, c in enumerate(raw) if c > 127]
            if bad: out.append('%s: %d non-ASCII bytes (first at offset %d)' % (fn, len(bad), bad[0]))
        if fn.endswith(('.sh', '.sbatch')):
            s = raw.decode('utf-8')
            for pat, what in SHELL_PATTERNS:
                for m in re.finditer(pat, s):
                    line = s[:m.start()].count('\n') + 1
                    msg = '%s:%d %s: %r' % (fn, line, what, m.group(0))
                    (notes if ('ok' in what or 'check' in what or 'present' in what) else out).append(msg)
    print('Python %s' % sys.version.split()[0])
    print('findings (incompatibilities):'); print('\n'.join('  ' + x for x in out) or '  none')
    print('notes (checked by hand):'); print('\n'.join('  ' + x for x in sorted(set(notes))) or '  none')
    print('library names used:'); print('  ' + ', '.join(sorted(used)))
    sys.exit(1 if out else 0)


main()
