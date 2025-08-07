package main

import (
	"log"
	"net/http"
	auth "web/pkg/auth"
	database "web/pkg/db"
)

func init() {
	database.StartDb()
}

func main() {
	mux := http.NewServeMux()
	fileServer := http.FileServer(http.Dir("../../pkg/static/"))
	mux.Handle("/static/", http.StripPrefix("/static", fileServer))
	mux.HandleFunc("/", Index)
	// mux.HandleFunc("/admin", auth.Protected(Admin))
	mux.HandleFunc("/users", auth.Protected(auth.GetUsers))
	mux.HandleFunc("/signup", auth.Signup)
	mux.HandleFunc("/login", auth.Login)
	mux.HandleFunc("/logout", auth.Logout)
	mux.HandleFunc("/404", NotFound)
	mux.HandleFunc("/500", ServerError)
	log.Println("Listening on localhost:8000...")
	err := http.ListenAndServe(":8000", mux)
	if err != nil {
		log.Fatal(err)
	}
}
