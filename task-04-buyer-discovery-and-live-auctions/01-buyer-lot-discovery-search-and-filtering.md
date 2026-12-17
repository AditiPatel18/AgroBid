# Task 04.01 — Buyer Lot Discovery, Search & Filtering

**Priority:** MVP (`Must`)  
**SRS References:** `FR-BUY-01`, `FR-BUY-02`, Section 3.2.1

## Objective and Scope
Enable buyers to browse, search, and filter eligible crop lots open for discovery or auction.

## Detailed Implementation Requirements
- **Browse Lots (`FR-BUY-01`):** Check buyer access and retrieve lots open for discovery or auction.
- **Search & Filters (`FR-BUY-02`):** Support filtering by crop, variety, location, quantity range, price range, and verification status.
- Ensure search and filtering return results promptly (NFR 3.2.1) with pagination.

## Relevant Components
- **Backend:** Discovery/search query service, `GET /lots/discover`.
- **Frontend:** Buyer Marketplace Discovery page with filter sidebar and lot cards.
- **Database:** Indexed queries on `crop_lots` and `auctions`.

## Dependencies
- `task-03-lot-management-and-preliminary-verification/04-preliminary-sample-inspection-and-reporting.md`

## Expected Outcome
Buyers can efficiently find matching crop lots using multi-criteria filters.

## Acceptance Criteria and Testing Requirements
- Only eligible lots appear in buyer discovery.
- Filters (crop, variety, location, quantity, price, verification status) return accurate matching lots.
