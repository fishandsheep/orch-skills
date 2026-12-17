---
name: orch-review
description: "Close the quality loop: run the code-review skill (standards + spec, parallel sub-agents) on the work, triage findings, fix the real ones at root cause with pinning tests, re-test, and write orch/04-review.md. Use when a review just ran, the user asks to fix review findings, or as the final quality gate of the orch pipeline."
---

# Review and fix

Turns a review from a report into a quality gate. The reviewing itself is delegated to the `code-review` skill.

Invocation carries `zh`: every reply to the user is in Chinese; artifacts too, unless the brief sets another language.

## Process

1. **Run `code-review`** on the fixed point the work started from. No spec? Use the brief's goal as the spec and say so.
2. **Triage** — hard violations / spec misses (fix), judgement-call smells (fix those sharing a root cause; note the rest), out-of-scope (record as known trade-offs).
3. **Fix at root cause** — one seam often dissolves several smells; fix the docs/defaults a finding implicates; add the test that would have caught it. If a fix changes user-visible behavior, tell any running docs agent the delta.
4. **Re-verify** — full suite green, no skipped tests; behavior-affecting fixes re-verified in the real environment.
5. **Write `orch/04-review.md`** — per axis: findings / fixed (root-cause note) / deferred (reason) / evidence (test counts, live checks). The user may adjust dispositions here; reopened findings loop back to step 3.
