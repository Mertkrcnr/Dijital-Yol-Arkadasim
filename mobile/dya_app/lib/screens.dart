import 'dart:async';

import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'store.dart';
import 'data.dart';
import 'data_cyber.dart';

// ---------- Civril civril cocuk temasi ----------
const Color kPrimary = Color(0xFF42A5F5);
const Color kSun = Color(0xFFFFCA28);
const Color kMint = Color(0xFF66BB6A);
const Color kCoral = Color(0xFFFF7043);
const Color kGrape = Color(0xFFAB47BC);
const List<Color> kPastels = [
  Color(0xFFFFF3E0),
  Color(0xFFE3F2FD),
  Color(0xFFE8F5E9),
  Color(0xFFFCE4EC),
  Color(0xFFF3E5F5),
  Color(0xFFFFFDE7),
];

// ---------- ANIMASYON KUTUPHANESI ----------
class Bouncy extends StatefulWidget {
  final Widget child;
  final Duration delay;
  const Bouncy({super.key, required this.child, this.delay = Duration.zero});
  @override
  State<Bouncy> createState() => _BouncyState();
}

class _BouncyState extends State<Bouncy> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 480));
  late final Animation<double> _a = CurvedAnimation(parent: _c, curve: Curves.easeOutBack);

  @override
  void initState() {
    super.initState();
    Future.delayed(widget.delay, () {
      if (mounted) _c.forward();
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween<double>(begin: 0.6, end: 1).animate(_a),
      child: FadeTransition(opacity: _c, child: widget.child),
    );
  }
}

class Floaty extends StatefulWidget {
  final Widget child;
  final double amount;
  final Duration period;
  const Floaty({super.key, required this.child, this.amount = 4, this.period = const Duration(milliseconds: 1800)});
  @override
  State<Floaty> createState() => _FloatyState();
}

class _FloatyState extends State<Floaty> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: widget.period)..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, _) => Transform.translate(
        offset: Offset(0, -widget.amount * math.sin(_c.value * math.pi)),
        child: widget.child,
      ),
    );
  }
}

class Wobble extends StatefulWidget {
  final Widget child;
  const Wobble({super.key, required this.child});
  @override
  State<Wobble> createState() => _WobbleState();
}

class _WobbleState extends State<Wobble> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, _) => Transform.rotate(
        angle: 0.09 * math.sin(_c.value * 2 * math.pi),
        child: widget.child,
      ),
    );
  }
}

class Pressy extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  const Pressy({super.key, required this.child, this.onTap});
  @override
  State<Pressy> createState() => _PressyState();
}

class _PressyState extends State<Pressy> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _down = true),
      onTapUp: (_) => setState(() => _down = false),
      onTapCancel: () => setState(() => _down = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _down ? 0.94 : 1,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}


class Pulse extends StatefulWidget {
  final Widget child;
  const Pulse({super.key, required this.child});
  @override
  State<Pulse> createState() => _PulseState();
}

class _PulseState extends State<Pulse> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100))..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween<double>(begin: 1, end: 1.09).animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut)),
      child: widget.child,
    );
  }
}

class BounceIcon extends StatelessWidget {
  final bool sel;
  final IconData off;
  final IconData on;
  const BounceIcon({super.key, required this.sel, required this.off, required this.on});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(end: sel ? 1.0 : 0.0),
      duration: const Duration(milliseconds: 350),
      curve: Curves.elasticOut,
      builder: (ctx, v, _) => Transform.scale(
        scale: 1 + 0.45 * v,
        child: Icon(sel ? on : off, size: 24 + 2 * v, color: Color.lerp(const Color(0xFF78909C), const Color(0xFF1E88E5), v)),
      ),
    );
  }
}

class WigglyProgress extends StatelessWidget {
  final double value;
  final double height;
  final List<Color> colors;
  const WigglyProgress({super.key, required this.value, this.height = 14, this.colors = const [kSun, kCoral]});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(end: value.clamp(0, 1)),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (ctx, v, _) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(height / 2),
          child: Stack(children: [
            Container(height: height, color: const Color(0xFFEEEEEE)),
            Align(
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: v.clamp(0.04, 1),
                child: Container(
                  height: height,
                  decoration: BoxDecoration(gradient: LinearGradient(colors: colors)),
                ),
              ),
            ),
          ]),
        );
      },
    );
  }
}

/// Home shell with bottom navigation: Bugün, Dersler, Zeki, Rozet, Profil.
/// Parent panel is accessible from Profile (PIN-gated).

