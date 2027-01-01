#!/usr/bin/env python3
# E2L audit (own): escape-hatch scan (check C) and declaration list (check D) of the two new modules.
# Comments (-- to end of line, nested /- -/ blocks) and string literals are masked before matching; matches inside
# them are counted separately. Prints names, keywords, line numbers and counts only (no source text).
# usage: scan_e2l.py FILE...
import re, sys

KEYS = ['sorry', 'admit', 'axiom', 'native_decide', 'unsafe', 'implemented_by', 'extern', 'opaque', 'partial',
        'csimp', '#eval', '#exit', 'run_cmd', 'run_tac', 'run_elab', 'elab', 'macro', 'syntax', 'notation',
        'infix', 'infixl', 'infixr', 'prefix', 'postfix', 'initialize', 'set_option', 'debug.', 'bootstrap.',
        'decide := true', 'ofReduceBool', 'trustCompiler', 'attribute', 'local instance', 'scoped instance',
        'instance', 'Lean.Elab', 'Lean.Meta', 'import', 'export', 'private', 'protected', 'noncomputable',
        'open', 'universe', 'variable', 'omit', 'include', 'deriving', 'mutual', 'where']
DECL = re.compile(r'^\s*(?:@\[[^\]]*\]\s*)?(?:(?:noncomputable|private|protected|partial|unsafe)\s+)*'
                  r'(def|abbrev|theorem|lemma|structure|class|instance|inductive|notation|macro|example|opaque|axiom)\b\s*([^\s:({\[]*)')

def mask(src):
    out = []; i = 0; n = len(src); depth = 0; kinds = []
    code = list(src); cls = ['c'] * n
    while i < n:
        if depth == 0 and src.startswith('--', i):
            j = src.find('\n', i); j = n if j < 0 else j
            for k in range(i, j): cls[k] = 'm'
            i = j; continue
        if src.startswith('/-', i):
            depth += 1; cls[i] = cls[i + 1] = 'm'; i += 2; continue
        if depth > 0 and src.startswith('-/', i):
            depth -= 1; cls[i] = cls[i + 1] = 'm'; i += 2; continue
        if depth > 0:
            cls[i] = 'm'; i += 1; continue
        if src[i] == '"':
            j = i + 1
            while j < n and src[j] != '"':
                j += 2 if src[j] == '\\' else 1
            for k in range(i, min(j + 1, n)): cls[k] = 's'
            i = j + 1; continue
        i += 1
    return cls

for path in sys.argv[1:]:
    src = open(path, encoding='utf-8').read()
    cls = mask(src)
    lines = src.split('\n')
    starts = [0]
    for ln in lines: starts.append(starts[-1] + len(ln) + 1)
    def lineof(pos):
        lo, hi = 0, len(starts) - 1
        while lo < hi:
            mid = (lo + hi + 1) // 2
            if starts[mid] <= pos: lo = mid
            else: hi = mid - 1
        return lo + 1
    print(f'== {path.split("/")[-1]}: {len(lines) - (1 if src.endswith(chr(10)) else 0)} lines')
    for key in KEYS:
        pat = re.compile(r'(?<![A-Za-z0-9_.])' + re.escape(key) + (r'(?![A-Za-z0-9_])' if key[-1].isalnum() else ''))
        hits = {'c': [], 'm': [], 's': []}
        for m in pat.finditer(src):
            hits[cls[m.start()]].append(lineof(m.start()))
        if any(hits.values()):
            print(f'  {key!r}: code {len(hits["c"])} {hits["c"]}; comment {len(hits["m"])} {hits["m"]}; string {len(hits["s"])}')
    print('  declarations (kind name line):')
    for no, ln in enumerate(lines, 1):
        if starts[no - 1] < len(cls) and cls[starts[no - 1]] != 'c' and ln.strip():
            # a line that starts inside a comment
            continue
        m = DECL.match(ln)
        if m:
            print(f'    {m.group(1)} {m.group(2)} {no}')
    ns = [(no, ln.strip()) for no, ln in enumerate(lines, 1) if re.match(r'^\s*(namespace|end|section)\b', ln)]
    print('  namespace/section/end lines:', '; '.join(f'{no} {t}' for no, t in ns))
