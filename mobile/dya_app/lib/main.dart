import 'package:flutter/material.dart';
import 'store.dart';
import 'data.dart';
import 'screens.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DyaApp());
}

class DyaApp extends StatelessWidget {
  const DyaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dijital Yol Arkadaşım',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF42A5F5)),
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFFFFBF2),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF42A5F5),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: Color(0xFFFFD54F),
        ),
      ),
      home: const Root(),
    );
  }
}

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  final Store store = Store();
  bool loaded = false;

  @override
  void initState() {
    super.initState();
    store.addListener(_onChanged);
    store.load().then((_) {
      if (mounted) setState(() => loaded = true);
    });
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    store.removeListener(_onChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!loaded) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (!store.s.hasMode) {
      return Welcome(store: store);
    }
    return HomeShell(store: store);
  }
}

/// Welcome + name entry + mode selection + level test (onboarding flow).
class Welcome extends StatefulWidget {
  final Store store;
  const Welcome({super.key, required this.store});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  int step = 0; // 0=name, 1=mode, 2=test, 3=result
  final nameCtrl = TextEditingController();
  String chosenMode = '';
  int qIdx = 0;
  int score = 0;

  List<String> get questions => LEVEL_TEST[chosenMode] ?? LEVEL_TEST['mini']!;
  List<List<String>> get options => LEVEL_OPTIONS[chosenMode] ?? LEVEL_OPTIONS['mini']!;
  List<int> get answers => LEVEL_ANSWERS[chosenMode] ?? LEVEL_ANSWERS['mini']!;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF42A5F5), Color(0xFFAB47BC)],
          ),
        ),
        child: SafeArea(child: _body()),
      ),
    );
  }

  Widget _body() {
    switch (step) {
      case 0:
        return _nameStep();
      case 1:
        return _modeStep();
      case 2:
        return _testStep();
      default:
        return _resultStep();
    }
  }

  Widget _nameStep() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Pulse(child: Text('🧭', style: TextStyle(fontSize: 80))),
            const SizedBox(height: 12),
            const Text('Dijital Yol Arkadaşım',
                style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: Colors.white)),
            const SizedBox(height: 8),
            const Text('Senin kişisel öğrenme yolculuğun!',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 15)),
            const SizedBox(height: 32),
            TextField(
              controller: nameCtrl,
              textAlign: TextAlign.center,
              decoration: InputDecoration(
                hintText: 'Adın ne, yolcu?',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => setState(() {
                widget.store.setChildName(nameCtrl.text.trim());
                step = 1;
              }),
              style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF1565C0),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 14)),
              child: const Text('Yolculuğa Başla',
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _modeStep() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 8),
          Text('Merhaba ${widget.store.s.childName}! Yaş grubunu seç:',
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          for (final m in MODES)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _modeCard(m),
            ),
        ],
      ),
    );
  }

  Widget _modeCard(String m) {
    final info = MODE_INFO[m]!;
    return Card(
      color: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => setState(() {
          chosenMode = m;
          qIdx = 0;
          score = 0;
          step = 2;
        }),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Text(info['emoji']!, style: const TextStyle(fontSize: 40)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(info['ad']!,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(info['aciklama']!,
                        style: TextStyle(color: Colors.grey.shade600)),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 18),
            ],
          ),
        ),
      ),
    );
  }

  Widget _testStep() {
    final q = questions[qIdx];
    final opts = options[qIdx];
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LinearProgressIndicator(
            value: (qIdx + 1) / questions.length,
            backgroundColor: Colors.white24,
            color: Colors.white,
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 24),
          Text('Soru ${qIdx + 1}/${questions.length}',
              style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 8),
          Text(q,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 24),
          for (var i = 0; i < opts.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: FilledButton.tonal(
                onPressed: () => _answer(i),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF1565C0),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(opts[i]),
              ),
            ),
        ],
      ),
    );
  }

  void _answer(int i) {
    if (i == answers[qIdx]) score++;
    if (qIdx + 1 < questions.length) {
      setState(() => qIdx++);
    } else {
      setState(() => step = 3);
    }
  }

  Widget _resultStep() {
    final m = score >= 4 ? chosenMode : _suggestMode();
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(MODE_INFO[m]!['emoji']!,
                style: const TextStyle(fontSize: 72)),
            const SizedBox(height: 16),
            Text('Senin arkadaşın: ${MODE_INFO[m]!['ad']}!',
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text('Seviye testinde $score/${questions.length} doğru!',
                style: const TextStyle(color: Colors.white70, fontSize: 16)),
            const SizedBox(height: 40),
            FilledButton(
              onPressed: () => widget.store.setMode(m, score),
              style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF1565C0),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 36, vertical: 14)),
              child: const Text('Yolculuğa Devam Et 🚀',
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  String _suggestMode() {
    if (score <= 2) return chosenMode == 'maxi' ? 'midi' : 'mini';
    return chosenMode == 'mini' ? 'midi' : chosenMode;
  }
}
