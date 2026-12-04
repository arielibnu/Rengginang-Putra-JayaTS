import React from 'react';
import { Link } from 'react-router-dom';
import { MapPin, Phone } from 'lucide-react';
import { BUSINESS_CONFIG } from '../config/business';

export default function Footer({ onOpenContact }) {
  const scrollToTop = () => {
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  return (
    <footer className="footer-dark" role="contentinfo">
      <div className="container">
        <div className="footer-inner">
          {/* Sisi Kiri: Identitas Usaha */}
          <div>
            <div className="footer-brand-title">{BUSINESS_CONFIG.name}</div>
            <div className="footer-brand-desc">Camilan tradisional khas Situbondo — Produksi {BUSINESS_CONFIG.producer}</div>
            <div
              style={{
                display: 'flex',
                flexWrap: 'wrap',
                gap: '0.65rem 1.25rem',
                marginTop: '0.75rem',
                fontSize: '0.85rem',
                color: '#E5D8C8'
              }}
            >
              <span style={{ display: 'inline-flex', alignItems: 'center', gap: '0.4rem' }}>
                <MapPin size={14} />
                <span>Jl. KH. Sajad, Bangselok, {BUSINESS_CONFIG.location}</span>
              </span>
              <a
                href={`https://api.whatsapp.com/send?phone=${(BUSINESS_CONFIG.whatsappNumber || '6287844538339').replace(/[^0-9]/g, '')}`}
                target="_blank"
                rel="noopener noreferrer"
                style={{
                  display: 'inline-flex',
                  alignItems: 'center',
                  gap: '0.4rem',
                  color: '#E5D8C8',
                  textDecoration: 'none'
                }}
              >
                <Phone size={14} />
                <span>+6287844538339</span>
              </a>
            </div>
          </div>

          {/* Sisi Kanan: Navigasi Ringkas */}
          <ul className="footer-nav-row">
            <li>
              <Link to="/" className="footer-nav-item" onClick={scrollToTop}>
                Beranda
              </Link>
            </li>
            <li>
              <Link to={BUSINESS_CONFIG.routes.catalog} className="footer-nav-item">
                Produk
              </Link>
            </li>
            <li>
              <Link to="/cek-pesanan" className="footer-nav-item" onClick={scrollToTop}>
                Cek Pesanan
              </Link>
            </li>
            <li>
              <button 
                type="button" 
                className="footer-nav-item"
                onClick={onOpenContact}
              >
                Kontak
              </button>
            </li>
          </ul>
        </div>
      </div>
    </footer>
  );
}
