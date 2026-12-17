# Task 02.04 — Audit Logging & Immutable History

**Priority:** MVP (`Must`)  
**SRS References:** `FR-ADM-03`, Section 2.5, 3.2.7, `AC-13`

## Objective and Scope
Implement a centralized, append-only audit logging service that records critical trade, inspection, auction, seal, order, and financial events.

## Detailed Implementation Requirements
- Record `event_id`, `actor_id`, `action`, `entity_type`, `entity_id`, `timestamp` (server UTC), and `before/after` summary where appropriate (`FR-ADM-03`, Sec 4.2).
- Cover critical actions: inspection submission/changes, accepted bids, auction closure/extension, seal replacement/invalidation, order status changes, dispute decisions, and ledger postings.
- Ensure audit records are append-only (no silent deletion or overwriting).

## Relevant Components
- **Backend:** `AuditService` / event logger invoked by domain services.
- **Database:** `audit_events` table.

## Dependencies
- `task-02-database-and-security/01-core-relational-database-schema.md`

## Expected Outcome
Every critical action in AgroBid leaves a durable, tamper-evident audit trail.

## Acceptance Criteria and Testing Requirements
- Performing any critical action creates an `audit_events` row with actor and server timestamp (`AC-13`).
- API provides no endpoint to delete or mutate audit records.
