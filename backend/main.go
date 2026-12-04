package main

import (
	"fmt"
	"log"
	"net/http"
	"os"
	"strconv"
	"strings"

)

func main() {
	// ==========================================
	// KONEKSI DATABASE
	// ==========================================

	if err := hubungkanDatabase(); err != nil {
		log.Println("Peringatan koneksi MySQL:", err)
		log.Println("Server tetap berjalan dengan mode data in-memory/fallback...")
	} else if db != nil {
		defer db.Close()
	}

	// ==========================================
	// ENDPOINT KESEHATAN SERVER
	// ==========================================

	http.HandleFunc("/api/kesehatan", func(
		w http.ResponseWriter,
		r *http.Request,
	) {
		if r.Method != http.MethodGet {
			w.Header().Set("Allow", "GET")
			kirimJSON(w, http.StatusMethodNotAllowed,
				map[string]string{
					"pesan": "Metode tidak diizinkan",
				})
			return
		}

		kirimJSON(w, http.StatusOK, map[string]string{
			"status": "ok",
			"pesan":  "Backend Rengginang Putra Jaya berjalan",
		})
	})

	// ==========================================
	// WBS 1.1.1.2 - LOGIN OWNER
	// ==========================================

	http.Handle(
		"/api/pemilik/masuk",
		middlewarePembatasLogin(
			middlewarePerlindunganCSRF(
				http.HandlerFunc(tanganiMasuk),
			),
		),
	)

	http.Handle(
		"/api/pemilik/keluar",
		middlewarePerlindunganCSRF(
			http.HandlerFunc(tanganiKeluar),
		),
	)

	http.Handle(
		"/api/pemilik/profil",
		middlewareSesiPemilik(
			http.HandlerFunc(func(
				w http.ResponseWriter,
				r *http.Request,
			) {
				if r.Method != http.MethodGet {
					w.Header().Set("Allow", "GET")
					kirimJSON(w, http.StatusMethodNotAllowed,
						map[string]string{
							"pesan": "Metode tidak diizinkan",
						})
					return
				}

				idPemilik, ada := ambilIDPemilik(r)
				if !ada {
					kirimJSON(w, http.StatusUnauthorized,
						map[string]string{
							"pesan": "Sesi pemilik tidak valid",
						})
					return
				}

				kirimJSON(w, http.StatusOK,
					map[string]interface{}{
						"pesan":      "Sesi pemilik valid",
						"id_pemilik": idPemilik,
					})
			}),
		),
	)

	// ==========================================
	// WBS 1.1.1.3 - HAK AKSES ADMIN
	// ==========================================

	http.Handle(
		"/api/admin/beranda",
		middlewareSesiPemilik(
			http.HandlerFunc(TanganiBerandaAdmin),
		),
	)

	// ==========================================
	// WBS 1.1.2.2 - REGISTRASI DAN LOGIN PELANGGAN
	// ==========================================

	handlerPelanggan := &HandlerPelanggan{
		DB: db,
	}

	http.Handle(
		"/api/pelanggan/daftar",
		middlewarePerlindunganCSRF(
			http.HandlerFunc(handlerPelanggan.Registrasi),
		),
	)

	http.Handle(
		"/api/pelanggan/masuk",
		middlewarePembatasLogin(
			middlewarePerlindunganCSRF(
				http.HandlerFunc(handlerPelanggan.Login),
			),
		),
	)

	http.Handle(
		"/api/pelanggan/profil",
		http.HandlerFunc(handlerPelanggan.Profil),
	)

	http.Handle(
		"/api/pelanggan/keluar",
		middlewarePerlindunganCSRF(
			http.HandlerFunc(handlerPelanggan.Logout),
		),
	)

	// ==========================================
	// WBS 1.1.3.2 - CRUD PRODUK DAN VARIAN
	// ==========================================

	handlerProduk := &HandlerProduk{
		DB: db,
	}

	handlerVarian := &HandlerVarian{
		DB: db,
	}

	// GET dan POST produk.
	http.Handle(
		"/api/admin/produk",
		middlewareSesiPemilik(
			middlewarePerlindunganCSRF(
				handlerProduk,
			),
		),
	)

	// GET, PUT, DELETE produk dan pengelolaan varian.
	http.Handle(
		"/api/admin/produk/",
		middlewareSesiPemilik(
			middlewarePerlindunganCSRF(
				http.HandlerFunc(func(
					w http.ResponseWriter,
					r *http.Request,
				) {
					path := strings.TrimPrefix(
						r.URL.Path,
						"/api/admin/produk/",
					)

					bagian := strings.Split(
						strings.Trim(path, "/"),
						"/",
					)

					// Endpoint varian berdasarkan ID produk.
					if len(bagian) == 2 &&
						bagian[1] == "varian" {

						idProduk, err := strconv.ParseUint(
							bagian[0],
							10,
							64,
						)

						if err != nil || idProduk == 0 {
							kirimJSON(w,
								http.StatusBadRequest,
								map[string]string{
									"pesan": "ID produk tidak valid",
								})
							return
						}

						handlerVarian.HandlerVarianProduk(
							w,
							r,
							idProduk,
						)
						return
					}

					// Endpoint CRUD produk.
					handlerProduk.ServeHTTP(w, r)
				}),
			),
		),
	)

	// PUT dan DELETE varian.
	http.Handle(
		"/api/admin/varian/",
		middlewareSesiPemilik(
			middlewarePerlindunganCSRF(
				handlerVarian,
			),
		),
	)

	// ==========================================
	// WBS 1.1.3.4 - SNAPSHOT HARGA TRANSAKSI
	// ==========================================

	handlerSnapshot := &HandlerSnapshot{
		DB: db,
	}

	http.Handle(
		"/api/admin/transaksi",
		middlewareSesiPemilik(
			middlewarePerlindunganCSRF(
				handlerSnapshot,
			),
		),
	)

	http.Handle(
		"/api/admin/transaksi/",
		middlewareSesiPemilik(
			middlewarePerlindunganCSRF(
				handlerSnapshot,
			),
		),
	)

	// ==========================================
	// WBS 1.1.4.2 - MUTASI DAN RIWAYAT STOK
	// ==========================================

	handlerStok := &HandlerMutasiStok{
		DB: db,
	}

	// POST /api/admin/stok/mutasi
	// GET  /api/admin/stok/riwayat
	http.Handle(
		"/api/admin/stok/",
		middlewareSesiPemilik(
			middlewarePerlindunganCSRF(
				handlerStok,
			),
		),
	)

	// ==========================================
	// WBS 1.1.5.2 - PERINGATAN STOK MENIPIS & BATAS MINIMUM
	// ==========================================

	handlerPeringatan := &HandlerPeringatanStok{
		DB: db,
	}

	// GET, POST, PUT /api/admin/stok/batas-minimum
	http.Handle(
		"/api/admin/stok/batas-minimum",
		middlewareSesiPemilik(
			middlewarePerlindunganCSRF(
				http.HandlerFunc(handlerPeringatan.HandlerBatasMinimum),
			),
		),
	)

	// GET /api/admin/stok/peringatan
	http.Handle(
		"/api/admin/stok/peringatan",
		middlewareSesiPemilik(
			middlewarePerlindunganCSRF(
				http.HandlerFunc(handlerPeringatan.HandlerPeringatanStok),
			),
		),
	)

	// ==========================================
	// WBS 1.1.6.3 - MODAL DAN PENGELUARAN USAHA
	// ==========================================

	handlerModal := &HandlerModalPengeluaran{
		DB: db,
	}

	// GET, POST /api/admin/modal
	http.Handle(
		"/api/admin/modal",
		middlewareSesiPemilik(
			middlewarePerlindunganCSRF(
				handlerModal,
			),
		),
	)

	// GET /api/admin/modal/ringkasan
	http.Handle(
		"/api/admin/modal/",
		middlewareSesiPemilik(
			middlewarePerlindunganCSRF(
				handlerModal,
			),
		),
	)

	// GET, POST /api/admin/pengeluaran
	http.Handle(
		"/api/admin/pengeluaran",
		middlewareSesiPemilik(
			middlewarePerlindunganCSRF(
				handlerModal,
			),
		),
	)
	// ==========================================
	// WBS 1.1.8.2 - API PUBLIC CATALOG PRODUK
	// ==========================================

	handlerKatalog := &HandlerKatalog{
		DB: db,
	}

	// GET /api/katalog dan GET /api/katalog/produk (Publik tanpa sesi)
	http.Handle(
		"/api/katalog",
		handlerKatalog,
	)

	http.Handle(
		"/api/katalog/",
		handlerKatalog,
	)

	// ==========================================
	// WBS 1.1.9.3 - DETAIL PRODUK & STATUS KETERSEDIAAN
	// ==========================================

	handlerKetersediaan := &HandlerDetail{
		DB: db,
	}

	// GET /api/katalog/detail (Publik tanpa sesi)
	http.HandleFunc(
		"/api/katalog/detail",
		handlerKetersediaan.HandlerDetailProduk,
	)

	// ==========================================
	// WBS 1.2.1.3 - VALIDASI KUOTA STOK REALTIME (PPL-10)
	// ==========================================

	handlerKuota := &HandlerValidasiKuota{
		DB: db,
	}

	// GET /api/katalog/cek-kuota (Pengecekan kuota realtime saat stepper/jumlah berubah)
	http.HandleFunc(
		"/api/katalog/cek-kuota",
		handlerKuota.HandlerCekKuotaRealtime,
	)

	// POST /api/katalog/validasi-kuota (Validasi kuota sisa stok realtime)
	http.HandleFunc(
		"/api/katalog/validasi-kuota",
		handlerKuota.HandlerCekKuotaRealtime,
	)

	// POST /api/katalog/validasi-beli (Kompatibilitas tombol beli frontend)
	http.HandleFunc(
		"/api/katalog/validasi-beli",
		handlerKuota.HandlerCekKuotaRealtime,
	)

	// ==========================================
	// WBS 1.2.2.2 - STATE MANAGER KERANJANG BELANJA (PPL-11)
	// ==========================================

	handlerStateManager := &HandlerStateManager{
		DB: db,
	}

	http.HandleFunc(
		"/api/keranjang/sinkronisasi",
		handlerStateManager.HandlerSinkronisasiKeranjang,
	)
	http.HandleFunc(
		"/api/keranjang",
		handlerStateManager.HandlerAmbilKeranjang,
	)
	http.HandleFunc(
		"/api/keranjang/item",
		handlerStateManager.HandlerHapusItemKeranjang,
	)
	http.HandleFunc(
		"/api/keranjang/bersihkan",
		handlerStateManager.HandlerBersihkanKeranjang,
	)

	// ==========================================
	// WBS 1.2.2.4 - API VALIDASI KERANJANG TERHADAP STOK (PPL-11)
	// ==========================================

	handlerValidasiKeranjang := &HandlerValidasiKeranjang{
		DB: db,
	}

	http.HandleFunc(
		"/api/keranjang/validasi",
		handlerValidasiKeranjang.HandlerValidasiKeranjang,
	)
	http.HandleFunc(
		"/api/keranjang/validasi-stok",
		handlerValidasiKeranjang.HandlerValidasiKeranjang,
	)

	// ==========================================
	// WBS 1.2.3.3 - PENYAMAAN FORMAT PAYLOAD CHECKOUT (PPL-12)
	// ==========================================

	handlerCheckout := &HandlerCheckout{
		DB: db,
	}

	// POST /api/checkout (Order Request Standar Guest & Pelanggan)
	http.HandleFunc(
		"/api/checkout",
		handlerCheckout.HandlerProsesCheckout,
	)

	// POST /api/checkout/proses (Alias endpoint pemrosesan pesanan)
	http.HandleFunc(
		"/api/checkout/proses",
		handlerCheckout.HandlerProsesCheckout,
	)

	// GET /api/checkout/skema (Spesifikasi skema format payload order request)
	http.HandleFunc(
		"/api/checkout/skema",
		handlerCheckout.HandlerSkemaPayload,
	)

	// ==========================================
	// WBS 1.2.6.3 - VALIDASI WILAYAH & ALAMAT PENGIRIMAN SESUAI KEBUTUHAN API KURIR (PPL-15)
	// ==========================================

	handlerWilayah := &HandlerValidasiWilayah{
		DB: db,
	}

	// POST /api/checkout/wilayah-pengiriman (Endpoint integrasi Frontend Checkout PPL-15)
	http.HandleFunc(
		"/api/checkout/wilayah-pengiriman",
		handlerWilayah.HandlerSimpanDanValidasiWilayah,
	)

	// POST /api/checkout/validasi-alamat (Endpoint validasi data geografis kurir)
	http.HandleFunc(
		"/api/checkout/validasi-alamat",
		handlerWilayah.HandlerValidasiAlamatKurir,
	)

	// GET /api/checkout/master-wilayah (Master data dropdown bertingkat provinsi -> kota -> kecamatan)
	http.HandleFunc(
		"/api/checkout/master-wilayah",
		handlerWilayah.HandlerMasterWilayah,
	)

	// GET /api/checkout/parameter-kurir (Skema parameter kebutuhan API kurir)
	http.HandleFunc(
		"/api/checkout/parameter-kurir",
		handlerWilayah.HandlerParameterKurir,
	)

	// ==========================================
	// WBS 1.2.7.2 - SERVICE GATEWAY API ONGKIR SANDBOX BERDASARKAN BERAT (PPL-16)
	// ==========================================

	handlerOngkir := &HandlerGatewayOngkir{
		DB: db,
	}

	// POST /api/kurir/hitung-ongkir (Endpoint utama hitung ongkir kurir sandbox berdasar berat)
	http.HandleFunc(
		"/api/kurir/hitung-ongkir",
		handlerOngkir.HandlerHitungOngkir,
	)
	http.HandleFunc(
		"/api/checkout/hitung-ongkir",
		handlerOngkir.HandlerHitungOngkir,
	)

	// GET /api/kurir/daftar-ekspedisi (Daftar opsi kurir mitra: JNE, J&T, SiCepat)
	http.HandleFunc(
		"/api/kurir/daftar-ekspedisi",
		handlerOngkir.HandlerDaftarEkspedisi,
	)

	// POST /api/kurir/pilih-layanan (Menyimpan kurir yang dipilih user ke database saat 'Gunakan layanan')
	http.HandleFunc(
		"/api/kurir/pilih-layanan",
		handlerOngkir.HandlerPilihKurir,
	)

	// GET /api/kurir/riwayat (Riwayat audit kalkulasi ongkos kirim)
	http.HandleFunc(
		"/api/kurir/riwayat",
		handlerOngkir.HandlerRiwayatKalkulasi,
	)

	// ==========================================
	// WBS 1.2.7.4 - ERROR HANDLING KONEKSI API KURIR & RUTE TANPA ESTIMASI PALSU (PPL-16)
	// ==========================================

	handlerErrorKurir := &HandlerErrorKurir{
		DB: db,
	}

	// POST /api/kurir/simulasi-error (Simulasi kegagalan API kurir sesuai Gambar 2)
	http.HandleFunc(
		"/api/kurir/simulasi-error",
		handlerErrorKurir.HandlerSimulasiError,
	)

	// POST /api/kurir/cek-jangkauan (Pemeriksaan keterjangkauan rute pengiriman)
	http.HandleFunc(
		"/api/kurir/cek-jangkauan",
		handlerErrorKurir.HandlerCekJangkauan,
	)

	// GET /api/kurir/log-error (Audit log insiden kegagalan koneksi API kurir)
	http.HandleFunc(
		"/api/kurir/log-error",
		handlerErrorKurir.HandlerLogKegagalan,
	)

	// ==========================================
	// WBS 1.2.8.3 - VALIDASI KETAT INTEGRITAS SUBTOTAL, ONGKIR, TOTAL NOMINAL (PPL-17)
	// ==========================================

	handlerValidatorOrder := &HandlerValidatorOrder{
		DB: db,
	}
	handlerValidatorOrder.InisialisasiTabel()

	// POST /api/checkout/validasi-ringkasan (Server-side Order Validator)
	http.HandleFunc(
		"/api/checkout/validasi-ringkasan",
		handlerValidatorOrder.HandlerValidasiRingkasan,
	)
	http.HandleFunc(
		"/api/checkout/validasi-order",
		handlerValidatorOrder.HandlerValidasiRingkasan,
	)

	// POST /api/checkout/buat-pesanan (Eksekusi pesanan final setelah validasi integritas)
	http.HandleFunc(
		"/api/checkout/buat-pesanan",
		handlerValidatorOrder.HandlerBuatPesanan,
	)

	// GET /api/checkout/audit-validasi (Audit log integritas validasi order)
	http.HandleFunc(
		"/api/checkout/audit-validasi",
		handlerValidatorOrder.HandlerRiwayatValidasi,
	)

	// ==========================================
	// WBS 1.2.9 - PEMBUATAN PESANAN DAN RESERVASI STOK (PPL-18)
	// ==========================================

	generatorOrder := &GeneratorOrder{
		DB: db,
	}
	generatorOrder.InisialisasiTabel()

	handlerReservasiStok := &HandlerReservasiStok{
		DB:        db,
		Generator: generatorOrder,
	}
	handlerReservasiStok.InisialisasiTabel()

	// POST /api/pesanan/buat (Pembuatan pesanan resmi, snapshot harga, dan penahanan stok 24 jam)
	http.HandleFunc(
		"/api/pesanan/buat",
		handlerReservasiStok.HandlerBuatPesanan,
	)

	// GET /api/pesanan/detail (Detail pesanan asli untuk Halaman Konfirmasi PPL-18 & tracking)
	http.HandleFunc(
		"/api/pesanan/detail",
		handlerReservasiStok.HandlerDetailPesanan,
	)

	// GET /api/pesanan/reservasi (Audit list kuota stok yang sedang ditahan)
	http.HandleFunc(
		"/api/pesanan/reservasi",
		handlerReservasiStok.HandlerDaftarReservasi,
	)

	// GET /api/pesanan/riwayat?q=... (Pencarian riwayat pesanan berdasarkan nomor pesanan atau WhatsApp)
	http.HandleFunc(
		"/api/pesanan/riwayat",
		handlerReservasiStok.HandlerRiwayatPesananPublik,
	)

	// ==========================================
	// WBS 1.2.10.2 - DAFTAR & DETAIL PESANAN OWNER (PPL-21)
	// ==========================================

	layananPesananOwner := InisialisasiLayananPesananOwner(db)

	// Helper proteksi sesi pemilik + CSRF untuk seluruh endpoint admin/owner
	lindungiAdmin := func(fn http.HandlerFunc) http.Handler {
		return middlewareSesiPemilik(middlewarePerlindunganCSRF(fn))
	}

	// GET /api/admin/pesanan (Daftar antrean pesanan masuk dengan filter status, tanggal, dan pencarian)
	http.Handle(
		"/api/admin/pesanan",
		lindungiAdmin(layananPesananOwner.HandlerDaftarPesanan),
	)

	// GET /api/admin/pesanan/detail (Rincian pesanan pembeli dan snapshot barang)
	http.Handle(
		"/api/admin/pesanan/detail",
		lindungiAdmin(layananPesananOwner.HandlerDetailPesanan),
	)

	// ==========================================
	// WBS 1.3.4.2 & 1.3.4.4 - STATE MACHINE PEMROSESAN & PENGEMBALIAN STOK (PPL-23)
	// ==========================================
	layananPengembalianStok := InisialisasiLayananPengembalianStok(db)
	layananStateMachine := InisialisasiLayananStateMachine(db, layananPengembalianStok)

	// PUT / POST /api/admin/pesanan/status (Pembaruan status pemrosesan dengan State Machine formal & terpisah dari pembayaran)
	http.Handle(
		"/api/admin/pesanan/status",
		lindungiAdmin(layananStateMachine.HandlerUbahStatus),
	)

	// GET /api/admin/pesanan/transisi-status (Pilihan transisi status yang diizinkan untuk formulir frontend)
	http.Handle(
		"/api/admin/pesanan/transisi-status",
		lindungiAdmin(layananStateMachine.HandlerOpsiTransisi),
	)

	// POST /api/admin/pesanan/kembalikan-stok (Endpoint pengembalian stok pembatalan WBS 1.3.4.4)
	http.Handle(
		"/api/admin/pesanan/kembalikan-stok",
		lindungiAdmin(layananPengembalianStok.HandlerPengembalianStok),
	)

	// ==========================================
	// WBS 1.3.1.2 & 1.3.1.4 - MIDTRANS SANDBOX PAYMENT GATEWAY (PPL-19)
	// ==========================================

	layananTagihanMidtrans := InisialisasiLayananTagihanMidtrans(db)
	layananSinkronisasiMidtrans := InisialisasiLayananSinkronisasiMidtrans(db)

	// POST /api/pembayaran/buat-tagihan (WBS 1.3.1.2)
	http.HandleFunc(
		"/api/pembayaran/buat-tagihan",
		layananTagihanMidtrans.HandlerBuatTagihan,
	)

	// GET /api/pembayaran/status (WBS 1.3.1.4)
	http.HandleFunc(
		"/api/pembayaran/status",
		layananSinkronisasiMidtrans.HandlerStatusPembayaran,
	)

	// POST /api/pembayaran/webhook (WBS 1.3.1.4)
	http.HandleFunc(
		"/api/pembayaran/webhook",
		layananSinkronisasiMidtrans.HandlerWebhook,
	)

	// ==========================================
	// WBS 1.3.3.2 - NOTIFIKASI PESANAN BARU OWNER (PPL-22)
	// ==========================================

	layananNotifikasi := InisialisasiLayananNotifikasi(db)

	// GET /api/owner/notifikasi/pesanan-baru (Komponen Notifikasi Pesanan Baru Figma PPL-22)
	http.Handle(
		"/api/owner/notifikasi/pesanan-baru",
		lindungiAdmin(layananNotifikasi.HandlerPesananBaru),
	)

	// GET /api/owner/notifikasi (Daftar semua notifikasi pesanan)
	http.Handle(
		"/api/owner/notifikasi",
		lindungiAdmin(layananNotifikasi.HandlerDaftarSemua),
	)

	// POST /api/owner/notifikasi/baca (Tandai dibaca saat Owner membuka pesanan)
	http.Handle(
		"/api/owner/notifikasi/baca",
		lindungiAdmin(layananNotifikasi.HandlerTandaiDibaca),
	)

	// POST /api/owner/notifikasi/trigger (Trigger pemberitahuan pesanan baru / pembayaran)
	http.Handle(
		"/api/owner/notifikasi/trigger",
		lindungiAdmin(layananNotifikasi.HandlerTrigger),
	)

	// ==========================================
	// WBS 1.3.2.1 s/d 1.3.2.4 - PAYMENT GATEWAY WEBHOOK, IDEMPOTENCY, STATUS & KEDALUWARSA (PPL-20)
	// ==========================================

	layananWebhook := InisialisasiLayananWebhook(db)
	layananKeamananIdem := InisialisasiLayananSignatureIdempotency(db)
	layananPembaruanStatus := InisialisasiLayananPembaruanStatus(db)
	layananKedaluwarsaStok := InisialisasiLayananKedaluwarsaStok(db)

	// Callback orkestrator terpadu saat notifikasi webhook Midtrans diterima
	layananWebhook.OnNotifikasi = func(notif NotifikasiWebhookMidtrans) error {
		// 1. Verifikasi Keamanan Signature Key SHA512 (WBS 1.3.2.2) - wajib ada
		if strings.TrimSpace(notif.SignatureKey) == "" {
			log.Printf("[PPL-20] DITOLAK: Signature Key kosong untuk pesanan: %s", notif.OrderID)
			return fmt.Errorf("signature key wajib disertakan")
		}
		hasilSig := layananKeamananIdem.VerifikasiSignatureKey(notif.OrderID, notif.StatusCode, notif.GrossAmount, notif.SignatureKey)
		if !hasilSig.Valid {
			log.Printf("[PPL-20] DITOLAK: Signature Key tidak valid untuk pesanan: %s", notif.OrderID)
			return fmt.Errorf("signature key tidak valid")
		}

		// 2. Proteksi Pemrosesan Ganda / Idempotency (WBS 1.3.2.2)
		cekIdem, err := layananKeamananIdem.PeriksaDanKunciIdempotency(notif.OrderID, notif.TransactionID, notif.TransactionStatus)
		if err != nil {
			log.Printf("[PPL-20] Peringatan cek idempotency: %v", err)
		}
		if cekIdem != nil && cekIdem.AdalahDuplikat && !cekIdem.BolehDiproses {
			log.Printf("[PPL-20] IDEMPOTENT: Notifikasi pesanan %s status %s sudah diproses sebelumnya. Pemrosesan duplikat dicegah.", notif.OrderID, notif.TransactionStatus)
			return nil
		}

		// 3. Pembaruan Otomatis Status Transaksi (WBS 1.3.2.3)
		reqStatus := PembaruanStatusRequest{
			NomorPesanan:      notif.OrderID,
			TransactionID:     notif.TransactionID,
			TransactionStatus: notif.TransactionStatus,
			FraudStatus:       notif.FraudStatus,
			PaymentType:       notif.PaymentType,
			SettlementTime:    notif.SettlementTime,
		}
		hasilStatus, err := layananPembaruanStatus.PerbaruiStatusOtomatis(reqStatus, "webhook_gateway")
		if err != nil {
			log.Printf("[PPL-20] Peringatan perbarui status: %v", err)
		} else {
			log.Printf("[PPL-20] SUKSES: Status pesanan %s berubah menjadi '%s' (%s)", notif.OrderID, hasilStatus.StatusPesanan, hasilStatus.LabelStatus)
		}

		// 4. Penanganan Notifikasi Kedaluwarsa & Pemutusan Reservasi Stok (WBS 1.3.2.4)
		if notif.TransactionStatus == "expire" || notif.TransactionStatus == "cancel" {
			hasilLepas, errLepas := layananKedaluwarsaStok.PutusReservasiStokKedaluwarsa(notif.OrderID, "Notifikasi expire gateway sandbox PPL-20")
			if errLepas != nil {
				log.Printf("[PPL-20] Peringatan pemutusan reservasi stok: %v", errLepas)
			} else {
				log.Printf("[PPL-20] SUKSES: Reservasi stok pesanan %s diputus (%d bungkus dikembalikan ke inventaris)", notif.OrderID, hasilLepas.TotalKuantitasStok)
			}
		}

		// 5. Kunci Idempotency selesai diproses (WBS 1.3.2.2)
		layananKeamananIdem.TandaiSelesaiIdempotency(notif.OrderID, notif.TransactionStatus)

		// 6. Sinkronkan dengan notifikasi owner jika status settlement / dibayar
		if notif.TransactionStatus == "settlement" || notif.TransactionStatus == "capture" {
			var totalTransaksi int64
			if parsedGross, errGross := strconv.ParseFloat(strings.TrimSpace(notif.GrossAmount), 64); errGross == nil && parsedGross > 0 {
				totalTransaksi = int64(parsedGross)
			}
			_, _ = layananNotifikasi.CatatPemberitahuan(PermintaanTriggerNotifikasi{
				NomorPesanan:      notif.OrderID,
				NomorInvoice:      "INV-" + notif.OrderID,
				TipePemberitahuan: "pesanan_terbayar",
				Judul:             "Pembayaran Berhasil Diterima",
				Pesan:             "Pesanan " + notif.OrderID + " telah dibayar lunas melalui payment gateway.",
				MetodePenerimaan:  "Kirim Kurir",
				TotalTransaksi:    totalTransaksi,
			})
		}

		return nil
	}

	// Endpoint WBS 1.3.2.1 (Webhook Receiver & Audit Log)
	http.HandleFunc("/api/pembayaran/webhook/v2", layananWebhook.HandlerWebhook)
	http.HandleFunc("/api/pembayaran/webhook/riwayat", layananWebhook.HandlerRiwayatLog)

	// Endpoint WBS 1.3.2.2 (Signature Verification & Idempotency Check)
	http.HandleFunc("/api/pembayaran/verifikasi-keamanan", layananKeamananIdem.HandlerVerifikasiKeamanan)
	http.HandleFunc("/api/pembayaran/idempotency/riwayat", layananKeamananIdem.HandlerRiwayatIdempotency)

	// Endpoint WBS 1.3.2.3 (Auto Update Status & Realtime Status Query)
	http.HandleFunc("/api/pembayaran/perbarui-status", layananPembaruanStatus.HandlerPerbaruiStatus)
	http.HandleFunc("/api/pembayaran/status-pesanan", layananPembaruanStatus.HandlerStatusPesanan)

	// Endpoint WBS 1.3.2.4 (Stock Reservation Release on Expiry)
	http.HandleFunc("/api/pembayaran/kedaluwarsa/putus-reservasi", layananKedaluwarsaStok.HandlerPutusReservasi)
	http.HandleFunc("/api/pembayaran/kedaluwarsa/riwayat-pemutusan", layananKedaluwarsaStok.HandlerRiwayatPemutusan)

	// ==========================================
	// WBS 1.3.5.3 & 1.3.5.4 - PENJUALAN OFFLINE & FLAG PEMISAH (PPL-24)
	// ==========================================

	layananPenjualanOffline := InisialisasiLayananPenjualanOffline(db)
	layananPemisahFlag := InisialisasiLayananFlagPemisah(db)

	// POST / GET /api/admin/penjualan-offline (Kasir Toko Langsung WBS 1.3.5.3)
	http.Handle(
		"/api/admin/penjualan-offline",
		lindungiAdmin(func(w http.ResponseWriter, r *http.Request) {
			if r.Method == http.MethodGet {
				layananPenjualanOffline.HandlerDaftarPenjualan(w, r)
			} else {
				layananPenjualanOffline.HandlerSimpanPenjualan(w, r)
			}
		}),
	)

	// GET /api/admin/transaksi/audit-flag (Audit Flag Nyata vs Sandbox WBS 1.3.5.4)
	http.Handle(
		"/api/admin/transaksi/audit-flag",
		lindungiAdmin(layananPemisahFlag.HandlerAudit),
	)

	// POST /api/admin/transaksi/validasi-flag (Validasi Flag WBS 1.3.5.4)
	http.Handle(
		"/api/admin/transaksi/validasi-flag",
		lindungiAdmin(layananPemisahFlag.HandlerValidasiFlag),
	)

	// ==========================================
	// WBS 1.4.2.1 - LAPORAN REKAP STOK AKHIR (PPL-26)
	// ==========================================

	layananLaporanStok := InisialisasiLayananLaporanStok(db)

	// GET /api/admin/laporan/stok-akhir (Perhitungan sisa stok akhir periode WBS 1.4.2.1)
	http.Handle(
		"/api/admin/laporan/stok-akhir",
		lindungiAdmin(layananLaporanStok.HandlerLaporanStokAkhir),
	)

	// ==========================================
	// WBS 1.4.4.1 - LAPORAN REKAP PENGELUARAN USAHA (PPL-28)
	// ==========================================

	layananLaporanPengeluaran := InisialisasiLayananLaporanPengeluaran(db)

	// GET /api/admin/laporan/pengeluaran (Pengelompokan biaya pengeluaran WBS 1.4.4.1)
	http.Handle(
		"/api/admin/laporan/pengeluaran",
		lindungiAdmin(layananLaporanPengeluaran.HandlerLaporanPengeluaran),
	)

	// ==========================================
	// WBS 1.4.1.1 & 1.4.1.3 - LAPORAN REKAP PENJUALAN (PPL-25)
	// ==========================================

	layananLaporanPenjualan := InisialisasiLayananLaporanPenjualan(db)

	// GET /api/admin/laporan/penjualan (Rekap omzet riil, pemisahan sandbox & pesanan batal)
	http.Handle(
		"/api/admin/laporan/penjualan",
		lindungiAdmin(layananLaporanPenjualan.HandlerLaporanPenjualan),
	)

	// ==========================================
	// WBS 1.4.1.3 - AUDIT PEMISAHAN TRANSAKSI RIIL VS SANDBOX (PPL-25)
	// ==========================================

	layananPemisahPenjualan := InisialisasiLayananPemisahPenjualan(db)

	// GET /api/admin/laporan/penjualan/audit-pemisahan (WBS 1.4.1.3)
	http.Handle(
		"/api/admin/laporan/penjualan/audit-pemisahan",
		lindungiAdmin(layananPemisahPenjualan.HandlerPemisahanTransaksi),
	)

	// ==========================================
	// WBS 1.4.3.1 - LAPORAN REKAP PENERIMAAN KAS (PPL-27)
	// ==========================================

	layananPenerimaanKas := InisialisasiLayananPenerimaanKas(db)

	// GET /api/admin/laporan/penerimaan-kas (WBS 1.4.3.1)
	http.Handle(
		"/api/admin/laporan/penerimaan-kas",
		lindungiAdmin(layananPenerimaanKas.HandlerLaporanPenerimaanKas),
	)

	// ==========================================
	// WBS 1.4.5.1 - LAPORAN ESTIMASI KEUNTUNGAN BULANAN (PPL-29)
	// ==========================================

	layananEstimasiKeuntungan := InisialisasiLayananLabaBersih(db)

	// GET /api/admin/laporan/estimasi-keuntungan (WBS 1.4.5.1)
	http.Handle(
		"/api/admin/laporan/estimasi-keuntungan",
		lindungiAdmin(layananEstimasiKeuntungan.HandlerEstimasiKeuntungan),
	)

	// ==========================================
	// WBS 1.4.5.3 - AUDIT DISCLAIMER & ANTI-DUPLIKASI KEUNTUNGAN (PPL-29)
	// ==========================================

	layananAuditKeuntungan := InisialisasiLayananAuditKeuntungan(db)

	// GET /api/admin/laporan/estimasi-keuntungan/audit (WBS 1.4.5.3)
	http.Handle(
		"/api/admin/laporan/estimasi-keuntungan/audit",
		lindungiAdmin(layananAuditKeuntungan.HandlerAuditKeuntungan),
	)

	// ==========================================
	// KONFIGURASI SERVER
	// ==========================================

	port := os.Getenv("PORT")
	if port == "" {
		port = "8080"
	}

	// Middleware CORS untuk komunikasi frontend.
	penanganAPI := MiddlewareCORS(
		http.DefaultServeMux,
	)

	log.Println(
		"Server berjalan di http://0.0.0.0:" + port,
	)

	log.Fatal(
		http.ListenAndServe(
			":"+port,
			penanganAPI,
		),
	)
}
