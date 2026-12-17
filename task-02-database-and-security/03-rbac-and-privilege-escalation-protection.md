# Task 02.03 — RBAC & Privilege Escalation Protection

**Priority:** MVP (`Must`)  
**SRS References:** `FR-ID-03`, `FR-ID-06`, Section 2.5, 3.2.3, `AC-14`

## Objective and Scope
Enforce strict server-side Role-Based Access Control (RBAC) across all protected endpoints and prevent unauthorised role elevation or self-assignment of verifier/administrator privileges.

## Detailed Implementation Requirements
- **Server-Side Role Checks (`FR-ID-03`):** Every protected API endpoint must verify the authenticated user's role and resource ownership/permissions on the backend (never rely solely on hiding UI buttons).
- **Anti-Escalation (`FR-ID-06`):** Reject any registration or profile-update request attempting to self-assign `verifier` or `administrator` roles. Log unauthorised privilege change attempts.

## Relevant Components
- **Backend:** RBAC authorization middleware/guards, role-permission matrix.
- **Database:** `users`, `audit_events`.

## Dependencies
- `task-02-database-and-security/02-user-registration-and-authentication.md`

## Expected Outcome
Strict role boundaries enforced at the API layer.

## Acceptance Criteria and Testing Requirements
- Manipulating client requests to access another role's endpoint (e.g., buyer calling verifier inspection endpoint) returns `403 Forbidden` (`AC-14`).
- Attempting to register or update role to `admin` or `verifier` is rejected and logged.
