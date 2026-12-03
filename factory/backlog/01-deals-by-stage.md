# Deals list grouped by stage

<!-- labels: -->
## Problem
An analyst opening the app wants to see at a glance where every deal stands. The current
`/deals` page is a flat table.

## Outcome
The deals list groups deals by stage (sourced → screening → underwriting → offer → closed/dead),
with a count per group, and lets the user collapse groups and filter by name.

## Notes
- Fixture data only; no backend changes expected beyond what exists.
- Factory focus: UI-only path through spec → shape → preview → G2.