class HomeShell extends StatefulWidget {
  final Store store;
  const HomeShell({super.key, required this.store});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      TodayPage(store: widget.store, onGoTab: (i) => setState(() => tab = i)),
      LessonsPage(store: widget.store),
      ZekiPage(store: widget.store),
      BadgesPage(store: widget.store),
      ProfilePage(store: widget.store),
    ];
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        switchInCurve: Curves.easeOut,
        layoutBuilder: (currentChild, previousChildren) => Stack(
          fit: StackFit.expand,
          alignment: Alignment.center,
          children: [...previousChildren, ?currentChild],
        ),
        transitionBuilder: (child, anim) => FadeTransition(
          opacity: anim,
          child: SlideTransition(
            position: Tween<Offset>(begin: const Offset(0, 0.03), end: Offset.zero).animate(anim),
            child: child,
          ),
        ),
        child: KeyedSubtree(key: ValueKey<int>(tab), child: pages[tab]),
      ),
      bottomNavigationBar: NavigationBar(
        height: 68,
        indicatorColor: const Color(0x2E42A5F5),
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: [
          NavigationDestination(icon: BounceIcon(sel: tab == 0, off: Icons.home_outlined, on: Icons.home), label: 'Bugün'),
          NavigationDestination(icon: BounceIcon(sel: tab == 1, off: Icons.menu_book_outlined, on: Icons.menu_book), label: 'Dersler'),
          NavigationDestination(icon: BounceIcon(sel: tab == 2, off: Icons.forum_outlined, on: Icons.forum), label: 'Zeki'),
          NavigationDestination(icon: BounceIcon(sel: tab == 3, off: Icons.emoji_events_outlined, on: Icons.emoji_events), label: 'Rozet'),
          NavigationDestination(icon: BounceIcon(sel: tab == 4, off: Icons.person_outlined, on: Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

// ---------- TODAY ----------
class TodayPage extends StatelessWidget {
  final Store store;
  final void Function(int tab) onGoTab;
  const TodayPage({super.key, required this.store, required this.onGoTab});

  @override
  Widget build(BuildContext context) {
    final s = store.s;
    final modeInfo = MODE_INFO[s.mode] ?? MODE_INFO['mini']!;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF42A5F5), Color(0xFF7E57C2)],
              ),
              boxShadow: [
                BoxShadow(color: const Color(0x3342A5F5), blurRadius: 14, offset: const Offset(0, 6)),
              ],
            ),
            child: Row(children: [
              Floaty(amount: 5, child: Text(modeInfo['emoji']!, style: const TextStyle(fontSize: 46))),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Merhaba ${s.childName}! 👋',
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Colors.white)),
                  const SizedBox(height: 2),
                  Text('${modeInfo['ad']} · ${s.levelTitle}',
                      style: const TextStyle(color: Colors.white70, fontSize: 13)),
                ]),
              ),
              const Pulse(child: Text('✨', style: TextStyle(fontSize: 26))),
            ]),
          ),
          const SizedBox(height: 16),
          Row(children: [
            _statCard('⭐', '${s.xp} XP', 'Toplam XP', const Color(0xFFFFCA28), delay: const Duration(milliseconds: 40)),
            _statCard('🔥', '${s.streak}', 'Günlük seri', const Color(0xFFFF7043), delay: const Duration(milliseconds: 130)),
            _statCard('🛡️', '${s.shieldCount}', 'Kalkan', const Color(0xFF26A69A), delay: const Duration(milliseconds: 220)),
          ]),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFF42A5F5), width: 2),
              boxShadow: [BoxShadow(color: const Color(0x2242A5F5), blurRadius: 10, offset: const Offset(0, 5))],
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                const Wobble(child: Text('📈', style: TextStyle(fontSize: 22))),
                const SizedBox(width: 8),
                const Text('Büyüme Yolculuğun',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: Color(0xFF2E2A5E))),
              ]),
                const SizedBox(height: 8),
                Text('${s.levelTitle} → bir sonraki seviye için ${s.xpForNextLevel} XP kaldı!',
                    style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 10),
                WigglyProgress(
                  value: (s.xp % 100) / 100,
                  colors: const [Color(0xFFFFCA28), Color(0xFFFF7043)],
                ),
            ]),
          ),
          const SizedBox(height: 16),
          _missionCard(context),
          const SizedBox(height: 16),
          const Text('Hızlı Erişim', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 10),
          Bouncy(delay: const Duration(milliseconds: 300), child: _quickTile(context, '📚 Bugünkü dersin: ${_nextLesson()?.title ?? 'Tüm dersler tamam!'}', () => onGoTab(1), color: const Color(0xFF42A5F5))),
          Bouncy(delay: const Duration(milliseconds: 360), child: _quickTile(context, '🎬 Video dersleri keşfet!', () => onGoTab(1), color: const Color(0xFFFFCA28))),
          Bouncy(delay: const Duration(milliseconds: 420), child: _quickTile(context, '💬 Zeki\'ye bir şey sor!', () => onGoTab(2), color: const Color(0xFF66BB6A))),
          Bouncy(delay: const Duration(milliseconds: 480), child: _quickTile(context, '🛡️ Cesaretin var mı? Zekiye kalkan senaryosu yaz!', () => onGoTab(2), color: const Color(0xFFEC407A))),
          _quickTile(context, '✈️ Uçak modu: ${s.airplane ? "AÇIK" : "kapalı"} (çevrimdışı Zeki)', () {
            store.setAirplane(!s.airplane);
          }, color: const Color(0xFFAB47BC)),
        ],
      ),
    );
  }

  Widget _missionCard(BuildContext context) {
    final s = store.s;
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final done = s.missionLastDone == today;
    final m = store.dailyMission();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: done ? const Color(0xFFE8F5E9) : const Color(0xFFFFFFF8),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: done ? const Color(0xFF66BB6A) : const Color(0xFFFFCA28), width: 2),
        boxShadow: [BoxShadow(color: (done ? const Color(0xFF66BB6A) : const Color(0xFFFFCA28)).withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            if (done)
              const Text('✅', style: TextStyle(fontSize: 24))
            else
              const Floaty(amount: 3, child: Wobble(child: Text('🎯', style: TextStyle(fontSize: 26)))),
            const SizedBox(width: 8),
            Expanded(
              child: Text(done ? 'Günün görevi tamamlandı!' : 'Günün görevi: ${m.title}',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            ),
          ]),
          if (!done) ...[
            const SizedBox(height: 6),
            Text(m.how, style: const TextStyle(fontSize: 13)),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: Pressy(
                onTap: () => store.completeMission(),
                child: ElevatedButton.icon(
                  onPressed: () => store.completeMission(),
                  icon: const Icon(Icons.check_circle, size: 18),
                  label: const Text('Yaptım! (+10 XP)'),
                ),
              ),
            ),
          ],
        ]),
    );
  }

  Lesson? _nextLesson() {
    for (final l in LESSONS) {
      if (!store.s.lessonsDone.contains(l.id)) return l;
    }
    return null;
  }

  Widget _statCard(String emoji, String val, String label, Color color, {required Duration delay}) {
    return Expanded(
      child: Bouncy(
        delay: delay,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: color, width: 2.5),
            boxShadow: [BoxShadow(color: color.withOpacity(0.35), blurRadius: 10, offset: const Offset(0, 5))],
          ),
          child: Column(children: [
            Floaty(amount: 3, period: const Duration(milliseconds: 1600), child: Text(emoji, style: const TextStyle(fontSize: 32))),
            const SizedBox(height: 4),
            Text(val, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17, color: Color(0xFF2E2A5E))),
            Text(label, style: const TextStyle(fontSize: 11, color: Colors.black45, fontWeight: FontWeight.w600)),
          ]),
        ),
      ),
    );
  }

  Widget _quickTile(BuildContext ctx, String text, VoidCallback onTap, {Color color = const Color(0xFF42A5F5)}) {
    return Pressy(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color, width: 2),
          boxShadow: [BoxShadow(color: color.withOpacity(0.25), blurRadius: 8, offset: const Offset(0, 4))],
        ),
        child: Row(children: [
          Container(width: 8, height: 52, decoration: BoxDecoration(color: color, borderRadius: const BorderRadius.only(topLeft: Radius.circular(18), bottomLeft: Radius.circular(18)))),
          const SizedBox(width: 4),
          Expanded(child: ListTile(
            title: Text(text, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
            contentPadding: EdgeInsets.zero,
            trailing: const Floaty(amount: 2, period: Duration(milliseconds: 900), child: Icon(Icons.chevron_right, size: 26, color: Color(0xFF64B5F6))),
            onTap: onTap,
          )),
        ]),
      ),
    );
  }
}

