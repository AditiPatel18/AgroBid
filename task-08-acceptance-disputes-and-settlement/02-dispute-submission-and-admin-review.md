# Task 08.02 — Dispute Submission & Admin Review

**Priority:** MVP (`Must`)  
**SRS References:** `FR-SET-02`, `FR-SET-03`, `BR-07`, `AC-11`

## Objective and Scope
Enable buyers to open disputes with reason and supporting evidence, and enable authorised administrators to review and record reasoned dispute decisions.

## Detailed Implementation Requirements
- **Dispute Submission (`FR-SET-02`):** Validate dispute reason, affected quantity, supporting evidence (photos/docs), and submission time; link to order and delivery record.
- **No Automatic Fault (`BR-07`):** A buyer complaint/dispute alone must NOT automatically establish verifier fault or trigger a penalty.
- **Admin Review (`FR-SET-03`, `AC-11`):** Check administrator permissions, allow review of evidence, and store reasoned decision and updated order status; log in `audit_events`.

## Relevant Components
- **Backend:** Dispute service (`/orders/:id/disputes`, `/admin/disputes/:id/resolve`), audit logger.
- **Frontend:** Buyer Dispute form; Admin Dispute Review console.
- **Database:** `disputes` table.

## Dependencies
- `task-08-acceptance-disputes-and-settlement/01-buyer-acceptance-and-partial-acceptance.md`

## Expected Outcome
Disputes are captured with evidence and resolved through an auditable admin review workflow.

## Acceptance Criteria and Testing Requirements
- Buyer can open a dispute with reason and evidence (`AC-11`).
- Opening a dispute does not auto-penalize the verifier (`BR-07`).
- Only an authorised administrator can record the dispute decision (`AC-11`).
