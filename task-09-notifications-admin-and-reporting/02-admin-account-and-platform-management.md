# Task 09.02 — Admin Account & Platform Management

**Priority:** `FR-ADM-01`, `02` = MVP (`Must`); `FR-ID-05` = Advanced (`Should`)  
**SRS References:** `FR-ID-05`, `FR-ADM-01`, `FR-ADM-02`

## Objective and Scope
Provide administrator tools for managing user accounts, role approvals/suspensions, verifier assignments, platform settings, and suspicious activity investigations.

## Detailed Implementation Requirements
- **Account Approval/Suspension (`FR-ID-05` - Should):** Allow admins to approve or suspend accounts; reflect status immediately in login/access decisions.
- **Admin Operations (`FR-ADM-01` - Must):** Verify admin permission and allow managing accounts, verifier assignments, and platform settings while logging every action to `audit_events`.
- **Investigations & Flags (`FR-ADM-02` - Must):** Provide review tools for disputes, suspicious activity flags, or investigation requests, preserving historical records rather than silently overwriting them.

## Relevant Components
- **Backend:** Admin service (`/admin/users`, `/admin/verifiers`, `/admin/settings`, `/admin/investigations`).
- **Frontend:** Admin Console (Accounts, Verifiers, Settings, Investigations).
- **Database:** `users`, `audit_events`.

## Dependencies
- `task-02-database-and-security/04-audit-logging-and-immutable-history.md`

## Expected Outcome
Administrators can govern accounts, verifier assignments, and investigations with full auditability.

## Acceptance Criteria and Testing Requirements
- Non-admin users receive `403 Forbidden` on all `/admin/*` endpoints.
- Suspended users are blocked from authenticated actions.
- All admin changes create `audit_events` records.