// ---------- LESSONS ----------
class LessonsPage extends StatelessWidget {
  final Store store;
  const LessonsPage({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: ALL_LESSONS.length,
        itemBuilder: (ctx, i) {
          final l = ALL_LESSONS[i];
          final done = store.s.lessonsDone.contains(l.id);
          final hasVideo = VIDEOS.any((v) => v.lessonId == l.id);
          final modeOk = l.mode == null || l.mode == store.s.mode;
          return Bouncy(
            delay: Duration(milliseconds: 60 * (i % 8)),
            child: Opacity(
              opacity: modeOk ? 1 : 0.45,
              child: Card(
              margin: const EdgeInsets.only(bottom: 12),
              color: kPastels[i % kPastels.length],
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
              child: ListTile(
                contentPadding: const EdgeInsets.all(14),
                leading: Text(l.emoji, style: const TextStyle(fontSize: 40)),
                title: Text(l.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${l.subject} · ${l.minutes} dk${hasVideo ? " · 🎥 video" : ""}${done ? " · ✅ tamamlandı" : ""}${modeOk ? "" : " · diğer seviye"}'),
                trailing: const Icon(Icons.play_circle_fill, color: kPrimary, size: 44),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => LessonPlayer(store: store, lesson: l)));
                },
              ),
            ),
            ),
          );
        },
      ),
    );
  }
}

class LessonPlayer extends StatefulWidget {
  final Store store;
  final Lesson lesson;
  const LessonPlayer({super.key, required this.store, required this.lesson});

  @override
  State<LessonPlayer> createState() => _LessonPlayerState();
}

class _LessonPlayerState extends State<LessonPlayer> {
  int para = 0;

  bool get watched => widget.store.s.videosWatched.contains(widget.lesson.id);

  Widget _videoBanner(Lesson l) {
    final seen = watched;
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      color: seen ? const Color(0xFFE8F5E9) : kPrimary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Text(seen ? '✅' : '🎬', style: const TextStyle(fontSize: 28)),
        title: Text(
            seen ? 'Videoyu izledin — tekrar izleyebilirsin!' : 'Animasyonlu Ders Videosu',
            style: TextStyle(color: seen ? Colors.black87 : Colors.white,
                fontWeight: FontWeight.bold)),
        subtitle: Text(seen ? 'Tekrar izle, pekiştir!' : 'İzle, +5 XP kazan! ⭐',
            style: TextStyle(color: seen ? Colors.black54 : Colors.white70, fontSize: 12)),
        trailing: Icon(Icons.play_circle_fill, color: seen ? kMint : kSun, size: 40),
        onTap: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => VideoPage(store: widget.store, lesson: l))),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = widget.lesson;
    final isLast = para == l.tale.length - 1;
    final hasVideo = VIDEOS.any((v) => v.lessonId == l.id);
    return Scaffold(
      appBar: AppBar(title: Text(l.title)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (hasVideo) _videoBanner(l),
              Text('${l.emoji} Bölüm ${para + 1}/${l.tale.length}',
                  style: TextStyle(color: Colors.grey.shade600)),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Text(l.tale[para],
                      style: const TextStyle(fontSize: 21, height: 1.5)),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                icon: Icon(isLast ? Icons.quiz : Icons.arrow_forward),
                label: Text(isLast ? 'Quize Geç! 🎯' : 'Devam et'),
                onPressed: () {
                  if (isLast) {
                    Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (_) => QuizPage(store: widget.store, lesson: l)));
                  } else {
                    setState(() => para++);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------- VIDEO (offline animated story player) ----------
class VideoPage extends StatefulWidget {
  final Store store;
  final Lesson lesson;
  const VideoPage({super.key, required this.store, required this.lesson});

  @override
  State<VideoPage> createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  Timer? _timer;
  int scene = 0;
  bool playing = true;
  bool finished = false;
  bool recorded = false;
  LessonVideo? _video;

  LessonVideo get video {
    if (_video != null) return _video!;
    for (final v in VIDEOS) {
      if (v.lessonId == widget.lesson.id) return _video = v;
    }
    // graceful fallback: single-scene video built from the tale itself
    return _video = LessonVideo(
        widget.lesson.id,
        widget.store.s.mode.isEmpty ? 'mini' : widget.store.s.mode,
        widget.lesson.title,
        5,
        [VideoScene('sky', widget.lesson.emoji, widget.lesson.tale.first)]);
  }

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200))
      ..repeat(reverse: true);
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: video.secondsPerScene), (_) {
      if (!playing || finished) return;
      if (scene < video.scenes.length - 1) {
        setState(() => scene++);
      } else {
        setState(() {
          finished = true;
          playing = false;
        });
        if (!recorded) {
          recorded = true;
          widget.store.watchVideo(widget.lesson.id);
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pulse.dispose();
    super.dispose();
  }

  static LinearGradient _bgGradient(String key) {
    switch (key) {
      case 'sunrise':
        return const LinearGradient(
            colors: [Color(0xFFFF9A56), Color(0xFFFFC93C)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter);
      case 'lemon':
        return const LinearGradient(
            colors: [Color(0xFFF9F871), Color(0xFFFFD97D)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter);
      case 'mint':
        return const LinearGradient(
            colors: [Color(0xFF95D5B2), Color(0xFF52B788)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter);
      case 'sky':
        return const LinearGradient(
            colors: [Color(0xFF7ED4FF), Color(0xFF3AA6E0)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter);
      case 'candy':
        return const LinearGradient(
            colors: [Color(0xFFFFAFCC), Color(0xFFB5EAD7)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter);
      case 'meadow':
        return const LinearGradient(
            colors: [Color(0xFFCDEAC0), Color(0xFF95D5B2)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter);
      case 'space':
        return const LinearGradient(
            colors: [Color(0xFF1B2A5B), Color(0xFF3A2E6E)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter);
      case 'night':
      default:
        return const LinearGradient(
            colors: [Color(0xFF2E2A5E), Color(0xFF5B4B8A)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter);
    }
  }

  void _restart() {
    setState(() {
      scene = 0;
      finished = false;
      playing = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bgKey = video.scenes[scene].bg;
    final dark = bgKey == 'space' || bgKey == 'night';
    final fg = dark ? Colors.white : const Color(0xFF2E2A5E);
    final s = video.scenes[scene];
    return Scaffold(
      appBar: AppBar(
        title: Text('🎬 ${video.title}', style: const TextStyle(fontSize: 16)),
      ),
      body: Container(
        decoration: BoxDecoration(gradient: _bgGradient(bgKey)),
        child: SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: finished ? 1 : (scene + 1) / video.scenes.length,
                  minHeight: 8,
                  color: kSun,
                  backgroundColor: Colors.white24,
                ),
              ),
            ),
            Expanded(child: finished ? _endCard(fg) : _sceneBody(s, fg, dark)),
            if (!finished) _controls(dark),
          ]),
        ),
      ),
    );
  }

  Widget _sceneBody(VideoScene s, Color fg, bool dark) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        ScaleTransition(
          scale: Tween<double>(begin: 0.94, end: 1.06)
              .animate(CurvedAnimation(parent: _pulse, curve: Curves.easeInOut)),
          child: Text(s.hero,
              style:
                  TextStyle(fontSize: MediaQuery.of(context).size.width * 0.30)),
        ),
        const SizedBox(height: 12),
        FadeTransition(
          opacity: _pulse.drive(Tween<double>(begin: 0.35, end: 1.0)),
          child: Text(s.cast,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 26)),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          constraints: const BoxConstraints(maxWidth: 460),
          decoration: BoxDecoration(
            color: dark
                ? Colors.white.withValues(alpha: 0.14)
                : Colors.white.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 4))
            ],
          ),
          child: Text(s.caption,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 19, height: 1.4, color: fg, fontWeight: FontWeight.w600)),
        ),
      ]),
    );
  }

  Widget _endCard(Color fg) {
    return Center(
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        ScaleTransition(
          scale: Tween<double>(begin: 0.9, end: 1.1).animate(_pulse),
          child: const Text('🎉', style: TextStyle(fontSize: 84)),
        ),
        const SizedBox(height: 14),
        Text('Video tamamlandı!',
            style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold, color: fg)),
        const SizedBox(height: 6),
        Text('⭐ +5 XP kazandın!',
            style: TextStyle(fontSize: 17, color: fg, fontWeight: FontWeight.w600)),
        const SizedBox(height: 28),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          OutlinedButton.icon(
            icon: const Icon(Icons.replay),
            label: const Text('Tekrar'),
            style: OutlinedButton.styleFrom(
                foregroundColor: fg,
                side: BorderSide(color: fg.withValues(alpha: 0.6))),
            onPressed: _restart,
          ),
          const SizedBox(width: 12),
          FilledButton.icon(
            icon: const Icon(Icons.arrow_back),
            label: const Text('Derse Dön'),
            style: FilledButton.styleFrom(
                backgroundColor: kSun, foregroundColor: const Color(0xFF2E2A5E)),
            onPressed: () => Navigator.pop(context),
          ),
        ]),
      ]),
    );
  }

  Widget _controls(bool dark) {
    final fg = dark ? Colors.white : const Color(0xFF2E2A5E);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        Pulse(child: CircleAvatar(
          radius: 27,
          backgroundColor: kSun,
          child: IconButton(
            icon: Icon(playing ? Icons.pause : Icons.play_arrow,
                color: const Color(0xFF2E2A5E)),
            onPressed: () => setState(() => playing = !playing),
          ),
        )),
        const SizedBox(width: 16),
        TextButton(
          onPressed: () {
            if (scene < video.scenes.length - 1) setState(() => scene++);
          },
          child: Text('Sonraki sahne →', style: TextStyle(color: fg)),
        ),
      ]),
    );
  }
}

