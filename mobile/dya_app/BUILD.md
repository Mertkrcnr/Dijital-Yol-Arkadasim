# BUILD & GELİŞTİRME KILAVUZU

Bu kılavuz, Dijital Yol Arkadaşım Flutter projesini sıfırdan derlemek, test etmek ve dağıtmak için gereken tüm adımları içerir.

## 1. Bu Projede Kullanılan Ortam (referans kurulum)

| Bileşen | Konum / Sürüm |
|---|---|
| Flutter SDK | `C:\Users\mertk\flutter` — 3.50.3 stable |
| JDK | `C:\Users\mertk\jdk21\jdk-21.0.13.1+2` (portable, Temurin 21) |
| Android SDK | `C:\Users\mertk\AppData\Local\Android\Sdk` (API 33–36, build-tools 35/36) |
| Bağlı JDK | `flutter config --jdk-dir <yol>` ile kalıcı bağlandı |

> JDK kurulu değilse: Temurin 21 **zip** sürümünü indirip herhangi bir klasöre çıkarın (MSI kurucusuna gerek yok), ardından `flutter config --jdk-dir "<çıkarılan klasör>"`.

## 2. Ortam Değişkenleri

Her yeni terminal oturumunda (Git Bash):

```bash
export JAVA_HOME="C:\Users\mertk\jdk21\jdk-21.0.13.1+2"
export ANDROID_SDK_ROOT="C:\Users\mertk\AppData\Local\Android\Sdk"
```

(`--jdk-dir` kalıcı olduğu için JAVA_HOME yalnızca Gradle'ın doğrudan çağrıldığı senaryolarda şart.)

## 3. Derleme Adımları

```bash
cd dya_app
flutter pub get          # bağımlılıkları indir
flutter analyze          # statik analiz — "No issues found!" beklenir
flutter test             # 14 birim testi — "All tests passed!" beklenir
flutter build apk --release
```

Çıktı: `build/app/outputs/flutter-apk/app-release.apk` (~48 MB)

### Derleme türları

| Komut | Ne zaman |
|---|---|
| `flutter build apk --release` | Tek APK (evrensel) — Play dışı dağıtım |
| `flutter build appbundle --release` | Google Play yüklemesi için AAB |
| `flutter build apk --split-per-abi` | CPU mimarisi başına küçük APK'lar (arm64 ~20 MB) |
| `flutter run --release` | Cihazda hızlı release denemesi |

## 4. İmzalama (Play yayın öncesi şart)

Debug APK doğrudan sideload edilebilir. Play'e yükleme için imza gerekir:

1. Keystore oluştur (bir kez, GİZLİ TUT):
```bash
keytool -genkey -v -keystore dya-release.keystore -alias dya -keyalg RSA -keysize 2048 -validity 10000
```
2. `android/key.properties` oluştur:
```properties
storePassword=***JKS ŞİFRESİ***
keyPassword=***KEY ŞİFRESİ***
keyAlias=dya
storeFile=../../dya-release.keystore
```
3. `android/app/build.gradle` içine imzalama yapılandırmasını ekle (Flutter şablonundaki `signingConfigs` bloğu).

> Keystore'u kaybetmeyin: Play "App Signing by Google" kullanırken upload key yeterlidir, yine de yedekleyin.

## 5. Testler

`test/store_test.dart` 14 test içerir:

- **Seviye testi veri bütünlüğü:** 3 modun her birinde 5 soru, 5 cevap, 5 seçenek satırı
- **Ders/quiz bütünlüğü:** her derste masal + en az 2 soru; her soruda geçerli doğru cevap indeksi ve açıklama
- **Zeki motoru:** matematik çözümü, sıfıra bölme, bilgi tabanı, 3 Kalkan senaryosu (söylenti, şifre, duygusal destek)
- **XP/rozet motoru:** tek seferlik XP, eşikler, seviye ilerlemesi
- **Seri/kalıcılık:** streak başlatma, durum serileştirme gidiş-dönüşü

Çalıştırma: `flutter test` veya tek test: `flutter test --plain-name "shield catches rumour scenario and bumps shieldCount"`

## 6. Sık Karşılaşılan Sorunlar

| Sorun | Çözüm |
|---|---|
| `Timeout waiting to lock build logic queue` | Gradle kilit çakışması: `java.exe` süreçlerini kapatın, `android/.gradle` klasörünü silin, yeniden deneyin |
| `LateInitializationError: _prefs` | Test modunda `store.initForTest()` kullanın; `save()` null-guard'a sahiptir |
| MSI 1603 (JDK kurulumu) | MSI yerine portable zip kullanın (§1'deki not) |
| Yavaş indirme | `curl -s -C - -o dosya URL` resume döngüsü; bütünlüğü Python `zipfile.testzip()` ile doğrulayın |
| `flutter analyze` deprecated uyarıları | Bu proje `analysis_options.yaml` içinde `deprecated_member_use: ignore` ile bastırır |

## 7. Sürüm Artışı

- `pubspec.yaml` → `version: 1.0.0+1` (ad+build no). Her Play yüklemesinde `+` sayısını artırın.
- `android/app/build.gradle` içinde `flutterVersionCode`/`flutterVersionName` pubspec'ten otomatik gelir.

## 8. Dağıtım Kanalları

1. **Google Play (önerilen):** `flutter build appbundle` → Play Console → Families Program enrollment → içerik derecelendirme → yayın (STORE_LISTING.md'deki form verileri hazır).
2. **Doğrudan (APK):** imzalı release APK'yı okul/veli dağıtımı için web/dosya paylaşımıyla sunmak (okul lisansları için pratik kanal).
3. **App Store (iOS):** Flutter kodu taşınabilirdir; `flutter create --platforms ios .` ile iOS klasörü eklenir, ayrı sertifika/derleme gerekir.
