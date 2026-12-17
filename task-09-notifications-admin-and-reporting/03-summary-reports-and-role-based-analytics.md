# Task 09.03 — Summary Reports & Role-Based Analytics

**Priority:** `FR-REP-01` = Advanced (`Should`); `FR-REP-02` = MVP (`Must`)  
**SRS References:** `FR-REP-01`, `FR-REP-02`

## Objective and Scope
Provide summary reports and basic analytics across lots, auctions, inspections, orders, and disputes, strictly enforcing role-based access to sensitive personal or financial data.

## Detailed Implementation Requirements
- **Summary Reports (`FR-REP-01` - Should):** Aggregate activity by reporting period and permitted filters (lots, auctions, transactions, inspections, disputes).
- **Restricted Report Access (`FR-REP-02` - Must):** Check role permissions before returning any report containing personal or financial information.

## Relevant Components
- **Backend:** Reporting/aggregation service (`/reports/*`) with strict RBAC guards.
- **Frontend:** Admin/Role Reports & Analytics dashboard.

## Dependencies
- `task-09-notifications-admin-and-reporting/02-admin-account-and-platform-management.md`

## Expected Outcome
Authorised users can view aggregated platform reports without exposing restricted financial/personal data to unauthorised roles.

## Acceptance Criteria and Testing Requirements
- Unauthorised roles requesting sensitive financial/personal reports receive `403 Forbidden` (`FR-REP-02`).
- Report totals match underlying database records for the selected period.
