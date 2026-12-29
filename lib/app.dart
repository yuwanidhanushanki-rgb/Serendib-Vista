import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'providers/app_state_provider.dart';
import 'providers/locale_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/splash_screen.dart';

class SerendibVistaApp extends StatelessWidget {
  const SerendibVistaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<ThemeProvider>();
    final locale = context.watch<LocaleProvider>();

    return MaterialApp(
      title: 'Serendib Vista — Sri Lanka Travel',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: theme.themeMode,
      locale: locale.locale,
      supportedLocales: LocaleProvider.supportedLocales,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: const SplashScreen(),
    );
  }
}

Widget buildSerendibRoot({
  AppStateProvider? appState,
  LocaleProvider? localeProvider,
  ThemeProvider? themeProvider,
}) {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => appState ?? AppStateProvider()),
      ChangeNotifierProvider(create: (_) => localeProvider ?? LocaleProvider()),
      ChangeNotifierProvider(create: (_) => themeProvider ?? ThemeProvider()),
    ],
    child: const SerendibVistaApp(),
  );
}
