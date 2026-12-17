# Task 04.04 — Real-Time Auction Updates & Anti-Sniping

**Priority:** `FR-AUC-06`, `FR-AUC-12` = MVP (`Must`); `FR-AUC-08` = Advanced (`Should`)  
**SRS References:** `FR-AUC-06`, `FR-AUC-08`, `FR-AUC-12`, Section 2.4, 3.3.3, `AC-06`

## Objective and Scope
Deliver near-real-time auction updates to connected participants and implement server-controlled anti-sniping extensions.

## Detailed Implementation Requirements
- **Real-Time Channel (`FR-AUC-06`):** Publish newly accepted bids and updated auction state over an authenticated real-time channel (WebSockets/SSE). Cache/in-memory store may assist coordination, but PostgreSQL remains the durable source of truth (SRS 2.4, 2.5).
- **Anti-Sniping (`FR-AUC-08` - Should, `AC-06`):** When a valid bid arrives within the configured final auction window, extend the auction end time per the configured rule.
- **Audit Events (`FR-AUC-12`):** Record auction extensions, closures, or admin interventions with actor and timestamp in `audit_events`.

## Relevant Components
- **Backend:** Real-time gateway/pub-sub, anti-sniping extension logic.
- **Frontend:** Live auction room UI with countdown timer synced to server time and live bid feed.

## Dependencies
- `task-04-buyer-discovery-and-live-auctions/03-authoritative-auction-engine-and-atomic-bidding.md`

## Expected Outcome
Connected participants see live bid updates and server-controlled anti-sniping extensions.

## Acceptance Criteria and Testing Requirements
- Connected clients receive accepted bid updates in near-real time.
- A valid bid in the final window extends the auction end time and logs an audit event (`AC-06`).

## Unresolved Decisions
- Exact anti-sniping final window duration and extension duration (`FR-AUC-08`).
