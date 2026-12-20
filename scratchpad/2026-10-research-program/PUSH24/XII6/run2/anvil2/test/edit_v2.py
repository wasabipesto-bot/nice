#!/usr/bin/env python3
"""One-off edit of test2_container.sh for the c12x v2 round (kept as a record)."""
p = 'test2_container.sh'
s = open(p).read()
R = [('C12X2_TEST=1 (48 bases, 8 blocks)', 'C12X2_TEST=1 (80 bases 1,920,502..1,920,600, 8 blocks, words at 1,920,520 and 1,920,585)'),
     ('c12x run 1000002 1000060', 'c12x run 1920502 1920600'),
     ('/work/c12x.direct run 1000002 1000060', '/work/c12x.direct run 1920502 1920600'),
     ('/work/c12x.gcc8 run 1000002 1000060', '/work/c12x.gcc8 run 1920502 1920600'),
     ('(bases 1000002..1000060)', '(bases 1920502..1920600)'),
     ('SELFCHECK low square b=1000010 c=5', 'SELFCHECK low square b=1920510 c=5'),
     ('''  echo "(eventeo is slower than a cluster core: the test raises the limit to 20000 with C12X2_LIMIT so that the"
  echo " submit line is printed; the estimate step is then re-run on the same timings with the shipped limit 10000)"
  SLURM_JOB_ID=c2proc C12X2_LIMIT=20000 timeout 3000 bash ./calib2.sh 2 1 > /work/calib-stdout.log 2>&1; echo "calib2.sh exit $?"''',
      '''  echo "(reduced sample: 2 processes, 1 rep (64 random bases), the first 8 word-bearing bases of ref2/wbases.txt."
  echo " eventeo's cores are slower than a cluster core, so the limit is raised to 20000 with C12X2_LIMIT, and its"
  echo " 15 GB hold 8 workers, not 128, so C12X2_WORKERS=8 for the memory check; the estimate step is then re-run on"
  echo " the same timings with the shipped values 10000 and 128, which must refuse on eventeo)"
  SLURM_JOB_ID=c2proc C12X2_LIMIT=20000 C12X2_WORKERS=8 timeout 3000 bash ./calib2.sh 2 1 8 > /work/calib-stdout.log 2>&1; echo "calib2.sh exit $?"'''),
     ("j = next(k for k in range(i + 1, len(L)) if L[k] == 'EOF')", "j = next(k for k in range(i + 1, len(L)) if L[k] == 'PYEOF')"),
     ("  python3 -I /work/estimate.py calib2/c2proc 2 10000 1 | tail -n 4", "  python3 -I /work/estimate.py calib2/c2proc 2 10000 1 128 | tail -n 5"),
     ('''  echo "--- b. raw outputs: $(wc -l < /pkg/cmp_bases.txt) bases from /pkg/cmp_bases.txt"''',
      '''  echo "--- t. exact word lengths of compare12.py against direct big integers"
  python3 -I /pkg/test_lengths.py "$P" 3000 2; echo "exit $?"
  echo "--- b. raw outputs: $(wc -l < /pkg/cmp_bases.txt) bases from /pkg/cmp_bases.txt"'''),
     ]
for a, b in R:
    assert a in s, a[:60]
    s = s.replace(a, b)

old = '''  echo "--- 6. run/ started with another program"; sbatch_like 9006 1 1 "$d"; echo "exit $?"
  ;;'''
new = r'''  echo "--- 6. run/ started with another program"; sbatch_like 9006 1 1 "$d"; echo "exit $?"
  d=$(fresh halt)
  sed -i 's|^        for (long b = lo; b <= hi; b++) fast_base(b, 1, 16, 1, stdout);|        for (long b = lo; b <= hi; b++) { if (b == 1920540) { fprintf(stderr, "SELFCHECK word injected b=%ld\\n", b); return 6; } fast_base(b, 1, 16, 1, stdout); }|' "$d/c12x.c"
  grep -c 'injected' "$d/c12x.c"; (cd "$d" && sha256sum c12x.c > PROGRAM.sha256)
  echo "--- 7. a block fails (exit code 6 injected at base 1,920,540 in run mode; selftest unaffected): jobs 9007_1 and 9007_2 (1 worker each)"
  sbatch_like 9007 1 1 "$d" > "$R/j9007_1.log" 2>&1 & h1=$!
  sbatch_like 9007 2 1 "$d" > "$R/j9007_2.log" 2>&1 & h2=$!
  wait $h1; e1=$?; wait $h2; e2=$?
  echo "9007_1 exit $e1; 9007_2 exit $e2"; tail -n 9 "$R/j9007_1.log"; tail -n 9 "$R/j9007_2.log"
  cat "$d"/run/logs/9007_*/w.*.log; echo "failed/: $(ls "$d/run/failed" | tr '\n' ' ')"; cat "$d"/run/failed/*.err
  echo "done blocks: $(ls "$d/run/done" | tr '\n' ' ')"
  echo "--- 7b. resubmission after the halt"; sbatch_like 9008 1 1 "$d"; echo "exit $?"
  echo "--- 7c. progress2.py"; (cd "$d" && C12X2_TEST=1 python3 -I progress2.py run); echo "exit $?"
  ;;'''
assert old in s
s = s.replace(old, new)

old = '''  echo "--- d. a base in run 2 that run 1 does not have (fake S line for 16000005 appended)"'''
new = r'''  echo "--- c2. word negatives: (i) a word in both removed from run 2, (ii) a verdict changed, (iii) a word only in run 2"
  python3 -I - /work/cmp_run2.txt /work/negw.txt <<'EOF2'
import sys
L = open(sys.argv[1]).read().split('\n'); out = []; added = changed = removed = False
for l in L:
    p = l.split()
    if p and p[0] == 'W' and not removed:
        removed = True; print('removed: ' + l); continue
    if p and p[0] == 'W' and removed and not changed:
        changed = True; l = l[:-3] + 'NICE'; print('verdict changed to: ' + l)
    if p and p[0] == 'S' and not added and changed:
        added = True; w = 'W %s 7 3 1 %d not' % (p[1], int(p[2][2:]) - 1); out.append(w); print('added: ' + w)
    out.append(l)
open(sys.argv[2], 'w').write('\n'.join(out))
EOF2
  python3 -I compare12.py --files /pkg/cmp_run1.txt /work/negw.txt | grep -v '^diagnostic'; echo "exit ${PIPESTATUS[0]}"
  echo "--- d. a base in run 2 that run 1 does not have (fake S line for 16000005 appended)"'''
assert old in s
s = s.replace(old, new)
open(p, 'w').write(s)
print('edited')