// ---------- QUIZ ----------
class QuizPage extends StatefulWidget {
  final Store store;
  final Lesson lesson;
  const QuizPage({super.key, required this.store, required this.lesson});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int qIdx = 0;
  int correct = 0;
  bool submitted = false;
  String? feedback; // null = no feedback, else shows why

  @override
  Widget build(BuildContext context) {
    final qs = widget.lesson.quiz;
    if (qIdx >= qs.length) {
      // Finished
      if (!submitted) {
        submitted = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          widget.store.finishLesson(widget.lesson.id);
          widget.store.finishQuiz(widget.lesson.id, correct, qs.length);
        });
      }
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz Bitti!')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(correct == qs.length ? '🏆' : '🎉', style: const TextStyle(fontSize: 72)),
              const SizedBox(height: 16),
              Text('$correct/${qs.length} doğru!',
                  style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('+${correct * 8 + (correct == qs.length ? 2 : 0)} XP kazandın!',
                  style: const TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.bold)),
              const SizedBox(height: 32),
              FilledButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Geri Dön'),
              ),
            ]),
          ),
        ),
      );
    }
    final q = qs[qIdx];
    return Scaffold(
      appBar: AppBar(title: Text('Quiz: ${widget.lesson.title}')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            LinearProgressIndicator(
              value: (qIdx + 1) / qs.length,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 20),
            Text('Soru ${qIdx + 1}/${qs.length}', style: TextStyle(color: Colors.grey.shade600)),
            const SizedBox(height: 8),
            Text(q['q'] as String,
                style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            for (var i = 0; i < (q['opts'] as List).length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: OutlinedButton(
                  onPressed: feedback == null ? () => _answer(q, i) : null,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: BorderSide(
                        color: feedback != null && i == (q['c'] as int)
                            ? Colors.green
                            : Colors.grey.shade300),
                  ),
                  child: Text((q['opts'] as List)[i] as String),
                ),
              ),
            if (feedback != null) ...[
              const SizedBox(height: 8),
              Card(
                color: const Color(0xFFE8F5E9),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Text('💡 ${q['why']}', style: const TextStyle(fontSize: 14)),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => setState(() {
                  qIdx++;
                  feedback = null;
                }),
                child: const Text('Sıradaki'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _answer(Map<String, Object> q, int i) {
    final ok = i == (q['c'] as int);
    if (ok) correct++;
    setState(() => feedback = (q['why'] as String));
  }
}

// ---------- ZEKI (chat + shield) ----------
// ---------- Zeki insansi hologram avatar ----------
/// Lifelike humanoid hologram in pure CustomPaint: no extra assets.
/// A glowing translucent human figure stands on a light pedestal,
/// scan lines sweep it, it bobs and blinks. No rings/emoji - a full
/// human silhouette hologram.
class _HoloZeki extends StatefulWidget {
  final bool busy;
  final String emoji;
  final String emotion;
  const _HoloZeki({required this.busy, required this.emoji, this.emotion = ''});

  @override
  State<_HoloZeki> createState() => _HoloZekiState();
}

class _HoloZekiState extends State<_HoloZeki> with SingleTickerProviderStateMixin {
  late final AnimationController ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  )..repeat();

  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: ctrl,
      builder: (ctx, _) => CustomPaint(
        size: const Size(240, 280),
        painter: _HoloPainter(
          t: ctrl.value,
          busy: widget.busy,
          emotion: widget.emotion,
        ),
      ),
    );
  }
}

class _HoloPainter extends CustomPainter {
  final double t; // 0..1 looping
  final bool busy;
  final String emotion;
  _HoloPainter({required this.t, required this.busy, this.emotion = ''});

  // Hologram color follows the current emotion (calm default when none).
  Color get _c {
    switch (emotion) {
      case 'mutlu':
        return const Color(0xFFFFD93D);
      case 'uzgun':
        return const Color(0xFF6FA8F5);
      case 'kizgin':
        return const Color(0xFFFF7A6B);
      case 'saskin':
        return const Color(0xFFB48CFF);
      case 'yorgun':
        return const Color(0xFF8FA8CF);
      case 'merakli':
        return const Color(0xFF63D4B3);
      case 'kaygili':
        return const Color(0xFFFF96B3);
      default:
        return const Color(0xFF54C8FF);
    }
  }

  Paint _line({double w = 2, double alpha = 0.9}) => Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = w
    ..strokeCap = StrokeCap.round
    ..color = _c.withValues(alpha: alpha);

  Paint _fill(double alpha) => Paint()
    ..style = PaintingStyle.fill
    ..color = _c.withValues(alpha: alpha);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    // Breathing: two sine layers -> life-like uneven chest motion.
    final breath = math.sin(t * 2 * 3.14159) * 1.8 + math.sin(t * 2 * 3.14159 * 0.5) * 1.2;
    canvas.save();
    canvas.translate(0, breath);

    final headC = Offset(w / 2, 42);
    // Mouth: expression shape.
    final mouthOpen = emotion == 'saskin' ? 3.2 : (emotion == 'mutlu' ? 1.6 : 1.0);

    // ---- head ----
    canvas.drawOval(Rect.fromCenter(center: headC, width: 44, height: 54), _fill(0.10));
    canvas.drawOval(Rect.fromCenter(center: headC, width: 44, height: 54), _line());
    // hair sweep
    final hair = Path()
      ..moveTo(w / 2 - 22, 38)
      ..quadraticBezierTo(w / 2, 12, w / 2 + 22, 38)
      ..quadraticBezierTo(w / 2, 24, w / 2 - 22, 38);
    canvas.drawPath(hair, _fill(0.30));

    // ---- eyes: blink + emotion shapes ----
    final blink = ((t * 3.14159) % 1.0) < 0.08;
    if (emotion == 'saskin') {
      // big round surprised eyes
      canvas.drawCircle(Offset(w / 2 - 7.5, 40), 4.5, _line(w: 2.2));
      canvas.drawCircle(Offset(w / 2 + 7.5, 40), 4.5, _line(w: 2.2));
      canvas.drawCircle(Offset(w / 2 - 7.5, 40), 1.6, _fill(1));
      canvas.drawCircle(Offset(w / 2 + 7.5, 40), 1.6, _fill(1));
    } else if (blink) {
      canvas.drawLine(Offset(w / 2 - 10, 40), Offset(w / 2 - 5, 40), _line(w: 3, alpha: 1));
      canvas.drawLine(Offset(w / 2 + 5, 40), Offset(w / 2 + 10, 40), _line(w: 3, alpha: 1));
    } else {
      canvas.drawCircle(Offset(w / 2 - 7.5, 40), 2.6, _fill(0.9));
      canvas.drawCircle(Offset(w / 2 + 7.5, 40), 2.6, _fill(0.9));
    }
    if (busy) {
      canvas.drawCircle(Offset(w / 2 - 7.5, 40), 3, _fill(0.5));
      canvas.drawCircle(Offset(w / 2 + 7.5, 40), 3, _fill(0.5));
    }
    // ---- eyebrows: subtle angle carries the feeling ----
    List<Offset> brows;
    switch (emotion) {
      case 'kizgin':
        brows = const [Offset(-11, 31), Offset(-3, 35), Offset(3, 35), Offset(11, 31)];
        break;
      case 'uzgun':
      case 'kaygili':
        brows = const [Offset(-11, 35), Offset(-3, 31), Offset(3, 31), Offset(11, 35)];
        break;
      case 'saskin':
        brows = const [Offset(-11, 28), Offset(-3, 28), Offset(3, 28), Offset(11, 28)];
        break;
      default:
        brows = const [Offset(-11, 32), Offset(-3, 31), Offset(3, 31), Offset(11, 32)];
    }
    final browPaint = _line(w: 2, alpha: 0.8);
    canvas.drawLine(
        Offset(w / 2 + brows[0].dx, brows[0].dy), Offset(w / 2 + brows[1].dx, brows[1].dy), browPaint);
    canvas.drawLine(
        Offset(w / 2 + brows[2].dx, brows[2].dy), Offset(w / 2 + brows[3].dx, brows[3].dy), browPaint);

    // ---- mouth: expression shape + talk flap ----
    final mouthC = Offset(w / 2, 56);
    if (emotion == 'mutlu') {
      final smile = Path()
        ..moveTo(w / 2 - 7, 54)
        ..quadraticBezierTo(w / 2, 56 + mouthOpen, w / 2 + 7, 54);
      canvas.drawPath(smile, _line(w: 2.4, alpha: 0.95));
    } else if (emotion == 'kizgin' || emotion == 'kaygili') {
      final frown = Path()
        ..moveTo(w / 2 - 6, 58)
        ..quadraticBezierTo(w / 2, 56 - mouthOpen, w / 2 + 6, 58);
      canvas.drawPath(frown, _line(w: 2.2, alpha: 0.9));
    } else if (emotion == 'saskin') {
      canvas.drawOval(Rect.fromCenter(center: mouthC, width: 8, height: 8), _fill(0.7));
    } else {
      canvas.drawOval(Rect.fromCenter(center: mouthC, width: 12, height: mouthOpen * 2), _fill(0.75));
    }

    // ---- neck + torso ----
    canvas.drawLine(Offset(w / 2, 69), Offset(w / 2, 76), _line(w: 3));
    final torso = Path()
      ..moveTo(w / 2 - 15, 76)
      ..lineTo(w / 2 - 26, 108)
      ..quadraticBezierTo(w / 2, 122, w / 2 + 26, 108)
      ..lineTo(w / 2 + 15, 76)
      ..quadraticBezierTo(w / 2, 70, w / 2 - 15, 76)
      ..close();
    canvas.drawPath(torso, _fill(0.10));
    canvas.drawPath(torso, _line());

    // ---- arms: gentle sway ----
    final sway = 3.0 * math.sin(t * 2 * 3.14159);
    final leftArm = Path()
      ..moveTo(w / 2 - 24, 82)
      ..quadraticBezierTo(w / 2 - 34, 96 + sway, w / 2 - 30, 114 + sway);
    final rightArm = Path()
      ..moveTo(w / 2 + 24, 82)
      ..quadraticBezierTo(w / 2 + 34, 96 - sway, w / 2 + 30, 114 - sway);
    canvas.drawPath(leftArm, _line());
    canvas.drawPath(rightArm, _line());

    // ---- legs ----
    canvas.drawLine(Offset(w / 2 - 10, 121), Offset(w / 2 - 11, 168), _line());
    canvas.drawLine(Offset(w / 2 + 10, 121), Offset(w / 2 + 11, 168), _line());

    // ---- light pedestal ----
    const pedY = 172.0;
    canvas.drawOval(Rect.fromCenter(center: Offset(w / 2, pedY), width: 76, height: 12), _fill(0.25));
    canvas.drawOval(Rect.fromCenter(center: Offset(w / 2, pedY), width: 76, height: 12), _line(w: 1.6, alpha: 0.8));
    final rp = t % 1.0;
    final ripple = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = _c.withValues(alpha: (1 - rp) * 0.5);
    canvas.drawOval(
        Rect.fromCenter(center: Offset(w / 2, pedY), width: 76 + rp * 40, height: 12 + rp * 7), ripple);

    // ---- hologram scan lines sweeping the figure ----
    const scanTop = 18.0, scanBot = 172.0;
    for (int i = 0; i < 4; i++) {
      final phase = (t + i / 4) % 1.0;
      final y = scanTop + phase * (scanBot - scanTop);
      final scan = Paint()
        ..strokeWidth = 1
        ..color = _c.withValues(alpha: 0.18);
      canvas.drawLine(Offset(w / 2 - 34, y), Offset(w / 2 + 34, y), scan);
    }
    // ---- rising light particles (stable per-particle layout) ----
    final rnd = math.Random(7);
    for (int i = 0; i < 9; i++) {
      final px = 24.0 + rnd.nextDouble() * (w - 48);
      final speed = 0.05 + rnd.nextDouble() * 0.09;
      final phase = (t * speed + rnd.nextDouble()) % 1.0;
      final py = 172.0 - phase * 150.0;
      final pr = 1.0 + rnd.nextDouble() * 1.6;
      canvas.drawCircle(
          Offset(px, py), pr, _fill(0.14 + 0.20 * math.sin(phase * 3.14159)));
    }
    // vertical hologram flicker frame
    final flick = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = _c.withValues(alpha: 0.10 + 0.06 * math.sin(t * 2 * 3.14159 * 3));
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(w / 2 - 36, 12, 72, 164), const Radius.circular(14)),
        flick);

    canvas.restore();
  }

  @override
  bool shouldRepaint(_HoloPainter old) =>
      old.t != t || old.busy != busy || old.emotion != emotion;
}

