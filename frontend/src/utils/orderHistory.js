const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:8080';

/**
 * Mengambil kunci scope riwayat pesanan berdasarkan sesi pelanggan saat ini.
 * Pelanggan login mendapat scope "user_<id>", sedangkan tamu (guest) mendapat "guest".
 */
export async function getOrderHistoryScope() {
  try {
    const res = await fetch(`${API_URL}/api/pelanggan/profil`, {
      method: 'GET',
      credentials: 'include'
    });
    if (res.ok) {
      const data = await res.json();
      const userId = data?.pelanggan?.id || data?.pelanggan?.email;
      if (userId) {
        return `user_${String(userId)}`;
      }
    }
  } catch {
    // Abaikan error jaringan, fallback ke guest
  }
  return 'guest';
}

export async function saveOrderToHistory(nomorPesanan) {
  if (!nomorPesanan || nomorPesanan === 'PJ-DEMO-0001') return;
  try {
    const scope = await getOrderHistoryScope();
    const key = `riwayatNomorPesanan_${scope}`;
    const prevHist = JSON.parse(localStorage.getItem(key) || '[]');
    const nextHist = [
      nomorPesanan,
      ...prevHist.filter((n) => n !== nomorPesanan)
    ].slice(0, 20);
    localStorage.setItem(key, JSON.stringify(nextHist));
  } catch {
    // Abaikan error localStorage
  }
}

export async function getOrderHistoryNumbers() {
  try {
    const scope = await getOrderHistoryScope();
    const key = `riwayatNomorPesanan_${scope}`;
    const hist = JSON.parse(localStorage.getItem(key) || '[]');
    return Array.isArray(hist)
      ? hist.filter((n) => typeof n === 'string' && n.trim() !== '' && n !== 'PJ-DEMO-0001')
      : [];
  } catch {
    return [];
  }
}
