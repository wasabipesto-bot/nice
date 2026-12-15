"""conj6k2: writes the per-exponent Lean modules (standard library only; run on eventeo, never on ivory).

  python3 -I gen/mkk.py write          write C6K2/G<k>_*.lean, C6K2/K<k>_*.lean, C6K2/Final<k>.lean for every k
  python3 -I gen/mkk.py check          write nothing; exit 1 unless every committed file is reproduced byte for byte
  python3 -I gen/mkk.py modules <k>    print the build order for k: one "<module> <core|mathlib>" per line
  python3 -I gen/mkk.py benes <k>      print the arguments of gen/benes for k (the PR 6 row) and the expected line

Layout per k (chosen from S = (k+1) 2^k / 8 bytes and the leg's growth laws, ASSESS/C6-KERNEL2.md):
  word parts = spread steps per part, top first, summing to k (`spreadD`); chunks = network stages per kernel
  declaration, summing to 2k - 1 (packed masks, `#c6pchunk`).
Modules for k (all generated):
  G<k>_p   literal d0 := pre k l2 root<k>              K<k>_p   pre k l2 root<k> == d0
  G<k>_w<i> literal d<i> := spreadD k t u d<i-1>      K<k>_w<i> spreadD k t u d<i-1> == d<i>
  G<k>_pk  pack literals p_P<q> (masks, from cert/m<k>.bin)
  G<k>_n<i> stage list c<i>_L and literal c<i>         K<k>_n<i> runL k c<i>_L c<i-1> == c<i>   (c0 = d<last>)
  K<k>_f   fin k l2 l3 root<k> c<last> = true
  Final<k> (Mathlib) the glue: C6K2.root_spec_<k>, C6K2.witness_<k>.
Style 2 (k in STYLE2, the k = 26 leg): G<k>_pk reads the pack literals from cert/p<k>_<q>.bin (`#c6packf`, files
written by gen/pack.c), and K<k>_f is replaced by
  K<k>_fa  finA k l2 l3 root<k> = true      K<k>_fs  sorted2 k (k+1) c<last> = true
  K<k>_fc  3 * 2^k ≤ 4 * changes2 k (k+1) c<last>
glued in Final<k> by C6K2.fin_of_parts (FinSplit.lean, proved for all inputs).
Style 3 (k in STYLE3 = {21, 27}, the k = 27 leg; files3, ROWS3): the root is a literal (G<k>_r, `#c6rootf`), and
  K<k>_q2  R*R == q2     K<k>_q3  q2*R == q3     K<k>_p  q2 + (q3 <<< k l2) == d0          (glue: pre_of_parts)
  K<k>_fa1/fa2/fa3  finA1/finA2/finA3 = true                                                (glue: finA_of_parts)
  K<k>_o  ones k (k+1) == o   K<k>_g  o <<< k == g   K<k>_pv  prev2 k (k+1) c<last> == pv
  K<k>_fs, K<k>_fc  the rest of sorted2 and changes2 on (c<last>, o, g, pv)  (glue: sorted2_of_parts, changes2_of_parts)
  (k = 21 only: K21_r  root21 == L21.rootL). Glue lemmas in Split3.lean, proved for all inputs.
  python3 -I gen/mkk.py style3 <k>   exit 0 iff k is built in style 3
"""
import os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
PKG = os.path.dirname(HERE)

# k: (row m s f A B Delta M C of contrib-checks/pr6/rows.txt, l2, l3, D, word parts, network chunks)
ROWS = {
    21: ((86, 4820, 18, 3467995752563, 884997022921, 486947976445, 4398042316801, 50955817537),
         838861, 1258291, 1622548, [21], [41]),
    22: ((168, 4904, 9410, 591019352364, 1905578108520, 5850905884395, 5864059218603, 4444741919241),
         1677722, 2516582, 3285910, [22], [22, 21]),
    23: ((235, 6835, 588, 62659206565529, 37468663874215, 54679758997952, 70368727400449, 39067297021047),
         3355443, 5033165, 6656976, [8, 8, 7], [12, 11, 11, 11]),
    25: ((310, 20950, 32, 395437125706551, 1038077503117858, 875341588590803, 1125899839733761, 300155747196908),
         13421773, 20132659, 27131324, [5, 5, 5, 5, 5], [3] * 16 + [1]),
    26: ((138, 95145, 49667, 35860159681736, 241817504427739, 1501057828696815, 1501199831050923, 11784940825355),
         26843546, 40265318, 52777706, [3] * 8 + [2], [2] * 25 + [1]),
}

