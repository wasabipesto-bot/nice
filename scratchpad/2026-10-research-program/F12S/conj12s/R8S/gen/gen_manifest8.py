# gen_manifest8.py (builder F, round 8, leg F-AUD8): pkg/MANIFEST-R8.txt from gen/man/order8.tsv (the union of the
# import closures, by builder D's manifest.py on eventeo, of R8SLedgerRows, R8SFinal, R8SRanks, R8SFcut, R8SExtract,
# R8SPass, R8SPair, R8SCrossStage, minus the closure of R7M3), the measured costs below and the open legs.
# usage (ivory, light): python3 -I gen/gen_manifest8.py
import hashlib
rows = [l.rstrip('\n').split('\t') for l in open('gen/man/order8.tsv') if l.strip()]
import re as _re
def kcount(m):   # actual uses (a theorem's proof), not mentions in comments
    t = open('src/%s.lean' % m, encoding='utf-8').read()
    return len(_re.findall(r'(?m)(:= by decide \+kernel|^\s+decide \+kernel\s*$)', t))
rows = [[m, l, h, str(kcount(m))] for m, l, h, k in rows]
rows.append(['R8SLink', str(open('src/R8SLink.lean').read().count('\n')), hashlib.sha256(open('src/R8SLink.lean', 'rb').read()).hexdigest(), '0'])
M = {'R8SCheck': ('0.6', '484', 'F'), 'R8SData': ('24.6', '1311', 'F, generated'), 'R8SDataOK': ('1.0', '496', 'F'),
     'R8SDefs': ('5.2', '6538', 'A'), 'R8SCheckSoundA': ('8.8', '6587', 'F'), 'R8SCheckSoundB': ('7.2', '6582', 'F'),
     'R8SCheckSoundC': ('44.9', '6723', 'F'), 'R8SLedgerRows': ('4.9', '6584', 'F'), 'R8SDefs2': ('5.0', '6516', 'E'),
     'R8SFinal': ('6.0', '6600', 'D'), 'R8SVanish': ('6.1', '6566', 'A'), 'R8STest': ('42.8', '6755', 'A'),
     'R8SMiddle': ('29.1', '', 'E'), 'R8SPair': ('32.0', '', 'E'), 'R8SCross': ('9.1', '', 'E'),
     'R8SCrossStage': ('39.4', '', 'E'),
     'R8SLink': ('5.1', '6587', 'D (imports F12S.Remaining11, R8SDefs); compiled by F 2026-12-23 20:10:24 UTC, exit 0')}
for i in range(10):
    M['R8STab_%d' % i] = ('2.9', '655', 'F, generated')
RT = {0: (4.2, 603, 5.8, 879, 10.8, 1246), 1: (3.7, 612, 5.3, 877, 11.0, 1250), 2: (3.8, 599, 6.2, 880, 11.2, 1250),
      3: (4.0, 605, 6.1, 877, 11.3, 1249), 4: (4.0, 605, 6.0, 877, 11.3, 1247), 5: (3.9, 603, 5.9, 878, 10.4, 1248),
      6: (4.2, 602, 6.0, 879, 11.3, 1248)}
for k, (a, pa, e, pe, z, pz) in RT.items():
    M['R8SRows_%d' % k] = (str(a), str(pa), 'F, generated'); M['R8SRows_%d_e' % k] = (str(e), str(pe), 'F, generated')
    M['R8SRows_%d_z' % k] = (str(z), str(pz), 'F, generated')
OPEN = {'R8SRanks': 'OPEN: leg S3, builder G (no olean yet); drops `hS3` of `test_sep\'`',
        'R8SExtract': 'OPEN: leg S8 (T2), builder E (no olean yet); drops `hT2` of `stage_extract_H`',
        'R8SExtractCore': 'part of leg S8 (T2), builder E',
        'R8SPass': 'OPEN: leg S9, builder A (S5 `stage_extract_H` with hT2; S6 in progress); gives `stage_pass2`',
        'R8SFcut': 'leg S4, builder B: DONE 19:53 UTC (NOTES-B)',
        'R8STest': 'leg S7, builder A: DONE with `hS3` open (drops when S3 is DONE)',
        'R8SCrossStage': 'leg S10, builder E: `stage_cross_H` with T1, S6 as hypotheses (drop when S7 without hS3, S9 DONE)',
        'R8SPair': 'leg S11, builder E: `stage_pair_H` with T1, S6 as hypotheses (drop as for S10)',
        'R8SFinal': 'leg S12, builder D: `c12_55s_of_ledger` with hS6, hS7 (primed), hS8 as hypotheses'}