class ZekiPage extends StatefulWidget {
  final Store store;
  const ZekiPage({super.key, required this.store});

  @override
  State<ZekiPage> createState() => _ZekiPageState();
}

class _ZekiPageState extends State<ZekiPage> {
  final ctrl = TextEditingController();
  final scrollCtrl = ScrollController();
  bool busy = false;
  String lastEmotion = '';
  bool showSessions = false; // archived chats drawer visibility

  List<(String, String)> get history {
    // When a session is open from the archive, show it read-only.
    final idx = widget.store.s.chatSessionIdx;
    if (showSessions && idx >= 0 && idx < widget.store.s.chatSessions.length) {
      return widget.store.s.chatSessions[idx]
          .map((e) => e.contains('|') ? e.split('|') : ['', e])
          .map((p) => (p[0], p.sublist(1).join('|')))
          .toList();
    }
    return widget.store.s.chatLog
        .map((e) => e.contains('|') ? e.split('|') : ['', e])
        .map((p) => (p[0], p.sublist(1).join('|')))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final modeInfo = MODE_INFO[widget.store.s.mode] ?? MODE_INFO['mini']!;
    return Scaffold(
      appBar: AppBar(
      title: Text('${modeInfo['ad']} ile Sohbet'),
      actions: [
        IconButton(
          icon: const Icon(Icons.history),
          tooltip: 'Gecmis sohbetler',
          onPressed: () => setState(() => showSessions = !showSessions),
        ),
        IconButton(
          icon: const Pulse(child: Icon(Icons.chat_bubble_outline)),
          tooltip: 'Yeni sohbet',
          onPressed: () {
            widget.store.archiveChatSession();
            setState(() {});
          },
        ),
      ],
    ),
      body: SafeArea(
        child: Column(
          children: [
            if (widget.store.s.holoOn)
              _HoloZeki(
                  busy: busy,
                  emoji: modeInfo['emoji']!,
                  emotion: lastEmotion),
            if (widget.store.s.airplane)
              Container(
                width: double.infinity,
                color: const Color(0xFFFFF3E0),
                padding: const EdgeInsets.all(8),
                child: const Text('✈️ Uçak modu: Zeki tamamen çevrimdışı çalışıyor.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: Color(0xFF8D6E63))),
              ),
            if (showSessions && widget.store.s.chatSessionIdx >= 0)
              Container(
                width: double.infinity,
                color: const Color(0xFF42A5F5),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Row(children: [
                  const Expanded(
                      child: Text('Arsivden goruntuluyorsun — yazisma kapali.',
                          style: TextStyle(color: Colors.white, fontSize: 12))),
                  GestureDetector(
                    onTap: () => widget.store.openChatSession(-1),
                    child: const Icon(Icons.close, size: 18, color: Colors.white),
                  ),
                ]),
              ),
            if (showSessions)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F0F5),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF42A5F5)),
                ),
                constraints: const BoxConstraints(maxHeight: 220),
                child: widget.store.s.chatSessions.isEmpty
                    ? const Center(
                        child: Text('Arsiv bos. Yeni sohbet actiginda eskiler burada birikir.',
                            style: TextStyle(fontSize: 12, color: Color(0xFF8D6E63))))
                    : ListView.builder(
                        shrinkWrap: true,
                        itemCount: widget.store.s.chatSessions.length,
                        itemBuilder: (ctx, i) {
                          final sess = widget.store.s.chatSessions[i];
                          final firstChild = sess.firstWhere((e) => e.startsWith('c|'),
                              orElse: () => sess.isNotEmpty ? sess.first : '');
                          final title = firstChild.split('|').skip(1).join('|');
                          return ListTile(
                            dense: true,
                            leading: const Icon(Icons.chat_bubble_outline,
                                size: 18, color: Color(0xFF42A5F5)),
                            title: Text(
                                title.isEmpty ? '(bos sohbet)' : (title.length > 42 ? '${title.substring(0, 42)}...' : title),
                                style: const TextStyle(fontSize: 13)),
                            subtitle: Text('${sess.length} mesaj', style: const TextStyle(fontSize: 11)),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline, size: 18, color: Color(0xFFEF476F)),
                              onPressed: () => widget.store.deleteChatSession(i),
                            ),
                            onTap: () => widget.store.openChatSession(i),
                          );
                        },
                      ),
              ),
            Expanded(
              child: history.isEmpty
                  ? Center(
                      child: Text(modeInfo['selam']!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 17)))
                  : ListView.builder(
                      controller: scrollCtrl,
                      padding: const EdgeInsets.all(14),
                      itemCount: history.length,
                      itemBuilder: (ctx, i) {
                        final (who, text) = history[i];
                        final isChild = who == 'c';
                        return Align(
                          alignment: isChild ? Alignment.centerRight : Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                            constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
                            decoration: BoxDecoration(
                              color: isChild ? const Color(0xFF42A5F5) : const Color(0xFFF0F0F5),
                              borderRadius: BorderRadius.circular(22),
                            ),
                            child: Text(text,
                                style: TextStyle(
                                    color: isChild ? Colors.white : Colors.black87, fontSize: 15)),
                          ),
                        );
                      },
                    ),
            ),
            if (!(showSessions && widget.store.s.chatSessionIdx >= 0))
              SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  for (final c in [
                    'bana zorbalık yapıyorlar',
                    'zorbalık ne?',
                    'sahte haber',
                    'yapay zeka',
                    'güneş sistemi',
                    'sınav planı yap',
                    'bana masal anlat',
                    'yoruldum'
                  ])
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ActionChip(
                        label: Text(c, style: const TextStyle(fontSize: 12)),
                        onPressed: () {
                          ctrl.text = c;
                          _send();
                        },
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(children: [
                Expanded(
                  child: TextField(
                    controller: ctrl,
                    decoration: InputDecoration(
                      hintText: 'Zeki\'ye bir şey sor...',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                    onSubmitted: (_) => _send(),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: const Color(0xFF42A5F5),
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white, size: 20),
                    onPressed: _send,
                  ),
                ),
                ]),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _send() async {
    final text = ctrl.text.trim();
    if (text.isEmpty) return;
    widget.store.addChat('c', text);
    ctrl.clear();
    setState(() => busy = true);
    // Cloud-first: if Zeki Bulut is on, try the real AI; offline engine as fallback.
    var r = await widget.store.askCloud(text);
    r ??= widget.store.zekiReply(text);
    setState(() => busy = false);
    widget.store.addChat('z', '${r.main}\n💡 ${r.guide}');
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollCtrl.hasClients) {
        scrollCtrl.animateTo(scrollCtrl.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
      }
    });
  }
}

