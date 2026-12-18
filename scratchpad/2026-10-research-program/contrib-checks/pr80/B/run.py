"""PR 80 referee B: generate scan jobs.  usage: python3 run.py CASEFILE  > jobs
CASEFILE lines: m shape rowspec mode ndig
  rowspec: comma list of row indices into ROWS or 'all'; mode: full (k in [-3m,3m)) | samp (around 0 +-0.3m and
  4 random stretches of 0.4m anywhere in [-2m^2, 2m^2]) | small (k in [-1.2m, 1.2m)).
"""
import sys, random
sys.path.insert(0, '.')
from digits import ROWS, class_digits, state, factor

def main():
    out = sys.stdout
    for line in open(sys.argv[1]):
        line = line.split('#')[0].split()
        if not line:
            continue
        m = int(line[0]); shape = line[1]; rows = line[2]; mode = line[3]; nd = int(line[4])
        assert m % 5 != 0 and m % 4 != 2 and m < 2 ** 30, m
        idx = range(len(ROWS)) if rows == 'all' else [int(t) for t in rows.split(',')]
        for ri in idx:
            g, Q, T = ROWS[ri]
            xs = class_digits(m, g, Q, T, cap=nd)
            sys.stderr.write(f"{m} {shape} {ROWS[ri]} digits {len(xs)}\n")
            for x in xs:
                tag = f"{m}|{shape}|{g},{Q},{T}|{x}"
                if mode == 'full':
                    st = [(-3 * m, 6 * m)]
                elif mode == 'small':
                    st = [(-(12 * m) // 10, (24 * m) // 10)]
                else:
                    rnd = random.Random(x * 7919 + m)
                    st = [(-(3 * m) // 10, (6 * m) // 10)]
                    for _ in range(3):
                        st.append((rnd.randrange(-2 * m * m, 2 * m * m), (3 * m) // 10))
                for k0, ln in st:
                    N, D, S = state(m, x, k0)
                    out.write(f"J {m} {tag} {k0} {ln} {N} {D} {S}\n")
                out.write("Q\n")

main()