L = []
L.append('MANIFEST-R8.txt -- the modules of round 8 (track S, the field `c12_55s`) beyond rounds 6 and 7 that exist on')
L.append('2026-12-23 ≈ 19:58 UTC, in a valid build order: the union of the import closures (builder D\'s gen/manifest.py over')
L.append('~/research/f12s-r6/src) of R8SLedgerRows, R8SFinal, R8SRanks, R8SFcut, R8SExtract, R8SPass, R8SPair, R8SCrossStage,')
L.append('minus the closure of R7M3 (rounds 6 and 7, F12S/r7-work/pkg/MANIFEST-R7.txt), %d modules. Written by builder F' % len(rows))
L.append('(leg F-AUD8) with gen/gen_manifest8.py. Mathlib, the package (F12S.Endpoints, F12S.Next.C0, …) and Lumen (Windows)')
L.append('are not listed. Plus R8SLink (the link of Field55s to the package field). All sources are in F12S/r8-work/src/')
L.append('(the one source of record; the duplicate copies in gen/lean/ were removed 2026-12-23 ≈ 20:16 UTC). In the build')
L.append('list, not in the closure: R8SCheckAll (after F12S.Remaining14: the 43 axiom lines build-all.sh tests; scratch twin')
L.append('R8SCheckAllH compiled 20:13 UTC, 39 lines, all standard). PROVISIONAL: legs S3, S8 (T2), S9 are open; regenerate then.')
L.append('')
L.append('Columns: module | lines | sha256 | number of `decide +kernel` | measured compile on eventeo (wall s, peak MB, through')
L.append('compile.sh) | builder | state')
L.append('')
nk = 0
for m, lines, sha, k in rows:
    nk += int(k)
    w, p, who = M.get(m, ('', '', '?'))
    cost = ('%s s%s' % (w, (', %s MB' % p) if p else '')) if w else 'not measured (see the builder\'s notes)'
    L.append('%-16s %5s lines | %s | kernel: %s | %s | %s | %s' % (m, lines, sha, k, cost, who, OPEN.get(m, 'built')))
nkf = sum(1 for r in rows if int(r[3]) > 0)
L.append('')
L.append('decide +kernel (uses in proofs): %d in %d files (all builder F\'s: 10 tables, sq55, 7 rows × 3 pieces, complete55). The heaviest kernel' % (nk, nkf))
L.append('file is a central-maxima piece R8SRows_k_z (≈ 11 s, 1.25 GB); a whole row ≈ 20 s (the design expected 75 s).')
L.append('')
L.append('GENERATOR (ours; the contributor\'s bounds.py was read, never run):')
L.append('  gen/gen55.py  sha256 ed87b535c57ffbb1ec123e6ed6803ef2ad07fde4bc24ebc1f5c22ebe5c3edba8')
L.append('  Regenerate (eventeo, a directory holding gen55.py; python3 3.13; deterministic; ≈ 5 s each):')
L.append('    nice -n 10 python3 -I gen55.py out          # out/rows55.json, out/summary55.txt (exact-arithmetic check)')
L.append('    nice -n 10 python3 -I gen55.py emit lean    # lean/R8SData, R8SDataOK, R8STab_0..9, R8SRows_k, _k_z, _k_e')
L.append('  Hand-written by F: R8SCheck, R8SCheckSoundA/B/C, R8SLedgerRows (written by a short inline script from the')
L.append('  table names; its text is the source of record), R8SCheckLedger (axioms).')
L.append('  Integration drafts (F12S/r8-work/pkg/): F12S/Remaining14.lean, build-all.sh, README-R8-draft.md; scratch')
L.append('  R8SIntH (src/) by gen/gen_int8.py.')
L.append('')
L.append('WHAT THE AUDIT MUST CHECK THAT A COMPILE DOES NOT. (1) Rule-5 corrections of round 8 so far: `test_sep\'` = frozen T1')
L.append('+ `2 < f·M55` (A; while S3 is open it also carries `hS3 : S3Est …`, which must disappear); `stage_cross\'` = frozen')
L.append('S7 + `1 ≤ u`, `1 ≤ v` (E; supplied by the field\'s `hu`, `hv`, so `Field55s` is unchanged). Check that the final')
L.append('`c12_55s_of_ledger` application uses no other hypothesis. (2) The checker\'s deviations from bounds.py `cost`: the')
L.append('rank tail `U·u·v + (V − U)·u·K` (K = b₂ + 2b₀, U = min(V, W)) is evaluated at the upper values with')
L.append('`U ≤ min(Vc, Wc)/D`; this is sound only because the checker ALSO verifies `K_up ≤ v_up` (`qle K v` in `errOK`):')
L.append('then `U(v − K) + V·K` is increasing in U, V, K; proved in `rowErr_of_check` (`t4`). The series bounds use')
L.append('R6Enc\'s `coefU` (Taylor sine on the 2^64 grid, π from Mathlib\'s 20-digit brackets), the central maximum')
L.append('yy₂₅ = 1/(25π) ≤ Y25/D, roots by certificates (Ac⁴·M ≥ 7Q²D⁴ etc.), exact rationals, no rounding down. (3)')
L.append('Margins: rows 3 and 4 (tags 3, 4: Q₊ = 80, β with Q ≥ 4 resp. t ≥ 14, the same parameters) have the least room,')
L.append('err 67,473 ppm against w − p = 70,000 ppm (3.6 %); the rest ≥ 24 %; interior and cross agree with layer I\'s probe')
L.append('(21,367, 22,541 ppm). (4) Where the 7 rows come from: the table of divisor-ranks PROOF.md §5.3 (`table55` in')
L.append('R8SDefs: tag 0 extraction with left side (w − p)·λ, λ = `lam55` of XII15 Lemma F (ii) at a₀ = .026, Q₁ = 80, with')
L.append('10 for π²; tags 1–4 the second pass (α, β Q = 3, β Q ≥ 4, β t ≥ 14); tag 5 the cross test; tag 6 the interior')
L.append('test); `complete55` (kernel) checks that each table entry has a row with exactly its parameters and left side;')
L.append('the audit must compare `table55` with the text\'s table and the error bound `Err` with divisor-ranks §1 (1).')
open('pkg/MANIFEST-R8.txt', 'w').write('\n'.join(L) + '\n')
print(len(rows), nk, nkf)
