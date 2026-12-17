# Task 06.02 — Representative Sampling & Preliminary Comparison

**Priority:** `FR-BULK-03`..`05` = MVP (`Must`); `FR-BULK-09` = Advanced (`Should`)  
**SRS References:** `FR-BULK-03`, `FR-BULK-04`, `FR-BULK-05`, `FR-BULK-09`, `BR-04`, `AC-08`

## Objective and Scope
Record representative bulk sampling details, compare findings against the preliminary report and buyer specifications, and record the final bulk verification outcome.

## Detailed Implementation Requirements
- **Sampling Records (`FR-BULK-03`, `BR-04`):** Store documented sampling method, selected bag IDs, sample IDs, measurements (with units/method), and observations. Do NOT hardcode a universal sample count (`BR-04`).
- **Comparison (`FR-BULK-04`):** Present preliminary report and buyer specifications side-by-side; record any discrepancies identified by the verifier.
- **Final Outcome (`FR-BULK-05`):** Record outcome as `accepted`, `conditionally_accepted`, `mismatch_reinspection`, or `rejected`.
- **Expanded/Secondary Sampling (`FR-BULK-09` - Should):** Support recording an additional/secondary sampling record when a mismatch or risk condition is identified.

## Relevant Components
- **Backend:** Bulk sampling & outcome endpoints, audit logging.
- **Frontend:** Verifier Sampling & Comparison UI.
- **Database:** `inspection_reports`, `crop_lots.verification_stage`.

## Dependencies
- `task-06-bulk-verification-and-qr-traceability/01-bulk-inspection-scheduling-and-bag-count.md`

## Expected Outcome
Verifiers can complete representative sampling, compare against preliminary findings, and set the final bulk verification status.

## Acceptance Criteria and Testing Requirements
- Sampling records link to specific bag IDs and inspection event (`AC-08`).
- Comparison highlights differences from preliminary report; final outcome updates lot/order verification stage.
