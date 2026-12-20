// Demo build secrets. Keys ship inside the APK - demo/jury build only.
// v1: move behind a tiny proxy; never ship production keys in an app.
//
// SECURITY: no key is committed to the repository. Provide the key at build
// time via --dart-define, or enter it in-app (Ayarlar > AI saglayici).
// Example:
//   flutter build apk --release --dart-define=DYA_AI_KEY=YOUR_KEY_HERE

/// Google Gemini (AI Studio) key - provided at build time, never committed.
const String BUILTIN_AI_KEY = String.fromEnvironment(
  'DYA_AI_KEY',
  defaultValue: '',
);

/// Which cloud provider the built-in key belongs to.
const String BUILTIN_AI_PROVIDER = 'gemini';

/// Legacy OpenRouter demo key (empty for now).
const String BUILTIN_OPENROUTER_KEY = '';
