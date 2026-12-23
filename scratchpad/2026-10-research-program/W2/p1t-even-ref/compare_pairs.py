# compare_pairs.py (referee of P1T-EVEN): compare my pair polynomials and validity thresholds (pairs_i<i>.json) with the
# author's PAIR lines (out_i<i>.txt in p1t-even/m4out), class by class and type by type.
import sys, json, re
i = int(sys.argv[1]); mine = json.load(open(f'pairs_i{i}.json'))
his = {}
for line in open(sys.argv[2]):
    m = re.match(r'\s*PAIR i=(\d+) d=(\S+) w=(\d+) y=(\d+) P=(\[.*?\]) .*Qvalid=(\d+)', line)
    if m and int(m.group(1)) == i:
        d = {'inf': 'plain', '1': 'special'}.get(m.group(2), m.group(2))
        his[(d, int(m.group(3)), int(m.group(4)))] = (eval(m.group(5)), int(m.group(6)))
same = diff = 0; bad = []
for typ, rows in mine.items():
    for (w, y, P, Qv) in rows:
        h = his.get((typ, w, y))
        if h is None: bad.append(('missing', typ, w, y)); continue
        if [str(x) for x in h[0]] == P and h[1] == Qv: same += 1
        else: diff += 1; bad.append((typ, w, y, P, Qv, h))
print(f"i={i}: pair polynomials and validity thresholds identical in {same} classes, different in {diff}; {bad[:4]}")
