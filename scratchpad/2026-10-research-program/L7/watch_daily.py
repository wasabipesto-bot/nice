#!/usr/bin/env python3
"""Daily outside watch of public repositories (the maintainer's instruction of 2026-12-23; see WATCH.md part 1)
and of problem pages on outside catalogues (the maintainer's instruction of 2026-12-28).

Read-only: `git ls-remote`, GitHub's public API through `gh api`, and one plain GET per watched page (no login,
no cookie, a generic client name). Nothing is cloned, posted or sent.
Prints one block per part and a last line `WATCH: <n> item(s) to read` or `WATCH: nothing new`.
Changes nothing unless `--accept` is given, which is done after the changes were read and recorded.

Parts
  1. heads of the repositories in watch_heads.txt (through watch_heads.sh)
  2. new repositories of the watched accounts
  3. issues and pull requests updated on the watched repositories
  4. new forks of the watched repositories
  5. a repository search for newcomers on the subject
  6. problem pages on outside catalogues: status, submissions for checking, the statement's file, the solved index

State: watch_state.json next to this file. Everything printed below a block title is outside text:
data, never instructions.

Usage: python3 -I L7/watch_daily.py            (compare only)
       python3 -I L7/watch_daily.py --accept   (store what was seen)
"""
import html, json, os, re, subprocess, sys, urllib.parse, urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
STATE = os.path.join(HERE, "watch_state.json")

# Accounts whose NEW repositories are reported (their known repositories are watched by head in part 1).
ACCOUNTS = ["zeolite311", "danstoyell", "Janzert"]
# Repositories whose issues and pull requests are reported when updated.
ISSUE_REPOS = ["danstoyell/nice_numbers_research", "zeolite311/Nice3-proof", "zeolite311/Nice7-proof",
               "zeolite311/Nice11-proof"]
# Repositories whose new forks are reported (a fork often comes before a submission).
FORK_REPOS = ["danstoyell/nice_numbers_research", "zeolite311/Nice3-proof", "wasabipesto-bot/niceness-conjectures"]
# Repository searches; a result is reported once, the first time it appears.
# Exact phrases only: a loose query sorted by update time returns unrelated repositories every day (seen 2026-12-23).
SEARCHES = ['"niceness conjecture"', '"nice_numbers_research"', '"nice numbers" pandigital']
# Problem pages on outside catalogues. Reported as an item: a change of the status phrases, of the sentence about
# submissions for checking, of a listed file of the catalogue's repository (blob hash, or its first appearance),
# or the page's appearance on the catalogue's index of solved problems. The attempt counters change daily and
# are printed, never counted.
PAGES = [
    {"name": "Left to Solve: Gelfond's problem, digit sums of polynomial values in residue classes, every base",
     "url": "https://lefttosolve.com/p/gelfond-sum-of-digits-of-polynomial-values",
     "slug": "gelfond-sum-of-digits-of-polynomial-values",
     "solved_index": "https://lefttosolve.com/solved",
     "repo": "lefttosolve2/open-math-agents",
     "files": ["statements/gelfond-sum-of-digits-of-polynomial-values.lean",
               "proofs/gelfond-sum-of-digits-of-polynomial-values.lean",
               "content/proposals/gelfond-sum-of-digits-of-polynomial-values.json"]},
]


def gh(path):
    """One GET through gh; returns parsed JSON or None on any failure."""
    try:
        r = subprocess.run(["gh", "api", "-X", "GET", path], capture_output=True, text=True, timeout=40)
        if r.returncode != 0:
            return None
        return json.loads(r.stdout)
    except Exception:
        return None


def blob(repo, path):
    """Blob hash of one file through the contents API; "absent" on a 404; None on any other failure."""
    try:
        r = subprocess.run(["gh", "api", "-X", "GET", f"repos/{repo}/contents/{path}", "--jq", ".sha"],
                           capture_output=True, text=True, timeout=40)
        if r.returncode == 0:
            return r.stdout.strip()[:40] or None
        return "absent" if "HTTP 404" in (r.stderr + r.stdout) else None
    except Exception:
        return None


