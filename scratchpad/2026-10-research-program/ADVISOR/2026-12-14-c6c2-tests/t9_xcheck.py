# Cross-check: Python orbit evaluator (t3_fast.run) on the -3 construction, to compare with the C evaluator.
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import reset2, t3_fast
k = int(sys.argv[1])
t3_fast.run(k, None, False, reset2.solve2(reset2.build2(k)), reset2.make_n)
