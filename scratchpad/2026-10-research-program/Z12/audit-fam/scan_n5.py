# ours (N5 audit): escape-hatch scan of two Lean trees (OLD = audited sources, NEW = fresh git archive) and of the
# added lines of a diff. Prints NO source text: for each occurrence only file, line number, keyword, whether it is
# in code or in a comment/string, and the enclosing declaration's name; for set_option also the option name and value.
# An occurrence of NEW is "added/changed" when its stripped line does not occur (as a multiset) among the OLD
# file's lines with that keyword.
import os, re, sys, collections
KW = ['sorry', 'admit', 'axiom', 'native_decide', 'unsafe', 'implemented_by', 'extern', 'opaque', 'partial', 'csimp',
      '#eval', 'run_cmd', 'elab', 'macro', 'syntax', 'initialize', 'set_option', 'debug.', 'bootstrap.',
      'decide := true', 'Lean.ofReduceBool', 'Lean.trustCompiler']
def pat(k):
    if k[0].isalpha() and k[-1].isalpha(): return re.compile(r'(?<![\w.])' + re.escape(k) + r'(?![\w])')
    return re.compile(re.escape(k))
PATS = [(k, pat(k)) for k in KW]
DECL = re.compile(r'^\s*(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|nonrec|partial|unsafe)\s+)*'
                  r'(theorem|lemma|def|abbrev|structure|class|instance|inductive|example|axiom|opaque)\b\s*([^\s:({\[]*)')
def code_mask(lines):
    depth = 0; out = []
    for ln in lines:
        code = []; i = 0; instr = False
        while i < len(ln):
            if depth == 0 and not instr and ln.startswith('--', i): break
            if not instr and ln.startswith('/-', i): depth += 1; i += 2; continue
            if depth > 0 and ln.startswith('-/', i): depth -= 1; i += 2; continue
            if depth == 0:
                if ln[i] == '"': instr = not instr
                elif not instr: code.append(ln[i])
            i += 1
        out.append(''.join(code))
    return out
def scan_file(p):
    lines = open(p, encoding='utf-8').read().split('\n')
    codes = code_mask(lines); decl = '-'; res = []
    for n, (ln, c) in enumerate(zip(lines, codes), 1):
        m = DECL.match(c)
        if m: decl = (m.group(1) + ' ' + (m.group(2) or '')).strip()
        for k, pt in PATS:
            if pt.search(ln):
                incode = bool(pt.search(c))
                extra = ''
                if k == 'set_option':
                    mm = re.search(r'set_option\s+(\S+)\s+(\S+)', ln); extra = (mm.group(1) + ' ' + mm.group(2)) if mm else '?'
                res.append((k, n, 'code' if incode else 'comment', decl, extra, ln.strip()))
    return res
def scan_tree(root):
    out = {}
    for d, _, fs in os.walk(root):
        for f in fs:
            if f.endswith('.lean'):
                p = os.path.join(d, f); out[os.path.relpath(p, root)] = scan_file(p)
    return out
old, new = scan_tree(sys.argv[1]), scan_tree(sys.argv[2])
def summary(t):
    c = collections.Counter()
    for f, r in t.items():
        for k, n, w, d, e, s in r: c[(k, w)] += 1
    return c
so, sn = summary(old), summary(new)
print('# keyword  where  OLD  NEW')
for key in sorted(set(so) | set(sn)): print(*key, so[key], sn[key])
print('# added or changed occurrences in NEW (file line keyword where declaration [option])')
for f in sorted(new):
    oldset = collections.Counter((k, s) for k, n, w, d, e, s in old.get(f, []))
    for k, n, w, d, e, s in new[f]:
        if oldset[(k, s)] > 0: oldset[(k, s)] -= 1; continue
        print(f, n, k, w, d, e)
print('# removed occurrences (in OLD, not in NEW)')
for f in sorted(old):
    newset = collections.Counter((k, s) for k, n, w, d, e, s in new.get(f, []))
    for k, n, w, d, e, s in old[f]:
        if newset[(k, s)] > 0: newset[(k, s)] -= 1; continue
        print(f, n, k, w, d, e)
if len(sys.argv) > 3:
    print('# keyword hits on added (+) lines of the diff', sys.argv[3])
    c = collections.Counter(); cur = None
    for ln in open(sys.argv[3], encoding='utf-8'):
        if ln.startswith('+++ '): cur = ln.split()[1]; continue
        if ln.startswith('+'):
            for k, pt in PATS:
                if pt.search(ln[1:]): c[k] += 1
    for k in KW: print(k, c[k])
