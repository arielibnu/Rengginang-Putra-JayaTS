import React, { useEffect } from 'react';
import { useLocation } from 'react-router-dom';
import Hero from '../components/Hero';
import FlavorPreview from '../components/FlavorPreview';
import WhyChooseUs from '../components/WhyChooseUs';

export default function Home({ onOpenContact }) {
  const location = useLocation();

  useEffect(() => {
    if (location.state?.scrollTo === 'tentang' || location.hash === '#tentang') {
      const el = document.getElementById('tentang');
      if (el) {
        setTimeout(() => {
          el.scrollIntoView({ behavior: 'smooth' });
        }, 50);
      }
    } else {
      window.scrollTo({ top: 0, behavior: 'smooth' });
    }
  }, [location]);

  return (
    <main>
      {/* 1. Hero Section */}
      <Hero onOpenContact={onOpenContact} />

      {/* 2. Varian Rengginang */}
      <FlavorPreview />

      {/* 3. Mengapa Pilih Putra Jaya? */}
      <WhyChooseUs />
    </main>
  );
}
