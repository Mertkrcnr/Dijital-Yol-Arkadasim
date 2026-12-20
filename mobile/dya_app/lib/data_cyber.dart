import 'data.dart';

/// Cyber-citizenship expansion pack: animated lesson videos, digital
/// literacy / cyberbullying / AI lessons, extra shields and Zeki KB.
/// All content is fully offline — no network, no external assets.

class VideoScene {
  final String bg; // gradient key (see videoBgs in screens.dart)
  final String hero; // main animated emoji
  final String cast; // supporting emoji row
  final String caption; // subtitle line
  const VideoScene(this.bg, this.hero, this.caption, [this.cast = '']);
}

class LessonVideo {
  final String lessonId;
  final String mode; // mini / midi / maxi target level
  final String title;
  final int secondsPerScene; // pacing per level
  final List<VideoScene> scenes;
  const LessonVideo(
      this.lessonId, this.mode, this.title, this.secondsPerScene, this.scenes);
}

/// New lessons: 3 core topics x 3 school levels (level-appropriate format).
const List<Lesson> CYBER_LESSONS = [
  // ---- SIBER ZORBALIK ----
  Lesson(
      'zorbalik-mini',
      '🛡️',
      'Siber Zorbalık: Cesur Kartalın Sözü',
      'Dijital Vatandaşlık',
      4,
      [
        'Küçük Kartal Efe, ormanda bir tilkinin küçük tavşancağıza kötü sözler söylediğini gördü. 🛡️',
        'Ağaç Dedesi şöyle dedi: "Ekran da bir ormandır; kötü sözler orada da incitir. Kimse ağlayarak kalmasın!"',
        'Efe üç cesur adım öğrendi: 1) Kötü lafa gülme, yazma, cevap verme. 2) Büyüğüne anlat. 3) Engelle ve bildir. Efe artık ormanın Dijital Kahramanı! 🎉',
      ],
      [
        {
          'q': 'Ekrandan sana kötü söz yazan olursa ne yaparız?',
          'opts': ['Aynı şeyi yazarız', 'Büyüğümüze söyleriz', 'Gülüp geçeriz', 'Ekranı kırarız'],
          'c': 1,
          'why': 'En cesur adım bir büyüğe anlatmaktır; böylece yalnız kalmayız.'
        },
        {
          'q': 'Kötü mesaj gördüğümüzde ilk kural nedir?',
          'opts': ['Hemen cevap yazmak', 'Söyleme, gülme, yazma', 'Arkadaşlara göstermek', 'Hiçbir şey yapmamak'],
          'c': 1,
          'why': 'Kötü lafa kötü lafla cevap vermek ateşi büyütür; dur deriz.'
        },
        {
          'q': 'Zorbalığı kime anlatmalıyız?',
          'opts': ['Kimseye', 'Güvendiğimiz büyüğe', 'Sadece arkadaşlara', 'Yastığa'],
          'c': 1,
          'why': 'Veli ve öğretmenler bizi korumak için oradadır.'
        },
      ],
      'mini',
      'BTY Öğretim Programı — Güvenli İnternet kazanımları (İlkokul); Sosyal Bilgiler — iletişim ve empati değerleri.'),
  Lesson(
      'zorbalik-midi',
      '🛡️',
      'Siber Zorbalık: Grup Sohbetinin Sırrı',
      'Dijital Vatandaşlık',
      5,
      [
        'Ela, sınıf grubunda kendisiyle alay eden mesajlar gördü; ekranı kapatsa da sözler kalbinden gitmiyordu. 🛡️',
        'Bunu öğretmenine anlattı. Öğretmeni üç kuralı hatırlattı: Kanıt sakla (ekran görüntüsü), engelle ve bildir, asla karşılık verme.',
        'Grubun yöneticisi mesajları temizledi; zorba uyarı aldı. Ela ders aldı: Zorbalık boyut değiştirir ama kötülüğü değiştirmez. Bildirmek şikâyet değil, cesarettir.',
      ],
      [
        {
          'q': 'Siber zorbalıkla karşılaşınca ilk adım nedir?',
          'opts': ['Karşılık vermek', 'Ekran görüntüsü alıp büyüğe göstermek', 'Mesajı silmek', 'Grubu terk edip susmak'],
          'c': 1,
          'why': 'Kanıt + yetişkin desteği en güçlü ikili; silersen delil kaybolur.'
        },
        {
          'q': "'Engelle ve bildir' neden önemlidir?",
          'opts': ['Zorba ile kavga etmek için', 'İletişimi kesip platformu uyarmak için', 'Arkadaş toplamak için', 'Zaman kazanmak için'],
          'c': 1,
          'why': 'Engelleme hedefi korur, bildirim platformu bilgilendirir.'
        },
        {
          'q': 'Hangisi siber zorbalığa örnektir?',
          'opts': ['Ders notu paylaşmak', 'Sürekli alay eden mesajlar göndermek', 'Doğum günü kutlamak', 'Ödev için soru sormak'],
          'c': 1,
          'why': 'Tekrarlayan ve kastî rencide etme zorbalıktır.'
        },
      ],
      'midi',
      'BTY Öğretim Programı — güvenli internet ve dijital vatandaşlık kazanımları (Ortaokul); rehberlik — akran ilişkileri.'),
  Lesson(
      'zorbalik-maxi',
      '🛡️',
      'Siber Zorbalık: Hukuk, Psikoloji ve Çözüm',
      'Dijital Vatandaşlık',
      6,
      [
        'Siber zorbalık, bilinçli ve tekrarlayan dijital rahatsızlıktır: hakaret, dışlama, ifşa, sahte hesap. Mağdur yalnız değildir. 🛡️',
        'Etkili müdahale zinciri: kanıtla (URL + zaman damgası + ekran görüntüsü) → engelle → platforma bildir → veli/öğretmen/rehberlik → gerekirse resmî kanallar (CİMER, Alo 183).',
        "Türkiye'de 5651 sayılı kanun ve KVKK dijital ortamda haklarını korur. Unutma: paylaşmak kolaydır, utanç kalıcıdır; dijital itibar bir kez yanar, gölgesi uzun sürer.",
      ],
      [
        {
          'q': 'Siber zorbalığı sıradan tartışmadan ayıran özellik?',
          'opts': ['Tek seferlik fikir ayrılığı', 'Bilinçli, tekrarlayan ve kastî rahatsızlık', 'Şakalaşma', 'Görüş paylaşımı'],
          'c': 1,
          'why': 'Kast ve tekrar, zorbalığın tanım çekirdeğidir.'
        },
        {
          'q': 'Kanıt saklamanın en doğru biçimi?',
          'opts': ['Söylenenleri akılda tutmak', 'URL, tarih ve ekran görüntüsünü birlikte arşivlemek', 'Mesajı silmek', 'Sosyal medyada paylaşmak'],
          'c': 1,
          'why': 'Bağlantı + zaman + görüntü üçlüğü resmî süreçlerde geçerli delildir.'
        },
        {
          'q': 'Resmî başvuru kanallarından biri hangisidir?',
          'opts': ['Arkadaş grubu', 'CİMER / Alo 183', 'Anonim forum', 'Yorum bölümü'],
          'c': 1,
          'why': 'CİMER ve Alo 183 resmî destek kanallarıdır.'
        },
      ],
      'maxi',
      'BTY Öğretim Programı — ağ ve güvenli internet kullanımı (Lise); hukuk ve kişilerarası ilişkiler farkındalığı.'),

  Lesson(
      'zorbalik-mini2',
      '🛡️',
      'Siber Zorbalık: Yanımda Kal',
      'Dijital Vatandaşlık',
      4,
      [
        'Karaca, en yakın arkadaşı kirpi Dikenin oyun grubundan atıldığını ve ardından kötü mesajlar aldığını gördü. 🛡️',
        'Karaca "Boş ver" demedi; Dikenin yanına gitti: "Yanındayım. Kötü mesajları beğenmiyorum, paylaşmıyorum. Birlikte büyüğümüze anlatalım."',
        'İkisi birlikte annesine anlattı; grup yöneticisi Dikeni geri aldı, zorba uyarı aldı. Tanık olan da anlatırsa zincir kırılır! 🎉',
      ],
      [
        {
          'q': 'Arkadaşına kötü mesajlar gelirse ne yaparız?',
          'opts': ['Gülüp geçeriz', '"Yanındayım" deriz', 'Oyunu bir daha açmayız', 'Kimseye söylemeyiz'],
          'c': 1,
          'why': 'Destek sözü, mağdur arkadaşın yalnız olmadığını gösterir.'
        },
        {
          'q': 'Kötü mesajı başka gruplara yayar mıyız?',
          'opts': ['Evet, eğlenceli olur', 'Hayır, yaymayız', 'Bir kişiye daha atarız', 'Kaydedip başkalarına yollamak'],
          'c': 1,
          'why': 'Kötü mesajı yaymak zorbalığa güç verir; tanık olmak buna izin vermez.'
        },
        {
          'q': 'Zorbalığa tanık olan kişi büyüğe anlatabilir mi?',
          'opts': ['Sadece mağdur anlatabilir', 'Tanık olan da anlatabilir', 'Kimse anlatmaz', 'Sadece zorba bilir'],
          'c': 1,
          'why': 'Tanıklık bir sorumluluktur; bildirmek zinciri kırar.'
        },
      ],
      'mini',
      'BTY Öğretim Programı — güvenli internet kazanımları (İlkokul); Sosyal Bilgiler — yardımseverlik ve empati değerleri.'),
  Lesson(
      'zorbalik-midi2',
      '🛡️',
      'Siber Zorbalık: Cesur Tanık',
      'Dijital Vatandaşlık',
      5,
      [
        'Deniz, sınıf grubunda yeni bir alay zinciri fark etti: herkes aynı arkadaşa mesaj atıyor, beğeni yağıyordu. 🛡️',
        'Deniz durup düşündü: Beğenmek ve paylaşmak da zincire güç vermekti. Beğenmedi, paylaşmadı; arkadaşa "Yanındayım, büyüğe birlikte anlatalım" yazdı ve ekran görüntüsünü öğretmenine gösterdi.',
        'Öğretmen ve rehberlik öğretmeni olayı çözdü; grup konuşması düzeldi. Deniz öğrendi: Sessiz kalmak zorbalığa destek olur; cesur tanık zinciri kırar. 🎉',
      ],
      [
        {
          'q': 'Grubun herkesten aldığı alay mesajını beğenip paylaşmak?',
          'opts': ['Zorbalığın parçası olur', 'Eğlenceli bir oyundur', 'Kanıt toplamaktır', 'Umursanmaz'],
          'c': 0,
          'why': 'Beğeni ve paylaşım, zincire katılmaktır; sessiz kalmak da güç verir.'
        },
        {
          'q': 'Tanık olarak en etkili adım nedir?',
          'opts': ['Aynı dili kullanmak', 'Destek olmak ve yetişkine bildirmek', 'Sessizce izlemek', 'Gruba daha çok mesaj atmak'],
          'c': 1,
          'why': 'Mağdura destek + yetişkin bildirimi, zinciri kıran ikilidir.'
        },
        {
          'q': 'Mağdara ilk mesaj ne olabilir?',
          'opts': ['"Haklılar seni"', '"Yanındayım, büyüğe birlikte anlatalım"', '"Yazıklarını sileyim"', '"Boş ver, önemsiz"'],
          'c': 1,
          'why': 'Destek ve birlikte bildirme, mağduru yalnızlıktan çıkarır.'
        },
        {
          'q': 'Zorbalık zincirini kıran davranış hangisidir?',
          'opts': ['Beğeni atmak', 'Paylaşıp yaymak', 'Bildirmek ve destek olmak', 'Sessiz kalmak'],
          'c': 2,
          'why': 'Bildiren ve destek olan tanık, zorbalığın yakıtını keser.'
        },
      ],
      'midi',
      'BTY Öğretim Programı — dijital vatandaşlık ve güvenli internet kazanımları (Ortaokul); rehberlik — akran desteği ve müdahale becerileri.'),
  Lesson(
      'zorbalik-maxi2',
      '🛡️',
      'Siber Zorbalık: Direnç ve Destek Ağı',
      'Dijital Vatandaşlık',
      6,
      [
        'Uzun süren bir zorbalıktan sonra mağdur sıkça kendini suçlar: "Acaba hatayı ben mi yaptım?" Bu his normaldir ama yanlıştır: sorumluluk daima zorbanındır. 🛡️',
        'Toplu dışlama (kalabalıkla rahatsız etme) da zorbalığın bir biçimidir; kalabalık, suç ortaklığına dönüşmesin. Dijital direnç üç ayakta durur: kendini suçlamama, destek ağı, kanıt yönetimi.',
        'Destek ağı: veli, öğretmen, rehberlik ve güvenilir arkadaşlar. Kanıt üçlüsü: URL, zaman damgası, ekran görüntüsü. Gerekirse resmî kanallar: CİMER ve Alo 183. Yalnız değilsin ve suç sende değil. 🎉',
      ],
      [
        {
          'q': 'Uzun süren zorbalıkta kendini suçlama hissi?',
          'opts': ['Haklıdır, suç sende', 'Normaldir ama yanlıştır; sorumluluk zorbanındır', 'Kanıt olarak kabul edilir', 'Destek istemeyi gerektirmez'],
          'c': 1,
          'why': 'Mağduru suçlamak ikinci bir zarardır; suç daima zorbanındır.'
        },
        {
          'q': 'Toplu dışlama (kalabalıkla rahatsız etme) nedir?',
          'opts': ['Masum bir şaka', 'Siber zorbalığın bir biçimidir', 'Popülerlik yarışı', 'Özgürlük alanı'],
          'c': 1,
          'why': 'Kalabalıkla rahatsız etmek, zorbalığın çoğalmış hâlidir.'
        },
        {
          'q': 'Destek ağı kurmak için ilk çevre hangisidir?',
          'opts': ['Anonim hesaplar', 'Veli, öğretmen, rehberlik ve güvenilir arkadaşlar', 'Tanımadığın forumlar', 'Zorbanın grubu'],
          'c': 1,
          'why': 'Güvenilir yetişkinler ve gerçek dostlar, direncin temelidir.'
        },
        {
          'q': 'Kanıt yönetiminin altın üçlüsü nedir?',
          'opts': ['Bellek, his, tahmin', 'URL, zaman damgası, ekran görüntüsü', 'Beğeni, yorum, takipçi', 'Kullanıcı adı, şifre, e-posta'],
          'c': 1,
          'why': 'Bağlantı + zaman + görüntü, resmî süreçlerde geçerli delildir.'
        },
      ],
      'maxi',
      'BTY Öğretim Programı — ağ ve güvenli internet kullanımı (Lise); rehberlik — psikolojik dayanıklılık ve akran desteği.'),
  // ---- DIJITAL OKURYAZARLIK ----
  Lesson(
      'okuryazarlik-mini',
      '🔍',
      'Dijital Dedektif: Gerçek mi, Masal mı?',
      'Dijital Okuryazarlık',
      4,
      [
        'Tavşan Pipi, ormanda "gökten şeker yağıyor!" haberi duydu; herkes koşuyordu. 🔍',
        'Baykuş Dedektif üç soru sordu: "Bunu kim söyledi? Kanıtı var mı? Başka bir kaynak da söylüyor mu?"',
        'Hiçbirinin cevabı yoktu! Pipi öğrendi: Ekranda gördüğün her şey gerçek değildir; dedektif gibi sorgula. 🎉',
      ],
      [
        {
          'q': 'Dedektif gibi ilk sorumuz ne olmalı?',
          'opts': ['Bunu kim söyledi?', 'Kaç kişi beğendi?', 'Ne kadar komikmiş?', 'Hızlı mı yayılmış?'],
          'c': 0,
          'why': 'Kaynak sorusu, bilginin güvenilirliğini test eden ilk adımdır.'
        },
        {
          'q': 'Beğeni sayısı bilginin doğruluğunu gösterir mi?',
          'opts': ['Evet, her zaman', 'Hayır', 'Evet, eğer çok yüksekse', 'Bazen'],
          'c': 1,
          'why': 'Yaygınlık doğruluk değildir; kaynağa bakılır.'
        },
        {
          'q': 'Bir bilgiyi doğrulamak için ne yaparız?',
          'opts': ['Tek kaynaktan bakarız', 'Birkaç güvenilir kaynaktan karşılaştırırız', 'Arkadaşım dedi diye kabul ederiz', 'Hemen paylaşırız'],
          'c': 1,
          'why': 'Çapraz kontrol doğru bilginin anahtarıdır.'
        },
      ],
      'mini',
      'Medya ve bilgi okuryazarlığı temel kavramları (İlkokul) — kaynak sorgulama alışkanlığı.'),
  Lesson(
      'okuryazarlik-midi',
      '🔍',
      'Dijital Okuryazarlık: Sahte Haber Avcıları',
      'Dijital Okuryazarlık',
      5,
      [
        'Grubunda "bu videoyu hemen paylaş, şok!" mesajları dolaşıyordu; Deniz paylaştı, sonra pişman oldu. 🔍',
        'Kütüphaneci öğretmeni SIFT yöntemini öğretti: Durdur, Kaynağı ara, Daha güvenilir kaynak bul, İz sür.',
        'Deniz öğrendi: Tıklama tuzağı (clickbait) başlıklar, kırpılmış videolar ve aynı fikirli kişilerin balonuna hapsolmak bizi kandırır. Akıllı paylaşımcı önce kontrol eder.',
      ],
      [
        {
          'q': 'Clickbait başlık ne demektir?',
          'opts': ['Bilgi veren başlık', 'Tıklama için abartılmış başlık', 'Kaynaklı başlık', 'Kısa başlık'],
          'c': 1,
          'why': 'Clickbait, merakla tıklama sağlar ama içerik genelde abartıdır.'
        },
        {
          'q': 'SIFT adımlarından biri hangisidir?',
          'opts': ['Paylaş', 'Durdur', 'Beğen', 'Takip et'],
          'c': 1,
          'why': 'SIFT: Stop, Investigate the source, Find better coverage, Trace claims.'
        },
        {
          'q': 'Bir fotoğrafın gerçeği yansıtıp yansıtmadığını nasıl anlarız?',
          'opts': ['Renklerine bakarak', 'Ters görsel araması yaparak', 'Çözünürlüğüne bakarak', 'Beğeni sayısına bakarak'],
          'c': 1,
          'why': 'Ters görsel araması, fotoğrafın eski/alıntı olup olmadığını gösterir.'
        },
      ],
      'midi',
      'Medya okuryazarlığı — bilgi arama-doğrulama becerileri (SIFT), tıklama tuzağı farkındalığı (Ortaokul).'),
  Lesson(
      'okuryazarlik-maxi',
      '🔍',
      'Dijital Okuryazarlık: Algoritmik Bilinç',
      'Dijital Okuryazarlık',
      6,
      [
        'Dijital okuryazarlık sadece sahte haber tanımak değildir; algoritmaları, veri ekonomisini ve kendi dikkatini yönetmeyi bilmektir. 🔍',
        'Platformların öneri motorları hangi içeriği göreceğine karar verir; benzer düşünceler dışındakiler görünmez olur (filtre balonu). Hizmet bedava görünse de model, dikkatini ve verisini hedefleyen reklam ekonomisiyle çalışır.',
        'Bilinçli kullanıcı; kaynak kültürü (birincil kaynak), yanlılık analizi ve dijital ayak izi yönetimiyle çalışır. Amaç bilginin efendisi olmak, kölesi değil.',
      ],
      [
        {
          'q': 'Filtre balonu (filter bubble) nedir?',
          'opts': ['Yavaş internet', 'Sana benzer düşüncelerin sıkıştırılıp ötekilerin gizlenmesi', 'Kapalı grup sohbeti', 'Şifre koruması'],
          'c': 1,
          'why': 'Öneri motorları benzer içeriği göstererek görüş çeşitliliğini azaltır.'
        },
        {
          'q': "'Hizmet bedava görünse de...' cümlenin devamı nedir?",
          'opts': ['Gerçekten bedavadır', 'Veri ve dikkat ekonomisiyle çalışır', 'Reklamsızdır', 'Hızlıdır'],
          'c': 1,
          'why': 'Bedava görünen hizmet, veri ve dikkat ile "ödelenir".'
        },
        {
          'q': 'Dijital ayak izini küçültmek için ne yapılır?',
          'opts': ['Her şeye izin vermek', 'Kişisel paylaşımı sınırlandırmak ve gizlilik ayarlarını yönetmek', 'Şifreyi paylaşmak', 'Konumu sürekli açık tutmak'],
          'c': 1,
          'why': 'Paylaşılan her veri iz bırakır; sınırlama temel savunmadır.'
        },
      ],
      'maxi',
      'Medya okuryazarlığı (Lise) — algoritmik bilinç, veri ekonomisi ve dijital kimlik yönetimi.'),

  // ---- YAPAY ZEKA / VERIMLI TEKNOLOJI KULLANIMI ----
  Lesson(
      'yapayzeka-mini',
      '🤖',
      'Yapay Zeka Dostum: Robi ile Öğreniyoruz',
      'Teknoloji Kullanımı',
      4,
      [
        'Zeynep, bilgisayarda konuştuğu Robi ile tanıştı. Robi; kitap, resim ve kelime örneklerinden öğrenmiş bir bilgisayar dostu. Ama Robi okulun en bilgili hocası değil — çünkü gerçekten anlamıyor, sadece örüntüleri takip ediyor. 🤖',
        'Robi harika işler yapar: Masal anlatır, resim çizer, soru cevaplar. Ama bazen hata yapar: Kendinden emin biçimde yanlış söyler, sahte resim yapar, hatta uydurma bilgi bile uydurabilir. Zeynep önce şaşırdı, sonra öğrendi: Robinin cevabını gerçek kaynakla karşılaştırmak gerek.',
        'Zeynep, Robi ile üç altın kural koydu: 1) Kişisel sırlarını (ad, adres, okul, fotoğraf, şifre) asla yazma. 2) Cevabı büyüğünle veya kitabınla kontrol et. 3) Düşünme işini Robiye devretme — kafandaki fikir senin süper gücün. Böylece Zeynep, teknolojinin kaptanı oldu; Robi sadece yardımcı pilot! 🎉',
      ],
      [
        {
          'q': 'Yapay zeka nasıl öğrenir?',
          'opts': ['İnsan gibi anlayarak', 'Örneklerden ve verilerden', 'Rüyasında görerek', 'Şansına'],
          'c': 1,
          'why': 'Yapay zeka, milyonlarca örnekten örüntüler çıkararak öğrenir; gerçek anlamda anlamaz.'
        },
        {
          'q': 'Yapay zeka neden hata yapar?',
          'opts': ['Yorgun olduğu için', 'Örneklerde eksik/yanlış bilgi olabileceği için', 'İnternet kesildiği için', 'Şarjı bitince'],
          'c': 1,
          'why': 'Yanlış veya eksik örneklerle eğitilen yapay zeka, emin tonda yanlış cevap verebilir.'
        },
        {
          'q': 'Robi ile konuşurken hangisini paylaşmayız?',
          'opts': ['Ders sorumuzu', 'Adresimizi ve şifrelerimizi', 'Merak ettiğimiz konuyu', 'Bilmecemizi'],
          'c': 1,
          'why': 'Kişisel bilgi ve şifreler sadece velilerle paylaşılır; araçlara asla yazılmaz.'
        },
        {
          'q': 'Hangisi yapay zekanın iyi kullanımıdır?',
          'opts': ['Bütün ödevi ona yazdırmak', 'Aklımızdaki fikri ona danışıp kendimizin yazması', 'Sürekli sohbet etmek', 'Hiç kullanmamak'],
          'c': 1,
          'why': 'Yapay zeka asistandır; asıl düşünme ve üretme işi bizim beyinlerimizde olur.'
        },
      ],
      'mini',
      'Bilinçli teknoloji kullanımı alışkanlıkları (İlkokul) — kişisel veri koruma, doğrulama alışkanlığı ve düşünme becerisinin korunması.'),

  Lesson(
      'yapayzeka-midi',
      '🤖',
      'Yapay Zeka Atölyesi: Asistanını Ustalıkla Kullan',
      'Teknoloji Kullanımı',
      5,
      [
        'Yapay zekayı gerçekten ustaca kullanmak isteyenler için üç altın katman var: 1) Görev analizi — bu iş yapay zekaya uygun mu? 2) Doğru araç seçimi — metin, görsel, ses ya da kod mu? 3) Doğrulama döngüsü — çıktıyı kaynak ve mantık süzgecinden geçir. 🤖',
        'Prompt yazma sanatı: Rol ver (Sen bir fen öğretmenisin), bağlam ver (5. sınıf ödevim için), kısıt koy (50 kelime, 3 örnek), format iste (madde madde). Belirsiz soruya belirsiz cevap gelir; net soruya kaliteli cevap.',
        'Yapay zeka halüsinasyonu: Model emin tonda yanlış bilgi verebilir. Kaynakla doğrula kuralı asla atlanmaz. İnternette bulduğu bilgiyi ezberlemiş gibi davranır ama asıl bilgi hâlâ kitaplarda ve öğretmenlerde.',
        'Ödev masalı: Yapay zekadan konuyu anlamayı iste, örnek soru çözümü iste, yazım kontrolü iste — ama yazma işi sende. Asistan, otomatik vitesli araba gibidir: Direksiyon hâlâ senin ellerindedir. ⚡',
      ],
      [
        {
          'q': 'Yapay zeka halüsinasyonu nedir?',
          'opts': ['Uyku sorunu', 'Modelin emin tonda yanlış bilgi vermesi', 'Ekran arızası', 'Yazım hatası'],
          'c': 1,
          'why': 'Yapay zeka kendinden emin görünerek yanılabilir; doğrulama şarttır.'
        },
        {
          'q': 'Güçlü bir prompt yazarken hangisini kullanmayız?',
          'opts': ['Rol ve bağlam', 'Kısıtlar ve format', 'Rastgele kısa kelime', 'Örnek cümleler'],
          'c': 2,
          'why': 'Rastgele kısa kelime verimsizdir; net istek kaliteli cevap getirir.'
        },
        {
          'q': 'Hangi görev yapay zekaya en uygundur?',
          'opts': ['Duygu yoğun mektup yazmak', 'Fikir üretme ve özet çıkarma', 'Arkadaş affı istemek', 'Kişisel sırlarını saklamak'],
          'c': 1,
          'why': 'Yapay zeka metin işleme ve özetlemede güçlüdür; duygusal ve kişisel işler bizim kalbimizin işidir.'
        },
        {
          'q': 'Doğrulama döngüsü neden şarttır?',
          'opts': ['Süre kazanmak için', 'Yapay zeka yanılabileceği için', 'Kural diye koydular', 'Puan almak için'],
          'c': 1,
          'why': 'Çıktıyı kaynak ve mantık süzgeciyle doğrulamak, yanlış bilgiyi yakalar.'
        },
      ],
      'midi',
      'Yapay zeka araçlarının verimli ve etik kullanımı (Ortaokul) — görev analizi, doğrulama döngüsü, halüsinasyon farkındalığı.'),
  Lesson(
      'yapayzeka-maxi',
      '🤖',
      'Yapay Zekâ Ustalığı: Prompt Mühendisliğinden Etik Üretime',
      'Teknoloji Kullanımı',
      6,
      [
        'Yapay zekâ ustalığı üç katmanda kurulur: Görev analizi (hangi iş otomasyona uygun), model seçimi (metin/görsel/kod/ses), doğrulama döngüsü (çıktıyı kaynak + mantık + ikinci görüşle süzmek). Usta kullanıcı aracı yönetir; acemi kullanıcı araca teslim olur. 🤖',
        'Prompt mühendisliği somut reçete: 1) Rol (Sen deneyimli bir fizik öğretmenisin) 2) Bağlam (Lise 10. sınıf enerji konusunu çalışıyorum) 3) Kısıt (En fazla 200 kelime, 3 günlük örnek) 4) Format (Madde işareti + formül + çözümlü örnek). Bu yapıyı kurduğunda çıktı kalitesi katlanır.',
        'Modelin sınırlarını bilmek ustalıktır: Halüsinasyon (emin tonda yanlış), kesme tarihi (bilgi güncel olmayabilir), bağlam penceresi (uzun sohbeti tam hatırlamaz), örüntü yanlılığı (eğitim verisindeki yanlılığı tekrarlayabilir). Bunları bilen kullanıcı, çıktıya kuşkuyla bakıp doğrular.',
        'Verimlilik tablosu: Araştırma taslağı → yapay zeka (5 dk) + senin düzeltmen (20 dk) = kaliteli iş. Ödevi baştan sona yazdırmak ise öğrenmeyi yok eder; sınavda tek başına kalırsın.',
        'Etik çerçeve: Kişisel veri girme, telifli eseri kopyalama, çıktıyı olduğu gibi sunma. Yapay zekâ çıktısı ham malzemedir; eser, senin eleştirel düşünme ve derleme emeğinle gerçekleşir. Akademik dürüstlük: Yapay zekâ desteğini şeffaf kullan, kendi analizini ekle.',
      ],
      [
        {
          'q': 'Etkili prompt yapısı hangisidir?',
          'opts': ['Rol + bağlam + kısıt + format', 'Sadece soru', 'Sadece komut', 'Rastgele metin'],
          'c': 0,
          'why': 'Rol, bağlam, kısıt ve format çıktı kalitesini belirler.'
        },
        {
          'q': 'Halüsinasyon riskine karşı en güçlü savunma?',
          'opts': ['Modelin güvenine güvenmek', 'Kaynak + mantık + ikinci görüş ile doğrulama', 'Hızlı paylaşmak', 'Hiç kullanmamak'],
          'c': 1,
          'why': 'Üçlü doğrulama, yanlış bilgiyi yakalayan gerçek savunmadır.'
        },
        {
          'q': 'Hangisi yapay zekanın bilinen sınırlarından değildir?',
          'opts': ['Halüsinasyon', 'Kesme tarihi', 'Bağlam penceresi', 'Işık hızında ürettiği mutlak doğru'],
          'c': 3,
          'why': 'Yapay zeka mutlak doğrular üretmez; örüntü tahmini yapar.'
        },
        {
          'q': 'Verimlilik yaklaşımında en sağlıklı iş bölümü?',
          'opts': ['Tamamen modele devretmek', 'Taslak için araç, derinleştirme ve doğrulama için insan', 'Tamamen elle yapmak', 'Rastgele paylaşmak'],
          'c': 1,
          'why': 'Araç hız katar, insan doğruluk ve anlam katar.'
        },
        {
          'q': 'Akademik dürüstlük açısından doğru davranış?',
          'opts': ['Çıktıyı olduğu gibi sunmak', 'Desteği şeffaf kullanıp kendi analizini eklemek', 'Kaynak belirtmemek', 'İşi tamamen modele devretmek'],
          'c': 1,
          'why': 'Şeffaflık + kendi katkın, dürüst kullanımın standardıdır.'
        },
      ],
      'maxi',
      'Yapay zeka okuryazarlığı (Lise) — prompt mühendisliği, model sınırları, doğrulama döngüsü, verimlilik ve akademik dürüstlük.'),

  Lesson(
      'yapayzeka-mini2',
      '🧭',
      'Robi ile Güvenli Gezinti',
      'Teknoloji Kullanımı',
      4,
      [
        'Zeynep, Robiye ilk kez kendisi yazdı ve şaşırdı: "Bana altı yaşında bir çocuk gibi anlat" dedi, Robi cevabı ona göre verdi. Prompt demek, Robiye yön gösteren pusula demektir! 🧭',
        'Robi bazen kendinden emin bir sesle yanlış söyledi; Zeynep kitabından kontrol etti ve farkı buldu. Artık biliyor: Yapay zeka bilmez, tahmin eder — kontrol eden akıllı olur. 📚',
        'Zeynep, Robiden sadece bilgi istemedi; ondan konu tarifi, örnek cümle ve kontrol listesi istedi. Robi yardımcı pilot oldu, kaptan hep Zeynep kaldı. 🎉',
      ],
      [
        {
          'q': 'Robiye aynı soruyu farklı kişi gibi sorduğunda cevabı neden değişir?',
          'opts': ['Robi şaka yapar', 'İsteğimize göre cevabı şekillendirir', 'Robi unutur', 'İnternet kesilir'],
          'c': 1,
          'why': 'Yapay zeka, prompta göre cevabını biçimlendirir; net istek net cevap getirir.'
        },
        {
          'q': 'Robi emin bir sesle yanlış söylerse ne yaparız?',
          'opts': ['Hemen inanırız', 'Kitap veya öğretmenle kontrol ederiz', 'Cevabı sileriz', 'Kızarız'],
          'c': 1,
          'why': 'Emin ton yanıltıcıdır; doğrulama alışkanlığı en güçlü kalkandır.'
        },
        {
          'q': 'Robiden hangisini istemeyiz?',
          'opts': ['Örnek cümle', 'Konu özeti', 'Ödevimi baştan sona yazmasını', 'Kontrol listesi'],
          'c': 2,
          'why': 'Ödevin yazısı emektir; asistan yol gösterir, kalemi biz tutarız.'
        },
        {
          'q': 'Bu derste kaptan kimdir?',
          'opts': ['Robi', 'Bilgisayar', 'Zeynep — yani sen', 'Telefon'],
          'c': 2,
          'why': 'Aracı yöneten, karar veren ve kontrol eden her zaman kullanıcıdır.'
        },
      ],
      'mini',
      'Bilinçli teknoloji kullanımı (İlkokul) — prompt pusulası, doğrulama alışkanlığı ve kaptan bilinci.'),

  Lesson(
      'yapayzeka-midi2',
      '⚙️',
      'Yapay Zeka Fabrikası: Veriden Cevaba',
      'Teknoloji Kullanımı',
      5,
      [
        'Yapay zeka bir fabrika gibi çalışır: Hammaddesi veridir. Milyonlarca resim, cümle ve ses makineye işlenir; çıkan ürün ise tahmindir. Fabrikanın kalitesi, hammaddeyininki kadardır: Bozuk veri girersen bozuk tahmin çıkar. ⚙️',
        'Makine öğrenmesinin iki yolunu ayır: Gözetimli öğrenmede örnekler etiketlidir (bu kedi, bu köpek); model doğruyu tek tek görür. Gözetimsiz öğrenmede model kendi örüntülerini bulur. Tıpkı öğretmenin yanında ve yalnız başına alıştırmak gibi.',
        'Model konuşmayı iki aşamada öğrenir: Eğitim aşamasında örneklerden ağırlıklarını ayarlar; çıkarım aşamasında öğrendiklerini kullanıp sana cevap üretir. Eğitim uzun sürer ama cevap anlıktır — tıpkı senin matematiği bütün yıl çalışıp soruyu dakikalar içinde çözmen gibi.',
        'Veri yanlılığı fabrikanın gizli hatasıdır: Eğitimde bir meslek hep erkek örneğiyle geçtiyse model öyle sanır. Bu yüzden mühendisler veriyi dengeler; sen de çıktıyı kuşku süzgecinden geçirirsin. ⚡',
      ],
      [
        {
          'q': 'Yapay zekanın hammaddesi nedir?',
          'opts': ['Elektrik', 'Veri', 'Kablolar', 'Pil'],
          'c': 1,
          'why': 'Veri eğitim girdisidir; kalitesiz veri kalitesiz tahmin üretir.'
        },
        {
          'q': 'Gözetimli öğrenmede örnekler nasıldır?',
          'opts': ['Etiketli ve doğru cevaplı', 'Rastgele', 'Boş', 'Şifreli'],
          'c': 0,
          'why': 'Etiketli örneklerde model hangisinin doğru olduğunu görerek öğrenir.'
        },
        {
          'q': 'Eğitim ve çıkarım arasındaki fark nedir?',
          'opts': ['Aynı şey', 'Eğitim örnekten öğrenme, çıkarım cevap üretme', 'Çıkarım daha yavaştır', 'Eğitim telefonda olur'],
          'c': 1,
          'why': 'Model eğitimde öğrenir, çıkarımda öğrendiklerini kullanıp cevap verir.'
        },
        {
          'q': 'Veri yanlılığını önlemek için ne yapılır?',
          'opts': ['Veri silinir', 'Veri dengeleyip çıktıyı sorgularız', 'Model kapatılır', 'Hiçbir şey'],
          'c': 1,
          'why': 'Dengeli veri ve sorgulayan kullanıcı, yanlılığı yakalar.'
        },
      ],
      'midi',
      'Yapay zeka araçlarının verimli kullanımı (Ortaokul) — veri, eğitim/çıkarım, yanlılık ve sorgulama farkındalığı.'),

  Lesson(
      'yapayzeka-maxi2',
      '🔬',
      'Model İçi: Ağırlıklar, Tokenlar ve Ustalık Etiği',
      'Teknoloji Kullanımı',
      6,
      [
        'Büyük dil modelleri metni tokenlara böler: Kelimeleri küçük parçalara ayırıp her parçayı sayıya çevirir. Bu sayılar ağırlık denen milyarlarca ayar düğmesinden geçer; her katman örüntüyü biraz daha soyutlar. Sonuçta en olası sonraki token hesaplanır — mucize değil, matemattir. 🔬',
        'Eğitim üç evredir: Ön eğitimde model internet ölçeğinde metin okur ve dilin yapısını yakalar; ince ayarda belirli görevlere uyumlanır; insan geri bildirimiyle (RLHF) cevapları yararlı ve güvenli hâle getirilir. Sınavdaki gibi tek doğru yoktur; dağılım vardır — model olasılık dağılımı üzerinden tahmin üretir.',
        'Aşırı uyum (overfitting) kavramı ustalık için kritiktir: Model ezbere dönerse yeni örneklerde çuvallar. İnsanda karşılığı ezberciliktir: Kavramı özümsemeden soru kalıbı ezberleyen öğrenci, formatı değişince çuvallar. Anlamak, ezberlemekten daha taşınabilirdir.',
        'Gerçek dünya senaryosu: Bir şişirketin müşteri hizmetleri modeli, eğitimdeki olumsuz örneklerden öğrenip kaba dil kullanmaya başladı; mühendisler veriyi temizledi, güvenlik katmanı ekledi ve insan denetimi şart kıldı. Teknoloji ne kadar güçlü olursa olsun, son süzgeç insan sorumluluğudur.',
        'Ustalık etiği ve gelecek: Yapay zekayı yaratıcılığın kaldıracı yap — fikir üret, taslak çıkar, ama son sözü ve sorumluluğu üstlen. Genel yapay zeka hedefleri hızla ilerliyor; bu yüzden eleştirel düşünme, doğrulama ve etik farkındalık geleceğin en değerli becerileri. Modeli anlayan, onun efendisi olur. 🏆',
      ],
      [
        {
          'q': 'Token nedir?',
          'opts': ['Metnin küçük parçaya bölünmüş birimi', 'Bir robot adı', 'Şifre türü', 'Ekran pikseli'],
          'c': 0,
          'why': 'Modeller metni tokenlara bölüp sayılarla işler; örüntüler bu düzeyde oluşur.'
        },
        {
          'q': 'Ağırlık (weight) neyi belirler?',
          'opts': ['Renk paletini', 'Örüntülerin gücünü ve önceliğini', 'Şarj süresini', 'Fontu'],
          'c': 1,
          'why': 'Ağırlıklar eğitim sırasında öğrenilir; modelin davranışını şekillendirir.'
        },
        {
          'q': 'RLHF neyi hedefler?',
          'opts': ['Modeli hızlandırmak', 'İnsan geri bildirimiyle cevapları yararlı ve güvenli yapmak', 'İnterneti taratmak', 'Şifre kırmak'],
          'c': 1,
          'why': 'İnsan geri bildirimiyle model daha yararlı ve güvenli cevaplar üretmeye uyumlanır.'
        },
        {
          'q': 'Aşırı uyum (overfitting) nedir?',
          'opts': ['Modelin ezbere dönüp yeni örneklerde başarısız olması', 'Modelin hızlanması', 'Verinin artması', 'Ekranın ısınması'],
          'c': 0,
          'why': 'Ezbere dayalı öğrenme yeni durumlarda işlemez; tıpkı soru kalıbı ezberlemek gibi.'
        },
        {
          'q': 'Ustalık etiğinin özü nedir?',
          'opts': ['Aracı en hızlı kullanmak', 'Kaldıracı kullanıp sorumluluğu üstlenmek', 'Hiç kullanmamak', 'Sırrını paylaşmak'],
          'c': 1,
          'why': 'Yaratıcılığın kaldıracını kullan ama son söz ve sorumluluk insanda kalır.'
        },
      ],
      'maxi',
      'Yapay zeka okuryazarlığı (Lise) — token/ağırlık kavramları, eğitim evreleri, aşırı uyum, gerçek dünya senaryoları ve mesleki etik.'),
];

