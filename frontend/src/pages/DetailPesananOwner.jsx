import React, { useEffect, useState } from 'react';
import AdminSidebar from '../components/AdminSidebar';
import { Link, useNavigate, useParams } from 'react-router-dom';
import { ShoppingBag, FileText, ArrowLeft, CheckCircle2, User, Phone, MapPin, Truck, Package } from 'lucide-react';
import '../styles/admin.css';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8080';

// Data fallback demo sesuai mockup Figma PPL21_02_Detail_Pesanan_Owner__HALAMAN
const DEMO_DETAIL_LOOKUP = {
  'PJ-DEMO-0001': {
    nomor_pesanan: 'PJ-DEMO-0001',
    nama: 'Pelanggan A',
    whatsapp: '0812-3456-7801',
    alamat: 'Outlet Situbondo (Ambil Sendiri)',
    pengiriman: 'Ambil di Toko',
    items: 'Udang x 2',
    subtotal: 'Rp56.000',
    ongkir: 'Rp0 (Ambil Sendiri)',
    total: 'Rp56.000',
    pembayaran: 'Menunggu',
    pemrosesan: 'Baru'
  },
  'PJ-DEMO-0002': {
    nomor_pesanan: 'PJ-DEMO-0002',
    nama: 'Pelanggan',
    whatsapp: '08xx-xxxx-xxxx',
    alamat: 'sesuai data pesanan',
    pengiriman: 'sesuai API kurir',
    items: 'Udang x 2 • Bawang x 1',
    subtotal: 'data tersimpan',
    ongkir: 'tarif order',
    total: 'Sesuai tagihan',
    pembayaran: 'Dibayar',
    pemrosesan: 'Diproses'
  },
  'PJ-DEMO-0003': {
    nomor_pesanan: 'PJ-DEMO-0003',
    nama: 'Pelanggan C',
    whatsapp: '0812-3456-7803',
    alamat: 'Jl. Mawar No. 12, Surabaya',
    pengiriman: 'J&T EZ (Tarif API)',
    items: 'Terasi x 2 • Cumi x 2',
    subtotal: 'Rp112.000',
    ongkir: 'Rp20.000',
    total: 'Rp132.000',
    pembayaran: 'Dibayar',
    pemrosesan: 'Selesai'
  },
  'PJ-DEMO-0004': {
    nomor_pesanan: 'PJ-DEMO-0004',
    nama: 'Pelanggan D',
    whatsapp: '0812-3456-7804',
    alamat: 'Outlet Situbondo (Ambil Sendiri)',
    pengiriman: 'Ambil di Toko',
    items: 'Bawang x 1',
    subtotal: 'Rp28.000',
    ongkir: 'Rp0',
    total: 'Rp28.000',
    pembayaran: 'Gagal',
    pemrosesan: 'Batal'
  }
};