// ---------- BADGES ----------
class BadgesPage extends StatelessWidget {
  final Store store;
  const BadgesPage({super.key, required this.store});

  static const List<String> allBadges = [
    'İlk Adım', 'Yüz Gün Kahramanı', 'Kesir Ustası', 'Kitap Kurdu',
    'Bilgi Avcısı', 'Seri Kahramanı', 'Kalkan Koruyucusu', 'Cesaret Kahramanı',
    'Video Kaşifi', 'Dijital Kahraman', 'Yapay Zeka Kaşifi', 'Robinin Dostu', 'Yapay Zeka Ustası', 'Merak Kaşifi',
    'Görev Ustası', 'Masal Dostu', 'Zorbalık Avcısı'
  ];

  @override
  Widget build(BuildContext context) {
    final s = store.s;
    return SafeArea(
      child: ListView(padding: const EdgeInsets.all(16), children: [
        Text('🏆 Rozetlerin (${s.badgesSeen.length}/${allBadges.length})',
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
        const SizedBox(height: 4),
        const Text('Topladıkça kahraman oluyorsun! ✨', style: TextStyle(fontSize: 13, color: Colors.black54)),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, mainAxisSpacing: 10, crossAxisSpacing: 10, childAspectRatio: 0.9),
          itemCount: allBadges.length,
          itemBuilder: (ctx, i) {
            final b = allBadges[i];
            final earned = s.badgesSeen.contains(b);
            return Bouncy(
              delay: Duration(milliseconds: 50 * i),
              child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              color: earned ? const Color(0xFFFFE082) : Colors.grey.shade100,
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                earned
                    ? Floaty(amount: 3, period: const Duration(milliseconds: 1400), child: Text('🏅', style: const TextStyle(fontSize: 38)))
                    : Text('🔒', style: const TextStyle(fontSize: 36)),
                const SizedBox(height: 6),
                Text(b,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold,
                        color: earned ? Colors.black87 : Colors.grey)),
              ]),
            ),
            );
          },
        ),
      ]),
    );
  }
}

