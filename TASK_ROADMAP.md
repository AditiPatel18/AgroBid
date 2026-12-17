# AgroBid — Master Development Task Roadmap

> **Status:** **READY FOR IMPLEMENTATION**  
> **Sources of Truth:** Original AgroBid Project Handoff + `project-documents/AgroBid_SRS_Revised_Detailed_Format.pdf` (Document Version 1.1, December 2026)  
> **Requirements Audit:** See [REQUIREMENTS_COVERAGE_AUDIT.md](file:///c:/Users/admin/OneDrive/Desktop/AgroBid/REQUIREMENTS_COVERAGE_AUDIT.md)  
> **Fixed Tech Stack:** React.js (Frontend), Java Spring Boot (Backend), PostgreSQL (Durable DB), Redis (Cache/Live Coordination), WebSockets (Real-time), Optional Python AI Service.

---

## 1. Project Overview

**AgroBid** is a responsive, web-based agricultural marketplace, verified crop auction, and conditional trade-settlement platform. It connects **Farmers**, **Buyers**, **FPO Verifiers/Inspectors**, **Transporters/Drivers**, and **Administrators** into a single traceable workflow:

1. **Registration & RBAC** -> User accounts, role-based access, and privilege protection.
2. **Lot Creation & Preliminary Verification** -> Farmers list crop lots and book village collection-centre appointments; verifiers record preliminary sample inspections (explicitly scoped to the submitted sample only).
3. **Buyer Discovery & Live Auctions** -> Buyers search/filter lots, review preliminary reports (with pending bulk verification notice), and compete in server-authoritative, real-time auctions.
4. **Order Creation & Simulated Ledger** -> Winning bids generate orders with agreed terms and simulated double-entry fund reservations (idempotent).
5. **Bulk Verification & QR Traceability** -> Verifiers inspect the actual bulk lot at the farm/loading point, perform representative sampling, compare against preliminary/buyer specs, and attach QR seals to checked bags.
6. **Logistics, Pickup & Delivery** -> Transporters scan QR seals at pickup against the verified manifest, record shipment milestones, and log delivered quantities separately from picked-up quantities.
7. **Acceptance, Disputes & Conditional Settlement** -> Buyers accept, partially accept, or dispute within the inspection window; admins review disputes; settlement is calculated on accepted quantity and agreed rules.
8. **Notifications, Admin & Reporting** -> Event-driven notifications, admin oversight, immutable audit trails, and role-restricted reports.

---

## 2. Priority Classification (SRS Section 1.4 & 6.3)

| Priority | Meaning | Scope |
| :--- | :--- | :--- |
| **MVP (`Must`)** | Essential for the core system | Core auth/RBAC, lot CRUD, preliminary inspection, buyer discovery, atomic bidding, order creation, simulated ledger, bulk verification + QR seals, pickup/delivery, acceptance/dispute/settlement, **basic fraud detection** (`FR-ADM-02` flags/audit), admin tools. |
| **Advanced (`Should` / Phase 2)** | Planned advanced features | Admin account approval/suspension (`FR-ID-05`), inventory conflict check (`FR-LOT-07`), advisory image analysis (`FR-VER-08`), anti-sniping (`FR-AUC-08`), buyer bid limits (`FR-AUC-11`), expanded secondary sampling (`FR-BULK-09`), transporter scheduling (`FR-LOG-02`), partial pickup/delivery (`FR-LOG-08`), logistics exceptions (`FR-LOG-09`), split settled/pending portions (`FR-SET-05`), itemised settlement breakdown (`FR-SET-06`), cancellations/refunds/defaults (`FR-SET-09`), notifications (`FR-NOT-01`), summary reports (`FR-REP-01`), **proxy bidding**, **verifier trust scores**, **mega-lot pooling**, **shared transportation**, and **offline-first functionality**. |
| **Optional / Future (`Could` / Sec 6.2–6.3)** | Optional enhancements / external integrations | **Advanced ML fraud detection**, real-money regulated escrow/payment gateway, SMS/Email/Push gateways, Maps/Geocoding, IoT/automated weighing/GPS telematics, statutory crop certification. |

---

## 3. Execution Order & Module Dependencies

```text
task-01-foundation-and-architecture
  └── task-02-database-and-security
        ├── task-03-lot-management-and-preliminary-verification
        │     └── task-04-buyer-discovery-and-live-auctions
        │           └── task-05-orders-and-simulated-ledger
        │                 └── task-06-bulk-verification-and-qr-traceability
        │                       └── task-07-logistics-pickup-and-delivery
        │                             └── task-08-acceptance-disputes-and-settlement
        └── task-09-notifications-admin-and-reporting (integrates across 02–08)
              └── task-10-testing-nfrs-and-future-enhancements
```

---

## 4. Folder & Task Index

### `task-01-foundation-and-architecture`
- `01-project-setup-and-monorepo-structure.md` — Repository, environment, and modular architecture setup.
- `02-api-contract-and-error-handling-standards.md` — JSON API standards, validation, and idempotency key conventions.
- `03-frontend-shell-and-role-aware-navigation.md` — Responsive UI shell, role-aware navigation, and offline/retry feedback.
- `04-file-storage-and-media-upload-pipeline.md` — Secure file/object storage for crop photos, evidence, and delivery docs.

### `task-02-database-and-security`
- `01-core-relational-database-schema.md` — PostgreSQL schema for all 11 principal data entities.
- `02-user-registration-and-authentication.md` — `FR-ID-01`, `FR-ID-02`, `FR-ID-04` (registration, login, profile).
- `03-rbac-and-privilege-escalation-protection.md` — `FR-ID-03`, `FR-ID-06` (server-side role checks, anti-escalation).
- `04-audit-logging-and-immutable-history.md` — `FR-ADM-03`, NFR 3.2.7 (immutable audit events).

### `task-03-lot-management-and-preliminary-verification`
- `01-farmer-crop-lot-creation-and-management.md` — `FR-LOT-01`, `FR-LOT-03`, `FR-LOT-04`, `FR-LOT-05`, `FR-LOT-06`.
- `02-lot-media-upload-and-inventory-conflict-check.md` — `FR-LOT-02`, `FR-LOT-07` (Should).
- `03-collection-centre-appointment-scheduling.md` — `FR-VER-01`, `FR-VER-02`.
- `04-preliminary-sample-inspection-and-reporting.md` — `FR-VER-03` to `FR-VER-07`, `BR-01`, `BR-02`.

### `task-04-buyer-discovery-and-live-auctions`
- `01-buyer-lot-discovery-search-and-filtering.md` — `FR-BUY-01`, `FR-BUY-02`.
- `02-lot-evaluation-and-pending-bulk-notice.md` — `FR-BUY-03`, `FR-BUY-04`, `FR-BUY-05`, `BR-01`, `BR-02`.
- `03-authoritative-auction-engine-and-atomic-bidding.md` — `FR-AUC-01` to `FR-AUC-05`, `FR-AUC-11` (Should), `BR-08`.
- `04-realtime-auction-updates-and-anti-sniping.md` — `FR-AUC-06`, `FR-AUC-08` (Should), `FR-AUC-12`.
- `05-auction-closing-winner-selection-and-unsold-handling.md` — `FR-AUC-07`, `FR-AUC-09`, `FR-AUC-10`, `BR-09`.

### `task-05-orders-and-simulated-ledger`
- `01-order-creation-and-trade-terms.md` — `FR-ORD-01`, `FR-ORD-02`.
- `02-simulated-double-entry-ledger-and-fund-reservation.md` — `FR-PAY-01`, `FR-PAY-02`, `FR-PAY-04`, Sec 4.4.
- `03-idempotent-financial-events-and-reconciliation.md` — `FR-PAY-03`, `FR-PAY-05`, `BR-10`, `BR-11`.

### `task-06-bulk-verification-and-qr-traceability`
- `01-bulk-inspection-scheduling-and-bag-count.md` — `FR-BULK-01`, `FR-BULK-02`, `BR-03`.
- `02-representative-sampling-and-preliminary-comparison.md` — `FR-BULK-03`, `FR-BULK-04`, `FR-BULK-05`, `FR-BULK-09` (Should), `BR-04`.
- `03-qr-seal-registration-and-lifecycle-management.md` — `FR-BULK-06`, `FR-BULK-07`, `FR-BULK-08`, `BR-05`.
- `04-qr-scan-verification-and-audit-trail.md` — `FR-BULK-10`, `BR-05`.

### `task-07-logistics-pickup-and-delivery`
- `01-transport-job-creation-and-assignment.md` — `FR-LOG-01`, `FR-LOG-02` (Should).
- `02-pickup-qr-scan-validation-and-handover.md` — `FR-LOG-03`, `FR-LOG-04`, `FR-LOG-05`.
- `03-shipment-milestones-and-delivery-confirmation.md` — `FR-LOG-06`, `FR-LOG-07`, `BR-12`.
- `04-partial-fulfilment-and-logistics-exceptions.md` — `FR-LOG-08` (Should), `FR-LOG-09` (Should), `BR-09`.

### `task-08-acceptance-disputes-and-settlement`
- `01-buyer-acceptance-and-partial-acceptance.md` — `FR-SET-01`, `BR-12`.
- `02-dispute-submission-and-admin-review.md` — `FR-SET-02`, `FR-SET-03`, `BR-07`.
- `03-conditional-settlement-calculation-and-payout.md` — `FR-SET-04`, `FR-SET-05` (Should), `FR-SET-06` (Should), `FR-SET-07`, `FR-SET-08`, `BR-06`.
- `04-cancellations-refunds-and-buyer-default.md` — `FR-SET-09` (Should), `BR-09`.

### `task-09-notifications-admin-and-reporting`
- `01-event-driven-notifications-system.md` — `FR-NOT-01` (Should), NFR 3.2.2.
- `02-admin-account-and-platform-management.md` — `FR-ID-05` (Should), `FR-ADM-01`, `FR-ADM-02`.
- `03-summary-reports-and-role-based-analytics.md` — `FR-REP-01` (Should), `FR-REP-02`.
- `04-role-based-user-guide-and-help-documentation.md` — SRS Section 2.6.

### `task-10-testing-nfrs-and-future-enhancements`
- `01-concurrency-idempotency-and-state-transition-testing.md` — `AC-04`, `AC-05`, `AC-06`, Sec 5.2.
- `02-security-recovery-and-usability-verification.md` — `AC-13`, `AC-14`, `AC-15`, Sec 5.2.
- `03-advisory-image-analysis-and-external-integrations.md` — `FR-VER-08` (Should), Sec 6.2 & 6.3.

---

## 5. Unresolved Architectural & Business Decisions

The SRS intentionally leaves the following decisions open for the Technical Design Document or domain validation (do not silently assume):
1. **Tech Stack & Hosting:** Exact frontend framework, backend framework, real-time transport (WebSockets/SSE), cache store (e.g., Redis), and cloud/object storage provider (SRS 3.3.3).
2. **Anti-Sniping Parameters:** Exact final window duration (e.g., last 2 minutes) and extension duration (e.g., +2 minutes) for `FR-AUC-08`.
3. **Inspection Window Duration:** Exact time window after delivery within which a buyer can accept or dispute (`FR-SET-01`).
4. **Fee & Adjustment Rules:** Platform fee %, inspection fee, and quality/weight adjustment formulas (`FR-SET-04`, `FR-SET-06`).
5. **Cancellation & Default Rules:** Penalties, refund percentages, and timelines for buyer default or farmer cancellation (`FR-SET-09`, Sec 6.4).
6. **Crop-Specific Standards & Sampling:** Acceptable quality limits and representative sampling counts per crop/lot size (`BR-04`, Sec 4.3).
7. **External Providers:** Selection of SMS/Email/Push provider, Maps/Geocoding provider, and whether real-money payment gateway integration will be pursued beyond the academic simulated ledger (Sec 6.2, 6.3).
