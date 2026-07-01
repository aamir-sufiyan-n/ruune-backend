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
WHERE deleted_at IS NULL
ORDER BY created_at DESC
LIMIT $1 OFFSET $2; 

-- name: UpdateRole :one
UPDATE roles
SET name = $2,
    updated_at = NOW()
WHERE id = $1
RETURNING *;

-- name: DeleteRole :exec
UPDATE roles
SET deleted_at = NOW()
WHERE id = $1;




-- name: CreatePermission :one
INSERT INTO permissions (name)
VALUES ($1)
RETURNING *;

-- name: GetPermissionByID :one
SELECT * FROM permissions
WHERE id = $1 AND deleted_at IS NULL;

-- name: GetPermissionByName :one
SELECT * FROM permissions
WHERE name = $1 AND deleted_at IS NULL;

-- name: ListPermissions :many
SELECT * FROM permissions
WHERE deleted_at IS NULL
ORDER BY created_at DESC
LIMIT $1 OFFSET $2;

-- name: GetPermissionsByRoleID :many
SELECT p.* FROM permissions p
JOIN role_permissions rp ON p.id = rp.permission_id
WHERE rp.role_id = $1 AND p.deleted_at IS NULL;

-- name: AssignPermissionToRole :exec
INSERT INTO role_permissions (role_id, permission_id)
VALUES ($1, $2)
ON CONFLICT DO NOTHING;

-- name: RemovePermissionFromRole :exec
DELETE FROM role_permissions
WHERE role_id = $1 AND permission_id = $2;

-- name: SoftDeletePermission :exec
UPDATE permissions
SET deleted_at = NOW()
WHERE id = $1;