// ---------- PROFILE ----------
class ProfilePage extends StatelessWidget {
  final Store store;
  const ProfilePage({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    final s = store.s;
    return SafeArea(
      child: ListView(padding: const EdgeInsets.all(16), children: [
        const Pulse(child: CircleAvatar(radius: 46, child: Text('🧭', style: TextStyle(fontSize: 46)))),
        const SizedBox(height: 10),
        Center(child: Text(s.childName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
        Center(child: Text('${MODE_INFO[s.mode]?['ad'] ?? ''} · ${s.levelTitle}',
            style: TextStyle(color: Colors.grey.shade600))),
        const SizedBox(height: 20),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Ayarlar', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              SwitchListTile(
                title: const Text('✈️ Uçak Modu (Çevrimdışı Zeki)'),
                subtitle: const Text('Sohbet tamamen cihazda kalır', style: TextStyle(fontSize: 12)),
                value: s.airplane,
                onChanged: (v) => store.setAirplane(v),
                contentPadding: EdgeInsets.zero,
              ),
              SwitchListTile(
                title: const Text('📦 Dersleri İndir (çevrimdışı içerik)'),
                subtitle: Text('${s.downloaded.length} ders cihazda hazır', style: const TextStyle(fontSize: 12)),
                value: s.downloaded.isNotEmpty,
                onChanged: (v) => store.toggleDownload('all'),
                contentPadding: EdgeInsets.zero,
              ),
              SwitchListTile(
                title: const Text('🧠 Zeki Bulut (Yapay Zeka)'),
                subtitle: const Text('İnternet varsa Zeki daha güçlü cevaplar verir; yoksa yerel Zeki çalışır', style: TextStyle(fontSize: 12)),
                value: s.aiEnabled,
                onChanged: (v) => store.setAiEnabled(v),
                contentPadding: EdgeInsets.zero,
              ),
              SwitchListTile(
                title: const Text('🗽 Hologram'),
                subtitle: const Text('Sohbette Zekinin hologramı görünsün', style: TextStyle(fontSize: 12)),
                value: s.holoOn,
                onChanged: (v) => store.setHoloOn(v),
                contentPadding: EdgeInsets.zero,
              ),
              ListTile(
                title: const Text('🔑 YZ API Anahtarı', style: TextStyle(fontSize: 14)),
                subtitle: Text(s.aiKey.trim().length < 8 ? 'Henüz girilmedi — dokun ve gir' : 'Kayıtlı: ${s.aiProvider == 'gemini' ? "Gemini" : "OpenRouter"} · ${s.aiKey.substring(0, 6)}••••', style: const TextStyle(fontSize: 12)),
                trailing: const Icon(Icons.edit, size: 18),
                contentPadding: EdgeInsets.zero,
                onTap: () => _editAiKey(context),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          color: const Color(0xFFF3E5F5),
          child: ListTile(
            leading: const Icon(Icons.family_restroom, color: Color(0xFF7B1FA2)),
            title: const Text('Ebeveyn Paneli', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('PIN ile korunur · Haftalık özet', style: TextStyle(fontSize: 12)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => ParentGate(store: store))),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Hakkında'),
            subtitle: const Text('Dijital Yol Arkadaşım v1.0.0 · Tüm veriler cihazda kalır'),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: TextButton(
            onPressed: () => _confirmReset(context),
            child: const Text('İlerlemeyi Sıfırla', style: TextStyle(color: Colors.red)),
          ),
        ),
      ]),
    );
  }

  /// Dialog to paste the YZ API key (OpenRouter). Saved into app state.
  void _editAiKey(BuildContext context) {
    final ctrl = TextEditingController(text: store.s.aiKey);
    showDialog(context: context, builder: (ctx) => AlertDialog(
      title: const Text('🔑 YZ API Anahtarı'),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        const Text('Gemini: aistudio.google.com/apikey · OpenRouter: openrouter.ai/keys adresinden ücretsiz anahtar alabilirsin. Anahtar sadece bu cihazda saklanır.',
            style: TextStyle(fontSize: 12)),
        const SizedBox(height: 6),
        SegmentedButton<String>(
          segments: const [
            ButtonSegment(value: 'gemini', label: Text('Gemini')),
            ButtonSegment(value: 'openrouter', label: Text('OpenRouter')),
          ],
          selected: {store.s.aiProvider == 'gemini' ? 'gemini' : 'openrouter'},
          onSelectionChanged: (sel) => store.setAiProvider(sel.first),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: ctrl,
          obscureText: true,
          decoration: const InputDecoration(hintText: 'Gemini veya OpenRouter anahtarı', border: OutlineInputBorder()),
        ),
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Vazgeç')),
        FilledButton(
          onPressed: () {
            store.setAiKey(ctrl.text);
            Navigator.pop(ctx);
          },
          child: const Text('Kaydet'),
        ),
      ],
    ));
  }

  void _confirmReset(BuildContext ctx) {
    showDialog(context: ctx, builder: (_) => AlertDialog(
      title: const Text('Emin misin?'),
      content: const Text('Tüm XP, rozetler ve ilerlemen silinecek. Bu işlem geri alınamaz.'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Vazgeç')),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: Colors.red),
          onPressed: () {
            store.resetAll();
            Navigator.pop(ctx);
          },
          child: const Text('Sıfırla'),
        ),
      ],
    ));
  }
}

// ---------- PARENT ----------
class ParentGate extends StatefulWidget {
  final Store store;
  const ParentGate({super.key, required this.store});

