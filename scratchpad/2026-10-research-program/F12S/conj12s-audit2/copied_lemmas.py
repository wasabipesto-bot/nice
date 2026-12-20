# Compare the five length lemmas in PropV.lean with F12/conj12p/F12/Digits.lean, declaration text after stripping
# comments; prints each name and whether the bodies are identical (modulo whitespace).
import re, sys
def decls(path):
    s = open(path).read()
    s = re.sub(r'/-.*?-/', '', s, flags=re.S)
    s = re.sub(r'--[^\n]*', '', s)
    out = {}
    parts = re.split(r'\n(?=(?:theorem|lemma|def|private theorem|@\[)\s)', s)
    for p in parts:
        m = re.match(r'(?:theorem|lemma)\s+(\S+)', p.strip())
        if m:
            body = p.strip()
            body = re.split(r'\n(?:end |namespace |/-!|section |open )', body)[0]
            out[m.group(1)] = ' '.join(body.split())
    return out
a = decls(sys.argv[1]); b = decls(sys.argv[2])
for n in ['len_sq_ge', 'len_sq_le', 'len_cu_ge', 'len_cu_le', 'nice_len']:
    print(n, 'in-PropV' if n in a else 'MISSING-PropV', 'in-Digits' if n in b else 'MISSING-Digits',
          'IDENTICAL' if a.get(n) == b.get(n) else 'DIFFERENT')
    if a.get(n) != b.get(n):
        print('  PropV :', a.get(n)); print('  Digits:', b.get(n))
