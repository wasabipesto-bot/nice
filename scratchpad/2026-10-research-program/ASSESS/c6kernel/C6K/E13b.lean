import C6K.Core
def n13 : Nat := 425491602 * (2^13)^1636 + ((2^13)^1636 - 1) / (2^13 - 1) + 24794972
#eval C6K.word2 13 3277 n13 == C6K.word 13 3277 4915 n13
#eval C6K.sorted2 13 14 (C6K.sortB 13 14 13 (C6K.word2 13 3277 n13))
#eval C6K.changes2 13 14 (C6K.sortB 13 14 13 (C6K.word2 13 3277 n13))
#eval C6K.ok2 13 3277 4915 n13
