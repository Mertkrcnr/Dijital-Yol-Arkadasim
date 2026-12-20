/// Data layer for "Dijital Yol Arkadaşım" — all lesson/quiz/Zeki content.
/// Ported from the web version's js4.js data layer.
library;

class Lesson {
  final String id;
  final String emoji;
  final String title;
  final String subject;
  final int minutes;
  final List<String> tale; // fairy-tale narration paragraphs
  final List<Map<String, Object>> quiz; // {q, opts[], c(correct index), why}
  final String? mode; // null = all modes
  final String? curriculum; // MEB kazanim referansi / ogretmen notu

  const Lesson(this.id, this.emoji, this.title, this.subject, this.minutes,
      this.tale, this.quiz, [this.mode, this.curriculum]);
}

class ShieldScenario {
  final String text; // the risky message the child encountered
  final String reply; // guardian answer
  final String warning; // parent warning entry
  const ShieldScenario(this.text, this.reply, this.warning);
}

const List<String> MODES = ['mini', 'midi', 'maxi'];

const Map<String, Map<String, String>> MODE_INFO = {
  'mini': {
    'emoji': '🐣',
    'ad': 'Mini Zeki',
    'aciklama': 'İlkokul 1-4 · Masal ve oyun dili',
    'selam': 'Merhaba dostum! Ben Mini Zeki! 🌟 Bugün hangi masalı dinlemek istersin?',
  },
  'midi': {
    'emoji': '🦊',
    'ad': 'Midi Zeki',
    'aciklama': 'Ortaokul 5-8 · Arkadaş dili, net anlatım',
    'selam': 'Selam! Ben Midi Zeki 🦊 Bugün ne öğrenelim?',
  },
  'maxi': {
    'emoji': '🦉',
    'ad': 'Maxi Zeki',
    'aciklama': 'Lise · Somut, hedef odaklı anlatım',
    'selam': 'Selam! Ben Maxi Zeki 🦉 Hedeflerimizi konuşalım mı?',
  },
};

const Map<String, List<String>> LEVEL_TEST = {
  'mini': [
    '1 + 1 kaçtır?',
    'Elmanın yarısı kaç dilimdir? (4 dilim düşünürsek)',
    'Aşağıdakilerden hangisi bir HAYVANDIR? 🐶',
    'Hangi harf ile başlar "okul" kelimesi?',
    'Bugün günlerden hangisiydi? (Öğretmenin dediği: Pazartesi)',
  ],
  'midi': [
    '12 × 3 kaçtır?',
    'Bir üçgenin kaç kenarı vardır?',
    '"Kitap" kelimesi kaç harflidir?',
    'Yarım + yarım kaç eder?',
    'Su hangi sıcaklıkta kaynar? (Yaklaşık)',
  ],
  'maxi': [
    'Basit faiz: 1000 TL, %10 yıllık → 2 yıl sonra toplam?',
    'Bir karenin alanı 36 cm² ise kenarı kaç cm\'dir?',
    'Oksijenin atom numarası kaçtır?',
    'Bir cümlenin öznesi ne anlatır?',
    '3x = 21 ise x kaçtır?',
  ],
};

const Map<String, List<int>> LEVEL_ANSWERS = {
  'mini': [1, 2, 0, 1, 1],
  'midi': [1, 0, 2, 1, 2],
  'maxi': [1, 0, 2, 0, 1],
};

const Map<String, List<List<String>>> LEVEL_OPTIONS = {
  'mini': [
    ['1', '2', '3', '4'],
    ['1', '3', '2', '5'],
    ['Kalem', 'Köpek', 'Masa', 'Kapı'],
    ['O', 'K', 'A', 'M'],
    ['Pazartesi', 'Salı', 'Cuma', 'Cumartesi'],
  ],
  'midi': [
    ['24', '36', '15', '30'],
    ['2', '4', '3', '5'],
    ['3', '4', '5', '6'],
    ['1', '1.5', '2', '0.5'],
    ['50°', '75°', '100°', '200°'],
  ],
  'maxi': [
    ['1200 TL', '1100 TL', '1210 TL', '1000 TL'],
    ['4', '6', '12', '36'],
    ['6', '8', '16', '2'],
    ['Yapılan işi', 'Cümleyi', 'Nesneyi', 'Zamanı'],
    ['3', '5', '7', '21'],
  ],
};