# k = 27 leg, style 3 (k in STYLE3): the root is a literal read from cert/root<k>.bin (written by gen/rootgen.c from
# gen/root<k>.spec; `#c6rootf`); `pre` in three equations (n*n, q2*n, q2 + q3 <<< k l2; `pre_of_parts`); `finA` in
# three (`finA_of_parts`); `sorted2` and `changes2` against the checkpoints o = ones, g = o <<< k, pv = prev2
# (`sorted2_of_parts`, `changes2_of_parts`); all glue lemmas in Split3.lean. For k = 27 the root literal IS
# `C6K2.root27` (the witness, no formula); for k = 21 (the regression) the literal is `C6K2.L21.rootL` and one more
# kernel equation K21_r checks `C6K2.root21 == C6K2.L21.rootL`, so that root_spec_21 keeps its statement.
# k: (l2, l3, D, word parts, network chunks)
ROWS3 = {
    21: (838861, 1258291, 1622548, [1, 1, 19], [1, 1, 39]),
    27: (53687091, 80530637, 101716160, [1] * 27, [1] * 53),
}

# Exponents built with the k = 26 leg's code paths (style 2): masks packed outside the interpreter by gen/pack.c
# and read by `#c6packf` (G<k>_pk), and `fin` checked in three declarations K<k>_fa, K<k>_fs, K<k>_fc glued by the
# proved lemma `C6K2.fin_of_parts` (FinSplit.lean). k = 21 uses them as the regression of the new paths; the
# files of k = 22, 23, 25 are unchanged (style 1, byte for byte those of conj6k2).
STYLE2 = {26}
STYLE3 = {21, 27}   # k = 27 leg: k = 21 moved from style 2 to style 3 (the regression of the new paths)

OPT = 'set_option maxRecDepth 100000\n'


