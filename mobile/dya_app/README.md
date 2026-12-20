# Dijital Yol Arkadaşım 📱

**8–12 yaş çocuklar için çevrimdışı çalışan eğitici mobil uygulama** — masal temelli dersler, kişisel yapay zekâ arkadaşı "Zeki", dijital güvenlik kalkanı, rozet/XP motivasyon sistemi ve veli paneli.

> Flutter ile geliştirildi · %100 çevrimdışı · Reklamsız · Veri cihazdan çıkmaz

---

## ✨ Özellikler

| Modül | Açıklama |
|---|---|
| 🧭 **Seviye Testi** | 5 soruluk adaptif test ile Mini (1–4), Midi (5–8) veya Maxi (lise) moduna yerleştirme |
| 📚 **Dersler** | Masal formatında dersler + her ders sonunda 3–5 soruluk quiz; doğru cevapta açıklama |
| 🎬 **Animasyonlu Ders Videoları** | Her derse özel, seviyeye göre kurgulanan (mini/midi/maxi) animasyonlu hikâye videoları — tamamen cihaz içinde, internet yok |
| 🧠 **Yeni Konu Paketi** | Siber zorbalık, dijital okuryazarlık, teknolojiyi bilinçli kullanma ve yapay zekâ okuryazarlığı dersleri (MEB kazanım eşlemeli) |
| 🦊 **Zeki** | Kişiliği moda göre değişen yapay zekâ sohbet arkadaşı: matematik çözücü, konu bilgi tabanı, doğal dil yanıtları |
| 🛡️ **Kalkan** | Zehirli içerik/söylenti/duygusal baskı tespiti — anında uyarı + veli paneline kayıt; siber zorbalık durumunda "Üç adım kuralı" yönlendirmesi |
| 🏆 **Rozet & XP** | 9 rozet, XP seviyeleri (Tohum → Fidan → Çiçek → Ağaç), günlük seri (streak) takibi |
| 👨‍👩‍👧 **Veli Paneli** | PIN korumalı; XP, tamamlanan dersler, Kalkan olayları ve sohbet akışı raporu |
| 📥 **Çevrimdışı İndirme** | Dersler cihaza kaydedilir; uçak modunda tam çalışır |
| 💾 **Kalıcılık** | Tüm ilerleme `shared_preferences` ile cihazda saklanır; uygulama kaldığı yerden devam eder |

## 🚀 Hızlı Başlangıç

### Gereksinimler
- Flutter SDK 3.50+ (`flutter doctor` temiz olmalı)
- Android SDK (API 33+) + JDK 21

### Derleme
```bash
cd dya_app
flutter pub get
flutter analyze        # 0 issue
flutter test           # 19/19 geçer
flutter build apk --release   # → build/app/outputs/flutter-apk/app-release.apk
```

### Çalıştırma (cihaz/emülatör)
```bash
flutter run
```

## 📂 Proje Yapısı

```
dya_app/
├── lib/
│   ├── main.dart      # Uygulama girişi, tema, onboarding akışı
│   ├── data.dart      # Ders/quiz/Zeki KB/rozet veri katmanı
│   ├── data_cyber.dart # Animasyonlu video senaryoları + siber zorbalık/AI/dijital okuryazarlık dersleri
│   ├── store.dart     # Durum yönetimi, kalıcılık, XP/rozet motoru, Zeki motoru
│   └── screens.dart   # Tüm ekranlar (Bugün, Dersler, Video oynatıcı, Zeki, Rozet, Profil, Veli)
└── test/
    └── store_test.dart  # 19 birim testi (veri, motor, kalıcılık, video, siber zorbalık)
```

## 🎯 Hedef Kitle

8–12 yaş arası çocuklar ve onların velileri. Tüm arayüz ve içerik Türkçe; yaş grubuna göre üç dil/persona modu.

## 🔒 Gizlilik

- Uygulama **ağa hiç bağlanmaz** — izin gerektirmez, veri toplamaz. Animasyonlu ders videoları dâhil tüm içerik cihaz içindedir.
- Tüm veriler yalnızca cihazda (`shared_preferences`) saklanır.
- Veli paneli PIN ile korunur; sohbet kayıtları yalnızca veli erişimine açıktır.
- Detaylar: [PRIVACY.md](PRIVACY.md)

## 💰 Sürüm Planı

| Sürüm | Kapsam | Fiyat |
|---|---|---|
| **Ücretsiz** | 3 ders, tüm Zeki temel özellikler, Kalkan | 0 TL |
| **Tam Sürüm** | Tüm dersler, rozet koleksiyonu, veli raporu geçmişi | Tek seferlik satın alma |
| **Okul Lisansı** | Sınıf yönetimi + raporlama (B2B) | Yıllık |

Detaylar: [MONETIZATION.md](MONETIZATION.md)

## 🎓 Resmî Uyum (MEB)

MEB uyum dokümanı, kazanım eşleştirmeleri ve okul kurulum bilgileri: [MEB_UYUM.md](MEB_UYUM.md)

## 🛒 Mağaza Metinleri

Google Play listing metinleri: [STORE_LISTING.md](STORE_LISTING.md)

## 📄 Lisans

Bu proje özel mülkiyettir — [LICENSE.md](LICENSE.md) dosyasına bakınız.

## 🏗️ Kurulum & Derleme Detayları

Ortam kurulumu, JDK/SDK bağlama ve derleme adımları: [BUILD.md](BUILD.md)
