# MEB ve Resmî Uyum Dokümanı — Dijital Yol Arkadaşım

Bu doküman, **Dijital Yol Arkadaşım** uygulamasının Millî Eğitim Bakanlığı (MEB) ve resmî kurum süreçleriyle uyumunu, içerik-esas denetimlerini ve okul satış süreçlerinde sunulacak teknik bilgileri tek yerde toplar. Sürüm: 1.1 — Aralık 2026. (Yapay zekâ modülü derinleştirildi: 14 konuluk AI bilgi tabanı, genişletilmiş ders ve videolar, yeni kalkan senaryoları ve rozetler)

---

## 1. Uygulamanın Resmî Tanımı

- **Ürün adı:** Dijital Yol Arkadaşım
- **Hedef kitle:** 8–12 yaş öğrenciler (Mini: 1–4. sınıf, Midi: 5–8. sınıf, Maxi: lise)
- **Amaç:** Dijital okuryazarlık, teknolojiyi bilinçli kullanma, siber zorbalıkla mücadele ve yapay zekâ okuryazarlığı konularını masal-anlatım, animasyonlu ders videoları ve kişisel AI arkadaşı "Zeki" ile kazandırmak.
- **Teknoloji:** Flutter (Android), %100 çevrimdışı çalışma, hiçbir ağ izni yok.

## 2. Temel Veri ve Güvenlik Garantileri (KVKK uyumlu)

1. **Kişisel veri toplamaz:** Kayıt, üyelik, kimlik, e-posta, konum, kamera/mikrofon bilgisi toplamaz. Çocuk kendi belirlediği takma adla çalışır.
2. **Veri cihazdan çıkmaz:** Tüm veriler `shared_preferences` ile yalnızca cihazda tutulur; sunucu, bulut, analitik ve reklam SDK'sı yoktur.
3. **Ağ erişimi yok:** Uygulama hiçbir uç noktaya bağlanmaz; uçak modunda tam kapasite çalışır. Ders videoları dâhil tüm içerik cihaz içindedir (dış bağlantı/URL yoktur).
4. **Veli denetimi:** PIN korumalı veli paneli; sohbet kayıtları, Kalkan olayları, XP ve ders/video takibi yalnızca veli erişimindedir.
5. **Silme hakkı:** Tek dokunuşla tüm veriler silinebilir (KVKK m.7 silme hakkı ile uyumlu).

## 3. Uyum Sağlanan Alanlar

| Alan | Uyum noktası |
|---|---|
| KVKK (6698 sayılı Kanun) | Veri minimalizasyonu, cihaz-içi saklama, veli denetimi, silme hakkı |
| MEB okul cihazı kullanım ilkeleri | Reklam yok; dış bağlantı olmadığı için okul ağı riski oluşturmaz |
| Seçmeli "Dijital Okuryazarlık" dersi kazanımları | §4.1 eşleştirme tablosu |
| Ortaokul "Bilişim Teknolojileri ve Yazılım" dersi kazanımları | Bilinçli teknoloji kullanımı + siber güvenlik farkındalığı |
| Siber zorbalıkla mücadele farkındalık çalışmaları | Kalkan modülü + 3 seviyeli siber zorbalık ders serisi + yönlendirme senaryoları |
| Çocukların dijital ortamda korunması ilkeleri | Yaşa uygun içerik; zararlı içerik simülasyonları yalnızca koruyucu-öğretici bağlamda; dış içerik yok |
| Reklam ve ticari içerik ilkeleri | Uygulama içinde hiçbir reklam, yönlendirme veya ticari bağlantı yoktur |

> **Önemli not:** Bu tablodaki alan adları genel uyum başlıklarıdır; resmî başvuru öncesi güncel yönetmelik ve kazanım metinleri MEB güncel yayımlarıyla karşılaştırılmalıdır. Bu doküman uygulama içeriğinin resmî onay/akreditasyon belgesi değildir; okul ve kurum satış süreçlerinde **destekleyici teknik belge** olarak sunulur.

## 4. Konu → Kazanım Eşleştirme (özet)

### 4.1 Dijital Okuryazarlık / Teknolojiyi Bilinçli Kullanma
| Ders | Kazanım (özet) |
|---|---|
| Şifremi Kimse Bilemez | Kişisel verileri koruma; güçlü şifre oluşturma |
| Çevrimiçi Nazik Olmak | Dijital vatandaşlık: çevrimiçi nezaket ve empati |
| Sahte Haber Dedektifi | Çevrimiçi bilgiyi doğrulama; kaynağı sorgulama |
| Uçak Modu Kardeşi | Ekran süresi bilinci; teknolojiyi dengeleyerek kullanma |
| Yapay Zekâ Yardımcım | Yapay zekâyı öğrenmeye destek araç olarak kullanma |
| Zeki'nin Sırrı | AI çıktılarını sorgulama; insan denetiminin gerekliliği |

