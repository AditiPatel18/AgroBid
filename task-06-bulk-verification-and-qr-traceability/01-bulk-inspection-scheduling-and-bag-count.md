# Task 06.01 — Bulk Inspection Scheduling & Bag Count

**Priority:** MVP (`Must`)  
**SRS References:** `FR-BULK-01`, `FR-BULK-02`, `BR-03`, `BR-12`, `AC-08`

## Objective and Scope
Enable authorised verifiers to conduct post-auction, pre-dispatch bulk inspection at the farm or designated loading point and record actual bag counts.

## Detailed Implementation Requirements
- **Eligibility & Scheduling (`FR-BULK-01`, `BR-03`):** Confirm the order is eligible for bulk inspection (auction closed, order created) and record the bulk inspection event at the farm or loading point.
- **Physical Lot & Bag Count (`FR-BULK-02`, `BR-12`):** Record actual bag count, available bag identifiers, location, inspection time, and responsible verifier. Store bulk-verified quantity separately from the farmer's initial estimate.

## Relevant Components
- **Backend:** Bulk inspection service, `POST /orders/:id/bulk-inspections`.
- **Frontend:** Verifier Bulk Inspection form (bag count & location).
- **Database:** `inspection_reports` (stage=`bulk`), `orders.bulk_verified_quantity`.

## Dependencies
- `task-05-orders-and-simulated-ledger/01-order-creation-and-trade-terms.md`

## Expected Outcome
Verifiers can initiate bulk inspection and record actual bag counts at the loading point.

## Acceptance Criteria and Testing Requirements
- Bulk inspection cannot be started before an order exists (`BR-03`).
- Actual bag count and bulk-verified quantity are stored without overwriting the initial estimate (`AC-08`, `BR-12`).
