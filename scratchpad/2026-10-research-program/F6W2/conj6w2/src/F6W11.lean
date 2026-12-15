import AtPin

/-! F6W2, k = 11 (b = 2048): a kernel-checked witness for the constructive form of conjecture 6.
Method and the bridge `atPin` are from the contributed files `Witness.lean` and `AtPin.lean`
(contributor Lumen, niceness-conjectures `contrib/lumen/c6-perturb`), imported verbatim.
The root is `C6T/witness_k11.txt` (1126 hexadecimal digits), D = 1580. -/

namespace F6W

open Lumen.Small

set_option maxRecDepth 20000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

/-- The root at b = 2048. -/
def n11 : ℕ := 0x662be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2be2c0487aa57e07c8f59dfded627098573956390ed20413e369beb37bd29a94f7935474bf5378afa7237d6c5742381d93127f813073d28416fedf29be1e94581b8294633f5df4909ca3dbdd955bf54c89de5f25dea10b329e2149529d07adc2918ff3f1e26ac8370df3f2724f9d2cc063169761e5355e5701b4beb296170f25d90eb72c06d8ddd15caf0dd76ec115df9cacb9e44463468f7d332ad5ba583b3689d861bd1332480dc1b5c9e4802ce51e772dfcda36287721c9ae1c

theorem diverse11 : diverse 2048 n11 1580 := by
  apply certify (j := 819) (k := 1229) <;> decide +kernel

theorem witness_11 :
    ∃ n ∈ Niceness.I (2^11), 3 * 2^11 ≤ 4 * Niceness.distinctLetters (2^11) n := by
  rw [show (2:ℕ)^11 = 2048 by norm_num]
  exact ⟨n11, atPin diverse11⟩

#print axioms diverse11
#print axioms witness_11

end F6W
