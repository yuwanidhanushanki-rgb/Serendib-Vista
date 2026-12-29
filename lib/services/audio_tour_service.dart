import 'package:flutter_tts/flutter_tts.dart';

class AudioTourService {
  static final FlutterTts _tts = FlutterTts();
  static bool _initialized = false;

  static Future<bool> _ensureInit(String langCode) async {
    try {
      if (!_initialized) {
        await _tts.setSpeechRate(0.45);
        await _tts.setPitch(1.0);
        _initialized = true;
      }
      final locale = switch (langCode) {
        'si' => 'si-LK',
        'ta' => 'ta-LK',
        _ => 'en-US',
      };
      final result = await _tts.setLanguage(locale);
      if (result == 0 && langCode != 'en') {
        await _tts.setLanguage('en-US');
        return false;
      }
      return true;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> speak(String script, {String langCode = 'en'}) async {
    try {
      final hasLocale = await _ensureInit(langCode);
      await _tts.stop();
      await _tts.speak(script);
      return hasLocale;
    } catch (_) {
      return false;
    }
  }

  static Future<void> stop() async {
    try {
      await _tts.stop();
    } catch (_) {}
  }
}
