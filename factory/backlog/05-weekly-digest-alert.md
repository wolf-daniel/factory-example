# Weekly portfolio digest and a failure alert

<!-- labels: -->
## Problem
The team wants a Monday summary of pipeline movement without opening the app, and someone
should know when background jobs fail.

## Outcome
A scheduled job builds a weekly digest (deals moved stage, new deals, extraction failures)
and stores/renders it at `/digests/:week`. A job-failure alert is defined as code.

## Notes
- No email provider yet: the digest renders in-app. The alert is defined as code but needs a
  **human task** to wire a real notification target (e.g. create a webhook URL and store it
  as a repo secret) — the agent must create it with `factory human-task` and a verify command.
- Factory focus: scheduled job, human-task + verify, runs in parallel with 03.
