
### 3.5 Test of the mechanism at toy size [C]

Program `W3/pa/me_test.py` (ivory, 2 s and 1 s; outputs `W3/pa/me_test_out_b6.txt`, `me_test_out_b6_H234.txt`).
b = 6, m = 8, s = 2, X = 6^6 = 46,656; fibres n = H·b^m + x·b^s + a for every leading digit H = 1, …, 5 (a = 7; for
H = 1, 5 also a = 6). Sharp marks (digit indicators, not the smooth majorants) at the levels e·m, patterns g
levels below; the total-variation distance between the joint law and (law of the marks) × (uniform pattern):

| g | mark (2, 2m) × pattern (3, 3m − g) | mark (3, 3m) × pattern (2, 2m − g) | two marks × two patterns |
|---|---|---|---|
| 1 | 0.010 – 0.079 | 0.096 – 0.351 | 0.58 – 0.81 |
| 2 | 0.002 – 0.009 | 0.038 – 0.053 | 0.11 – 0.29 |
| 3 | 0.002 – 0.003 | 0.007 – 0.009 | 0.036 – 0.118 |
| 4 | 0.001 – 0.005 | 0.002 – 0.003 | 0.028 – 0.049 |

(ranges over the seven fibres; sampling noise is about 0.005 for the pairs and 0.03–0.06 for the quadruples,
so g ≥ 4 is at the noise level). The distance falls by about a factor b per level of gap, which is the
boundary effect of sharp indicators, and no leading digit H behaves differently. This is the picture behind
Lemma ME (marks and patterns decouple across a gap, on every level-0 fibre); it is not a test of its constants.
