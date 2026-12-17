# Task 06.04 — QR Scan Verification & Audit Trail

**Priority:** MVP (`Must`)  
**SRS References:** `FR-BULK-10`, `BR-05`, Section 2.5

## Objective and Scope
Provide a QR scan verification endpoint/UI that validates a seal's recorded identity and status without misrepresenting a scan as proof of internal bag contents or quality.

## Detailed Implementation Requirements
- **Scan Lookup (`FR-BULK-10`, `BR-05`):** Accept a scanned QR seal identifier, look up its recorded bag/order association and status, and return the identity/status result.
- **Scope Disclaimer (Sec 2.5, `BR-05`):** Explicitly label the scan result as a seal identity/status check, NOT a quality certificate or proof of internal contents.

## Relevant Components
- **Backend:** `GET /seals/:qrCode/verify`.
- **Frontend:** Camera/manual QR scanner component with clear identity/status display.

## Dependencies
- `task-06-bulk-verification-and-qr-traceability/03-qr-seal-registration-and-lifecycle-management.md`

## Expected Outcome
Authorised users can scan QR seals to verify recorded bag identity and seal status.

## Acceptance Criteria and Testing Requirements
- Valid QR returns bag/order/status; unknown/invalidated QR returns clear warning.
- UI does not claim the scan certifies internal quality.
