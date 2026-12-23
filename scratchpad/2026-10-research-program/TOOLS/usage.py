#!/usr/bin/env python3
"""Token use of the research session and its subagents, from Claude Code's own transcripts.

    python3 TOOLS/usage.py                 # the current week (from the last reset) with the budget estimate
    python3 TOOLS/usage.py --weeks 6       # the last six weeks, one line each
    python3 TOOLS/usage.py --since 2026-12-06T05:00 --until 2026-12-12T02:00

A week runs from the reset (RESET_WEEKDAY, RESET_HOUR_UTC below) to the next. "Units" weigh the token kinds
as an API bill would (input 1, cache write 1.25 (5 min) or 2 (1 h), cache read 0.1, output 5), per model.
The plan's meter cannot be read from here; `usage_calibration.json` maps units to an estimated percentage.
"""
import argparse, collections, datetime as dt, glob, json, os, sys

SESSION = os.path.expanduser("~/.claude/projects/-home-claude/324735b8-5439-5545-8cc9-5971228cc742")
RESET_WEEKDAY, RESET_HOUR_UTC = 6, 5          # Sunday 05:00 UTC (= Sunday 00:00 in Indianapolis); an assumption
CAL = os.path.join(os.path.dirname(os.path.abspath(__file__)), "usage_calibration.json")


def week_start(t):
    """The last weekly reset: Sunday 09:00 in New York (the user, 2026-12-12: "it resets Sunday 9am Eastern")."""
    from zoneinfo import ZoneInfo
    ny = t.astimezone(ZoneInfo("America/New_York"))
    d = ny.replace(hour=9, minute=0, second=0, microsecond=0)
    while d.weekday() != 6 or d > ny:
        d -= dt.timedelta(days=1)
    ws = d.astimezone(dt.timezone.utc)
    # a manual reset recorded in the calibration file (the user's reset token, 2026-12-15) starts a new window
    # that lasts until the next regular Sunday reset (the user, 2026-12-15: "The weekly reset still happens on
    # Sunday at the same time as before")
    try:
        import json as _json
        mr = _json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "usage_calibration.json"))).get("manual_reset")
        if mr:
            m = dt.datetime.fromisoformat(mr["at"])
            if ws < m <= t:
                return m
    except Exception:
        pass
    return ws


def family(model):
    m = (model or "").lower()
    for k in ("fable", "mythos", "opus", "sonnet", "haiku"):
        if k in m:
            return "fable" if k == "mythos" else k
    return "other"


def rate_factor(t, _cache={}):
    """Weight of a unit on the plan's meters at time t: 1, or the factor of a `rate_windows` entry of the
    calibration file that contains t (the holiday promotion of 2026-12-23: usage counts half until 2027-01-04
    00:00 UTC)."""
    if "w" not in _cache:
        try:
            _cache["w"] = [(dt.datetime.fromisoformat(w["from"]), dt.datetime.fromisoformat(w["until"]), float(w["factor"]))
                           for w in json.load(open(CAL)).get("rate_windows", [])]
        except Exception:
            _cache["w"] = []
    for lo, hi, f in _cache["w"]:
        if lo <= t < hi:
            return f
    return 1.0


def records(since, until):
    files = [SESSION + ".jsonl"] + sorted(glob.glob(SESSION + "/subagents/agent-*.jsonl"))
    lo = since.strftime("%Y-%m-%dT%H:%M")
    for path in files:
        try:
            if dt.datetime.fromtimestamp(os.path.getmtime(path), dt.timezone.utc) < since:
                continue
        except OSError:
            continue
        sub = "/subagents/" in path
        seen = set()
        with open(path, errors="replace") as f:
            for line in f:
                if '"usage"' not in line or '"assistant"' not in line:
                    continue
                i = line.find('"timestamp":"')
                if i >= 0 and line[i + 13:i + 29] < lo and not sub and False:
                    continue
                try:
                    o = json.loads(line)
                except Exception:
                    continue
                if o.get("type") != "assistant":
                    continue
                ts = o.get("timestamp")
                if not ts:
                    continue
                t = dt.datetime.fromisoformat(ts.replace("Z", "+00:00"))
                if not (since <= t < until):
                    continue
                m = o.get("message", {})
                mid = m.get("id")
                if mid in seen:
                    continue
                seen.add(mid)
                u = m.get("usage") or {}
                cc = u.get("cache_creation") or {}
                w1h = cc.get("ephemeral_1h_input_tokens", 0)
                w5m = cc.get("ephemeral_5m_input_tokens", 0)
                if not cc:
                    w5m = u.get("cache_creation_input_tokens", 0)
                yield (t, "sub" if sub else "main", family(m.get("model")), u.get("input_tokens", 0), w5m, w1h,
                       u.get("cache_read_input_tokens", 0), u.get("output_tokens", 0))


