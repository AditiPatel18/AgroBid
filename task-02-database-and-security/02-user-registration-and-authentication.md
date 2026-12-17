# Task 02.02 — User Registration, Authentication & Profiles

**Priority:** MVP (`Must`)  
**SRS References:** `FR-ID-01`, `FR-ID-02`, `FR-ID-04`, Section 3.2.3, `AC-01`

## Objective and Scope
Implement user registration for eligible roles (farmer, buyer, transporter), secure credential authentication, session management, and profile editing.

## Detailed Implementation Requirements
- **Registration (`FR-ID-01`):** Validate identity, contact details, selected eligible role, and required fields. Create user account with initial registration status.
- **Login (`FR-ID-02`):** Verify credentials (hashed passwords) and check account status (e.g., reject suspended accounts) before issuing an authenticated session/token.
- **Profile Management (`FR-ID-04`):** Allow users to update editable profile fields while preserving role and verification/approval status unless changed by an authorised admin process.

## Relevant Components
- **Backend:** Auth service, password hashing, session/JWT middleware, `/auth/register`, `/auth/login`, `/users/me`.
- **Frontend:** Registration form, Login form, Profile settings page.
- **Database:** `users` table.

## Dependencies
- `task-02-database-and-security/01-core-relational-database-schema.md`
- `task-01-foundation-and-architecture/02-api-contract-and-error-handling-standards.md`

## Expected Outcome
Users can register, log in securely, and manage their profile without altering their role or verification status.

## Acceptance Criteria and Testing Requirements
- Valid registration creates a user; invalid/missing fields return clear validation errors.
- Suspended/invalid credentials cannot log in.
- Profile update endpoint ignores/rejects any attempt to modify `role` or `verification_status`.
