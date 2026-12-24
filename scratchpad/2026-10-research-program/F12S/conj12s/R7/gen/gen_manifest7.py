# gen_manifest7.py (builder F, round 7, leg F-AUD7): MANIFEST-R7.txt from the import closures of R7M3 and R6M3
# (builder D's gen/manifest.py run on eventeo over ~/research/f12s-r6/src) and the measured compile costs below.
# usage (ivory, light): python3 -I gen/gen_manifest7.py gen/manifest_R7M3.tsv gen/manifest_R6M3_now.tsv pkg/MANIFEST-R7.txt
import sys
r7, r6, out = sys.argv[1:4]
six = {l.split('\t')[0] for l in open(r6) if l.strip()}
rows = [l.rstrip('\n').split('\t') for l in open(r7) if l.strip()]
new = [r for r in rows if r[0] not in six]
import re as _re
def kcount(m):   # actual uses (a theorem's proof), not mentions in comments
    t = open('src/%s.lean' % m, encoding='utf-8').read()
    return len(_re.findall(r'(?m)(:= by decide \+kernel|^\s+decide \+kernel\s*$)', t))
new = [[m, l, h, str(kcount(m))] for m, l, h, k in new]
new.append(['R7Link', '26', '487b66ffaf8075ff17a6153f12e289fdcd9f8ed2338a405831126c44416c09de', '0'])
# measured (wall s, peak MB, who/notes) from the builders' notes; '' = not compiled yet
M = {
 'R7Check69M9': ('0.4', '469', 'F'), 'R7Data9': ('55.0', '2992', 'F, generated'), 'R7Tables9': ('9.8', '803', 'F, generated'),
 'R7Rows9_1': ('2.8', '685', 'F'), 'R7Rows9_1_n4': ('17.5', '1986', 'F'), 'R7Rows9_1_n56': ('12.4', '1315', 'F'),
 'R7Rows9_2': ('2.9', '687', 'F'), 'R7Rows9_2_n4': ('17.9', '2004', 'F'), 'R7Rows9_2_n56': ('13.6', '1457', 'F'),
 'R7Rows9_3': ('2.9', '689', 'F'), 'R7Rows9_3_n4': ('17.6', '2000', 'F'), 'R7Rows9_3_n56': ('13.5', '1459', 'F'),
 'R7Rows9_4': ('2.8', '685', 'F'), 'R7Rows9_4_n4': ('17.5', '1988', 'F'), 'R7Rows9_4_n56': ('13.4', '1457', 'F'),
 'R7Rows9_5': ('2.8', '685', 'F'), 'R7Rows9_5_n4': ('17.2', '2000', 'F'), 'R7Rows9_5_n56': ('13.2', '1458', 'F'),
 'R7Tabs9A': ('30.3', '1363', 'F'), 'R7Tabs9B': ('37.5', '1410', 'F'), 'R7Defs': ('5.1', '6523', 'E'),
 'R7Check69M9SoundA': ('11.6', '6571', 'F'), 'R7Check69M9SoundB': ('16.0', '6598', 'F'),
 'R7Check69M9SoundC': ('6.5', '6530', 'F'), 'R7Resid9': ('5.1', '6579', 'F'),
 'R7Check69M9SoundI': ('16.6', '6600', 'C'), 'R7Check69M9SoundT': ('4.9', '6500', 'C'), 'R7Check69M9SoundJ': ('5.4', '6600', 'C'),
 'R7CheckLine9': ('0.4', '467', 'B'), 'R7CheckLine9Sound': ('35.8', '6593', 'B'), 'R7Lines9_0': ('82.8', '7772', 'B'),
 'R7Lines9_1': ('41.8', '7405', 'B'), 'R7Lines9': ('4.4', '6517', 'B'), 'R7Cover': ('4.7', '6530', 'B'),
 'R7RowM': ('32.8', '6642', 'F'), 'R7Field69big': ('4.7', '6553', 'F'), 'R7LineM': ('39.8', '6767', 'E'),
 'R7Assembly': ('', '', 'E (NOTES-E leg 1)'), 'R7Final': ('4.3', '6528', 'E'), 'R7Ledger': ('4.4', '6543', 'E'),
 'R7Data9Eq': ('19.7', '2300', 'C'), 'R7Rows9Ok': ('5.3', '6600', 'C'), 'R7M3H': ('5.2', '6630', 'G'),
 'R7M3': ('', '', 'G; NOT compiled: needs build/R6M3.olean'),
 'R7Link': ('5.6', '6583', 'D (imports F12S.Remaining11, R7Defs); compiled by F 2026-12-23 20:09:21 UTC, exit 0'),
}
GEN = {'R7Data9': 'emit63.py shared', 'R7Tables9': 'emit63.py tables', 'R7Lines9_0': 'B: genlines9.py',
       'R7Lines9_1': 'B: genlines9.py', 'R7LineM': 'hand-written (B: port_line9.py checked text port)'}
