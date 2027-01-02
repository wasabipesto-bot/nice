"""Summarise a t1 output: per section and per key, the number of cases and the largest ratio (with its case)."""
import sys
sec, best, count = None, {}, {}
for line in open(sys.argv[1]):
    line = line.rstrip('\n')
    if line.startswith('=='):
        sec = line
        continue
    if not line.startswith(('own ', 'mut ', 'notes ')):
        continue
    head, _, tail = line.partition(' data=')
    fields = dict(kv.rsplit('=', 1) for kv in ('data=' + tail).split() if '=' in kv)
    key0 = (sec, fields['data'])
    count[key0] = count.get(key0, 0) + 1
    for k, v in fields.items():
        if k in ('data', 'cuts'):
            continue
        v = float(v)
        kk = key0 + (k,)
        if kk not in best or v > best[kk][0]:
            best[kk] = (v, head)
for key0, c in sorted(count.items()):
    print(f"{key0[0]} | Data holds: {key0[1]} | cases {c}")
    for kk, (v, head) in sorted(best.items()):
        if kk[:2] == key0:
            print(f"    max {kk[2]} = {v:.4g}   at {head}")
