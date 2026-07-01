package middlewares

// import (
// 	"time"

// 	"github.com/aamirsufiyann/Ruune/config"
// 	apperrors "github.com/aamirsufiyann/Ruune/pkg/errors"
// 	"github.com/aamirsufiyann/Ruune/pkg/jwt"
// 	"github.com/aamirsufiyann/Ruune/pkg/sessions"
// 	"github.com/gofiber/fiber/v3"
// 	"github.com/rs/zerolog"
// )

// type authMiddleware struct {
// 	cfg *config.JwtConfig
// 	log zerolog.Logger
// 	store *sessions.Store
// }


// // type AuthMiddleware interface {
// // 	Auth(c fiber.Ctx) error
// // 	OnboardingAuth(c fiber.Ctx) error
// // 	RequireRole(allowedRoles ...string) fiber.Handler
// // }

// const graceperiod = time.Second * 5


// // func ( a *authMiddleware) validate (c fiber.Ctx )(*jwt.AccessClaims,error){
// // 	accesToken:=c.Cookies("access_token")
// // 	if accesToken == ""{
// // 		a.log.Debug().Msg("access token cookie missing attempting silent refresh")
// // 		return a.
// // 	}


// // }

// func  ( a *authMiddleware)silentRefresh(c fiber.Ctx)(*jwt.AccessClaims,error){
// 	refreshToken:=c.Cookies("refresh_token")
// 	if refreshToken == ""{
// 		jwt.ClearTokenCookies(c)
// 		return nil,apperrors.ErrUnauthorized
// 	}
// 	refreshClaims,err:=jwt.ParseRefreshToken(refreshToken,[]byte(a.cfg.RefreshTokenSecret))
// 	if err!=nil{
// 		a.log.Warn().Msg("failed to parse refresh token during silent refresh")
// 		jwt.ClearTokenCookies(c)
// 		return nil,apperrors.ErrUnauthorized
// 	}
// 	userID:=refreshClaims.UserID




// }
