import React, { useEffect, useState } from 'react';
import AdminSidebar from '../components/AdminSidebar';
import { Link, useNavigate, useParams } from 'react-router-dom';
import { Upload, CheckCircle, AlertCircle } from 'lucide-react';
import '../styles/admin.css';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8080';
const STORAGE_KEY = 'rengginang_owner_products';

const DEFAULT_PRODUCTS = [
  {
    id: 'udang',
    name: 'Rengginang Udang',
    variant: 'Udang',
    subtitle: 'Varian Udang • Foto asli',
    price: 28000,
    priceDisplay: '28000',
    priceFormatted: 'Rp28.000',
    weight: '450',
    weightFormatted: '450 gr',
    status: 'Aktif',
    hasTransactions: false,
    image: '/images/products/rengginang-udang.jpg',
    description: 'Rengginang tradisional rasa udang'
  },
  {
    id: 'bawang',
    name: 'Rengginang Bawang',
    variant: 'Bawang',
    subtitle: 'Varian Bawang • Foto asli',
    price: 28000,
    priceDisplay: '28000',
    priceFormatted: 'Rp28.000',
    weight: '450',
    weightFormatted: '450 gr',
    status: 'Aktif',
    hasTransactions: false,
    image: '/images/products/rengginang-bawang.jpg',
    description: 'Rengginang renyah beraroma bawang putih alami'
  },
  {
    id: 'cumi',
    name: 'Rengginang Cumi',
    variant: 'Cumi',
    subtitle: 'Varian Cumi • Foto asli',
    price: 28000,
    priceDisplay: '28000',
    priceFormatted: 'Rp28.000',
    weight: '450',
    weightFormatted: '450 gr',
    status: 'Aktif',
    hasTransactions: false,
    image: '/images/products/rengginang-cumi.jpg',
    description: 'Rengginang spesial rasa cumi asli gurih'
  },
  {
    id: 'terasi',
    name: 'Rengginang Terasi',
    variant: 'Terasi',
    subtitle: 'Varian Terasi • Foto asli',
    price: 28000,
    priceDisplay: '28000',
    priceFormatted: 'Rp28.000',
    weight: '450',
    weightFormatted: '450 gr',
    status: 'Aktif',
    hasTransactions: false,
    image: '/images/products/rengginang-terasi.jpg',
    description: 'Rengginang tradisional rasa terasi khas Situbondo'
  }
];