for k in range(1, 6):
    GEN['R7Rows9_%d' % k] = 'emit63.py row %d + split9.py' % (k - 1)
    GEN['R7Rows9_%d_n4' % k] = GEN['R7Rows9_%d_n56' % k] = 'split9.py'
L = []
L.append('MANIFEST-R7.txt -- every module the final theorem of round 7 (`F12S.R7.c12_63i_M3 : Field67 → Field68 →')
L.append('Field63`, src/R7M3.lean) depends on BEYOND round 6 (F12S/r6-work/pkg/MANIFEST-R6.txt: the 222-module closure')
L.append('of R6M3, unchanged), in a valid build order: the import closure of R7M3 in ~/research/f12s-r6/src, depth-first')
L.append('(builder D\'s gen/manifest.py, run on eventeo 2026-12-23 ≈ 19:47 UTC), minus the 222 modules of R6M3, plus R7Link (the\n'
         'link to the package\'s fields; audit defect D1). %d modules. All sources are in F12S/r7-work/src/ (the one source\n'
         'of record; R7Data9, R7Tables9 were moved there from gen/lean/ on 2026-12-23 ≈ 20:15 UTC, sha256 unchanged, audit D5).\n'
         'Not in the closure but in the build list: R7CheckAll (after F12S.Remaining13: prints the 48 axiom lines that\n'
         'build-all.sh tests, audit D2; scratch twin R7CheckAllH compiled 20:12:43 UTC, 46 lines, all standard).' % len(new))
L.append('Written by builder F (leg F-AUD7) with gen/gen_manifest7.py. Mathlib and the package modules are not listed.')
L.append('')
L.append('Columns: module | lines | sha256 | number of `decide +kernel` | measured compile on eventeo (wall s, peak MB; through')
L.append('compile.sh, i.e. including the ≈ 4–5 s / 6.5 GB of a Mathlib import) | builder | generator')
L.append('')
nk = 0
for m, lines, sha, k in new:
    w, p, who = M.get(m, ('', '', '?'))
    nk += int(k)
    cost = ('%s s, %s MB' % (w, p)) if w else 'not measured here'
    L.append('%-20s %5s lines | %s | kernel: %s | %s | %s | gen: %s' % (m, lines, sha, k, cost, who, GEN.get(m, 'hand-written')))
L.append('')
L.append('decide +kernel in round 7 beyond round 6 (uses in proofs, not mentions): %d (in %d files). Kernel-heavy files: R7Lines9_0 (82.8 s, 7.8 GB, the' % (nk, sum(1 for r in new if int(r[3]) > 0)))
L.append('largest), R7Lines9_1 (41.8 s), R7Tabs9A/B (30–38 s), R7Data9Eq (19.7 s), R7Rows9_k_n4 (≈ 18 s), R7Rows9_k_n56 (≈ 13 s).')
L.append('Total for round 7 beyond round 6 from empty: ≈ 12 min of compiles (sum of the measured walls ≈ %.0f s).' %
         sum(float(M[r[0]][0]) for r in new if M.get(r[0], ('',))[0]))
L.append('')
L.append('GENERATORS (ours; the contributor\'s scripts are never run). sha256 of the copies in F12S/r7-work/gen/:')
for f, s in [('gen63.py', '69b171318397a43ae5e5056e2e4a6e06b035dc5c290650ef37677c470174b415'),
             ('emit63.py', 'd732e05e5930f4e7625021618d98b44128b34d0bf6077446eeb87ddf17198091'),
             ('split9.py', 'c4b7b38726d82aca4c783a15adf1355d7de6cb35c0f239985216100a8a2b49ca'),
             ('choices63.txt', '414d4fdd3d9b108203ef2e593f3cc6e0bfa0be852fda3779c42a45a9eead7f9d'),
             ('genlines9.py (builder B)', '03f8e5bb77de8b01cb740f08f64aa3d8e41a70c9f4f07b3b5a851d6d790ee44c'),
             ('port_line9.py (builder B)', '83990e09c21e42b422849c84f1662c51518d99fdfc55359852879a8d74287686'),
             ('gen_remaining13.py (builder E)', 'ffc79230f0e9c73c4e2e4721b5acf145860bfd1825a63dbfa0ebe6339835e234'),
             ('gen_build_all7.py (builder E, superseded by gen_build_all7f.py)', '6115ff2bd43647b9f79baea84a480b986d63c676e76f6e039390c1314135fd04'),
             ('gen_build_all7f.py (builder F, writes pkg/build-all.sh)', 'a43219c1cb98e807b933bf48a92edc0de71bccdced2232fcdbe89148bbd18d4a'),
             ('gen_manifest7.py (builder F, writes this file; its own hash is in NOTES-F.md)', 'see NOTES-F.md')]:
    L.append('  gen/%-62s sha256 %s' % (f, s))
