# Addendum 3 to BRIEF-V2: decisions after runner 3's hand-back (director, 2026-12-02 19:02 UTC)

Read after `ADDENDUM-V2-2.md` and `STATE2.md` (its "RUNNER 3" section and the log lines at the very end). This
file answers runner 3's three questions and says how to spend the wait. Everything else in addendum 2 stands.

1. **C8 (the code's sentence that the client was checked on an Apple M4): keep the sentence and make it true for
   this series.** On the M4 (`ssh justin@mayalaran`, write only inside `~/claude`, no services there, every
   script sources the `env.sh` that points the API address at a closed local port and the client is given the
   local address explicitly): build the client at the client-mode branch's final commit and search **two real
   base-64 fields** with the real client against the local API of the series (which runs on eventeo or ivory,
   127.0.0.1 only), through ssh forwards bound to loopback, as `G2/BUILD/NOTES-S3B.md` describes for the earlier
   run; the server must record both and they must agree with the RTX 3060's results for the same fields. If one
   base-65 field on the M4 takes under 30 minutes, do one at the base-65 branch as well; if not, do not, and say
   in that description that base 65 was not searched whole on Metal. The descriptions cite these runs.
2. **`--narrow`** exists only in the wide bench: run it once at the wide-bench branch and say in that description
   what it does. Nothing about it in the client's description.
3. **The database-test section** stays where runner 3 put it (the operator notes in `mod.rs`, mirrored in the
   migration's header by the existing test). Do not move it; say in the description of the branch that adds the
   notes that they include it.
4. **A13** stays not done; **A16** stays as it is. Neither is mentioned in a description.
5. **Order of work**, as runner 3 left it: (i) when `srcP3db` and `srcP3dev` have both passed, push `f5a82640`
   to `dev/mo-server` on the fork as a plain fast-forward (if either fails: fix, new commit, checks again, then
   push; the series is then re-cut on the new head); (ii) collect the runs of the series as they finish; a
   failing branch is fixed and re-cut with everything after it, and its checks repeated; (iii) fill every "How
   it was tested" from the collected runs; C8 and C10; (iv) replace `STATE2.md`'s tables by one final table
   (branch, commit, title, lines added, each check with its run id and result); (v) hand back.
6. **The wait.** eventeo is overloaded until the superseded chains end (about 22:00 UTC); they are left alone, as
   before. Spend the wait on what needs no machine (the descriptions' text that does not depend on results; the
   M4 runs of item 1, which do not use eventeo's card if the API runs on ivory: ivory has a development
   PostgreSQL in the container `midout-dev-pg`, 127.0.0.1:55432; create a fresh database there from the final
   `schema.sql`, never reuse `nice` or `nice_verify`, and leave the `s4b_*` databases alone). Poll rarely:
   start a background wait that returns when a run's result file exists, instead of looking every few minutes;
   never print whole logs into your context (use `tail`, `grep -c`).
