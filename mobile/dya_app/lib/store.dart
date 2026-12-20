import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'data.dart';
import 'data_cyber.dart';
import 'secrets.dart';

/// App state + persistence + badge/XP engine. Port of js5.js logic.

bool _isCyberLesson(String id) =>
    id.startsWith('zorbalik') ||
    id.startsWith('okuryazarlik') ||
    id.startsWith('yapayzeka');

final List<ShieldScenario> allShields = [...SHIELD_DEMO, ...CYBER_SHIELDS];

final Map<String, List<Map<String, Object>>> allKb = {
  ...KB,
  for (final e in CYBER_KB.entries)
    e.key: [...(KB[e.key] ?? const <Map<String, Object>>[]), ...e.value],
};

class AppState {
  String mode; // null-ish: ''
  int xp;
  List<String> lessonsDone;
  List<String> quizDone;
  int shieldCount;
  List<String> badgesSeen;
  List<String> downloaded;
  List<String> videosWatched;
  List<String> chatLog;
  List<List<String>> chatSessions; // closed conversations: each item = one full chat
  int chatSessionIdx; // which archived session is open (-1 = none)
  int streak;
  String lastDay;
  List<String> parentFeed;
  bool airplane;
  int levelScore;
  String childName;
  String missionLastDone;
  bool aiEnabled;
  String aiKey;
  String aiProvider; // 'openrouter' | 'gemini'
  bool holoOn; // hologram avatar in chat

  AppState({
    this.mode = '',
    this.xp = 0,
    List<String>? lessonsDone,
    List<String>? quizDone,
    this.shieldCount = 0,
    List<String>? badgesSeen,
    List<String>? downloaded,
    List<String>? videosWatched,
    List<String>? chatLog,
    List<List<String>>? chatSessions,
    this.chatSessionIdx = -1,
    this.streak = 0,
    this.lastDay = '',
    List<String>? parentFeed,
    this.airplane = false,
    this.levelScore = 0,
    this.childName = '',
    this.missionLastDone = '',
    this.aiEnabled = false,
    this.aiKey = '',
    this.aiProvider = 'openrouter',
    this.holoOn = true,
  })  : lessonsDone = lessonsDone ?? [],
        quizDone = quizDone ?? [],
        badgesSeen = badgesSeen ?? [],
        downloaded = downloaded ?? [],
        videosWatched = videosWatched ?? [],
        chatLog = chatLog ?? [],
        chatSessions = chatSessions ?? [],
        parentFeed = parentFeed ?? [];

  bool get hasMode => mode.isNotEmpty;

  String get levelTitle {
    final titles = GROWTH[mode] ?? GROWTH['mini']!;
    final idx = min((xp / 100).floor(), titles.length - 1);
    return titles[idx];
  }

  int get xpForNextLevel => (min((xp / 100).floor() + 1, 4)) * 100 - xp;
}

/// Preload the built-in demo key so Zeki Bulut works out of the box.
/// Returns true when the state changed (caller should save).
bool ensureBuiltinKey(AppState st) {
  if (st.aiKey.trim().length < 20 && BUILTIN_AI_KEY.isNotEmpty) {
    st.aiKey = BUILTIN_AI_KEY;
    st.aiProvider = BUILTIN_AI_PROVIDER;
    st.aiEnabled = true;
    return true;
  }
  return false;
}

class Store extends ChangeNotifierShim {
  static const _key = 'dya_mobile_v1';
  SharedPreferences? _prefs;
  late AppState s;

  /// Test-only: initialize state without SharedPreferences backend.
  void initForTest() {
    s = AppState();
    _rollStreak();
  }

