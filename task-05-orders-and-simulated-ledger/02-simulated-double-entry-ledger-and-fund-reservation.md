# Task 05.02 — Simulated Double-Entry Ledger & Fund Reservation

**Priority:** MVP (`Must`)  
**SRS References:** `FR-PAY-01`, `FR-PAY-02`, `FR-PAY-04`, Section 1.2, 2.5, 4.4, `BR-11`

## Objective and Scope
Implement an internal simulated double-entry ledger to record buyer fund reservations and order-level financial states, clearly labelled as a simulation.

## Detailed Implementation Requirements
- **Simulation Labelling (`FR-PAY-01`, Sec 1.2, 2.5):** Record fund reservation in the internal ledger and **clearly label it as a simulation** in API responses and UI (must not be described as a regulated escrow service).
- **Double-Entry Accounting (Sec 4.4):** Every posted financial transaction must have balanced debit and credit entries and a unique transaction reference. Corrections must use adjustment/reversal entries—never delete original postings.
- **Reservation Lifecycle (`FR-PAY-02`):** Track status transitions: `pending`, `reserved`, `failed`, `released`, `refunded`, `disputed`.
- **Release Guard (`FR-PAY-04`, `BR-11`):** Do NOT release funds on QR scan or pickup confirmation alone; funds remain subject to delivery, buyer acceptance, and agreed conditions.

## Relevant Components
- **Backend:** Simulated ledger service, `POST /orders/:id/reserve`.
- **Frontend:** Order Payment/Reservation status card with explicit "Simulated Ledger" badge.
- **Database:** `ledger_entries` / `payment_events` tables.

## Dependencies
- `task-05-orders-and-simulated-ledger/01-order-creation-and-trade-terms.md`

## Expected Outcome
Orders support simulated fund reservation with balanced double-entry accounting and strict release guards.

## Acceptance Criteria and Testing Requirements
- Every ledger transaction has balanced debits and credits.
- UI and API clearly label the process as simulated.
- Pickup or QR scan alone cannot trigger fund release (`BR-11`).
