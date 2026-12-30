#!/usr/bin/env python3
# Second FAM audit (own script). Escape-hatch scan of one or two source trees.
# usage: scan.py NEW_SRC [OLD_SRC]
# For every .lean file: every occurrence of each keyword, as (keyword, code|comment|string, line number). With
# OLD_SRC: per file (matched by relative path), the multiset difference of (keyword, place, normalised line text);
# reports only file, keyword, place and line number, never source text. For set_option lines in code it also prints
# option, value, scope ('in' or command) and the declaration governed (the next declaration; for the command form
# the enclosing section and the declarations up to its 'end').
import os, re, sys
from collections import Counter

KW = [('sorry', r'\bsorry\b'), ('admit', r'\badmit\b'), ('axiom', r'\baxiom\b'),
      ('native_decide', r'native_decide'), ('unsafe', r'\bunsafe\b'), ('implemented_by', r'implemented_by'),
      ('extern', r'\bextern\b'), ('opaque', r'\bopaque\b'), ('partial', r'\bpartial\b'), ('csimp', r'\bcsimp\b'),
      ('#eval', r'#eval'), ('#exit', r'#exit'), ('run_cmd', r'\brun_cmd\b|\brun_tac\b|\brun_elab\b'),
      ('elab', r'\belab\b|\belab_rules\b'), ('macro', r'\bmacro\b|\bmacro_rules\b'), ('syntax', r'\bsyntax\b'),
      ('notation', r'\bnotation\b|\binfixl?r?\b|\bprefix\b|\bpostfix\b'),
      ('initialize', r'\binitialize\b|\bbuiltin_initialize\b'), ('set_option', r'\bset_option\b'),
      ('debug.', r'\bdebug\.'), ('bootstrap.', r'\bbootstrap\.'), ('decide := true', r'decide\s*:=\s*true'),
      ('ofReduceBool', r'ofReduceBool'), ('trustCompiler', r'trustCompiler'),
      ('open..in', r'^\s*open\b[^\n]*\bin\s*$|^\s*open\b[^\n]*\bin\b'),
      ('attribute', r'^\s*attribute\s*\['), ('local instance', r'\blocal\s+instance\b|\bscoped\s+instance\b'),
      ('Lean.Elab/Meta', r'\bLean\.(Elab|Meta)\b|^\s*import\s+Lean\b')]

def classify(text):
    """per character: 'c' code, 'm' comment, 's' string"""
    cls, i, n, depth, instr = [], 0, len(text), 0, False
    while i < n:
        ch = text[i]
        if depth == 0 and not instr and text.startswith('--', i):
            j = text.find('\n', i); j = n if j < 0 else j
            cls.extend('m' * (j - i)); i = j; continue
        if not instr and text.startswith('/-', i):
            depth += 1; cls.extend('mm'); i += 2; continue
        if depth > 0:
            if text.startswith('-/', i):
                depth -= 1; cls.extend('mm'); i += 2; continue
            cls.append('m'); i += 1; continue
        if ch == '"' and not (i > 0 and text[i - 1] == "'" and i + 1 < n and text[i + 1] == "'"):
            instr = not instr; cls.append('s'); i += 1; continue
        if instr and ch == '\\':
            cls.extend('ss'); i += 2; continue
        cls.append('s' if instr else 'c'); i += 1
    return ''.join(cls)

DECL = re.compile(r'^(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|partial|unsafe|nonrec)\s+)*'
                  r'(theorem|lemma|def|abbrev|instance|structure|class|inductive|example|opaque|axiom)\b\s*([^\s:({\[]*)')

def scan(path):
    text = open(path, encoding='utf-8').read()
    cls = classify(text)
    lines = text.split('\n')
    starts, k = [], 0
    for l in lines:
        starts.append(k); k += len(l) + 1
    hits = []
    for name, pat in KW:
        for mt in re.finditer(pat, text, re.M):
            pos = mt.start()
            while pos < mt.end() and text[pos].isspace():
                pos += 1
            ln = text.count('\n', 0, pos)
            place = {'c': 'code', 'm': 'comment', 's': 'string'}[cls[pos]]
            hits.append((name, place, ln + 1, ' '.join(lines[ln].split())))
    return hits, lines, cls, starts