WEIGHTED = {}   # id(tot) -> the same table with every token count multiplied by rate_factor(time of the message)


def summarise(since, until):
    tot = collections.defaultdict(lambda: [0, 0, 0, 0, 0, 0])   # msgs, in, w5m, w1h, read, out
    wtot = collections.defaultdict(lambda: [0, 0, 0, 0, 0, 0])
    for t, where, fam, i, w5, w1, r, o in records(since, until):
        a = tot[(where, fam)]
        a[0] += 1; a[1] += i; a[2] += w5; a[3] += w1; a[4] += r; a[5] += o
        f = rate_factor(t)
        a = wtot[(where, fam)]
        a[0] += 1; a[1] += f * i; a[2] += f * w5; a[3] += f * w1; a[4] += f * r; a[5] += f * o
    WEIGHTED[id(tot)] = wtot
    return tot


def units(a):
    return a[1] + 1.25 * a[2] + 2.0 * a[3] + 0.1 * a[4] + 5.0 * a[5]


def estimate(tot):
    """Estimated percentage of the weekly allowance, from the calibration file (weights per model family)."""
    try:
        cal = json.load(open(CAL))
    except Exception:
        return None
    tot = WEIGHTED.get(id(tot), tot)
    return sum(cal["pct_per_Munit"].get(fam, cal["pct_per_Munit"].get("other", 0)) * units(a) / 1e6
               for (where, fam), a in tot.items())


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--since"); ap.add_argument("--until"); ap.add_argument("--weeks", type=int)
    a = ap.parse_args()
    now = dt.datetime.now(dt.timezone.utc)
    if a.weeks:
        ws = week_start(now)
        for k in range(a.weeks - 1, -1, -1):
            s = ws - dt.timedelta(weeks=k); e = min(s + dt.timedelta(weeks=1), now)
            tot = summarise(s, e)
            byfam = collections.Counter()
            for (where, fam), v in tot.items():
                byfam[(where, fam)] += units(v)
            est = estimate(tot)
            parts = " ".join(f"{w}/{f}:{u/1e6:.0f}" for (w, f), u in sorted(byfam.items()))
            print(f"week from {s:%Y-%m-%d %H:%M}Z  units(M) {sum(byfam.values())/1e6:7.0f}  [{parts}]"
                  + (f"  est {est:.0f}%" if est is not None else ""))
        return
    since = dt.datetime.fromisoformat(a.since).replace(tzinfo=dt.timezone.utc) if a.since else week_start(now)
    until = dt.datetime.fromisoformat(a.until).replace(tzinfo=dt.timezone.utc) if a.until else now
    tot = summarise(since, until)
    print(f"from {since:%Y-%m-%d %H:%M}Z to {until:%Y-%m-%d %H:%M}Z")
    print("where/model      msgs    input  write5m  write1h   read(M)  output   units(M)")
    for k in sorted(tot):
        v = tot[k]
        print(f"{k[0]+'/'+k[1]:14s} {v[0]:6d} {v[1]/1e6:7.2f}M {v[2]/1e6:7.2f}M {v[3]/1e6:7.2f}M {v[4]/1e6:8.1f} {v[5]/1e6:6.2f}M {units(v)/1e6:9.1f}")
    print(f"total units: {sum(units(v) for v in tot.values())/1e6:.1f} M")
    est = estimate(tot)
    if est is not None:
        cal = json.load(open(CAL))
        print(f"estimated all-models meter: {est:.0f}%  (budget {cal.get('budget_pct')}%; "
              f"calibration of {cal.get('as_of')}: an estimate, the plan's meter cannot be read from here)")
        fm = cal.get("fable_meter") or {}
        wt = WEIGHTED.get(id(tot), tot)
        wall = sum(units(v) for v in wt.values()) / 1e6
        if abs(wall - sum(units(v) for v in tot.values()) / 1e6) > 0.05:
            print(f"meter-weighted units: {wall:.1f} M (units inside a rate window of the calibration file count by its factor)")
        fu = sum(units(v) for (where, fam), v in wt.items() if fam == "fable") / 1e6
        fest = fm.get("pct_per_Munit", 0) * fu
        ceil, nosub = fm.get("ceiling_pct"), fm.get("no_subagents_from_pct")
        ov = fm.get("override") or {}
        if ov and until < dt.datetime.fromisoformat(ov["until"]):
            ceil, nosub = ov.get("ceiling_pct", ceil), ov.get("no_subagents_from_pct", nosub)
        print(f"estimated Fable meter: {fest:.0f}%  (ceiling {ceil}%; {fu:.1f} M weighted Fable units; "
              f"no Fable subagents from {nosub}%)")
        hit = est >= cal.get("budget_pct", 100) or (fm and fest >= (ceil or 100))
        print("BUDGET " + ("REACHED" if hit else "not reached"))


if __name__ == "__main__":
    main()