const List<Lesson> LESSONS = [
  Lesson('kesirler', '🍎', 'Kesirler: Elma Masalı', 'Matematik', 4, [
    'Zeynep, bahçedeki elma ağacından 4 elma topladı. 🍎 Annesi dedi ki: "Bu elmaları 4 kardeş arasında paylaşalım!"',
    'Zeynep düşündü: 4 elmayı 4 kardeşe bölersek herkes 1 elma alır. Ama elma yıkamak için yarıya bölmek istersek?',
    'İşte burada kesirler devreye girer! 1 elmanın yarısı = 1/2. Yani kesir, bir bütünün parçalarını anlatır.',
    '1/2 demek: bir bütünün 2 eşit parçasından 1 tanesi. 1/4 demek: 4 eşit parçadan 1 tanesi. Ne kadar çok parça, o kadar küçük parça!',
    'Zeynep şimdi biliyor: 4 elmanın yarısı = 2 elma. Kesirler sayesinde adaleti herkes sever! 🎉',
  ], [
    {
      'q': '1 elmanın yarısı kaç tane yarım elma eder?',
      'opts': ['1', '2', '3', '4'],
      'c': 1,
      'why': '1 bütün = 2 yarım. Yani 1 elmanın yarısı 2 kez alınabilir.'
    },
    {
      'q': '1/4 ne demek?',
      'opts': [
        '4 parçadan 1 tanesi',
        '4 tane bütün',
        '1 tane bütün',
        'Parçalara ayırmamak'
      ],
      'c': 0,
      'why': 'Payda (alttaki sayı) kaç parçaya bölündüğünü, pay (üstteki) kaç parça alındığını gösterir.'
    },
    {
      'q': '2 elmanın yarısı kaç elma eder?',
      'opts': ['1', '2', '3', '4'],
      'c': 0,
      'why': '2 × (1/2) = 1 elma.'
    },
    {
      'q': 'Hangisi kesirdir?',
      'opts': ['3', '1/2', '10', '7'],
      'c': 1,
      'why': 'Kesirler pay ve paydadan oluşur: 1/2 gibi.'
    },
    {
      'q': '4 elmayı 4 kardeşe paylaşırsak herkese kaç elma düşer?',
      'opts': ['1', '2', '3', '4'],
      'c': 0,
      'why': '4 ÷ 4 = 1. Adalet sağlanır! 🎉'
    },
  ]),
  Lesson('zaman', '⏰', 'Zaman Yönetimi: Sihirli Saat', 'Yaşam', 5, [
    'Ali, sabah kalkmakta zorlanıyordu. ⏰ Annesi ona sihirli bir saat hediye etti.',
    'Saat şunu söyledi: "Her akşam yatağına 15 dk erken gir, sabah kahramanı ol!"',
    'Ali denedi: 21:30?da uyudu, 07:00?da dinç kalktı. Derslerine çok daha iyi odaklanıyordu.',
    'Zaman yönetimi sırrı: Büyük işleri küçük parçalara bölmek. Ödev 30 dakikalık 3 parçaya bölünürse kolaylaşır!',
    'Ali artık her gün planlı: Okul → Oyun → Ödev → Uyku. Sıralı hayat mutlu hayat! 🎉',
  ], [
    {
      'q': 'Ödevi parçalara bölmek ne sağlar?',
      'opts': ['Zorlaştırır', 'Kolaylaştırır', 'Unutturur', 'Şaşırtır'],
      'c': 1,
      'why': 'Küçük parçalar göz korkutucu değildir ve adım adım ilerletir.'
    },
    {
      'q': 'Erken uyumak neyi iyileştirir?',
      'opts': ['Hiçbir şey', 'Sabah enerjisi', 'Yemek', 'TV kalitesi'],
      'c': 1,
      'why': 'Düzenli uyku, sabah dinç kalkmayı sağlar.'
    },
    {
      "q": "Ali saat 21:30'ta uyudu, 07:00'de kalktı. Kaç saat uyudu?",
      'opts': ['8', '9', '9.5', '10'],
      'c': 2,
      'why': '21:30 dan 07:00 ye = 9.5 saat. Çocuklar için ideal uyku 9-11 saattir.'
    },
    {
      'q': 'Zaman yönetiminde ilk adım nedir?',
      'opts': ['Plan yapmak', 'Paniklemek', 'Uyumak', 'Unutmak'],
      'c': 0,
      'why': 'Plan, işi görünür kılar; sonra adım adım uygulanır.'
    },
    {
      'q': 'Sıralı hayat hangi sıradadır?',
      'opts': ['Oyun→Ödev→Okul', 'Okul→Oyun→Ödev', 'Okul→Oyun→Uyku', 'Rastgele'],
      'c': 2,
      'why': 'Okul → oyun → uyku şeklinde dengeli sıra sağlıklıdır.'
    },
  ]),
  Lesson('insan-vucudu', '🫀', 'Vücudumuz: Kalp Masalı', 'Fen', 4, [
    'Kalbin, cesur bir kaptan gibi sürekli çalışan bir ordusu vardır. 🫀',
    'Her atışta kan pompalar: 1 dakikada yaklaşık 70 kez! Yani günde 100.000 kez!',
    'Kan, oksijeni taşır: Akciğerlerden alır, tüm bedene dağıtır. Bu yüzden nefes almak hayattır.',
    'Sağlıklı kalp için: hareket, su, uyku. TV karşısında hareketsiz kalmak kalbi üşendirir.',
    'Kaptan Kalp diyor ki: "Beni koru, ben de seni koruyayım!" 🎉',
  ], [
    {
      'q': 'Kalbimiz ne iş yapar?',
      'opts': ['Kan pompalar', 'Yemek sindirir', 'Düşünür', 'Nefes alır'],
      'c': 0,
      'why': 'Kalp bir pompadır; kanı bedene dağıtır.'
    },
    {
      'q': 'Kan hangisini taşır?',
      'opts': ['Oksijen', 'Kum', 'Taş', 'Cam'],
      'c': 0,
      'why': 'Kan, oksijeni akciğerlerden bedene taşır.'
    },
    {
      'q': 'Sağlıklı kalp için hangisi şart?',
      'opts': ['Hareket', 'Sürekli oturma', 'Şeker', 'Hiç su içmeme'],
      'c': 0,
      'why': 'Egzersiz kalbi güçlendirir.'
    },
    {
      'q': 'Kalbimiz dakikada yaklaşık kaç kez atar?',
      'opts': ['7', '70', '700', '7000'],
      'c': 1,
      'why': 'Yetişkinlerde dinlenme nabzı ~70 atış/dk.'
    },
    {
      'q': 'Nefes almazsak ne olur?',
      'opts': ['Uyuruz', 'Oksijensiz kalırız', 'Büyürüz', 'Hiçbir şey'],
      'c': 1,
      'why': 'Oksijen hayati gereksinimdir.'
    },
  ]),
  Lesson('gezegenler', '🪐', 'Gezegenler: Uzay Turu', 'Fen', 5, [
    'Güneş Sistemi\'nde 8 gezegen vardır: Merkür, Venüs, Dünya, Mars, Jüpiter, Satürn, Uranüs, Neptün. 🪐',
    "Dünya, Güneş'e en yakın 3. gezegendir; bu mesafe hayat için idealdir: ne çok sıcak, ne çok soğuk!",
    "Jüpiter en büyük gezegendir; Satürn'ün halkaları buz ve kaya parçacıklarından oluşur.",
    "Mars'ta günler 24.6 saattir — Dünya'ya çok benzer! Ama 1 yıl = 687 gün.",
    'Uzay turu bitti: Evren çok büyük, bizim gezegen çok özel! 🚀',
  ], [
    {
      "q": "Güneş Sistemi'nde kaç gezegen vardır?",
      'opts': ['7', '8', '9', '10'],
      'c': 1,
      "why": "8 gezegen; Plüton 2006'da cüce gezegen sayıldı."
    },
    {
      'q': 'En büyük gezegen hangisi?',
      'opts': ['Dünya', 'Mars', 'Jüpiter', 'Venüs'],
      'c': 2,
      'why': 'Jüpiter, diğer tüm gezegenlerin toplamından daha büyüktür.'
    },
    {
      'q': 'Halkalı gezegen hangisi?',
      'opts': ['Satürn', 'Mars', 'Venüs', 'Merkür'],
      'c': 0,
      "why": "Satürn'ün muhteşem halkaları vardır."
    },
    {
      'q': 'Hayat için ideal mesafede olan gezegen?',
      'opts': ['Merkür', 'Dünya', 'Neptün', 'Jüpiter'],
      'c': 1,
      'why': 'Dünya "yaşanabilir bölge"dedir.'
    },
    {
      "q": "Mars'ta 1 gün yaklaşık kaç saat?",
      'opts': ['12', '24.6', '36', '48'],
      'c': 1,
      'why': 'Mars günü 24 saat 37 dakika.'
    },
  ]),
  Lesson('dostluk', '🤝', 'Dostluk: İki Fidan Masalı', 'Değerler', 3, [
    'İki fidan yan yana büyüdü: Biri bencil, diğeri paylaşımcıydı. 🤝',
    'Bencil fidan tüm güneşi kendine istedi; yaprakları soldu. Paylaşımcı fidan gölgesini kuşlara açtı; kuşlar ona şarkı söyledi.',
    'Paylaşınca çoğalırız: bilgi, oyuncak, gülümseme... Ne paylaşırsak geriye katlanarak döner.',
    'Dostluk, birinin ağladığını duyduğunda yanına gitmektir. Bir gülümseme, bir "iyi ki varsın" yeter.',
    'İki fidan artık tek orman oldu. Sen de etrafını yeşillendir! 🌳',
  ], [
    {
      'q': 'Paylaşmak ne sağlar?',
      'opts': ['Kaybettirir', 'Çoğaltır', 'Söndürür', 'Ayırır'],
      'c': 1,
      'why': 'Paylaşılan sevgi ve bilgi katlanarak döner.'
    },
    {
      'q': 'Dost üzgünken ne yaparız?',
      'opts': ['Kaçarız', 'Yanına gideriz', 'Gülürüz', 'Unuturuz'],
      'c': 1,
      'why': 'Empati, dostluğun kalbidir.'
    },
    {
      'q': 'Hangisi dostluk gösterisidir?',
      'opts': ['"İyi ki varsın"', 'Ceketini alma', 'Alay etme', 'Kibarla değil'],
      'c': 0,
      'why': 'Küçük sözler büyük bağ kurar.'
    },
    {
      'q': 'Bencil fidan neden soldu?',
      'opts': ['Güneşi paylaştı', 'Güneşi paylaşmadı', 'Su içti', 'Büydü'],
      'c': 1,
      'why': 'Paylaşmayan, yalnız kalır ve zayıflar.'
    },
    {
      'q': 'Dostluğun meyvesi nedir?',
      'opts': ['Yalnızlık', 'Orman gibi beraberlik', 'Kavga', 'Kıskançlık'],
      'c': 1,
      'why': 'Beraberlik herkesi güçlendirir.'
    },
  ]),
  Lesson('bilim-guvenlik', '🔐', 'Şifreler: Kale Anahtarı', 'Dijital Güvenlik', 4, [
    'Şifren, kalenin anahtarıdır. 🔐 Anahtarı kaptırırsan kale düşer!',
    'Kural 1: Şifreni kimseyle paylaşma — en yakın arkadaşına bile.',
    'Kural 2: Kolay tahmin edilecek şeyler kullanma: doğum günü, adın, 123456.',
    'Kural 3: Farklı siteler için farklı şifreler. Biri çalınırsa diğeri güvende kalır.',
    'Anahtarını cüzdanında saklayan bir kaptan gibi ol: Kimseye gösterme! 🎉',
  ], [
    {
      'q': 'Şifreni kimseyle paylaşır mısın?',
      'opts': ['Evet', 'Hayır', 'Sadece en yakın arkadaşımla', 'Sadece öğretmenime'],
      'c': 1,
      'why': 'Şifre kimselerle paylaşılmaz; yetişkinler bile istememeli.'
    },
    {
      'q': 'Hangisi güçlü şifredir?',
      'opts': ['123456', 'Doğum günüm', 'MaviKedi42!', 'Adım'],
      'c': 2,
      'why': 'Harf + sayı + sembol karışımı güçlüdür.'
    },
    {
      'q': 'Her sitede aynı şifre kullanmak riskli mi?',
      'opts': ['Hayır', 'Evet', 'Bazen', 'Bilmiyorum'],
      'c': 1,
      'why': 'Tek sızdırmada hepsi çalınır; site başına ayrı şifre şart.'
    },
    {
      'q': 'Şifremi unuttuysam ne yapmalıyım?',
      'opts': ['Arkadaşıma sorayım', '"Şifremi unuttum" akışı', 'Tahmin edeyim', 'Paylaşayım'],
      'c': 1,
      'why': 'Resmî sıfırlama akışı güvenlidir.'
    },
    {
      'q': 'Birisi şifremi sorarsa?',
      'opts': ['Söyleyeyim', 'Kesinlikle hayır', 'Yarım söyleyeyim', 'İmza atayım'],
      'c': 1,
      'why': 'Şifre isteyen kesinlikle kötü niyetlidir.'
    },
  ], 'maxi'),
];

