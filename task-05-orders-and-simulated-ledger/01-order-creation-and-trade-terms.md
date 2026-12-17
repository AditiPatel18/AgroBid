# Task 05.01 — Order Creation & Trade Terms

**Priority:** MVP (`Must`)  
**SRS References:** `FR-ORD-01`, `FR-ORD-02`, `AC-07`

## Objective and Scope
Automatically generate an order when an auction closes with a valid winner, capturing agreed price basis, quantity basis, quality/inspection conditions, and fulfilment milestones.

## Detailed Implementation Requirements
- **Order Generation (`FR-ORD-01`):** Verify closed auction result and create a new order with a unique order reference linking farmer, winning buyer, crop lot, and winning bid.
- **Shared Order Summary (`FR-ORD-02`):** Store agreed price basis, quantity basis, quality/inspection conditions (including pending bulk verification), and fulfilment milestones; expose to authorised parties (farmer, buyer, assigned verifier/transporter, admin).

## Relevant Components
- **Backend:** Order service, `GET /orders`, `GET /orders/:id`.
- **Frontend:** Shared Order Summary & Milestone Tracker page.
- **Database:** `orders` table.

## Dependencies
- `task-04-buyer-discovery-and-live-auctions/05-auction-closing-winner-selection-and-unsold-handling.md`

## Expected Outcome
Winning auctions produce a clear, shared order record with agreed terms.

## Acceptance Criteria and Testing Requirements
- Winner and farmer both see the created order with agreed price basis, quantity basis, and quality/inspection conditions (`AC-07`).
- Unauthorised users cannot view another party's order.
