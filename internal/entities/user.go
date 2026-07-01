package entities

import (
	"context"
	"time"

	"github.com/google/uuid"
)

type User struct {
	ID              uuid.UUID  `json:"id"`
	DisplayName     string     `json:"display_name"`
	Email           string     `json:"email"`
	PasswordHash    *string    `json:"password_hash,omitempty"`
	AuthProvider    string     `json:"auth_provider"`
	ProviderID      *string    `json:"provider_id,omitempty"`
	RoleID          uuid.UUID  `json:"role_id"`
	IsEmailVerified bool       `json:"is_email_verified"`
	KycStatus       string     `json:"kyc_status"`
	Status          string     `json:"status"`
	LastLoginAt     *time.Time `json:"last_login_at,omitempty"`
	CreatedAt       time.Time  `json:"created_at"`
	UpdatedAt       time.Time  `json:"updated_at"`
	DeletedAt       *time.Time `json:"deleted_at,omitempty"`
}


type UserRepo interface{
	CreateUser(ctx context.Context, u User)(User,error)
	GetUserByEmail(ctx context.Context,email string)(User,error)
	UpdateLastLogin(ctx context.Context, id uuid.UUID) error

	ExistsUserByEmail(ctx context.Context, email string) (bool, error)    
	GetUserByID(ctx context.Context,ID uuid.UUID)(User,error)
}