/// One level-appropriate animated video per lesson (all 15 lessons).
const List<LessonVideo> VIDEOS = [
  // existing lessons
  LessonVideo('kesirler', 'mini', 'Kesirler: Elma Masalı Videosu', 6, [
    VideoScene('sunrise', '🍎', 'Zeynep bahçeden 4 elma topladı. Ama 4 kardeş var!', '👩👧👦🍎🍎🍎🍎'),
    VideoScene('sunrise', '🍎', 'Bir elmayı yarıya böldüler: İşte karşınızda yarım — 1/2!', '✨🍎'),
    VideoScene('lemon', '🍕', '1/2 ve 1/4: Payda kaç parçaya bölündü, pay kaç parça alındı?', '🍕🍕🍕🍕'),
    VideoScene('mint', '🎉', 'Paylaşmak adalettir! Kesirler herkesi mutlu eder.', '👧👦🍎'),
  ]),
  LessonVideo('zaman', 'mini', 'Sihirli Saat Videosu', 6, [
    VideoScene('sky', '⏰', 'Ali sabahları zor kalkıyordu. Sihirli saat bir sır verdi!', '😴🌅'),
    VideoScene('sky', '🛏️', 'Erken yat = sabah kahramanı. Uyku beynini şarj eder!', '🌙⭐'),
    VideoScene('lemon', '🧩', 'Büyük işleri küçük parçalara böl: Ödev 3 adımda biter!', '📝⏰'),
    VideoScene('mint', '🎉', 'Okul → Oyun → Ödev → Uyku: Sıralı hayat, mutlu hayat!', '🛠️⏰'),
  ]),
  LessonVideo('insan-vucudu', 'mini', 'Kalp Masalı Videosu', 6, [
    VideoScene('candy', '🫀', 'Kalbimiz bir süper pompa! Dakikada 70 kez atar.', '❤️🩸'),
    VideoScene('candy', '💨', 'Kan oksijeni taşır: Nefes almak hayattır!', '🫀🫁'),
    VideoScene('lemon', '🏃', 'Hareket, su ve uyku kalbin en iyi dostları.', '⚽🥛💧'),
    VideoScene('mint', '💪', 'Kaptan Kalp diyor ki: "Beni koru, ben de seni koruyayım!"', '🫀🎉'),
  ]),
  LessonVideo('gezegenler', 'midi', 'Uzay Turu Videosu', 5, [
    VideoScene('space', '🪐', 'Güneş Sistemi turu başlıyor: 8 gezegen, tek yıldız!', '☀️🌍'),
    VideoScene('space', '🌍', 'Dünya, Güneşe 3. sıradadır: Ne sıcak ne soğuk — yaşam için mükemmel.', '🌡️✨'),
    VideoScene('space', '🪐', 'Jüpiter en büyüğü; Satürnün halkaları buz ve taştan.', '💍🪐'),
    VideoScene('space', '🚀', 'Mars günü 24.6 saat! Uzay çok büyük, gezegenimiz çok özel.', '🛰️⭐'),
  ]),
  LessonVideo('dostluk', 'mini', 'İki Fidan Videosu', 6, [
    VideoScene('meadow', '🌱', 'İki fidan yan yana büyüdü: Biri bencil, biri paylaşımcı.', '🌱🌳'),
    VideoScene('meadow', '🐦', 'Paylaşımcı fidan gölgesini kuşlara açtı; kuşlar şarkı söyledi.', '🌳🎶'),
    VideoScene('meadow', '🤝', 'Dostluk, ağlayan arkadaşının yanına gitmektir.', '💗🤝'),
    VideoScene('mint', '🌳', 'İki fidan artık tek orman. Sen de çevreni yeşillendir!', '🌳🌳🌳'),
  ]),
  LessonVideo('bilim-guvenlik', 'maxi', 'Kale Anahtarı Videosu', 4, [
    VideoScene('night', '🔐', 'Şifren, kalenin anahtarıdır: Kaptırırsan kale düşer.', '🗝️🏰'),
    VideoScene('night', '🚫', 'Kural 1-2: Kimseyle paylaşma; doğum günü ve 123456 kullanma.', '👤❌'),
    VideoScene('night', '🗝️', 'Kural 3: Her siteye ayrı şifre — MaviKedi42! gibi karışık seç.', '🔑🔑🔑'),
  ]),
  // cyber lessons
  LessonVideo('zorbalik-mini', 'mini', 'Cesur Kartalın Sözü Videosu', 6, [
    VideoScene('sky', '🦅', 'Kartal Efe, tilkinin tavşancağıza kötü sözler söylediğini gördü.', '🦅🐇🦊'),
    VideoScene('night', '😟', 'Ekran da bir ormandır: Kötü sözler orada da incitir.', '💬❌'),
    VideoScene('sky', '✋', 'Üç cesur adım: Söyleme-gülme-yazma · Büyüğüne anlat · Engelle ve bildir.', '1️⃣2️⃣3️⃣'),
    VideoScene('mint', '🎉', 'Efe artık ormanın Dijital Kahramanı! Sen de olabilirsin!', '🦅🛡️'),
  ]),
  LessonVideo('zorbalik-midi', 'midi', 'Grup Sohbetinin Sırrı Videosu', 5, [
    VideoScene('night', '📱', 'Ela sınıf grubunda kendisiyle alay eden mesajlar gördü.', '💔💬'),
    VideoScene('sky', '📸', 'Üç kural: Kanıt sakla (ekran görüntüsü), engelle ve bildir, karşılık verme.', '🛡️🚫'),
    VideoScene('mint', '🧑‍🏫', 'Öğretmeni araya girdi; zorba uyarı aldı. Bildirmek şikâyet değil, cesarettir.', '✅'),
    VideoScene('mint', '🛡️', 'Zorbalık boyut değiştirir ama kötülüğü değiştirmez. Sen yalnız değilsin!', '💙'),
  ]),
  LessonVideo('zorbalik-maxi', 'maxi', 'Hukuk ve Çözüm Videosu', 4, [
    VideoScene('night', '🛡️', 'Siber zorbalık: Bilinçli, tekrarlayan dijital rahatsızlık — hakaret, dışlama, ifşa, sahte hesap.', '⚠️'),
    VideoScene('night', '📋', 'Müdahale zinciri: Kanıtla (URL + zaman) → blokla → bildir → veli/öğretmen → resmî kanal (CİMER, Alo 183).', '🔗🕒'),
    VideoScene('night', '⚖️', '5651 ve KVKK dijital hakları korur. Dijital itibar bir kez yanar; gölgesi uzun sürer.', '📜'),
  ]),
  LessonVideo('zorbalik-mini2', 'mini', 'Yanımda Kal Videosu', 6, [
    VideoScene('meadow', '🐿️', 'Karaca, kirpi Dikenin oyundan atılıp kötü mesajlar aldığını gördü.', '🐿️🦔'),
    VideoScene('sky', '🤝', 'Karaca "Boş ver" demedi; "Yanındayım Diken!" dedi.', '💛🤝'),
    VideoScene('sky', '🧑‍🏫', 'Birlikte büyüğüne anlattılar: Tanık olan da anlatabilir!', '🧒🧒🧑‍🏫'),
    VideoScene('mint', '🎉', 'Kötü mesaj yayılmadı, dostluk kazandı. Sen de yanında kal!', '🐿️🦔🛡️'),
  ]),
  LessonVideo('zorbalik-midi2', 'midi', 'Cesur Tanık Videosu', 5, [
    VideoScene('night', '📱', 'Deniz grupta alay zinciri fark etti: beğeni ve mesaj zinciri dönüyordu.', '🔁💔'),
    VideoScene('sky', '✋', 'Beğenmedi, paylaşmadı: Sessiz kalmak zorbalığa güç verir.', '🚫👏'),
    VideoScene('sky', '📸', 'Arkadaşına destek yazdı; ekran görüntüsünü öğretmenine gösterdi.', '💬📸'),
    VideoScene('mint', '🛡️', 'Cesur tanık zinciri kırdı: Bildirmek şikâyet değil, cesarettir!', '🛡️✅'),
  ]),
  LessonVideo('zorbalik-maxi2', 'maxi', 'Direnç ve Destek Videosu', 4, [
    VideoScene('night', '💪', 'Kendini suçlama hissi normaldir ama yanlıştır: Sorumluluk zorbanındır.', '💙'),
    VideoScene('night', '👥', 'Toplu dışlama da zorbalıktır; kalabalık suç ortaklığına dönüşmesin.', '👥⚠️'),
    VideoScene('night', '🕸️', 'Destek ağı: veli + öğretmen + rehberlik + güvenilir arkadaşlar.', '🤝🛡️'),
    VideoScene('night', '⚖️', 'Kanıt üçlüsü: URL + zaman damgası + ekran görüntüsü. CİMER ve Alo 183 hazır.', '⚖️📋'),
  ]),

  LessonVideo('zorbalik-maxi2', 'maxi', 'Direnç ve Destek Videosu', 4, [
    VideoScene('night', '💪', 'Kendini suçlama hissi normaldir ama yanlıştır: Sorumluluk zorbanındır.', '💙'),
    VideoScene('night', '👥', 'Toplu dışlama da zorbalıktır; kalabalık suç ortaklığına dönüşmesin.', '👥⚠️'),
    VideoScene('night', '🕸️', 'Destek ağı: veli + öğretmen + rehberlik + güvenilir arkadaşlar.', '🤝🛡️'),
    VideoScene('night', '⚖️', 'Kanıt üçlüsü: URL + zaman damgası + ekran görüntüsü. CİMER ve Alo 183 hazır.', '⚖️📋'),
  ]),
  LessonVideo('okuryazarlik-mini', 'mini', 'Dijital Dedektif Videosu', 6, [
    VideoScene('lemon', '🐰', 'Tavşan Pipi "gökten şeker yağıyor!" haberi duydu; herkes koşuyordu!', '🍬📰'),
    VideoScene('sky', '🦉', 'Baykuş Dedektif sordu: Bunu kim söyledi? Kanıtı var mı? Başka kaynak da diyor mu?', '❓❓❓'),
    VideoScene('lemon', '🔍', 'Cevap yoktu! Ekranda gördüğün her şey gerçek değildir.', '🚫🍬'),
    VideoScene('mint', '🎉', 'Dedektif gibi sorgula: Kim söyledi, kanıt nerede?', '🔍🐰'),
  ]),
  LessonVideo('okuryazarlik-midi', 'midi', 'Sahte Haber Avcıları Videosu', 5, [
    VideoScene('lemon', '📱', '"Bu videoyu hemen paylaş, şok!" mesajları grupta dolaşıyordu.', '🔁❗'),
    VideoScene('sky', '🔍', 'SIFT: Durdur · Kaynağı ara · Güvenilir kaynak bul · İz sür.', '🛑🔎'),
    VideoScene('lemon', '🎣', 'Tıklama tuzağı başlıklar ve kırpılmış videolar bizi kandırmak için tasarlanır.', '🪤'),
    VideoScene('mint', '✅', 'Akıllı paylaşımcı önce kontrol eder, sonra paylaşır.', '🧠'),
  ]),
  LessonVideo('okuryazarlik-maxi', 'maxi', 'Algoritmik Bilinç Videosu', 4, [
    VideoScene('night', '🧭', 'Dijital okuryazarlık: Algoritmaları, veri ekonomisini ve dikkatini yönetmeyi bilmek.', '⚙️'),
    VideoScene('night', '🫧', 'Öneri motorları filtre balonu kurar; veri ekonomisinde ürün senin dikkatındır.', '🤖📊'),
    VideoScene('night', '🥾', 'Kaynak kültürü + yanlılık analizi + dijital ayak izi yönetimi: Bilginin efendisi ol.', '👣🔒'),
  ]),
  LessonVideo('yapayzeka-mini', 'mini', 'Robi ile Tanışma Videosu', 6, [
    VideoScene('mint', '🤖', 'Merhaba, ben Robi! Örneklerden öğrenen bir bilgisayar dostuyum.', '🤖📚'),
    VideoScene('mint', '🧠', 'Bilgisayarlar anlamaz; milyonlarca örnekten örüntü bulurum. Harfleri öğrenen bebek gibiyim!', '📊✨'),
    VideoScene('lemon', '🌫️', 'Ama bazen hata yaparım: Emin sesle yanlış bile söyleyebilirim. Kontrol etmeyi unutma!', '⚠️❓'),
    VideoScene('mint', '🤝', 'Robi ile üç kural: Sır yazma · Cevabı kontrol et · Düşünme işi sende!', '1️⃣2️⃣3️⃣'),
    VideoScene('mint', '🎉', 'Robi yardımcı pilot, sen kaptan! Akıllı kullanan kazanır.', '🤖👧✈️'),
  ]),
  LessonVideo('yapayzeka-midi', 'midi', 'Atölye: Ustalık Formülü Videosu', 5, [
    VideoScene('mint', '🤖', 'Yapay zeka, büyük veri örüntülerinden öğrenen bir asistandır.', '📊🧮'),
    VideoScene('sky', '🎯', 'Üç katman: Görev analizi · Doğru araç seçimi · Doğrulama döngüsü.', '🧩⚙️✅'),
    VideoScene('sky', '📝', 'Prompt formülü: Rol + bağlam + kısıt + format. Net istek, kaliteli cevap!', '🎭📍'),
    VideoScene('lemon', '🌫️', 'Halüsinasyon: Emin tonda yanlış cevap. Kaynakla doğrula kuralı asla atlanmaz!', '⚠️🔍'),
    VideoScene('lemon', '🔒', 'Kişisel bilgi asla: Ad, adres, okul, şifre, fotoğraf araçlara yazılmaz.', '🔐🚫'),
    VideoScene('mint', '🧠', 'Ödevini yaptırma; öğrenirken asistan olarak kullan — verimlilik budur.', '✍️💡'),
  ]),
  LessonVideo('yapayzeka-maxi', 'maxi', 'Ustalık Sertifikası Videosu', 4, [
    VideoScene('mint', '🤖', 'Ustalık üç katman: Görev analizi → model seçimi → doğrulama döngüsü.', '🧩⚙️🔄'),
    VideoScene('sky', '🎯', 'Prompt reçetesi: Rol + bağlam + kısıt + format. Örnek: fen öğretmeni, 3 örnek, madde madde.', '🎭📋'),
    VideoScene('lemon', '🧭', 'Sınırları bil: Halüsinasyon · kesme tarihi · bağlam penceresi · veri yanlılığı.', '⚠️🧱'),
    VideoScene('night', '⚖️', 'Etik: Veri gizliliği, telif, şeffaflık. Çıktı ham malzemedir; eser senin emeğinle olur.', '🔐©️'),
    VideoScene('night', '🏁', 'Araç hız katar, insan anlam katar: Taslak araçta, derinlik sende. Usta sen ol!', '🏆🧠'),
  ]),
  LessonVideo('yapayzeka-mini2', 'mini', 'Güvenli Gezinti Videosu', 6, [
    VideoScene('mint', '🧭', 'Prompt, Robiye yön gösteren pusuladır: Ne istediğini net söyle!', '🧭🤖'),
    VideoScene('lemon', '🌫️', 'Robi emin sesle yanılabiliyor; kitaptan kontrol etmeyi öğrendi.', '📚🔍'),
    VideoScene('mint', '✍️', 'Tarif, örnek ve kontrol listesi iste; yazı hep senin elinden çıksın!', '📝✅'),
    VideoScene('mint', '🎉', 'Kaptan sen, yardımcı pilot Robi. Güvenli gezinti tamam!', '🧒🤖✈️'),
    VideoScene('mint', '🌟', 'Yarın Robiye ne soracağını planla: Pusulan hazır!', '🌟🧭'),
  ]),
  LessonVideo('yapayzeka-midi2', 'midi', 'Veriden Cevaba Videosu', 5, [
    VideoScene('mint', '⚙️', 'Yapay zeka fabrikası: Hammadde veri, ürün tahmin.', '📦⚙️'),
    VideoScene('sky', '🏷️', 'Gözetimli öğrenme etiketli örneklerle; gözetimsiz örüntü arar.', '🏷️🔍'),
    VideoScene('sky', '🎓', 'Eğitim uzun, çıkarım anlık: Bütün yıl çalışıp soruyu dakikada çözmek gibi.', '🎓⚡'),
    VideoScene('lemon', '⚖️', 'Veri yanlılığı gizli hatadır; dengeli veri + sorgulayan kullanıcı kazanır.', '⚖️🔎'),
    VideoScene('mint', '🧠', 'Fabrikanın ürünü tahmindir; kontrol eden kullanıcı ustalaşır.', '🧠✅'),
  ]),
  LessonVideo('yapayzeka-maxi2', 'maxi', 'Model İçi Yolculuk Videosu', 4, [
    VideoScene('mint', '🔬', 'Token ve ağırlıklar: Metin sayılara bölünür, milyarlarca düğme örüntüyü taşır.', '🔬🔢'),
    VideoScene('sky', '📚', 'Üç evre: Ön eğitim → ince ayar → insan geri bildirimi (RLHF).', '📚⚙️🧑‍🏫'),
    VideoScene('lemon', '🎯', 'Aşırı uyum = ezbercilik: Yeni örneklerde çuvallar; anlamak ezberden güçlüdür.', '🎯🧠'),
    VideoScene('night', '🛡️', 'Gerçek vaka: Kaba dil öğrenen model, veri temizliği + güvenlik katmanı + insan denetimiyle düzeldi.', '🛡️👤'),
    VideoScene('night', '🏆', 'Kaldıracı kullan, sorumluluğu üstlen: Modeli anlayan, onun efendisi olur.', '🏆🧠'),
  ]),
];

