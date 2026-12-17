# Task 08.03 — Conditional Settlement Calculation & Payout

**Priority:** `FR-SET-04`, `07`, `08` = MVP (`Must`); `FR-SET-05`, `06` = Advanced (`Should`)  
**SRS References:** `FR-SET-04` to `FR-SET-08`, `BR-06`, `BR-10`, `AC-05`, `AC-12`

## Objective and Scope
Calculate conditional settlement based on agreed price, accepted quantity, and pre-agreed adjustment rules, and post idempotent, itemised settlement entries to the simulated ledger.

## Detailed Implementation Requirements
- **Settlement Calculation (`FR-SET-04`, `BR-06`):** Apply agreed price basis, accepted quantity, and pre-agreed quality/weight adjustment rules.
- **Split Accepted/Disputed Portions (`FR-SET-05` - Should):** Calculate eligible settlement for the accepted portion while retaining the disputed portion in a pending/held state where permitted.
- **Itemised Breakdown (`FR-SET-06` - Should, `AC-12`):** Itemise farmer payout, buyer charges, inspection fee, platform fee, and configured adjustments rather than combining into one unexplained figure.
- **Duplicate & Over-Settlement Protection (`FR-SET-07`, `BR-10`, `AC-05`):** Check available reserved amount and prior settlement records; reject excessive or duplicate settlement requests.
- **Auditable Statement (`FR-SET-08`):** Store calculation inputs, applied rules, deductions, and resulting amounts linked to order and ledger events.

## Relevant Components
- **Backend:** Settlement calculator & posting service (`/orders/:id/settle`).
- **Frontend:** Itemised Settlement Statement view.
- **Database:** `ledger_entries`, `orders`, `audit_events`.

## Dependencies
- `task-08-acceptance-disputes-and-settlement/02-dispute-submission-and-admin-review.md`
- `task-05-orders-and-simulated-ledger/03-idempotent-financial-events-and-reconciliation.md`

## Expected Outcome
Settlements are itemised, auditable, bounded by reserved funds, and protected against duplication.

## Acceptance Criteria and Testing Requirements
- Settlement amount matches `accepted_quantity * agreed_price +/- adjustments` (`AC-12`).
- Replaying settlement request does not create duplicate payout (`AC-05`, `AC-12`).
- Settlement exceeding reserved amount is rejected.

## Unresolved Decisions
- Exact platform fee %, inspection fee, and quality/weight adjustment formulas (`FR-SET-04`, `FR-SET-06`).
