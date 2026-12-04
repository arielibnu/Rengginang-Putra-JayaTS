package main

import (
	"net/http"
	"os"
	"strings"
)

func asalDiizinkanCORS(asalPermintaan string) bool {
	daftarAsal := os.Getenv("ASAL_FRONTEND")
	if daftarAsal == "" {
		daftarAsal = "http://localhost:5173"
	}
	for _, asal := range strings.Split(daftarAsal, ",") {
		if strings.TrimSpace(asal) == asalPermintaan {
			return true
		}
	}
	return false
}

// MiddlewareCORS mengatur akses frontend ke API backend.
func MiddlewareCORS(berikutnya http.Handler) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		asalPermintaan := r.Header.Get("Origin")

		// Memeriksa asal permintaan dari browser.
		if asalPermintaan != "" {
			if !asalDiizinkanCORS(asalPermintaan) {
				http.Error(
					w,
					"Asal permintaan tidak diizinkan",
					http.StatusForbidden,
				)
				return
			}

			// Mengizinkan frontend yang sudah ditentukan.
			w.Header().Set(
				"Access-Control-Allow-Origin",
				asalPermintaan,
			)

			// Mengizinkan cookie sesi Owner.
			w.Header().Set(
				"Access-Control-Allow-Credentials",
				"true",
			)

			// Mengizinkan seluruh metode API CRUD.
			w.Header().Set(
				"Access-Control-Allow-Methods",
				"GET, POST, PUT, DELETE, OPTIONS",
			)

			// Mengizinkan header JSON dan autentikasi dari frontend.
			w.Header().Set(
				"Access-Control-Allow-Headers",
				"Content-Type, Authorization, X-CSRF-Token",
			)

			w.Header().Add("Vary", "Origin")
		}

		// Menangani permintaan preflight dari browser.
		if r.Method == http.MethodOptions {
			if asalPermintaan == "" {
				http.Error(
					w,
					"Origin diperlukan",
					http.StatusForbidden,
				)
				return
			}

			w.WriteHeader(http.StatusNoContent)
			return
		}

		// Meneruskan permintaan ke endpoint berikutnya.
		berikutnya.ServeHTTP(w, r)
	})
}