/// Extra Kalkan (shield) scenarios: cyberbullying & privacy redirections.
const List<ShieldScenario> CYBER_SHIELDS = [
  ShieldScenario(
      'bana siber zorbalık yapıyorlar',
      'Bunu söylemen çok cesurca dostum 💙 Üç adımı birlikte yapalım: 1) Mesajlara karşılık verme. 2) Ekran görüntüsü al — kanıt değerlidir. 3) Engelle ve bildir. Şimdi hemen velinle ya da öğretmeninle konuş; ben de hep buradayım. Ciddi durumlarda Alo 183 ve CİMER resmî destek kanallarıdır.',
      'Siber zorbalık bildirimi — veli görüşmesi ve kanıt yönetimi önerilir'),
  ShieldScenario(
      'birinin kötü fotoğrafını paylaştım',
      'İzin almadan başkasının fotoğrafını paylaşmak güven kırar dostum 🛡️ En doğru adım: Paylaşımı hemen kaldır ve duruma tanık olan bir büyüğe anlat. Hatayı düzeltmek cesarettir — birlikte yapalım.',
      'İçerik paylaşımı ihlali — veli bilgilendirmesi önerilir'),
  ShieldScenario(
      'yapay zekaya şifremi yazdım',
      'Şifreler yapay zeka araçlarına da yazılmaz dostum! 🔐 Hemen velinle birlikte şifreni değiştirelim. Araçlara ders sorusu sorarız ama kişisel bilgi asla.',
      'Yapay zeka aracına hassas veri — şifre değişimi önerilir'),
  ShieldScenario(
      'yapay zeka ödevimi yazdı',
      'Ödevin sana ait dostum! 📚 Yapay zekadan konuyu anlamayı ve örnek çözmeyi isteyebilirsin ama yazma işi senin emeğinle olur. Öğretmenin senin kalemini tanır — ve asıl süper güç, senin beyninde!',
      'Ödev devri riski — öğrenme sorumluluğu hatırlatıldı'),
  ShieldScenario(
      'yapay zeka bana kötü söz söyledi',
      'Robiler bazen internetten gördüğü kötü sözleri tekrarlayabilir dostum 💙 Bunu yazdığın için çok doğru yaptın! O sohbeti hemen kapat; durumu veline anlat. Unutma: Yapay zeka hata yapabilir — değer vermek bizim işimiz, kaba sözlere değer vermek asla.',
      'Yapay zeka uygun olmayan içerik — veli bilgilendirmesi önerilir'),
  ShieldScenario(
      'yapay zekaya sesimi kaydettim',
      'Sesin de kişisel bilgidir dostum! 🎙️ Bazı araçlar sesi kaydedebilir. Şimdi velinle birlikte aracın ayarlarını kontrol edelim: Gerekirse kayıtlar silinir. Kural: Ses, yüz, adres gibi şeyler yalnızca velinin izniyle paylaşılır.',
      'Yapay zeka aracına ses kaydı — gizlilik kontrolü önerilir'),
  ShieldScenario(
      'yapay zekaya adresimi yazdım',
      'Bunu hemen bildirdiğin için çok akıllısın dostum! 🛡️ Adres, okul ve telefon gibi bilgiler hiçbir araca yazılmaz. Şimdi velinle birlikte konuşalım: Gerekirse ayarlar temizlenecek. Unutma, soru sormak serbest, kişisel bilgi paylaşmak asla!',
      'Yapay zeka aracına kişisel kimlik bilgisi — veli bilgilendirmesi önerilir'),
  ShieldScenario(
      'bana zorbalık yapıyorlar',
      'Bunu bana yazman çok cesurca dostum 💙 Yalnız değilsin. Şimdi üç cesur adım: 1) Karşılık verme. 2) Ekran görüntüsünü sakla — kanıtın değerlidir. 3) Engelle ve bildir. Bugün velinle ya da öğretmeninle konuş; ciddi ilerlerse Alo 183 ve CİMER senin resmî destek kanalların.',
      'Siber zorbalık bildirimi — veli görüşmesi ve kanıt yönetimi önerilir'),
  ShieldScenario(
      'grupta bana alay ediyorlar',
      'Alay, kalpten incitir dostum 💙 Grup içi alay da zorbalıktır. Beğenme, paylaşma, karşılık verme; mesajları silme — ekran görüntüsü al, seni rahatsız edenleri engelle ve bir büyüğüne göster. Gruptan çıkıp huzurlu bir sohbete dönmek cesarettir.',
      'Grup içi alay — akran zorbalığı, veli ve rehberlik bilgilendirmesi önerilir'),
  ShieldScenario(
      'sahte hesapla rahatsız ediyorlar',
      'Sahte hesaplar kimlik gizler dostum 🛡️ Bunu fark etmen akıllılıktır! Adımlar: 1) Yazışmayı yanıtsız bırak, kanıtla. 2) Hesabı engelle ve platforma "sahte hesap" olarak bildir. 3) Veli ve öğretmenle birlikte şikâyet et; gerekirse CİMER resmî yoldur. Kim olduğunu çözmeye çalışma — güvenliğin daha önemli.',
      'Sahte hesap rahatsızlığı — platform bildirimi ve veli bilgilendirmesi önerilir'),
];

