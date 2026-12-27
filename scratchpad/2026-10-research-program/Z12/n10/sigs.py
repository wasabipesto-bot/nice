# N10: list the declarations of the port (new side of the patch) whose signature carries a one-prime hypothesis.
# Reads the patch as data (path argument); prints file, declaration name, and which markers its signature has.
import re, sys
path = sys.argv[1]
cur_file = None; out = []
lines = open(path, encoding='utf-8').read().split('\n')
i = 0
decl_re = re.compile(r'^[+ ](?:private |protected |noncomputable )*(theorem|lemma|def|structure|abbrev|instance)\s+(\S+)')
markers = {'Prime': re.compile(r'\.Prime|Nat\.Prime|Prime '), 'b=p^': re.compile(r'\b(b|B\.b)\s*=\s*\(?[pPq][₀0]?\)?\s*\^'),
           'PScale': re.compile(r'PScale'), 'ppScale': re.compile(r'ppScale|pp_'), 'dvd_prime_pow': re.compile(r'dvd_prime_pow'),
           'family_primePow': re.compile(r'family_primePow')}
while i < len(lines):
    l = lines[i]
    if l.startswith('diff '): cur_file = l.split()[-1].split('/')[-1]
    m = decl_re.match(l)
    if m:
        sig = [l]; j = i + 1
        while j < len(lines) and ':=' not in sig[-1] and j < i + 14 and not lines[j].startswith('diff '):
            if not lines[j].startswith('-'): sig.append(lines[j])
            j += 1
        text = ' '.join(sig)
        hit = [k for k, r in markers.items() if r.search(text)]
        if hit: out.append((cur_file, m.group(2), ','.join(hit)))
    i += 1
for f, n, h in out: print(f"{f}\t{n}\t{h}")
print("total", len(out))
