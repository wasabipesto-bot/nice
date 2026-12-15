"""C6-KERNEL2: write C6K2/Final<k>.lean (Mathlib glue). Usage: python3 -I mkfinal.py k nchunks outdir"""
import sys, os
L = {19: (209715, 314573), 21: (838861, 1258291), 22: (1677722, 2516582), 23: (3355443, 5033165)}
k, c, out = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
l2, l3 = L[k]
imps = ''.join('import C6K2.K%d_%d\n' % (k, i) for i in range(c + 1))
lst = ' ++ '.join('k%dc%d_L' % (k, i) for i in range(1, c + 1))
if c > 1:
    lst = '(' + ' ++ ('.join('k%dc%d_L' % (k, i) for i in range(1, c + 1)) + ')' * c
hr = '(beq_iff_eq.mp k%ds%d)' % (k, c)
for i in range(c - 1, 0, -1):
    hr = '(C6K2.runL_chunk (beq_iff_eq.mp k%ds%d) %s)' % (k, i, hr)
text = ('import C6K2.Bridge2\n' + imps + 'import C6K2.K%d_f\n\n' % k +
        '/-! C6-KERNEL2: the output condition of `Niceness.conj6constructive` at b = 2^%d, from the core-only kernel\n'
        'checks K%d_* (`decide +kernel`) and the proved lemma `C6K2.chain_sound\'`. -/\n\n' % (k, k) +
        'theorem witness_%d : ∃ n ∈ Niceness.I (2^%d), 3 * 2^%d ≤ 4 * Niceness.distinctLetters (2^%d) n :=\n' % (k, k, k, k) +
        '  ⟨k%dn, C6K2.chain_sound\' %d %d %d k%dn %s k%dc0 k%dc%d (by norm_num)\n' % (k, k, l2, l3, k, lst, k, k, c) +
        '    (beq_iff_eq.mp k%dw) %s k%df⟩\n\n' % (k, hr, k) +
        '#print axioms C6K2.chain_sound\'\n#print axioms witness_%d\n' % k)
open(os.path.join(out, 'Final%d.lean' % k), 'w').write(text)
print(text)
