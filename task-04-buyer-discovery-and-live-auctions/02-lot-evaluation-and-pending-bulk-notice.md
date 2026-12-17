# Task 04.02 — Lot Evaluation & Pending Bulk Verification Notice

**Priority:** MVP (`Must`)  
**SRS References:** `FR-BUY-03`, `FR-BUY-04`, `FR-BUY-05`, `BR-01`, `BR-02`, `AC-03`

## Objective and Scope
Provide a complete lot-detail evaluation view for buyers showing photographs, reserve/auction details, preliminary report with scope limitations, and eligibility checks before bidding.

## Detailed Implementation Requirements
- **Lot Detail View (`FR-BUY-03`):** Display lot details, photographs, reserve price, auction schedule/rules, and the preliminary inspection report with its sample-only scope and limitations (`BR-01`).
- **Pending Bulk Notice (`FR-BUY-04`, `BR-02`):** Clearly display when final bulk verification is still pending and any condition affecting acceptance/settlement (`AC-03`).
- **Auction Eligibility Check (`FR-BUY-05`):** Reject bid participation in expired, cancelled, suspended, or otherwise ineligible auctions.

## Relevant Components
- **Backend:** `GET /lots/:id/detail`, auction eligibility guard.
- **Frontend:** Lot Detail & Evaluation page with prominent verification stage badge.

## Dependencies
- `task-04-buyer-discovery-and-live-auctions/01-buyer-lot-discovery-search-and-filtering.md`

## Expected Outcome
Buyers have full visibility into lot details and preliminary report limitations before placing bids.

## Acceptance Criteria and Testing Requirements
- Buyer can view preliminary report scope and see that bulk verification is pending (`AC-03`).
- Ineligible auctions (expired/cancelled/suspended) block bid entry.
