# writes R6XDBench1.lean: gather 4e5 lookups from a packed Nat (1250 fields of 72 bits) vs a list
import random, sys
sys.set_int_max_str_digits(0)
random.seed(1)
W=72; n=1250
vals=[random.getrandbits(70) for _ in range(n)]
P=sum(v<<(W*i) for i,v in enumerate(vals))
NL=int(sys.argv[1]) if len(sys.argv)>1 else 400000
expect=sum(vals[(k*7919)%n] for k in range(1,NL+1))
src=f'''/-! builder D, benchmark (not a deliverable): random access into a packed Nat -/
namespace F12S.R6.XD
def W : Nat := {W}
def packed : Nat := {P}
def mask : Nat := {2**W-1}
def get (p i : Nat) : Nat := Nat.land (Nat.shiftRight p (Nat.mul W i)) mask
def gsum (p : Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => Nat.add (gsum p k) (get p (Nat.mod (Nat.mul (k + 1) 7919) {n}))
theorem t : Nat.beq (gsum packed {NL}) {expect} = true := by decide +kernel
end F12S.R6.XD
'''
open(sys.argv[2],'w').write(src)
