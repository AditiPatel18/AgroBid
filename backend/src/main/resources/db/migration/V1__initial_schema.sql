-- AgroBid Initial Relational Schema (PostgreSQL 18)
-- Source: AgroBid_SRS_Revised_Detailed_Format.pdf (Section 4.2, 4.3, 4.4, BR-01..BR-12)

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- 1. Users (FR-ID-01..06)
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    role VARCHAR(32) NOT NULL CHECK (role IN ('FARMER', 'BUYER', 'VERIFIER', 'TRANSPORTER', 'ADMIN')),
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(255) UNIQUE,
    phone VARCHAR(32) UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    verification_status VARCHAR(32) NOT NULL DEFAULT 'PENDING' CHECK (verification_status IN ('PENDING', 'VERIFIED', 'REJECTED')),
    account_status VARCHAR(32) NOT NULL DEFAULT 'ACTIVE' CHECK (account_status IN ('ACTIVE', 'SUSPENDED', 'PENDING_APPROVAL')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 2. Crop Lots (FR-LOT-01..07, BR-01, BR-02, BR-12)
CREATE TABLE crop_lots (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    lot_reference VARCHAR(64) NOT NULL UNIQUE,
    farmer_id UUID NOT NULL REFERENCES users(id),
    crop_type VARCHAR(100) NOT NULL,
    variety VARCHAR(100),
    estimated_quantity NUMERIC(14, 3) NOT NULL CHECK (estimated_quantity > 0),
    quantity_unit VARCHAR(24) NOT NULL,
    location_text VARCHAR(255) NOT NULL,
    harvest_date DATE,
    description TEXT,
    reserve_price NUMERIC(14, 2) NOT NULL CHECK (reserve_price >= 0),
    currency VARCHAR(3) NOT NULL DEFAULT 'INR',
    verification_stage VARCHAR(64) NOT NULL DEFAULT 'UNVERIFIED'
        CHECK (verification_stage IN ('UNVERIFIED', 'PRELIMINARY_CHECKED_BULK_PENDING', 'BULK_VERIFIED', 'CONDITIONALLY_ACCEPTED', 'UNDER_DISPUTE', 'REJECTED')),
    lot_status VARCHAR(32) NOT NULL DEFAULT 'DRAFT'
        CHECK (lot_status IN ('DRAFT', 'SUBMITTED', 'AUCTION_SCHEDULED', 'IN_AUCTION', 'SOLD', 'UNSOLD_EXPIRED', 'CANCELLED')),
    photo_urls JSONB NOT NULL DEFAULT '[]'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_crop_lots_farmer ON crop_lots(farmer_id);
CREATE INDEX idx_crop_lots_status_crop ON crop_lots(lot_status, crop_type);

-- 3. Inspection Appointments (FR-VER-01, FR-VER-02)
CREATE TABLE inspection_appointments (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    lot_id UUID NOT NULL REFERENCES crop_lots(id),
    collection_centre VARCHAR(150) NOT NULL,
    assigned_verifier_id UUID REFERENCES users(id),
    scheduled_at TIMESTAMPTZ NOT NULL,
    status VARCHAR(32) NOT NULL DEFAULT 'SCHEDULED' CHECK (status IN ('SCHEDULED', 'SAMPLE_RECEIVED', 'COMPLETED', 'CANCELLED')),
    sample_identifier VARCHAR(64),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_appointments_lot ON inspection_appointments(lot_id);
CREATE INDEX idx_appointments_verifier ON inspection_appointments(assigned_verifier_id);

-- 4. Auctions & Bids (FR-AUC-01..12, BR-08, BR-10)
CREATE TABLE auctions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    lot_id UUID NOT NULL UNIQUE REFERENCES crop_lots(id),
    start_time TIMESTAMPTZ NOT NULL,
    end_time TIMESTAMPTZ NOT NULL,
    effective_end_time TIMESTAMPTZ NOT NULL,
    min_bid_increment NUMERIC(14, 2) NOT NULL CHECK (min_bid_increment > 0),
    status VARCHAR(32) NOT NULL DEFAULT 'SCHEDULED' CHECK (status IN ('SCHEDULED', 'ACTIVE', 'CLOSED', 'CANCELLED', 'SUSPENDED')),
    winning_bid_id UUID,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CHECK (end_time > start_time)
);

CREATE TABLE bids (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    auction_id UUID NOT NULL REFERENCES auctions(id),
    buyer_id UUID NOT NULL REFERENCES users(id),
    amount NUMERIC(14, 2) NOT NULL CHECK (amount > 0),
    request_reference VARCHAR(128) NOT NULL UNIQUE,
    status VARCHAR(32) NOT NULL DEFAULT 'ACCEPTED' CHECK (status IN ('ACCEPTED', 'REJECTED')),
    server_timestamp TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_bids_auction_amount ON bids(auction_id, amount DESC, server_timestamp ASC);

-- 5. Orders (FR-ORD-01, FR-ORD-02, BR-12)
CREATE TABLE orders (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_reference VARCHAR(64) NOT NULL UNIQUE,
    lot_id UUID NOT NULL REFERENCES crop_lots(id),
    auction_id UUID NOT NULL REFERENCES auctions(id),
    winning_bid_id UUID NOT NULL REFERENCES bids(id),
    farmer_id UUID NOT NULL REFERENCES users(id),
    buyer_id UUID NOT NULL REFERENCES users(id),
    agreed_price NUMERIC(14, 2) NOT NULL CHECK (agreed_price >= 0),
    currency VARCHAR(3) NOT NULL DEFAULT 'INR',
    quantity_unit VARCHAR(24) NOT NULL,
    estimated_quantity NUMERIC(14, 3) NOT NULL,
    bulk_verified_quantity NUMERIC(14, 3),
    picked_up_quantity NUMERIC(14, 3),
    delivered_quantity NUMERIC(14, 3),
    accepted_quantity NUMERIC(14, 3),
    agreed_terms JSONB NOT NULL DEFAULT '{}'::jsonb,
    fulfilment_status VARCHAR(32) NOT NULL DEFAULT 'CREATED'
        CHECK (fulfilment_status IN ('CREATED', 'FUNDS_RESERVED', 'BULK_VERIFIED', 'PICKED_UP', 'IN_TRANSIT', 'DELIVERED', 'SETTLED', 'CANCELLED')),
    acceptance_status VARCHAR(32) NOT NULL DEFAULT 'PENDING'
        CHECK (acceptance_status IN ('PENDING', 'ACCEPTED', 'PARTIALLY_ACCEPTED', 'DISPUTED', 'REJECTED')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_orders_farmer ON orders(farmer_id);
CREATE INDEX idx_orders_buyer ON orders(buyer_id);

-- 6. Sample & Bulk Inspection Reports (FR-VER-03..08, FR-BULK-01..05, Sec 4.3)
CREATE TABLE inspection_reports (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    lot_id UUID NOT NULL REFERENCES crop_lots(id),
    order_id UUID REFERENCES orders(id),
    appointment_id UUID REFERENCES inspection_appointments(id),
    verifier_id UUID NOT NULL REFERENCES users(id),
    stage VARCHAR(32) NOT NULL CHECK (stage IN ('PRELIMINARY_SAMPLE', 'BULK_VERIFICATION', 'SECONDARY_SAMPLING')),
    scope_label VARCHAR(128) NOT NULL,
    sampling_method VARCHAR(128),
    actual_bag_count INTEGER CHECK (actual_bag_count >= 0),
    readings JSONB NOT NULL DEFAULT '[]'::jsonb,
    observations TEXT,
    evidence_urls JSONB NOT NULL DEFAULT '[]'::jsonb,
    advisory_ai_result JSONB,
    outcome VARCHAR(32) NOT NULL CHECK (outcome IN ('RECORDED', 'ACCEPTED', 'CONDITIONALLY_ACCEPTED', 'MISMATCH_REINSPECTION', 'REJECTED')),
    inspected_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_inspection_reports_lot ON inspection_reports(lot_id, stage);

-- 7. Bag / Seal Manifests (FR-BULK-06..10, BR-05)
CREATE TABLE bag_seal_manifests (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL REFERENCES orders(id),
    lot_id UUID NOT NULL REFERENCES crop_lots(id),
    inspection_report_id UUID NOT NULL REFERENCES inspection_reports(id),
    bag_identifier VARCHAR(64) NOT NULL,
    qr_seal_id VARCHAR(128) NOT NULL UNIQUE,
    seal_status VARCHAR(32) NOT NULL DEFAULT 'ACTIVE' CHECK (seal_status IN ('ACTIVE', 'DAMAGED', 'REPLACED', 'INVALIDATED')),
    checked_and_secured BOOLEAN NOT NULL DEFAULT TRUE,
    pickup_scan_events JSONB NOT NULL DEFAULT '[]'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_bag_seals_order ON bag_seal_manifests(order_id);

-- 8. Transport Jobs (FR-LOG-01..09)
CREATE TABLE transport_jobs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL REFERENCES orders(id),
    transporter_id UUID REFERENCES users(id),
    vehicle_details VARCHAR(255),
    pickup_scheduled_at TIMESTAMPTZ,
    picked_up_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    status VARCHAR(32) NOT NULL DEFAULT 'ASSIGNED' CHECK (status IN ('ASSIGNED', 'PICKED_UP', 'IN_TRANSIT', 'DELIVERED', 'EXCEPTION')),
    milestones JSONB NOT NULL DEFAULT '[]'::jsonb,
    exceptions JSONB NOT NULL DEFAULT '[]'::jsonb,
    evidence_urls JSONB NOT NULL DEFAULT '[]'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_transport_jobs_order ON transport_jobs(order_id);
CREATE INDEX idx_transport_jobs_transporter ON transport_jobs(transporter_id);

-- 9. Simulated Payment Events & Double-Entry Ledger (FR-PAY-01..05, Sec 4.4, BR-10)
CREATE TABLE payment_events (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL REFERENCES orders(id),
    transaction_reference VARCHAR(128) NOT NULL UNIQUE,
    event_type VARCHAR(32) NOT NULL CHECK (event_type IN ('RESERVATION', 'RELEASE', 'REFUND', 'FEE', 'ADJUSTMENT', 'REVERSAL')),
    amount NUMERIC(14, 2) NOT NULL CHECK (amount >= 0),
    currency VARCHAR(3) NOT NULL DEFAULT 'INR',
    status VARCHAR(32) NOT NULL CHECK (status IN ('PENDING', 'RESERVED', 'FAILED', 'RELEASED', 'REFUNDED', 'DISPUTED')),
    is_simulated BOOLEAN NOT NULL DEFAULT TRUE,
    provider_reference VARCHAR(128),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE ledger_entries (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    payment_event_id UUID NOT NULL REFERENCES payment_events(id),
    order_id UUID NOT NULL REFERENCES orders(id),
    account_code VARCHAR(64) NOT NULL,
    entry_type VARCHAR(16) NOT NULL CHECK (entry_type IN ('DEBIT', 'CREDIT')),
    amount NUMERIC(14, 2) NOT NULL CHECK (amount > 0),
    currency VARCHAR(3) NOT NULL DEFAULT 'INR',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_ledger_order ON ledger_entries(order_id);

-- 10. Disputes (FR-SET-02, FR-SET-03, BR-07)
CREATE TABLE disputes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL REFERENCES orders(id),
    raised_by_user_id UUID NOT NULL REFERENCES users(id),
    reason TEXT NOT NULL,
    affected_quantity NUMERIC(14, 3),
    evidence_urls JSONB NOT NULL DEFAULT '[]'::jsonb,
    review_status VARCHAR(32) NOT NULL DEFAULT 'OPEN' CHECK (review_status IN ('OPEN', 'UNDER_REVIEW', 'RESOLVED', 'REJECTED')),
    reviewed_by_admin_id UUID REFERENCES users(id),
    decision_notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    resolved_at TIMESTAMPTZ
);

CREATE INDEX idx_disputes_order ON disputes(order_id);

-- 11. Immutable Audit Events (FR-ADM-03, Sec 3.2.7)
CREATE TABLE audit_events (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    actor_id UUID REFERENCES users(id),
    action VARCHAR(100) NOT NULL,
    entity_type VARCHAR(64) NOT NULL,
    entity_id UUID NOT NULL,
    before_summary JSONB,
    after_summary JSONB,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_audit_entity ON audit_events(entity_type, entity_id);
CREATE INDEX idx_audit_created_at ON audit_events(created_at DESC);

-- 12. Notifications (FR-NOT-01)
CREATE TABLE notifications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id),
    event_type VARCHAR(64) NOT NULL,
    message TEXT NOT NULL,
    is_read BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_notifications_user ON notifications(user_id, is_read);
