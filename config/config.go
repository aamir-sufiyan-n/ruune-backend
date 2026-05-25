package config

import (
	"log"
	"os"

	"github.com/joho/godotenv"
)

type Config struct {
	Port string

	DBHost     string
	DBPort     string
	DBName     string
	DBUser     string
	DBPassword string
}

var App *Config

func Load() {
	err := godotenv.Load()
    if err!=nil{
		log.Println("no .env file found, reading from environment")
     }
	App=&Config{
		Port: getEnv("PORT","8080"),

		DBPort: getEnv("DB_PORT","5432"),
		DBHost: getEnv("DB_HOST","localhost"),
		DBName: getEnv("DB_NAME","ruune"),
		DBUser: getEnv("DB_USER","postgres"),
		DBPassword: getEnv("DB_PASSWORD",""),
		
	}
}

func getEnv(key, fallBack string)string{
	if value:=os.Getenv(key); value!=""{
		return value
	}
	return fallBack
}