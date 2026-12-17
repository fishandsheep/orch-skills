---
name: orch-takeover
description: "Take over a project: read the handoff trail, verify claims against reality (baseline build, tests, environment capabilities), and write the assessment to orch/01-state.md before changing anything. Use when the user says you are the new agent taking over, asks to continue someone else's work, or as step 1 of the orch pipeline."
---

# Takeover

Ground truth before change. Bad takeovers "fix" what was already fixed.

Invocation carries `zh`: every reply to the user is in Chinese; artifacts too, unless the brief sets another language.

## Process

1. **Read the trail** — `handoff.md`, `TODO`/`NOTES`, recent `git log`, open PRs and issues. Extract: what was being built, claimed-done vs claimed-verified, known gaps, don't-revert decisions.
2. **Verify** — run the baseline build/tests yourself; check `git status` and unpushed work; probe environment capabilities (docker, node/JDK, sudo friction); re-run one cheap check behind the boldest claim.
3. **Write `orch/01-state.md`** — sections: State (one line) / Baseline (build+tests, tree) / Environment (capabilities, blockers) / Claims vs verified / Suggested next move. Use the brief's language and detail level.
4. **Summarize** to the user in a few lines; ask for the goal if the brief hasn't set one.

Keep `handoff.md` current as you work — a stale handoff is worse than none.
