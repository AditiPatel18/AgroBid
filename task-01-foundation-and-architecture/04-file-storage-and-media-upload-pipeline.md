# Task 01.04 — File Storage & Media Upload Pipeline

**Priority:** MVP (`Must`)  
**SRS References:** Section 3.2.1, 3.2.3, 3.3.3, 3.3.4, `FR-LOT-02`, `FR-VER-04`

## Objective and Scope
Implement secure file/object storage and upload validation for crop photographs, inspection evidence, and delivery documents.

## Detailed Implementation Requirements
- Validate file MIME types (e.g., JPEG, PNG, WebP, PDF) and maximum file sizes on both client and server (SRS 3.2.3, 3.3.4).
- Store uploaded files in object/file storage with access control (not publicly enumerable).
- Provide upload progress/completion feedback in the UI (SRS 3.2.1).
- Return durable file references/URLs to link media to lots, inspections, disputes, and deliveries.

## Relevant Components
- **Backend:** Upload endpoint, file-type/size validator, storage adapter.
- **Frontend:** File picker/camera capture component with progress bar.

## Dependencies
- `task-01-foundation-and-architecture/02-api-contract-and-error-handling-standards.md`

## Expected Outcome
A reusable, secure media upload pipeline for all modules requiring photo or document evidence.

## Acceptance Criteria and Testing Requirements
- Unsupported file types or oversized files are rejected with clear errors.
- Valid uploads return a persistent reference and are accessible only to authorised users.
