# Task 03.01 — Farmer Crop Lot Creation & Management

**Priority:** MVP (`Must`)  
**SRS References:** `FR-LOT-01`, `FR-LOT-03`, `FR-LOT-04`, `FR-LOT-05`, `FR-LOT-06`, `BR-12`, `AC-01`

## Objective and Scope
Enable authenticated farmers to create, configure, and manage crop lots with unique identifiers, reserve prices, and stage-separated quantity tracking.

## Detailed Implementation Requirements
- **Lot Creation (`FR-LOT-01`, `FR-LOT-04`):** Validate crop type, variety, estimated quantity & unit, location, harvest/availability details, and description. Generate unique lot ID, link to farmer, record creation timestamp and initial status (`draft` or `submitted`).
- **Pricing & Auction Config (`FR-LOT-03`):** Validate reserve/minimum acceptable price and permitted auction settings against platform rules.
- **Edit Restrictions (`FR-LOT-05`):** Allow material edits only while the lot is in an editable stage (e.g., `draft` / before auction/inspection lock); block with clear message otherwise.
- **Distinct Quantities (`FR-LOT-06`, `BR-12`):** Store estimated quantity separately from later bulk-verified, picked-up, delivered, and accepted quantities—never overwrite the original estimate.

## Relevant Components
- **Backend:** Lot service, `/lots` CRUD endpoints, state-transition guard.
- **Frontend:** Farmer Lot Creation/Edit form, Farmer Lot Dashboard.
- **Database:** `crop_lots` table.

## Dependencies
- `task-02-database-and-security/03-rbac-and-privilege-escalation-protection.md`

## Expected Outcome
Farmers can create and manage crop lots with unique IDs and preserved quantity estimates.

## Acceptance Criteria and Testing Requirements
- Farmer creates a lot and receives a unique lot identifier (`AC-01`).
- Material edits are blocked once the lot leaves an editable state.
- Estimated quantity remains intact when later stage quantities are recorded.
