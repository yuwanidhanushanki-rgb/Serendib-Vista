import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider extends ChangeNotifier {
  static const _key = 'sv_locale_v1';
  static const supportedLocales = [Locale('en'), Locale('si'), Locale('ta')];

  Locale _locale = const Locale('en');
  Locale get locale => _locale;
  String get langCode => _locale.languageCode;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key) ?? 'en';
    _locale = Locale(saved);
    notifyListeners();
  }

  Future<void> setLocale(String code) async {
    if (!['en', 'si', 'ta'].contains(code)) return;
    _locale = Locale(code);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, code);
  }

  void cycleLocale() {
    final next = switch (_locale.languageCode) {
      'en' => 'si',
      'si' => 'ta',
      _ => 'en',
    };
    setLocale(next);
  }
}
