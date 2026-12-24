#!/usr/bin/env python3
"""Round 11, Amendment 1: the leg graph after the audit (leg L15b added) and the schedules for seven and for
four builders.

Input: the estimates of DESIGN-ROUND11.md Part 4 (minutes, lines) and the dependencies between legs of the round
(L0 is compiled already and is a dependency of nothing here).  Two models:
  rule 6:  a builder works its legs in the given order without waiting (a leg whose imports are not DONE is
           written against their frozen types as hypotheses); a leg is DONE at
           max(its own finish, latest DONE of its dependencies + 5 min for the discharge);
  strict:  a leg cannot START before its dependencies are DONE (the builder idles).
It assumes that every estimate holds and that the shared lock costs nothing; it is a comparison of assignments,
not a forecast.  Run: python3 -I sched.py
"""

LEGS = {  # leg: (minutes, lines, dependencies)
    "L0": (5, 128, []), "L1": (15, 110, []), "L2": (40, 300, []), "L3": (40, 350, []), "L4": (50, 500, []),
    "L5": (45, 400, []), "L6": (30, 300, []), "L7": (60, 500, ["L5"]), "L8": (60, 400, []),
    "L9": (90, 650, ["L8"]), "L10": (45, 400, []), "L11": (45, 400, []), "L12": (50, 400, []),
    "L13": (60, 700, ["L2"]), "L14": (150, 2000, ["L2"]), "L15": (90, 1100, ["L2"]),
    "L15b": (5, 10, ["L13", "L14", "L15"]), "L16": (35, 350, []), "L17": (80, 800, ["L2"]), "L18": (35, 350, []),
    "L19": (20, 200, ["L16", "L17", "L18"]), "L20": (15, 120, ["L15b", "L19", "L12"]),
    "L21": (50, 500, ["L3", "L4", "L6", "L7"]), "L22": (90, 800, []), "L23": (120, 1100, ["L9", "L10", "L11"]),
    "L24": (80, 700, ["L11"]), "L25": (25, 250, ["L20", "L15b", "L1"]),
    "L26": (50, 450, ["L19", "L17", "L21", "L22", "L7", "L23", "L24", "L25"]),
}

SEVEN_BEFORE = {  # the assignment of the first design, with L15b given to C (for comparison only)
    "A": ["L0", "L2", "L1", "L17", "L19", "L20", "L25"],
    "B": ["L3", "L12", "L16", "L21", "L26"],
    "C": ["L13", "L15", "L15b", "L4"],
    "D": ["L5", "L6", "L7", "L22"],
    "E": ["L14", "L24"],
    "F": ["L8", "L9", "L18", "L10"],
    "G": ["L11", "L23"],
}

SEVEN = {  # Amendment 1: C2 (L10) moves from F to G, so that C4 waits for one foreign leg (C1) only
    "A": ["L0", "L2", "L1", "L17", "L19", "L20", "L25"],
    "B": ["L3", "L12", "L16", "L21", "L26"],
    "C": ["L13", "L15", "L15b", "L4"],
    "D": ["L5", "L6", "L7", "L22"],
    "E": ["L14", "L24"],
    "F": ["L8", "L9", "L18"],
    "G": ["L11", "L10", "L23"],
}

FOUR = {
    "1": ["L2", "L18", "L13", "L15", "L14", "L15b"],
    "2": ["L0", "L1", "L16", "L17", "L12", "L19", "L24", "L20", "L25", "L26"],
    "3": ["L5", "L6", "L7", "L3", "L4", "L21", "L22"],
    "4": ["L8", "L9", "L11", "L10", "L23"],
}


def check(assign):
    seen = [x for legs in assign.values() for x in legs]
    assert sorted(seen) == sorted(LEGS), sorted(set(LEGS) ^ set(seen))


def topo():
    order, done = [], set()
    while len(order) < len(LEGS):
        for k, (_, _, deps) in LEGS.items():
            if k not in done and all(d in done for d in deps):
                order.append(k)
                done.add(k)
    return order


def rule6(assign):
    own = {}
    for b, legs in assign.items():
        t = 0
        for k in legs:
            t += LEGS[k][0]
            own[k] = t
    done = {}
    for k in topo():
        deps = LEGS[k][2]
        done[k] = max([own[k]] + [done[d] + 5 for d in deps])
    return own, done


def strict(assign):
    done, free, pos = {}, {b: 0 for b in assign}, {b: 0 for b in assign}
    while len(done) < len(LEGS):
        progressed = False
        for b, legs in assign.items():
            while pos[b] < len(legs):
                k = legs[pos[b]]
                deps = LEGS[k][2]
                if not all(d in done for d in deps):
                    break
                start = max([free[b]] + [done[d] for d in deps])
                done[k] = start + LEGS[k][0]
                free[b] = done[k]
                pos[b] += 1
                progressed = True
        assert progressed, "deadlock: an order that waits on itself"
    return done


def report(name, assign):
    check(assign)
    own, done = rule6(assign)
    sdone = strict(assign)
    print(f"== {name}")
    for b, legs in assign.items():
        mins = sum(LEGS[k][0] for k in legs)
        lines = sum(LEGS[k][1] for k in legs)
        print(f"  {b}: {mins:4d} min {lines:5d} lines  " + " ".join(f"{k}@{done[k]}" for k in legs))
    last = max(done, key=done.get)
    print(f"  rule 6: last DONE {last} at {done[last]} min ({done[last] / 60:.1f} h); "
          f"strict: L26 at {sdone['L26']} min ({sdone['L26'] / 60:.1f} h)")
    for m, legs in (("M1", ["L%d" % i for i in range(1, 13)]),
                    ("M2", ["L%d" % i for i in range(13, 25)] + ["L15b"]), ("M3", ["L25", "L26"])):
        print(f"  {m}: rule 6 {max(done[k] for k in legs)} min, strict {max(sdone[k] for k in legs)} min")


if __name__ == "__main__":
    tot_m = sum(v[0] for v in LEGS.values())
    tot_l = sum(v[1] for v in LEGS.values())
    free = [k for k, v in LEGS.items() if not v[2]]
    print(f"{len(LEGS)} legs, {tot_m} min ({tot_m / 60:.1f} builder-hours), {tot_l} lines")
    print("no dependency on another leg:", " ".join(free), f"({len(free)} legs)")
    print("depend on L2 (W1) only:", " ".join(k for k, v in LEGS.items() if v[2] == ["L2"]))
    # the longest chain of dependencies, by time (unlimited builders, strict)
    depth = {}
    for k in topo():
        depth[k] = LEGS[k][0] + max([depth[d] for d in LEGS[k][2]] + [0])
    path, k = [], "L26"
    while True:
        path.append(k)
        deps = LEGS[k][2]
        if not deps:
            break
        k = max(deps, key=lambda d: depth[d])
    print(f"longest dependency chain: {' <- '.join(path)} = {depth['L26']} min")
    report("seven builders, first design with L15b (comparison)", SEVEN_BEFORE)
    report("seven builders (Amendment 1)", SEVEN)
    report("four builders (Amendment 1)", FOUR)
