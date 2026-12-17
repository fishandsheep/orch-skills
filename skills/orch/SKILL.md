---
name: orch
description: "Run the full takeover-to-production pipeline on a project: brief → takeover → outclass (optional) → ship → review. Runs straight through with no pauses by default; append `step` to pause after each step for artifact review (\"down\" at any pause finishes the rest in one go), and `zh` for Chinese replies. Each step writes a Markdown artifact under orch/ that the user can tweak. Use when the user says to run the whole orchestrator flow end to end, \"boil the ocean\", or take a project from handoff to production-ready in one go."
---

# Orchestrator pipeline

Direct invocation of every phase. Each step is also its own skill — run them by loading the skill, not by re-deriving its process.

## Artifacts

Every step writes one plain-Markdown file under `orch/` in the project. The user may edit any artifact between steps; the edited file is authoritative and later steps must honor it.

| File | Step skill | Contents |
|------|-----------|----------|
| `orch/00-brief.md` | `orch-ask` | goal, finish line, steps, permissions, artifact language/detail |
| `orch/01-state.md` | `orch-takeover` | verified state assessment |
| `orch/02-competition.md` | `orch-outclass` | comparison table, match/exceed/keep-unique |
| `orch/03-tasks.md` | `orch-ship` | live task table, driven to done |
| `orch/04-review.md` | `orch-review` | findings, dispositions, fix evidence |

## Arguments

- `step` — without it the pipeline runs straight through: no pauses between steps; stop only on a red baseline or a failed verification. With it: pause after each step's summary and ask continue / adjust the artifact / skip. `down` from the user at any pause — or mid-step — finishes the remaining steps in one straight-through run.
- `zh` — every reply to the user is in Chinese (summaries, questions, reports); artifacts too, unless the brief sets another language. Works on every orch command.

## Process

1. **Brief first.** Read `orch/00-brief.md` if it exists. If not, either run `orch-ask` (full interview) or write a minimal brief from what the user has told you — say which you did.
2. **Run the enabled steps in order** (the brief lists them; default all four). For each: load the step skill, do the work, write the artifact, give the user a short summary.
3. **Honor edits.** Adjust downstream steps to an edited artifact; never silently overwrite user changes.
4. **Close.** `handoff.md` reflects the shipped state; report with paths to all artifacts.

Skip `orch-outclass` when the brief says no competitive research is wanted.
