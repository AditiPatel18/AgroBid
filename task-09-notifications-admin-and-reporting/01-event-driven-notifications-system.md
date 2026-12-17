# Task 09.01 — Event-Driven Notifications System

**Priority:** Advanced (`Should`)  
**SRS References:** `FR-NOT-01`, Section 3.2.2, 3.3.3

## Objective and Scope
Deliver in-app (and optional external) notifications for key platform events without ever blocking or reversing committed trade events if notification delivery fails.

## Detailed Implementation Requirements
- **Trigger Events (`FR-NOT-01`):** Appointment confirmed, preliminary report published, auction started/won/unsold, pickup confirmed, delivery confirmed, dispute opened/resolved, settlement posted.
- **Fault Isolation (NFR 3.2.2, Sec 3.3.3):** Dispatch notifications asynchronously; a failed notification MUST NOT roll back or reverse an already committed trade event.

## Relevant Components
- **Backend:** Notification service, async event listener/queue, `/notifications` endpoints.
- **Frontend:** Notification bell/inbox with unread count.
- **Database:** `notifications` table.

## Dependencies
- `task-02-database-and-security/01-core-relational-database-schema.md`

## Expected Outcome
Users receive timely notifications for actions requiring their attention, isolated from core transaction integrity.

## Acceptance Criteria and Testing Requirements
- Trade events succeed even if the notification provider throws an error.
- Users see only their own notifications.
