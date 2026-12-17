# Task 02.01 — Core Relational Database Schema

**Priority:** MVP (`Must`)  
**SRS References:** Section 2.5, 3.2.4, 4.2, 4.3, 4.4

## Objective and Scope
Design and migrate the transactional relational database (PostgreSQL) schema as the durable source of truth for all 11 principal data entities defined in SRS Section 4.2.

## Detailed Implementation Requirements
Create normalized tables with foreign keys, constraints, and indexes for:
1. `users` (user ID, role, contact details, auth reference, verification/approval state, account status).
2. `crop_lots` (lot ID, farmer ID, crop/variety, estimated quantity & unit, location, photographs, reserve price, status, verification stage).
3. `inspection_appointments` (appointment ID, lot ID, collection centre, assigned verifier, date/time, status).
4. `inspection_reports` (report ID, lot ID, stage [preliminary/bulk], sampling details, readings with units & methods, observations, evidence, verifier, timestamp, outcome).
5. `auctions` & `bids` (auction ID, lot ID, start/end time, rules, bid ID, buyer ID, amount, server timestamp, request/idempotency reference, result).
6. `orders` (order ID, lot ID, buyer, farmer, winning bid, agreed terms, fulfilment status, acceptance status, distinct quantity columns/events).
7. `bag_seal_manifests` (bag/package ID, lot/order ID, QR seal ID, seal status, inspection link, pickup scan events).
8. `transport_jobs` (job ID, order ID, transporter, pickup/delivery schedule, milestones, pickup/delivered quantities, evidence).
9. `ledger_entries` / `payment_events` (transaction ID, order ID, balanced debit/credit entries, amount, currency, event type, status, idempotency reference, provider reference).
10. `disputes` (dispute ID, order ID, reason, affected quantity, evidence, review status, decision, resolution).
11. `audit_events` (event ID, actor, action, entity reference, timestamp, before/after summary).

Enforce `BR-12` (distinct columns/records for estimated, bulk-verified, picked-up, delivered, and accepted quantities) and Section 4.3 (units and methods stored with measurements).

## Relevant Components
- **Database:** PostgreSQL migrations, constraints, unique indexes for idempotency keys.

## Dependencies
- `task-01-foundation-and-architecture/01-project-setup-and-monorepo-structure.md`

## Expected Outcome
A complete, migrated PostgreSQL schema enforcing referential integrity and data consistency.

## Acceptance Criteria and Testing Requirements
- All migrations run cleanly up and down.
- Foreign key constraints and unique idempotency constraints are verified via DB tests.
