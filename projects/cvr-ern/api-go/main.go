package main

import (
	"encoding/json"
	"fmt"
	"log"
	"net/http"
	"os"

	"github.com/rs/cors"
)

var apiData interface{}

func init() {
	file, err := os.Open("data.json")
	if err != nil {
		log.Fatalf("Failed to open the data file: %v", err)
	}
	defer file.Close()

	decoder := json.NewDecoder(file)
	if err := decoder.Decode(&apiData); err != nil {
		log.Fatalf("Failed to decode the data: %v", err)
	}
}

func indexHandler(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(apiData)
}

func main() {
	port := os.Getenv("PORT")
	if port == "" {
		port = "4004"
	}

	mux := http.NewServeMux()
	mux.HandleFunc("/", indexHandler)

	handler := cors.Default().Handler(mux)

	fmt.Printf("Server is running on :%s\n", port)
	log.Fatal(http.ListenAndServe(fmt.Sprintf(":%s", port), handler))
}