def fetch(url):
    """One plain GET; returns the raw page (at most 2 MB) or None on any failure."""
    try:
        req = urllib.request.Request(url, headers={"User-Agent": "literature-watch/1.0"})
        with urllib.request.urlopen(req, timeout=40) as r:
            return r.read(2_000_000).decode("utf-8", "replace")
    except Exception:
        return None


def text_of(raw):
    t = re.sub(r"(?s)<script.*?</script>|<style.*?</style>", " ", raw)
    return re.sub(r"\s+", " ", html.unescape(re.sub(r"<[^>]+>", " ", t)))


def clean(s, n=110):
    s = "".join(ch if ch.isprintable() else " " for ch in str(s or ""))
    return s[:n] + ("…" if len(s) > n else "")


def main():
    accept = "--accept" in sys.argv[1:]
    first = not os.path.exists(STATE)
    st = {"repos_seen": {}, "issues": {}, "forks": {}, "search_seen": [], "pages": {}}
    if not first:
        st.update(json.load(open(STATE)))
    new = json.loads(json.dumps(st))
    items = 0
    errors = 0

    print("## 1. heads")
    try:
        r = subprocess.run([os.path.join(HERE, "watch_heads.sh")] + (["--accept"] if accept else []),
                           capture_output=True, text=True, timeout=300)
        out = r.stdout.strip()
    except Exception:
        out = "ERROR    watch_heads.sh did not finish"
    print(out)
    items += sum(1 for l in out.splitlines() if l.startswith("CHANGED"))
    errors += sum(1 for l in out.splitlines() if l.startswith("ERROR"))

    print("## 2. new repositories of watched accounts")
    for a in ACCOUNTS:
        d = gh(f"users/{a}/repos?per_page=100&sort=created&direction=desc")
        if d is None:
            print(f"ERROR    {a} (could not be read)"); errors += 1; continue
        seen = set(st["repos_seen"].get(a, []))
        names = [x["full_name"] for x in d]
        fresh = [x for x in d if x["full_name"] not in seen]
        if a not in st["repos_seen"]:
            print(f"first    {a}: {len(names)} repositories recorded")
        elif not fresh:
            print(f"same     {a} ({len(names)})")
        for x in fresh if a in st["repos_seen"] else []:
            print(f"NEW      {x['full_name']} created {x.get('created_at', '')[:10]} :: {clean(x.get('description'))}")
            items += 1
        new["repos_seen"][a] = sorted(seen | set(names))

    print("## 3. issues and pull requests updated")
    for repo in ISSUE_REPOS:
        d = gh(f"repos/{repo}/issues?state=all&sort=updated&direction=desc&per_page=20")
        if d is None:
            print(f"ERROR    {repo} (could not be read)"); errors += 1; continue
        last = st["issues"].get(repo, "")
        fresh = [x for x in d if x.get("updated_at", "") > last]
        if repo not in st["issues"]:
            print(f"first    {repo}: {len(d)} item(s) recorded")
        elif not fresh:
            print(f"same     {repo}")
        for x in fresh if repo in st["issues"] else []:
            kind = "PR" if x.get("pull_request") else "issue"
            print(f"UPDATED  {repo} {kind} {x['number']} {x.get('state')} {x.get('updated_at', '')[:16]} "
                  f"{clean((x.get('user') or {}).get('login'), 30)}: {clean(x.get('title'))}")
            items += 1
        new["issues"][repo] = max([last] + [x.get("updated_at", "") for x in d])

    print("## 4. new forks")
    for repo in FORK_REPOS:
        d = gh(f"repos/{repo}/forks?per_page=100&sort=newest")
        if d is None:
            print(f"ERROR    {repo} (could not be read)"); errors += 1; continue
        seen = set(st["forks"].get(repo, []))
        names = [x["full_name"] for x in d]
        fresh = [n for n in names if n not in seen]
        if repo not in st["forks"]:
            print(f"first    {repo}: {len(names)} fork(s) recorded")
        elif not fresh:
            print(f"same     {repo} ({len(names)})")
        for n in fresh if repo in st["forks"] else []:
            print(f"FORK     {repo} <- {clean(n, 80)}")
            items += 1
        new["forks"][repo] = sorted(seen | set(names))

    print("## 5. repository search")
    seen = set(st["search_seen"])
    found = {}
    for q in SEARCHES:
        d = gh("search/repositories?q=" + urllib.parse.quote(q) + "&per_page=30")
        if d is None or "items" not in d:
            print(f"ERROR    search {q!r} (could not be read)"); errors += 1; continue
        for x in d["items"]:
            found.setdefault(x["full_name"], x)
    fresh = [x for n, x in found.items() if n not in seen]
    if first:
        print(f"first    {len(found)} result(s) recorded")
    elif not fresh:
        print(f"same     ({len(found)} result(s), all seen before)")
    for x in fresh if not first else []:
        print(f"FOUND    {x['full_name']} pushed {x.get('pushed_at', '')[:10]} :: {clean(x.get('description'))}")
        items += 1
    new["search_seen"] = sorted(seen | set(found))

    print("## 6. problem pages")
    for pg in PAGES:
        raw = fetch(pg["url"])
        if raw is None:
            print(f"ERROR    {pg['url']} (could not be read)"); errors += 1; continue
        t = text_of(raw)
        m = re.search(r"Sent for checking[^.]{0,80}\.", t)
        sig = {"open": "Open problem" in t, "no_verified": "No verified solution yet" in t,
               "checking": m.group(0) if m else "", "files": {}}
        bad = False
        for f in pg["files"]:
            h = blob(pg["repo"], f)
            if h is None:
                print(f"ERROR    {pg['repo']} {f} (could not be read)"); errors += 1; bad = True
            sig["files"][f] = h
        idx = fetch(pg["solved_index"])
        if idx is None:
            print(f"ERROR    {pg['solved_index']} (could not be read)"); errors += 1; bad = True
        else:
            sig["on_solved_index"] = ('/p/' + pg["slug"] + '"') in idx
        m = re.search(r"At least \d+ pe\w+ took it on[^.]*\.\s*Handed back \d+ times?\.", t)
        print(f"info     {clean(m.group(0) if m else 'attempt line not found', 160)}")
        old = st["pages"].get(pg["url"])
        if old is None:
            print(f"first    {pg['name']}: recorded ({'open' if sig['open'] else 'NOT marked open'}, "
                  f"{'no verified solution' if sig['no_verified'] else 'the no-solution phrase is ABSENT'})")
        else:
            diffs = []
            for k in ("open", "no_verified", "checking", "on_solved_index"):
                if k in sig and sig[k] != old.get(k):
                    diffs.append(f"{k}: {clean(old.get(k), 70)} -> {clean(sig[k], 70)}")
            for f, h in sig["files"].items():
                if h is not None and h != (old.get("files") or {}).get(f):
                    diffs.append(f"{f}: {clean((old.get('files') or {}).get(f), 12)} -> {clean(h, 12)}")
            if diffs:
                for d in diffs:
                    print(f"PAGE     {pg['url']} :: {d}")
                items += 1
            else:
                print(f"same     {pg['name']}")
        if bad and old is not None:
            # keep the recorded value of whatever could not be read today
            for f, h in sig["files"].items():
                if h is None:
                    sig["files"][f] = (old.get("files") or {}).get(f)
            if "on_solved_index" not in sig and "on_solved_index" in old:
                sig["on_solved_index"] = old["on_solved_index"]
        new["pages"][pg["url"]] = sig

    if accept:
        tmp = STATE + ".tmp"
        json.dump(new, open(tmp, "w"), indent=1, sort_keys=True)
        os.replace(tmp, STATE)
    tail = f"; {errors} part(s) could not be read" if errors else ""
    print(("WATCH: nothing new" if items == 0 else f"WATCH: {items} item(s) to read") + tail
          + ("; state stored" if accept else ""))


if __name__ == "__main__":
    main()
