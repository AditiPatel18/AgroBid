# Task 07.02 — Pickup QR Scan Validation & Handover

**Priority:** MVP (`Must`)  
**SRS References:** `FR-LOG-03`, `FR-LOG-04`, `FR-LOG-05`, `BR-11`, `BR-12`, `AC-09`

## Objective and Scope
Enable transporters to scan bag QR seals at pickup, validate them against the verified bag manifest, and record pickup handover evidence and quantity.

## Detailed Implementation Requirements
- **Pickup QR Scans (`FR-LOG-03`):** Check each scanned QR seal against the verified manifest and record scan result and timestamp.
- **Manifest Comparison (`FR-LOG-04`, `AC-09`):** Compare scanned seal list against the verified manifest and flag `missing`, `duplicate`, `unknown`, or `invalid` seal identifiers.
- **Pickup Handover (`FR-LOG-05`, `BR-12`):** Record pickup confirmation, photographs, picked-up quantity/weight (stored separately from bulk-verified and delivered quantities), and handover participants.
- **No Auto-Release (`BR-11`):** Confirm pickup does NOT trigger fund release.

## Relevant Components
- **Backend:** Pickup scan & handover endpoints (`/transport-jobs/:id/pickup`).
- **Frontend:** Transporter Pickup Checklist & QR Scanner UI.
- **Database:** `bag_seal_manifests` (scan events), `transport_jobs`, `orders.picked_up_quantity`.

## Dependencies
- `task-07-logistics-pickup-and-delivery/01-transport-job-creation-and-assignment.md`
- `task-06-bulk-verification-and-qr-traceability/04-qr-scan-verification-and-audit-trail.md`

## Expected Outcome
Pickup handovers are validated against the QR manifest with exceptions clearly flagged.

## Acceptance Criteria and Testing Requirements
- Scanning flags missing, duplicate, unknown, or invalid seals (`AC-09`).
- Picked-up quantity is recorded separately; funds remain held (`BR-11`, `BR-12`).
