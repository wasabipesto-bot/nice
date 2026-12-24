"""Round 9 check files (builder B): R9CheckFrozen (each frozen type of the sketch, verbatim, `:= @thm`),
R9CheckAllA (axioms, before the structure exists), R9CheckAll (the same plus the headlines)."""
import os, re
F = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SK = [os.path.join(F, 'sketch/round9', f) for f in ('R9Layer.lean', 'R9Final.lean')]
frozen = []
for p in SK:
    s = open(p, encoding='utf-8').read()
    for m in re.finditer(r'^theorem (\S+)(.*?):= by\n  sorry', s, re.M | re.S):
        name, rest = m.group(1), m.group(2)
        depth, cut = 0, None
        for i, ch in enumerate(rest):
            if ch in '([{⟨': depth += 1
            elif ch in ')]}⟩': depth -= 1
            elif ch == ':' and depth == 0 and rest[i:i+2] != ':=':
                cut = i; break
        binders, typ = rest[:cut].strip(), rest[cut+1:].strip()
        frozen.append((name, binders, typ))
assert len(frozen) == 18, len(frozen)
IMPS = ['R9A1Master', 'R9B2Split', 'R9B4Line', 'R9C1Fej', 'R9C2Alg', 'R9C5Tent', 'R9D2Arcs', 'R9D3Shift',
        'R9D3Master', 'R9F_RoundLedger', 'R9M3']
out = ['import ' + i for i in IMPS]
out += ['', '/-! Round 9: each of the 18 frozen statements of `sketch/round9/R9Layer.lean`, `R9Final.lean`, type copied',
        'verbatim by `F12S/r9-work/gen/gen_check9.py`, checked against the proved theorem. WAITS FOR build/R9M3.olean. -/',
        '', 'set_option autoImplicit false', '', 'namespace F12S.R9', '', 'open Real Finset F12S F12S.R8', '']
for name, b, t in frozen:
    out.append(f'example : ∀ {b}, {t} := @{name}' if b else f'example : {t} := @{name}')
    out.append('')
out.append('end F12S.R9')
open(os.path.join(F, 'r9-work/src/R9CheckFrozen.lean'), 'w').write('\n'.join(out) + '\n')
ax = ['F12S.R9.c12_62_M3', 'F12S.R9.c12_62_M3_of', 'F12S.R9.c12_62_M3_of_C6', 'F12S.R9.l6_cases_ok',
      'F12S.R9.l6_cover', 'F12S.R9.l9_rounds_ok', 'F12S.R9.l9_rounds_first', 'F12S.R9.l9_rounds_link',
      'F12S.R9.l9_rounds_nonempty', 'F12S.R9.l9_rounds_final_dirs', 'F12S.R9.l6_cover_l9', 'F12S.R9.ledger62',
      'F12S.R9.P62.progs_ok', 'F12S.R9.P62.progs_all']
master = [l.split()[1] for l in open(os.path.join(F, 'r9-work/src/R9D3Master.lean'), encoding='utf-8')
          if re.match(r'^(theorem|lemma) ', l)]
ax += ['F12S.R6.' + n for n in master]  # R9D3Master is in namespace F12S.R6
ax += ['F12S.R9.' + n for n, _, _ in frozen]
def body(extra):
    return [f'#print axioms {a}' for a in extra + ax]
hdrA = IMPS + []
A = ['import ' + i for i in IMPS] + ['', '-- R9CheckAllA: the round-9 axioms before the structure exists (WAITS FOR build/R9M3.olean)', ''] + body([])
open(os.path.join(F, 'r9-work/src/R9CheckAllA.lean'), 'w').write('\n'.join(A) + '\n')
B = ['import F12S.Remaining15n'] + ['import ' + i for i in IMPS] + ['', '-- R9CheckAll: the headlines and the round-9 axioms (WAITS FOR F12S.Remaining15n in the package)', ''] + \
    body(['F12S.conj12_of_remaining15', 'F12S.conj12_of_remaining15n', 'F12S.remaining15_of_remaining14',
          'F12S.remaining15n_of_remaining15'])
open(os.path.join(F, 'r9-work/src/R9CheckAll.lean'), 'w').write('\n'.join(B) + '\n')
print(len(frozen), 'frozen;', len(ax), 'axiom lines in A;', len(ax) + 4, 'in All')