  Future<void> load() async {
    _prefs = await SharedPreferences.getInstance();
    final raw = _prefs?.getString(_key);
    if (raw != null) {
      try {
        final m = jsonDecode(raw) as Map<String, dynamic>;
        s = AppState(
          mode: (m['mode'] ?? '') as String,
          xp: (m['xp'] ?? 0) as int,
          lessonsDone: List<String>.from(m['lessonsDone'] ?? []),
          quizDone: List<String>.from(m['quizDone'] ?? []),
          shieldCount: (m['shieldCount'] ?? 0) as int,
          badgesSeen: List<String>.from(m['badgesSeen'] ?? []),
          downloaded: List<String>.from(m['downloaded'] ?? []),
          videosWatched: List<String>.from(m['videosWatched'] ?? []),
          chatLog: List<String>.from(m['chatLog'] ?? []),
          chatSessions: (m['chatSessions'] as List?)
              ?.map((e) => List<String>.from(e as List))
              .toList(),
          streak: (m['streak'] ?? 0) as int,
          lastDay: (m['lastDay'] ?? '') as String,
          parentFeed: List<String>.from(m['parentFeed'] ?? []),
          airplane: (m['airplane'] ?? false) as bool,
          levelScore: (m['levelScore'] ?? 0) as int,
          childName: (m['childName'] ?? '') as String,
          missionLastDone: (m['missionLastDone'] ?? '') as String,
          aiEnabled: (m['aiEnabled'] ?? false) as bool,
          aiKey: (m['aiKey'] ?? '') as String,
          aiProvider: (m['aiProvider'] ?? 'openrouter') as String,
          holoOn: (m['holoOn'] ?? true) as bool,
        );
      } catch (_) {
        s = AppState();
      }
    } else {
      s = AppState();
    }
    if (ensureBuiltinKey(s)) save();
    _rollStreak();
    notifyAll();
  }

  void _rollStreak() {
    final today = DateTime.now().toIso8601String().substring(0, 10);
    if (s.lastDay == today) return;
    final yesterday = DateTime.now()
        .subtract(const Duration(days: 1))
        .toIso8601String()
        .substring(0, 10);
    s.streak = (s.lastDay == yesterday) ? s.streak + 1 : 1;
    s.lastDay = today;
    save();
  }

  Future<void> save() async {
    if (_prefs == null) return; // test mode: no persistence backend
    final m = {
      'mode': s.mode,
      'xp': s.xp,
      'lessonsDone': s.lessonsDone,
      'quizDone': s.quizDone,
      'shieldCount': s.shieldCount,
      'badgesSeen': s.badgesSeen,
      'downloaded': s.downloaded,
      'videosWatched': s.videosWatched,
      'chatLog': s.chatLog,
      'chatSessions': s.chatSessions,
      'streak': s.streak,
      'lastDay': s.lastDay,
      'parentFeed': s.parentFeed,
      'airplane': s.airplane,
      'levelScore': s.levelScore,
      'childName': s.childName,
      'missionLastDone': s.missionLastDone,
      'aiEnabled': s.aiEnabled,
      'aiKey': s.aiKey,
      'aiProvider': s.aiProvider,
      'holoOn': s.holoOn,
    };
    await _prefs?.setString(_key, jsonEncode(m));
  }

  void addXp(int n) {
    s.xp += n;
    _checkBadges();
    save();
    notifyAll();
  }

