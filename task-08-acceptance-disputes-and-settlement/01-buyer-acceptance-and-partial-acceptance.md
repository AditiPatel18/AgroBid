# Task 08.01 — Buyer Acceptance & Partial Acceptance

**Priority:** MVP (`Must`)  
**SRS References:** `FR-SET-01`, `BR-12`, `AC-10`

## Objective and Scope
Allow the buyer or authorised recipient to record acceptance, partial acceptance, or dispute within the configured post-delivery inspection window.

## Detailed Implementation Requirements
- **Acceptance Decision (`FR-SET-01`):** Check order status (`delivered`) and submission time within the configured inspection window. Record `accepted`, `partially_accepted`, or `disputed`.
- **Distinct Accepted Quantity (`BR-12`, `AC-10`):** Store `accepted_quantity` separately from `delivered_quantity` and `picked_up_quantity`.

## Relevant Components
- **Backend:** `POST /orders/:id/acceptance`, inspection window validator.
- **Frontend:** Buyer Delivery Acceptance / Inspection form.
- **Database:** `orders` (`acceptance_status`, `accepted_quantity`).

## Dependencies
- `task-07-logistics-pickup-and-delivery/03-shipment-milestones-and-delivery-confirmation.md`

## Expected Outcome
Buyers can formally accept or partially accept delivered goods, recording accepted quantity independently.

## Acceptance Criteria and Testing Requirements
- Acceptance cannot be submitted before delivery or outside the configured inspection window.
- Accepted quantity is stored independently from delivered and pickup quantities (`AC-10`).

## Unresolved Decisions
- Exact post-delivery inspection window duration (`FR-SET-01`).