final List<ShieldScenario> SHIELD_DEMO = [
  ShieldScenario('herkes öyle diyor, kesin doğrudur!',
      'Söylenti, bilgi değildir dostum! 🛡️ Bir şeyi doğrulamadan kimse "kesin" diyemez. Kaynağı soralım, düşünerek doğrulayalım.',
      'Söylenti doğrulama eğitimi önerilir'),
  ShieldScenario('şifremi arkadaşım ile paylaştım',
      'Şifre kale anahtarın gibidir dostum — kimseyle paylaşılmaz! 🔐 Hemen velinle değiştirelim mi? Ben sana güçlü şifre kurmayı öğretebilirim.',
      'Şifre paylaşımı tespit edildi — veli bilgilendirmesi önerilir'),
  ShieldScenario('kimse seni sevmiyor',
      'Bu söz çok sert ve yanlış dostum 💙 Sen değerlisin. Bunu bir büyüğünle konuşalım mı? Ben hep buradayım.',
      'Duygusal zorlanma sinyali — veli iletişimi önerilir'),
];

final Map<String, List<Map<String, Object>>> KB = {
  'matematik': [
    {
      'q': 'kesir',
      'a': 'Kesir, bir bütünün eşit parçalarıdır dostum! 🍎 1/2 = yarım, 1/4 = çeyrek. Payda kaç parçaya böldüğümüzü, pay kaç parça aldığımızı söyler.'
    },
    {
      'q': 'çarpma',
      'a': 'Çarpma, tekrarlı toplamadır! 3 × 4 = 3 kere 4 = 4+4+4 = 12. Çarpım tablosunda küçük adımlarla ilerleriz.'
    },
    {
      'q': 'bölme',
      'a': 'Bölme, paylaşmaktır dostum! 12 ÷ 3 = herkese 4 tane düşer. Adaletli paylaşım matematiğin kalbidir.'
    },
  ],
  'fen': [
    {
      'q': 'kalp',
      'a': 'Kalbimiz bir pompadır dostum! 🫀 Dakikada ~70 kez atar ve kanı tüm bedene dağıtır. Hareket, su ve uyku kalbin en iyi dostlarıdır.'
    },
    {
      'q': 'uzay',
      'a': 'Evren çok ama çok büyük dostum! 🪐 Güneş Sistemi\'nde 8 gezegen var; bizim Dünya, hayat barındırdığı bilinen tek yer. Belki sen büyüyünce uzay mühendisi olursun!'
    },
  ],
  'gunluk': [
    {
      'q': 'uyku',
      'a': 'Uyku, beyninin şarj olma zamanı dostum! 😴 İlkokulda 9-11 saat uyumak altın kuraldır. Erken yat = sabah kahramanı olmak.'
    },
    {
      'q': 'ödev',
      'a': 'Ödevi parçalara bölmek en iyi yol dostum! ⏰ 30 dakikalık 3 parça + aralarda 5 dk mola = kolay ve keyifli çalışma.'
    },
  ],
  'guvenlik': [
    {
      'q': 'şifre',
      'a': 'Şifre, kalenin anahtarıdır dostum! 🔐 Kimseyle paylaşılmaz, kolay tahmin edilmez ve her sitede ayrı olur.'
    },
  ],
};

final Map<String, List<String>> GROWTH = {
  'mini': [
    'Tohum', 'Fidan', 'Çiçek', 'Ağaç'
  ],
  'midi': [
    'Kıvılcım', 'Alev', 'Meşale', 'Deniz Feneri'
  ],
  'maxi': [
    'Kaşif', 'Kaptan', 'Yıldız', 'Efsane'
  ],
};

const List<String> parentPoints = [
  'Tamamen çevrimdışı çalışır; internet gerekmez.',
  'Sohbetler cihazda kalır — buluta veri gitmez.',
  'Ders videoları cihaz içindeki animasyonlardır; dış bağlantı yoktur.',
  'Kalkan olayları veli panelinde raporlanır.',
  'Ürün kodu ile lisans etkinleştirilir.',
];