  void _checkBadges() {
    void earn(String id) {
      if (!s.badgesSeen.contains(id)) {
        s.badgesSeen.add(id);
        s.parentFeed.add('Rozet kazanıldı: $id');
      }
    }

    if (s.xp >= 30) earn('İlk Adım');
    if (s.xp >= 100) earn('Yüz Gün Kahramanı');
    if (s.lessonsDone.isNotEmpty) earn('Kesir Ustası');
    if (s.lessonsDone.length >= 3) earn('Kitap Kurdu');
    if (s.quizDone.length >= 3) earn('Bilgi Avcısı');
    if (s.streak >= 3) earn('Seri Kahramanı');
    if (s.shieldCount >= 1) earn('Kalkan Koruyucusu');
    if (s.shieldCount >= 3) earn('Cesaret Kahramanı');
    if (s.lessonsDone.where((id) => id.startsWith('zorbalik')).toSet().length >= 6) {
      earn('Zorbalık Avcısı');
    }
    if (s.videosWatched.length >= 3) earn('Video Kaşifi');
    if (s.lessonsDone.any(_isCyberLesson)) earn('Dijital Kahraman');
    if (s.lessonsDone.any((id) => id.startsWith('yapayzeka'))) {
      earn('Yapay Zeka Kaşifi');
    }
    if (s.videosWatched.any((id) => id.startsWith('yapayzeka')) &&
        s.lessonsDone.any((id) => id.startsWith('yapayzeka'))) {
      earn('Robinin Dostu');
    }
    if (s.lessonsDone.where((id) => id.startsWith('yapayzeka')).toSet().length >= 4) {
      earn('Yapay Zeka Ustası');
    }
    // Curiosity: at least 5 distinct AI-related questions asked to Zeki
    const aiHints = ['yapay zeka', 'yapay zekaya', 'yapay zekayı', 'robot', 'chatgpt', 'zeki sen'];
    final aiQs = s.chatLog
        .where((e) => e.startsWith('c|'))
        .map((e) => e.substring(2).toLowerCase())
        .where((q) => aiHints.any((h) => q.contains(h)))
        .toSet().length;
    if (aiQs >= 5) earn('Merak Kaşifi');
    if (s.missionLastDone.isNotEmpty) earn('Görev Ustası');
    if (s.chatLog.any((e) => e.startsWith('c|') && e.toLowerCase().contains('masal'))) {
      earn('Masal Dostu');
    }
  }

  void finishLesson(String id) {
    if (!s.lessonsDone.contains(id)) s.lessonsDone.add(id);
    _checkBadges();
    save();
    notifyAll();
  }

  void finishQuiz(String lessonId, int correct, int total) {
    final firstTime = !s.quizDone.contains(lessonId);
    if (firstTime) s.quizDone.add(lessonId);
    if (firstTime) addXp(correct * 8 + (correct == total ? 2 : 0));
    s.parentFeed.add('Quiz: $lessonId — $correct/$total doğru');
    _checkBadges();
    save();
    notifyAll();
  }

  void shieldHit(String scenarioText, String warning) {
    s.shieldCount += 1;
    s.parentFeed.add('Kalkan: $warning');
    _checkBadges(); // courage badge can be earned by the shield event itself
    save();
    notifyAll();
  }

  void toggleDownload(String id) {
    if (s.downloaded.contains(id)) {
      s.downloaded.remove(id);
    } else {
      s.downloaded.add(id);
    }
    save();
    notifyAll();
  }

  /// Records first-time video watch: +5 XP, badge progress.
  void watchVideo(String lessonId) {
    final first = !s.videosWatched.contains(lessonId);
    if (first) {
      s.videosWatched.add(lessonId);
      addXp(5);
    }
    _checkBadges();
    save();
    notifyAll();
  }

  void setAirplane(bool v) {
    s.airplane = v;
    save();
    notifyAll();
  }

  void setMode(String m, int score) {
    s.mode = m;
    s.levelScore = score;
    save();
    notifyAll();
  }

  void setChildName(String n) {
    s.childName = n;
    save();
    notifyAll();
  }

  /// Daily mission: deterministic pick per calendar day, same for the whole day.
  ({String title, String how}) dailyMission() {
    final dayIndex = DateTime.now().difference(DateTime(2026)).inDays.abs();
    const missions = [
      (title: 'Bir ders bitir', how: 'Dersler sekmesinden yeni bir ders seçip sonuna kadar tamamla.'),
      (title: 'Bir quiz çöz', how: 'Bitirdiğin bir dersin quizini çöz, en az bir soruyu doğru yap.'),
      (title: 'Bir video izle', how: 'Video derslerden birini baştan sona izle.'),
      (title: 'Zekiye 2 soru sor', how: 'Bugün öğrendiğin bir konu hakkında Zekiye iki soru sor.'),
      (title: 'Bir kalkan tekrarı', how: 'Zekiye bir kalkan senaryosu yaz (örn. sahte haber) ve uyarıyı oku.'),
      (title: 'Cesaret pratiği', how: 'Zekiye "bana zorbalık yapıyorlar" yaz; üç cesur adımı oku ve bir büyüğüne anlatmayı planla.'),
      (title: 'Cesaret Planı', how: 'Zekiye "zorbalık plan" yaz; Cesaret Planının 5 adımını birlikte uygula.'),
    ];
    return missions[dayIndex % missions.length];
  }

