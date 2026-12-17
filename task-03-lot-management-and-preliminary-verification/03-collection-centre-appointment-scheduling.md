# Task 03.03 — Collection-Centre Appointment Scheduling

**Priority:** MVP (`Must`)  
**SRS References:** `FR-VER-01`, `FR-VER-02`

## Objective and Scope
Allow farmers to book preliminary sample inspection appointments at a village collection centre and allow assigned FPO verifiers to open and record sample receipt.

## Detailed Implementation Requirements
- **Appointment Booking (`FR-VER-01`):** Farmer selects lot, preferred date/time, and available collection-centre slot. System checks slot availability and records confirmed appointment or returns unavailable-slot response.
- **Sample Receipt (`FR-VER-02`):** Assigned verifier opens the appointment and records inspection date, location, and sample identifier/receipt details linked to the appointment and lot.

## Relevant Components
- **Backend:** Appointment service, `/appointments` endpoints, slot availability checker.
- **Frontend:** Farmer appointment booking UI; Verifier appointment list & sample receipt form.
- **Database:** `inspection_appointments` table.

## Dependencies
- `task-03-lot-management-and-preliminary-verification/01-farmer-crop-lot-creation-and-management.md`

## Expected Outcome
Farmers can book collection-centre slots and verifiers can log sample receipt against assigned appointments.

## Acceptance Criteria and Testing Requirements
- Double-booking an unavailable slot is rejected.
- Verifier can record sample receipt linked to the appointment and lot.
