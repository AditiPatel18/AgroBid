# Task 08.04 — Cancellations, Refunds & Buyer Default

**Priority:** Advanced (`Should`)  
**SRS References:** `FR-SET-09`, `BR-09`, Section 6.4

## Objective and Scope
Handle order cancellation, refund, and buyer-default workflows with explicit statuses, supporting evidence, and ledger reversals/adjustments.

## Detailed Implementation Requirements
- **Cancellation / Refund / Default (`FR-SET-09`, `BR-09`):** Apply configured order rules for cancellation, refund, or buyer default; record resulting status, reason, and supporting evidence.
- **Ledger Adjustments (Sec 4.4):** Post balanced reversal/adjustment entries in the simulated ledger (never delete original postings).

## Relevant Components
- **Backend:** Order cancellation/default service, ledger reversal handler.
- **Frontend:** Cancellation/Default request & admin review UI.
- **Database:** `orders`, `ledger_entries`, `audit_events`.

## Dependencies
- `task-08-acceptance-disputes-and-settlement/03-conditional-settlement-calculation-and-payout.md`

## Expected Outcome
Cancellations, refunds, and buyer defaults follow explicit, auditable state transitions and ledger adjustments.

## Acceptance Criteria and Testing Requirements
- Cancellation/default updates order status with reason and evidence.
- Ledger reflects balanced reversal/refund entries.

## Unresolved Decisions
- Fair, contractually agreed buyer/farmer cancellation and default penalty/refund rules (SRS Sec 6.4).
