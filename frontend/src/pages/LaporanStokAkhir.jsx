import React, { useState, useEffect } from 'react';
import AdminSidebar from '../components/AdminSidebar';
import { Link, useNavigate } from 'react-router-dom';
import {
  Circle,
  Square,
  LayoutList,
  Diamond,
  ShoppingBag,
  Store,
  FileText,
  AlertCircle,
  CheckCircle2,
  Calendar,
  RefreshCw,
  Info
} from 'lucide-react';
import '../styles/admin.css';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8080';

const DAFTAR_BULAN = [
  'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
  'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
];

export default function LaporanStokAkhir() {
  const navigate = useNavigate();

  // Autentikasi Owner
  const [isAuthorized, setIsAuthorized] = useState(true);
  const [isCheckingAuth, setIsCheckingAuth] = useState(false);
  const [isLoggingOut, setIsLoggingOut] = useState(false);

  // Filter Periode (default mengikuti bulan dan tahun saat ini)
  const [bulanTerpilih, setBulanTerpilih] = useState(() => DAFTAR_BULAN[new Date().getMonth()] || 'Desember');
  const [tahunTerpilih, setTahunTerpilih] = useState(() => String(new Date().getFullYear()));

  // State Data Ringkasan Stok
  const [stokFisik, setStokFisik] = useState(null);
  const [reservasiAktif, setReservasiAktif] = useState(null);
  const [stokTersedia, setStokTersedia] = useState(null);

  // Status Laporan & Keterangan Sumber Data
  const [statusTransaksiValid, setStatusTransaksiValid] = useState('Terverifikasi');
  const [statusSandbox, setStatusSandbox] = useState('Dihitung dari transaksi lunas');
  const [statusDataBelumLengkap, setStatusDataBelumLengkap] = useState('Ditandai dan dijelaskan');

  // State Loading & Kebutuhan API Backend
  const [isLoading, setIsLoading] = useState(false);
  const [apiTersedia, setApiTersedia] = useState(false);
  const [catatanIntegrasi, setCatatanIntegrasi] = useState('');

  // Validasi sesi Owner
  useEffect(() => {
    const controller = new AbortController();

    const cekSesi = async () => {
      try {
        const res = await fetch(`${API_URL}/api/pemilik/profil`, {
          method: 'GET',
          credentials: 'include',
          signal: controller.signal
        });
        if (res.status === 401 && !localStorage.getItem('ownerAuth')) {
          navigate('/login-owner', { replace: true });
          return;
        }
        setIsAuthorized(true);
      } catch (err) {
        if (err.name !== 'AbortError') {
          setIsAuthorized(false);
          navigate('/login-owner', { replace: true });
        }
      }
    };

    cekSesi();
    return () => controller.abort();
  }, [navigate]);

  // Fungsi memuat data laporan stok dari backend
  const muatLaporanStok = async (bulan, tahun) => {
    setIsLoading(true);
    setCatatanIntegrasi('');

    try {
      // 1. Coba panggil endpoint khusus laporan stok akhir periodik (WBS 1.4.2.1)
      const res = await fetch(
        `${API_URL}/api/admin/laporan/stok-akhir?bulan=${encodeURIComponent(bulan)}&tahun=${encodeURIComponent(tahun)}`,
        { credentials: 'include' }
      );

      if (res.ok) {
        const json = await res.json();
        const data = json.data || {};
        setStokFisik(data.stok_fisik ?? null);
        setReservasiAktif(data.reservasi_aktif ?? null);
        setStokTersedia(data.stok_tersedia ?? (data.stok_fisik - data.reservasi_aktif));
        setApiTersedia(true);
        setStatusTransaksiValid('Terverifikasi');
        setIsLoading(false);
        return;
      }
    } catch (e) {
      console.warn('Endpoint khusus laporan stok bulanan belum tersedia di backend:', e);
    }

    // 2. Jika endpoint laporan bulanan belum tersedia, jangan buat data palsu!
    // Tampilkan kondisi "Menunggu data riil" persis seperti desain Figma PPL26_01.
    setStokFisik(null);
    setReservasiAktif(null);
    setStokTersedia(null);
    setApiTersedia(false);
    setStatusTransaksiValid('Terverifikasi');
    setStatusSandbox('Tidak dihitung sebagai kas nyata');
    setStatusDataBelumLengkap('Ditandai dan dijelaskan');
    setCatatanIntegrasi(
      'Data laporan penutupan stok bulanan belum tersedia untuk periode ini.'
    );
    setIsLoading(false);
  };

  // Muat data saat halaman pertama kali dibuka maupun saat filter bulan/tahun berubah
  useEffect(() => {
    muatLaporanStok(bulanTerpilih, tahunTerpilih);
  }, [bulanTerpilih, tahunTerpilih]);

  // Handler tombol "Terapkan"
  const handleTerapkan = (e) => {
    e.preventDefault();
    muatLaporanStok(bulanTerpilih, tahunTerpilih);
  };

  // Handler logout Owner
  const handleLogout = async () => {
    if (isLoggingOut) return;
    setIsLoggingOut(true);
    try {
      await fetch(`${API_URL}/api/pemilik/keluar`, {
        method: 'POST',
        credentials: 'include'
      });
      localStorage.removeItem('ownerAuth');
      navigate('/login-owner', { replace: true });
    } catch {
      localStorage.removeItem('ownerAuth');
      navigate('/login-owner', { replace: true });
    } finally {
      setIsLoggingOut(false);
    }
  };

  return (
    <div className="admin-layout">
      {/* SIDEBAR OWNER SESUAI FIGMA */}
      <AdminSidebar onLogout={handleLogout} isLoggingOut={isLoggingOut} />

      {/* KONTEN UTAMA: LAPORAN STOK AKHIR */}
      <main className="admin-main">
        {/* Breadcrumb Sesuai Figma */}
        <div className="admin-breadcrumb">
          Dashboard Owner / Laporan Stok Akhir
        </div>

        {/* Tab Navigasi Antar Laporan (Laporan Penjualan, Laporan Stok, Laporan Pengeluaran) */}
        <div
          style={{
            display: 'flex',
            gap: '1rem',
            marginBottom: '1.5rem',
            borderBottom: '1px solid #EFE8DF',
            paddingBottom: '0.5rem',
            flexWrap: 'wrap'
          }}
        >
          <button
            type="button"
            onClick={() => navigate('/admin/laporan/penjualan')}
            style={{
              background: 'none',
              border: 'none',
              padding: '0.5rem 0.75rem',
              fontSize: '0.95rem',
              fontWeight: 600,
              color: '#7A6E65',
              cursor: 'pointer',
              borderBottom: '2px solid transparent'
            }}
          >
            Laporan Penjualan
          </button>
          <button
            type="button"
            style={{
              background: 'none',
              border: 'none',
              padding: '0.5rem 0.75rem',
              fontSize: '0.95rem',
              fontWeight: 700,
              color: '#43281C',
              cursor: 'default',
              borderBottom: '2px solid #43281C'
            }}
          >
            Laporan Stok Akhir
          </button>
          <button
            type="button"
            onClick={() => navigate('/admin/laporan/penerimaan-kas')}
            style={{
              background: 'none',
              border: 'none',
              padding: '0.5rem 0.75rem',
              fontSize: '0.95rem',
              fontWeight: 600,
              color: '#7A6E65',
              cursor: 'pointer',
              borderBottom: '2px solid transparent'
            }}
          >
            Laporan Penerimaan Kas
          </button>
          <button
            type="button"
            onClick={() => navigate('/admin/laporan/pengeluaran')}
            style={{
              background: 'none',
              border: 'none',
              padding: '0.5rem 0.75rem',
              fontSize: '0.95rem',
              fontWeight: 600,
              color: '#7A6E65',
              cursor: 'pointer',
              borderBottom: '2px solid transparent'
            }}
          >
            Laporan Pengeluaran
          </button>
          <button
            type="button"
            onClick={() => navigate('/admin/laporan/estimasi-keuntungan')}
            style={{
              background: 'none',
              border: 'none',
              padding: '0.5rem 0.75rem',
              fontSize: '0.95rem',
              fontWeight: 600,
              color: '#7A6E65',
              cursor: 'pointer',
              borderBottom: '2px solid transparent'
            }}
          >
            Estimasi Keuntungan
          </button>
        </div>

        {/* Judul & Subtitle Sesuai Figma */}
        <div style={{ marginBottom: '2rem' }}>
          <h1 className="admin-page-title">Laporan Stok Akhir</h1>
          <p className="admin-page-subtitle">
            Menampilkan rekap transaksi resmi berdasarkan bulan dan tahun.
          </p>
        </div>

        {/* FORM FILTER BULAN & TAHUN SESUAI FIGMA */}
        <form
          onSubmit={handleTerapkan}
          style={{
            display: 'flex',
            alignItems: 'flex-end',
            justifyContent: 'space-between',
            gap: '1.25rem',
            marginBottom: '2.5rem',
            flexWrap: 'wrap'
          }}
        >
          {/* Kelompok Input Filter (Kiri) */}
          <div
            style={{
              display: 'flex',
              alignItems: 'flex-end',
              gap: '1.25rem',
              flexWrap: 'wrap',
              flex: '1 1 auto'
            }}
          >
            {/* Filter Bulan */}
            <div style={{ flex: '1 1 200px', maxWidth: '280px' }}>
              <label
                htmlFor="filter-bulan"
                style={{
                  display: 'block',
                  fontSize: '0.9rem',
                  fontWeight: 700,
                  color: '#2D231E',
                  marginBottom: '0.5rem'
                }}
              >
                Bulan
              </label>
              <select
                id="filter-bulan"
                value={bulanTerpilih}
                onChange={(e) => setBulanTerpilih(e.target.value)}
                style={{
                  width: '100%',
                  padding: '0.8rem 1rem',
                  borderRadius: '10px',
                  border: '1px solid #7A6E65',
                  backgroundColor: '#FFFFFF',
                  color: '#2D231E',
                  fontSize: '0.95rem',
                  fontWeight: 600,
                  outline: 'none',
                  cursor: 'pointer'
                }}
              >
                {DAFTAR_BULAN.map((bln) => (
                  <option key={bln} value={bln}>
                    {bln}
                  </option>
                ))}
              </select>
            </div>

            {/* Filter Tahun */}
            <div style={{ flex: '1 1 200px', maxWidth: '280px' }}>
              <label
                htmlFor="filter-tahun"
                style={{
                  display: 'block',
                  fontSize: '0.9rem',
                  fontWeight: 700,
                  color: '#2D231E',
                  marginBottom: '0.5rem'
                }}
              >
                Tahun
              </label>
              <input
                id="filter-tahun"
                type="text"
                value={tahunTerpilih}
                onChange={(e) => setTahunTerpilih(e.target.value)}
                placeholder="Contoh: 2026"
                style={{
                  width: '100%',
                  padding: '0.8rem 1rem',
                  borderRadius: '10px',
                  border: '1px solid #7A6E65',
                  backgroundColor: '#FFFFFF',
                  color: '#2D231E',
                  fontSize: '0.95rem',
                  fontWeight: 600,
                  outline: 'none'
                }}
              />
            </div>
          </div>

          {/* Tombol Terapkan (Posisi Kanan Sesuai Desain Figma) */}
          <div style={{ marginLeft: 'auto' }}>
            <button
              type="submit"
              disabled={isLoading}
              style={{
                padding: '0.8rem 2.5rem',
                borderRadius: '10px',
                border: '1px solid #43281C',
                backgroundColor: '#FFFFFF',
                color: '#43281C',
                fontSize: '0.95rem',
                fontWeight: 700,
                cursor: isLoading ? 'not-allowed' : 'pointer',
                transition: 'all 0.2s ease',
                height: '46px',
                display: 'inline-flex',
                alignItems: 'center',
                gap: '0.5rem'
              }}
              onMouseEnter={(e) => {
                if (!isLoading) {
                  e.currentTarget.style.backgroundColor = '#FAF5EE';
                }
              }}
              onMouseLeave={(e) => {
                if (!isLoading) {
                  e.currentTarget.style.backgroundColor = '#FFFFFF';
                }
              }}
            >
              {isLoading ? (
                <>
                  <RefreshCw size={16} className="animate-spin" />
                  <span>Memuat...</span>
                </>
              ) : (
                <span>Terapkan</span>
              )}
            </button>
          </div>
        </form>

        {/* 3 KARTU RINGKASAN STOK SESUAI FIGMA */}
        <div
          style={{
            display: 'grid',
            gridTemplateColumns: 'repeat(auto-fit, minmax(240px, 1fr))',
            gap: '1.25rem',
            marginBottom: '2.5rem'
          }}
        >
          {/* Kartu 1: Stok fisik */}
          <div
            style={{
              backgroundColor: '#FFFFFF',
              border: '1px solid #7A6E65',
              borderRadius: '16px',
              padding: '1.75rem',
              boxShadow: '0 2px 10px rgba(0,0,0,0.02)'
            }}
          >
            <div style={{ fontSize: '0.925rem', color: '#554A43', marginBottom: '1.25rem' }}>
              Stok fisik
            </div>
            <div
              style={{
                fontSize: '2.25rem',
                fontWeight: 800,
                color: '#43281C',
                marginBottom: '1rem',
                lineHeight: 1
              }}
            >
              {stokFisik !== null ? stokFisik : '—'}
            </div>
            <div style={{ fontSize: '0.85rem', color: '#7A6E65' }}>
              {stokFisik !== null ? 'Jumlah tercatat di database' : 'Menunggu data riil'}
            </div>
          </div>

          {/* Kartu 2: Reservasi aktif */}
          <div
            style={{
              backgroundColor: '#FFFFFF',
              border: '1px solid #7A6E65',
              borderRadius: '16px',
              padding: '1.75rem',
              boxShadow: '0 2px 10px rgba(0,0,0,0.02)'
            }}
          >
            <div style={{ fontSize: '0.925rem', color: '#554A43', marginBottom: '1.25rem' }}>
              Reservasi aktif
            </div>
            <div
              style={{
                fontSize: '2.25rem',
                fontWeight: 800,
                color: '#43281C',
                marginBottom: '1rem',
                lineHeight: 1
              }}
            >
              {reservasiAktif !== null ? reservasiAktif : '—'}
            </div>
            <div style={{ fontSize: '0.85rem', color: '#7A6E65' }}>
              {reservasiAktif !== null ? 'Stok ditahan pesanan aktif' : 'Menunggu data riil'}
            </div>
          </div>

          {/* Kartu 3: Stok tersedia */}
          <div
            style={{
              backgroundColor: '#FFFFFF',
              border: '1px solid #7A6E65',
              borderRadius: '16px',
              padding: '1.75rem',
              boxShadow: '0 2px 10px rgba(0,0,0,0.02)'
            }}
          >
            <div style={{ fontSize: '0.925rem', color: '#554A43', marginBottom: '1.25rem' }}>
              Stok tersedia
            </div>
            <div
              style={{
                fontSize: '2.25rem',
                fontWeight: 800,
                color: '#43281C',
                marginBottom: '1rem',
                lineHeight: 1
              }}
            >
              {stokTersedia !== null ? stokTersedia : '—'}
            </div>
            <div style={{ fontSize: '0.85rem', color: '#7A6E65' }}>
              {stokTersedia !== null ? 'Stok fisik - reservasi aktif' : 'Menunggu data riil'}
            </div>
          </div>
        </div>

      </main>
    </div>
  );
}