### 4.2 Siber Zorbalık Ders Serisi (seviyeye göre)
| Seviye | Ders | Kazanım (özet) |
|---|---|---|
| Mini | Cesur Kartalın Sözü | Zorbalığı tanıma; yetişkine söyleme cesareti |
| Midi | Ekran Arkasındaki İsim | Sanal kimlik/kayıtsız hesap riskleri; kanıt toplama (ekran görüntüsü) ve yetişkine bildirme |
| Maxi | Sessiz Duvar | Kalabalık zorbalığı, sessiz tanıklık ve kırma (bystander) sorumluluğu |

İlgili Zeki yönlendirme senaryoları: "bana zorbalık yapılıyor" — Üç adım kuralı (Söyle → Kaydet → Yetişkine götür).

### 4.3 Yapay Zekâ Okuryazarlığı (derinleştirilmiş modül)
| Seviye | Ders | Kazanım (özet) |
|---|---|---|
| Mini | Zeki'nin Sırrı | AI'ın insan tarafından yapıldığını ve hata yapabileceğini fark etme; örneklerden öğrenme (örüntü) kavramı |
| Midi | Yapay Zekâ Yardımcım | AI'ı ödevde düşünmeden kopyala-yapıştır aracı değil, öğrenme yardımcısı olarak kullanma; üç katman (görev analizi, araç seçimi, doğrulama döngüsü) |
| Maxi | Yapay Zekâ Çağında Özgün Beyin | AI çıktılarını eleştirel değerlendirme; prompt yapısı (rol+bağlam+kısıt+format); akademik dürüstlük; halüsinasyon, veri yanlılığı ve deepfake farkındalığı |

**Yapay Zekâ bilgi tabanı (Zeki sohbeti):** AI'ın çalışma prensibi (öğrenme → örüntü → tahmin), halüsinasyon, prompt yazımı, makine öğrenmesi, algoritma, veri kavramı, deepfake farkındalığı ve güvenli kullanım kuralları — 14 ayrı konu başlığında çocuk diliyle açıklanır.

**Yeni Kalkan senaryoları:** "Yapay zekâ ödevimi yazdı" (öğrenme sorumluluğu) ve "Yapay zekâya adresimi yazdım" (kişisel veri koruması) yönlendirmeleri veli bildirimiyle desteklenir.

**Yeni rozetler:** "Yapay Zekâ Kaşifi" (bir AI dersi tamamlama) ve "Robinin Dostu" (AI dersi + AI videosu birlikte) motivasyon sistemini tamamlar.

## 5. Yaş Grubuna Uygunluk

| Seviye | Dil | Anlatım |
|---|---|---|
| Mini (1–4. sınıf) | Kısa cümleler, masal dili | Karakter odaklı, yoğun emoji/görsel sahne |
| Midi (5–8. sınıf) | Arkadaş dili | Senaryo + soru çözümü |
| Maxi (lise) | Hedef odaklı sade dil | Vaka analizi + strateji |

Animasyonlu ders videoları her seviyede ayrı senaryo ile sunulur (`mini/midi/maxi`), sahne süresi yaş grubuna göre ayarlanır (mini 5 sn, midi 7 sn, maxi 9 sn).

## 6. Okul Kurulumu ve Lisans

- Tek seferlik kurulum; kurulum sonrası **internet gerekmez**.
- Sınıf/tablet dolaplarında uçak modu ile güvenli kullanım.
- Okul lisansı: sınıf yönetimi + raporlama (bkz. MONETIZATION.md).
- Lisans etkinleştirme uygulama içinden, çevrimdışı ürün kodu ile yapılır.

## 7. Denetim Destek İçerikleri

- Kaynak kodu ve test raporu (22+ birim testi) talep üzerine sunulabilir.
- PRIVACY.md: gizlilik sözleşmesi · STORE_LISTING.md: mağaza metinleri · README.md: teknik özet.
- Uygulama içinde reklam, dış bağlantı, kullanıcı oluşturma akışı **bulunmaz** (kod düzeyinde doğrulanabilir).

---

*Dijital Yol Arkadaşım — çocuklara güvenli dijital yolculuk için hazırlandı. © 2026 — Tüm hakları saklıdır.*

## v1.2 not (2026-12-19) - Zeki Bulut
- Hibrit katman: kalkanlar her zaman yerelde ve once calisir; cocuk adi gibi kisisel veriler buluta gitmez.
- Internet yoksa / hata olursa yerel zeki motor otomatik devreye girer (cevap altinda motor etiketi gorunur).
- Demo APK'ya gomulu anahtar yalnizca demo/derste kullanilmalidir (APK'dan cikarilabilir); v1'de mini proxy plani.
