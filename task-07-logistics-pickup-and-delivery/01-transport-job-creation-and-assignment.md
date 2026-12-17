# Task 07.01 — Transport Job Creation & Assignment

**Priority:** `FR-LOG-01` = MVP (`Must`); `FR-LOG-02` = Advanced (`Should`)  
**SRS References:** `FR-LOG-01`, `FR-LOG-02`

## Objective and Scope
Create transport jobs linked to orders and support transporter assignment, pickup scheduling, and vehicle/contact details.

## Detailed Implementation Requirements
- **Transport Job Management (`FR-LOG-01` - Must):** Check user authority and create/display transport jobs linked to an order (only after required bulk verification is complete).
- **Scheduling & Assignment (`FR-LOG-02` - Should):** Record pickup schedule, assigned transporter, vehicle/contact details, and agreed transport terms; expose to authorised participants.

## Relevant Components
- **Backend:** Transport job service, `/transport-jobs` endpoints.
- **Frontend:** Transporter Assigned Jobs list; Order Logistics tab.
- **Database:** `transport_jobs` table.

## Dependencies
- `task-06-bulk-verification-and-qr-traceability/03-qr-seal-registration-and-lifecycle-management.md`

## Expected Outcome
Orders ready for dispatch have an assigned transport job visible to farmer, buyer, and transporter.

## Acceptance Criteria and Testing Requirements
- Dispatch/transport job cannot be created before required bulk checks (`AC` state-transition testing, Sec 5.2).
- Assigned transporter sees the job; unauthorised transporters do not.
