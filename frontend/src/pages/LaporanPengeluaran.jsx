import React, { useState, useEffect } from 'react';
import AdminSidebar from '../components/AdminSidebar';
import { useNavigate, Link } from 'react-router-dom';
import {
  Package,
  Layers,
  ShoppingBag,
  DollarSign,
  TrendingDown,
  RefreshCw,
  LogOut,
  FileText,
  AlertCircle
} from 'lucide-react';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8080';

const DAFTAR_BULAN = [
  'Januari',
  'Februari',
  'Maret',
  'April',
  'Mei',
  'Juni',
  'Juli',
  'Agustus',
  'September',
  'Oktober',
  'November',
  'Desember'
];

export default function LaporanPengeluaran() {
  const navigate = useNavigate();

  // Autentikasi Owner
  const [isAuthorized, setIsAuthorized] = useState(true);
  const [isCheckingAuth, setIsCheckingAuth] = useState(false);
  const [isLoggingOut, setIsLoggingOut] = useState(false);

  // Filter Periode (default mengikuti bulan dan tahun saat ini)
  const [bulanTerpilih, setBulanTerpilih] = useState(() => DAFTAR_BULAN[new Date().getMonth()] || 'Desember');
  const [tahunTerpilih, setTahunTerpilih] = useState(() => String(new Date().getFullYear()));

  // State Data 3 Kartu Pengeluaran Sesuai Figma
  // 1. Operasional
  // 2. Belanja persediaan
  // 3. Biaya lain
  const [operasional, setOperasional] = useState(null);
  const [belanjaPersediaan, setBelanjaPersediaan] = useState(null);
  const [biayaLain, setBiayaLain] = useState(null);

  // Status Laporan & Keterangan Sumber Data Sesuai Figma
  const [statusTransaksiValid, setStatusTransaksiValid] = useState('Terverifikasi');
  const [statusSandbox, setStatusSandbox] = useState('Tidak dihitung sebagai kas nyata');
  const [statusDataBelumLengkap, setStatusDataBelumLengkap] = useState('Ditandai dan dijelaskan');

  // State Loading & Error
  const [isLoading, setIsLoading] = useState(false);
  const [errorMessage, setErrorMessage] = useState('');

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

  // Fungsi memuat data laporan pengeluaran dari backend
  const muatLaporanPengeluaran = async (bulan, tahun) => {
    setIsLoading(true);
    setErrorMessage('');

    try {
      // Panggil endpoint laporan pengeluaran berkala jika tersedia
      const res = await fetch(
        `${API_URL}/api/admin/laporan/pengeluaran?bulan=${encodeURIComponent(bulan)}&tahun=${encodeURIComponent(tahun)}`,
        { credentials: 'include' }
      );

      if (res.ok) {
        const json = await res.json();
        const data = json.data || {};

        // Format nilai mata uang jika berupa angka
        setOperasional(
          typeof data.operasional === 'number'
            ? `Rp${data.operasional.toLocaleString('id-ID')}`
            : (data.operasional ?? null)
        );
        setBelanjaPersediaan(
          typeof data.belanja_persediaan === 'number'
            ? `Rp${data.belanja_persediaan.toLocaleString('id-ID')}`
            : (data.belanja_persediaan ?? null)
        );
        setBiayaLain(
          typeof data.biaya_lain === 'number'
            ? `Rp${data.biaya_lain.toLocaleString('id-ID')}`
            : (data.biaya_lain ?? null)
        );

        setStatusTransaksiValid('Terverifikasi');
        setStatusSandbox('Dihitung sebagai pengeluaran nyata');
        setStatusDataBelumLengkap('Ditandai dan dijelaskan');
        setIsLoading(false);
        return;
      }
    } catch (e) {
      console.warn('Endpoint khusus laporan pengeluaran belum tersedia di backend:', e);
    }

    // Jika API belum tersedia atau terjadi error, tampilkan kondisi menunggu data riil persis desain Figma
    // JANGAN membuat data angka dummy atau data sandbox sebagai pengeluaran nyata!
    setOperasional(null);
    setBelanjaPersediaan(null);
    setBiayaLain(null);
    setStatusTransaksiValid('Terverifikasi');
    setStatusSandbox('Tidak dihitung sebagai kas nyata');
    setStatusDataBelumLengkap('Ditandai dan dijelaskan');
    setIsLoading(false);
  };

  // Muat data saat halaman pertama kali dibuka maupun saat filter bulan/tahun berubah
  useEffect(() => {
    muatLaporanPengeluaran(bulanTerpilih, tahunTerpilih);
  }, [bulanTerpilih, tahunTerpilih]);

  // Handler tombol "Terapkan"
  const handleTerapkan = (e) => {
    e.preventDefault();
    muatLaporanPengeluaran(bulanTerpilih, tahunTerpilih);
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

      {/* KONTEN UTAMA: LAPORAN PENGELUARAN */}
      <main className="admin-main">
        {/* Breadcrumb Sesuai Figma */}
        <div className="admin-breadcrumb">
          Dashboard Owner / Laporan Pengeluaran
        </div>

        {/* Tab Navigasi Antar Laporan (Laporan Penjualan, Laporan Stok Akhir, Laporan Pengeluaran) */}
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
            onClick={() => navigate('/admin/laporan/stok-akhir')}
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

        {/* Judul & Subtitle Sesuai Figma PPL28_01_Laporan_Pengeluaran__TAB */}
        <div style={{ marginBottom: '2rem' }}>
          <h1 className="admin-page-title">Laporan Pengeluaran</h1>
          <p className="admin-page-subtitle">
            Menampilkan rekap transaksi resmi berdasarkan bulan dan tahun.
          </p>
        </div>

        {/* Pesan Error Jika Ada */}
        {errorMessage && (
          <div
            style={{
              backgroundColor: '#FEE2E2',
              border: '1px solid #FCA5A5',
              borderRadius: '12px',
              padding: '1rem 1.25rem',
              marginBottom: '1.5rem',
              display: 'flex',
              alignItems: 'center',
              gap: '0.75rem',
              color: '#991B1B',
              fontSize: '0.9rem'
            }}
          >
            <AlertCircle size={18} />
            <span>{errorMessage}</span>
          </div>
        )}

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

        {/* 3 KARTU RINGKASAN PENGELUARAN SESUAI FIGMA */}
        <div
          style={{
            display: 'grid',
            gridTemplateColumns: 'repeat(auto-fit, minmax(240px, 1fr))',
            gap: '1.25rem',
            marginBottom: '2.5rem'
          }}
        >
          {/* Kartu 1: Operasional */}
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
              Operasional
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
              {operasional !== null ? operasional : '—'}
            </div>
            <div style={{ fontSize: '0.85rem', color: '#7A6E65' }}>
              {operasional !== null ? 'Total biaya operasional' : 'Menunggu data riil'}
            </div>
          </div>

          {/* Kartu 2: Belanja persediaan */}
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
              Belanja persediaan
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
              {belanjaPersediaan !== null ? belanjaPersediaan : '—'}
            </div>
            <div style={{ fontSize: '0.85rem', color: '#7A6E65' }}>
              {belanjaPersediaan !== null ? 'Total pembelian bahan baku' : 'Menunggu data riil'}
            </div>
          </div>

          {/* Kartu 3: Biaya lain */}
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
              Biaya lain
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
              {biayaLain !== null ? biayaLain : '—'}
            </div>
            <div style={{ fontSize: '0.85rem', color: '#7A6E65' }}>
              {biayaLain !== null ? 'Total biaya lainnya' : 'Menunggu data riil'}
            </div>
          </div>
        </div>

      </main>
    </div>
  );
}