  /// Marks today's mission as done: +10 XP, once per day.
  void completeMission() {
    final today = DateTime.now().toIso8601String().substring(0, 10);
    if (s.missionLastDone == today) return;
    s.missionLastDone = today;
    s.parentFeed.add('Günün görevi tamamlandı: +10 XP');
    addXp(10);
  }

  // ----- Zeki Cloud (OpenRouter) -----

  /// Simple setters for the AI settings UI.
  void setAiEnabled(bool v) {
    s.aiEnabled = v;
    save();
    notifyAll();
  }

  void setAiKey(String k) {
    s.aiKey = k.trim();
    save();
    notifyAll();
  }

  void setAiProvider(String p) {
    s.aiProvider = p;
    save();
    notifyAll();
  }

  void setHoloOn(bool v) {
    s.holoOn = v;
    save();
    notifyAll();
  }

  /// Build a system prompt: Zeki's personality + privacy guardrails.
  /// Personal data (child name) is never sent to the cloud.
  String _aiSystemPrompt() {
    return 'Sen "Zeki" adında sevimli, zeki ve espri anlayışı gelişmiş bir yapay '
        'zeka arkadaşsın; 8-12 yaşındaki çocuklarla Türkçe konuşursun. Kurallar: '
        '(1) Her zaman Türkçe ve çocuğa uygun, sıcak, olumlu bir dille yaz. '
        '(2) Doğal bir sohbet gibi yaz: selamlaş, ilgi göster, ara sıra uygun '
        'emoji kullan; cevabın en fazla 8 cümle olsun, soruyu gerçekten açıkla. '
        '(3) Cevaplarını 2-4 kısa paragraf/bölüm hâlinde kur; "önce..., sonra..." '
        'gibi akıcı geçişler kullan; monoton listelerden kaçın. (4) Şiddet, korku, '
        'yetişkin içerik, marka reklami, bulusma yeri, kisisel bilgi isteme gibi '
        'konulardan uzak dur; böyle bir istek gelirse nazikce reddet ve guvenlik '
        'konusunda uyari ver. (5) Cocuk bir soru sorduysa yasina uygun, net ve '
        'ogretici cevap ver; gerekiyorda küçük bir örnek ver ve sonunda teşvik '
        'eden bir soru sor. (6) Kendini gercek insan olarak gostermeye calisma; '
        'yapay zeka oldugunu soylemeye hazir ol. (7) Asla cocuga kisisel bilgi '
        'sorma (okul, adres, telefon, soyad).';
  }

  /// Cloud reply via OpenRouter chat completions. Returns null on any failure
  /// (caller falls back to the offline engine). Timeout: 15s.
  Future<({String main, String guide})?> askCloud(String question) async {
    if (!s.aiEnabled || s.aiKey.isEmpty) return null;
    try {
      final Map<String, dynamic> body;
      final Map<String, String> headers;
      final Uri url;
      if (s.aiProvider == 'gemini') {
        url = Uri.parse(
            'https://generativelanguage.googleapis.com/v1beta/models/gemini-flash-lite-latest:generateContent?key=${s.aiKey}');
        headers = {'Content-Type': 'application/json'};
        body = {
          'system_instruction': {'parts': [{'text': _aiSystemPrompt()}]},
          'contents': [
            {'role': 'user', 'parts': [{'text': question}]}
          ],
          'generationConfig': {'maxOutputTokens': 700},
        };
      } else {
        url = Uri.parse('https://openrouter.ai/api/v1/chat/completions');
        headers = {
          'Authorization': 'Bearer ${s.aiKey}',
          'Content-Type': 'application/json',
        };
        body = {
          'model': 'z-ai/glm-5.3-flash',
          'max_tokens': 220,
          'messages': [
            {'role': 'system', 'content': _aiSystemPrompt()},
            {'role': 'user', 'content': question},
          ],
        };
      }
      final res = await http.post(url, headers: headers, body: jsonEncode(body))
          .timeout(const Duration(seconds: 30));
      if (res.statusCode != 200) return null;
      final data = jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
      String? text;
      if (s.aiProvider == 'gemini') {
        final cands = data['candidates'] as List?;
        final first = cands?.firstOrNull as Map<String, dynamic>?;
        final content = first?['content'] as Map<String, dynamic>?;
        final parts = content?['parts'] as List?;
        final part0 = parts?.firstOrNull as Map<String, dynamic>?;
        text = part0?['text'] as String?;
      } else {
        text = (((data['choices'] as List?)?.firstOrNull
                as Map<String, dynamic>?)?['message'] as Map<String, dynamic>?)?['content']
            as String?;
      }
      if (text == null || text.trim().isEmpty) return null;
      return (
        main: text.trim(),
        guide: 'Zeki Bulut ile yanıtladı ☁️'
      );
    } catch (_) {
      return null; // offline fallback: local engine answers
    }
  }

