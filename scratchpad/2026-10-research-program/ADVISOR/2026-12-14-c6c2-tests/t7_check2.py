# Orbit-formula exactness and gap union for the -3 construction (reset2), against big integers. Usage: t7_check2.py k [j]
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import reset2, t3_fast
k = int(sys.argv[1]); j = int(sys.argv[2]) if len(sys.argv) > 2 else None
C = reset2.solve2(reset2.build2(k, j))
t3_fast.run(k, None, True, C, reset2.make_n)
