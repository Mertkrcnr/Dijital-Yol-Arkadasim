# MONETIZATION & FİYATLANDIRMA PLANI

## 1. Konumlandırma

**Değer önerisi:** "Çocuğunuzun dijital yolda ilk arkadaşının, kimsenin verisini toplamayan güvenli hâli."

Rakip eğitici uygulamaların çoğu reklamla para kazanır ve çocuk verisini üçüncü taraflara iletir. Dijital Yol Arkadaşım'ın ayırt edici yönü: **reklamsız + ağa bağlı olmayan + veli denetimli**. Bu üçlü, fiyatlandırma gücünün kaynağıdır.

## 2. Ürün Katmanları

| Katman | İçerik | Fiyat | Hedef |
|---|---|---|---|
| **Ücretsiz** | 3 ders (kesirler, zaman, dostluk) · Zeki temel sohbet · Kalkan · rozet/XP | 0 TL | Deneme dönüşümü |
| **Tam Sürüm (tek seferlik)** | Tüm dersler · tüm rozetler · veli raporu geçmişi · yeni ders güncellemeleri | 149 TL tek seferlik | Bireysel aileler |
| **Aile Paketi** | Tam sürüm + 3 çocuk profili + karşılaştırmalı veli raporu | 249 TL tek seferlik | Kardeşli aileler |
| **Okul/Sınıf Lisansı** | 30 öğrenci profili + öğretmen paneli + PDF raporlar + kurulum desteği | 4.900 TL/yıl | Özel okullar, kurslar |

## 3. Tek Seferlik Satın Alma Nedeni (abonelik değil)

1. **Aile beklentisi:** 8–12 yaş ürünlerinde aileler abonelik yorgunluğu yaşıyor; tek seferlik fiyat, mağaza dönüşüm oranını artırır.
2. **Families Policy uyumu:** Google Play, çocuklara yönelik uygulamalarda IAP'lerde veli onayı akışı ister — tek seferlik basit akış, uyumu kolaylaştırır.
3. **Güncelleme geliri:** Yeni ders paketleri "İçerik Paketi" olarak ayrı satılabilir (bkz. §5).

## 4. Ücretsiz → Ücretli Dönüşüm Mekanikleri

- Ücretsiz sürümde 3. ders sonunda "kilit" ekranı: masal karakteri vedalaşır, tam sürüm rozetini (Altın Yol Arkadaşı) gösterir.
- Kalkan olayı gerçekleştiğinde veli paneli, olayın **tam raporunu görmek için** tam sürümü önerir (ilk olay her zaman ücretsiz gösterilir).
- Günlük seri 7 güne ulaştığında 7. gün rozeti tam sürüm tanıtımıyla açılır.

## 5. İçerik Paketleri (genişleme geliri)

| Paket | Konu | Hedef Fiyat |
|---|---|---|
| "Uzay Paketi" | 5 ek fen dersi + gezegen rozetleri | 29 TL |
| "Para Okuryazarlığı" | 4 ders (tasarruf, faiz, bütçe) + Maxi Zeki modülü | 39 TL |
| "Dijital Vatandaşlık II" | 4 ders (siber zorbalık, dijital ayak izi, telif, haber doğrulama) | 39 TL |

## 6. B2B: Okul Lisansı Kanalları

- MEB okullarına "veli-öğretmen toplantısı demo seti" (sınırsız ücretsiz öğretmen hesabı + sınıf denemesi).
- Özel okul satışı: doğrudan okul yönetimi + ders zenginleştirme programlarına ortaklık.
- TED/koza gibi zincirler için yıllık site lisansı (müzakere konusu).

## 7. Yasal ve Mağaza Uyumu Notları

- Google Play **Families Policy**: çocuklara yönelik uygulamalarda reklam yasak — reklam modeli hiçbir zaman kullanılmayacak (bu, ürün vaadinin parçası).
- IAP entegrasyonu eklenirken: `com.android.billingclient` + veli onay diyaloğu; Ürün Adı/ikon "sadece çocuk" işaretlemesi Play Console'da yapılmalı.
- KVKK: IAP işlenmesi Google üzerinden olduğu için ek veri işlenmez; gizlilik politikası güncellenmeli (PRIVACY.md §3 aynen kalır).

## 8. Yol Haritası (gelir sırasına göre)

1. Play Store'da ücretsiz lansman → organik indirme + yorum birikimi (2-4 hafta)
2. v1.1: tek seferlik tam sürüm IAP etkinleştir
3. v1.2: ilk içerik paketi (Uzay Paketi)
4. B2B pilot: 2-3 özel okul ile sınıf lisansı pilotu
5. Aile Paketi + Okul Lisansı genel satış