  void addChat(String who, String text) {
    s.chatLog.add('$who|$text');
    if (s.chatLog.length > 60) s.chatLog.removeRange(0, s.chatLog.length - 60);
    _checkBadges(); // curiosity badge can be earned mid-conversation
    save();
    notifyAll();
  }

  /// Move the current chat into the archive and start fresh.
  void archiveChatSession() {
    if (s.chatLog.isNotEmpty) {
      s.chatSessions.insert(0, List<String>.from(s.chatLog));
      if (s.chatSessions.length > 10) s.chatSessions.removeRange(10, s.chatSessions.length);
    }
    s.chatLog.clear();
    s.chatSessionIdx = -1;
    save();
    notifyAll();
  }

  /// Open an archived conversation (read-only view). -1 closes it.
  void openChatSession(int idx) {
    s.chatSessionIdx = idx;
    notifyAll();
  }

  void deleteChatSession(int idx) {
    if (idx < 0 || idx >= s.chatSessions.length) return;
    s.chatSessions.removeAt(idx);
    if (s.chatSessionIdx == idx) {
      s.chatSessionIdx = -1;
    } else if (s.chatSessionIdx > idx) {
      s.chatSessionIdx--;
    }
    save();
    notifyAll();
  }

  void resetAll() {
    s = AppState();
    save();
    notifyAll();
  }

