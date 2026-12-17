# AgroBid — Database Schema Reference

**Database:** PostgreSQL 18 (`agrobid_db`)  
**Migration Source:** [V1__initial_schema.sql](file:///c:/Users/admin/OneDrive/Desktop/AgroBid/backend/src/main/resources/db/migration/V1__initial_schema.sql)  
**Extensions:** `pgcrypto` (`gen_random_uuid()`)

---

## 1. Entity-Relationship Overview (13 Tables)

| # | Table | Primary Key | Foreign Keys | Purpose |
| :--- | :--- | :--- | :--- | :--- |
| 1 | `users` | `id (UUID)` | — | User accounts, roles, verification & account status |
| 2 | `crop_lots` | `id (UUID)` | `farmer_id -> users(id)` | Farmer crop listings & verification stage |
| 3 | `inspection_appointments` | `id (UUID)` | `lot_id -> crop_lots(id)`, `assigned_verifier_id -> users(id)` | Village collection-centre appointments |
| 4 | `auctions` | `id (UUID)` | `lot_id -> crop_lots(id)` (UNIQUE) | Auction schedule, increment & status |
| 5 | `bids` | `id (UUID)` | `auction_id -> auctions(id)`, `buyer_id -> users(id)` | Idempotent, server-timestamped bids |
| 6 | `orders` | `id (UUID)` | `lot_id -> crop_lots(id)`, `auction_id -> auctions(id)`, `winning_bid_id -> bids(id)`, `farmer_id -> users(id)`, `buyer_id -> users(id)` | Trade terms & stage-separated quantities (`BR-12`) |
| 7 | `inspection_reports` | `id (UUID)` | `lot_id -> crop_lots(id)`, `order_id -> orders(id)`, `appointment_id -> inspection_appointments(id)`, `verifier_id -> users(id)` | Preliminary sample & bulk inspection reports |
| 8 | `bag_seal_manifests` | `id (UUID)` | `order_id -> orders(id)`, `lot_id -> crop_lots(id)`, `inspection_report_id -> inspection_reports(id)` | Checked bags & QR seal associations |
| 9 | `transport_jobs` | `id (UUID)` | `order_id -> orders(id)`, `transporter_id -> users(id)` | Pickup, transit milestones, delivery & exceptions |
| 10 | `payment_events` | `id (UUID)` | `order_id -> orders(id)` | Idempotent simulated payment/escrow events |
| 11 | `ledger_entries` | `id (UUID)` | `payment_event_id -> payment_events(id)`, `order_id -> orders(id)` | Double-entry `DEBIT`/`CREDIT` accounting lines |
| 12 | `disputes` | `id (UUID)` | `order_id -> orders(id)`, `raised_by_user_id -> users(id)`, `reviewed_by_admin_id -> users(id)` | Buyer disputes & admin review decisions |
| 13 | `audit_events` | `id (UUID)` | `actor_id -> users(id)` | Immutable audit trail for critical actions |
| 14* | `notifications` | `id (UUID)` | `user_id -> users(id)` | User event notifications (`FR-NOT-01`) |

*(Note: 14 tables total in `V1__initial_schema.sql`: 11 SRS Section 4.2 entities—with `auctions`/`bids` and `payment_events`/`ledger_entries` split into 2 tables each—plus `notifications`.)*

---

## 2. Detailed Table Structures for Parallel Development

### `users` (Authentication & RBAC — `FR-ID-01..06`)
| Column | Type | Nullable | Default | Constraints |
| :--- | :--- | :--- | :--- | :--- |
| `id` | `UUID` | NO | `gen_random_uuid()` | `PRIMARY KEY` |
| `role` | `VARCHAR(32)` | NO | — | `CHECK (role IN ('FARMER', 'BUYER', 'VERIFIER', 'TRANSPORTER', 'ADMIN'))` |
| `full_name` | `VARCHAR(150)` | NO | — | — |
| `email` | `VARCHAR(255)` | YES | — | `UNIQUE` |
| `phone` | `VARCHAR(32)` | YES | — | `UNIQUE` |
| `password_hash` | `VARCHAR(255)` | NO | — | — |
| `verification_status` | `VARCHAR(32)` | NO | `'PENDING'` | `CHECK (verification_status IN ('PENDING', 'VERIFIED', 'REJECTED'))` |
| `account_status` | `VARCHAR(32)` | NO | `'ACTIVE'` | `CHECK (account_status IN ('ACTIVE', 'SUSPENDED', 'PENDING_APPROVAL'))` |
| `created_at` | `TIMESTAMPTZ` | NO | `NOW()` | — |
| `updated_at` | `TIMESTAMPTZ` | NO | `NOW()` | — |

### `crop_lots` (Farmer Crop Listing — `FR-LOT-01..07`, `BR-01`, `BR-02`)
| Column | Type | Nullable | Default | Constraints |
| :--- | :--- | :--- | :--- | :--- |
| `id` | `UUID` | NO | `gen_random_uuid()` | `PRIMARY KEY` |
| `lot_reference` | `VARCHAR(64)` | NO | — | `UNIQUE` |
| `farmer_id` | `UUID` | NO | — | `REFERENCES users(id)` |
| `crop_type` | `VARCHAR(100)` | NO | — | — |
| `variety` | `VARCHAR(100)` | YES | — | — |
| `estimated_quantity` | `NUMERIC(14,3)` | NO | — | `CHECK (estimated_quantity > 0)` |
| `quantity_unit` | `VARCHAR(24)` | NO | — | — |
| `location_text` | `VARCHAR(255)` | NO | — | — |
| `harvest_date` | `DATE` | YES | — | — |
| `description` | `TEXT` | YES | — | — |
| `reserve_price` | `NUMERIC(14,2)` | NO | — | `CHECK (reserve_price >= 0)` |
| `currency` | `VARCHAR(3)` | NO | `'INR'` | — |
| `verification_stage` | `VARCHAR(64)` | NO | `'UNVERIFIED'` | `CHECK (verification_stage IN ('UNVERIFIED', 'PRELIMINARY_CHECKED_BULK_PENDING', 'BULK_VERIFIED', 'CONDITIONALLY_ACCEPTED', 'UNDER_DISPUTE', 'REJECTED'))` |
| `lot_status` | `VARCHAR(32)` | NO | `'DRAFT'` | `CHECK (lot_status IN ('DRAFT', 'SUBMITTED', 'AUCTION_SCHEDULED', 'IN_AUCTION', 'SOLD', 'UNSOLD_EXPIRED', 'CANCELLED'))` |
| `photo_urls` | `JSONB` | NO | `'[]'::jsonb` | — |
| `created_at` | `TIMESTAMPTZ` | NO | `NOW()` | — |
| `updated_at` | `TIMESTAMPTZ` | NO | `NOW()` | — |

**Indexes:** `idx_crop_lots_farmer(farmer_id)`, `idx_crop_lots_status_crop(lot_status, crop_type)`.

---

## 3. Key Constraints & Naming Consistency

- **Idempotency (`BR-10`):** `bids.request_reference` (`UNIQUE`) and `payment_events.transaction_reference` (`UNIQUE`).
- **Stage-Separated Quantities (`BR-12`):** `orders` stores `estimated_quantity`, `bulk_verified_quantity`, `picked_up_quantity`, `delivered_quantity`, and `accepted_quantity` as distinct columns.
- **Double-Entry Ledger (`ledger_entries`, SRS Sec 4.4):** `ledger_entries` links to `payment_events(id)` and `orders(id)`, using `account_code VARCHAR(64)`, `entry_type CHECK (entry_type IN ('DEBIT', 'CREDIT'))`, and `amount NUMERIC(14,2) CHECK (amount > 0)`.
- **Naming Consistency:** All tables use plural `snake_case`, `id UUID` primary keys, `<entity>_id` foreign keys, `TIMESTAMPTZ` UTC timestamps, and `*_status` / `*_reference` suffixes consistently.
