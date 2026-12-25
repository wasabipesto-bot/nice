# rows69all.py (builder D): writes R6Rows69All.lean (the list `rows69` of the 199 rows and the survivor-table line).
# usage: python3 rows69all.py OUTDIR      (the same text as the inline script that first wrote the file)
import sys
n=199
imps='\n'.join('import R6Rows69D_%d'%k for k in range(10))
names=', '.join('row69_%d'%k for k in range(n))
open(sys.argv[1] + '/R6Rows69All.lean','w').write(f'''{imps}
import R6LinesCover

/-! Round 6, leg 12 (builder D): the list of the 199 encoded rows of `c12_69` and their survivor table. -/

namespace F12S.R6.C69

/-- the 199 encoded rows, in the order of `choices.txt` -/
def rows69 : List Row69 := [{names}]

end F12S.R6.C69

namespace F12S.R6

set_option maxRecDepth 100000 in
/-- the survivor table of the rows is builder B's `survData69` (the line `R6LinesCover` waits for) -/
theorem rows69_survData : C69.rows69.map LC.survData = LC.survData69 := by decide +kernel

end F12S.R6
''')