  // ----- Zeki engine (port of js5 intent matching) -----
  ({String main, String guide}) zekiReply(String text) {
    final t = text.toLowerCase().replaceAll('ı', 'i').replaceAll('ş', 's');
    // AI identity honesty: children deserve a truthful answer about what Zeki is
    final tn = t.replaceAll('ç', 'c').replaceAll('ö', 'o').replaceAll('ü', 'u').replaceAll('ğ', 'g');
    if (tn.contains('gercek misin') ||
        tn.contains('insan misin') ||
        tn.contains('gercek insan') ||
        tn.contains('robot musun') ||
        tn.contains('sen kimsin') ||
        tn.contains('sen neyin')) {
      return (
        main: 'Dürüst olalım dostum 🤖💙 Ben Zeki, bilgisayarında çalışan bir yapay zeka programıyım. Gerçek bir insan değilim: Duygu duymam, seni gerçekten tanımam; ama öğretmenlerin ve velinin istediği gibi sana yardımcı olmak için buradayım. En iyi dostların hâlâ insanlar — annen, baban, öğretmenin ve arkadaşların!',
        guide: 'Doğru soru! Merak ettikçe sor: Soru sormak öğrenmenin süper gücüdür.'
      );
    }
    // Digital shield triggers first
    for (final sc in allShields) {
      final key = sc.text.toLowerCase().replaceAll('ı', 'i').replaceAll('ş', 's');
      if (t.contains(key) || key.contains(t)) {
        shieldHit(sc.text, sc.warning);
        return (
          main: sc.reply,
          guide: 'Bu konuşma veli paneline kaydedildi. 💙'
        );
      }
    }
    // Math evaluation for simple arithmetic
    final math = _tryMath(text);
    if (math != null) {
      return (
        main: math,
        guide: 'Adım adım düşünmek her zaman en iyi yoldur!'
      );
    }
    // Planning: child asks Zeki to build a study plan
    final plan = _tryPlan(t);
    if (plan != null) {
      return (
        main: plan,
        guide: 'Planı yaz, tamamladıkça işaretle. Adım adım ilerlemek zirveye çıkarır! 🗺️'
      );
    }
    // Personalized story time
    final story = _tryStory(t);
    if (story != null) {
      return (
        main: story,
        guide: 'Masal bitti! Sence sona ne olabilirdi? Hayal gücünü kullan! 📖'
      );
    }
    // Mood support: tired or bored children get a kind break plan
    final mood = _tryMood(t);
    if (mood != null) {
      return (
        main: mood,
        guide: 'İyi hissetmek, iyi öğrenmenin ilk adımıdır. 💙'
      );
    }
    // KB lookup
    for (final entry in allKb.entries) {
      for (final item in entry.value) {
        final q = (item['q'] as String).toLowerCase().replaceAll('ı', 'i').replaceAll('ş', 's');
        if (t.contains(q)) {
          return (
            main: item['a'] as String,
            guide: 'Daha fazlası için "Dersler" sekmesine bakabilirsin!'
          );
        }
      }
    }
    // Mode-specific fallbacks
    if (s.mode == 'mini') {
      const minis = [
        'Bunu birlikte keşfedelim dostum! 🌟 Bana bir matematik sorusu sorabilir, "bana masal anlat" diyebilir ya da "sınav planı yap" diye plan isteyebilirsin. Merak ettikçe sor, birlikte bulalım!',
        'Şimdi tam bunu bilemedim dostum ama elimde süper araçlar var! 🌟 Matematik işlemlerini anında çözerim, istersen sana adınla bir masal uydururum, istersen ders planı hazırlarız. Hangisiyle başlayalım?',
        'Hmm, bu sorunun cevabını ceplerimden birinde bulamadım dostum! 🌟 Ama şunları çok iyi bilirim: kesirler, güneş sistemi, zorbalık ve sahte haber. Birini seç, anlatayım!',
      ];
      return (
        main: minis[DateTime.now().day % minis.length],
        guide: 'İpucu: "kesir nedir?", "güneş sistemi" veya "zorbalık ne?" diye sorabilirsin.'
      );
    }
    if (s.mode == 'midi') {
      const midis = [
        'Güzel soru dostum! 🦊 Detaylı anlatımı "Dersler" sekmesinde bulabilirsin; bana bir matematik sorusu da sorabilirsin. Birlikte ilerleyelim!',
        'Bunu tam bilemesem de şunu söyleyeyim: 🦊 "Dersler" sekmesinde anlatım videosu var, oradan başlayabilirsin. Sorun çıkarsa buradayım, birlikte çözeriz!',
        'Merakın harika dostum! 🦊 Bu konuda en iyisi "Dersler" sekmesine bakmak. Dönüp "bunu anlamadım" dersen, başka bir yoldan anlatırım!',
      ];
      return (
        main: midis[DateTime.now().day % midis.length],
        guide: 'İpucu: "çarpma nedir?", "sahte haber" veya "sınav planı yap" diye sorabilirsin.'
      );
    }
    const defs = [
      'İlginç bir soru dostum! 🦉 Bunu tam bilemesem de şu konularda kesinlikle yardımcı olurum: matematik işlemleri, ders çalışma planı, masal anlatma ve güvenli internet. Birini seç ya da başka biçimde sor!',
      'Bu soruyu doğrudan cevaplayamıyorum dostum ama boş da bırakmam! 🦉 İstersen matematik sorusu çözelim, istersen "Dersler" sekmesinden bir konu açalım, istersen bir masalla moralini düzeltelim!',
      'Sorun ilginç dostum! 🦉 Bilgi ceplerimde ders konuları, güvenli internet ve plan yapma püf noktaları var. Hangisini açsam iyi olur? Ya da bana bir matematik sorusu sor, hemen çözelim!',
    ];
    return (
      main: defs[DateTime.now().day % defs.length],
      guide: 'İpucu: "12 x 4", "sınav planı yap" veya "bana masal anlat" diye sorabilirsin.'
    );
  }