def files3(k):
    """style 3 (k = 27 leg); see ROWS3."""
    l2, l3, D, wp, nc = ROWS3[k]
    assert l2 + l3 == 2 ** k and sum(wp) == k and sum(nc) == 2 * k - 1
    L = 'C6K2.L%d.' % k
    R = 'C6K2.root27' if k == 27 else L + 'rootL'
    hdr = ('/-! conj6k2, k = %d, generated by gen/mkk.py (style 3, k = 27 leg: root literal from cert/root%d.bin, '
           'pre in three, finA in three, sorted2/changes2 against checkpoints; word parts %s, network chunks %s). -/\n'
           % (k, k, ','.join(map(str, wp)), ','.join(map(str, nc))))
    out = {}
    order = []

    def mod(name, text, kind='core'):
        out[name] = text
        order.append((name, kind))

    def kmod(name, prevG, thm, extra=''):
        mod(name, 'import C6K2.%s\n' % prevG + extra + hdr + OPT + thm + ' := by decide +kernel\n')

    mod('G%d_r' % k, 'import C6K2.Gen\n' + hdr + '#c6rootf %s %d "cert/root%d.bin"\n' % (R, k, k))
    prevG = 'G%d_r' % k
    if k != 27:
        kmod('K%d_r' % k, prevG, 'theorem %shr : (C6K2.root%d == %s) = true' % (L, k, R),
             'import C6K2.Roots\n')
    mod('G%d_q2' % k, 'import C6K2.%s\n' % prevG + hdr + '#c6mul %sq2 %s %s\n' % (L, R, R))
    kmod('K%d_q2' % k, 'G%d_q2' % k, 'theorem %shq2 : (%s * %s == %sq2) = true' % (L, R, R, L))
    mod('G%d_q3' % k, 'import C6K2.G%d_q2\n' % k + hdr + '#c6mul %sq3 %sq2 %s\n' % (L, L, R))
    kmod('K%d_q3' % k, 'G%d_q3' % k, 'theorem %shq3 : (%sq2 * %s == %sq3) = true' % (L, L, R, L))
    mod('G%d_p' % k, 'import C6K2.G%d_q3\n' % k + hdr + '#c6pre3 %sd0 %sq2 %sq3 %d %d\n' % (L, L, L, k, l2))
    kmod('K%d_p' % k, 'G%d_p' % k, 'theorem %shp : (%sq2 + (%sq3 <<< (%d * %d)) == %sd0) = true' % (L, L, L, k, l2, L))
    prevG = 'G%d_p' % k
    t = k
    parts = []
    for i, u in enumerate(wp, 1):
        t -= u
        parts.append((t, u))
        g = 'G%d_w%d' % (k, i)
        mod(g, 'import C6K2.%s\n' % prevG + hdr + '#c6spread %sd%d %sd%d %d %d %d\n' % (L, i, L, i - 1, k, t, u))
        kmod('K%d_w%d' % (k, i), g, 'theorem %shw%d : (C6K2.spreadD %d %d %d %sd%d == %sd%d) = true'
             % (L, i, k, t, u, L, i - 1, L, i))
        prevG = g
    P = len(wp)
    npk = (2 * k - 2) // (k + 1) + 1
    g = 'G%d_pk' % k
    mod(g, 'import C6K2.%s\n' % prevG + hdr +
        ''.join('#c6packf %sp %d "cert/p%d_%d.bin" %d\n' % (L, k, k, q, q) for q in range(npk)))
    prevG = g
    prevc = '%sd%d' % (L, P)
    s = 0
    for i, z in enumerate(nc, 1):
        g = 'G%d_n%d' % (k, i)
        mod(g, 'import C6K2.%s\n' % prevG + hdr + '#c6pchunk %sc%d %s %d %d %d %sp\n' % (L, i, prevc, k, s, s + z, L))
        kmod('K%d_n%d' % (k, i), g, 'theorem %shs%d : (C6K2.runL %d %sc%d_L %s == %sc%d) = true'
             % (L, i, k, L, i, prevc, L, i))
        prevG = g
        prevc = '%sc%d' % (L, i)
        s += z
    C = len(nc)
    y = '%sc%d' % (L, C)
    mod('G%d_o' % k, 'import C6K2.%s\n' % prevG + hdr + '#c6ones %so %d\n' % (L, k))
    kmod('K%d_o' % k, 'G%d_o' % k, 'theorem %sho : (C6K2.ones %d (%d+1) == %so) = true' % (L, k, k, L))
    mod('G%d_g' % k, 'import C6K2.G%d_o\n' % k + hdr + '#c6shl %sg %so %d\n' % (L, L, k))
    kmod('K%d_g' % k, 'G%d_g' % k, 'theorem %shg : (%so <<< %d == %sg) = true' % (L, L, k, L))
    mod('G%d_pv' % k, 'import C6K2.G%d_g\n' % k + hdr + '#c6prev2 %spv %s %d\n' % (L, y, k))
    kmod('K%d_pv' % k, 'G%d_pv' % k, 'theorem %shpv : (C6K2.prev2 %d (%d+1) %s == %spv) = true' % (L, k, k, y, L))
    last = 'G%d_pv' % k
    kmod('K%d_fa1' % k, last, 'theorem %shfa1 : C6K2.finA1 %d %d %d %s = true' % (L, k, l2, l3, R),
         'import C6K2.Split3\n')
    kmod('K%d_fa2' % k, last, 'theorem %shfa2 : C6K2.finA2 %d %d %s = true' % (L, k, l2, R), 'import C6K2.Split3\n')
    kmod('K%d_fa3' % k, last, 'theorem %shfa3 : C6K2.finA3 %d %d %s = true' % (L, k, l3, R), 'import C6K2.Split3\n')
    kmod('K%d_fs' % k, last, 'theorem %shfs : ((((%s ||| %sg) - %spv) &&& %sg) == %sg) = true' % (L, y, L, L, L, L))
    kmod('K%d_fc' % k, last, 'theorem %shfc : 3 * 2^%d ≤ 4 * (((((((%s ^^^ %spv) ||| %sg) - %so) &&& %sg) >>> %d) '
         '%% ((1 <<< (%d+1)) - 1)))' % (L, k, y, L, L, L, L, k, k))
    # glue
    l = 'L%d.' % k
    r = 'root27' if k == 27 else l + 'rootL'
    sp = '(spread_zero %d %sd%d)' % (k, l, P)
    for i in range(P, 0, -1):
        ti, ui = parts[i - 1]
        top = k if i == 1 else parts[i - 2][0]
        sp = '(spread_chunk (by norm_num : %d + %d = %d) (beq_iff_eq.mp %shw%d) %s)' % (ti, ui, top, l, i, sp)
    hpre = ('(pre_of_parts (k := %d) (l2 := %d) (beq_iff_eq.mp %shq2) (beq_iff_eq.mp %shq3) (beq_iff_eq.mp %shp))'
            % (k, l2, l, l, l))
    hw = '(word2_chain %s %s)' % (hpre, sp)
    lst = '(' + ' ++ ('.join('%sc%d_L' % (l, i) for i in range(1, C + 1)) + ')' * C
    hr = '(beq_iff_eq.mp %shs%d)' % (l, C)
    for i in range(C - 1, 0, -1):
        hr = '(runL_chunk (beq_iff_eq.mp %shs%d) %s)' % (l, i, hr)
    ck = '(beq_iff_eq.mp %sho) (beq_iff_eq.mp %shg) (beq_iff_eq.mp %shpv)' % (l, l, l)
    hf = ('(fin_of_parts (finA_of_parts %shfa1 %shfa2 %shfa3)\n      (sorted2_of_parts (k := %d) (w := %d+1) %s %shfs)\n'
          '      (changes2_of_parts (k := %d) (w := %d+1) %s %shfc))' % (l, l, l, k, k, ck, l, k, k, ck, l))
    imps = ''.join('import C6K2.%s\n' % m for m, _ in order if m.startswith('K'))
    stmt = '3 * 2^%d ≤ 4 * Niceness.distinctLetters (2^%d)' % (k, k)
    proof = ('chain_sound\' %d %d %d %s %s %sd%d %sc%d (by norm_num)\n    %s\n    %s\n    %s'
             % (k, l2, l3, r, lst, l, P, l, C, hw, hr, hf))
    if k == 27:
        about = ('/-! The root `C6K2.root27` is a LITERAL (module G27_r, read from cert/root27.bin, written by '
                 'gen/rootgen.c):\nthe witness. The theorem is about that number whatever its origin (it is the '
                 'block-reset root n_27 of\nC6A/PROOF.md = `F6A.root 27`, cross-checked outside the kernel by '
                 'gen/rootcheck.py, but nothing here\nrelies on that). It satisfies the output condition of '
                 '`Niceness.conj6constructive` at b = 2^27: the kernel\nchecks of the K27_* modules composed with '
                 'the proved soundness lemma `C6K2.chain_sound\'` and the proved glue\nlemmas of FinSplit.lean and '
                 'Split3.lean (the glue never evaluates the numbers). -/\n\n')
        body = 'theorem root_spec_27 : root27 ∈ Niceness.I (2^27) ∧ %s root27 :=\n  %s\n\n' % (stmt, proof)
    else:
        about = ('/-! The root `C6K2.root%d` (Roots.lean, a formula) satisfies the output condition of\n'
                 '`Niceness.conj6constructive` at b = 2^%d: the kernel checks of the K%d_* modules (about the literal '
                 '`L%d.rootL`,\nwhich K%d_r checks equal to the formula) composed with the proved soundness lemma '
                 '`C6K2.chain_sound\'` and\nthe proved glue lemmas of FinSplit.lean and Split3.lean (the glue never '
                 'evaluates the numbers). -/\n\n' % (k, k, k, k, k))
        body = ('theorem root_spec_%d : root%d ∈ Niceness.I (2^%d) ∧ %s root%d := by\n  rw [beq_iff_eq.mp %shr]\n'
                '  exact %s\n\n' % (k, k, k, stmt, k, l, proof))
    mod('Final%d' % k, 'import C6K2.Bridge2\nimport C6K2.FinSplit\nimport C6K2.Split3\n' + imps + '\n' + hdr + about +
        'namespace C6K2\n\n' + body +
        'theorem witness_%d : ∃ n ∈ Niceness.I (2^%d), %s n :=\n  ⟨root%d, root_spec_%d⟩\n\n' % (k, k, stmt, k, k) +
        'end C6K2\n\n#print axioms C6K2.root_spec_%d\n#print axioms C6K2.witness_%d\n' % (k, k) +
        '#print axioms C6K2.fin_of_parts\n#print axioms C6K2.pre_of_parts\n#print axioms C6K2.finA_of_parts\n'
        '#print axioms C6K2.sorted2_of_parts\n#print axioms C6K2.changes2_of_parts\n', 'mathlib')
    return out, order


