# builder 2: generate R11Check<Leg>.lean: the frozen statement copied from the sketch as an `example`, closed by the
# leg's theorem applied to its explicit hypotheses by name; then `#print axioms`.
import re, sys
leg, mod, name = sys.argv[1], sys.argv[2], sys.argv[3]
opens = sys.argv[4] if len(sys.argv) > 4 else 'Real Finset F12S Lumen.Address F12S.R10 F12S.R8.S Niceness'
sk = '/home/claude/projects/nice/scratchpad/2026-10-research-program/F12S/sketch/round11/'
src = open(sk + 'R11Layer.lean').read() + open(sk + 'R11Eight.lean').read()
i = src.index('theorem ' + name + ' ')
j = src.index(':= by', i)
stmt = src[i:j].rstrip()
head = stmt[:stmt.index(':\n') if False else len(stmt)]
# explicit binders: (names : type) at top level before the final colon
depth = 0; names = []; k = len('theorem ' + name)
body = stmt[k:]
cur = ''
pos = 0
while pos < len(body):
    ch = body[pos]
    if ch == ':' and depth == 0: break
    if ch == '(' and depth == 0:
        m = re.match(r'\(([^:()]+):', body[pos:])
        if m: names += m.group(1).split()
    if ch in '({[⦃': depth += 1
    if ch in ')}]⦄': depth -= 1
    pos += 1
ex = 'example' + body + ' :=\n  ' + name + (' ' + ' '.join(names) if names else '')
out = f'''import {mod}

/-! Leg {leg} check: `{name}` against its frozen statement (copied from `sketch/round11/`), and its axioms. -/

namespace F12S.R11

open {opens}

{ex}

end F12S.R11

#print axioms F12S.R11.{name}
'''
open(f'src/R11Check{leg}.lean', 'w').write(out)
print(out)
