# AgroBid — Requirements Coverage Audit

**Source of Truth:** `project-documents/AgroBid_SRS_Revised_Detailed_Format.pdf` (v1.1)  
**Fixed Technology Stack:** React.js (Frontend), Java Spring Boot (Backend), PostgreSQL (Durable DB), Redis (Cache/Live Coordination), WebSockets (Real-time), Optional Python AI Service.

---

## 1. SRS Requirements & Acceptance Criteria Coverage

All **76 Functional Requirements** (`FR-ID-01..06`, `FR-LOT-01..07`, `FR-VER-01..08`, `FR-BUY-01..05`, `FR-AUC-01..12`, `FR-ORD-01..02`, `FR-PAY-01..05`, `FR-BULK-01..10`, `FR-LOG-01..09`, `FR-SET-01..09`, `FR-NOT-01`, `FR-ADM-01..03`, `FR-REP-01..02`), **12 Business Rules** (`BR-01..12`), and **15 Core Acceptance Criteria** (`AC-01..15`) are mapped across `task-01` through `task-10`:

| Domain | SRS IDs | Mapped Task Files | Status |
| :--- | :--- | :--- | :--- |
| Foundation & UI Shell | NFR 3.2.1–3.2.6, 3.3.1–3.3.4 | `task-01/01` to `task-01/04` | Covered (updated for React + Spring Boot) |
| Auth, RBAC & Audit | `FR-ID-01..06`, `FR-ADM-03`, `AC-13`, `AC-14` | `task-02/01` to `task-02/04` | Covered |
| Lots & Preliminary Inspection | `FR-LOT-01..07`, `FR-VER-01..08`, `AC-01`, `AC-02` | `task-03/01` to `task-03/04` | Covered |
| Discovery & Live Auctions | `FR-BUY-01..05`, `FR-AUC-01..12`, `AC-03..06` | `task-04/01` to `task-04/05` | Covered (Redis + WebSockets) |
| Orders & Simulated Ledger | `FR-ORD-01..02`, `FR-PAY-01..05`, `AC-07` | `task-05/01` to `task-05/03` | Covered |
| Bulk Verification & QR | `FR-BULK-01..10`, `BR-03..05`, `AC-08` | `task-06/01` to `task-06/04` | Covered |
| Logistics, Pickup & Delivery | `FR-LOG-01..09`, `BR-11`, `BR-12`, `AC-09`, `AC-10` | `task-07/01` to `task-07/04` | Covered |
| Acceptance, Disputes & Settlement | `FR-SET-01..09`, `BR-06`, `BR-07`, `AC-11`, `AC-12` | `task-08/01` to `task-08/04` | Covered |
| Notifications, Admin & Reports | `FR-NOT-01`, `FR-ADM-01..02`, `FR-REP-01..02`, Sec 2.6 | `task-09/01` to `task-09/04` | Covered |
| Testing & Future Enhancements | Sec 5.2, 5.3, 6.2, 6.3 | `task-10/01` to `task-10/03` | Covered |

---

## 2. Special-Focus Feature Audit (Use Cases, Edge Cases & Security)

| Feature / Topic | SRS Status | Task Coverage | Gap / Action |
| :--- | :--- | :--- | :--- |
| **User Verification** | `FR-ID-01`, `FR-ID-05` (Admin approval/suspension) | `task-02/02`, `task-09/02` | Covered (KYC provider optional per Sec 3.3.3). |
| **Secondary Inspections** | `FR-BULK-09` (Should — expanded/secondary sampling) | `task-06/02` | Covered. |
| **Fraud Detection** | `FR-ADM-02` (Suspicious activity flags & investigation) | `task-09/02` (Core), `task-10/03` (Optional ML) | Basic fraud detection in core MVP; advanced ML fraud detection is optional. |
| **AI Features** | `FR-VER-08` (Should — advisory image analysis only) | `task-10/03` | Covered with Optional Python AI Service; must remain advisory only (Sec 2.5). |
| **Offline Functionality** | Sec 1.3, 3.2.2 + Project Handoff | `task-01/03` (Drafts), `task-10/03` (Advanced) | Draft preservation in MVP; full offline-first sync planned as Advanced feature. |
| **Proxy Bidding** | Project Handoff | `task-10/03` (Advanced) | Explicitly planned as Advanced feature. |
| **Verifier Trust Scores** | Project Handoff | `task-10/03` (Advanced) | Explicitly planned as Advanced feature. |
| **Mega-Lot Pooling** | Project Handoff | `task-10/03` (Advanced) | Explicitly planned as Advanced feature. |
| **Shared Transportation** | Project Handoff | `task-10/03` (Advanced) | Explicitly planned as Advanced feature. |
| **Security (Full Stack)** | Sec 3.2.3, 3.3.4, `FR-ID-03`, `FR-ID-06`, `BR-10`, `AC-14` | `task-01/02`, `task-01/04`, `task-02/03`, `task-04/04`, `task-05/03`, `task-10/02` | Covered across React, Spring Boot, PostgreSQL, Redis, WebSockets (authenticated channel), and Ledger (idempotency). |

---

## 3. Unresolved Decisions & Missing Source Artifacts

1. **Missing Source Documents:** No separate "30 agreed use cases" list, "30 practical edge cases" list, project handoff doc, or UML diagram was present in `project-documents/`.
2. **Unresolved Business Rules:** Anti-sniping window/extension (`FR-AUC-08`), post-delivery inspection window (`FR-SET-01`), platform/inspection fees (`FR-SET-06`), cancellation/default penalties (`FR-SET-09`), and crop-specific sampling standards (`BR-04`).
3. **External Providers:** SMS/Email/Push, Maps/Geocoding, and real-money payment gateway (Sec 6.2, 6.3).
