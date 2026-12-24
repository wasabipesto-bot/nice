#!/usr/bin/env python3
"""Mutation check: the Gauss bound with gcd(a,P) in place of gcd(2a,P) must fail at even moduli (b = 2q is even)."""
import math
import numpy as np
fails = []
for P in range(2, 201):
    X = np.arange(P)
    for a in range(1, P):
        S = np.fft.ifft(np.exp(2j * np.pi * ((a * X * X) % P) / P))
        mx = float((np.abs(S) ** 2).max())
        if mx > math.gcd(a, P) / P + 1e-9: fails.append((P, a, round(mx * P, 3), math.gcd(a, P)))
print("mutated bound gcd(a,P)/P: failures", len(fails), "first", fails[:5],
      "odd P among failures:", sum(1 for f in fails if f[0] % 2))
print("END")
