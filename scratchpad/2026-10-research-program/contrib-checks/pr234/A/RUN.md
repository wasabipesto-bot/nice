# Runs on the M4 (folder `contrib-check-pr234-a/` under the shared work directory there)

- `check_a.py` (copy of `A/check_a.py`): busy count 2 before the start; started detached 05:57 UTC
  (`date -u` in the same call), PID recorded in `pid.txt` there, marker `marker`, due 06:05 UTC.
  Slip: I looked at 06:01 UTC, before the due time (no marker; output still buffered). New due time 06:20 UTC
  (the window check at A = 100 multiplies integers of about 10^8 bits).
  At 06:02 UTC I stopped that run instead (its python child, PID read from the process list by parent PID and
  recorded in `child.txt` before the kill; nothing else touched) because the A = 100 window check by integer powers
  could take very long; patched the script (A > 12 checked by the exact exponent conditions at R = p^A, which are
  equivalent there; output flushed per line).
- Second run: busy count 1 (own call); started detached 06:02:59 UTC, due 06:10 UTC. Slip: looked at 06:03:46 UTC,
  before the due time; it had finished (marker present, stderr empty, all assertions passed, "DONE").
  At 06:04 UTC no process of mine on the M4 (recorded PID gone) or on ivory.
  Output copied here as `out.txt` (stderr as `err.txt` if non-empty, home path masked).
