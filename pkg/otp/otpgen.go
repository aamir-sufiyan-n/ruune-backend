package otp

import (
	// "crypto/rand"
	"crypto/sha256"
	"encoding/hex"
	// "errors"
	// "fmt"
	// "math/big"
)






func HashOTP(otp string) string {
    hash := sha256.Sum256([]byte(otp))
    return hex.EncodeToString(hash[:])
}


