-- name: CreateRole :one

INSERT INTO roles (name)
VALUES ($1)
RETURNING *;

-- name: GetRoleByID :one
SELECT * FROM roles
WHERE id = $1 AND deleted_at IS NULL;

-- name: GetRoleByName :one
SELECT * FROM roles
WHERE name = $1 AND deleted_at IS NULL;


-- name: ListRoles :many
SELECT * FROM roles
WHERE deleted_at IS NULL;

-- name: UpdateRole :one
UPDATE roles
SET name = $2,
    description = $3,
    updated_at = NOW()
WHERE id = $1
RETURNING *;

-- name: DeleteRole :exec
UPDATE roles
SET deleted_at = NOW()
WHERE id = $1;