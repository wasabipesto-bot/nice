# ours (N5 audit): compare non-theorem declarations (def, abbrev, structure, class, instance, inductive, notation,
# macro, opaque, axiom) of two Lean trees by (file, namespace-qualified name). A block runs from its header to the next
# top-level command. Prints only names, kinds, line numbers and status (added / removed / changed / moved), and for a
# changed structure or class the names of its fields that were added, removed or changed. With --show NAME it prints
# the old and new block of that declaration (for reading on eventeo only; never copied to the program directory).
import os, re, sys, collections
KINDS = 'def|abbrev|structure|class|instance|inductive|notation|macro|opaque|axiom|theorem|lemma|example|syntax|elab|macro_rules|local notation|scoped notation'
HDR = re.compile(r'^(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|nonrec|partial|unsafe|local|scoped)\s+)*'
                 r'(def|abbrev|structure|class|instance|inductive|notation|macro|opaque|axiom|theorem|lemma|example|syntax|elab|macro_rules)\b\s*([^\s:({\[]*)')
TOP = re.compile(r'^(?:@\[|set_option|namespace|end\b|section|open|variable|#|attribute|universe|noncomputable section|/--|' +
                 r'(?:(?:private|protected|noncomputable|nonrec|partial|unsafe|local|scoped)\s+)*(?:' + KINDS + r')\b)')
WANT = {'def', 'abbrev', 'structure', 'class', 'instance', 'inductive', 'notation', 'macro', 'opaque', 'axiom', 'syntax', 'elab', 'macro_rules'}
def blocks(p):
    L = open(p, encoding='utf-8').read().split('\n')
    ns = []; out = {}; i = 0; cnt = collections.Counter()
    while i < len(L):
        s = L[i]
        m = re.match(r'^namespace\s+(\S+)', s)
        if m: ns.append(m.group(1)); i += 1; continue
        m = re.match(r'^end\s+(\S+)', s)
        if m and ns and ns[-1] == m.group(1): ns.pop(); i += 1; continue
        m = HDR.match(s)
        if m and m.group(1) in WANT:
            j = i + 1
            while j < len(L) and not (L[j] and not L[j][0].isspace() and TOP.match(L[j])): j += 1
            body = '\n'.join(x.rstrip() for x in L[i:j]).rstrip()
            nm = m.group(2) or ('<anon@' + m.group(1) + '>')
            q = '.'.join(ns + [nm]) if not nm.startswith('_root_.') else nm[7:]
            cnt[q] += 1
            key = q if cnt[q] == 1 else f'{q}#{cnt[q]}'
            out[key] = (m.group(1), i + 1, body)
            i = j; continue
        i += 1
    return out
def tree(root):
    r = {}
    for d, _, fs in os.walk(root):
        for f in fs:
            if f.endswith('.lean'):
                p = os.path.join(d, f)
                for k, v in blocks(p).items(): r[(os.path.relpath(p, root), k)] = v
    return r
def fields(body):
    fs = {}; cur = None
    for ln in body.split('\n')[1:]:
        m = re.match(r'^  (\w+)\s*:', ln) or re.match(r'^  (\w+)\s*\{', ln) or re.match(r'^  (\w+)\s*\(', ln)
        if m: cur = m.group(1); fs[cur] = ln.strip(); continue
        if cur: fs[cur] += ' ' + ln.strip()
    return fs
old, new = tree(sys.argv[1]), tree(sys.argv[2])
if len(sys.argv) > 4 and sys.argv[3] == '--show':
    for (f, k), v in sorted(old.items()):
        if k == sys.argv[4]: print('OLD', f, v[1]); print(v[2])
    for (f, k), v in sorted(new.items()):
        if k == sys.argv[4]: print('NEW', f, v[1]); print(v[2])
    sys.exit(0)
oldbyname = collections.defaultdict(list); newbyname = collections.defaultdict(list)
for (f, k), v in old.items(): oldbyname[k].append((f, v))
for (f, k), v in new.items(): newbyname[k].append((f, v))
n = collections.Counter()
for k in sorted(set(oldbyname) | set(newbyname)):
    o, w = oldbyname.get(k, []), newbyname.get(k, [])
    if o and w:
        if sorted(x[1][2] for x in o) == sorted(x[1][2] for x in w):
            if sorted(x[0] for x in o) != sorted(x[0] for x in w): print('moved', k, [x[0] for x in o], [x[0] for x in w]); n['moved'] += 1
            continue
        (fo, vo), (fw, vw) = o[0], w[0]
        extra = ''
        if vw[0] in ('structure', 'class'):
            a, b = fields(vo[2]), fields(vw[2])
            extra = ' fields: +' + ','.join(sorted(set(b) - set(a))) + ' -' + ','.join(sorted(set(a) - set(b))) + \
                    ' ~' + ','.join(sorted(x for x in set(a) & set(b) if a[x] != b[x]))
        print('changed', vw[0], k, f'{fo}:{vo[1]}', f'{fw}:{vw[1]}', extra); n['changed'] += 1
    elif w:
        for f, v in w: print('added', v[0], k, f'{f}:{v[1]}'); n['added'] += 1
    else:
        for f, v in o: print('removed', v[0], k, f'{f}:{v[1]}'); n['removed'] += 1
print('# totals', dict(n), 'old decls', len(old), 'new decls', len(new))
