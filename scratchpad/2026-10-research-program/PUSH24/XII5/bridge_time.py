"""Timing of the probe sieve (lib5.sieve_low/high) on single bases, for the bridge estimate in NOTES.md.
Usage: python3 -I bridge_time.py b [b ...]"""
import sys, os, time
sys.path.append(os.path.dirname(os.path.abspath(__file__)))
from lib5 import sieve_low, sieve_high, J_exact, K_exact

for b in map(int, sys.argv[1:]):
    m = b - 1; L = -(-b // 5)
    for name, E0 in (('3m/40', -(-3 * m // 40)), ('L/2', -(-L // 2))):
        t = time.time(); sl = sh = 0
        for x in range(1, b):
            sl += sieve_low(b, x, E0); sh += sieve_high(b, x, E0)
        dt = time.time() - t
        print('b=%d E0=%s(%d): %.1f s, %.2f us per digit-end, survivors low %d high %d'
              % (b, name, E0, dt, dt / (2 * m) * 1e6, sl, sh), flush=True)
