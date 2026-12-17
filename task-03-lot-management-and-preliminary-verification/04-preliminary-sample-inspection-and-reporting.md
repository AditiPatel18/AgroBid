# Task 03.04 — Preliminary Sample Inspection & Reporting

**Priority:** MVP (`Must`)  
**SRS References:** `FR-VER-03` to `FR-VER-07`, `BR-01`, `BR-02`, Section 4.3, `AC-02`

## Objective and Scope
Enable verifiers to record preliminary sample observations, instrument readings (with units and methods), and evidence, and publish a preliminary report explicitly scoped to the submitted sample only.

## Detailed Implementation Requirements
- **Observations & Readings (`FR-VER-03`, Sec 4.3):** Validate and store readings with their units, instrument/test method, and inspection context (never silently treat different methods/units as comparable).
- **Evidence (`FR-VER-04`):** Attach visible defect notes, photographs, or supporting documents.
- **Preliminary Report & Scope (`FR-VER-05`, `BR-01`):** Compile report and explicitly label its scope as *submitted sample only*—must NOT be presented as proof that every bag in the full lot has passed inspection.
- **Verification Stage (`FR-VER-06`, `FR-VER-07`, `BR-02`):** Update buyer-facing status to `'Preliminary sample checked – bulk verification pending'` and prevent preliminary results from transitioning the lot to a final bulk-verified state.

## Relevant Components
- **Backend:** Preliminary inspection service, audit logging on submission.
- **Frontend:** Verifier inspection form, Preliminary Report viewer with prominent scope disclaimer.
- **Database:** `inspection_reports` table, `crop_lots.verification_stage`.

## Dependencies
- `task-03-lot-management-and-preliminary-verification/03-collection-centre-appointment-scheduling.md`
- `task-02-database-and-security/04-audit-logging-and-immutable-history.md`

## Expected Outcome
Published preliminary reports clearly show sample-only scope and keep the lot marked as awaiting bulk verification.

## Acceptance Criteria and Testing Requirements
- Verifier publishes a preliminary report with readings, units, method, and evidence (`AC-02`).
- Lot status shows `'Preliminary sample checked – bulk verification pending'` and cannot be marked `bulk_verified` by preliminary inspection.
