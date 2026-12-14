#!/usr/bin/env python3
"""XII-10 bridge: merge and verify the outputs of bridge_run.sh.

  python3 -I bridge_merge.py MODE MLO MHI [SAMPLE]   (reads br_MODE/p_*.out)

Verifies: every chunk ends with PROBE-END; every prime M of [MLO, MHI) (own sieve) occurs exactly once, no other
base occurs; C = ceil(177 m/2000); no U line and und = 0 everywhere; for every SAMPLE-th prime (default 50; 1 = all)
the digit list is recomputed here (mkdig; for mode c41 also the count 2 / 0 or 6 by M mod 3 and the congruence
4 x'^3 = +-1 mod 3M for every digit) and its count and FNV-1a checksum must equal n and chk; for every (40 SAMPLE)-th
prime the prober is run again with witnesses, wchk must agree and every witness is re-checked from the definitions
(probe_check).  Prints VERIFIED or FAILED with the counts.  Exit status 0 iff verified."""
import sys, os, subprocess, tempfile
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import lib9 as L9, mkdig, probe_check

def fnv(ds):
    h = 1469598103934665603
    for x in ds:
        for ch in ('%d ' % x).encode():
            h ^= ch; h = (h * 1099511628211) & 0xFFFFFFFFFFFFFFFF
    return '%016x' % h

def main():
    mode, lo, hi = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
    sample = int(sys.argv[4]) if len(sys.argv) > 4 else 50
    d = os.path.join(HERE, 'br_' + mode)
    if not os.path.exists(os.path.join(HERE, 'probe')):
        subprocess.run(['cc', '-O2', '-o', 'probe', 'probe.c'], cwd=HERE, check=True)
    primes = mkdig.primes_in(lo, hi)
    want = {9 * M + 1: M for M in primes}
    seen = {}; problems = []; nund = 0; ndig = 0; nprobes = 0
    for fn in sorted(os.listdir(d)):
        if not (fn.startswith('p_') and fn.endswith('.out')): continue
        last = None
        for line in open(os.path.join(d, fn)):
            last = line
            f = line.split()
            if not f: continue
            if f[0] == 'U': nund += 1; problems.append('undecided: ' + line.strip())
            elif f[0] == 'S':
                b = int(f[1]); kv = dict(v.split('=') for v in f[2:])
                if b in seen: problems.append('base twice: %d' % b)
                seen[b] = kv
                if b not in want: problems.append('base outside the range: %d' % b)
                if int(kv['C']) != -((-177 * (b - 1)) // 2000): problems.append('cut: %d' % b)
                if int(kv['und']): problems.append('und: %d' % b)
                ndig += int(kv['n']); nprobes += int(kv['probes'])
        if last is None or last.strip() != 'PROBE-END': problems.append('incomplete chunk: ' + fn)
    missing = [b for b in want if b not in seen]
    if missing: problems.append('%d primes missing, first M = %d' % (len(missing), want[min(missing)]))
    c9, c1 = mkdig.classes(mode)
    nlist = 0; nw = 0; badw = 0
    for idx, M in enumerate(primes):
        b = 9 * M + 1
        if idx % sample == 0 and b in seen:
            ds = mkdig.digits(M, c9, c1); nlist += 1
            if mode == 'c41':
                okc = (len(ds) == 2) if M % 3 == 2 else (len(ds) in (0, 6))
                for x in ds:
                    xp = x // 3
                    okc &= x % 3 == 0 and (4 * xp ** 3 - 1) % (3 * M) in (0, 3 * M - 2)
                if not okc: problems.append('class (4; +-1) list: M = %d' % M)
            if int(seen[b]['n']) != len(ds) or seen[b]['chk'] != fnv(ds): problems.append('digit list: M = %d' % M)
            if idx % (40 * sample) == 0:
                with tempfile.NamedTemporaryFile('w', suffix='.out', dir=d, delete=False) as tf: tmp = tf.name
                inp = '%d %d %s\n' % (b, len(ds), ' '.join(map(str, ds)))
                out = subprocess.run([os.path.join(HERE, 'probe'), 'run', 'w'], input=inp, capture_output=True, text=True).stdout
                open(tmp, 'w').write(out)
                for line in out.split('\n'):
                    if line.startswith('S ') and dict(v.split('=') for v in line.split()[2:])['wchk'] != seen[b]['wchk']: problems.append('wchk: M = %d' % M)
                badw += probe_check.check_wit(tmp); nw += 1
                os.unlink(tmp)
    if badw: problems.append('wrong witnesses: %d' % badw)
    print('primes in [%d, %d): %d; bases found %d; digits %d; cube digits computed %d; undecided %d; digit lists recomputed %d; bases re-probed with witnesses %d' % (
        lo, hi, len(primes), len(seen), ndig, nprobes, nund, nlist, nw))
    for p in problems[:30]: print('  PROBLEM', p)
    print('VERIFIED' if not problems else 'FAILED (%d problems)' % len(problems))
    sys.exit(1 if problems else 0)

main()
