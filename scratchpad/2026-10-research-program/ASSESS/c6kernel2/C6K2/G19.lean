import C6K2.Gen
/-! C6-KERNEL2, k = 19, literals: the word and the network output in one chunk (all 37 stages). -/
def k19n : Nat := C6K2.c6mRoot 19 53548052343051 104855 184264388583
#c6word k19c0 19 209715 k19n
#c6chunk k19c1 k19c0 19 "cert/m19.bin" 0 37
