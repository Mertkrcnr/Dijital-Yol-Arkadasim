# Dijital Yol Arkadaşım

<p align="center">
  <img src="docs/img/ekran_dersler.png" width="180" alt="Dersler ekranı"/>
  <img src="docs/img/ekran_zeki.png" width="180" alt="Zeki Bulut ekranı"/>
  <img src="docs/img/ekran_rozetler.png" width="180" alt="Rozetler ekranı"/>
</p>

İlkokul çağındaki çocuklar için Türkçe dijital güvenlik ve yapay zekâ okuryazarlığı uygulaması.
Çocuğu *gözeterek korumak* yerine, riskli durumları senaryolarda yaşatarak **kendi karar
mekanizmasını** geliştirmeyi hedefler. Alt Tema 3 — Adil ve Güçlü Eğitim Ekosistemi
kapsamında: Dijital Okuryazarlık + Adil Yapay Zekâ.

## Öne Çıkanlar

| | |
|---|---|
| 📚 **21 ders** | 6 yapay zekâ + 6 siber zorbalık + 3 dijital okuryazarlık + 6 temel araç — öykü + quiz modeli, MEB kazanım eşleşmeli |
| 🎬 **22 video** | Dersleri pekiştiren kısa anlatımlar |
| 🛡️ **10 kalkan** | Senaryo temelli risk eğitimi: zorbalık mesajı, kişisel bilgi isteme, yabancı temas… |
| 🤖 **Zeki Bulut** | Yaşa uyarlanan yapay zekâ mentoru (Mini / Midi / Maxi) — hibrit mimari |
| 🏅 **17 rozet + XP** | Günlük seriyle içsel motivasyon tasarımı |
| 🌐 **%100 Türkçe** | Tüm içerik ve arayüz |

## Adil Yapay Zekâ İlkesi

- **Hibrit zekâ:** İnternet varken Gemini bulut katmanı, yokken cihaz içi kural motoru devreye
  girer. Mentor desteği internet erişimine şart edilmez.
- **Veriminimum:** Kalıcı sohbet geçmişi tutulmaz; profil yok, reklam hedeflemesi yok.
- **Erişim:** Ücretsiz dağıtım, düşük donanımda çalışma, çevrimdışı ders içeriği.

## Mimari

```
mobile/dya_app          Flutter (Dart) — Android uygulaması
 ├─ lib/data*.dart      21 ders içeriği + MEB kazanım eşleşmeleri
 ├─ lib/store.dart      Durum yönetimi + AI sağlayıcı katmanı (Gemini/OpenRouter)
 ├─ lib/secrets.dart    Anahtar YOK — --dart-define ile build-time enjeksiyon
 ├─ lib/screens.dart    Tüm ekranlar (ders, quiz, rozet, profil, Zeki sohbet)
 └─ test/store_test.dart  33 birim testi
```

## Derleme

```bash
cd mobile/dya_app
flutter pub get
flutter analyze
flutter test
flutter build apk --release   --dart-define=DYA_AI_KEY=SENIN_ANAHTARIN
```

> Güvenlik: Depoya hiçbir API anahtarı commit edilmez. Anahtar build sırasında
> `--dart-define=DYA_AI_KEY=...` ile verilir veya uygulama içinden girilir.
> (APK içinde gömülü anahtar demo/juri build'i içindir; production'da proxy arkasına alınmalıdır.)

## Doğrulama

- ✅ 33/33 birim testi
- ✅ `flutter analyze` — 0 uyarı
- ✅ Release APK gerçek cihazda kurulup ekran kaydıyla doğrulandı
- ✅ Demo videosu + teknik sunum jüri sürecinde kullanıldı

## Ekip

- **Mert Karaçınar** — [Mertkrcnr](https://github.com/Mertkrcnr) · Proje lideri, donanım & yazılım mimarisi
- **Bahar Yıldız** — [bahar-git4](https://github.com/bahar-git4) · Geliştirme katkısı

## Lisans

Bu proje [LICENSE.md](mobile/dya_app/LICENSE.md) altında lisanslanmıştır.
