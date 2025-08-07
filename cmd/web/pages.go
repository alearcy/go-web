package main

import (
	"net/http"
	"web/cmd/web/templates"
	templates_library "web/pkg/templates"
)

// Index is the main web page
func Index(w http.ResponseWriter, r *http.Request) {
	component := templates.Index()
	component.Render(r.Context(), w)
}

// NotFound is the custom page when an HTML page was not founded
func NotFound(w http.ResponseWriter, r *http.Request) {
	component := templates_library.NotFound()
	component.Render(r.Context(), w)
}

// ServerError is the custom page when server complains
func ServerError(w http.ResponseWriter, r *http.Request) {
	component := templates_library.ServerError()
	component.Render(r.Context(), w)
}

// Dashboard is where user can see his data
// func Admin(w http.ResponseWriter, r *http.Request) {
// 	// TODO: creare una data struct con cookie e T per data
// 	c, _ := r.Cookie("session")
// 	url, err := utils.FormatURL(r)
// 	if err != nil {
// 		slog.Error(err.Error())
// 		http.Redirect(w, r, "/404", http.StatusOK)
// 		return
// 	}
// 	utils.GenerateTemplate(w, r, c, url)
// }
