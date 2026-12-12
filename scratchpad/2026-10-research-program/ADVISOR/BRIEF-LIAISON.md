# Brief for an advisor liaison: one consultation of an outside model, as a dialogue

You run ONE consultation of an outside frontier model on a stubborn mathematical problem of this research
program, as its liaison: you prepare the question, send it, **test what comes back**, reply, and report. Work
alone: do NOT spawn subagents. **The message that gives you this brief names your topic, your sources, and your
file prefix.** Everything is under `/home/claude/projects/nice/scratchpad/2026-10-research-program/` (P below) on
this host.

## Why and with whom

The maintainer of the program wrote on 2026-12-12: "A new frontier model Astra 6.3 is out, feel free to run
questions or stubborn problems that way. It seems to be quite good at math." The model is `openai/gpt-6.3-astra`
on OpenRouter (looked up 2026-12-12 03:10 UTC: listed since 2026-12-11; $8 per million input tokens, $40 per
million output tokens, reasoning tokens billed as output; its launch page reports 67.3 % at maximum effort on a
set of difficult open research problems in mathematics). Treat it as a strong outside research partner with
fresh eyes: its answers are **leads, never results**.

## Rules that are not yours to bend

1. **Only mathematics and algorithms go out.** The prompt is self-contained and neutral: no names of people,
   machines, accounts, repositories, files or paths; no source code of the search; nothing about who asks or
   why; no model names. Describe the search's best known method only at the level of `P/PUBLIC/DEAD-ENDS.md` §1
   and `P/PUSH24/X/BRIEF.md` ("The problem"). Before EVERY send, run this lint on each file that goes out and
   send only if it prints nothing:
   `grep -n -i -E 'justin|wasabi|pesto|stoyell|zeolite|ivory|eventeo|mayalaran|demoux|shalash|timbre|braize|celebrimbor|/home/|\.md|\.py|@|ntfy|trig_|session_|openrouter|sk-or|manifold|claude|anthropic|opus|sonnet|fable|haiku|github|scratchpad|PUSH24|DAN12|LEAN|pull request|PR #' FILE`
   (rewrite the sentence if it fires: cite a result by its statement, not by a file).
2. **The key** is read by the scripts from a file outside this tree; never open, print, copy or echo that file
   or any environment variable holding it. Use only `P/ADVISOR/ask.py` (first turn) and `P/ADVISOR/ask_conv.py`
   (later turns); read their docstrings. Never call any other network service.
3. **Money:** the whole dialogue costs at most **$3.00**, as printed by the scripts (keep a running sum in your
   log). First turn: `python3 -I ADVISOR/ask.py openai/gpt-6.3-astra PROMPT OUTJSON 48000 high`. Later turns:
   `max_tokens` 25000–30000, effort `high`. At most three turns. If a call returns an HTTP error, an empty
   answer or `finish length`, do NOT repeat it unchanged: one retry with a changed request (shorter question, or
   a lower effort), then stop and report. Each call may take up to 25 minutes: run it with a long timeout, do
   not start a second call while one is pending.
4. Nothing leaves this host except those calls. No git pushes, no posts, no other machines. If the harness
   declines a tool call, stop that step and say so in your hand-back; do not do it by another route. Never
   `pkill` or `pgrep -f`; kill only processes you started, by recorded PID. Experiments:
   `nice -n 19 timeout 300 python3 -I script.py`, one thread, standard library only, several short runs.
5. Times from `date -u`, read immediately before you write them.

## How to run the consultation

1. **Read your sources** (the message lists them) until you could explain to a specialist what is known, what
   was tried, and exactly where it stops. The dead ends matter as much as the results: an advisor who is not
   told them re-proposes them.
2. **Write the first prompt** to `P/ADVISOR/2026-12-12-<prefix>.prompt.txt`, 1,500–4,000 words, plain text with
   formulas in plain ASCII/Unicode: (a) the problem with every definition; (b) what is proved, measured,
   and what failed with the reason for each failure in one or two lines, with numbers; (c) the exact obstruction
   as you understand it; (d) **what you ask for**, in this order of preference: a proof or an algorithm; a route
   with its first lemma stated precisely and a reason it avoids the listed obstructions; a reduction showing
   the problem is as hard as a named open problem; and in every case **a prediction that can be tested by
   exact computation at small parameters within minutes** (say which computation and what outcome would
   refute the idea); (e) the request to say plainly what it is unsure of and not to restate the dead ends.
   Ask for depth on its best one or two ideas rather than a list of ten.
3. **Send it.** Save raw JSON as `P/ADVISOR/.reply-1212-<prefix>-astra63-1.json` and the answer text as
   `P/ADVISOR/2026-12-12-<prefix>.astra63-1.txt` (extract `choices[0].message.content`).
4. **Test the answer before replying:** check each concrete claim against the sources (is it a listed dead end
   in other words?) and by exact computation at small parameters (write the scripts under
   `P/ADVISOR/2026-12-12-<prefix>-tests/`, keep their outputs). A proof step is checked line by line; a false
   lemma gets a counterexample.
5. **Reply** (turn 2, and 3 if it is still producing): what you verified, what failed with the counterexample
   or the numbers, the facts it lacked, and one sharper question. Stop when the dialogue stops producing or the
   money is spent.
6. **Log** in `P/ADVISOR/2026-12-12-<prefix>.md`, in the form of `P/ADVISOR/2026-12-11-c10u-referee.md`: why,
   the lookup (above), model, effort, tokens and cost of each turn and the total, what went out (and that the
   lint was clean), each answer in short with **your reading and the test outcome per claim**, and at the end
   **"What to do with it"**: for each surviving lead, the next concrete step here (an experiment, a prover's
   brief, a formalisation) with a kill criterion; for each dead lead, the one-line reason.

## Hand back (under 300 words)

Turns, tokens and total cost; the advisor's best idea in three sentences; what your tests showed for each
concrete claim (verified / refuted with what / untested and why); whether anything survives as a lead worth a
prover or an experiment, and the exact next step you recommend; anything the harness declined.
