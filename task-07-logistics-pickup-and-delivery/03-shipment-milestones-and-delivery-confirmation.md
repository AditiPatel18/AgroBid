# Task 07.03 — Shipment Milestones & Delivery Confirmation

**Priority:** MVP (`Must`)  
**SRS References:** `FR-LOG-06`, `FR-LOG-07`, `BR-12`, `AC-10`

## Objective and Scope
Record time-stamped shipment milestones and independent delivery quantity/weight confirmation with supporting evidence.

## Detailed Implementation Requirements
- **Shipment Milestones (`FR-LOG-06`):** Record time-stamped transit updates and delivery confirmation, updating the order's logistics status.
- **Independent Delivery Quantity (`FR-LOG-07`, `BR-12`, `AC-10`):** Record delivered quantity/weight and delivery evidence **separately** from pickup quantity so shortages or damage are preserved for review.

## Relevant Components
- **Backend:** Milestone & delivery endpoints (`/transport-jobs/:id/milestones`, `/deliver`).
- **Frontend:** Transporter Delivery Confirmation form; Buyer/Farmer Shipment Timeline.
- **Database:** `transport_jobs`, `orders.delivered_quantity`.

## Dependencies
- `task-07-logistics-pickup-and-delivery/02-pickup-qr-scan-validation-and-handover.md`

## Expected Outcome
A complete, time-stamped shipment history with distinct pickup and delivered quantities.

## Acceptance Criteria and Testing Requirements
- Delivered quantity is stored independently from pickup quantity (`AC-10`).
- Milestones update order logistics status with server timestamps.