export default function EditProduk() {
  const navigate = useNavigate();
  const { id } = useParams();

  // Target ID default ke 'udang' jika tidak dispesifikasikan (sesuai gambar mockup)
  const targetId = id || 'udang';

  // State autentikasi Owner
  const [isAuthorized, setIsAuthorized] = useState(false);
  const [isChecking, setIsChecking] = useState(true);
  const [isLoggingOut, setIsLoggingOut] = useState(false);

  // Ambil daftar produk dari localStorage atau default
  const [products, setProducts] = useState(() => {
    try {
      const saved = localStorage.getItem(STORAGE_KEY);
      if (saved) {
        return JSON.parse(saved);
      }
    } catch (e) {
      console.warn('Gagal membaca data produk:', e);
    }
    return DEFAULT_PRODUCTS;
  });

  // Cari produk yang sedang diedit
  const targetProduct =
    products.find((p) => p.id === targetId) ||
    products[0] ||
    DEFAULT_PRODUCTS[0];

  // State Formulir (Sesuai Persis dengan Form di Gambar Mockup)
  const [name, setName] = useState(targetProduct.name || 'Rengginang Udang');
  const [weight, setWeight] = useState(
    targetProduct.weight ? targetProduct.weight.replace(/[^0-9]/g, '') : '450'
  );
  const [price, setPrice] = useState(
    String(targetProduct.price || targetProduct.priceDisplay || '28000').replace(/[^0-9]/g, '') || '28000'
  );
  const [status, setStatus] = useState(targetProduct.status || 'Aktif');
  const [description, setDescription] = useState(
    targetProduct.description || 'Rengginang tradisional rasa udang'
  );
  const [image, setImage] = useState(
    targetProduct.image || '/images/products/rengginang-udang.jpg'
  );

  const handleImageUpload = (e) => {
    const file = e.target.files?.[0];
    if (!file) return;
    if (!file.type.startsWith('image/')) {
      setNotification({ type: 'error', message: 'File harus berupa gambar (JPG, PNG, WEBP).' });
      return;
    }
    if (file.size > 2 * 1024 * 1024) {
      setNotification({ type: 'error', message: 'Ukuran foto maksimal 2 MB.' });
      return;
    }
    const reader = new FileReader();
    reader.onloadend = () => {
      if (typeof reader.result === 'string') {
        setImage(reader.result);
      }
    };
    reader.readAsDataURL(file);
  };

  const [notification, setNotification] = useState(null);

  // Validasi sesi Owner langsung ke backend Golang
  useEffect(() => {
    const controller = new AbortController();

    const checkOwnerSession = async () => {
      try {
        const options = {
          method: 'GET',
          credentials: 'include',
          signal: controller.signal
        };

        const profileResponse = await fetch(`${API_URL}/api/pemilik/profil`, options);
        if (profileResponse.status === 401) {
          localStorage.removeItem('ownerAuth');
          navigate('/login', { replace: true });
          return;
        }

        const adminResponse = await fetch(`${API_URL}/api/admin/beranda`, options);
        if (adminResponse.status === 401 || adminResponse.status === 403) {
          localStorage.removeItem('ownerAuth');
          navigate('/login', { replace: true });
          return;
        }

        if (!controller.signal.aborted) {
          setIsAuthorized(true);
        }
      } catch (error) {
        if (error.name !== 'AbortError' && !controller.signal.aborted) {
          setIsAuthorized(false);
          navigate('/login-owner', { replace: true });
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

  // Handler Logout
  const handleLogout = async () => {
    if (isLoggingOut) return;
    setIsLoggingOut(true);

    try {
      await fetch(`${API_URL}/api/pemilik/keluar`, {
        method: 'POST',
        credentials: 'include'
      });
    } catch (e) {
      console.warn('Logout fallback:', e);
    } finally {
      localStorage.removeItem('ownerAuth');
      setIsAuthorized(false);
      navigate('/login', { replace: true });
      setIsLoggingOut(false);
    }
  };

  // Simpan Perubahan Produk
  const handleSubmit = (e) => {
    e.preventDefault();

    if (!name.trim()) {
      setNotification({ type: 'error', message: 'Nama produk wajib diisi.' });
      return;
    }

    const parsedWeight = parseInt(String(weight).replace(/[^0-9]/g, ''), 10);
    if (!String(weight).trim() || isNaN(parsedWeight) || parsedWeight <= 0) {
      setNotification({ type: 'error', message: 'Berat produk harus lebih dari 0 gram.' });
      return;
    }

    const cleanNumericPrice = parseInt(String(price).replace(/[^0-9]/g, ''), 10);
    if (!String(price).trim() || isNaN(cleanNumericPrice) || cleanNumericPrice <= 0) {
      setNotification({ type: 'error', message: 'Harga jual harus lebih dari Rp0.' });
      return;
    }

    const formattedPrice = 'Rp' + cleanNumericPrice.toLocaleString('id-ID');

    const updatedList = products.map((item) => {
      if (item.id === targetProduct.id) {
        return {
          ...item,
          name: name.trim(),
          weight: weight.trim(),
          weightFormatted: `${weight.trim()} gr`,
          price: cleanNumericPrice,
          priceDisplay: price.trim(),
          priceFormatted: formattedPrice,
          status: status,
          image: image,
          description: description.trim()
        };
      }
      return item;
    });

    try {
      localStorage.setItem(STORAGE_KEY, JSON.stringify(updatedList));
      setProducts(updatedList);
    } catch (err) {
      console.warn('Gagal menyimpan ke localStorage:', err);
    }

    setNotification({
      type: 'success',
      message: `Perubahan "${name.trim()}" berhasil disimpan!`
    });

    // Kembali ke halaman Kelola Produk setelah 1 detik
    setTimeout(() => {
      navigate('/admin/produk');
    }, 1000);
  };

  // Tombol Batal
  const handleCancel = () => {
    navigate('/admin/produk');
  };

  if (isChecking) {
    return (
      <div className="login-page">
        <div className="login-card">
          <div className="login-logo"><img src="/images/logo-putra-jaya.png" alt="Logo Putra Jaya" className="brand-logo-img" /></div>
          <h1 className="login-title">Memuat form edit</h1>
          <p className="login-subtitle">Memvalidasi akses Owner...</p>
        </div>
      </div>
    );
  }

  return (
    <div className="admin-layout">
      {/* Toast Notifikasi */}
      {notification && (
        <div className={`toast-notification ${notification.type}`}>
          {notification.type === 'success' ? (
            <CheckCircle size={18} />
          ) : (
            <AlertCircle size={18} />
          )}
          <span>{notification.message}</span>
        </div>
      )}

      {/* Sidebar Kiri Sesuai Gambar Mockup */}
      <AdminSidebar onLogout={handleLogout} isLoggingOut={isLoggingOut} />

      {/* Konten Utama Kanan (Sesuai Gambar Mockup Terbaru) */}
      <main className="admin-main">
        {/* Breadcrumb: Dashboard Owner / Kelola Produk */}
        <div className="admin-breadcrumb">
          Dashboard Owner / Kelola Produk
        </div>

        {/* Judul Halaman */}
        <div className="admin-header" style={{ marginBottom: '1rem' }}>
          <h1 className="admin-page-title" style={{ fontSize: '2.15rem' }}>
            Kelola produk
          </h1>
        </div>

        {/* Kontainer Luar Krem + Kartu Putih Sesuai Gambar Mockup */}
        <div className="product-edit-outer-container">
          <div className="product-edit-card">
            {/* Header di dalam Card */}
            <h2 className="product-edit-title">
              Edit produk — {name}
            </h2>
            <p className="product-edit-subtitle">
              Ubah informasi dasar produk dan status varian.
            </p>

            {/* Formulir Edit Produk Sesuai Mockup */}
            <form onSubmit={handleSubmit} noValidate>
              <div className="edit-form-grid">
                {/* Kolom 1: Nama produk */}
                <div className="edit-form-group">
                  <label className="edit-form-label">Nama produk</label>
                  <input
                    type="text"
                    className="edit-form-input"
                    value={name}
                    onChange={(e) => setName(e.target.value)}
                  />
                </div>

                {/* Kolom 2: Berat (gram) */}
                <div className="edit-form-group">
                  <label className="edit-form-label">Berat (gram)</label>
                  <input
                    type="text"
                    className="edit-form-input"
                    value={weight}
                    onChange={(e) => setWeight(e.target.value)}
                  />
                </div>

                {/* Kolom 3: Harga jual (Rp) */}
                <div className="edit-form-group">
                  <label className="edit-form-label">Harga jual (Rp)</label>
                  <input
                    type="text"
                    className="edit-form-input"
                    value={price}
                    onChange={(e) => setPrice(e.target.value)}
                  />
                </div>

                {/* Kolom 4: Status produk */}
                <div className="edit-form-group">
                  <label className="edit-form-label">Status produk</label>
                  <select
                    className="edit-form-select"
                    value={status}
                    onChange={(e) => setStatus(e.target.value)}
                  >
                    <option value="Aktif">Aktif</option>
                    <option value="Nonaktif">Nonaktif</option>
                  </select>
                </div>
              </div>

              {/* Baris Penuh: Deskripsi */}
              <div className="edit-form-full">
                <div className="edit-form-group">
                  <label className="edit-form-label">Deskripsi</label>
                  <input
                    type="text"
                    className="edit-form-input"
                    value={description}
                    onChange={(e) => setDescription(e.target.value)}
                  />
                </div>
              </div>

              {/* Baris Penuh: Foto Produk */}
              <div className="edit-form-full" style={{ marginTop: '0.5rem' }}>
                <div className="edit-form-group">
                  <label className="edit-form-label">Foto produk</label>
                  <div style={{ display: 'flex', gap: '1.25rem', alignItems: 'center', flexWrap: 'wrap', marginTop: '0.25rem' }}>
                    <img
                      src={image}
                      alt={name || 'Preview produk'}
                      style={{
                        width: '88px',
                        height: '88px',
                        objectFit: 'cover',
                        borderRadius: '12px',
                        border: '1px solid #E5DCD2',
                        backgroundColor: '#FAF6EF'
                      }}
                    />
                    <div style={{ flex: 1, minWidth: '220px', display: 'flex', flexDirection: 'column', gap: '0.65rem' }}>
                      <div className="photo-selection-grid">
                        {[
                          { label: 'Udang', src: '/images/products/rengginang-udang.jpg' },
                          { label: 'Bawang', src: '/images/products/rengginang-bawang.jpg' },
                          { label: 'Cumi', src: '/images/products/rengginang-cumi.jpg' },
                          { label: 'Terasi', src: '/images/products/rengginang-terasi.jpg' }
                        ].map((opt) => (
                          <button
                            key={opt.label}
                            type="button"
                            className={`photo-option-btn ${image === opt.src ? 'selected' : ''}`}
                            onClick={() => setImage(opt.src)}
                          >
                            <img src={opt.src} alt={opt.label} />
                            <span>{opt.label}</span>
                          </button>
                        ))}
                      </div>
                      <label className="upload-file-label" style={{ width: 'fit-content' }}>
                        <Upload size={15} />
                        <span>Unggah foto baru dari perangkat</span>
                        <input
                          type="file"
                          accept="image/*"
                          onChange={handleImageUpload}
                          style={{ display: 'none' }}
                        />
                      </label>
                    </div>
                  </div>
                </div>
              </div>

              {/* Tombol Aksi: Batal dan Simpan perubahan */}
              <div className="edit-form-actions">
                <button
                  type="button"
                  className="btn-edit-cancel"
                  onClick={handleCancel}
                >
                  Batal
                </button>
                <button
                  type="submit"
                  className="btn-edit-save"
                >
                  Simpan perubahan
                </button>
              </div>
            </form>
          </div>
        </div>
      </main>
    </div>
  );
}
