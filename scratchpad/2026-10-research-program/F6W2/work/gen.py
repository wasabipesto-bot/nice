# writes src/F6W<k>.lean with the root as a single hexadecimal literal from C6T/witness_k<k>.txt
import sys
sys.set_int_max_str_digits(0)
D = {11: 1580, 14: 12486, 15: 24913}
for k in (11, 14, 15):
    s = open(f'C6T/witness_k{k}.txt').read().strip().lower()
    assert all(c in '0123456789abcdef' for c in s)
    n = int(s, 16); b = 2**k
    j = (b.bit_length()-1)
    l2 = -(-(n*n).bit_length() // k); l3 = -(-(n**3).bit_length() // k)
    src = f'''import AtPin

/-! F6W2, k = {k} (b = {b}): a kernel-checked witness for the constructive form of conjecture 6.
Method and the bridge `atPin` are from the contributed files `Witness.lean` and `AtPin.lean`
(contributor Lumen, niceness-conjectures `contrib/lumen/c6-perturb`), imported verbatim.
The root is `C6T/witness_k{k}.txt` ({len(s)} hexadecimal digits), D = {D[k]}. -/

namespace F6W

open Lumen.Small

set_option maxRecDepth 20000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

/-- The root at b = {b}. -/
def n{k} : ℕ := 0x{s}

theorem diverse{k} : diverse {b} n{k} {D[k]} := by
  apply certify (j := {l2}) (k := {l3}) <;> decide +kernel

theorem witness_{k} :
    ∃ n ∈ Niceness.I (2^{k}), 3 * 2^{k} ≤ 4 * Niceness.distinctLetters (2^{k}) n := by
  rw [show (2:ℕ)^{k} = {b} by norm_num]
  exact ⟨n{k}, atPin diverse{k}⟩

#print axioms diverse{k}
#print axioms witness_{k}

end F6W
'''
    open(f'F6W2/conj6w2/src/F6W{k}.lean', 'w').write(src)
    # round-trip: re-read the literal from the file
    t = open(f'F6W2/conj6w2/src/F6W{k}.lean').read()
    lit = t.split(f'def n{k} : ℕ := 0x')[1].split('\n')[0]
    assert int(lit, 16) == n
    print(k, l2, l3)
