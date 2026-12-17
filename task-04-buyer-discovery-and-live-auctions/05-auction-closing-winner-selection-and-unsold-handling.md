# Task 04.05 — Auction Closing, Winner Selection & Unsold Handling

**Priority:** MVP (`Must`)  
**SRS References:** `FR-AUC-07`, `FR-AUC-09`, `FR-AUC-10`, `BR-08`, `BR-09`, `AC-06`

## Objective and Scope
Implement server-controlled auction closing, deterministic winner selection, reserve-price evaluation, and explicit unsold/expired lot handling.

## Detailed Implementation Requirements
- **Scheduled/Server-Controlled Closing (`FR-AUC-09`):** Close auctions using authoritative server time and reject any bids arriving after the effective close time.
- **Winner Selection (`FR-AUC-07`, `BR-08`):** Evaluate accepted bid history and determine the winner deterministically.
- **Reserve Price & Unsold (`FR-AUC-10`, `BR-09`):** Check whether any valid bid meets the reserve price. Mark lot as `sold` or `unsold/expired` with explicit status and defined next actions; notify the farmer when unsold.

## Relevant Components
- **Backend:** Auction closer job/scheduler, winner-selection service, audit logger.
- **Database:** `auctions`, `crop_lots`, `audit_events`.

## Dependencies
- `task-04-buyer-discovery-and-live-auctions/04-realtime-auction-updates-and-anti-sniping.md`

## Expected Outcome
Auctions close reliably on server time, selecting a winner or marking the lot unsold.

## Acceptance Criteria and Testing Requirements
- Bids after effective close time are rejected (`AC-06`).
- Highest valid bid >= reserve price marks lot `sold`; otherwise marks lot `unsold/expired` and notifies farmer.