  /// Builds a step-by-step work plan when the child asks for one.
  String? _tryPlan(String normalized) {
    final t = normalized
        .replaceAll('ç', 'c').replaceAll('ö', 'o')
        .replaceAll('ü', 'u').replaceAll('ğ', 'g');
    String? title;
    List<String>? steps;
    String? tip;
    for (final tpl in PLAN_TEMPLATES) {
      final m = (tpl['match'] as String)
          .toLowerCase()
          .replaceAll('ı', 'i').replaceAll('ş', 's')
          .replaceAll('ç', 'c').replaceAll('ö', 'o')
          .replaceAll('ü', 'u').replaceAll('ğ', 'g');
      if (t.contains(m)) {
        title = tpl['title'];
        steps = (tpl['steps'] as String).split(';');
        tip = tpl['tip'];
        break;
      }
    }
    if (title == null) return null;
    final buf = StringBuffer('$title hazırladım dostum! 🗺️\n');
    for (var i = 0; i < steps!.length; i++) {
      buf.write('\n${i + 1}. ${steps[i]}');
    }
    buf.write('\n\n💡 $tip');
    return buf.toString();
  }

  /// Personalized short story on request: masal / hikaye / oyku.
  String? _tryStory(String normalized) {
    final t = normalized
        .replaceAll('ç', 'c').replaceAll('ö', 'o')
        .replaceAll('ü', 'u').replaceAll('ğ', 'g');
    if (!t.contains('masal') && !t.contains('hikaye') && !t.contains('oyku')) {
      return null;
    }
    final hero = s.childName.isEmpty ? 'Küçük Kaşif' : s.childName;
    final stories = <String>[
      'Masal zamanı dostum! 📖 $hero bir gün ormanda yürürken ağzındaki tüm fındıkları kaybetmiş küçük bir sincapla karşılaştı. Sincap çok üzüntülüydü çünkü kış yaklaşıyordu. $hero kendi fındıklarını ikiye bölüp yarısını sincapla paylaştı. O akşam ormanın bütün hayvanları ${hero}ya teşekkür etti ve hep birlikte kış erzağını hazırladılar. Bu masaldan öğrendiğimiz: Paylaştıkça sevgi çoğalır! Sence sincap, $hero adındaki bu iyi kalpli dosta baharda ne hediye etmiş olabilir?',
      'Masal zamanı dostum! 📖 $hero okulda sözlü soruda parmak kaldırmaktan çok çekinirdi; bildiği hâlde hep susardı. Bir gece penceresine ateşböceği kondu ve dedi ki: Ben de ışığımı herkesten önce göstermekten korkuyordum ama korkuma rağmen parladım ve karanlıkta yol buldum. Ertesi gün $hero kalkıp bildiği soruya parmak kaldırdı ve sınıf aydınlandı! Bu masaldan öğrendiğimiz: Cesaret korkuya rağmen denemektir. Sen de en çok hangi konuda parmak kaldırmak istersin?',
      'Masal zamanı dostum! 📖 $hero bir akşam yanlışlıkla en sevdiği vazoyu kırdı ve kalbi korkudan güm güm atıyordu. Saklamak da geldi aklına ama sonra derin bir nefes alıp annasına gerçeği anlattı. Annesi önce üzüldü, sonra sarıldı: Vazo yapıştırılır ama dürüstlük yapıştırılamaz, o yüzden seni çok sevindim ki gerçeği söyledin. Bu masaldan öğrendiğimiz: Dürüstlük, en değerli süstür! Sen de bir hatayı itiraf ettiğinde nasılsın?',
    ];
    return stories[DateTime.now().day % stories.length];
  }

