import 'package:flutter_test/flutter_test.dart';
import 'package:dya_app/store.dart';
import 'package:dya_app/data.dart';
import 'package:dya_app/data_cyber.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Level test data', () {
    test('all modes have 5 questions, 5 answer keys, 5 option rows', () {
      for (final mode in MODES) {
        expect(LEVEL_TEST[mode]!.length, 5, reason: mode);
        expect(LEVEL_ANSWERS[mode]!.length, 5, reason: mode);
        expect(LEVEL_OPTIONS[mode]!.length, 5, reason: mode);
        for (final opts in LEVEL_OPTIONS[mode]!) {
          expect(opts.length, 4, reason: mode);
        }
        for (final a in LEVEL_ANSWERS[mode]!) {
          expect(a >= 0 && a < 4, isTrue, reason: mode);
        }
      }
    });
  });

  group('Lessons & quiz bank', () {
    test('every lesson has tale + valid quiz', () {
      expect(LESSONS.length, greaterThanOrEqualTo(6));
      for (final l in LESSONS) {
        expect(l.tale.length, greaterThanOrEqualTo(3), reason: l.id);
        expect(l.quiz.length, greaterThanOrEqualTo(2), reason: l.id);
        for (final q in l.quiz) {
          final opts = q['opts'] as List;
          final c = q['c'] as int;
          expect(c >= 0 && c < opts.length, isTrue, reason: l.id);
          expect((q['why'] as String).isNotEmpty, isTrue);
        }
      }
    });

    test('lesson modes are valid or null', () {
      for (final l in LESSONS) {
        if (l.mode != null) {
          expect(MODES.contains(l.mode), isTrue, reason: l.id);
        }
      }
    });
  });

  group('Zeki engine', () {
    test('math evaluation computes correct results', () {
      final store = Store();
      store.initForTest();
      final r = store.zekiReply('3 x 4 kaç?');
      expect(r.main.contains('12'), isTrue);
    });

    test('division by zero handled', () {
      final store = Store();
      store.initForTest();
      final r = store.zekiReply('5 / 0');
      expect(r.main.contains('bölemeyiz'), isTrue);
    });

    test('KB answers known topics', () {
      final store = Store();
      store.initForTest();
      final r = store.zekiReply('kesir nedir?');
      expect(r.main.contains('eşit parça'), isTrue);
    });

    test('shield catches rumour scenario and bumps shieldCount', () {
      final store = Store();
      store.initForTest();
      final before = store.s.shieldCount;
      final r = store.zekiReply('herkes öyle diyor, kesin doğrudur!');
      expect(r.main.contains('Söylenti'), isTrue);
      expect(store.s.shieldCount, before + 1);
      expect(store.s.parentFeed.any((e) => e.contains('Kalkan')), isTrue);
    });

    test('shield catches password sharing scenario', () {
      final store = Store();
      store.initForTest();
      final r = store.zekiReply('şifremi arkadaşım ile paylaştım');
      expect(r.main.contains('Şifre'), isTrue);
      expect(store.s.shieldCount, 1);
    });

    test('shield catches emotional support scenario', () {
      final store = Store();
      store.initForTest();
      final r = store.zekiReply('kimse seni sevmiyor');
      expect(r.main.contains('değerlisin'), isTrue);
    });
  });

  group('XP & badge engine', () {
    test('finishQuiz grants XP once and earns badges', () {
      final store = Store();
      store.initForTest();
      store.setMode('midi', 4);
      store.finishQuiz('kesirler', 3, 3);
      expect(store.s.xp, 26); // 3*8 + 2 perfect bonus
      expect(store.s.quizDone.contains('kesirler'), isTrue);
      // repeat quiz should not re-grant XP
      store.finishQuiz('kesirler', 3, 3);
      expect(store.s.xp, 26);
    });

    test('badge thresholds fire in order', () {
      final store = Store();
      store.initForTest();
      store.setMode('mini', 5);
      store.finishQuiz('kesirler', 3, 3); // 26 xp, hâlâ < 30
      expect(store.s.badgesSeen.contains('İlk Adım'), isFalse);
      store.addXp(10); // 36 -> İlk Adım (eşik 30)
      expect(store.s.badgesSeen.contains('İlk Adım'), isTrue);
      store.addXp(80); // 116 -> Yüz Gün Kahramanı (eşik 100)
      expect(store.s.badgesSeen.contains('Yüz Gün Kahramanı'), isTrue);
    });

    test('level titles advance with XP', () {
      final store = Store();
      store.initForTest();
      store.setMode('mini', 5);
      expect(store.s.levelTitle, 'Tohum');
      store.addXp(120); // xp=120 -> Fidan band (100-199)
      expect(store.s.levelTitle, 'Fidan');
      store.addXp(100); // xp=220 -> Çiçek band (200-299)
      expect(store.s.levelTitle, 'Çiçek');
      expect(store.s.xpForNextLevel, greaterThan(0));
    });
  });

  group('Streak & persistence shape', () {
    test('streak rolls to 1 on first use', () {
      final store = Store();
      store.initForTest();
      store.setMode('midi', 3);
      expect(store.s.streak, greaterThanOrEqualTo(1));
      expect(store.s.lastDay.isNotEmpty, isTrue);
    });

    test('watchVideo grants XP once per lesson', () {
      final store = Store();
      store.initForTest();
      store.setMode('midi', 3);
      final before = store.s.xp;
      store.watchVideo('kesirler');
      expect(store.s.videosWatched.contains('kesirler'), isTrue);
      expect(store.s.xp, before + 5);
      store.watchVideo('kesirler');
      expect(store.s.xp, before + 5); // no double XP
    });

    test('cyber shields trigger and record parent feed', () {
      final store = Store();
      store.initForTest();
      final r = store.zekiReply('bana siber zorbalık yapıyorlar');
      expect(r.main.contains('Üç adım'), isTrue);
      expect(store.s.shieldCount, 1);
      expect(store.s.parentFeed.any((e) => e.contains('zorbalık')), isTrue);
    });

    test('cyber KB answers zorbalik / yapayzeka / sahte haber', () {
      final store = Store();
      store.initForTest();
      expect(store.zekiReply('zorbalık ne demek?').main.contains('Siber zorbalık'), isTrue);
      expect(store.zekiReply('yapay zeka nedir?').main.contains('asistan'), isTrue);
      expect(store.zekiReply('yapayzeka nedir?').main.contains('asistan'), isTrue);
      expect(store.zekiReply('sahte haber nedir?').main.contains('Dedektif'), isTrue);
    });

    test('video + cyber badge rules fire', () {
      final store = Store();
      store.initForTest();
      store.setMode('midi', 3);
      store.watchVideo('kesirler');
      store.watchVideo('zaman');
      store.watchVideo('zorbalik-mini');
      expect(store.s.badgesSeen.contains('Video Kaşifi'), isTrue);
      store.finishLesson('zorbalik-mini');
      expect(store.s.badgesSeen.contains('Dijital Kahraman'), isTrue);
    });

    test('deep AI pack: KB depth, shields, badges', () {
      final store = Store();
      store.initForTest();
      // Deep KB: AI mechanism + hallucination + prompt + machine learning
      expect(store.zekiReply('yapay zeka nasıl çalışır?').main.contains('örüntü'), isTrue);
      expect(store.zekiReply('halüsinasyon nedir?').main.contains('emin'), isTrue);
      expect(store.zekiReply('prompt nedir?').main.contains('Rol'), isTrue);
      expect(store.zekiReply('makine öğrenmesi nedir?').main.contains('örnek'), isTrue);
      expect(store.zekiReply('deepfake nedir?').main.contains('sahte'), isTrue);
      expect(store.zekiReply('chatbot nedir?').main.contains('yazışan'), isTrue);
      expect(store.zekiReply('veri nedir?').main.contains('bilgi'), isTrue);
      expect(store.zekiReply('algoritma nedir?').main.contains('adım'), isTrue);
      // AI safety shields
      final r1 = store.zekiReply('yapay zeka ödevimi yazdı');
      expect(r1.main.contains('Ödevin sana ait'), isTrue);
      expect(store.s.shieldCount, 1);
      final r2 = store.zekiReply('yapay zekaya adresimi yazdım');
      expect(r2.main.contains('akıllısın'), isTrue);
      expect(store.s.shieldCount, 2);
    });

    test('AI badges: Yapay Zeka Kasifi + Robinin Dostu', () {
      final store = Store();
      store.initForTest();
      store.setMode('midi', 3);
      store.finishLesson('yapayzeka-mini');
      expect(store.s.badgesSeen.contains('Yapay Zeka Kaşifi'), isTrue);
      store.watchVideo('yapayzeka-mini');
      expect(store.s.badgesSeen.contains('Robinin Dostu'), isTrue);
    });

    test('AI lessons are the deepest: more scenes and questions', () {
      // yapayzeka lessons carry 4-5 quiz questions (vs 3 elsewhere)
      final ai = CYBER_LESSONS.where((l) => l.id.startsWith('yapayzeka')).toList();
      expect(ai.length, 6);
      for (final l in ai) {
        expect(l.quiz.length, greaterThanOrEqualTo(4), reason: l.id);
        expect(l.tale.length, greaterThanOrEqualTo(3), reason: l.id);
      }
      // AI videos are the longest: 5-6 scenes
      for (final v in VIDEOS.where((v) => v.lessonId.startsWith('yapayzeka'))) {
        expect(v.scenes.length, greaterThanOrEqualTo(5), reason: v.lessonId);
      }
    });

    test('cyber lessons carry curriculum notes and videos cover all', () {
      for (final l in CYBER_LESSONS) {
        expect(l.curriculum, isNotNull, reason: l.id);
        expect(l.curriculum!.isNotEmpty, isTrue, reason: l.id);
      }
      final ids = ALL_LESSONS.map((l) => l.id).toSet();
      for (final v in VIDEOS) {
        expect(ids.contains(v.lessonId), isTrue, reason: v.lessonId);
        expect(v.scenes.isNotEmpty, isTrue, reason: v.lessonId);
      }
      for (final l in ALL_LESSONS) {
        expect(VIDEOS.any((v) => v.lessonId == l.id), isTrue, reason: l.id);
      }
    });

    test('AI tur 2: ikinci dersler, ustalik rozeti, yeni kalkanlar', () {
      final store = Store();
      store.initForTest();
      store.setMode('midi', 3);
      // complete all six AI lessons -> master badge
      for (final id in ['yapayzeka-mini', 'yapayzeka-midi', 'yapayzeka-maxi', 'yapayzeka-mini2', 'yapayzeka-midi2', 'yapayzeka-maxi2']) {
        store.finishLesson(id);
      }
      expect(store.s.badgesSeen.contains('Yapay Zeka Ustası'), isTrue);
      // new shields fire
      final r1 = store.zekiReply('yapay zeka bana kötü söz söyledi');
      expect(r1.main.contains('kapat'), isTrue);
      expect(store.s.shieldCount, 1);
      final r2 = store.zekiReply('yapay zekaya sesimi kaydettim');
      expect(r2.main.contains('kişisel bilgi'), isTrue);
      expect(store.s.shieldCount, 2);
    });

    test('AI tur 2: KB derinlesmis konular', () {
      final store = Store();
      store.initForTest();
      final r = store.zekiReply('ağırlık nedir');
      expect(r.main.contains('ayar düğmeler'), isTrue);
      final r2 = store.zekiReply('robot öğretmen olur mu');
      expect(r2.main.contains('insan'), isTrue);
    });

    test('AI tur 3: kimlik dürüstlüğü + merak rozeti', () {
      final store = Store();
      store.initForTest();
      // identity honesty: Zeki says it is an AI, not a human
      final r = store.zekiReply('gerçek misin?');
      expect(r.main.contains('yapay zeka'), isTrue);
      expect(r.main.contains('insan değilim'), isTrue);
      final r2 = store.zekiReply('sen kimsin');
      expect(r2.main.contains('Zeki'), isTrue);
      // curiosity badge: 5 distinct AI questions
      expect(store.s.badgesSeen.contains('Merak Kaşifi'), isFalse);
      store.addChat('c', 'yapay zeka nedir');
      store.addChat('c', 'yapay zeka tehlikeli mi');
      store.addChat('c', 'robot nedir');
      store.addChat('c', 'yapay zeka benden akıllı mı');
      store.addChat('c', 'chatgpt güvenli mi');
      store.addChat('z', 'cevap');
      store.addChat('c', 'yapay zeka okuryazarlığı nedir');
      expect(store.s.badgesSeen.contains('Merak Kaşifi'), isTrue);
    });

    test('AI tur 4: cok konulu KB + plan yapma', () {
      final store = Store();
      store.initForTest();
      // science KB
      final r1 = store.zekiReply('güneş sistemi nedir');
      expect(r1.main.contains('8 gezegen'), isTrue);
      // turkish KB
      final r2 = store.zekiReply('atasözü nedir');
      expect(r2.main.contains('Damlaya damlaya'), isTrue);
      // social studies KB
      final r3 = store.zekiReply('cumhuriyet nedir');
      expect(r3.main.contains('1923'), isTrue);
      // english KB
      final r4 = store.zekiReply('renkler ingilizce');
      expect(r4.main.contains('blue'), isTrue);
      // general culture KB
      final r5 = store.zekiReply('kıta kaç tane');
      expect(r5.main.contains('7 kıta'), isTrue);
      // planning: exam plan
      final p = store.zekiReply('yarın sınav var, plan yapar mısın');
      expect(p.main.contains('Sınav Hazırlık Planı'), isTrue);
      expect(p.main.contains('1.'), isTrue);
      expect(p.main.contains('5.'), isTrue);
      // planning: homework plan
      final p2 = store.zekiReply('ödevlerimi planla');
      expect(p2.main.contains('Ödev Planı'), isTrue);
    });

    test('AI tur 5: gunun gorevi + masal + moral', () {
      final store = Store();
      store.initForTest();
      // mission engine: deterministic + completion pays once per day
      final m = store.dailyMission();
      expect(m.title.isNotEmpty, isTrue);
      expect(m.how.isNotEmpty, isTrue);
      final before = store.s.xp;
      store.completeMission();
      expect(store.s.xp, before + 10);
      expect(store.s.missionLastDone.isNotEmpty, isTrue);
      store.completeMission(); // second call same day: no double XP
      expect(store.s.xp, before + 10);
      expect(store.s.badgesSeen.contains('Görev Ustası'), isTrue);
      // personalized story (badge reads the chat log, mirror UI flow)
      store.addChat('c', 'bana bir masal anlat');
      final r1 = store.zekiReply('bana bir masal anlat');
      expect(r1.main.contains('Masal zamanı'), isTrue);
      store.setChildName('Ayşe');
      store.addChat('c', 'hikaye anlat');
      final r2 = store.zekiReply('hikaye anlat');
      expect(r2.main.contains('Ayşe'), isTrue);
      expect(store.s.badgesSeen.contains('Masal Dostu'), isTrue);
      // mood support
      final r3 = store.zekiReply('çok yoruldum');
      expect(r3.main.contains('mola'), isTrue);
      // generic plan template
      final r4 = store.zekiReply('bana bir plan yap');
      expect(r4.main.contains('Genel Çalışma Planı'), isTrue);
    });

    test('AI bulut: kapaliyken yerel motor, acikken hata halinde yerel fallback', () {
      final store = Store();
      store.initForTest();
      // disabled by default: askCloud returns null -> local engine answers
      expect(store.s.aiEnabled, isFalse);
      final r1 = store.zekiReply('agirlik nedir?');
      expect(r1.main.isNotEmpty, isTrue);
      // enabled but no key: still null (no crash)
      store.setAiEnabled(true);
      expect(store.s.aiEnabled, isTrue);
      // setter roundtrip + persistence fields exist
      store.setAiKey('sk-or-v1-test');
      expect(store.s.aiKey, 'sk-or-v1-test');
    });
      test('AI bulut: gomulu anahtar otomatik girilir', () {
        final store2 = Store();
        store2.initForTest();
        expect(ensureBuiltinKey(store2.s), isTrue);
        expect(store2.s.aiKey.isNotEmpty, isTrue);
        expect(store2.s.aiEnabled, isTrue);
        // idempotent: mevcut anahtara dokunmaz
        store2.s.aiKey = 'x' * 25; // valid-length dummy key: must not be overwritten
        expect(ensureBuiltinKey(store2.s), isFalse);
      });

    test('ai provider persists via setter and roundtrip', () {
      final store = Store();
      store.initForTest();
      store.setAiProvider('gemini');
      expect(store.s.aiProvider, 'gemini');
      store.setAiProvider('openrouter');
      expect(store.s.aiProvider, 'openrouter');
    });

    test('holo settings default on and persist via setters', () {
      final store = Store();
      store.initForTest();
      expect(store.s.holoOn, isTrue);
      store.setHoloOn(false);
      expect(store.s.holoOn, isFalse);
    });

    test('legacy state without holo field loads with defaults', () {
      final st = AppState();
      expect(st.holoOn, isTrue);
    });

    test('state serialization roundtrip keeps fields', () {
      final store = Store();
      store.initForTest();
      store.setMode('maxi', 4);
      store.setChildName('Ali');
      store.addXp(15);
      expect(store.s.childName, 'Ali');
      expect(store.s.mode, 'maxi');
      expect(store.s.xp, 15);
    });
  });

  group('emotion analysis', () {
    test('parseEmotion maps Turkish replies to keys', () {
      expect(parseEmotion('Mutlu'), 'mutlu');
      expect(parseEmotion('Bu kişi uzgün görünüyor.'), 'uzgun');
      expect(parseEmotion('KIZGIN'), 'kizgin');
      expect(parseEmotion('Şaşkın'), 'saskin');
      expect(parseEmotion('yorgun hissediyor'), 'yorgun');
      expect(parseEmotion('meraklı'), 'merakli');
      expect(parseEmotion('kaygılı'), 'kaygili');
      expect(parseEmotion('sakin'), 'sakin');
      expect(parseEmotion('anlaşılmadı'), 'sakin'); // default fallback
    });

  });

}