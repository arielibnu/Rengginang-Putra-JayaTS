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
  AlertCircle,
  Download,
  Printer,
  Info,
  CheckCircle2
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

export default function LaporanEstimasiKeuntungan() {
  const navigate = useNavigate();

  // Autentikasi Owner
  const [isAuthorized, setIsAuthorized] = useState(true);
  const [isCheckingAuth, setIsCheckingAuth] = useState(false);
  const [isLoggingOut, setIsLoggingOut] = useState(false);

  // Filter Periode Sesuai Mockup Figma PPL-29
  // Filter Periode (default mengikuti bulan dan tahun saat ini)
  const [bulanTerpilih, setBulanTerpilih] = useState(() => DAFTAR_BULAN[new Date().getMonth()] || 'Desember');
  const [tahunTerpilih, setTahunTerpilih] = useState(() => String(new Date().getFullYear()));

  // State Data 3 Kartu Ringkasan Sesuai Desain Figma:
  // 1. Penerimaan nyata
  // 2. Modal barang terjual (HPP)
  // 3. Biaya operasional
  const [penerimaanNyata, setPenerimaanNyata] = useState(null);
  const [modalBarangTerjual, setModalBarangTerjual] = useState(null);
  const [biayaOperasional, setBiayaOperasional] = useState(null);
  const [estimasiLabaBersih, setEstimasiLabaBersih] = useState(null);

  // Status Laporan & Keterangan Sumber Data Sesuai Figma
  const [statusTransaksiValid, setStatusTransaksiValid] = useState('Terverifikasi');
  const [statusSandbox, setStatusSandbox] = useState('Tidak dihitung sebagai kas nyata');
  const [statusDataBelumLengkap, setStatusDataBelumLengkap] = useState('Ditandai dan dijelaskan');

  // State Loading & Notifikasi
  const [isLoading, setIsLoading] = useState(false);
  const [errorMessage, setErrorMessage] = useState('');
  const [successMessage, setSuccessMessage] = useState('');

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

  // Fungsi memuat data laporan estimasi keuntungan dari backend
  const muatLaporanEstimasiKeuntungan = async (bulan, tahun) => {
    setIsLoading(true);
    setErrorMessage('');
    setSuccessMessage('');

    try {
      // Hubungi endpoint laporan estimasi keuntungan jika sudah diimplementasikan di backend
      const res = await fetch(
        `${API_URL}/api/admin/laporan/estimasi-keuntungan?bulan=${encodeURIComponent(bulan)}&tahun=${encodeURIComponent(tahun)}`,
        { credentials: 'include' }
      );

      if (res.status === 401 || res.status === 403) {
        setErrorMessage('Sesi login Owner sudah berakhir. Silakan login ulang sebagai Owner.');
      } else if (res.ok) {
        const json = await res.json();
        const data = json.data || {};

        // Format nilai mata uang jika berupa angka
        setPenerimaanNyata(
          typeof data.penerimaan_nyata === 'number'
            ? `Rp${data.penerimaan_nyata.toLocaleString('id-ID')}`
            : (data.penerimaan_nyata ?? null)
        );
        setModalBarangTerjual(
          typeof data.modal_barang_terjual === 'number'
            ? `Rp${data.modal_barang_terjual.toLocaleString('id-ID')}`
            : (data.modal_barang_terjual ?? null)
        );
        setBiayaOperasional(
          typeof data.biaya_operasional === 'number'
            ? `Rp${data.biaya_operasional.toLocaleString('id-ID')}`
            : (data.biaya_operasional ?? null)
        );
        setEstimasiLabaBersih(
          typeof data.estimasi_laba_bersih === 'number'
            ? `Rp${data.estimasi_laba_bersih.toLocaleString('id-ID')}`
            : (data.estimasi_laba_bersih ?? null)
        );

        setStatusTransaksiValid('Terverifikasi');
        setStatusSandbox('Dihitung sebagai pendapatan saat lunas');
        setStatusDataBelumLengkap('Ditandai dan dijelaskan');
        setIsLoading(false);
        return;
      }
    } catch (e) {
      console.warn('Endpoint khusus estimasi keuntungan belum tersedia di backend:', e);
    }

    // Jika API belum tersedia atau terjadi error, tampilkan kondisi menunggu data riil persis desain Figma
    // JANGAN membuat data angka dummy atau data sandbox sebagai laporan keuntungan nyata!
    setPenerimaanNyata(null);
    setModalBarangTerjual(null);
    setBiayaOperasional(null);
    setEstimasiLabaBersih(null);
    setStatusTransaksiValid('Terverifikasi');
    setStatusSandbox('Tidak dihitung sebagai kas nyata');
    setStatusDataBelumLengkap('Ditandai dan dijelaskan');
    setIsLoading(false);
  };

  // Muat data saat halaman pertama kali dibuka maupun saat filter bulan/tahun berubah
  useEffect(() => {
    muatLaporanEstimasiKeuntungan(bulanTerpilih, tahunTerpilih);
  }, [bulanTerpilih, tahunTerpilih]);

  // Handler tombol "Terapkan"
  const handleTerapkan = (e) => {
    e.preventDefault();
    muatLaporanEstimasiKeuntungan(bulanTerpilih, tahunTerpilih);
  };

  // Handler ekspor Excel (.xls berformat tabel rapi)
  const handleExportCSV = () => {
    const tglCetak = new Date().toLocaleDateString('id-ID', {
      day: '2-digit',
      month: 'long',
      year: 'numeric'
    });

    const htmlExcel = `
      <html xmlns:o="urn:schemas-microsoft-com:office:office"
            xmlns:x="urn:schemas-microsoft-com:office:excel"
            xmlns="http://www.w3.org/TR/REC-html40">
      <head>
        <meta charset="utf-8" />
        <style>
          body { font-family: Arial, sans-serif; color: #2D231E; }
          .title { font-size: 16pt; font-weight: bold; color: #43281C; }
          .subtitle { font-size: 11pt; color: #554A43; margin-bottom: 12px; }
          table { border-collapse: collapse; width: 100%; margin-top: 10px; }
          th { background-color: #43281C; color: #FFFFFF; font-weight: bold; padding: 10px; border: 1px solid #43281C; text-align: left; }
          td { padding: 9px 10px; border: 1px solid #D8C7B8; }
          .num { text-align: right; font-weight: bold; }
          .total-row td { background-color: #FAF5EE; font-weight: bold; border-top: 2px solid #43281C; font-size: 11pt; }
        </style>
      </head>
      <body>
        <div class="title">RENGGINANG PUTRA JAYA — LAPORAN ESTIMASI KEUNTUNGAN</div>
        <div class="subtitle">Periode: ${bulanTerpilih} ${tahunTerpilih} &nbsp;|&nbsp; Diekspor: ${tglCetak}</div>
        <table>
          <thead>
            <tr>
              <th>Komponen</th>
              <th>Nominal</th>
              <th>Keterangan</th>
            </tr>
          </thead>
          <tbody>
            <tr>
              <td>Total Pendapatan</td>
              <td class="num">${penerimaanNyata || 'Rp0'}</td>
              <td>Gabungan penjualan offline toko & pesanan online lunas (non-ongkir)</td>
            </tr>
            <tr>
              <td>Modal Barang Terjual (HPP)</td>
              <td class="num">${modalBarangTerjual || 'Rp0'}</td>
              <td>Estimasi modal pokok produksi rengginang terjual</td>
            </tr>
            <tr>
              <td>Biaya Operasional</td>
              <td class="num">${biayaOperasional || 'Rp0'}</td>
              <td>Total pengeluaran operasional usaha pada periode ini</td>
            </tr>
            <tr class="total-row">
              <td>Estimasi Laba Bersih Usaha</td>
              <td class="num">${estimasiLabaBersih || 'Rp0'}</td>
              <td>Total Pendapatan - HPP - Biaya Operasional</td>
            </tr>
          </tbody>
        </table>
      </body>
      </html>
    `;

    const blob = new Blob(['\uFEFF', htmlExcel], {
      type: 'application/vnd.ms-excel;charset=utf-8;'
    });
    const url = URL.createObjectURL(blob);
    const link = document.createElement('a');
    link.href = url;
    link.download = `Laporan_Keuntungan_${bulanTerpilih}_${tahunTerpilih}.xls`;
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
    URL.revokeObjectURL(url);

    setSuccessMessage('Laporan berhasil diekspor ke file Excel (.xls)!');
    setTimeout(() => setSuccessMessage(''), 4000);
  };

  // Handler cetak / unduh PDF (WBS 1.4.5.2)
  const handlePrintPDF = () => {
    window.print();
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

      {/* KONTEN UTAMA: ESTIMASI KEUNTUNGAN */}
      <main className="admin-main">
        {/* Breadcrumb Sesuai Figma */}
        <div className="admin-breadcrumb no-print">
          Dashboard Owner / Estimasi Keuntungan
        </div>

        {/* Tab Navigasi Antar Laporan */}
        <div
          className="no-print"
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
            Estimasi Keuntungan
          </button>
        </div>

        {/* Header Khusus Mode Cetak PDF */}
        <div className="print-only-report-header">
          <div style={{ display: 'flex', alignItems: 'center', gap: '12px' }}>
            <img src="/images/logo-putra-jaya.png" alt="Logo" style={{ width: 48, height: 48, objectFit: 'contain' }} />
            <div>
              <div style={{ fontSize: '1.25rem', fontWeight: 800, color: '#43281C' }}>
                RENGGINANG PUTRA JAYA
              </div>
              <div style={{ fontSize: '0.9rem', color: '#554A43' }}>
                Laporan Estimasi Keuntungan Bulanan
              </div>
            </div>
          </div>
          <div style={{ textAlign: 'right', fontSize: '0.85rem', color: '#554A43' }}>
            <div><strong>Periode:</strong> {bulanTerpilih} {tahunTerpilih}</div>
            <div><strong>Dicetak:</strong> {new Date().toLocaleDateString('id-ID', { day: '2-digit', month: 'long', year: 'numeric' })}</div>
          </div>
        </div>

        {/* Judul & Subtitle Sesuai Figma */}
        <div className="no-print" style={{ marginBottom: '2rem' }}>
          <h1 className="admin-page-title">Estimasi Keuntungan</h1>
          <p className="admin-page-subtitle">
            Menampilkan rekap transaksi resmi berdasarkan bulan dan tahun.
          </p>
        </div>

        {/* Pesan Notifikasi & Error */}
        {errorMessage && (
          <div
            style={{
              backgroundColor: '#FEE2E2',
              border: '1px solid #FCA5A5',
              borderRadius: '10px',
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

        {successMessage && (
          <div
            style={{
              backgroundColor: '#ECFDF5',
              border: '1px solid #A7F3D0',
              borderRadius: '10px',
              padding: '1rem 1.25rem',
              marginBottom: '1.5rem',
              display: 'flex',
              alignItems: 'center',
              gap: '0.75rem',
              color: '#065F46',
              fontSize: '0.9rem'
            }}
          >
            <CheckCircle2 size={18} />
            <span>{successMessage}</span>
          </div>
        )}

        {/* FORM FILTER BULAN & TAHUN SESUAI FIGMA */}
        <form
          className="no-print"
          onSubmit={handleTerapkan}
          style={{
            display: 'flex',
            alignItems: 'flex-end',
            justifyContent: 'space-between',
            gap: '1.25rem',
            marginBottom: '2rem',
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
                type="number"
                value={tahunTerpilih}
                onChange={(e) => setTahunTerpilih(e.target.value)}
                min="2020"
                max="2035"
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

          {/* Tombol Terapkan & Tombol Ekspor (Kanan Sesuai Desain Figma & WBS 1.4.5.2) */}
          <div
            style={{
              marginLeft: 'auto',
              display: 'flex',
              gap: '0.75rem',
              alignItems: 'center',
              flexWrap: 'wrap'
            }}
          >
            {/* Tombol Ekspor CSV/Excel (WBS 1.4.5.2) */}
            <button
              type="button"
              onClick={handleExportCSV}
              style={{
                padding: '0.8rem 1.25rem',
                borderRadius: '10px',
                border: '1px solid #7A6E65',
                backgroundColor: '#FFFFFF',
                color: '#43281C',
                fontSize: '0.9rem',
                fontWeight: 600,
                cursor: 'pointer',
                display: 'inline-flex',
                alignItems: 'center',
                gap: '0.5rem',
                height: '46px',
                transition: 'all 0.2s'
              }}
              title="Unduh data dalam format CSV/Excel"
            >
              <Download size={16} />
              <span>Ekspor Excel/CSV</span>
            </button>

            {/* Tombol Cetak/PDF (WBS 1.4.5.2) */}
            <button
              type="button"
              onClick={handlePrintPDF}
              style={{
                padding: '0.8rem 1.25rem',
                borderRadius: '10px',
                border: '1px solid #7A6E65',
                backgroundColor: '#FFFFFF',
                color: '#43281C',
                fontSize: '0.9rem',
                fontWeight: 600,
                cursor: 'pointer',
                display: 'inline-flex',
                alignItems: 'center',
                gap: '0.5rem',
                height: '46px',
                transition: 'all 0.2s'
              }}
              title="Cetak atau simpan sebagai PDF"
            >
              <Printer size={16} />
              <span>Cetak PDF</span>
            </button>

            {/* Tombol Terapkan Utama (Sesuai Figma) */}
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

        {/* 3 KARTU RINGKASAN ESTIMASI KEUNTUNGAN SESUAI FIGMA PPL-29 */}
        <div
          style={{
            display: 'grid',
            gridTemplateColumns: 'repeat(auto-fit, minmax(240px, 1fr))',
            gap: '1.25rem',
            marginBottom: '2rem'
          }}
        >
          {/* Kartu 1: Penerimaan nyata */}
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
              Penerimaan nyata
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
              {penerimaanNyata !== null ? penerimaanNyata : '—'}
            </div>
            <div style={{ fontSize: '0.85rem', color: '#7A6E65' }}>
              {penerimaanNyata !== null ? 'Total penerimaan dari transaksi riil valid' : 'Menunggu data riil'}
            </div>
          </div>

          {/* Kartu 2: Modal barang terjual (HPP) */}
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
              Modal barang terjual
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
              {modalBarangTerjual !== null ? modalBarangTerjual : '—'}
            </div>
            <div style={{ fontSize: '0.85rem', color: '#7A6E65' }}>
              {modalBarangTerjual !== null ? 'Total HPP rengginang yang terjual' : 'Menunggu data riil'}
            </div>
          </div>

          {/* Kartu 3: Biaya operasional */}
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
              Biaya operasional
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
              {biayaOperasional !== null ? biayaOperasional : '—'}
            </div>
            <div style={{ fontSize: '0.85rem', color: '#7A6E65' }}>
              {biayaOperasional !== null ? 'Beban operasional usaha pada periode ini' : 'Menunggu data riil'}
            </div>
          </div>
        </div>

        {/* KARTU SOROTAN ESTIMASI LABA BERSIH (WBS 1.4.5.2) */}
        <div
          style={{
            backgroundColor: '#FAF5EE',
            border: '2px solid #43281C',
            borderRadius: '16px',
            padding: '1.5rem 2rem',
            marginBottom: '2rem',
            display: 'flex',
            justifyContent: 'space-between',
            alignItems: 'center',
            flexWrap: 'wrap',
            gap: '1rem'
          }}
        >
          <div>
            <div style={{ fontSize: '1rem', fontWeight: 700, color: '#43281C', marginBottom: '0.25rem' }}>
              Estimasi Laba Bersih Usaha
            </div>
            <div style={{ fontSize: '0.875rem', color: '#7A6E65' }}>
              Rumus: Total Pendapatan (Offline + Online Lunas) - Modal Barang Terjual (HPP) - Biaya Operasional
            </div>
          </div>
          <div
            style={{
              fontSize: '2.25rem',
              fontWeight: 800,
              color: '#43281C',
              lineHeight: 1
            }}
          >
            {estimasiLabaBersih !== null ? estimasiLabaBersih : '—'}
          </div>
        </div>

      </main>

      <style>{`
        .print-only-report-header {
          display: none;
        }
        @media print {
          @page {
            size: A4 portrait;
            margin: 14mm;
          }
          .no-print,
          .admin-sidebar,
          .admin-mobile-topbar,
          .admin-sidebar-backdrop {
            display: none !important;
          }
          .admin-layout {
            display: block !important;
            background: #FFFFFF !important;
          }
          .admin-main {
            padding: 0 !important;
            margin: 0 !important;
            width: 100% !important;
            max-width: 100% !important;
          }
          .print-only-report-header {
            display: flex !important;
            justify-content: space-between;
            align-items: center;
            padding-bottom: 14px;
            margin-bottom: 20px;
            border-bottom: 2px solid #43281C;
          }
        }
      `}</style>
    </div>
  );
}
