# notes.py (referee of W3/C4-M10.md): run on the M4. Extracts from my session transcript the text of C4-M9.md as I read it
# (Read tool result), removes the dated 13:26 notes (nested brackets) from the current file, writes both and the notes.
import json, re, sys
src, cur_path = sys.argv[1], sys.argv[2]
ids = {}; res = []
for line in open(src):
    try: o = json.loads(line)
    except Exception: continue
    c = o.get('message', {}).get('content')
    if not isinstance(c, list): continue
    for it in c:
        if it.get('type') == 'tool_use' and it.get('name') == 'Read' and str(it.get('input', {}).get('file_path', '')).endswith('W3/C4-M9.md'):
            ids[it['id']] = 1
        if it.get('type') == 'tool_result' and it.get('tool_use_id') in ids:
            cc = it['content']
            if isinstance(cc, list): cc = ''.join(x.get('text', '') for x in cc)
            res.append(cc)
d = {}
for cc in res:
    for l in cc.split('\n'):
        m = re.match(r'\s*(\d+)\t(.*)$', l)
        if m: d[int(m.group(1))] = m.group(2)
open('c4m9-asrefereed.txt', 'w').write('\n'.join(d[k] for k in sorted(d)) + '\n')
cur = open(cur_path).read(); out = ''; i = 0; notes = []
while True:
    j = cur.find('[Note 2026-12-25 13:26', i)
    if j < 0: out += cur[i:]; break
    k = j; depth = 0
    while True:
        if cur[k] == '[': depth += 1
        elif cur[k] == ']':
            depth -= 1
            if depth == 0: break
        k += 1
    notes.append(cur[j:k + 1]); jj = j - 1 if j > 0 and cur[j - 1] == ' ' else j
    out += cur[i:jj]; i = k + 1
open('C4-M9.notes-stripped.txt', 'w').write(out)
open('C4-M9.notes.txt', 'w').write('\n\n'.join(notes) + '\n')
print('reads', len(res), 'lines', len(d), 'notes', len(notes))
