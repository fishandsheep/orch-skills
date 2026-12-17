---
name: orch-ask
description: "Interview the user to shape an orch pipeline run: goal and finish line, which steps to run, permission to challenge existing decisions, competitors to research, verification environment, and artifact language/detail. Writes the answers as orch/00-brief.md — the configuration every orch step reads. Use when invoked as \"orch-ask\", or when the user wants to customize the takeover-to-production flow before it runs."
---

# Ask before the run

A focused interview that turns "make it production-ready" into a brief the pipeline can follow. Ask with the question tool where available — options plus a free-text escape; batch related questions; skip anything the user already answered.

Invocation carries `zh`: every reply to the user is in Chinese; artifacts too, unless the brief sets another language.

## Questions (defaults in parentheses)

1. **Goal** — what does "done" mean for this project? (production-ready: functional end-to-end, clean, secure, real users)
2. **Steps** — run all four (`takeover`, `outclass`, `ship`, `review`)? Include competitor research? (all; research included)
3. **Competitors** — which products define "good" here? (I pick 2–4 in the outclass step)
4. **Permissions** — may I challenge existing decisions, remove low-value code, refactor? (yes, with judgment and a recorded reason)
5. **Environment** — where does it really run (docker, server, CI)? Any known friction? (I discover it)
6. **Artifacts** — language and detail level for the `orch/` files? (match the user's language; concise)

## Output

Write `orch/00-brief.md`:

```markdown
# Brief — <project> — <date>
Goal: ...
Finish line: ...
Steps: takeover, outclass, ship, review   # cross out what's not wanted
Competitors: ... | auto
Permissions: ...
Environment: ...
Artifacts: language ..., detail ...
Open questions: ...
```

Tell the user they may hand-edit the brief before running `orch`; re-running `orch-ask` updates it.
