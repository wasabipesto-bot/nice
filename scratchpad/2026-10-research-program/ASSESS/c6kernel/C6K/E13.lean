import C6K.Core
/-! debug: interpreter values at k = 13 (not a proof) -/
def n13 : Nat := 425491602 * (2^13)^1636 + ((2^13)^1636 - 1) / (2^13 - 1) + 24794972
#eval C6K.lower 13 3277 4915 n13
#eval C6K.ok 13 3277 4915 n13
