import 'package:flutter/material.dart';
import 'app.dart';
import 'providers/locale_provider.dart';
import 'providers/theme_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final localeProvider = LocaleProvider();
  final themeProvider = ThemeProvider();
  await Future.wait([localeProvider.load(), themeProvider.load()]);

  runApp(
    buildSerendibRoot(
      localeProvider: localeProvider,
      themeProvider: themeProvider,
    ),
  );
}