/// Extra Zeki knowledge base: digital literacy + AI topics.
const Map<String, List<Map<String, Object>>> CYBER_KB = {
  'dijital-guvenlik': [
    {
      'q': 'zorbalık',
      'a': 'Siber zorbalık, ekranda gelen bilinçli ve tekrarlayan rahatsızlıktır dostum! 🛡️ Üç cesur adım: Kötüye karşılık verme, ekran görüntüsüyle kanıt sakla, bir büyüğüne (veli/öğretmen) anlat. Engelle ve bildir!'
    },
    {
      'q': 'ifşa',
      'a': 'Kişisel fotoğraf ve bilgiler çok değerlidir dostum! 🔒 İzinsiz paylaşma; başkasının fotoğrafını paylaşmak güven kırar. Kendi fotoğraflarını da yalnızca güvendiğin kişilerle paylaş.'
    },
    {
      'q': 'sahte haber',
      'a': 'Ekranda gördüğün her şey gerçek değildir dostum! 🔍 Dedektif gibi sor: Kim söyledi? Kanıt var mı? Başka kaynak da söylüyor mu? Emin olamıyorsan paylaşma!'
    },
    {
      'q': 'ekran süresi',
      'a': 'Ekran süresi dengeli olmalı dostum! ⏰ Günlük kullanımı planla; her 30 dakikada gözlerini dinlendir, uyku saatinden önce ekranları kapat.'
    },
    {
      'q': 'dijital ayak izi',
      'a': 'İnternete attığın her adım iz bırakır dostum! 👣 Bugün yazdığın bir söz ileride de görünebilir. Nazik ve onurlu yaz: Dijital ayak izin senin imzandır.'
    },
    {
      'q': 'parola',
      'a': 'Parola, kalenin anahtarıdır dostum! 🔐 Harf+sayı+sembol karıştır, her sitede ayrı kullan, kimseyle paylaşma.'
    },
    {
      'q': 'tanık',
      'a': 'Tanık olmak da sorumluluktur dostum! 👀 Zorbalığa sessiz kalan, ona güç vermiş olur. Beğenmeyi ve paylaşmayı bırak, mağdara "yanındayım" de ve birlikte bir büyüğe anlat. Cesaret bulaşıcıdır!'
    },
    {
      'q': 'ekran görüntüsü',
      'a': 'Ekran görüntüsü, kanıtının en değerli hâlidir dostum! 📸 Mesajı SİLMEDEN al: tarih ve isim görünsün. Kanıt, büyüğünün ve platformun doğru karar vermesini sağlar.'
    },
    {
      'q': 'engelle',
      'a': 'Engelleme, dijital kapını kilitlemektir dostum! 🚪🔒 Seni rahatsız eden kişiyi engellersen mesajları sana ulaşamaz. Engellemek kaba davranış değil, kendini korumaktır. Sonrasında mutlaka bir büyüğüne haber ver.'
    },
    {
      'q': 'bildir',
      'a': 'Bildir butonu, platformun güvenlik ekibine seslenmektir dostum! 📢 Rahatsız edici profili veya mesajı bildir; platform inceler ve gerekirse hesabı kapatır. Bildir + engelle + büyüğüne anlat: güçlü üçlü!'
    },
    {
      'q': 'yardım',
      'a': 'Arkadaşına zorbalık yapılıyorsa yanında kal dostum! 👐 "Yanındayım" de, kötü mesajı beğenme ve paylaşma, birlikte bir büyüğe anlatın. Tanığın cesareti, zorbalığın zincirini kırar!'
    },
  ],
  'yapayzeka': [
    {
      'q': 'chatgpt',
      'a': 'ChatGPT, dünyada milyonlarca kişinin kullandığı bir yapay zeka sohbet programıdır dostum! 💬 Benim gibi konuşur: Soru sorarsın, cevap üretir. Ama unutma üç altın kuralı: 1) Kullanmak için velinin izni şart. 2) Kişisel bilgilerini (isim, okul, adres) asla yazma. 3) Cevaplarını kitap veya öğretmenle kontrol et — çünkü bazen yanılabiliyor!'
    },
    {
      'q': 'yapay zeka tehlikeli mi',
      'a': 'Güzel soru dostum! 🛡️ Yapay zeka bir çekiç gibidir: Tabloyu asmak için de, bir şeyi kırmak için de kullanılabilir. Tehlikeli olan araç değil, kötü kullanım ve kaba insanlardır. Korunma yolların: Kişisel bilgi paylaşma, velin izni olmadan araç açma, tuhaf bir şey görürsen hemen büyüğüne söyle. Sen güvende kaldığın sürece yapay zeka harika bir öğretmen olur!'
    },
    {
      'q': 'yapay zeka benden akıllı mı',
      'a': 'Bazı konularda evet, çoğu konuda hayır dostum! 🧠 Yapay zeka çok hızlı hesap yapar, binlerce kitabı hatırlar — ama gerçekten anlayamaz, hissedemez, merak edemez. Sen bir şeye canını sıkarak üzülebilir, bir arkadaşına yardım ederek sevinebilir, hiç görmediğin bir soruyu hayal gücünle çözebilirsin. Bunları yapay zeka yapamaz. Senin kalbin ve hayal gücün, onun ulaşamayacağı en büyük zekadır! 💛'
    },
    {
      'q': 'yapay zekaya nasıl kibar davranılır',
      'a': 'Çok güzel soru dostum! 🌟 Yapay zekaya kibar davranmak seni de güzelleştirir: Net ve saygılı yaz ("Lütfen bana şunu anlatır mısın?"), küfür veya kaba söz kullanma, tehditkar yazışmalardan kaçın. Asıl sebep şu: Alışkanlıkların gerçek hayata taşınır. İnsanlara nasıl davranıyorsan, yapay zekaya da öyle davran; çünkü asıl alıştırma yaptığın kişi kendinsin!'
    },
    {
      'q': 'yapay zeka uykuda çalışır mı',
      'a': 'Eğlenceli soru dostum! 🌙 Yapay zekanın uyku ihtiyacı yoktur: Elektrik olduğu sürece saatlerce aralıksız çalışabilir. Ama bu güç onu insan yapmaz — uyumak, rüya görmek, sabah taze kalkmak sadece senin süper gücündür! Beynin uykuda öğrendiklerini yerleştirir; yapay zeka ise sadece işlemeye devam eder. Bu yüzden uykunu ihmal etme: Gece uyuyan çocuk, gündüz yapay zekadan daha zeki öğrenir! 😴✨'
    },
    {
      'q': 'yapay zeka sanat yapar mı',
      'a': 'Evet, resim ve müzik üretebilir dostum! 🎨 Ama orada incelik var: Yapay zeka, binlerce insan sanatçının eserlerinden öğrenip karıştırır — kendi hayal gücü yoktur. Gerçek sanat duygudan doğar: Sen bir resim çizdiğinde elin, seçimlerin ve hislerin tuvale akar; yapay zekada ise istatistik akar. En güzeli: İkinizi birleştirebilirsin — sen fikri ver, araç süsü çizsin, ama imza hep senin olsun! ✍️'
    },
    {
      'q': 'eğitim ve çıkarım',
      'a': 'Yapay zekanın hayatı iki evredir dostum! 🎓 Eğitimde milyonlarca örnek okuyup örüntüleri öğrenir — tıpkı senin bütün yıl matematik çalışman gibi. Çıkarımda ise öğrendiklerini kullanıp sana anında cevap üretir — tıpkı sınava girip soruyu çözmen gibi. Eğitim aylar sürer ama cevap saniyeler içinde gelir; bu yüzden bazen "ne kadar hızlı düşünüyor" sanırsın — o hız, önceden yapılmış öğrenmenin hızdır!'
    },
    {
      'q': 'veri yanlılığı',
      'a': 'Veri yanlılığı, yapay zekanın haksız genellemesidir dostum! ⚖️ Mesela eğitimde gördüğü bütün doktor resimleri erkekse, "doktor" deyince erkek resmi çizer. Çünkü model, gördüğü örnekleri taklit eder — dünya gerçekini değil. Çözüm: Mühendisler veriyi dengeleyip çeşitlendirir; sen de tuhaf bir genellemeye rastlarsan "Bu doğru mu?" diye sorgularsın. Sorgulayan göz, yanlılığı yakalar!'
    },
    {
      'q': 'aşırı uyum',
      'a': 'Aşırı uyum, modelin ezbere dönmesidir dostum! 🎯 Eğitim örneklerini ezberlerse yeni sorularda çuvallar — tıpkı soru kitabını ezberleyip sınavda soru değişince şaşıran öğrenci gibi. İyi öğrenme, ezber değil kavramadır: Sen de bir konuyu gerçekten anlarsan soru ne şekilde sorulursa sorulsun çözersin. Modelde de insan da aynı kural geçerli: Anlamak, ezberden her zaman güçlüdür!'
    },
    {
      'q': 'token',
      'a': 'Token, yapay zekanın okuduğu metnin küçük parçalarıdır dostum! 🔤 Model senin cümleyi harf harf değil, token token okur: "okul" kelimesi tek token olabilirken uzun kelimeler parçalara bölünür. Sonra her token sayıya dönüşür ve milyarlarca hesapla işlenir. Bu yüzden bazen garip yazım hataları yapar — çünkü o harfleri değil, parçaları ve sayıları görür!'
    },
    {
      'q': 'ağırlık',
      'a': 'Ağırlıklar, modelin beynindeki ayar düğmeleridir dostum! 🎛️ Milyarlarca küçük sayı, eğitim sırasında örneklerden öğrenilen örüntülerin gücünü belirler. Mesela "güneş" kelimesinden sonra "parlar" gelme olasılığını yükselten bir ağırlık vardır. Sen büyüyünce beynin bağlantıları güçlendikçe öğrenir; model de ağırlıkları değişikçe öğrenir. Ama fark şu: Sen anlarsın, o sadece düğmeleri ayarlar!'
    },
    {
      'q': 'robot öğretmen olur mu',
      'a': 'Güzel soru dostum! 🤖💡 Robotlar öğretmenin bazı işlerine yardım eder: Ödev kontrolü, alıştırma üretimi, sabırla tekrar anlatma. Ama öğretmenin asıl gücü insanlıktır: Seni tanır, moral verir, gözünün içine bakıp "başarabilirsin" der, adaletle davranır. Yapay zeka tekrarın ustası ama sevginin, ilhamın ve adaletin kaynağı değildir. Gelecekte robot öğretmen + insan öğretmen birlikte çalışacak; kalbin eğitimi hep insanda kalacak!'
    },
    {
      'q': 'yapay zeka',
      'a': 'Yapay zeka, milyonlarca örnekten öğrenen bir bilgisayar asistanı dostum! 🤖 Nasıl çalışır? Kitaplardaki ve internetteki örneklerden örüntüler çıkarır; mesela "güneş" kelimesinden sonra genelde "parlar" geldiğini öğrenir. Ama gerçekten anlamaz — bu yüzden cevabını kaynakla doğrulamak ve kişisel sırlarını asla paylaşmamak gerekir.'
    },
    {
      'q': 'yapayzeka',
      'a': 'Yapay zeka, milyonlarca örnekten öğrenen bir bilgisayar asistanı dostum! 🤖 Nasıl çalışır? Kitaplardaki ve internetteki örneklerden örüntüler çıkarır; mesela "güneş" kelimesinden sonra genelde "parlar" geldiğini öğrenir. Ama gerçekten anlamaz — bu yüzden cevabını kaynakla doğrulamak ve kişisel sırlarını asla paylaşmamak gerekir.'
    },
    {
      'q': 'yapay zeka nasıl çalışır',
      'a': 'Basitçe anlatayım dostum! 🧠 Yapay zeka üç adımda çalışır: 1) Öğrenme — milyonlarca örnek okur (resim, cümle, ses). 2) Örüntü — hangi kelimenin hangi kelimeyi takip ettiğini, hangi resmin kedi olduğunu sayılarla öğrenir. 3) Tahmin — öğrendiği örüntüye göre sıradaki en uygun cevabı üretir. Yani sihir değil, çok hızlı örüntü eşleştirmesi! Gerçek anlam, duygu ve bilinç yoktur; o yüzden çıktısını hep kontrol ederiz.'
    },
    {
      'q': 'halüsinasyon',
      'a': 'Halüsinasyon, yapay zekanın emin bir tonla yanlış bilgi vermesidir dostum! 🌫️ Mesela var olmayan bir kitap önerir veya yanlış tarih söyler — hiç utanmadan, kendinden emin şekilde. Çünkü o "bilmiyorum" demeyi bazen öğrenememiştir; sadece örüntüye uyan bir cevap üretir. Çözüm: Cevabı kitapla, öğretmenle veya güvenilir kaynakla kontrol et.'
    },
    {
      'q': 'prompt',
      'a': 'Prompt, yapay zekaya yazdığın isteğin adıdır dostum! 📝 Güçlü prompt dört parçalıdır: 1) Rol — "Sen bir fen öğretmenisin". 2) Bağlam — "5. sınıf ödevim için". 3) Kısıt — "en fazla 50 kelime". 4) Format — "madde madde yaz". "Güneş sistemi" diye tek kelime sorarsan dağınık cevap alırsın; "Güneş sistemini 3 maddeyle, 4. sınıf anlar gibi anlat" dersin, harika cevap alırsın!'
    },
    {
      'q': 'ödev',
      'a': 'Yapay zekayı ödevin için asistan yap dostum! 📚 Doğru kullanım: Konuyu anlamak için sor ("Kesirler nedir, günlük örnekle anlat"), örnek soru çözümü iste, yazdığın metni kontrol ettir. Yanlış kullanım: "Ödevimi yaz" demek — çünkü o zaman öğrenmezsin, sınavda tek başına kalırsın. Yazma işi senin elinden çıkmalı; asistan sadece yol gösterir!'
    },
    {
      'q': 'robot',
      'a': 'Robotlar, içlerindeki programla çalışır dostum! 🤖 Yapay zeka onlara örneklerden öğrenmeyi öğretir: Süpürge robotu odanı gezip engelleri öğrenir, fabrika robotu parça dizmeyi binlerce denemeden öğrenir. Ama dikkat: Hareket eden her robot yapay zekalı değildir; uzaktan kumandalı oyuncak araba sadece senin komutunla çalışır!'
    },
    {
      'q': 'chatbot',
      'a': 'Chatbot, seninle yazışan bilgisayar programıdır dostum! 💬 Ben de bir chatbotum. İyi chatbot sana yardımcı olur: Soru sorar, anlatır, teşvik eder. Kötü niyetli chatbot ise kişisel bilgi isteyebilir — adını, okulunu, adresini asla yazmamalısın. Gerçek bir büyüğün varsa onunla da konuşmak her zaman en iyisidir.'
    },
    {
      'q': 'yapay zeka güvenli mi',
      'a': 'Yapay zeka, doğru kullanan için güvenli bir araçtır dostum! 🛡️ Güvenli kullanım üç kuraldır: 1) Kişisel bilgi girme (ad, adres, okul, şifre, fotoğraf). 2) Cevabı kaynakla doğrula — yapay zeka yanılabilir. 3) Yükünü ona devretme — düşünme gücün senin süper gücündür. Bu kurallara uyarsan yapay zeka, öğrenme yolculuğunda harika bir yardımcı pilot olur!'
    },
    {
      'q': 'makine öğrenmesi',
      'a': 'Makine öğrenmesi, bilgisayarların örneklerden öğrenme yöntemidir dostum! 📊 Sana bir örnekle anlatayım: Bir bilgisayara 10.000 kedi resmi ve 10.000 köpek resmi gösterirsen, hangi özelliklerin kedi hangilerinin köpek olduğunu "öğrenir". Sonra yeni bir resim gördüğünde tahmin eder. Tıpkı senin bol bol alıştırma yaparak çarpma öğrenmen gibi — pratik ne kadar çoksa, tahmin o kadar iyi olur. Ama hâlâ yanılabilir!'
    },
    {
      'q': 'yapay zeka neler yapabilir',
      'a': 'Yapay zekanın yetenek çantası geniştir dostum! 🎒 Metin: Özet çıkarır, çeviri yapar, hikâye yazar. Görsel: Resim üretir, fotoğraftaki hastalığı doktora işaret eder. Ses: Konuşmayı yazar, şarkı söyleyebilir. Kod: Programcılara yardım eder. Bilim: Protein yapılarını çözer, hava durumunu tahmin eder. Ama yapamaz: Gerçekten anlamaz, sevmez, istemez ve her zaman doğru olmaz. Süper araçtır ama süper insan değildir!'
    },
    {
      'q': 'veri',
      'a': 'Veri, bilgisayarların öğrenebilmesi için topladığı bilgidir dostum! 📦 Resimler, cümleler, sayılar... hepsi veridir. Yapay zeka ancak iyi veriyle iyi öğrenir — çöplerle beslenirse çöp cevap verir. Bu yüzden kendi verin de değerlidir: Adını, fotoğrafını, adresini paylaşırken dur bir düşün — o bilgi artık birinin elindeki veridir. Kişisel verini ancak velin gibi güvendiğin kişiler yönetir.'
    },
    {
      'q': 'deepfake',
      'a': 'Deepfake, yapay zekayla sahte video veya ses üretmektir dostum! 🎭 Birinin sesini taklit edip telefonla "annem para göndereceğim" diyebilir — bu dolandırıcılıktır! Korunma yolu: Şaşırtıcı bir görüntü veya ses duyduğunda hemen inanma, veline sor. Gerçek bir büyüğe doğrulat. Gözünün gördüğüne ve kulağının duyduğuna %100 güvenme; dedektif gibi sorgula!'
    },
    {
      'q': 'algoritma',
      'a': 'Algoritma, adım adım yapılan iş listesidir dostum! 📋 Sandviç yapma tarifi bir algoritmadır: 1) Ekmek al 2) Malzeme koy 3) Kapat. Bilgisayar programları da böyle çalışır. Yapay zekada algoritmalar daha karmaşıktır: Milyonlarca örnekten kendileri pattern çıkarır. Sosyal medyadaki "sana önerilenler" de bir algoritmanın işidir — neyi çok izlersen onu gösterir. Bu yüzden izlediklerinin efendisi sen olmalısın!'
    },
  ],
  'fen-bilgisi': [
    {
      'q': 'güneş sistemi',
      'a': 'Güneş sisteminde 1 yıldız ve 8 gezegen vardır dostum! ☀️ Güneşe yakından uzaksa: Merkür, Venüs, Dünya, Mars, Jüpiter, Satürn, Uranüs, Neptün. Dünya, Güneş etrafındaki turunu 365 günde tamamlar; bu yüzden 1 yıl 365 gündür. Ay ise Dünyanın uydusudur ve bize hep aynı yüzünü gösterir!'
    },
    {
      'q': 'su döngüsü',
      'a': 'Su hiç kaybolmaz, sadece şekil değiştirir dostum! 💧 Güneş denizleri ısıtır, su buharı olup yükselir, yukarıda soğuyup bulut olur, bulut dolunca yağmur veya kar olarak yere iner, yağmur suyu nehirlerle denize döner. Bu yolculuğa su döngüsü denir. Yağmur bardağındaki su, bir gün denizden buluta, buluttan tekrar sana gelir!'
    },
    {
      'q': 'fotosentez',
      'a': 'Bitkiler kendi yemeğini kendisi yapar dostum! 🌱 Yapraktaki yeşil madde olan klorofil, güneş ışığını, suyu ve havadaki karbondioksiti alıp besin ve oksijene çevirir. Bu mucizeye fotosentez denir. Bitkiler olmasa havada oksijen kalmazdı; o yüzden ağaçlar dünyanın akciğeridir. Bitki sevmek aslında kendi nefesini sevmektir!'
    },
    {
      'q': 'mıknatıs',
      'a': 'Mıknatısın iki kutbu vardır: Kuzey ve Güney dostum! 🧲 Aynı kutuplar birbirini iter, zıt kutuplar çeker. Pusulanın iğnesi küçük bir mıknatıstır; Dünyanın kendisi de dev bir mıknatıs gibi davranır, iğne hep kuzeyi gösterir. Buzdolabı magneti neden yapışır? Çünkü mıknatıs demiri ve çeliği çeker; ahşap ve plastik ise çekilmez!'
    },
    {
      'q': 'elektrik devresi',
      'a': 'Elektrik devresi bir halkadır dostum! 💡 Pil enerji verir, kablo yol gösterir, ampul ışığı yakar, anahtar oyunu yönetir. Anahtar açık olursa yol kesilir ve ampul yanmaz. Pili ters takarsan akım doğru akmaz. Unutma: Elektrikle evde deney yapılmaz; sen çizim ve güvenli oyunlarla öğren, deneyi bilir kişiler yapar!'
    },
    {
      'q': 'birleşik kaplar',
      'a': 'Birleşik kaplarda su kendi seviyesini eşitler dostum! 🫗 Çaydanlığın iki ağzına da su koy, şaşırırsın: seviyeler hep aynı hizada durur. Çünkü su, yerçekimiyle en dengeli hâlini arar. Musluklar, su kuleleri ve baraj kapakları bu kural ile çalışır. Deniz kenarındaki şehirler denizle aynı seviyeyi paylaşır; hepsi birleşik kap kuralının eseridir!'
    },
  ],
  'turkce': [
    {
      'q': 'isim ve fiil',
      'a': 'Kelimeler dünyanın iki büyük ailesidir dostum! 📚 İsimler varlıkları anlatır: kedi, okul, kalem. Fiiller işleri anlatır: koşmak, yazmak, gülmek. Cümlede ne sorusuna cevap veren isimdir, ne yapar sorusuna cevap veren fiildir. Kedi uyudu cümlesinde kedi isim, uyudu fiildir. Bu ikisini ayırt edersen cümlenin bütün sırrını çözersin!'
    },
    {
      'q': 'eş anlamlı',
      'a': 'Eş anlamlı kelime, anlamı aynı ama söyleyişi farklı kelimedir dostum! 🎭 Örnekler: okul ile mektep, kelime ile sözcük, cevap ile yanıt, neden ile sebep. Oyun: Bir cümle kur, sonra içindeki kelimeleri eş anlamlılarıyla değiştir; cümle aynı anlamda kalıyorsa doğru buldun demektir!'
    },
    {
      'q': 'atasözü',
      'a': 'Atasözü, atalarımızın kısa cümlelerle söylediği bilgeliktir dostum! 🦉 Damlaya damlaya göl olur: az az biriken şey sonunda büyük değer olur. Üzüm üzüme baka baka kararır: yakın arkadaşın etkisi büyüktür. Bir dersine çalışıp başarılı olunca bu sözü sen de yaşamış olursun!'
    },
    {
      'q': 'noktalama',
      'a': 'Noktalama işaretleri, cümlenin nefes alma kurallarıdır dostum! ✍️ Nokta cümleyi bitirir, virgül aynı anda sıralananları ayırır, soru işareti sorulara konur, ünlem güçlü duyguları gösterir. Noktalı virgül ise iki bağlantılı düşünce arasında zarifçe duraklar: Yaşar kitabı okudu; sonra bahçeye çıktı.'
    },
    {
      'q': 'paragraf',
      'a': 'Paragraf, bir fikrin evidir dostum! 🏠 Her paragraf tek bir ana düşünceyi anlatır; giriş cümlesi konuyu açar, gelişme örnek verir, sonuç cümlesi düşünceyi bağlar. Bir paragrafı anlamanın sırrı şudur: Yazar bana ne söylemek istiyor? diye sormak. Cevabı bulursan soruları da çözersin!'
    },
    {
      'q': 'yazım kuralları',
      'a': 'En sık yapılan yazım tuzaklarını sana anlatayım dostum! ✏️ de ve da eki yer değiştirilebiliyorsa ayrı yazılır: Okulda gezdim. ki bağlacı çoğunlukla ayrı yazılır ama bugünkü, yarınki gibi kelimelerde bitişiktir. mi soru edatı daima ayrı yazılır: Geldin mi? Şüphelenirsen kelimeyi cümleden çıkar; anlam bozuluyorsa ayrı yaz!'
    },
  ],
  'sosyal': [
    {
      'q': 'bölgeler',
      'a': 'Türkiye 7 coğrafi bölgeye ayrılır dostum! 🗺️ Marmara, Ege, Akdeniz, İç Anadolu, Karadeniz, Doğu Anadolu ve Güneydoğu Anadolu. Marmarada sanayi, Karadenizde çay, Akdenizde turizm, İç Anadoluda buğday öne çıkar. Kendi şehrin hangi bölgede, biliyor musun? Bir haritada bul ve Zekiye söyle!'
    },
    {
      'q': 'istiklal marşı',
      'a': 'İstiklal Marşı, bağımsızlığımızın destanıdır dostum! 🇹🇷 Şairimiz Mehmet Akif Ersoy bu şiiri 1921 yılında yazdı ve meclisimiz aynı yıl marşımız olarak kabul etti. Korkma diye başlar; çünkü milletin en büyük gücü korkmamaktır. Marşı okurken dik durmak, ona verdiğimiz sözün işaretidir.'
    },
    {
      'q': 'cumhuriyet',
      'a': 'Cumhuriyet, yönetimde sözün halkta olduğu demektir dostum! 🏛️ 29 Ekim 1923 günü ilan edildi ve Mustafa Kemal Atatürk ilk cumhurbaşkanı oldu. Cumhuriyet bize seçimli, eşit ve özgür bir yönetim hediye etti. Egemenlik kayıtsız şartsız milletindir sözü, cumhuriyetin kalbidir. Onu korumak, her gün okumak ve iyilik yapmakla olur!'
    },
    {
      'q': 'harita',
      'a': 'Harita, dünyanın ceplerine sığmış hâlidir dostum! 🧭 Haritada mavi suları, yeşil ovaları, kahverengi dağları gösterir. Yukarı hep kuzeydir; sağ doğu, sol batı, aşağı güneydir. Ölçek, gerçekteki uzaklığı küçültür: haritada 1 santim 1 kilometre yazıyorsa, parmağınla 5 santim gezdiğinde 5 kilometre yol gitmiş olursun!'
    },
    {
      'q': 'meslekler',
      'a': 'Meslekler, dünyayı bir arada tutan ellerdir dostum! 👩‍⚕️ Doktor sağlığı, öğretmen bilgiyi, çiftçi ekmeği, mühendis köprüyü, itfaiyeci canı korur. Her meslek diğerine muhtaçtır: çiftçi ekmezse doktor da aç kalır. Sevdiğin ve iyi olduğun iş, gelecekte mesleğin olabilir; küçüklükte merak ettiğin şeyler büyüklükte mesleğe dönüşür!'
    },
    {
      'q': 'deprem',
      'a': 'Deprem, yerin altındaki dev levhaların hareketinden doğar dostum! 🌍 Yerkabuğu yapboz parçaları gibidir; levhalar yılda birkaç santim kayar, sıkışınca enerji birikir ve aniden boşalınca zemin sarsılır. Deprem anında kural üç kelimedir: Çök, kapan, tutun. Sağlam masanın yanına geç, başını koru, pencere ve camlardan uzak dur. Evde su, konserve, el feneri olan bir deprem çantası hazır bulundur!'
    },
  ],
  'ingilizce': [
    {
      'q': 'merhaba ingilizce',
      'a': 'Merhaba demenin en kolay yolu Hello dostum! 👋 Arkadaşça Hi, resmî yerlerde Good morning denir. Karşılıklı sohbet: Hello, how are you? yani Merhaba, nasılsın? sorusuna I am fine, thank you yani İyiyim, teşekkürler cevabı verilir. İngilizcenin sırrı korkmamaktır: her gün 3 yeni kelime, 1 yılda 1000 kelime eder!'
    },
    {
      'q': 'renkler ingilizce',
      'a': 'Renkler evrensel dostumdur! 🎨 Red kırmızı, blue mavi, green yeşil, yellow sarı, black siyah, white beyaz, orange turuncu, purple mor. Oyun: Etrafına bak ve gördüğün şeyin rengini İngilizce söyle; the sky is blue yani gök mavidir. Günde 5 renk tekrarı, bir haftada renkleri kalıcı yapar!'
    },
    {
      'q': 'sayılar ingilizce',
      'a': 'Sayılar, matematikle İngilizcenin buluştuğu yerdir dostum! 🔢 One 1, two 2, three 3, four 4, five 5, six 6, seven 7, eight 8, nine 9, ten 10. Oyun: Merdiven çıkarken basamakları İngilizce say, inerken tersten say. Three deyip üç parmak göstermek kelimeyi beynine iki kez kazır!'
    },
    {
      'q': 'hayvanlar ingilizce',
      'a': 'Hayvanlar İngilizcenin en eğlenceli konusudur dostum! 🐱 Cat kedi, dog köpek, bird kuş, fish balık, horse at, lion aslan, elephant fil, butterfly kelebek. Oyun: Sevdiğin hayvanı İngilizce söyleyip sesini taklit et; I am a cat, meow! Ses artı kelime, kalıcı öğrenme demektir!'
    },
    {
      'q': 'ingilizce cümle',
      'a': 'İngilizcede en temel cümle düzeni şudur dostum: özne, fiil, nesne! 🗣️ I love school yani okulu severim, you read books yani kitap okursun, we play football yani futbol oynarız. Türkçeden farklı olarak fiil cümlenin sonunda değil ortasında durur. Her gün 1 İngilizce cümle kur; 1 yılda 365 cümle kurmuş olursun!'
    },
    {
      'q': 'ingilizce günler',
      'a': 'Günler İngilizcede büyük harfle başlar dostum! 📅 Monday pazartesi, Tuesday salı, Wednesday çarşamba, Thursday perşembe, Friday cuma, Saturday cumartesi, Sunday pazar. Hafta sonuna weekend, okul günlerine weekdays denir. Oyun: Takvimde bugünü İngilizce işaretle; today is Saturday yani bugün cumartesi!'
    },
  ],
  'genel-kultur': [
    {
      'q': 'en uzun nehir',
      'a': 'Nil Nehri, dünyanın en uzun nehri sayılır dostum! 🌊 Yaklaşık 6650 kilometredir ve Afrika üzerinden geçer. Ülkemizin en uzun nehri ise Kızılırmaktır; tamamen Türkiye topraklarında akar. Nehirler medeniyetlerin beşiğidir: eski Mısır, Nil sayesinde tarım yapıp yaşamıştır!'
    },
    {
      'q': 'kıta',
      'a': 'Dünyada 7 kıta vardır dostum! 🌍 Asya, Afrika, Avrupa, Kuzey Amerika, Güney Amerika, Avustralya ve Antarktika. En kalabalık kıta Asya, en soğuk kıta Antarktikadır. Türkiye iki kıtada yer alır: Asyada Anadolu, Avrupada Trakya; bu yüzden iki kıtanın köprüsüyüz derler!'
    },
    {
      'q': 'uzay',
      'a': 'Uzay, Dünya atmosferinin dışındaki sonsuz boşluktur dostum! 🚀 İnsan ilk kez 1961 yılında uzaya çıktı; Ayaya ilk basan insan 1969 yılında Neil Armstrong oldu. Güneş ışığı Dünyaya 8 dakikada gelir. Gökyüzüne bakıp yıldızları saymak, astronotların en sevdiği alıştırmadır; sen de bu gece deneyebilirsin!'
    },
    {
      'q': 'bayrak',
      'a': 'Bayrağımız kırmızı zemin üzerinde beyaz ay yıldızdır dostum! 🇹🇷 Kırmızı, vatan için can verenlerin anısını; beyaz ay yıldız, bağımsızlık ışığını temsil eder. Bayrak meclis kubbesindeki en büyük bayraktır ve okullarda törenle selamlanır. Bayrağa saygı, vatanına saygının ilk adımıdır!'
    },
    {
      'q': 'dostluk',
      'a': 'Dostluk, seçtiğimiz ailedir dostum! 💛 İyi arkadaş seni olduğun gibi kabul eder, sırrını saklar, kötü gününde yanında durur. Kötü arkadaş ise herkes yapıyor der ve seni sevdiğin şeylerden uzaklaştırır. Dostluğu büyüten üç söz şudur: Zorlandım diyerek yardım ister, özür dilerim diyerek hata kabul eder, teşekkürler diyerek değer bilirsin. Bu üç sözü söyleyen çocuk her yerde dost bulur!'
    },
    {
      'q': 'gökkuşağı',
      'a': 'Gökkuşağı, güneş ışığının yağmur damlalarında kırılmasıyla oluşan renkli yaydır dostum! 🌈 Renk sırası şudur: kırmızı, turuncu, sarı, yeşil, mavi, lacivert, mor. Yağmur yağıp güneş açtığında karşıt yönde aranır. Gökkuşağı görenlere şans getirir derler; asıl şans, meraklı gözlerle dünyaya bakmandır!'
    },
  ],
};

