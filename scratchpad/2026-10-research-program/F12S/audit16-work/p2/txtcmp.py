"""Auditor's own textual comparison: each frozen theorem header (from 'theorem NAME' to the ':=' that opens its
proof, whitespace-normalised, comments removed) in the sketch vs. the round-11 sources."""
import re, glob, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from stmtend import stmt_end
R = os.path.expanduser('~/projects/nice/scratchpad/2026-10-research-program/F12S/')
def heads(text):
    text = re.sub(r'/-.*?-/', ' ', text, flags=re.S)
    text = re.sub(r'--[^\n]*', ' ', text)
    out = {}
    for m in re.finditer(r'(?m)^(?:theorem|lemma) (\S+)', text):
        name = m.group(1); i = m.start()
        j = stmt_end(text, i)
        out.setdefault(name, []).append(' '.join(text[i:j].split()).replace('lemma ', 'theorem ', 1))
    return out
sk = {}
for f in ('R11Layer.lean', 'R11Eight.lean'):
    sk.update(heads(open(R + 'sketch/round11/' + f).read()))
src = {}
for f in sorted(glob.glob(R + 'r11-work/src/R11*.lean')):
    if os.path.basename(f).startswith('R11Check'): continue
    for k, v in heads(open(f).read()).items():
        for s in v: src.setdefault(k, []).append((os.path.basename(f), s))
ok = 0
for n, v in sk.items():
    got = src.get(n, [])
    if len(got) != 1: print('COUNT', n, len(got), [g[0] for g in got]); continue
    if got[0][1] == v[0]: ok += 1; print('IDENTICAL', n, got[0][0])
    else: print('DIFFERENT', n, got[0][0]); print('  sketch:', v[0]); print('  source:', got[0][1])
print(ok, 'of', len(sk), 'identical')
# names defined twice across round-11 modules
dup = {k: [g[0] for g in v] for k, v in src.items() if len(v) > 1}
print('duplicate theorem names across modules:', dup)
