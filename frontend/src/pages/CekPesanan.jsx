import React, { useState, useEffect } from 'react';
import { Link } from 'react-router-dom';
import { Search, Package, Truck, CheckCircle2, Clock, FileText, CreditCard } from 'lucide-react';
import '../styles/home.css';
import { getOrderHistoryNumbers } from '../utils/orderHistory';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8080';

const LABEL_STATUS_PEMROSESAN = {
  menunggu_pembayaran: 'Menunggu Pembayaran',
  dibayar: 'Dibayar (Menunggu Diproses)',
  diproses: 'Sedang Diproses / Dikemas',
  dikirim: 'Dalam Pengiriman Kurir',
  siap_diambil: 'Siap Diambil di Toko',
  selesai: 'Pesanan Selesai',
  batal: 'Dibatalkan',
  dibatalkan: 'Dibatalkan',
  kedaluwarsa: 'Kedaluwarsa'
};

export default function CekPesanan() {
  const [kataCari, setKataCari] = useState('');
  const [daftarPesanan, setDaftarPesanan] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [modePencarian, setModePencarian] = useState(false);

  const muatRiwayatOtomatis = async () => {
    setLoading(true);
    setError('');
    setModePencarian(false);
    const nomorLokal = await getOrderHistoryNumbers();
    if (nomorLokal.length === 0) {
      setDaftarPesanan([]);
      setLoading(false);
      return;
    }

    try {
      const hasil = await Promise.all(
        nomorLokal.map(async (nomor) => {
          try {
            const res = await fetch(
              `${API_URL}/api/pesanan/detail?nomor_pesanan=${encodeURIComponent(nomor)}`
            );
            if (!res.ok) return null;
            const json = await res.json();
            const item = json?.data || null;
            if (item && (item.status_pesanan || '').toLowerCase() === 'menunggu_pembayaran') {
              try {
                const resPay = await fetch(
                  `${API_URL}/api/pembayaran/status?nomor_pesanan=${encodeURIComponent(nomor)}`
                );
                if (resPay.ok) {
                  const jsonPay = await resPay.json();
                  if (jsonPay?.data?.status_pesanan) {
                    item.status_pesanan = jsonPay.data.status_pesanan;
                  }
                }
              } catch {}
            }
            return item;
          } catch {
            return null;
          }
        })
      );
      setDaftarPesanan(hasil.filter(Boolean));
    } catch {
      setError('Tidak dapat terhubung ke server. Silakan coba lagi.');
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    muatRiwayatOtomatis();
    const onAuthChanged = () => {
      muatRiwayatOtomatis();
    };
    window.addEventListener('pelanggan-auth-changed', onAuthChanged);
    return () => window.removeEventListener('pelanggan-auth-changed', onAuthChanged);
  }, []);

  const handleCari = async (e) => {
    e.preventDefault();
    const q = kataCari.trim();
    if (!q) {
      muatRiwayatOtomatis();
      return;
    }

    setLoading(true);
    setError('');
    setModePencarian(true);
    try {
      const res = await fetch(
        `${API_URL}/api/pesanan/riwayat?q=${encodeURIComponent(q)}`
      );
      const json = await res.json();
      if (!res.ok || json.status === 'error') {
        setDaftarPesanan([]);
        setError(json.pesan || 'Pesanan tidak ditemukan.');
        return;
      }
      setDaftarPesanan(Array.isArray(json.data) ? json.data : []);
      if (!json.data || json.data.length === 0) {
        setError('Tidak ada pesanan yang cocok dengan nomor pesanan atau WhatsApp tersebut.');
      }
    } catch {
      setDaftarPesanan([]);
      setError('Tidak dapat terhubung ke server. Silakan coba lagi.');
    } finally {
      setLoading(false);
    }
  };

  return (
    <section style={{ padding: '3rem 0', minHeight: '70vh', backgroundColor: '#FAF5EE' }}>
      <div className="container" style={{ maxWidth: '820px' }}>
        <div
          style={{
            backgroundColor: '#FFFFFF',
            borderRadius: '18px',
            padding: '2rem',
            border: '1px solid #EDE5DC',
            boxShadow: '0 8px 24px rgba(67, 40, 28, 0.05)'
          }}
        >
          <div style={{ display: 'flex', alignItems: 'center', gap: '0.75rem', marginBottom: '0.5rem' }}>
            <Package size={24} color="#43281C" />
            <h1 style={{ fontSize: '1.5rem', fontWeight: 800, color: '#43281C', margin: 0 }}>
              Riwayat & Status Pesanan
            </h1>
          </div>
          <p style={{ color: '#66564C', fontSize: '0.92rem', marginBottom: '1.5rem' }}>
            Pesanan yang pernah Anda buat langsung tampil di bawah ini. Jika membuka dari HP/browser lain, cari pakai <strong>Nomor WhatsApp</strong> atau <strong>Nomor Pesanan</strong>.
          </p>

          <form
            onSubmit={handleCari}
            style={{ display: 'flex', gap: '0.75rem', flexWrap: 'wrap', marginBottom: '1.5rem' }}
          >
            <input
              type="text"
              value={kataCari}
              onChange={(e) => setKataCari(e.target.value)}
              placeholder="Cari pakai No. WhatsApp (contoh: 0812...) atau Nomor Pesanan"
              style={{
                flex: '1 1 280px',
                padding: '0.8rem 1rem',
                borderRadius: '10px',
                border: '1.5px solid #DCD5CB',
                fontSize: '0.95rem',
                color: '#43281C'
              }}
            />
            <button
              type="submit"
              disabled={loading}
              style={{
                display: 'inline-flex',
                alignItems: 'center',
                gap: '0.5rem',
                padding: '0.8rem 1.4rem',
                borderRadius: '10px',
                border: 'none',
                backgroundColor: '#43281C',
                color: '#FFFFFF',
                fontWeight: 700,
                cursor: 'pointer'
              }}
            >
              <Search size={16} />
              <span>{loading ? 'Memuat...' : 'Cari Pesanan'}</span>
            </button>
            {modePencarian && (
              <button
                type="button"
                onClick={() => {
                  setKataCari('');
                  muatRiwayatOtomatis();
                }}
                style={{
                  padding: '0.8rem 1.1rem',
                  borderRadius: '10px',
                  border: '1px solid #DCD5CB',
                  backgroundColor: '#FFFFFF',
                  color: '#43281C',
                  fontWeight: 600,
                  cursor: 'pointer'
                }}
              >
                Reset
              </button>
            )}
          </form>

          {error && (
            <div
              role="alert"
              style={{
                backgroundColor: '#FEF2F2',
                border: '1px solid #FECACA',
                color: '#991B1B',
                padding: '0.85rem 1rem',
                borderRadius: '10px',
                fontSize: '0.9rem',
                marginBottom: '1rem'
              }}
            >
              {error}
            </div>
          )}

          {loading ? (
            <div style={{ textAlign: 'center', padding: '2rem', color: '#66564C' }}>
              Memuat riwayat pesanan...
            </div>
          ) : daftarPesanan.length === 0 ? (
            <div
              style={{
                backgroundColor: '#FAF5EE',
                border: '1px dashed #DCD5CB',
                borderRadius: '14px',
                padding: '2rem',
                textAlign: 'center',
                color: '#66564C'
              }}
            >
              <p style={{ marginBottom: '1rem', fontWeight: 600 }}>
                Belum ada riwayat pesanan di browser ini.
              </p>
              <p style={{ fontSize: '0.88rem', marginBottom: '1.25rem' }}>
                Jika Anda sudah pernah memesan dari perangkat lain, masukkan <strong>Nomor WhatsApp</strong> Anda di kotak pencarian di atas.
              </p>
              <Link
                to="/katalog"
                style={{
                  display: 'inline-block',
                  padding: '0.7rem 1.4rem',
                  borderRadius: '10px',
                  backgroundColor: '#43281C',
                  color: '#FFFFFF',
                  textDecoration: 'none',
                  fontWeight: 700,
                  fontSize: '0.9rem'
                }}
              >
                Lihat Produk Rengginang
              </Link>
            </div>
          ) : (
            <div style={{ display: 'flex', flexDirection: 'column', gap: '1rem' }}>
              {daftarPesanan.map((pesanan) => {
                const statusKey = (pesanan.status_pemrosesan && pesanan.status_pemrosesan !== 'menunggu_diproses'
                  ? pesanan.status_pemrosesan
                  : pesanan.status_pesanan || ''
                ).toLowerCase();
                const statusTampil = LABEL_STATUS_PEMROSESAN[statusKey] || pesanan.status_pesanan || '-';
                const sudahBatal =
                  statusKey === 'batal' ||
                  statusKey === 'dibatalkan' ||
                  (pesanan.status_pesanan || '').toLowerCase() === 'batal' ||
                  (pesanan.status_pesanan || '').toLowerCase() === 'dibatalkan';
                const sudahBayar =
                  !sudahBatal && (
                    (pesanan.status_pesanan || '').toLowerCase() === 'dibayar' ||
                    statusKey === 'diproses' ||
                    statusKey === 'dikirim' ||
                    statusKey === 'siap_diambil' ||
                    statusKey === 'selesai'
                  );

                return (
                  <div
                    key={pesanan.nomor_pesanan}
                    style={{
                      backgroundColor: '#FAF5EE',
                      border: '1px solid #E5D8C8',
                      borderRadius: '14px',
                      padding: '1.25rem'
                    }}
                  >
                    <div
                      style={{
                        display: 'flex',
                        justifyContent: 'space-between',
                        alignItems: 'center',
                        flexWrap: 'wrap',
                        gap: '0.75rem',
                        marginBottom: '0.85rem',
                        paddingBottom: '0.75rem',
                        borderBottom: '1px solid #E5D8C8'
                      }}
                    >
                      <div>
                        <div style={{ fontSize: '0.78rem', color: '#8E7D73' }}>
                          Nomor Pesanan {pesanan.tanggal ? `• ${pesanan.tanggal}` : ''}
                        </div>
                        <div style={{ fontSize: '1.08rem', fontWeight: 800, color: '#43281C' }}>
                          {pesanan.nomor_pesanan}
                        </div>
                      </div>
                      <span
                        style={{
                          display: 'inline-flex',
                          alignItems: 'center',
                          gap: '0.4rem',
                          padding: '0.4rem 0.85rem',
                          borderRadius: '9999px',
                          fontSize: '0.82rem',
                          fontWeight: 700,
                          backgroundColor: sudahBatal ? '#FEE2E2' : (sudahBayar ? '#DCFCE7' : '#FEF3C7'),
                          color: sudahBatal ? '#B91C1C' : (sudahBayar ? '#166534' : '#92400E')
                        }}
                      >
                        {sudahBayar ? <CheckCircle2 size={15} /> : <Clock size={15} />}
                        <span>{statusTampil}</span>
                      </span>
                    </div>

                    <div style={{ display: 'grid', gap: '0.45rem', fontSize: '0.9rem', color: '#43281C' }}>
                      <div>
                        <strong>Penerima:</strong> {pesanan.penerima || pesanan.nama_penerima || pesanan.pesanan_detail?.kontak?.nama_penerima || '-'}
                      </div>
                      <div style={{ display: 'flex', alignItems: 'center', gap: '0.4rem' }}>
                        <Truck size={15} color="#8B5E3C" />
                        <span>
                          <strong>Metode / Kurir:</strong> {pesanan.kurir || pesanan.pesanan_detail?.kurir || 'Ambil Sendiri di Toko'}
                          {pesanan.nomor_resi ? ` (Resi: ${pesanan.nomor_resi})` : ''}
                        </span>
                      </div>
                      <div>
                        <strong>Total Pembayaran:</strong> Rp
                        {Number(pesanan.snapshot_total || pesanan.total_pembayaran || 0).toLocaleString('id-ID')}
                      </div>
                    </div>

                    <div style={{ display: 'flex', flexWrap: 'wrap', gap: '0.65rem', marginTop: '1rem' }}>
                      <Link
                        to={`/konfirmasi-pesanan?nomor_pesanan=${encodeURIComponent(pesanan.nomor_pesanan)}`}
                        style={{
                          display: 'inline-flex',
                          alignItems: 'center',
                          gap: '0.45rem',
                          padding: '0.6rem 1rem',
                          borderRadius: '10px',
                          backgroundColor: '#43281C',
                          color: '#FFFFFF',
                          textDecoration: 'none',
                          fontWeight: 600,
                          fontSize: '0.85rem'
                        }}
                      >
                        <Package size={15} />
                        <span>Detail Pesanan</span>
                      </Link>

                      <Link
                        to={`/invoice/${encodeURIComponent(pesanan.nomor_pesanan)}`}
                        style={{
                          display: 'inline-flex',
                          alignItems: 'center',
                          gap: '0.45rem',
                          padding: '0.6rem 1rem',
                          borderRadius: '10px',
                          backgroundColor: '#FFFFFF',
                          border: '1px solid #DCD5CB',
                          color: '#43281C',
                          textDecoration: 'none',
                          fontWeight: 600,
                          fontSize: '0.85rem'
                        }}
                      >
                        <FileText size={15} />
                        <span>Lihat Invoice</span>
                      </Link>

                      {!sudahBayar && statusKey !== 'dibatalkan' && (
                        <Link
                          to={`/pembayaran?nomor_pesanan=${encodeURIComponent(pesanan.nomor_pesanan)}`}
                          style={{
                            display: 'inline-flex',
                            alignItems: 'center',
                            gap: '0.45rem',
                            padding: '0.6rem 1rem',
                            borderRadius: '10px',
                            backgroundColor: '#8B5E3C',
                            color: '#FFFFFF',
                            textDecoration: 'none',
                            fontWeight: 600,
                            fontSize: '0.85rem'
                          }}
                        >
                          <CreditCard size={15} />
                          <span>Lanjut Pembayaran</span>
                        </Link>
                      )}
                    </div>
                  </div>
                );
              })}
            </div>
          )}
        </div>
      </div>
    </section>
  );
}