def files(k):
    if k in STYLE3:
        return files3(k)
    row, l2, l3, D, wp, nc = ROWS[k]
    assert l2 + l3 == 2 ** k and sum(wp) == k and sum(nc) == 2 * k - 1
    st2 = k in STYLE2
    L = 'C6K2.L%d.' % k
    hdr = ('/-! conj6k2, k = %d, generated by gen/mkk.py (word parts %s, network chunks %s%s). -/\n'
           % (k, ','.join(map(str, wp)), ','.join(map(str, nc)),
              '; masks packed by gen/pack.c, fin split in three' if st2 else ''))
    out = {}   # module -> (text, kind)
    order = []

    def mod(name, text, kind='core'):
        out[name] = text
        order.append((name, kind))

    mod('G%d_p' % k, 'import C6K2.Gen\n' + hdr + '#c6pre %sd0 %d %d C6K2.root%d\n' % (L, k, l2, k))
    mod('K%d_p' % k, 'import C6K2.G%d_p\n' % k + hdr + OPT +
        'theorem %shp : (C6K2.pre %d %d C6K2.root%d == %sd0) = true := by decide +kernel\n' % (L, k, l2, k, L))
    prevG = 'G%d_p' % k
    t = k
    parts = []
    for i, u in enumerate(wp, 1):
        t -= u
        parts.append((t, u))
        g = 'G%d_w%d' % (k, i)
        mod(g, 'import C6K2.%s\n' % prevG + hdr + '#c6spread %sd%d %sd%d %d %d %d\n' % (L, i, L, i - 1, k, t, u))
        mod('K%d_w%d' % (k, i), 'import C6K2.%s\n' % g + hdr + OPT +
            'theorem %shw%d : (C6K2.spreadD %d %d %d %sd%d == %sd%d) = true := by decide +kernel\n'
            % (L, i, k, t, u, L, i - 1, L, i))
        prevG = g
    P = len(wp)
    npk = (2 * k - 2) // (k + 1) + 1
    g = 'G%d_pk' % k
    if st2:
        mod(g, 'import C6K2.%s\n' % prevG + hdr +
            ''.join('#c6packf %sp %d "cert/p%d_%d.bin" %d\n' % (L, k, k, q, q) for q in range(npk)))
    else:
        mod(g, 'import C6K2.%s\n' % prevG + hdr +
            ''.join('#c6pack %sp %d "cert/m%d.bin" %d\n' % (L, k, k, q) for q in range(npk)))
    prevG = g
    prevc = '%sd%d' % (L, P)
    s = 0
    for i, z in enumerate(nc, 1):
        g = 'G%d_n%d' % (k, i)
        mod(g, 'import C6K2.%s\n' % prevG + hdr + '#c6pchunk %sc%d %s %d %d %d %sp\n' % (L, i, prevc, k, s, s + z, L))
        mod('K%d_n%d' % (k, i), 'import C6K2.%s\n' % g + hdr + OPT +
            'theorem %shs%d : (C6K2.runL %d %sc%d_L %s == %sc%d) = true := by decide +kernel\n'
            % (L, i, k, L, i, prevc, L, i))
        prevG = g
        prevc = '%sc%d' % (L, i)
        s += z
    C = len(nc)
    if st2:
        mod('K%d_fa' % k, 'import C6K2.%s\nimport C6K2.FinSplit\n' % prevG + hdr + OPT +
            'theorem %shfa : C6K2.finA %d %d %d C6K2.root%d = true := by decide +kernel\n' % (L, k, l2, l3, k))
        mod('K%d_fs' % k, 'import C6K2.%s\n' % prevG + hdr + OPT +
            'theorem %shfs : C6K2.sorted2 %d (%d+1) %sc%d = true := by decide +kernel\n' % (L, k, k, L, C))
        mod('K%d_fc' % k, 'import C6K2.%s\n' % prevG + hdr + OPT +
            'theorem %shfc : 3 * 2^%d ≤ 4 * C6K2.changes2 %d (%d+1) %sc%d := by decide +kernel\n' % (L, k, k, k, L, C))
    else:
        mod('K%d_f' % k, 'import C6K2.%s\n' % prevG + hdr + OPT +
            'theorem %shf : C6K2.fin %d %d %d C6K2.root%d %sc%d = true := by decide +kernel\n' % (L, k, l2, l3, k, L, C))
    # glue
    l = 'L%d.' % k
    sp = '(spread_zero %d %sd%d)' % (k, l, P)
    for i in range(P, 0, -1):
        ti, ui = parts[i - 1]
        top = k if i == 1 else parts[i - 2][0]
        sp = '(spread_chunk (by norm_num : %d + %d = %d) (beq_iff_eq.mp %shw%d) %s)' % (ti, ui, top, l, i, sp)
    hw = '(word2_chain (beq_iff_eq.mp %shp) %s)' % (l, sp)
    lst = '(' + ' ++ ('.join('%sc%d_L' % (l, i) for i in range(1, C + 1)) + ')' * C
    hr = '(beq_iff_eq.mp %shs%d)' % (l, C)
    for i in range(C - 1, 0, -1):
        hr = '(runL_chunk (beq_iff_eq.mp %shs%d) %s)' % (l, i, hr)
    imps = ''.join('import C6K2.%s\n' % m for m, _ in order if m.startswith('K'))
    hf = ('(fin_of_parts %shfa %shfs %shfc)' % (l, l, l)) if st2 else '%shf' % l
    stmt = '3 * 2^%d ≤ 4 * Niceness.distinctLetters (2^%d)' % (k, k)
    mod('Final%d' % k, 'import C6K2.Bridge2\n' + ('import C6K2.FinSplit\n' if st2 else '') + imps + '\n' + hdr +
        '/-! The root `C6K2.root%d` (Roots.lean, a formula) satisfies the output condition of\n'
        '`Niceness.conj6constructive` at b = 2^%d: the kernel checks of the K%d_* modules composed with the proved\n'
        'soundness lemma `C6K2.chain_sound\'` (the glue never evaluates the numbers). -/\n\n' % (k, k, k) +
        'namespace C6K2\n\n'
        'theorem root_spec_%d : root%d ∈ Niceness.I (2^%d) ∧ %s root%d :=\n' % (k, k, k, stmt, k) +
        '  chain_sound\' %d %d %d root%d %s %sd%d %sc%d (by norm_num)\n    %s\n    %s %s\n\n'
        % (k, l2, l3, k, lst, l, P, l, C, hw, hr, hf) +
        'theorem witness_%d : ∃ n ∈ Niceness.I (2^%d), %s n :=\n  ⟨root%d, root_spec_%d⟩\n\n' % (k, k, stmt, k, k) +
        'end C6K2\n\n#print axioms C6K2.root_spec_%d\n#print axioms C6K2.witness_%d\n' % (k, k) +
        ('#print axioms C6K2.fin_of_parts\n' if st2 else ''), 'mathlib')
    return out, order


