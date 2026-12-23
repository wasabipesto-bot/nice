Q5 exact commands (M4, directory ~/claude/exq-q5/, files copied from this folder with scp).

Build:
  cc -O2 -o gen gen.c
  cc -O2 -o opt opt.c -lm

Data (digit columns of (n^2, n^3); A = A_b, I = all of I_b):
  ./gen 13 exh 0 1 A A13.bin ; ./gen 13 exh 0 1 I I13.bin      (|I_13| = 212, |A_13| = 36)
  ./gen 17 exh 0 1 A A17.bin ; ./gen 17 exh 0 1 I I17.bin      (|I_17| = 7,720, |A_17| = 483)
  ./gen 29 exh 0 1 A A29.bin                                   (|I_29| = 83,151,498, |A_29| = 5,939,393)
  ./gen 37 samp 6000000 37 A A37.bin                           (6e6 uniform samples with replacement from A_37)
  ./gen 53 samp 6000000 53 A A53.bin                           (6e6 uniform samples with replacement from A_53)

Validation (brute force, independent big-integer evaluation of the dumped best factors):
  ./opt I13.bin 1 2 ace 2 3 r 5 valI13 ; for f in valI13_*; do python3 validate.py $f I; done
  ./opt A17.bin 1 3 a 3 40 r 5 valA17  ; for f in valA17_*; do python3 validate.py $f; done

Main runs (first launched 14:51 UTC and stopped after two minutes for a 4x faster inner loop, results identical on the
validation cases; relaunched 2026-12-23 14:54 UTC, two processes, nice -n 19, nohup; PIDs of the sh wrappers 56528, 56529):
  P1: ./opt A29.bin 1 4 ace 3 40 rup 29 best > main29.out; ./opt A53.bin 3 3 ace 3 40 rup 53 best > main53k3.out
  P2: ./opt A13.bin 1 2 ace 3 40 rup 13 best > main13.out; ./opt A17.bin 1 3 ace 3 40 rup 17 best > main17.out;
      ./opt A37.bin 1 3 ace 3 40 rup 37 best > main37.out; ./opt A53.bin 1 2 ace 3 40 rup 53 best > main53.out
  Arguments: data kmin kmax restrictions(a=all,c=cube,e=exterior) restarts(1 from f=1, rest random phases)
             maxsweeps modes(r=real,u=C1 iid uniform,p=C2 S-columns permuted) seed dumpprefix

Table and rule:
  python3 summarize.py main*.out

Reduced b = 53 run (replacing the stopped ace runs, launched 15:35 UTC, PID 69060):
  ./opt A53.bin 1 2 a 3 40 rup 53 best > main53.out
Addition after the rule (Q_full of EX/Q-ROUTES.md Prop. T3), PID 69061:
  for b in 13 17 29 37 53; do ./qfull A$b.bin; done > qfull.out
Plain values (no sweep): ./opt A29.bin 1 1 a 1 0 r 1   (same for 37, 53)
Maximiser description: ./analyze A29.bin best_b29_k2_a.txt ; ./analyze A29.bin best_b29_k4_a.txt
Summary: python3 summarize.py main13.out main17.out main29.out main37.out main53.out > summary.txt
