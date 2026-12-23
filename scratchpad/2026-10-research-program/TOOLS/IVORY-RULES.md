# Rules for any agent of this program that computes on ivory (written 2026-12-13 19:15 UTC)

The maintainer wrote on 2026-12-13: "I believe this session's subagent is causing high load on ivory, impacting
other sessions. Please keep an eye on this now and in the future." ivory (4 cores, 7.7 GB, no swap) is shared with
the maintainer's other work. These rules are part of every brief; the director enforces them.

1. **ivory is for reading, writing, orchestration and light checks.** Any computation that needs more than about
   five minutes of CPU in total, or more than 1 GB of memory, runs on another machine over ssh (eventeo:
   `ssh claude@eventeo`, wake with `~/.local/bin/wake-eventeo`, hold file `~/research/keep-up.<job>`; the M4 only
   when its count is finished and only inside `~/claude`), not here.
2. On ivory, every compute command is run as
   `nice -n 19 ionice -c3 bash -c 'ulimit -v 1500000; timeout 300 python3 -I script.py …'`
   (lowest CPU and disk priority, 1.5 GB address-space cap, 300-second limit), **one process at a time per agent**,
   never several in parallel, never a background loop that keeps restarting runs.
3. **Before each run** read the load: `cut -d' ' -f1 /proc/loadavg`. If it is above 2.5, do not start: wait a few
   minutes and look again; if it stays high for 15 minutes, hand back and say so.
4. **Nothing is written under `/tmp`** (it is a RAM disk shared by everyone: filling it takes memory from every
   session). Outputs and scratch files go under the agent's own directory in the program tree.
5. No compilers or builds on ivory beyond a single small C file (`cc -O2`), and never `cargo`, `lake` or `npm` here.
6. At the end: `ps -o pid,ni,etimes,cmd -u $USER` and confirm nothing of yours is left running; say so in the
   hand-back.

For the director: at most **two** agents that compute on ivory at any time (checkers and liaisons count when they
run experiments); look at `uptime` and `free -m` at every relay step and hold launches while load1 is above 2.5
or available memory is below 1.5 GB; staging for `publish.py` is on disk (`~/.cache/nc-stage`).

- (Added 2026-12-23 20:28 UTC.) A C compiler (`cc`, `gcc`) writes its temporary files under `/tmp` unless told
  otherwise: for the one small compile the rules allow on ivory, set `TMPDIR` to a folder of your own inside
  the program directory in the same command (`TMPDIR=$PWD/tmpcc cc …`), and remove that folder afterwards.
