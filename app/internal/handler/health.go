package handler

import (
	"encoding/json"
	"net/http"
	"os"
)

type StatusResponse struct {
	Status   string `json:"status"`
	Version  string `json:"version"`
	Hostname string `json:"hostname"`
	Env      string `json:"environment"`
}

func RootHandler(w http.ResponseWriter, r *http.Request) {
	hostname, _ := os.Hostname()
	version := os.Getenv("APP_VERSION")
	if version == "" {
		version = "v1.0.0"
	}
	env := os.Getenv("APP_ENV")
	if env == "" {
		env = "local"
	}

	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(StatusResponse{
		Status:   "ok",
		Version:  version,
		Hostname: hostname,
		Env:      env,
	})
}

func HealthzHandler(w http.ResponseWriter, r *http.Request) {
	w.WriteHeader(http.StatusOK)
	w.Write([]byte("healthy"))
}