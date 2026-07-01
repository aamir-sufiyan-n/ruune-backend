-- name: CreateUser :one
INSERT INTO users (
    display_name, email, password_hash,
    auth_provider, provider_id, role_id
) VALUES (
    $1, $2, $3, $4, $5, $6
) RETURNING *;

-- name: GetUserByID :one
SELECT * FROM users
WHERE id = $1 AND deleted_at IS NULL;

-- name: GetUserByEmail :one
SELECT * FROM users
WHERE email = $1 AND deleted_at IS NULL;

-- name: ExistsUserByEmail :one
SELECT EXISTS(
    SELECT 1 FROM users
    WHERE email = $1 AND deleted_at IS NULL
);

-- name: GetUserByProvider :one
SELECT * FROM users
WHERE auth_provider = $1
AND provider_id = $2
AND deleted_at IS NULL;


-- name: UpdateUserEmailVerified :one
UPDATE users
SET is_email_verified = $2,
    updated_at = NOW()
WHERE id = $1
RETURNING *;

-- name: UpdateUserKYCStatus :one
UPDATE users
SET kyc_status = $2,
    updated_at = NOW()
WHERE id = $1
RETURNING *;

-- name: UpdateUserPassword :one
UPDATE users
SET password_hash = $2,
    updated_at = NOW()
WHERE id = $1
RETURNING *;

-- name: UpdateLastLogin :exec
UPDATE users
SET last_login_at = NOW(), updated_at = NOW()
WHERE id = $1;


-- name: UpdateUserStatus :one
UPDATE users
SET status = $2,
    updated_at = NOW()
WHERE id = $1
RETURNING *;

-- name: ListUsers :many
SELECT * FROM users
WHERE deleted_at IS NULL
ORDER BY created_at DESC
LIMIT $1 OFFSET $2;

-- name: SoftDeleteUser :exec
UPDATE users
SET deleted_at = NOW()
WHERE id = $1;

-- name: UpdateUser :one
UPDATE users
SET display_name = $2,
    updated_at = NOW()
WHERE id = $1
RETURNING *;

-- name: GetUserWithRole :one
SELECT 
    u.*,
    r.name as role_name
FROM users u
JOIN roles r ON r.id = u.role_id
WHERE u.id = $1 AND u.deleted_at IS NULL;





