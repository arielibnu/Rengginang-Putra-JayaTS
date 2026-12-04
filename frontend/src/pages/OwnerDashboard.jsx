import React, { useEffect, useState } from 'react';
import AdminSidebar from '../components/AdminSidebar';
import { Link, useNavigate } from 'react-router-dom';
import { Circle, Square, LayoutList, Diamond, ShoppingBag, Bell, X, Receipt, FileText } from 'lucide-react';
import '../styles/admin.css';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8080';
const STORAGE_KEY = 'rengginang_data_stok';

// Data default varian & stok awal sesuai mockup resmi Figma PPL-05
const DATA_VARIAN_AWAL = [
  {
    id: 'udang',
    nama: 'Rengginang Udang',
    varian: 'Udang',
    fisik: 34,
    reservasi: 2,
    tersedia: 32,
    minimum: 15,
    berat: '450 gr',
    harga: 'Rp28.000',
    gambar: '/images/products/rengginang-udang-vertical.jpg',
    gambarCadangan: '/images/products/rengginang-udang.jpg'
  },
  {
    id: 'bawang',
    nama: 'Rengginang Bawang',
    varian: 'Bawang',
    fisik: 40,
    reservasi: 2,
    tersedia: 38,
    minimum: 15,
    berat: '450 gr',
    harga: 'Rp28.000',
    gambar: '/images/products/rengginang-bawang-vertical.jpg',
    gambarCadangan: '/images/products/rengginang-bawang.jpg'
  },
  {
    id: 'cumi',
    nama: 'Rengginang Cumi',
    varian: 'Cumi',
    fisik: 14,
    reservasi: 2,
    tersedia: 12,
    minimum: 15,
    berat: '450 gr',
    harga: 'Rp28.000',
    gambar: '/images/products/rengginang-cumi-vertical.jpg',
    gambarCadangan: '/images/products/rengginang-cumi.jpg'
  },
  {
    id: 'terasi',
    nama: 'Rengginang Terasi',
    varian: 'Terasi',
    fisik: 40,
    reservasi: 2,
    tersedia: 38,
    minimum: 15,
    berat: '450 gr',
    harga: 'Rp28.000',
    gambar: '/images/products/rengginang-terasi-vertical.jpg',
    gambarCadangan: '/images/products/rengginang-terasi.jpg'
  }
];