def main():
    cmd = sys.argv[1]
    if cmd in ('write', 'check'):
        bad = 0
        for k in sorted(set(ROWS) | set(ROWS3)):
            out, _ = files(k)
            for m, text in out.items():
                p = os.path.join(PKG, 'C6K2', m + '.lean')
                if cmd == 'write':
                    try:
                        same = open(p).read() == text
                    except OSError:
                        same = False
                    if not same:   # k = 27 leg: unchanged files keep their mtime (build.sh RESUME=1)
                        with open(p, 'w') as f:
                            f.write(text)
                else:
                    try:
                        same = open(p).read() == text
                    except OSError:
                        same = False
                    print('%s %s' % ('REPRODUCED' if same else 'DIFFERS', m))
                    bad += not same
        if cmd == 'check':
            print('mkk check: %d differ' % bad)
            sys.exit(1 if bad else 0)
    elif cmd == 'modules':
        for m, kind in files(int(sys.argv[2]))[1]:
            print(m, kind)
    elif cmd == 'benes':
        k = int(sys.argv[2])
        if k in STYLE3:   # k = 27 leg: benes reads the root from the file written by gen/rootgen.c
            l2, l3, D = ROWS3[k][:3]
            print(k, '@cert/root%d.bin' % k)
        else:
            row, l2, l3, D = ROWS[k][:4]
            print(k, ' '.join(map(str, row)))
        print('k=%d l2=%d l3=%d D=%d ' % (k, l2, l3, D))
    elif cmd == 'style3':   # k = 27 leg: exit 0 iff k is built in style 3
        sys.exit(0 if int(sys.argv[2]) in STYLE3 else 1)
    else:
        sys.exit('usage')


if __name__ == '__main__':
    main()
