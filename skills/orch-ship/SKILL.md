---
name: orch-ship
description: "Drive a project to its finish line: maintain a task table, loop each task to the quality bar, orchestrate sub-agents with fact sheets, verify end-to-end in the real environment. Progress lives in orch/03-tasks.md so the user can review and tweak it at any moment. Use when the user asks to make a project production-ready, finish or polish it for real users, or as the ship step of the orch pipeline."
---

# Ship

Production-ready: functional end-to-end, clean, secure — for real users, not a demo. You may challenge existing decisions, remove low-value code, and refactor, with judgment and a recorded reason (the brief grants or limits this).

Invocation carries `zh`: every reply to the user is in Chinese; artifacts too, unless the brief sets another language.

## Process

1. **Task table** — read `orch/03-tasks.md` if it exists; else create it from the brief's goal (and `orch/02-competition.md` if present). Columns: task / done-looks-like / verification / status.
2. **Loop each task to the bar** — implement → verify → fix → re-verify; never park a task at "mostly done". Never weaken a test to pass; fix what it is honest about.
3. **Sub-agents with fact sheets** — fresh-context agents get only verified facts, exact paths, exact commands; verify their output afterward (spot-check, re-run). Correct a running agent by replying with the delta.
4. **Update `orch/03-tasks.md` as you go** — status, evidence, and the task table IS the adjust point: the user may re-order, split, cross out, or add acceptance criteria between any two tasks; honor their edits before continuing.
5. **Verify in the real environment** — deploy/run the real thing and exercise primary user paths with real commands; unit-green is not the finish line. Every claim that later ships traces to a verification you ran.

Finish by updating `handoff.md`; the quality gate itself is the `orch-review` step.
