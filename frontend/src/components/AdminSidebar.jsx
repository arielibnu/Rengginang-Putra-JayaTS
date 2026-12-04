import React, { useState, useEffect } from 'react';
import { Link, useLocation, useNavigate } from 'react-router-dom';
import {
  Circle,
  Square,
  LayoutList,
  Diamond,
  ShoppingBag,
  Receipt,
  FileText,
  Menu,
  X
} from 'lucide-react';

const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8080';

function detectActiveMenu(pathname) {
  if (pathname.startsWith('/admin/produk')) return 'produk';
  if (pathname.startsWith('/admin/stok') || pathname.startsWith('/admin/persediaan') || pathname.startsWith('/admin/data-stok')) return 'stok';
  if (pathname.startsWith('/admin/biaya') || pathname.startsWith('/admin/modal') || pathname.startsWith('/admin/pengeluaran')) return 'biaya';
  if (pathname.startsWith('/admin/pesanan') || pathname.startsWith('/owner/pesanan')) return 'pesanan';
  if (pathname.startsWith('/admin/penjualan-offline') || pathname.startsWith('/admin/offline') || pathname.startsWith('/admin/kasir')) return 'penjualan-offline';
  if (pathname.startsWith('/admin/laporan') || pathname.startsWith('/owner/laporan') || pathname.startsWith('/admin/estimasi-keuntungan')) return 'laporan';
  return 'ringkasan';
}

export default function AdminSidebar({
  activeMenu,
  newOrdersCount = 0,
  onLogout,
  isLoggingOut: externalLoggingOut
}) {
  const location = useLocation();
  const navigate = useNavigate();
  const [internalLoggingOut, setInternalLoggingOut] = useState(false);
  const [isMobileOpen, setIsMobileOpen] = useState(false);

  useEffect(() => {
    setIsMobileOpen(false);
  }, [location.pathname]);

  const handleNav = (path) => {
    setIsMobileOpen(false);
    navigate(path);
  };

  const currentMenu = activeMenu || detectActiveMenu(location.pathname);
  const isLoggingOut = externalLoggingOut ?? internalLoggingOut;

  const handleLogout = async () => {
    if (onLogout) {
      await onLogout();
      return;
    }

    setInternalLoggingOut(true);
    try {
      await fetch(`${API_URL}/api/pemilik/keluar`, {
        method: 'POST',
        credentials: 'include'
      });
    } catch {
      // Abaikan error jaringan saat logout
    } finally {
      setInternalLoggingOut(false);
      navigate('/login', { replace: true });
    }
  };

  return (
    <>
      {/* Top Bar Mobile untuk membuka Drawer Sidebar */}
      <div className="admin-mobile-topbar">
        <button
          type="button"
          className="admin-mobile-menu-btn"
          onClick={() => setIsMobileOpen(true)}
          aria-label="Buka menu admin"
        >
          <Menu size={20} />
          <span>Menu</span>
          {newOrdersCount > 0 && (
            <span className="admin-mobile-badge">{newOrdersCount}</span>
          )}
        </button>

        <div className="admin-mobile-brand">
          <div className="sidebar-logo" style={{ width: 32, height: 32 }}>
            <img src="/images/logo-putra-jaya.png" alt="Logo Putra Jaya" className="brand-logo-img" />
          </div>
          <span>PUTRA JAYA</span>
        </div>
      </div>

      {/* Backdrop Drawer Mobile */}
      {isMobileOpen && (
        <div
          className="admin-sidebar-backdrop"
          onClick={() => setIsMobileOpen(false)}
          aria-hidden="true"
        />
      )}

      <aside className={`admin-sidebar ${isMobileOpen ? 'is-open' : ''}`}>
        <div>
          <div className="sidebar-brand" style={{ justifyContent: 'space-between' }}>
            <div style={{ display: 'flex', alignItems: 'center', gap: '0.75rem' }}>
              <div className="sidebar-logo">
                <img src="/images/logo-putra-jaya.png" alt="Logo Putra Jaya" className="brand-logo-img" />
              </div>
              <div>
                <div className="sidebar-brand-name">PUTRA JAYA</div>
                <div className="sidebar-brand-sub">Dashboard Owner</div>
              </div>
            </div>
            <button
              type="button"
              className="sidebar-close-btn"
              onClick={() => setIsMobileOpen(false)}
              aria-label="Tutup menu admin"
            >
              <X size={20} />
            </button>
          </div>

          <ul className="sidebar-menu">
            <li>
              <div
                className={`sidebar-item ${currentMenu === 'ringkasan' ? 'active' : ''}`}
                onClick={() => handleNav('/admin/dashboard')}
              >
                <Circle size={16} />
                <span>Dashboard Admin</span>
              </div>
            </li>
            <li>
              <div
                className={`sidebar-item ${currentMenu === 'produk' ? 'active' : ''}`}
                onClick={() => handleNav('/admin/produk')}
              >
                <Square size={16} />
                <span>Kelola Produk</span>
              </div>
            </li>
            <li>
              <div
                className={`sidebar-item ${currentMenu === 'stok' ? 'active' : ''}`}
                onClick={() => handleNav('/admin/stok')}
              >
                <LayoutList size={16} />
                <span>Data Stok</span>
              </div>
            </li>
            <li>
              <div
                className={`sidebar-item ${currentMenu === 'biaya' ? 'active' : ''}`}
                onClick={() => handleNav('/admin/biaya')}
              >
                <Diamond size={16} />
                <span>Modal & Biaya</span>
              </div>
            </li>
            <li>
              <div
                className={`sidebar-item ${currentMenu === 'pesanan' ? 'active' : ''}`}
                onClick={() => handleNav('/admin/pesanan')}
                style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between' }}
              >
                <div style={{ display: 'flex', alignItems: 'center', gap: '0.65rem' }}>
                  <ShoppingBag size={16} />
                  <span>Pesanan</span>
                </div>
                {newOrdersCount > 0 && (
                  <span
                    style={{
                      backgroundColor: '#FDE68A',
                      color: '#78350F',
                      padding: '0.15rem 0.5rem',
                      borderRadius: '9999px',
                      fontSize: '0.75rem',
                      fontWeight: 700
                    }}
                  >
                    {newOrdersCount} Baru
                  </span>
                )}
              </div>
            </li>
            <li>
              <div
                className={`sidebar-item ${currentMenu === 'penjualan-offline' ? 'active' : ''}`}
                onClick={() => handleNav('/admin/penjualan-offline')}
              >
                <Receipt size={16} />
                <span>Penjualan Offline</span>
              </div>
            </li>
            <li>
              <div
                className={`sidebar-item ${currentMenu === 'laporan' ? 'active' : ''}`}
                onClick={() => handleNav('/admin/laporan')}
              >
                <FileText size={16} />
                <span>Laporan</span>
              </div>
            </li>
          </ul>
        </div>

        <div className="sidebar-footer">
          <Link to="/" className="sidebar-footer-link" onClick={() => setIsMobileOpen(false)}>
            Buka website publik &rsaquo;
          </Link>

          <button
            type="button"
            onClick={handleLogout}
            disabled={isLoggingOut}
            className="sidebar-footer-link"
            style={{ color: '#A92631' }}
          >
            {isLoggingOut ? 'Memproses logout...' : 'Keluar'}
          </button>
        </div>
      </aside>
    </>
  );
}
