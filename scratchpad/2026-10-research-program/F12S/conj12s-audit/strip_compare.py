import re, sys
def strip(s):
    # remove block comments (incl. doc /-- -/ and /-! -/), non-nested suffices here
    s = re.sub(r'/-.*?-/', '', s, flags=re.S)
    s = re.sub(r'--[^\n]*', '', s)
    lines = [l.rstrip() for l in s.split('\n')]
    return [l for l in lines if l.strip()]
base = '/home/claude/projects/nice/scratchpad/2026-10-research-program/F12S/'
sk = strip(open(base+'sketch/Design.lean').read())
pkg = strip(open(base+'conj12s/F12S/Defs.lean').read()) + strip(open(base+'conj12s/F12S/Inputs.lean').read())
# sketch up to section 7 probes
end = next(i for i,l in enumerate(sk) if l.startswith('theorem jle_mono'))
sk_main = sk[:end]
def norm(ls): return [' '.join(l.split()) for l in ls]
a, b = norm(sk_main), norm(pkg)
import difflib
for l in difflib.unified_diff(a, b, 'sketch(§1-6)', 'Defs+Inputs', lineterm='', n=0): print(l)
# also: sketch §7 lemmas vs Units.lean
sk7 = sk[end:]
un = strip(open(base+'conj12s/F12S/Units.lean').read())
print('==== sketch §7 vs Units.lean')
for l in difflib.unified_diff(norm(sk7), norm(un), 'sketch§7', 'Units', lineterm='', n=0): print(l)
