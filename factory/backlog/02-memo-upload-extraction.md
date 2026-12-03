# Upload an offering memo and extract key terms

<!-- labels: risk:prompt -->
## Problem
Analysts retype key terms (price, units, square footage, NOI claimed, cap rate claimed,
broker) from offering memos (PDF) into spreadsheets.

## Outcome
On a deal page, the user uploads a PDF memo. A background job extracts key terms into
structured fields with a per-field confidence. The deal page shows extraction status and
results; low-confidence fields are flagged.

## Notes
- Extraction goes through `packages/llm`; previews and CI use the `fake` provider with
  recorded fixtures. Add a small eval set (3–5 memos) runnable against the real provider.
- Claimed NOI/cap rate are *claims*, stored as extracted text/values — not computed.
- Factory focus: worker + storage + LLM + evals; `risk:prompt` gate.