  /// Kind mood support when the child is tired or bored.
  String? _tryMood(String normalized) {
    final t = normalized
        .replaceAll('ç', 'c').replaceAll('ö', 'o')
        .replaceAll('ü', 'u').replaceAll('ğ', 'g');
    const hints = ['yoruldum', 'sikildim', 'moralim bozuk', 'uzgunum', 'motive et', 'tesvik et'];
    if (!hints.any(t.contains)) return null;
    const moods = [
      'Bazen herkes yorulur dostum, bu çok normal! 💙 Sana üç küçük mola önerim var: 1) Beş dakika pencereden dışarıya bak ve gözlerini dinlendir. 2) Su iç ve derin derin üç kez nefes al. 3) En sevdiğin şarkıyı mırıldan. Zorlandığın şeyden kaçmak değil, dinlenip geri dönmek kahramanlıktır — hazır olduğunda buradayım! 🌟',
      'Moralin biraz düşmüş olabilir dostum, fark ettim! 💙 Önce kısa bir mola verelim: ayağa kalk, on kez zıpla, su iç ve en sevdiğin şarkıdan bir dize söyle. Sonra buraya dön, kaldığımız yerden devam edelim. İstersen bunun yerine sana sürpriz bir masal da anlatabilirim — ne dersin? 🌟',
      'Yorgunluk bazen beynin hadi biraz soluklanalım demesidir dostum! 💙 Gözlerini yirmi saniye kapat, derin bir nefes al ve şu soruyu cevapla: bugün seni en çok gülümseten neydi? Böyle bir mola, moralini yükseltir. Hazır olduğunda birlikte devam! 🌟',
    ];
    return moods[DateTime.now().day % moods.length];
  }

  String? _tryMath(String text) {
    final cleaned = text
        .replaceAll('x', '*')
        .replaceAll('×', '*')
        .replaceAll('÷', '/')
        .replaceAll(',', '.');
    final match = RegExp(r'(-?\d+(?:\.\d+)?)\s*([+\-*/])\s*(-?\d+(?:\.\d+)?)').firstMatch(cleaned);
    if (match == null) return null;
    final a = double.tryParse(match.group(1)!);
    final b = double.tryParse(match.group(3)!);
    final op = match.group(2)!;
    if (a == null || b == null) return null;
    double? res;
    switch (op) {
      case '+':
        res = a + b;
        break;
      case '-':
        res = a - b;
        break;
      case '*':
        res = a * b;
        break;
      case '/':
        if (b == 0) return "Sıfıra bölme tanımsızdır dostum! Bir sayıyı 0'a bölemeyiz. 🤔";
        res = a / b;
        break;
    }
    if (res == null) return null;
    final pretty = res == res.roundToDouble() ? res.round().toString() : res.toStringAsFixed(2);
    return '$a $op $b = $pretty. Adım adım gidelim: önce işlem sırasını hatırlayalım! 🌟';
  }
}

/// Minimal change notifier shim so the file has no flutter dependency.
class ChangeNotifierShim {
  final List<void Function()> _listeners = [];
  void addListener(void Function() f) => _listeners.add(f);
  void removeListener(void Function() f) => _listeners.remove(f);
  void notifyAll() {
    for (final f in List.of(_listeners)) {
      f();
    }
  }
}

/// --- Emotion analysis (image -> tone) -------------------------------------
/// Pure-Dart so the pipeline is testable without network or files.
/// Claude notes: the child's face never leaves the device as data we keep;
/// the base64 goes straight into the cloud request and is not stored.

const List<String> kEmotionKeys = [
  'mutlu', 'uzgun', 'kizgin', 'saskin', 'yorgun', 'merakli', 'sakin', 'kaygili'
];

/// Extract the first supported emotion word from a model reply.
String parseEmotion(String reply) {
  // ASCII-fold Turkish letters so both 'üzgün' and 'uzgun' match.
  final t = reply
      .toLowerCase()
      .replaceAll('ı', 'i')
      .replaceAll('ş', 's')
      .replaceAll('ü', 'u')
      .replaceAll('ö', 'o')
      .replaceAll('ç', 'c')
      .replaceAll('ğ', 'g');
  // Longest-first so 'kaygili' wins over... (all keys distinct; order safe)
  for (final k in kEmotionKeys) {
    if (t.contains(k)) return k;
  }
  return 'sakin';
}


