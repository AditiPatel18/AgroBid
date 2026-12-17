# Task 07.04 — Partial Fulfilment & Logistics Exceptions

**Priority:** Advanced (`Should`)  
**SRS References:** `FR-LOG-08`, `FR-LOG-09`, `BR-09`

## Objective and Scope
Support partial pickup/delivery tracking and explicit recording of logistics exceptions (transporter no-show, damaged goods, missing bags, handling incidents).

## Detailed Implementation Requirements
- **Partial Fulfilment (`FR-LOG-08`):** Where allowed by the order, record each completed pickup/delivery portion and update the remaining outstanding quantity.
- **Logistics Exceptions (`FR-LOG-09`, `BR-09`):** Record exception type (transporter no-show, damaged goods, missing bags, handling incident), supporting evidence, and responsible party for follow-up.

## Relevant Components
- **Backend:** Partial fulfilment & exception logging endpoints.
- **Frontend:** Exception reporting modal and partial fulfilment progress indicator.
- **Database:** `transport_jobs` (exceptions/portions).

## Dependencies
- `task-07-logistics-pickup-and-delivery/03-shipment-milestones-and-delivery-confirmation.md`

## Expected Outcome
Partial deliveries and transport exceptions are explicitly tracked rather than lost.

## Acceptance Criteria and Testing Requirements
- Partial delivery updates remaining outstanding quantity accurately.
- Exceptions are visible to authorised participants (farmer, buyer, admin).
