import C6K.D18
/-! debug (interpreter): n18 agrees with gen.py (mod a prime), and the count -/
#eval C6K.n18 % 1000000007
#eval C6K.changes2 18 19 (C6K.sortB 18 19 18 (C6K.word2 18 104858 C6K.n18))