L.append('  Regenerate the rows at 10⁹ (eventeo, a directory holding gen63.py, emit63.py, choices63.txt; python3 3.13;')
L.append('  emit63.py imports gen63, so run it WITHOUT -I; deterministic; ≈ 10 s in all):')
L.append('    nice -n 10 python3 -I gen63.py choices63.txt out           # out/rows.json, out/summary.txt (exact-arithmetic check)')
L.append('    nice -n 10 python3 emit63.py choices63.txt lean shared       # lean/R7Data9.lean (+ R7Ent9.lean, unused)')
L.append('    nice -n 10 python3 emit63.py choices63.txt lean tables       # lean/R7Tables9.lean')
L.append('    for k in 0 1 2 3 4; do nice -n 10 python3 emit63.py choices63.txt lean row $k; done   # lean/R7Rows9_1..5')
L.append('    cd F12S/r7-work && python3 -I gen/split9.py                  # src/R7Rows9_k, _k_n4, _k_n56 from gen/lean/R7Rows9_k')
L.append('  (R7Data9, R7Tables9 are emitted to lean/ and kept in src/ unchanged; split9.py rewrites only the rows.)')
L.append('  R7Tabs9A/B were written by a 10-line inline script (text in NOTES-F.md is the source of record: the theorem lines')
L.append('  `sqOK sq9`, `sq64OK sq64_9`, `tabOK sq9 <table>` for the 9 tables). Lines: builder B, gen/genlines9.py (NOTES-B.md).')
L.append('')
L.append('WHAT THE AUDIT MUST CHECK THAT A COMPILE DOES NOT. (1) The split of the constant 16·10⁶: `SideOK` (PG (3), the')
L.append('window inequality) stays at 16·10⁶ everywhere (round 6\'s `master`/`master_gen` are used unchanged and need only')
L.append('16·10⁶ ≤ m); it becomes `M`/`Mc` exactly in Z₀ = ⌊M/e₊⌋, the constants S and b₀ (N2), the elimination bound')
L.append('(N7), the off-line extra of the retests and everything that sees Z₀ through the certificates iZ, A1, V3, lZ')
L.append('(`R7Defs` `…M`, `R7RowM` B2, `R7LineM`, the checker `R7Check69M9` and its soundness `R7Check69M9Sound*`); the')
L.append('generator gen63.py makes the same split (M16 in the side conditions, MC = 10⁹ elsewhere). The fidelity')
L.append('lemmas `okM_16` (R7RowM) and `line_okM_16` (R7LineM) show the M-forms equal round 6\'s at M = 16·10⁶. (2)')
L.append('`R7Data9Eq` proves `pp9 = pp69`, `cls9 = cls69` by the kernel: that is what lets round 6\'s `pp69_facts` (prime')
L.append('powers, minFac, log certificates) and `cls69_cert` (class certificate of N4) serve for the rows at 10⁹, whose')
L.append('shared data was regenerated by our emit63.py (identical text up to names). (3) The tightest margin: row')
L.append('(4,4,1,6) passes the far-direction test of N6 by .000014 on μ = .001777 (0.78 %), in the checker\'s exact')
L.append('integer/rational arithmetic (`farOK`: 10/(3π³·min(h,c)·33²) < μ with 1/π³ ≤ piDen³/piLoN³ and the generator\'s μ,')
L.append('itself the slack of the N5 budget with every series bounded by rounded-up D-grid tables); it rests on the')
L.append('soundness of `farOK` (D\'s `far_sound`) and of N5 (`budget_soundM`, `tail_soundM`), not on floating point. (4) The')
L.append('derivation\'s inputs: `c12_63i_M3` takes `Field67`, `Field68`, which are definitionally the package\'s fields')
L.append('`c12_67`, `c12_68` (compiled in `R7Link.lean`: `link67`, `link68`, `link63`, `link63\'`; and in G\'s `R7CheckM3H`), and nothing')
L.append('else of the written record; check that no other field of `Remaining13` is used in round 7\'s files. (5) Rule-5')
L.append('changes of round 7: `Cover63\'`, `Ledger63\'` (guard 1 ≤ cap, NOTES-E), statements otherwise as sketched.')
open(out, 'w').write('\n'.join(L) + '\n')
print(len(new), 'modules,', nk, 'decide +kernel')
