import React from 'react';
import { BUSINESS_CONFIG } from '../config/business';

export default function WhyChooseUs() {
  return (
    <section id="tentang" className="why-section">
      <div className="container">
        <div className="why-banner-card">
          <div style={{ marginBottom: '1.75rem', maxWidth: '780px' }}>
            <span
              style={{
                display: 'inline-block',
                fontSize: '0.78rem',
                fontWeight: 700,
                letterSpacing: '0.08em',
                textTransform: 'uppercase',
                color: '#8B5E3C',
                marginBottom: '0.4rem'
              }}
            >
              Tentang {BUSINESS_CONFIG.name}
            </span>
            <h2 className="why-title" style={{ marginBottom: '0.65rem' }}>
              Mengapa pilih Putra Jaya?
            </h2>
            <p
              style={{
                color: '#5C4338',
                fontSize: '0.96rem',
                lineHeight: 1.65,
                margin: 0
              }}
            >
              {BUSINESS_CONFIG.aboutIntro}
            </p>
          </div>

          <div className="why-points-grid">
            {BUSINESS_CONFIG.features.map((feat) => (
              <div key={feat.number} className="why-point-item" style={{ alignItems: 'flex-start' }}>
                <span className="why-number-circle" style={{ flexShrink: 0 }}>{feat.number}</span>
                <div>
                  <h3 className="why-item-title">{feat.title}</h3>
                  <p className="why-item-desc" style={{ lineHeight: 1.55 }}>{feat.desc}</p>
                </div>
              </div>
            ))}
          </div>
        </div>
      </div>
    </section>
  );
}

