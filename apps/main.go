package main

import (
	"fmt"
	"net/http"
	"os"
)

func main() {
	http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		hostname, _ := os.Hostname()
		fmt.Fprintf(w, "App Version: v1.0.0 | Running on Pod: %s\n", hostname)
	})
	http.ListenAndServe(":8080", nil)
}