export default function OwnerDashboard() {
  const navigate = useNavigate();

  // State status autentikasi Owner
  const [isAuthorized, setIsAuthorized] = useState(false);
  const [isChecking, setIsChecking] = useState(true);
  const [isLoggingOut, setIsLoggingOut] = useState(false);
  const [errorMessage, setErrorMessage] = useState('');

  // State daftar stok varian (sinkron dengan backend dan localStorage)
  const [daftarVarian, setDaftarVarian] = useState(() => {
    try {
      const dataTersimpan = localStorage.getItem(STORAGE_KEY);
      if (!dataTersimpan) return DATA_VARIAN_AWAL;

      const stokLokal = JSON.parse(dataTersimpan);
      // Gabungkan data stok dinamis dari localStorage dengan atribut produk
      return DATA_VARIAN_AWAL.map((varian) => {
        const itemTersimpan = stokLokal.find((s) => s.id === varian.id);
        if (!itemTersimpan) return varian;

        return {
          ...varian,
          fisik: Number(itemTersimpan.fisik ?? varian.fisik),
          reservasi: Number(itemTersimpan.reservasi ?? varian.reservasi),
          tersedia: Number(itemTersimpan.tersedia ?? varian.tersedia),
          minimum: Number(itemTersimpan.minimum ?? varian.minimum ?? 15)
        };
      });
    } catch (e) {
      return DATA_VARIAN_AWAL;
    }
  });

  // ============================================================================
  // PPL-22 (WBS 1.3.3) - NOTIFIKASI PESANAN BARU UNTUK OWNER
  // ============================================================================
  const [pesananBaru, setPesananBaru] = useState([]);
  const [toastNotifikasi, setToastNotifikasi] = useState(null);

  // Ambil dan sinkronisasikan pesanan baru dari backend Golang (PPL-22)
  const fetchPesananBaru = async () => {
    try {
      // 0. Endpoint resmi trigger notifikasi pesanan baru (WBS 1.3.3.2)
      const resNotif = await fetch(`${API_URL}/api/owner/notifikasi/pesanan-baru`, { credentials: 'include' });
      if (resNotif.ok) {
        const jsonNotif = await resNotif.json();
        if (Array.isArray(jsonNotif.daftar_pesanan) && jsonNotif.daftar_pesanan.length > 0) {
          const listDariNotif = jsonNotif.daftar_pesanan.map((p) => ({
            nomor_pesanan: p.nomor_pesanan,
            metode: p.metode || 'Kirim Kurir',
            status: 'Baru'
          }));

          setPesananBaru((prev) => {
            if (prev.length > 0 && listDariNotif.length > prev.length) {
              setToastNotifikasi({
                pesan: `${listDariNotif[0].nomor_pesanan} (${listDariNotif[0].metode})`,
                nomor: listDariNotif[0].nomor_pesanan
              });
            }
            return listDariNotif;
          });
          return;
        }
      }

      // 1. Coba endpoint admin pesanan resmi PPL-21
      const resAdmin = await fetch(`${API_URL}/api/admin/pesanan`, { credentials: 'include' });
      if (resAdmin.ok) {
        const jsonAdmin = await resAdmin.json();
        if (Array.isArray(jsonAdmin.data) && jsonAdmin.data.length > 0) {
          const listBaru = jsonAdmin.data
            .filter((p) => p.status === 'Baru' || p.status === 'baru' || p.pembayaran === 'Menunggu' || p.status_pesanan === 'menunggu_pembayaran')
            .map((p) => ({
              nomor_pesanan: p.nomor_pesanan,
              metode: p.metode || (p.tipe_checkout === 'pickup' ? 'Ambil Sendiri' : 'Kirim Kurir'),
              status: 'Baru'
            }));

          if (listBaru.length > 0) {
            setPesananBaru(listBaru);
            return;
          }
        }
      }

      // 2. Cek pesanan aktif dari endpoint reservasi order backend
      const resReservasi = await fetch(`${API_URL}/api/pesanan/reservasi`);
      if (resReservasi.ok) {
        const jsonRes = await resReservasi.json();
        if (Array.isArray(jsonRes.data) && jsonRes.data.length > 0) {
          const uniqueOrders = [...new Set(jsonRes.data.map((r) => r.nomor_pesanan))];
          const detailedList = await Promise.all(
            uniqueOrders.slice(0, 5).map(async (nomor) => {
              try {
                const resDetail = await fetch(`${API_URL}/api/pesanan/detail?nomor_pesanan=${nomor}`);
                if (resDetail.ok) {
                  const j = await resDetail.json();
                  const d = j.data || {};
                  const detail = d.pesanan_detail || {};
                  const isPickup = detail.tipe_checkout === 'pickup' || d.kurir === 'Ambil Sendiri di Toko';
                  return {
                    nomor_pesanan: d.nomor_pesanan || nomor,
                    metode: isPickup ? 'Ambil Sendiri' : 'Kirim Kurir',
                    status: 'Baru'
                  };
                }
              } catch {}
              return { nomor_pesanan: nomor, metode: 'Kirim Kurir', status: 'Baru' };
            })
          );
          if (detailedList.length > 0) {
            setPesananBaru((prev) => {
              if (prev.length > 0 && detailedList.length > prev.length) {
                setToastNotifikasi({
                  pesan: `${detailedList[0].nomor_pesanan} (${detailedList[0].metode})`,
                  nomor: detailedList[0].nomor_pesanan
                });
              }
              return detailedList;
            });
          }
        }
      }
    } catch (e) {
      // Pertahankan data awal jika backend offline
    }
  };

  // Polling pesanan baru setiap 8 detik hanya setelah sesi Owner terverifikasi
  useEffect(() => {
    if (!isAuthorized) return undefined;
    fetchPesananBaru();
    const interval = setInterval(fetchPesananBaru, 8000);
    return () => clearInterval(interval);
  }, [isAuthorized]);

  // Validasi sesi Owner langsung melalui Backend Golang
  useEffect(() => {
    const controller = new AbortController();

    const checkOwnerSession = async () => {
      try {
        const options = {
          method: 'GET',
          credentials: 'include',
          signal: controller.signal
        };

        // Pastikan Owner memiliki sesi login yang valid
        const profileResponse = await fetch(
          `${API_URL}/api/pemilik/profil`,
          options
        );

        if (profileResponse.status === 401) {
          localStorage.removeItem('ownerAuth');
          navigate('/login', { replace: true });
          return;
        }

        if (!profileResponse.ok) {
          throw new Error('Gagal memeriksa sesi Owner.');
        }

        // Pastikan sesi tersebut diizinkan mengakses API Admin
        const adminResponse = await fetch(
          `${API_URL}/api/admin/beranda`,
          options
        );

        if (adminResponse.status === 401 || adminResponse.status === 403) {
          localStorage.removeItem('ownerAuth');
          navigate('/login', { replace: true });
          return;
        }

        if (!adminResponse.ok) {
          throw new Error('Gagal memeriksa akses Admin.');
        }

        if (!controller.signal.aborted) {
          localStorage.removeItem('ownerAuth');
          setIsAuthorized(true);
          setErrorMessage('');

          // Ambil status peringatan stok langsung dari API backend PPL-05
          try {
            const resPeringatan = await fetch(`${API_URL}/api/admin/stok/peringatan`, options);
            if (resPeringatan.ok) {
              const jsonPeringatan = await resPeringatan.json();
              if (jsonPeringatan?.data?.daftar_varian?.length > 0) {
                setDaftarVarian((prev) =>
                  prev.map((item) => {
                    const dariBE = jsonPeringatan.data.daftar_varian.find(
                      (v) => v.nama_varian.toLowerCase().includes(item.id)
                    );
                    if (dariBE) {
                      return {
                        ...item,
                        fisik: dariBE.stok_fisik ?? item.fisik,
                        reservasi: dariBE.reservasi ?? item.reservasi,
                        tersedia: dariBE.stok_tersedia ?? item.tersedia,
                        minimum: dariBE.batas_minimum ?? item.minimum
                      };
                    }
                    return item;
                  })
                );
              }
            }
          } catch (eAPI) {
            console.log('Mode fallback data lokal dashboard:', eAPI.message);
          }
        }
      } catch (error) {
        if (error.name !== 'AbortError' && !controller.signal.aborted) {
          console.error('Gagal memverifikasi sesi Owner:', error.message);
          localStorage.removeItem('ownerAuth');
          setIsAuthorized(false);
          setErrorMessage('Sesi berakhir atau server tidak merespons. Silakan login kembali.');
          navigate('/login', { replace: true });
        }
      } finally {
        if (!controller.signal.aborted) {
          setIsChecking(false);
        }
      }
    };

    checkOwnerSession();

    return () => controller.abort();
  }, [navigate]);

  // Logout menggunakan API Backend Golang
  const handleLogout = async () => {
    if (isLoggingOut) return;

    setIsLoggingOut(true);
    setErrorMessage('');

    try {
      const response = await fetch(`${API_URL}/api/pemilik/keluar`, {
        method: 'POST',
        credentials: 'include'
      });

      if (!response.ok) {
        throw new Error('Logout gagal.');
      }

      localStorage.removeItem('ownerAuth');
      setIsAuthorized(false);
      navigate('/login', { replace: true });
    } catch (error) {
      console.warn('Logout fallback lokal:', error);
      localStorage.removeItem('ownerAuth');
      setIsAuthorized(false);
      navigate('/login', { replace: true });
    } finally {
      setIsLoggingOut(false);
    }
  };

  // Hitung ringkasan angka metrik
  const varianAktifCount = daftarVarian.length;
  const totalStokFisik = daftarVarian.reduce((acc, v) => acc + Number(v.fisik || 0), 0);
  const totalStokTersedia = daftarVarian.reduce((acc, v) => acc + Number(v.tersedia || 0), 0);

  // Evaluasi varian dengan stok menipis (stok tersedia < batas minimum)
  const varianMenipis = daftarVarian.filter(
    (v) => Number(v.tersedia || 0) < Number(v.minimum || 15)
  );

  // Jangan tampilkan dashboard sebelum sesi terverifikasi
  if (isChecking) {
    return (
      <div className="login-page">
        <div className="login-card">
          <div className="login-logo"><img src="/images/logo-putra-jaya.png" alt="Logo Putra Jaya" className="brand-logo-img" /></div>
          <h1 className="login-title">Memeriksa akses Owner</h1>
          <p className="login-subtitle">
            Memuat halaman...
          </p>
        </div>
      </div>
    );
  }

  // Jika verifikasi gagal, data Admin tetap disembunyikan
  if (!isAuthorized) {
    return (
      <div className="login-page">
        <div className="login-card">
          <div className="login-logo"><img src="/images/logo-putra-jaya.png" alt="Logo Putra Jaya" className="brand-logo-img" /></div>
          <h1 className="login-title">Akses belum tersedia</h1>
          <p className="login-subtitle">
            {errorMessage || 'Sesi Owner tidak valid.'}
          </p>
          <button
            type="button"
            className="btn-submit-login"
            onClick={() => window.location.reload()}
          >
            Coba lagi
          </button>
          <Link to="/login" className="btn-back-home">
            Kembali ke login
          </Link>
        </div>
      </div>
    );
  }

  return (
    <div className="admin-layout">
      {/* Sidebar Kiri Sesuai Figma */}
      <AdminSidebar
        activeMenu="ringkasan"
        newOrdersCount={pesananBaru.length}
        onLogout={handleLogout}
        isLoggingOut={isLoggingOut}
      />

      {/* Konten Utama Kanan */}
      <main className="admin-main">
        {errorMessage && (
          <div className="login-error-alert" role="alert">
            {errorMessage}
          </div>
        )}

        {/* Toast Notifikasi Realtime Pesanan Baru (PPL-22) */}
        {toastNotifikasi && (
          <div
            style={{
              position: 'fixed',
              top: '1.5rem',
              right: '1.5rem',
              zIndex: 9999,
              backgroundColor: '#FFFFFF',
              border: '2px solid #F59E0B',
              borderRadius: '12px',
              padding: '1rem 1.25rem',
              boxShadow: '0 8px 24px rgba(67, 40, 28, 0.15)',
              display: 'flex',
              alignItems: 'center',
              gap: '1rem',
              maxWidth: '420px'
            }}
          >
            <div
              style={{
                width: '36px',
                height: '36px',
                borderRadius: '50%',
                backgroundColor: '#FEF3C7',
                color: '#B45309',
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'center',
                flexShrink: 0
              }}
            >
              <Bell size={18} />
            </div>
            <div style={{ flex: 1, minWidth: 0 }}>
              <div style={{ fontWeight: 700, fontSize: '0.9rem', color: '#43281C' }}>
                Pesanan Baru Masuk!
              </div>
              <div style={{ fontSize: '0.8rem', color: '#6B5E55', marginTop: '0.15rem' }}>
                {toastNotifikasi.pesan}
              </div>
            </div>
            <button
              type="button"
              onClick={() => {
                navigate('/admin/pesanan');
                setToastNotifikasi(null);
              }}
              style={{
                backgroundColor: '#43281C',
                color: '#FFFFFF',
                border: 'none',
                borderRadius: '6px',
                padding: '0.45rem 0.75rem',
                fontSize: '0.8rem',
                fontWeight: 700,
                cursor: 'pointer',
                flexShrink: 0
              }}
            >
              Buka
            </button>
            <button
              type="button"
              onClick={() => setToastNotifikasi(null)}
              style={{
                background: 'none',
                border: 'none',
                color: '#8E7D73',
                cursor: 'pointer',
                padding: '0.2rem',
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'center'
              }}
            >
              <X size={16} />
            </button>
          </div>
        )}

        {/* Breadcrumb Navigasi */}
        <div className="admin-breadcrumb">
          Dashboard Owner / Dashboard Admin
        </div>

        {/* Header Dashboard Admin */}
        <div className="admin-header">
          <h1 className="admin-page-title">Dashboard Admin</h1>
          <p className="admin-page-subtitle">
            Pantau pesanan baru dan status stok varian secara langsung.
          </p>
        </div>

        {/* Baris 1: 3 Kolom Metrik Utama */}
        <div
          className="rpj-grid-3"
          style={{
            marginBottom: '1.5rem'
          }}
        >
          {/* Kolom 1: Varian aktif */}
          <div className="metric-card" style={{ margin: 0, boxSizing: 'border-box' }}>
            <div className="metric-label">Varian aktif</div>
            <div className="metric-number">{varianAktifCount}</div>
          </div>

          {/* Kolom 2: Stok tersedia */}
          <div className="metric-card" style={{ margin: 0, boxSizing: 'border-box' }}>
            <div className="metric-label">Stok tersedia</div>
            <div className="metric-number">{totalStokTersedia}</div>
          </div>

          {/* Kolom 3: Pesanan baru */}
          <div className="metric-card" style={{ margin: 0, boxSizing: 'border-box' }}>
            <div className="metric-label">Pesanan baru</div>
            <div className="metric-number">{pesananBaru.length}</div>
          </div>
        </div>

        {/* Baris 2: Grafik Donut Komposisi Stok + Notifikasi Pesanan Baru */}
        <div
          className="rpj-grid-sidebar"
          style={{
            gap: '1.5rem',
            marginBottom: '2rem',
            alignItems: 'stretch'
          }}
        >
          {/* Kiri: Donut Chart & Progress Bar Stok per Varian */}
          <div
            className="admin-chart-card"
            style={{
              backgroundColor: '#FFFFFF',
              border: '1px solid #ECE4D9',
              borderRadius: '16px',
              padding: '1.5rem 1.75rem',
              boxShadow: '0 1px 4px rgba(67, 40, 28, 0.03)',
              display: 'flex',
              flexDirection: 'column',
              justifyContent: 'space-between'
            }}
          >
            <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '1.25rem' }}>
              <div>
                <h3 style={{ margin: 0, fontSize: '1.05rem', fontWeight: 700, color: '#43281C' }}>
                  Komposisi Stok per Varian
                </h3>
                <p style={{ margin: '0.2rem 0 0', fontSize: '0.825rem', color: '#8E7D73' }}>
                  Distribusi stok tersedia dan batas minimum tiap varian
                </p>
              </div>
              <button
                type="button"
                onClick={() => navigate('/admin/stok')}
                style={{
                  backgroundColor: '#FAF5EE',
                  color: '#43281C',
                  border: '1px solid #E4DBD0',
                  borderRadius: '8px',
                  padding: '0.4rem 0.85rem',
                  fontSize: '0.8rem',
                  fontWeight: 600,
                  cursor: 'pointer'
                }}
              >
                Kelola Stok
              </button>
            </div>

            {(() => {
              const palette = ['#43281C', '#9C6644', '#D97706', '#B08968', '#7F5539'];
              const total = daftarVarian.reduce((acc, item) => acc + Math.max(0, Number(item.tersedia) || 0), 0);
              const radius = 64;
              const circumference = 2 * Math.PI * radius;
              let accumulated = 0;

              return (
                <div style={{ display: 'flex', alignItems: 'center', gap: '2rem', flexWrap: 'wrap' }}>
                  {/* SVG Donut Chart */}
                  <div style={{ position: 'relative', width: '168px', height: '168px', flexShrink: 0, margin: '0 auto' }}>
                    <svg width="168" height="168" viewBox="0 0 168 168" style={{ transform: 'rotate(-90deg)' }}>
                      <circle
                        cx="84"
                        cy="84"
                        r={radius}
                        fill="none"
                        stroke="#F3EDE4"
                        strokeWidth="22"
                      />
                      {total > 0 && daftarVarian.map((item, idx) => {
                        const val = Math.max(0, Number(item.tersedia) || 0);
                        if (val === 0) return null;
                        const segLength = (val / total) * circumference;
                        const dashOffset = -accumulated;
                        accumulated += segLength;
                        return (
                          <circle
                            key={item.id || item.nama}
                            cx="84"
                            cy="84"
                            r={radius}
                            fill="none"
                            stroke={palette[idx % palette.length]}
                            strokeWidth="22"
                            strokeDasharray={`${segLength} ${circumference - segLength}`}
                            strokeDashoffset={dashOffset}
                            strokeLinecap="butt"
                          />
                        );
                      })}
                    </svg>
                    <div
                      style={{
                        position: 'absolute',
                        inset: 0,
                        display: 'flex',
                        flexDirection: 'column',
                        alignItems: 'center',
                        justifyContent: 'center',
                        pointerEvents: 'none'
                      }}
                    >
                      <span style={{ fontSize: '1.65rem', fontWeight: 800, color: '#43281C', lineHeight: 1.1 }}>
                        {total}
                      </span>
                      <span style={{ fontSize: '0.725rem', fontWeight: 600, color: '#8E7D73', marginTop: '0.15rem' }}>
                        Total Bungkus
                      </span>
                    </div>
                  </div>

                  {/* Rincian Bar per Varian */}
                  <div style={{ flex: 1, minWidth: '220px', display: 'flex', flexDirection: 'column', gap: '0.85rem' }}>
                    {daftarVarian.map((item, idx) => {
                      const val = Math.max(0, Number(item.tersedia) || 0);
                      const minVal = Number(item.minimum) || 15;
                      const pct = total > 0 ? Math.round((val / total) * 100) : 0;
                      const isLow = val <= minVal;
                      const color = palette[idx % palette.length];
                      return (
                        <div key={item.id || item.nama}>
                          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', fontSize: '0.85rem', marginBottom: '0.3rem' }}>
                            <span style={{ display: 'inline-flex', alignItems: 'center', gap: '0.5rem', fontWeight: 600, color: '#43281C' }}>
                              <span style={{ width: '10px', height: '10px', borderRadius: '50%', backgroundColor: color, display: 'inline-block' }} />
                              {item.nama}
                            </span>
                            <span style={{ fontSize: '0.8rem', fontWeight: 700, color: isLow ? '#B45309' : '#5C5046' }}>
                              {val} bks ({pct}%) {isLow ? '• Menipis' : ''}
                            </span>
                          </div>
                          <div style={{ width: '100%', height: '8px', backgroundColor: '#F3EDE4', borderRadius: '9999px', overflow: 'hidden' }}>
                            <div
                              style={{
                                width: `${Math.max(4, pct)}%`,
                                height: '100%',
                                backgroundColor: isLow ? '#D97706' : color,
                                borderRadius: '9999px',
                                transition: 'width 0.35s ease'
                              }}
                            />
                          </div>
                        </div>
                      );
                    })}
                  </div>
                </div>
              );
            })()}
          </div>

          {/* Kanan: Komponen Notifikasi Pesanan Baru */}
          <div
            className="admin-chart-card"
            style={{
              backgroundColor: '#FFFFFF',
              border: '1px solid #ECE4D9',
              borderRadius: '16px',
              padding: '1.5rem',
              boxShadow: '0 1px 4px rgba(67, 40, 28, 0.03)',
              boxSizing: 'border-box',
              display: 'flex',
              flexDirection: 'column',
              justifyContent: 'space-between'
            }}
          >
              {/* Header Notifikasi */}
              <div
                style={{
                  display: 'flex',
                  justifyContent: 'space-between',
                  alignItems: 'center',
                  marginBottom: '1.25rem'
                }}
              >
                <h3
                  style={{
                    margin: 0,
                    fontSize: '1.05rem',
                    fontWeight: 700,
                    color: '#43281C'
                  }}
                >
                  Notifikasi pesanan baru
                </h3>
                <span
                  style={{
                    backgroundColor: '#FDE2B8',
                    color: '#78350F',
                    padding: '0.25rem 0.75rem',
                    borderRadius: '9999px',
                    fontSize: '0.8rem',
                    fontWeight: 700
                  }}
                >
                  {pesananBaru.length} Baru
                </span>
              </div>

              {/* Rincian Pesanan Baru */}
              <div style={{ display: 'flex', flexDirection: 'column', gap: '0.75rem', marginBottom: '1.5rem' }}>
                {pesananBaru.length === 0 ? (
                  <div style={{ fontSize: '0.85rem', color: '#8E7D73', fontStyle: 'italic' }}>
                    Belum ada pesanan baru.
                  </div>
                ) : (
                  pesananBaru.slice(0, 5).map((order) => (
                    <div
                      key={order.nomor_pesanan}
                      onClick={() => navigate('/admin/pesanan')}
                      style={{
                        fontSize: '0.875rem',
                        color: '#5C5046',
                        cursor: 'pointer',
                        lineHeight: 1.5,
                        transition: 'color 0.15s'
                      }}
                      onMouseEnter={(e) => (e.currentTarget.style.color = '#43281C')}
                      onMouseLeave={(e) => (e.currentTarget.style.color = '#5C5046')}
                    >
                      {order.nomor_pesanan} — {order.metode}
                    </div>
                  ))
                )}
              </div>

              {/* Tombol Lihat Pesanan Sesuai Figma */}
              <button
                type="button"
                onClick={() => navigate('/admin/pesanan')}
                style={{
                  width: '100%',
                  backgroundColor: '#43281C',
                  color: '#FFFFFF',
                  border: 'none',
                  borderRadius: '10px',
                  padding: '0.85rem',
                  fontWeight: 700,
                  fontSize: '0.925rem',
                  cursor: 'pointer',
                  textAlign: 'center',
                  transition: 'background-color 0.2s',
                  boxShadow: '0 2px 6px rgba(67, 40, 28, 0.12)'
                }}
                onMouseEnter={(e) => (e.target.style.backgroundColor = '#2F1B12')}
                onMouseLeave={(e) => (e.target.style.backgroundColor = '#43281C')}
              >
                Lihat Pesanan
              </button>
          </div>
        </div>

        {/* Banner Peringatan Stok Menipis (PPL-05) Sesuai Figma */}
        {varianMenipis.length > 0 && (
          <div className="stock-warning-banner">
            <div className="stock-warning-left">
              <div className="stock-warning-icon">!</div>
              <div>
                <div className="stock-warning-title">
                  Perhatian: {varianMenipis.length} varian stok menipis
                </div>
                <div className="stock-warning-desc-primary">
                  {varianMenipis
                    .map(
                      (v) =>
                        `${v.nama}: tersedia ${v.tersedia} bungkus, batas minimum ${v.minimum || 15} bungkus.`
                    )
                    .join(' • ')}
                </div>
                <div className="stock-warning-desc-sub">
                  Periksa persediaan sebelum menerima pesanan.
                </div>
              </div>
            </div>

            <button
              type="button"
              className="btn-warning-action"
              onClick={() => navigate('/admin/stok')}
            >
              Lihat data stok
            </button>
          </div>
        )}

        {/* Bagian Ringkasan Stok Per Varian Sesuai Figma */}
        <section className="stock-summary-section">
          <div className="stock-summary-header">
            <h2 className="stock-summary-title">Ringkasan stok per varian</h2>
            <p className="stock-summary-subtitle">
              Status mengikuti stok tersedia dan batas minimum yang diatur Owner.
            </p>
          </div>

          <div className="stock-summary-card">
            <div className="table-responsive">
              <table className="stock-summary-table">
                <thead>
                  <tr>
                    <th style={{ textAlign: 'left', width: '30%' }}>Varian</th>
                    <th style={{ textAlign: 'center', width: '14%' }}>Stok fisik</th>
                    <th style={{ textAlign: 'center', width: '14%' }}>Reservasi</th>
                    <th style={{ textAlign: 'center', width: '14%' }}>Tersedia</th>
                    <th style={{ textAlign: 'center', width: '14%' }}>Minimum</th>
                    <th style={{ textAlign: 'center', width: '14%' }}>Status</th>
                  </tr>
                </thead>
                <tbody>
                  {daftarVarian.map((item) => {
                    const isMenipis = Number(item.tersedia || 0) < Number(item.minimum || 15);
                    return (
                      <tr key={item.id}>
                        <td style={{ fontWeight: 700 }}>{item.nama}</td>
                        <td style={{ textAlign: 'center' }}>{item.fisik}</td>
                        <td style={{ textAlign: 'center' }}>{item.reservasi}</td>
                        <td
                          style={{ textAlign: 'center' }}
                          className={isMenipis ? 'stock-num-highlight-low' : ''}
                        >
                          {item.tersedia}
                        </td>
                        <td style={{ textAlign: 'center' }}>{item.minimum || 15}</td>
                        <td style={{ textAlign: 'center' }}>
                          {isMenipis ? (
                            <span className="badge-status-menipis">Menipis</span>
                          ) : (
                            <span className="badge-status-normal">Normal</span>
                          )}
                        </td>
                      </tr>
                    );
                  })}
                </tbody>
              </table>
            </div>
          </div>
        </section>

        {/* Bagian Varian Produk Sesuai Figma */}
        <section>
          <div className="products-section-header">
            <div>
              <h2 className="section-h3">Varian produk</h2>
              <p
                style={{
                  fontSize: '0.875rem',
                  color: '#8E7D73',
                  marginTop: '0.2rem'
                }}
              >
                Informasi produk yang dikelola Owner.
              </p>
            </div>
            <span
              className="link-all"
              style={{ cursor: 'pointer', fontWeight: 700 }}
              onClick={() => navigate('/admin/produk')}
            >
              Lihat semua
            </span>
          </div>

          <div className="products-grid">
            {daftarVarian.map((p) => {
              const isMenipis = Number(p.tersedia || 0) < Number(p.minimum || 15);
              return (
                <div key={p.id} className="product-card-vertical">
                  <img
                    src={p.gambar}
                    alt={p.nama}
                    className="product-card-thumb"
                    onError={(e) => {
                      if (p.gambarCadangan && e.currentTarget.src !== p.gambarCadangan) {
                        e.currentTarget.src = p.gambarCadangan;
                      }
                    }}
                  />
                  <div className="product-card-details">
                    <div className="product-card-title">{p.varian}</div>
                    <div className="product-card-weight">{p.berat}</div>
                    <div className="product-card-price">{p.harga}</div>
                    <div className="product-card-stock-label">Stok tersedia</div>
                    <div
                      className={`product-card-stock-val ${
                        isMenipis ? 'low' : 'safe'
                      }`}
                    >
                      {p.tersedia} bungkus
                    </div>
                    {isMenipis && (
                      <div className="product-card-badge-low">
                        Stok menipis
                      </div>
                    )}
                  </div>
                </div>
              );
            })}
          </div>
        </section>
      </main>
    </div>
  );
}