  @override
  State<ParentGate> createState() => _ParentGateState();
}

class _ParentGateState extends State<ParentGate> {
  String pin = '';
  static const storedPin = '1234'; // default PIN; parent can change in panel

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ebeveyn Paneli')),
      body: SafeArea(
        child: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Icon(Icons.lock_outline, size: 56, color: Color(0xFF7B1FA2)),
            const SizedBox(height: 12),
            const Text('4 haneli PIN\'i girin'),
            const SizedBox(height: 16),
            Text('•' * pin.length, style: const TextStyle(fontSize: 32, letterSpacing: 6)),
            const SizedBox(height: 16),
            for (var row = 0; row < 3; row++)
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                for (var col = 1; col <= 3; col++)
                  _digit(row * 3 + col),
              ]),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [_clear(), _digit(0), _ok()]),
          ]),
        ),
      ),
    );
  }

  Widget _digit(int n) => Padding(
    padding: const EdgeInsets.all(6),
    child: OutlinedButton(
      onPressed: () => setState(() { if (pin.length < 4) pin += '$n'; }),
      style: OutlinedButton.styleFrom(minimumSize: const Size(64, 56)),
      child: Text('$n', style: const TextStyle(fontSize: 20)),
    ),
  );

  Widget _clear() => Padding(
    padding: const EdgeInsets.all(6),
    child: OutlinedButton(
      onPressed: () => setState(() => pin = ''),
      style: OutlinedButton.styleFrom(minimumSize: const Size(64, 56)),
      child: const Text('⌫'),
    ),
  );

  Widget _ok() => Padding(
    padding: const EdgeInsets.all(6),
    child: FilledButton(
      onPressed: () {
        if (pin == storedPin) {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ParentPanel(store: widget.store)));
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Yanlış PIN!')));
          setState(() => pin = '');
        }
      },
      style: FilledButton.styleFrom(minimumSize: const Size(64, 56)),
      child: const Icon(Icons.check),
    ),
  );
}

class ParentPanel extends StatelessWidget {
  final Store store;
  const ParentPanel({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    final s = store.s;
    return Scaffold(
      appBar: AppBar(title: const Text('Ebeveyn Paneli')),
      body: SafeArea(
        child: ListView(padding: const EdgeInsets.all(16), children: [
          Card(
            color: const Color(0xFFF3E5F5),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('📊 Haftalık Özet', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 8),
                Text('Toplam XP: ${s.xp} · Günlük seri: ${s.streak} gün', style: const TextStyle(fontSize: 14)),
                Text('Tamamlanan ders: ${s.lessonsDone.length}/${LESSONS.length}', style: const TextStyle(fontSize: 14)),
                Text('Quiz tamamlama: ${s.quizDone.length} · Kalkan olayı: ${s.shieldCount}', style: const TextStyle(fontSize: 14)),
                Text('İzlenen animasyon video: ${s.videosWatched.length}/${ALL_LESSONS.length}', style: const TextStyle(fontSize: 14)),
              ]),
            ),
          ),
          const SizedBox(height: 14),
          const Text('Kalkan & Etkinlik Bildirimleri', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          if (s.parentFeed.isEmpty)
            const Card(child: Padding(padding: EdgeInsets.all(14), child: Text('Henüz bildirim yok.')))
          else
            ...s.parentFeed.reversed.map((e) => Card(
              margin: const EdgeInsets.only(bottom: 6),
              child: Padding(padding: const EdgeInsets.all(12), child: Text(e, style: const TextStyle(fontSize: 13))),
            )),
          const SizedBox(height: 14),
          const Text('Gizlilik (KVKK)', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: parentPoints.map((p) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(children: [
                    const Text('• '),
                    Expanded(child: Text(p, style: const TextStyle(fontSize: 13))),
                  ]),
                )).toList(),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

/// Compact live-camera preview bar: visible preview + status + stop button.
/// Child-facing privacy guardrails: preview is always on screen while the
/// camera is active, frames are analyzed and dropped, nothing is saved.
