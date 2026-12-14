#!/usr/bin/env python3
"""Static audit for Python > 3.6 constructs in the package's Python (files and heredocs in the .sh files).

    python3 -I audit36.py PKGDIR

Parses each source with the running interpreter's ast (run it under 3.6 too: a syntax error there is a finding),
then walks for names, attributes, keywords and syntax added after 3.6.  Prints one line per finding and the
standard-library calls used (module.attr) so each can be checked by hand; exit 1 if any finding."""
import ast, os, re, sys

NEW_ATTRS = {   # module or type attribute -> version that added it
    'isqrt': '3.8', 'prod': '3.8', 'comb': '3.8', 'perm': '3.8', 'dist': '3.8', 'lcm': '3.9', 'nextafter': '3.9',
    'ulp': '3.9', 'removeprefix': '3.9', 'removesuffix': '3.9', 'bit_count': '3.10', 'fromisoformat': '3.7',
    'join_': '3.8', 'breakpoint': '3.7', 'time_ns': '3.7', 'monotonic_ns': '3.7', 'perf_counter_ns': '3.7',
    'process_time_ns': '3.7', 'is_ascii': '3.7', 'isascii': '3.7', 'reconfigure': '3.7', 'to_bytes_': '',
    'cache': '3.9', 'cached_property': '3.8', 'topological_sort': '3.9', 'randbytes': '3.9', 'pairwise': '3.10',
    'batched': '3.12', 'zip_strict': '3.10', 'getfqdn_': '', 'readlink_': '', 'is_mount': '3.7',
    'remove_suffix': '', 'hexdigest_': '', 'fsencode_': '', 'unlink_missing_ok': '3.8', 'kwonly_': '',
    'asdict': '3.7', 'dataclass': '3.7', 'nullcontext': '3.7', 'shlex_join': '3.8', 'total': '3.10',
}
CALL_KW = {('run', 'capture_output'): '3.7', ('run', 'text'): '3.7', ('check_output', 'text'): '3.7',
           ('sum', 'start'): '3.8', ('unlink', 'missing_ok'): '3.8', ('zip', 'strict'): '3.10',
           ('Popen', 'text'): '3.7', ('round', 'ndigits_'): ''}
NEW_MODULES = {'dataclasses': '3.7', 'contextvars': '3.7', 'importlib.resources': '3.7', 'graphlib': '3.9',
               'zoneinfo': '3.9', 'tomllib': '3.11', 'importlib.metadata': '3.8'}


def sources(pkg):
    for fn in sorted(os.listdir(pkg)):
        p = os.path.join(pkg, fn)
        if fn.endswith('.py'):
            yield fn, open(p).read()
        elif fn.endswith('.sh') or fn.endswith('.sbatch'):
            s = open(p).read()
            for k, m in enumerate(re.finditer(r"python3[^\n]*<<'EOF'[^\n]*\n(.*?)\nEOF\n", s, re.S)):
                yield '%s[heredoc %d, line %d]' % (fn, k + 1, s[:m.start()].count('\n') + 2), m.group(1)


def audit(name, src, out, calls):
    try:
        tree = ast.parse(src)
    except SyntaxError as e:
        out.append('%s:%s SYNTAX ERROR under Python %s: %s' % (name, e.lineno, sys.version.split()[0], e.msg)); return
    for n in ast.walk(tree):
        ln = getattr(n, 'lineno', '?')
        t = type(n).__name__
        if t == 'NamedExpr':
            out.append('%s:%s assignment expression (3.8)' % (name, ln))
        if t == 'JoinedStr':
            out.append('%s:%s f-string (3.6 ok; check no "=" specifier)' % (name, ln))
        if t == 'FormattedValue' and getattr(n, 'conversion', -1) not in (-1, 115, 114, 97):
            out.append('%s:%s f-string conversion' % (name, ln))
        if t == 'arguments' and getattr(n, 'posonlyargs', []):
            out.append('%s:%s positional-only parameters (3.8)' % (name, ln))
        if t == 'ImportFrom' and n.module == '__future__' and any(a.name == 'annotations' for a in n.names):
            out.append('%s:%s from __future__ import annotations (3.7)' % (name, ln))
        if t in ('Import', 'ImportFrom'):
            mods = [a.name for a in n.names] if t == 'Import' else [n.module or '']
            for m in mods:
                if m in NEW_MODULES:
                    out.append('%s:%s import %s (%s)' % (name, ln, m, NEW_MODULES[m]))
        if t == 'Attribute':
            if n.attr in NEW_ATTRS and NEW_ATTRS[n.attr]:
                out.append('%s:%s .%s (%s)' % (name, ln, n.attr, NEW_ATTRS[n.attr]))
            if isinstance(n.value, ast.Name):
                calls.add('%s.%s' % (n.value.id, n.attr))
        if t == 'Call':
            f = n.func; fname = f.attr if isinstance(f, ast.Attribute) else getattr(f, 'id', '')
            for kw in n.keywords:
                if (fname, kw.arg) in CALL_KW and CALL_KW[(fname, kw.arg)]:
                    out.append('%s:%s %s(%s=) (%s)' % (name, ln, fname, kw.arg, CALL_KW[(fname, kw.arg)]))
            if fname == 'pow' and len(n.args) == 3:
                a1 = n.args[1]
                neg = isinstance(a1, ast.UnaryOp) and isinstance(a1.op, ast.USub)
                if neg:
                    out.append('%s:%s pow(x, -k, m) (3.8)' % (name, ln))
                else:
                    calls.add('pow(x, <%s>, m) [check exponent >= 0]' % ast.dump(a1)[:40])
            if isinstance(f, ast.Name):
                calls.add('builtin %s()' % f.id)
        if t == 'Subscript' and isinstance(n.value, ast.Name) and n.value.id in ('list', 'dict', 'tuple', 'set', 'type'):
            out.append('%s:%s built-in generic %s[...] (3.9)' % (name, ln, n.value.id))
        if t in ('AnnAssign',) or (t == 'arg' and getattr(n, 'annotation', None) is not None):
            out.append('%s:%s annotation (check it is 3.6-valid)' % (name, ln))
        if t == 'Constant' and isinstance(getattr(n, 'value', None), str) and '{' in n.value and '=}' in n.value:
            pass


def main():
    out, calls = [], set()
    for name, src in sources(sys.argv[1]):
        audit(name, src, out, calls)
    print('Python %s; findings:' % sys.version.split()[0])
    for x in out:
        print('  ' + x)
    if not out:
        print('  none')
    print('standard-library / builtin calls used (check each against 3.6):')
    print('  ' + ', '.join(sorted(calls)))
    sys.exit(1 if [x for x in out if 'f-string (3.6 ok' not in x] else 0)


main()
