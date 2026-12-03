# Inline edit of extracted terms, with audit trail

<!-- labels: needs:arch-gate -->
## Problem
Extraction gets some fields wrong. Analysts need to correct them, and we need to know who
changed what and when, and what the original extracted value was.

## Outcome
Extracted fields are editable inline on the deal page. Every edit is stored with user,
timestamp, old value and new value, and the field shows "edited" with a history popover.

## Notes
- Likely schema change (field-level provenance) → G1b architecture gate.
- Dry-run script: at G2, request a UX change that also needs an API change (e.g. "bulk edit
  in a side panel instead of inline") and verify the decision cascade.
