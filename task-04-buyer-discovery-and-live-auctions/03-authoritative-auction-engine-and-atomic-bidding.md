# Task 04.03 — Authoritative Auction Engine & Atomic Bidding

**Priority:** `FR-AUC-01`..`05` = MVP (`Must`); `FR-AUC-11` = Advanced (`Should`)  
**SRS References:** `FR-AUC-01` to `FR-AUC-05`, `FR-AUC-11`, `BR-08`, `BR-10`, `AC-04`, `AC-05`

## Objective and Scope
Implement the server-authoritative bidding engine that processes concurrent bids atomically, enforces minimum increments and idempotency, and persists durable bid records.

## Detailed Implementation Requirements
- **Server-Side Validation (`FR-AUC-01`, `FR-AUC-02`):** Validate buyer eligibility, auction status, server time (never browser clock), and minimum bid increment.
- **Atomic Concurrency (`FR-AUC-03`, `AC-04`):** Process simultaneous bid requests atomically (e.g., DB row-level locking / serializable transaction) to assign a deterministic order and consistent highest bid.
- **Durable Bid & Idempotency (`FR-AUC-04`, `FR-AUC-05`, `BR-10`, `AC-05`):** Generate unique bid ID, record buyer, amount, lot, server timestamp, and `request_reference`. Duplicate requests with the same `request_reference` must return the original result without creating a second bid.
- **Optional Buyer Bid Limit (`FR-AUC-11` - Should):** If configured, check proposed bid against buyer's funds/eligibility limit before acceptance.

## Relevant Components
- **Backend:** Auction bidding service (`POST /auctions/:id/bids`), atomic DB transaction.
- **Frontend:** Bid placement form with client-generated idempotency key.
- **Database:** `auctions`, `bids` tables (unique constraint on `request_reference`).

## Dependencies
- `task-04-buyer-discovery-and-live-auctions/02-lot-evaluation-and-pending-bulk-notice.md`

## Expected Outcome
Concurrent and retried bids are handled safely with zero duplicate bids or race conditions.

## Acceptance Criteria and Testing Requirements
- Concurrent bid tests produce a deterministic accepted-bid sequence and valid highest bid (`AC-04`).
- Replaying the same `request_reference` does not create a duplicate bid (`AC-05`).
- Bids below minimum increment or after server close time are rejected with clear reasons.