def set_option_info(lines, cls, starts, ln):
    l = lines[ln - 1]
    m = re.search(r'set_option\s+(\S+)\s+(\S+)(\s+in\b)?', l)
    opt, val, isin = (m.group(1), m.group(2), bool(m.group(3))) if m else ('?', '?', False)
    def is_code_line(i):
        return any(cls[starts[i] + j] == 'c' for j in range(len(lines[i]))) if lines[i] else False
    if isin:
        for i in range(ln - 1, min(len(lines), ln + 40)):
            d = DECL.match(lines[i].strip()) if is_code_line(i) else None
            seg = lines[i][lines[i].find(' in ') + 4:] if i == ln - 1 and ' in ' in lines[i] else lines[i]
            d = DECL.match(seg.strip()) if is_code_line(i) else None
            if d:
                return opt, val, 'in', f'{d.group(1)} {d.group(2)}'
        return opt, val, 'in', '?'
    # command form: enclosing section/namespace, declarations until its end
    depth, encl = 0, 'file'
    for i in range(ln - 2, -1, -1):
        s = lines[i].strip()
        if not is_code_line(i):
            continue
        if re.match(r'^end\b', s):
            depth += 1
        elif re.match(r'^(section|namespace)\b', s):
            if depth == 0:
                encl = s; break
            depth -= 1
    decls, depth = [], 0
    for i in range(ln, len(lines)):
        s = lines[i].strip()
        if not is_code_line(i):
            continue
        if re.match(r'^(section|namespace)\b', s):
            depth += 1
        elif re.match(r'^end\b', s):
            if depth == 0:
                break
            depth -= 1
        d = DECL.match(s)
        if d:
            decls.append(d.group(2) or d.group(1))
    return opt, val, f'command in [{encl}]', ', '.join(decls)

def tree(src):
    out = {}
    for root, _, fs in os.walk(src):
        for f in fs:
            if f.endswith('.lean'):
                p = os.path.join(root, f)
                out[os.path.relpath(p, src)] = p
    return out

new = tree(sys.argv[1])
old = tree(sys.argv[2]) if len(sys.argv) > 2 else None
tot = Counter()
for rel in sorted(new):
    hits, lines, cls, starts = scan(new[rel])
    for h in hits:
        tot[(h[0], h[1])] += 1
    if old is None:
        for h in hits:
            if h[1] == 'code' and h[0] != 'set_option':
                print(f'HIT {rel}:{h[2]} {h[0]} {h[1]}')
        continue
    oh = Counter((h[0], h[1], h[3]) for h in scan(old[rel])[0]) if rel in old else Counter()
    nh = Counter((h[0], h[1], h[3]) for h in hits)
    added = nh - oh
    for h in hits:
        key = (h[0], h[1], h[3])
        if added[key] > 0:
            added[key] -= 1
            extra = ''
            if h[0] == 'set_option' and h[1] == 'code':
                extra = ' | %s %s | %s | %s' % set_option_info(lines, cls, starts, h[2])
            print(f'ADDED {rel}:{h[2]} {h[0]} {h[1]}{" (new file)" if rel not in old else ""}{extra}')
    if rel in old:
        # line-exact attribution: hits on lines that a line diff (difflib) marks as inserted or replaced
        import difflib
        olines = open(old[rel], encoding='utf-8').read().split('\n')
        sm = difflib.SequenceMatcher(None, olines, lines, autojunk=False)
        newl = set()
        for tag, i1, i2, j1, j2 in sm.get_opcodes():
            if tag in ('insert', 'replace'):
                newl.update(range(j1 + 1, j2 + 1))
        for h in hits:
            if h[2] in newl and h[1] == 'code':
                extra = ''
                if h[0] == 'set_option':
                    extra = ' | %s %s | %s | %s' % set_option_info(lines, cls, starts, h[2])
                print(f'DIFFLINE {rel}:{h[2]} {h[0]} {h[1]}{extra}')
        ohits = scan(old[rel])[0]
        removed = oh - nh
        for h in ohits:
            key = (h[0], h[1], h[3])
            if removed[key] > 0:
                removed[key] -= 1
                print(f'REMOVED {rel}:(old line {h[2]}) {h[0]} {h[1]}')
if old is not None:
    for rel in sorted(set(old) - set(new)):
        print(f'FILE REMOVED {rel}')
print('TOTALS', ' '.join(f'{k[0]}/{k[1]}={v}' for k, v in sorted(tot.items())))
print('FILES', len(new))
