# Task 09.04 — Role-Based User Guide & Help Documentation

**Priority:** MVP (`Must` per SRS 2.6)  
**SRS References:** Section 2.6

## Objective and Scope
Create role-based user documentation and in-app help text covering all core workflows and key domain distinctions.

## Detailed Implementation Requirements
- **Role-Based Quick-Start Guides:** Cover Farmers, Buyers, Verifiers, Transporters, and Administrators (lot creation, booking inspection, reviewing reports, placing bids, bulk verification, pickup confirmation).
- **Domain Clarifications:** Clearly explain the difference between preliminary sample verification and final bulk verification, QR scanning scope, payment/simulated ledger status, disputes, cancellations, notifications, and troubleshooting.

## Relevant Components
- **Frontend:** In-app Help / User Guide pages or contextual tooltips.
- **Docs:** `docs/user-guide.md`.

## Dependencies
- `task-01-foundation-and-architecture/03-frontend-shell-and-role-aware-navigation.md`

## Expected Outcome
Clear, accessible documentation for all 5 user roles.

## Acceptance Criteria and Testing Requirements
- Help documentation covers all 5 roles and explicitly distinguishes preliminary vs. bulk verification.
