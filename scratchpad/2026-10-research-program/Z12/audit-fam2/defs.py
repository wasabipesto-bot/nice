#!/usr/bin/env python3
# Second FAM audit (own script). Definitions added, removed or changed between two source trees.
# usage: defs.py OLD_SRC NEW_SRC
# A top-level command starts at column 0 (after optional docstring/attributes/modifiers). Kinds tracked: def, abbrev,
# structure, class, instance, inductive, opaque, axiom, notation (and infix/prefix/postfix), macro, macro_rules,
# syntax, elab. The block of a declaration runs to the next column-0 command. Its key is the fully qualified name
# (namespace stack from 'namespace'/'end'); an anonymous instance is keyed by its file and its normalised head.
# Blocks are compared after removing comments and normalising whitespace ('changed'); a docstring/comment-only
# change is reported separately ('comment-only'). Prints names, kinds, files and line numbers only.
import os, re, sys

KINDS = r'(def|abbrev|structure|class inductive|class|instance|inductive|opaque|axiom|notation|infixl|infixr|infix|prefix|postfix|macro_rules|macro|syntax|elab|theorem|lemma|example)'
MODS = r'(?:(?:private|protected|noncomputable|partial|unsafe|nonrec|scoped|local)\s+)*'
HEAD = re.compile(r'^(?:@\[[^\]]*\]\s*)*' + MODS + KINDS + r'\b(.*)$')
CMD0 = re.compile(r'^(?:/--|/-!|@\[|namespace\b|section\b|end\b|open\b|variable\b|set_option\b|universe\b|#|attribute\b|'
                  r'import\b|noncomputable\b|private\b|protected\b|theorem\b|lemma\b|example\b|def\b|abbrev\b|'
                  r'structure\b|class\b|instance\b|inductive\b|opaque\b|axiom\b|notation\b|infix|prefix\b|postfix\b|'
                  r'macro|syntax\b|elab\b|scoped\b|local\b|partial\b|unsafe\b|nonrec\b|mutual\b|omit\b|include\b|'
                  r'deriving\b|initialize\b|export\b|alias\b)')
TRACK = {'def', 'abbrev', 'structure', 'class', 'class inductive', 'instance', 'inductive', 'opaque', 'axiom',
         'notation', 'infixl', 'infixr', 'infix', 'prefix', 'postfix', 'macro_rules', 'macro', 'syntax', 'elab'}

def mask_comments(text):
    out, i, n, depth, instr = [], 0, len(text), 0, False
    while i < n:
        if depth == 0 and not instr and text.startswith('--', i):
            j = text.find('\n', i); j = n if j < 0 else j
            out.append(' ' * (j - i)); i = j; continue
        if not instr and text.startswith('/-', i):
            depth += 1; out.append('  '); i += 2; continue
        if depth > 0:
            if text.startswith('-/', i):
                depth -= 1; out.append('  '); i += 2; continue
            out.append('\n' if text[i] == '\n' else ' '); i += 1; continue
        if text[i] == '"':
            instr = not instr
        out.append(text[i]); i += 1
    return ''.join(out)

def decls(path, rel):
    raw = open(path, encoding='utf-8').read()
    rlines = raw.split('\n')
    lines = mask_comments(raw).split('\n')
    # command starts: column-0 non-blank line in the comment-masked text, or a column-0 doc comment in raw
    starts = [i for i, l in enumerate(lines) if (l[:1].strip() and CMD0.match(l)) or rlines[i].startswith(('/--', '@['))]
    ns, res, anon = [], [], 0
    for k, i in enumerate(starts):
        j = starts[k + 1] if k + 1 < len(starts) else len(lines)
        l = lines[i]
        m_ns = re.match(r'^namespace\s+(\S+)', l)
        if m_ns:
            ns.append(m_ns.group(1)); continue
        if re.match(r'^section\b', l):
            ns.append(None); continue
        if re.match(r'^end\b', l):
            if ns: ns.pop()
            continue
        body = ' '.join(lines[i:j]).split()
        if not body:
            continue
        joined = ' '.join(body)
        h = HEAD.match(joined)
        if not h:
            continue
        kind, rest = h.group(1), h.group(2).strip()
        if kind not in TRACK:
            continue
        name = None
        if kind in ('def', 'abbrev', 'structure', 'class', 'class inductive', 'inductive', 'opaque', 'axiom'):
            name = re.match(r'([^\s:({\[]+)', rest).group(1)
        elif kind == 'instance':
            mm = re.match(r'(?:\(priority\s*:=\s*\w+\)\s*)?([^\s:({\[]+)\s*(?=[:({\[])', rest)
            name = mm.group(1) if mm and not rest.startswith(':') else None
        if name is None:
            anon += 1
            key = f'<{kind} in {rel}: {" ".join(rest.split(":=")[0].split()[:12])}>'
        else:
            prefix = '.'.join(n for n in ns if n)
            key = name[1:] if name.startswith('_root_.') else (prefix + '.' + name if prefix else name)
        line_of_kw = next((t for t in range(i, j) if re.search(r'\b' + kind.split()[0] + r'\b', lines[t])), i)
        res.append((key, kind, rel, line_of_kw + 1, joined, ' '.join(' '.join(rlines[i:j]).split())))
    return res

def tree(src):
    d = {}
    for root, _, fs in os.walk(src):
        for f in fs:
            if f.endswith('.lean'):
                p = os.path.join(root, f); rel = os.path.relpath(p, src)
                for x in decls(p, rel):
                    d.setdefault(x[0], []).append(x)
    return d

def main():
    old, new = tree(sys.argv[1]), tree(sys.argv[2])
    dup = [k for k, v in new.items() if len(v) > 1]
    added = sorted(set(new) - set(old)); removed = sorted(set(old) - set(new))
    changed, comment_only = [], []
    for k in sorted(set(old) & set(new)):
        o, n = old[k][0], new[k][0]
        if o[4] != n[4]:
            changed.append(k)
        elif o[5] != n[5]:
            comment_only.append(k)
    def loc(x): return f'{x[2]}:{x[3]}'
    for k in added:
        print(f'ADDED {new[k][0][1]} {k} @ {loc(new[k][0])}')
    for k in removed:
        print(f'REMOVED {old[k][0][1]} {k} @ {loc(old[k][0])}')
    for k in changed:
        print(f'CHANGED {new[k][0][1]} {k} @ old {loc(old[k][0])} new {loc(new[k][0])}')
    for k in comment_only:
        print(f'COMMENT-ONLY {new[k][0][1]} {k} @ {loc(new[k][0])}')
    print(f'SUMMARY old {len(old)} new {len(new)} added {len(added)} removed {len(removed)} changed {len(changed)} '
          f'comment-only {len(comment_only)} duplicate-keys-new {dup}')

if __name__ == '__main__':
    main()