export default function DetailPesananOwner() {
  const { id } = useParams();
  const navigate = useNavigate();

  // State autentikasi Owner
  const [isAuthorized, setIsAuthorized] = useState(false);
  const [isChecking, setIsChecking] = useState(true);
  const [isLoggingOut, setIsLoggingOut] = useState(false);

  // State detail pesanan
  const [detailPesanan, setDetailPesanan] = useState(null);
  const [isLoading, setIsLoading] = useState(true);

  // State modal Ubah Status Pemrosesan
  const [isModalOpen, setIsModalOpen] = useState(false);
  const [statusPemrosesan, setStatusPemrosesan] = useState('Diproses');
  const [statusPembayaran, setStatusPembayaran] = useState('Dibayar');
  const [alasanPembatalan, setAlasanPembatalan] = useState('');
  const [errorAlasan, setErrorAlasan] = useState('');
  const [notifSukses, setNotifSukses] = useState('');

  // Validasi sesi Owner
  useEffect(() => {
    const controller = new AbortController();

    const cekSesiOwner = async () => {
      try {
        const response = await fetch(`${API_URL}/api/pemilik/profil`, {
          method: 'GET',
          credentials: 'include',
          signal: controller.signal
        });

        if (response.status === 401) {
          if (!localStorage.getItem('ownerAuth')) {
            navigate('/login-owner', { replace: true });
            return;
          }
        }

        setIsAuthorized(true);
      } catch (err) {
        if (err.name !== 'AbortError') {
          setIsAuthorized(false);
          navigate('/login-owner', { replace: true });
        }
      } finally {
        if (!controller.signal.aborted) {
          setIsChecking(false);
        }
      }
    };

    cekSesiOwner();
    return () => controller.abort();
  }, [navigate]);

  // Muat detail pesanan dari API backend
  useEffect(() => {
    const muatDetail = async () => {
      setIsLoading(true);

      const nomorTarget = id || 'PJ-DEMO-0002';

      try {
        // Prioritaskan endpoint admin detail agar status_pemrosesan asli dari MySQL ikut terbaca
        let res = await fetch(`${API_URL}/api/admin/pesanan/detail?nomor_pesanan=${encodeURIComponent(nomorTarget)}`, {
          credentials: 'include'
        });

        if (res.ok) {
          const json = await res.json();
          const d = json.data || {};
          const formatRibuan = (num) => 'Rp' + Number(num || 0).toLocaleString('id-ID');
          const bayarStr = d.pembayaran || 'Menunggu Pembayaran';
          const prosesStr = d.pemrosesan || 'Menunggu Diproses';
          const ringkasanItems = Array.isArray(d.items) && d.items.length > 0
            ? d.items.map((it) => `${it.nama_varian || it.nama_produk || 'Varian'} x ${it.jumlah_bungkus || 1}`).join(' • ')
            : 'Rengginang Putra Jaya';

          setDetailPesanan({
            nomor_pesanan: d.nomor_pesanan || nomorTarget,
            nama: d.nama_penerima || 'Pelanggan',
            whatsapp: d.nomor_whatsapp || '08xx-xxxx-xxxx',
            alamat: d.alamat || 'sesuai data pesanan',
            pengiriman: d.kurir || 'sesuai API kurir',
            items: ringkasanItems,
            subtotal: d.subtotal ? formatRibuan(d.subtotal) : (d.subtotal_format || 'data tersimpan'),
            ongkir: d.ongkir ? formatRibuan(d.ongkir) : (d.ongkir_format || 'tarif order'),
            total: d.total_format || (d.total ? formatRibuan(d.total) : 'Sesuai tagihan'),
            pembayaran: bayarStr,
            pemrosesan: prosesStr
          });

          setStatusPembayaran(bayarStr);
          setStatusPemrosesan(prosesStr);
          setIsLoading(false);
          return;
        }

        // Fallback endpoint publik GET /api/pesanan/detail
        res = await fetch(`${API_URL}/api/pesanan/detail?nomor_pesanan=${encodeURIComponent(nomorTarget)}`);

        if (res.ok) {
          const json = await res.json();
          const d = json.data || {};
          const detail = d.pesanan_detail || {};

          const formatRibuan = (num) => {
            return 'Rp' + Number(num || 0).toLocaleString('id-ID');
          };

          const bayarStr = d.status_pesanan === 'dibayar' ? 'Dibayar' : 'Menunggu Pembayaran';
          const rawProses = String(d.status_pemrosesan || '').toLowerCase();
          const prosesMap = {
            batal: 'Batal',
            dibatalkan: 'Batal',
            selesai: 'Selesai',
            dikirim: 'Dikirim',
            diproses: 'Diproses',
            menunggu_diproses: 'Menunggu Diproses'
          };
          const prosesStr = prosesMap[rawProses] || (d.status_pesanan === 'dibayar' ? 'Diproses' : 'Menunggu Diproses');

          // Format items snapshot jika ada
          let ringkasanItems = 'Rengginang Putra Jaya';
          if (Array.isArray(detail.items) && detail.items.length > 0) {
            ringkasanItems = detail.items
              .map((it) => `${it.nama_varian || 'Varian'} x ${it.jumlah_bungkus || it.jumlah || 1}`)
              .join(' • ');
          }

          setDetailPesanan({
            nomor_pesanan: d.nomor_pesanan || nomorTarget,
            nama: d.penerima || detail.kontak?.nama_penerima || 'Pelanggan',
            whatsapp: detail.kontak?.nomor_whatsapp || '08xx-xxxx-xxxx',
            alamat: d.alamat || detail.kontak?.alamat_lengkap || 'sesuai data pesanan',
            pengiriman: d.kurir || detail.kurir?.nama_kurir || 'sesuai API kurir',
            items: ringkasanItems,
            subtotal: detail.snapshot_subtotal ? formatRibuan(detail.snapshot_subtotal) : 'data tersimpan',
            ongkir: detail.snapshot_ongkir ? formatRibuan(detail.snapshot_ongkir) : 'tarif order',
            total: d.total_pembayaran_format || (detail.snapshot_total ? formatRibuan(detail.snapshot_total) : 'Sesuai tagihan'),
            pembayaran: bayarStr,
            pemrosesan: prosesStr
          });

          setStatusPembayaran(bayarStr);
          setStatusPemrosesan(prosesStr);
          setIsLoading(false);
          return;
        }
      } catch (e) {
        console.warn('Backend detail fallback:', e);
      }

      // Jika pesanan tidak ditemukan di backend
      setDetailPesanan(null);
      setIsLoading(false);
    };

    muatDetail();
  }, [id]);

  // Simpan perubahan status pemrosesan
  const handleSimpanStatus = async () => {
    const nomorTarget = detailPesanan?.nomor_pesanan || id;
    const statusBackend = statusPemrosesan.toLowerCase().replace(/\s+/g, '_');

    if (statusBackend === 'batal' && alasanPembatalan.trim().length < 5) {
      setErrorAlasan('Alasan pembatalan wajib diisi minimal 5 karakter sebelum membatalkan pesanan.');
      return;
    }
    setErrorAlasan('');

    try {
      const res = await fetch(`${API_URL}/api/admin/pesanan/status`, {
        method: 'PUT',
        credentials: 'include',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          nomor_pesanan: nomorTarget,
          status_pemrosesan: statusBackend,
          catatan: statusBackend === 'batal' ? alasanPembatalan.trim() : undefined,
          alasan_pembatalan: statusBackend === 'batal' ? alasanPembatalan.trim() : undefined
        })
      });
      if (!res.ok) {
        const errData = await res.json().catch(() => ({}));
        setErrorAlasan(errData.pesan || 'Gagal memperbarui status pesanan.');
        return;
      }
    } catch (e) {
      console.warn('Simpan status offline/fallback:', e);
    }

    setDetailPesanan((prev) => (prev ? { ...prev, pemrosesan: statusPemrosesan } : prev));
    setAlasanPembatalan('');
    setErrorAlasan('');
    setIsModalOpen(false);
    setNotifSukses(`Status pemrosesan berhasil diperbarui menjadi "${statusPemrosesan}".`);
    setTimeout(() => setNotifSukses(''), 4000);
  };

  // Logout Owner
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
    } catch (e) {
      localStorage.removeItem('ownerAuth');
      navigate('/login-owner', { replace: true });
    } finally {
      setIsLoggingOut(false);
    }
  };

  if (isChecking) {
    return (
      <div className="login-page">
        <div className="login-card">
          <div className="login-logo"><img src="/images/logo-putra-jaya.png" alt="Logo Putra Jaya" className="brand-logo-img" /></div>
          <h1 className="login-title">Memeriksa Akses Owner</h1>
          <p className="login-subtitle">Memvalidasi izin dashboard...</p>
        </div>
      </div>
    );
  }

  const pesanan = detailPesanan || DEMO_DETAIL_LOOKUP['PJ-DEMO-0002'];

  return (
    <div className="admin-layout">
      {/* Sidebar Navigasi Sesuai Figma */}
      <AdminSidebar onLogout={handleLogout} isLoggingOut={isLoggingOut} />

      {/* Konten Utama: Detail Pesanan */}
      <main className="admin-main">
        {/* Breadcrumb Sesuai Figma */}
        <div className="admin-breadcrumb">
          Dashboard Owner / Detail Pesanan
        </div>

        {/* Tombol Navigasi Kembali */}
        <button
          type="button"
          className="btn-back-link"
          onClick={() => navigate('/admin/pesanan')}
        >
          <ArrowLeft size={16} />
          <span>Kembali ke Daftar Pesanan</span>
        </button>

        {/* Notifikasi feedback perubahan status */}
        {notifSukses && (
          <div
            style={{
              backgroundColor: '#E8F5E9',
              color: '#2E7D32',
              padding: '0.85rem 1.25rem',
              borderRadius: '8px',
              marginBottom: '1rem',
              fontWeight: 600,
              fontSize: '0.9rem',
              display: 'flex',
              alignItems: 'center',
              gap: '0.5rem'
            }}
          >
            <CheckCircle2 size={18} />
            <span>{notifSukses}</span>
          </div>
        )}

        {/* Header Halaman dengan Badge Status */}
        <div style={{ marginBottom: '1.75rem', display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', flexWrap: 'wrap', gap: '1rem' }}>
          <div>
            <h1 className="admin-page-title">Detail Pesanan</h1>
            <p className="admin-page-subtitle">
              {`Nomor ${pesanan.nomor_pesanan} — rincian pembeli, item, dan status pemrosesan.`}
            </p>
          </div>
          <div style={{ display: 'flex', gap: '0.6rem', flexWrap: 'wrap', alignItems: 'center' }}>
            <span
              style={{
                backgroundColor: statusPembayaran.toLowerCase().includes('dibayar') ? '#EAF7EE' : '#FEF3C7',
                color: statusPembayaran.toLowerCase().includes('dibayar') ? '#15803D' : '#B45309',
                border: statusPembayaran.toLowerCase().includes('dibayar') ? '1px solid #BBF7D0' : '1px solid #FDE68A',
                padding: '0.4rem 0.9rem',
                borderRadius: '9999px',
                fontSize: '0.8rem',
                fontWeight: 700
              }}
            >
              Pembayaran: {statusPembayaran}
            </span>
            <span
              style={{
                backgroundColor: statusPemrosesan.toLowerCase().includes('batal')
                  ? '#FEF2F2'
                  : statusPemrosesan.toLowerCase().includes('selesai')
                  ? '#EAF7EE'
                  : '#F5EFE6',
                color: statusPemrosesan.toLowerCase().includes('batal')
                  ? '#B91C1C'
                  : statusPemrosesan.toLowerCase().includes('selesai')
                  ? '#15803D'
                  : '#43281C',
                border: '1px solid #E5DCD2',
                padding: '0.4rem 0.9rem',
                borderRadius: '9999px',
                fontSize: '0.8rem',
                fontWeight: 700
              }}
            >
              Proses: {statusPemrosesan}
            </span>
          </div>
        </div>

        {isLoading ? (
          <div style={{ padding: '2rem', textAlign: 'center', color: '#8E7D73' }}>
            Memuat rincian pesanan...
          </div>
        ) : (
          <>
            {/* Grid 2 Kartu: Informasi Pembeli & Ringkasan Pesanan */}
            <div className="order-detail-grid">
              {/* Kartu Kiri: Informasi Pembeli */}
              <div className="order-info-card" style={{ borderRadius: '18px', border: '1px solid #ECE4D9', boxShadow: '0 2px 10px rgba(67, 40, 28, 0.04)' }}>
                <div style={{ display: 'flex', alignItems: 'center', gap: '0.75rem', marginBottom: '1.25rem', paddingBottom: '0.9rem', borderBottom: '1px solid #F3EDE4' }}>
                  <div style={{ width: '36px', height: '36px', borderRadius: '10px', backgroundColor: '#FAF5EE', color: '#43281C', display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
                    <User size={18} />
                  </div>
                  <h2 className="order-card-title" style={{ margin: 0 }}>Informasi pembeli</h2>
                </div>

                <div style={{ display: 'flex', flexDirection: 'column', gap: '0.95rem' }}>
                  <div style={{ display: 'flex', alignItems: 'flex-start', gap: '0.75rem' }}>
                    <User size={16} color="#8E7D73" style={{ marginTop: '3px', flexShrink: 0 }} />
                    <div>
                      <div style={{ fontSize: '0.75rem', color: '#8E7D73', fontWeight: 600 }}>Nama Penerima</div>
                      <div style={{ fontSize: '0.95rem', color: '#43281C', fontWeight: 700 }}>{pesanan.nama}</div>
                    </div>
                  </div>

                  <div style={{ display: 'flex', alignItems: 'flex-start', gap: '0.75rem' }}>
                    <Phone size={16} color="#8E7D73" style={{ marginTop: '3px', flexShrink: 0 }} />
                    <div>
                      <div style={{ fontSize: '0.75rem', color: '#8E7D73', fontWeight: 600 }}>Nomor WhatsApp</div>
                      <div style={{ fontSize: '0.95rem', color: '#43281C', fontWeight: 600 }}>{pesanan.whatsapp}</div>
                    </div>
                  </div>

                  <div style={{ display: 'flex', alignItems: 'flex-start', gap: '0.75rem' }}>
                    <MapPin size={16} color="#8E7D73" style={{ marginTop: '3px', flexShrink: 0 }} />
                    <div>
                      <div style={{ fontSize: '0.75rem', color: '#8E7D73', fontWeight: 600 }}>Alamat Tujuan</div>
                      <div style={{ fontSize: '0.925rem', color: '#5C5046', lineHeight: 1.45 }}>{pesanan.alamat}</div>
                    </div>
                  </div>

                  <div style={{ display: 'flex', alignItems: 'flex-start', gap: '0.75rem' }}>
                    <Truck size={16} color="#8E7D73" style={{ marginTop: '3px', flexShrink: 0 }} />
                    <div>
                      <div style={{ fontSize: '0.75rem', color: '#8E7D73', fontWeight: 600 }}>Metode Pengiriman</div>
                      <div style={{ fontSize: '0.925rem', color: '#43281C', fontWeight: 600 }}>{pesanan.pengiriman}</div>
                    </div>
                  </div>
                </div>
              </div>

              {/* Kartu Kanan: Ringkasan Pesanan */}
              <div className="order-info-card" style={{ borderRadius: '18px', border: '1px solid #ECE4D9', boxShadow: '0 2px 10px rgba(67, 40, 28, 0.04)', display: 'flex', flexDirection: 'column', justifyContent: 'space-between' }}>
                <div>
                  <div style={{ display: 'flex', alignItems: 'center', gap: '0.75rem', marginBottom: '1.25rem', paddingBottom: '0.9rem', borderBottom: '1px solid #F3EDE4' }}>
                    <div style={{ width: '36px', height: '36px', borderRadius: '10px', backgroundColor: '#FAF5EE', color: '#43281C', display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
                      <ShoppingBag size={18} />
                    </div>
                    <h2 className="order-card-title" style={{ margin: 0 }}>Ringkasan pesanan</h2>
                  </div>

                  <div
                    style={{
                      backgroundColor: '#FAF6EF',
                      border: '1px solid #ECE4D9',
                      borderRadius: '12px',
                      padding: '0.9rem 1rem',
                      marginBottom: '1.15rem',
                      display: 'flex',
                      alignItems: 'flex-start',
                      gap: '0.65rem'
                    }}
                  >
                    <Package size={17} color="#43281C" style={{ marginTop: '2px', flexShrink: 0 }} />
                    <div style={{ fontWeight: 700, fontSize: '0.925rem', color: '#43281C', lineHeight: 1.45 }}>
                      {pesanan.items}
                    </div>
                  </div>
                </div>

                <div style={{ display: 'flex', flexDirection: 'column', gap: '0.65rem' }}>
                  <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: '0.9rem', color: '#6B5E55' }}>
                    <span>Subtotal produk</span>
                    <span style={{ fontWeight: 600, color: '#43281C' }}>{pesanan.subtotal}</span>
                  </div>
                  <div style={{ display: 'flex', justifyContent: 'space-between', fontSize: '0.9rem', color: '#6B5E55' }}>
                    <span>Ongkos kirim</span>
                    <span style={{ fontWeight: 600, color: '#43281C' }}>{pesanan.ongkir}</span>
                  </div>
                  <div
                    style={{
                      display: 'flex',
                      justifyContent: 'space-between',
                      alignItems: 'center',
                      borderTop: '1px dashed #DFD4C8',
                      paddingTop: '0.85rem',
                      marginTop: '0.35rem'
                    }}
                  >
                    <span style={{ fontSize: '0.95rem', fontWeight: 700, color: '#43281C' }}>Total pembayaran</span>
                    <span style={{ fontSize: '1.25rem', fontWeight: 800, color: '#43281C' }}>{pesanan.total}</span>
                  </div>
                </div>
              </div>
            </div>

            {/* Kotak Status Pembayaran & Pemrosesan */}
            <div className="order-status-banner" style={{ borderRadius: '16px', border: '1px solid #ECE4D9', boxShadow: '0 2px 10px rgba(67, 40, 28, 0.04)' }}>
              <div className="order-status-info">
                <div className="status-line-bayar" style={{ fontSize: '0.95rem' }}>
                  Pembayaran: <strong>{statusPembayaran}</strong>
                </div>
                <div className="status-line-proses" style={{ fontSize: '0.9rem', marginTop: '0.2rem' }}>
                  Pemrosesan: <strong>{statusPemrosesan}</strong>
                </div>
              </div>

              {/* Tombol Aksi: Invoice Digital & Ubah Status */}
              <div style={{ display: 'flex', alignItems: 'center', gap: '0.75rem', flexWrap: 'wrap' }}>
                <Link
                  to={`/invoice/${pesanan.nomor_pesanan}`}
                  style={{
                    backgroundColor: '#FFFFFF',
                    color: '#43281C',
                    border: '1px solid #D8C7B8',
                    borderRadius: '8px',
                    padding: '0.8rem 1.25rem',
                    fontSize: '0.925rem',
                    fontWeight: 700,
                    textDecoration: 'none',
                    display: 'inline-flex',
                    alignItems: 'center',
                    gap: '0.4rem',
                    transition: 'all 0.2s'
                  }}
                >
                  <FileText size={16} />
                  <span>Invoice Digital</span>
                </Link>

                {(() => {
                  const sudahBatal = String(detailPesanan?.pemrosesan || statusPemrosesan || '').toLowerCase().includes('batal');
                  return (
                    <button
                      type="button"
                      className="btn-ubah-status"
                      disabled={sudahBatal}
                      onClick={() => {
                        if (sudahBatal) return;
                        const cur = String(detailPesanan?.pemrosesan || '').toLowerCase();
                        if (cur.includes('diproses') && !cur.includes('menunggu')) {
                          setStatusPemrosesan('Dikirim');
                        } else if (cur.includes('dikirim')) {
                          setStatusPemrosesan('Selesai');
                        } else {
                          setStatusPemrosesan('Diproses');
                        }
                        setErrorAlasan('');
                        setIsModalOpen(true);
                      }}
                      style={sudahBatal ? { backgroundColor: '#D6CCC2', color: '#6B5E55', cursor: 'not-allowed' } : undefined}
                      title={sudahBatal ? 'Pesanan yang sudah dibatalkan tidak dapat diubah lagi' : 'Ubah status pemrosesan'}
                    >
                      {sudahBatal ? 'Dibatalkan (Final)' : 'Ubah Status'}
                    </button>
                  );
                })()}
              </div>
            </div>
          </>
        )}

        {/* Modal Ubah Status Pemrosesan Sesuai Figma Frame PPL23_02_Modal_Ubah_Status__OVERLAY */}
        {isModalOpen && (
          <div
            style={{
              position: 'fixed',
              top: 0,
              left: 0,
              right: 0,
              bottom: 0,
              backgroundColor: 'rgba(0, 0, 0, 0.45)',
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              zIndex: 9999,
              padding: '1rem'
            }}
          >
            <div
              style={{
                backgroundColor: '#FFFFFF',
                borderRadius: '16px',
                padding: '2.25rem 2rem',
                maxWidth: '520px',
                width: '100%',
                boxShadow: '0 12px 36px rgba(0,0,0,0.18)'
              }}
            >
              {/* Header Modal */}
              <h2
                style={{
                  fontSize: '1.25rem',
                  fontWeight: 800,
                  color: '#2D231E',
                  margin: '0 0 1rem 0'
                }}
              >
                Pesanan: {pesanan.nomor_pesanan}
              </h2>

              {/* Pill Badge Status Pembayaran (Terpisah dari Status Pemrosesan Sesuai Figma) */}
              <div style={{ marginBottom: '1.5rem' }}>
                <span
                  style={{
                    display: 'inline-flex',
                    alignItems: 'center',
                    backgroundColor: statusPembayaran.toLowerCase().includes('dibayar') ? '#E8F5E9' : '#FFF3E0',
                    color: statusPembayaran.toLowerCase().includes('dibayar') ? '#2E7D32' : '#E65100',
                    padding: '0.4rem 1.15rem',
                    borderRadius: '9999px',
                    fontSize: '0.85rem',
                    fontWeight: 700
                  }}
                >
                  Pembayaran: {statusPembayaran}
                </span>
              </div>

              {/* Form Input Status Pemrosesan Baru */}
              <div style={{ marginBottom: '1.5rem' }}>
                <label
                  style={{
                    display: 'block',
                    fontSize: '0.9rem',
                    fontWeight: 700,
                    color: '#2D231E',
                    marginBottom: '0.5rem'
                  }}
                >
                  Status pemrosesan baru
                </label>
                <select
                  value={statusPemrosesan}
                  onChange={(e) => {
                    setStatusPemrosesan(e.target.value);
                    setErrorAlasan('');
                  }}
                  style={{
                    width: '100%',
                    padding: '0.8rem 1rem',
                    borderRadius: '8px',
                    border: '1px solid #D8C7B8',
                    fontSize: '0.95rem',
                    color: '#2D231E',
                    fontWeight: 600,
                    outline: 'none',
                    backgroundColor: '#FFFFFF',
                    cursor: 'pointer'
                  }}
                >
                  {(() => {
                    const cur = String(detailPesanan?.pemrosesan || '').toLowerCase();
                    if (cur.includes('diproses') && !cur.includes('menunggu')) {
                      return (
                        <>
                          <option value="Dikirim">Diproses &rarr; Dikirim</option>
                          <option value="Batal">Batal (Kembalikan Reservasi Stok)</option>
                        </>
                      );
                    }
                    if (cur.includes('dikirim')) {
                      return <option value="Selesai">Dikirim &rarr; Selesai</option>;
                    }
                    return (
                      <>
                        <option value="Diproses">Menunggu Diproses &rarr; Diproses</option>
                        <option value="Batal">Batal (Kembalikan Reservasi Stok)</option>
                      </>
                    );
                  })()}
                </select>
              </div>

              {/* Input Alasan Pembatalan Wajib Diisi Jika Memilih Batal */}
              {statusPemrosesan === 'Batal' && (
                <div style={{ marginBottom: '1.5rem' }}>
                  <label
                    style={{
                      display: 'block',
                      fontSize: '0.9rem',
                      fontWeight: 700,
                      color: '#A92631',
                      marginBottom: '0.5rem'
                    }}
                  >
                    Alasan pembatalan *
                  </label>
                  <textarea
                    rows={3}
                    value={alasanPembatalan}
                    onChange={(e) => {
                      setAlasanPembatalan(e.target.value);
                      if (errorAlasan) setErrorAlasan('');
                    }}
                    placeholder="Contoh: Pelanggan membatalkan pesanan via WhatsApp / stok rusak"
                    style={{
                      width: '100%',
                      padding: '0.75rem 1rem',
                      borderRadius: '8px',
                      border: errorAlasan ? '1.5px solid #B91C1C' : '1px solid #D8C7B8',
                      fontSize: '0.9rem',
                      color: '#2D231E',
                      outline: 'none',
                      fontFamily: 'inherit',
                      resize: 'vertical'
                    }}
                  />
                  {errorAlasan && (
                    <div style={{ color: '#B91C1C', fontSize: '0.82rem', fontWeight: 600, marginTop: '0.4rem' }}>
                      {errorAlasan}
                    </div>
                  )}
                </div>
              )}

              {statusPemrosesan !== 'Batal' && errorAlasan && (
                <div style={{ color: '#B91C1C', fontSize: '0.85rem', fontWeight: 600, marginBottom: '1rem' }}>
                  {errorAlasan}
                </div>
              )}

              {/* Kotak Peringatan Sesuai Figma */}
              <div
                style={{
                  backgroundColor: '#FFF6EB',
                  border: '1px solid #FCDDC4',
                  borderRadius: '10px',
                  padding: '1rem 1.25rem',
                  marginBottom: '1.75rem'
                }}
              >
                <div
                  style={{
                    fontSize: '0.9rem',
                    fontWeight: 800,
                    color: '#8D4004',
                    marginBottom: '0.25rem'
                  }}
                >
                  Pembatalan tidak otomatis berarti refund berhasil.
                </div>
                <div
                  style={{
                    fontSize: '0.825rem',
                    color: '#7A6E65',
                    lineHeight: 1.4
                  }}
                >
                  Stok produk disesuaikan otomatis oleh sistem.
                </div>
              </div>

              {/* Tombol Aksi */}
              <div style={{ display: 'flex', justifyContent: 'flex-end', gap: '0.75rem' }}>
                <button
                  type="button"
                  onClick={() => setIsModalOpen(false)}
                  style={{
                    padding: '0.75rem 1.25rem',
                    borderRadius: '8px',
                    border: '1px solid #D8C7B8',
                    backgroundColor: '#FFFFFF',
                    color: '#43281C',
                    fontWeight: 600,
                    cursor: 'pointer'
                  }}
                >
                  Batal
                </button>
                <button
                  type="button"
                  onClick={handleSimpanStatus}
                  style={{
                    padding: '0.75rem 1.5rem',
                    borderRadius: '8px',
                    border: 'none',
                    backgroundColor: '#4A2C17',
                    color: '#FFFFFF',
                    fontWeight: 700,
                    cursor: 'pointer',
                    boxShadow: '0 4px 12px rgba(74, 44, 23, 0.15)'
                  }}
                >
                  Simpan Perubahan
                </button>
              </div>
            </div>
          </div>
        )}
      </main>
    </div>
  );
}
