package database

import (
	"fmt"
	"log"

	"github.com/aamirsufiyann/Ruune/config"
	"gorm.io/driver/postgres"
	"gorm.io/gorm"
)

var DB *gorm.DB

func Connect(){
	dsn:= fmt.Sprintf(
		"host=%s port=%s dbname=%s password=%s	user=%s sslmode=disable",
		config.App.DBHost,
		config.App.DBPort,
		config.App.DBName,
		config.App.DBPassword,
		config.App.DBUser,
	)

	db,err:= gorm.Open(postgres.Open(dsn),&gorm.Config{})
	if err!=nil{
		log.Panic("unable to load database")
	}
	DB = db
	log.Println("database loaded sucessfully")
}
