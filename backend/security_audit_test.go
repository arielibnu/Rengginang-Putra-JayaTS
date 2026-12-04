package main

import (
	"bytes"
	"net/http"
	"net/http/httptest"
	"os"
	"testing"
)

func TestSecurityAudit_AdminEndpointsRequireSession(t *testing.T) {
	layananPesanan := InisialisasiLayananPesananOwner(nil)
	layananNotif := InisialisasiLayananNotifikasi(nil)
	layananPenjualan := InisialisasiLayananLaporanPenjualan(nil)

	lindungiAdmin := func(fn http.HandlerFunc) http.Handler {
		return middlewareSesiPemilik(middlewarePerlindunganCSRF(fn))
	}

	mux := http.NewServeMux()
	mux.Handle("/api/admin/pesanan", lindungiAdmin(layananPesanan.HandlerDaftarPesanan))
	mux.Handle("/api/owner/notifikasi/pesanan-baru", lindungiAdmin(layananNotif.HandlerPesananBaru))
	mux.Handle("/api/admin/laporan/penjualan", lindungiAdmin(layananPenjualan.HandlerLaporanPenjualan))

	paths := []string{
		"/api/admin/pesanan",
		"/api/owner/notifikasi/pesanan-baru",
		"/api/admin/laporan/penjualan",
	}

	for _, p := range paths {
		req := httptest.NewRequest(http.MethodGet, p, nil)
		rec := httptest.NewRecorder()
		mux.ServeHTTP(rec, req)
		if rec.Code != http.StatusUnauthorized {
			t.Fatalf("GET %s tanpa sesi harus 401 Unauthorized, dapat %d (%s)", p, rec.Code, rec.Body.String())
		}
	}
}

func TestSecurityAudit_OwnerLoginRejectsArbitraryPassword(t *testing.T) {
	os.Setenv("APP_ENV", "development")
	defer os.Unsetenv("APP_ENV")

	body := bytes.NewBufferString(`{"nama_pengguna":"owner","kata_sandi":"asal123"}`)
	req := httptest.NewRequest(http.MethodPost, "/api/pemilik/masuk", body)
	req.Header.Set("Content-Type", "application/json")
	req.Header.Set("Origin", "http://localhost:5173")
	rec := httptest.NewRecorder()

	handler := middlewarePerlindunganCSRF(http.HandlerFunc(tanganiMasuk))
	handler.ServeHTTP(rec, req)

	if rec.Code != http.StatusUnauthorized {
		t.Fatalf("login owner dengan password salah harus 401 Unauthorized, dapat %d (%s)", rec.Code, rec.Body.String())
	}
}

func TestSecurityAudit_ProductionBlocksFallbackLoginWithoutDB(t *testing.T) {
	os.Setenv("APP_ENV", "production")
	defer os.Unsetenv("APP_ENV")

	body := bytes.NewBufferString(`{"nama_pengguna":"owner","kata_sandi":"owner123"}`)
	req := httptest.NewRequest(http.MethodPost, "/api/pemilik/masuk", body)
	req.Header.Set("Content-Type", "application/json")
	req.Header.Set("Origin", "http://localhost:5173")
	rec := httptest.NewRecorder()

	handler := middlewarePerlindunganCSRF(http.HandlerFunc(tanganiMasuk))
	handler.ServeHTTP(rec, req)

	if rec.Code != http.StatusServiceUnavailable {
		t.Fatalf("mode production tanpa DB harus 503 Service Unavailable, dapat %d (%s)", rec.Code, rec.Body.String())
	}
}

func TestSecurityAudit_CORSMultiOriginAndCredentials(t *testing.T) {
	os.Setenv("ASAL_FRONTEND", "https://rengginang.example.com, http://localhost:5173")
	defer os.Unsetenv("ASAL_FRONTEND")

	handler := MiddlewareCORS(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.WriteHeader(http.StatusOK)
	}))

	// Origin diizinkan
	req := httptest.NewRequest(http.MethodGet, "/api/kesehatan", nil)
	req.Header.Set("Origin", "https://rengginang.example.com")
	rec := httptest.NewRecorder()
	handler.ServeHTTP(rec, req)
	if rec.Code != http.StatusOK {
		t.Fatalf("origin diizinkan harus 200, dapat %d", rec.Code)
	}
	if got := rec.Header().Get("Access-Control-Allow-Origin"); got != "https://rengginang.example.com" {
		t.Fatalf("Access-Control-Allow-Origin salah: %q", got)
	}

	// Origin asing ditolak
	req2 := httptest.NewRequest(http.MethodGet, "/api/kesehatan", nil)
	req2.Header.Set("Origin", "https://evil.example.com")
	rec2 := httptest.NewRecorder()
	handler.ServeHTTP(rec2, req2)
	if rec2.Code != http.StatusForbidden {
		t.Fatalf("origin asing harus 403 Forbidden, dapat %d", rec2.Code)
	}
}

func TestSecurityAudit_CookieHTTPSProxyAware(t *testing.T) {
	req := httptest.NewRequest(http.MethodPost, "/api/pemilik/masuk", nil)
	req.Header.Set("X-Forwarded-Proto", "https")
	rec := httptest.NewRecorder()
	pasangCookieSesi(rec, req, "token-uji")

	cookies := rec.Result().Cookies()
	if len(cookies) == 0 {
		t.Fatal("cookie sesi tidak terpasang")
	}
	if !cookies[0].Secure || cookies[0].SameSite != http.SameSiteNoneMode {
		t.Fatalf("cookie di balik HTTPS proxy harus Secure=true dan SameSite=None, dapat Secure=%v SameSite=%v", cookies[0].Secure, cookies[0].SameSite)
	}
}
