CREATE TABLE users(
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    display_name TEXT NOT NULL,
    email TEXT  NOT NULL,
    password_hash TEXT, --can be null for oauth

    auth_provider TEXT NOT NULL DEFAULT 'local', --local/google
    provider_id TEXT, --google's sub id
    role_id UUID NOT NULL REFERENCES roles(id),
    is_email_verified BOOLEAN NOT NULL DEFAULT FALSE,

    kyc_status TEXT NOT NULL DEFAULT 'not_started'
        CHECK (kyc_status IN ('not_started','pending','approved','rejected')),
    status TEXT NOT NULL DEFAULT 'active'
        CHECK (status IN ('active','suspended','banned','deactivated')),

    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    deleted_at TIMESTAMPTZ,

    CONSTRAINT local_auth_requires_password 
        CHECK (auth_provider != 'local' OR password_hash IS NOT NULL),
    
    CONSTRAINT oauth_requires_provider_id 
        CHECK (auth_provider = 'local' OR provider_id IS NOT NULL)
);

CREATE UNIQUE INDEX idx_users_provider ON users(auth_provider, provider_id) WHERE provider_id IS NOT NULL;
CREATE UNIQUE INDEX idx_users_email_active ON users(email) WHERE deleted_at IS NULL;
CREATE INDEX idx_users_role_id ON users(role_id);
CREATE INDEX idx_users_kyc_status ON users(kyc_status);
CREATE INDEX idx_users_status ON users(status);

