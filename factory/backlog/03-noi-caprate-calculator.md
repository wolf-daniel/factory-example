# NOI and cap-rate calculator per deal

<!-- labels: risk:golden -->
## Problem
Brokers' claimed NOI and cap rate are often optimistic. Analysts need our own numbers.

## Outcome
A deal has an "underwriting" panel: inputs (gross rent, vacancy %, operating expenses,
price) and computed outputs (EGI, NOI, cap rate), shown next to the broker's claims with the
difference highlighted.

## Notes
- All math in `packages/core`, covered by golden fixtures. Changing existing golden values
  requires the `risk:golden` gate.
- Factory focus: golden tests, risk gate, numbers-from-code rule.
