# Task 06.03 — QR Seal Registration & Lifecycle Management

**Priority:** MVP (`Must`)  
**SRS References:** `FR-BULK-06`, `FR-BULK-07`, `FR-BULK-08`, `BR-05`, `AC-08`

## Objective and Scope
Generate/register unique QR seal identifiers for checked and secured physical bags and manage seal replacement or invalidation with full audit history.

## Detailed Implementation Requirements
- **Seal Registration (`FR-BULK-06`, `BR-05`):** Generate or register a unique QR seal ID **only after** confirmation that the physical bag has been checked and secured.
- **Bag-to-Seal Association (`FR-BULK-07`):** Link QR seal ID, lot/order ID, bag ID, and inspection event; maintain current seal status (`active`, `damaged`, `replaced`, `invalidated`).
- **Seal Replacement/Invalidation (`FR-BULK-08`):** Record seal damage, replacement, or invalidation with responsible actor, reason, and timestamp while preserving the earlier event in audit history.

## Relevant Components
- **Backend:** QR seal service, `/orders/:id/seals` endpoints, audit logger.
- **Frontend:** Verifier Bag Manifest & QR Seal Assignment UI.
- **Database:** `bag_seal_manifests`, `audit_events`.

## Dependencies
- `task-06-bulk-verification-and-qr-traceability/02-representative-sampling-and-preliminary-comparison.md`

## Expected Outcome
Every checked bag has a traceable QR seal ID, and any seal replacement is audited.

## Acceptance Criteria and Testing Requirements
- QR seal cannot be registered for an unchecked bag (`BR-05`).
- Replacing a damaged seal preserves the old seal's audit record and links the new seal (`AC-08`).
