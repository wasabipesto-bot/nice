#!/usr/bin/env python3
# Referee B, PR 158: run ./tk for each base at increasing depth while the next run's
# estimated work (b * T_K node-steps) stays under BUDGET; each finished run is written to out/b<b>_K<K>.txt.
import subprocess, sys, os, time
BUDGET = float(sys.argv[1])
bases = [int(x) for x in sys.argv[2:]]
os.makedirs("out", exist_ok=True)
for b in bases:
    K = 2
    while True:
        if b ** K >= 2 ** 64 or 2 * (K - 1) > b:
            break
        fn = "out/b%d_K%d.txt" % (b, K)
        t0 = time.time()
        if not os.path.exists(fn):
            res = subprocess.run(["nice", "-n", "19", "./tk", str(b), str(K)], capture_output=True, text=True)
            with open(fn + ".part", "w") as f:
                f.write(res.stdout)
            os.rename(fn + ".part", fn)
        out = open(fn).read()
        TK = int([l for l in out.splitlines() if l.startswith("T %d %d " % (b, K))][0].split()[3])
        with open("out/log.txt", "a") as f:
            f.write("b=%d K=%d T_K=%d secs=%.1f\n" % (b, K, TK, time.time() - t0))
        if TK == 0 or b * TK > BUDGET:
            break
        K += 1
with open("out/log.txt", "a") as f:
    f.write("DONE %s\n" % " ".join(map(str, bases)))
