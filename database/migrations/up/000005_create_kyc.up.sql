CREATE TABLE kyc_verifications (
    id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id         UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,

    -- Legal personal data (real identity)
    legal_first_name TEXT NOT NULL,
    legal_last_name  TEXT NOT NULL,
    date_of_birth    DATE NOT NULL,
    nationality      TEXT NOT NULL,

    -- Address (required for KYC)
    address_line1    TEXT NOT NULL,
    address_line2    TEXT,
    city             TEXT NOT NULL,
    state            TEXT,             
    postal_code      TEXT NOT NULL,
    country          TEXT NOT NULL,

    -- Document information
    document_type       TEXT NOT NULL CHECK (document_type IN ('passport','adhaar_id','drivers_license','national_id')),
    document_number_hash     TEXT NOT NULL,
    document_front_url  TEXT,   
    document_back_url   TEXT,   
    selfie_url          TEXT,   

    -- Verification workflow
    status           TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','approved','rejected')),
    rejection_reason TEXT,

    -- Audit & versioning
    version          INT NOT NULL DEFAULT 1,
    submitted_at     TIMESTAMPTZ NOT NULL DEFAULT now(),
    reviewed_at      TIMESTAMPTZ,
    reviewer_id      UUID REFERENCES users(id),  -- staff/admin

    created_at       TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at       TIMESTAMPTZ NOT NULL DEFAULT now(),

    -- Ensure one version number per user
    UNIQUE (user_id, version),
    CONSTRAINT reviewer_cannot_be_applicant CHECK (reviewer_id != user_id)
);

-- Indexes for common lookups
CREATE UNIQUE INDEX idx_kyc_one_approved_per_user ON kyc_verifications(user_id) WHERE status = 'approved';
CREATE INDEX idx_kyc_pending_review ON kyc_verifications(status) WHERE status = 'pending';
CREATE INDEX idx_kyc_user_status ON kyc_verifications(user_id, status);
CREATE INDEX idx_kyc_user_latest ON kyc_verifications(user_id, version DESC);