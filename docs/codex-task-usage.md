# Codex task usage groups

This fork adds a **Task usage (local estimate)** section to CodexBar's Codex cost-history menu.

It answers a different question from the account quota cards:

- **Account quota, credits, reset time** — provider-reported values already shown by CodexBar. These are the values that determine remaining plan capacity when the provider exposes them.
- **Task usage** — a local estimate reconstructed from the Codex session logs in the selected history window. It is useful for comparing a controller task with its visible child tasks; it is not a bill and does not deduct from a plan.

## What appears

Each row is sorted by estimated total tokens, highest first, and shows:

- the readable controller-task title;
- the number of visible child tasks;
- the summed estimated tokens for that task group; and
- the latest activity time.

The conversation rows below it also use the local task title instead of an opaque session ID. If no title is locally available, the UI says **Untitled task** rather than exposing an ID.

## Privacy boundary

The grouping uses only the existing local session scanner's session ID, recorded parent relationship, timestamps, and token counters, plus the local thread title. It does not render prompt text, assistant responses, filesystem paths, API keys, cookies, or account identifiers. No new network request is made for task usage.

## Scope limits

Groups contain the sessions visible in the chosen history window. If the controller task itself is outside that window, visible children are still grouped together; the newest available title is used as the label. The number is deliberately labelled an estimate because local logs and provider-reported quota use different accounting systems.