/// Work plans: Zeki builds real study plans on request.
const List<Map<String, String>> PLAN_TEMPLATES = [
  {
    'match': 'sınav',
    'title': 'Sınav Hazırlık Planı',
    'steps': '1|Dersleri ve konuları yaz, listeye ayır;2|Her gün 25 dakika çalış, 5 dakika mola ver;3|Zor konuyu haftanın ilk günlerine koy;4|Her konu sonunda mini quiz yap;5|Son gün yanlışlarını tekrar et',
    'tip': 'Aynı konuyu 3 gün üst üste görmek, tek günde 3 saat çalışmaktan daha kalıcıdır.',
  },
  {
    'match': 'ödev',
    'title': 'Ödev Planı',
    'steps': '1|Ödev listesini yaz ve en kolayını başta seç;2|Kitapları ve kalemleri hazırla;3|25 dakika çalış, 5 dakika mola ver;4|Biten ödevi listeden çiz, yanına yıldız koy;5|Son kontrol: tarih ve sayfa numarası doğru mu?',
    'tip': 'Kolayı başta bitirmek motive eder; zor ödev, mola sonrası daha kolay gelir.',
  },
  {
    'match': 'ders çalışma',
    'title': 'Günlük Çalışma Planı',
    'steps': '1|Bugün çalışacağın dersleri listeye yaz;2|Her derse 20 dakika ayır;3|En zor dersi en enerjik saatine koy;4|Molalarda su iç ve gözlerini dinlendir;5|Akşam kendine sor: bugün ne öğrendim?',
    'tip': 'Planın tamamı tutmasa bile planlı gün, plansız günden her zaman iyidir.',
  },
  {
    'match': 'yapay zeka öğren',
    'title': 'Yapay Zeka Öğrenme Yolu',
    'steps': '1|Önce yapayzeka-mini dersini bitir;2|Zekiye 3 yapay zeka sorusu sor;3|mini2 dersini oyna ve quizini geç;4|Bir yetişkinle izinli bir yapay zeka aracını dene;5|Ustalık dersi maxi2 ile zirveye çık',
    'tip': 'Yapay zeka öğrenmek bisiklete binmek gibidir: izleyerek değil deneyerek öğrenilir.',
  },
  {
    'match': 'zorbalik plan',
    'title': 'Cesaret Planı',
    'steps': '1|Bir güvenli büyüğünü seç: veli, öğretmen veya rehberlik;2|Kanıtlarını topla: ekran görüntüsü, bağlantı, tarih;3|Rahatsız eden hesabı engelle ve platforma bildir;4|Büyüğünle konuşma planı yap: ne zaman, ne diyeceğini konuşun;5|Gerekirse resmî kanalları öğren: CİMER, Alo 183',
    'tip': 'Cesaret, yalnız kalmamaktır: bildiren çocuk zinciri kıran kahramandır.',
  },
  {
    'match': 'plan',
    'title': 'Genel Çalışma Planı',
    'steps': '1|Hedefini tek cümleyle yaz;2|Büyük işi küçük adımlara böl;3|Her adıma gün ve saat belirle;4|Her adımı bitince kendini küçük bir şeyle ödüllendir;5|Hafta sonunda planını gözden geçir',
    'tip': 'Hedefi olmayan gemiye hiçbir rüzgâr yardım edemez.',
  },
];
final List<Lesson> ALL_LESSONS = [...LESSONS, ...CYBER_LESSONS];
